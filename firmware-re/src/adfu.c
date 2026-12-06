/* ADFU (Actions Device Firmware Upgrade) client.
 *
 * Wire format (from ref/actions_flash/actions_dump.c):
 *   USBC request, 31 bytes:
 *     0..3   'USBC'   4..7  tag LE   8..11 data_len LE
 *     12     flags (bit7 = "expect data back")   13 lun   14 cdb_len
 *     15..30 cdb[16]
 *   USBS status, 13 bytes:
 *     0..3 'USBS'  4..7 tag LE (must match request tag)  8..11 residue LE
 *     12 status
 *
 * USB ID / mode table (Actions Semiconductor owns two vendor IDs):
 *   10d6:10d6  ADFU recovery mode      <- bulk endpoints, USBC/USBS protocol
 *   10d6:1101  USB mass-storage mode   <- normal FAT32 volume
 *   20d6:20d6  ADFU recovery mode
 *   20d6:2101  USB mass-storage mode
 * A device in mass-storage mode must be switched with the reset sequence
 * (0xcc len=11 -> "ACTIONSUSBD", then 0xcb 0x21 len=2 -> ff 00) before
 * any ADFU command will be accepted.
 *
 * Commands: status | inquiry | info | reset
 *   status/inquiry/info  are report-only.  reset changes device mode.
 */
#include <libusb-1.0/libusb.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>

#define USBC_LEN 31
#define USBS_LEN 13
#define TIMEOUT  5000

static const unsigned VENDORS[] = {0x10d6, 0x20d6};

static void hexdump(const unsigned char *b, size_t n)
{
    size_t i;
    for (i = 0; i < n; i++) {
        printf("%02x ", b[i]);
        if (i % 16 == 15) printf("  |\n");
    }
    printf("\n  ascii: ");
    for (i = 0; i < n; i++) putchar(b[i] >= 0x20 && b[i] < 0x7f ? b[i] : '.');
    printf("\n");
}

static uint32_t le32(const unsigned char *p)
{ return p[0] | p[1] << 8 | p[2] << 16 | (uint32_t)p[3] << 24; }

static void put32(unsigned char *p, uint32_t v)
{ p[0] = v; p[1] = v >> 8; p[2] = v >> 16; p[3] = v >> 24; }

static int ep_in = -1, ep_out = -1;

static int bulk_out(libusb_device_handle *h, const unsigned char *p, int n);
static int bulk_in(libusb_device_handle *h, unsigned char *p, int n);

/* Buffered bulk reader: the device returns the payload and the USBS status
 * packet back-to-back, so exact-size reads must be served from a stream. */
static unsigned char sbuf[2048];
static int slen = 0, spos = 0;

static int readn(libusb_device_handle *h, unsigned char *out, int n)
{
    int total = 0;
    while (total < n) {
        if (spos >= slen) {
            int got = bulk_in(h, sbuf, 1024);
            if (got < 0) return total;   /* timeout / error: short read */
            slen = got; spos = 0;
            if (!slen) return total;
        }
        int take = slen - spos;
        if (take > n - total) take = n - total;
        memcpy(out + total, sbuf + spos, take);
        spos += take; total += take;
    }
    return total;
}

/* Find the bulk endpoints and take the interface away from the kernel driver.
 * In mass-storage mode the kernel owns the interface, so raw bulk transfers
 * fail with EIO until it is detached and claimed by libusb. */
static int prepare(libusb_device_handle *h)
{
    struct libusb_config_descriptor *cfg = NULL;
    libusb_device *d = libusb_get_device(h);
    int iface_num = -1;

    if (libusb_get_config_descriptor(d, 0, &cfg)) { printf("no config descriptor\n"); return -1; }

    for (int k = 0; k < cfg->bNumInterfaces; k++) {
        const struct libusb_interface *iface = &cfg->interface[k];
        if (iface->num_altsetting < 1) continue;
        const struct libusb_interface_descriptor *id = &iface->altsetting[0];
        for (int i = 0; i < id->bNumEndpoints; i++) {
            const struct libusb_endpoint_descriptor *ep = &id->endpoint[i];
            if (ep->bmAttributes != 2) continue;   /* bulk only */
            if (ep->bEndpointAddress & 0x80) ep_in = ep->bEndpointAddress;
            else ep_out = ep->bEndpointAddress;
        }
        if (ep_in >= 0 && ep_out >= 0) { iface_num = id->bInterfaceNumber; break; }
    }
    libusb_free_config_descriptor(cfg);

    if (ep_in < 0 || ep_out < 0) { printf("no bulk endpoint pair found\n"); return -1; }
    printf("bulk endpoints: IN 0x%02x OUT 0x%02x (interface %d)\n", ep_in, ep_out, iface_num);

    if (libusb_kernel_driver_active(h, iface_num) > 0) {
        printf("kernel driver active -> detaching (the FAT volume will disappear)\n");
        if (libusb_detach_kernel_driver(h, iface_num)) { printf("detach failed\n"); return -1; }
    }
    if (libusb_claim_interface(h, iface_num)) { printf("claim failed\n"); return -1; }
    return 0;
}

static int bulk_out(libusb_device_handle *h, const unsigned char *p, int n)
{
    int sent = 0, rc = libusb_bulk_transfer(h, ep_out, (unsigned char *)p, n, &sent, TIMEOUT);
    if (rc) { printf("  OUT failed: %s\n", libusb_strerror(rc)); return -1; }
    return sent;
}

static int bulk_in(libusb_device_handle *h, unsigned char *p, int n)
{
    int got = 0, rc = libusb_bulk_transfer(h, ep_in, p, n, &got, TIMEOUT);
    if (rc) { printf("  IN failed: %s\n", libusb_strerror(rc)); return -1; }
    return got;
}

static int send_usbc(libusb_device_handle *h, unsigned tag, unsigned cdb_len,
                     const unsigned char *cdb16, uint32_t data_len, int want_data)
{
    unsigned char p[USBC_LEN] = {0};

    memcpy(p, "USBC", 4);
    put32(p + 4, tag);
    put32(p + 8, data_len);
    p[12] = want_data ? 0x80 : 0x00;
    p[13] = 0;
    p[14] = cdb_len;
    memcpy(p + 15, cdb16, 16);

    printf("--> USBC tag=%u cdb_len=%u data_len=%u recv=%d cdb:", tag, cdb_len, data_len, want_data);
    for (unsigned i = 0; i < cdb_len; i++) printf(" %02x", cdb16[i]);
    printf("\n");
    int rc = bulk_out(h, p, USBC_LEN);
    return rc < 0 ? -1 : 0;
}

static int recv_data(libusb_device_handle *h, unsigned char *buf, int n)
{
    int got = bulk_in(h, buf, n);
    if (got < 0) return -1;
    printf("<-- data (%d bytes):\n", got);
    hexdump(buf, got);
    return got;
}

static int recv_usbs(libusb_device_handle *h, unsigned tag)
{
    unsigned char p[USBS_LEN] = {0};
    int got = bulk_in(h, p, USBS_LEN);
    if (got < 0) return -1;
    if (got < USBS_LEN || memcmp(p, "USBS", 4)) {
        printf("<-- unexpected (%d bytes):\n", got);
        hexdump(p, got);
        return -1;
    }
    printf("<-- USBS tag=%u (sent %u) residue=%u status=%u\n",
           le32(p + 4), tag, le32(p + 8), p[12]);
    return le32(p + 4) == tag ? 0 : -1;
}

/* SCSI INQUIRY: cdb_len 6, cdb[0]=0x12, BE16 length at cdb[3..4].
 * Some units answer with a USBS status packet instead of data; status 2 =
 * command rejected. Try tag 0 then tag 1. */
static int cmd_inquiry(libusb_device_handle *h)
{
    unsigned char cdb[16] = {0}, data[0x24] = {0};
    cdb[0] = 0x12; cdb[3] = 0x00; cdb[4] = 0x24;

    for (unsigned t = 0; t < 2; t++) {
        int got;
        if (send_usbc(h, t, 6, cdb, 0x24, 1)) return -1;
        got = bulk_in(h, data, 0x24);
        if (got < 0) { printf("inquiry tag=%u: no reply\n", t); continue; }
        if (got >= USBS_LEN && !memcmp(data, "USBS", 4)) {
            printf("inquiry tag=%u: rejected, status=%u\n", t, data[12]);
            continue;
        }
        printf("inquiry tag=%u: data (%d bytes):\n", t, got);
        hexdump(data, got);
        return recv_usbs(h, t);
    }
    return -1;
}

/* ADFU info: cdb_len 16, cdb[0]=0xcc, cdb[7]=reply length (0x12) */
static int cmd_info(libusb_device_handle *h)
{
    unsigned char cdb[16] = {0}, data[0x12] = {0};
    cdb[0] = 0xcc; cdb[7] = 0x12;
    if (send_usbc(h, 0, 16, cdb, 0x12, 1)) return -1;
    int got = bulk_in(h, data, 0x12);
    if (got < 0) { printf("info: no reply\n"); return -1; }
    if (got >= USBS_LEN && !memcmp(data, "USBS", 4)) {
        printf("info: rejected, status=%u\n", data[12]);
        return -1;
    }
    printf("<-- data (%d bytes):\n", got);
    hexdump(data, got);
    int rc = recv_usbs(h, 0);
    if (got >= 9 && !memcmp(data, "\0CADFUD", 7)) {
        unsigned id = (data[7] << 8) | data[8];
        printf("ADFUD present, chip id 0x%04x -> ", id);
        if (id == 0x10d6) printf("ATJ2127 (MIPS)\n");
        else if (id == 0x3051) printf("ATJ2157 (ARM)\n");
        else printf("unknown (not in actions_flash table)\n");
    } else {
        printf("no CADFUD header in reply\n");
    }
    return rc;
}

/* Mode switch: 0xcc len=11 -> "ACTIONSUSBD", then 0xcb 0x21 len=2 -> ff 00 */
static int cmd_reset(libusb_device_handle *h)
{
    unsigned char cdb[16] = {0}, data[11] = {0};

    cdb[0] = 0xcc; cdb[7] = 11;
    if (send_usbc(h, 0, 16, cdb, 11, 1)) return -1;
    int got = recv_data(h, data, 11);
    if (got != 11 || memcmp(data, "ACTIONSUSBD", 11)) {
        printf("reset step 1: unexpected response\n");
        return -1;
    }
    if (recv_usbs(h, 0)) return -1;

    memset(cdb, 0, 16);
    cdb[0] = 0xcb; cdb[1] = 0x21; cdb[7] = 2;
    if (send_usbc(h, 0, 16, cdb, 2, 1)) return -1;
    unsigned char d2[2] = {0};
    got = recv_data(h, d2, 2);
    if (got != 2 || d2[0] != 0xff || d2[1] != 0x00)
        printf("reset step 2: unexpected response\n");
    if (recv_usbs(h, 0)) return -1;

    printf("reset sent; re-run 'status' to confirm the device reappeared in ADFU mode\n");
    return 0;
}

/* ADFU op wrapper: cdb[0]=0xcd, cmd LE at cdb[1..4], len LE at cdb[5..8],
 * addr LE at cdb[9..12]. Mirrors actions_cmd() in the reference client. */
static int send_adfu(libusb_device_handle *h, uint32_t cmd, uint32_t len,
                     uint32_t addr, int want_data, uint32_t data_len)
{
    unsigned char cdb[16] = {0};
    cdb[0] = 0xcd;
    put32(cdb + 1, cmd);
    put32(cdb + 5, len);
    put32(cdb + 9, addr);
    return send_usbc(h, 0, 16, cdb, data_len, want_data);
}

/* READRAM (0x93): reply is <len> payload bytes followed by a 13-byte USBS. */
static int cmd_read_mem(libusb_device_handle *h, uint32_t addr, uint32_t size,
                        unsigned step, const char *fn)
{
    FILE *fo = fopen(fn, "wb");
    unsigned char tmp[4096];
    uint32_t done = 0;

    if (!fo) { printf("cannot open %s\n", fn); return -1; }
    if (!step) step = 0x200;              /* endpoint max packet size */
    if (step > sizeof tmp) step = sizeof tmp;

    printf("read_mem addr=0x%08x size=0x%x step=0x%x -> %s\n", addr, size, step, fn);
    while (done < size) {
        uint32_t n = size - done;
        if (n > step) n = step;

        if (send_adfu(h, 0x93, n, addr + done, 1, n)) break;

        if (readn(h, tmp, n) != (int)n) {
            printf("short payload at 0x%08x\n", addr + done);
            break;
        }
        if (fwrite(tmp, 1, n, fo) != n) { printf("write failed\n"); break; }

        unsigned char st[USBS_LEN];
        if (readn(h, st, USBS_LEN) != USBS_LEN) { printf("no USBS status\n"); break; }
        if (memcmp(st, "USBS", 4)) {
            printf("bad status packet:\n"); hexdump(st, USBS_LEN); break;
        }
        if (st[12]) {
            printf("READRAM rejected at 0x%08x: status=%u\n", addr + done, st[12]);
            break;
        }
        done += n;
        if (!(done % 0x4000)) printf("  ...0x%x\n", done);
    }
    fclose(fo);
    printf("read_mem: read 0x%x of 0x%x\n", done, size);
    return done == size ? 0 : -1;
}

/* LFI / NAND read: CMD_ADFU_FLASH (0x10), length in 512-byte pages,
 * page address ORed with 0x80<<24. Mirrors dump_lfi() in the reference client.
 * Arguments here are byte addresses/sizes; they must be aligned by 512. */
static int cmd_lfi(libusb_device_handle *h, uint32_t baddr, uint32_t bsize, const char *fn)
{
    FILE *fo = fopen(fn, "wb");
    unsigned char tmp[512];
    uint32_t pages_done = 0, pages_total;

    if (baddr & 0x1ff || bsize & 0x1ff) { printf("addr and size must be aligned by 512\n"); return -1; }
    if (!fo) { printf("cannot open %s\n", fn); return -1; }

    pages_total = bsize >> 9;
    printf("lfi: page 0x%x for 0x%x page(s) (bytes 0x%x +0x%x) -> %s\n",
           baddr >> 9, pages_total, baddr, bsize, fn);

    while (pages_done < pages_total) {
        uint32_t n0 = pages_total - pages_done;      /* pages in this request */
        uint32_t page = (baddr >> 9) + pages_done;
        uint32_t nbytes = n0 << 9;
        unsigned char st[USBS_LEN];

        if (n0 > 1) n0 = 1;                            /* stock firmware: one page per round trip */
        nbytes = n0 << 9;

        if (send_adfu(h, 0x10, n0, page | (0x80u << 24), 1, nbytes)) break;
        if (readn(h, tmp, nbytes) != (int)nbytes) { printf("short payload at page 0x%x\n", page); break; }
        if (fwrite(tmp, 1, nbytes, fo) != nbytes) { printf("write failed\n"); break; }
        if (readn(h, st, USBS_LEN) != USBS_LEN) { printf("no USBS status\n"); break; }
        if (memcmp(st, "USBS", 4) || st[12]) {
            printf("FLASH read rejected at page 0x%x: status=%u\n", page, st[12]);
            break;
        }
        pages_done += n0;
        if (!(pages_done % 0x100)) printf("  ...0x%x page(s)\n", pages_done);
    }
    fclose(fo);
    printf("lfi: read 0x%x page(s) of 0x%x\n", pages_done, pages_total);
    return pages_done == pages_total ? 0 : -1;
}

/* Send an arbitrary SCSI-style CDB inside USBC framing (no 0xcd wrapper).
 * Used to walk the command table found in UHOST.DRV's data segment. */
static int cmd_scsi(libusb_device_handle *h, unsigned cdb_len, const unsigned char *cdb16, uint32_t data_len)
{
    unsigned char buf[64] = {0};
    int got;

    if (send_usbc(h, 0, cdb_len, cdb16, data_len, data_len ? 1 : 0)) return -1;
    got = bulk_in(h, buf, (int)(data_len ? data_len : USBS_LEN));
    if (got < 0) { printf("no reply\n"); return -1; }
    if (got >= USBS_LEN && !memcmp(buf, "USBS", 4)) {
        printf("cdb[0]=0x%02x: rejected, status=%u\n", cdb16[0], buf[12]);
        return -1;
    }
    printf("cdb[0]=0x%02x: accepted, %d byte(s):\n", cdb16[0], got);
    hexdump(buf, got);
    return recv_usbs(h, 0);
}

static int is_adfu_mode(unsigned vid, unsigned pid)
{ return vid == pid; }

/* mass-storage PID == vendor PID + 0x2b (10d6->1101, 20d6->2101) */

/* Passive presence check. Sets vid/pid; returns 1 if an Actions device is present. */
static int scan(libusb_context *ctx, unsigned *vid, unsigned *pid)
{
    libusb_device **lst = NULL;
    ssize_t cnt, i;
    int found = 0;

    cnt = libusb_get_device_list(ctx, &lst);
    for (i = 0; i < cnt; i++) {
        struct libusb_device_descriptor d;
        libusb_get_device_descriptor(lst[i], &d);
        for (unsigned k = 0; k < sizeof VENDORS / sizeof *VENDORS; k++)
            if (d.idVendor == VENDORS[k] &&
                (d.idProduct == VENDORS[k] || d.idProduct == VENDORS[k] + 0x2b)) {
                *vid = d.idVendor; *pid = d.idProduct; found = 1;
            }
    }
    libusb_free_device_list(lst, 1);
    return found;
}


/*
 * From ADFU, ask the device to reboot into its firmware (mass-storage mode).
 * This is the 0xcb/0x21 half of the reset sequence, which the ROM accepts, and
 * saves unplugging the unit when a file operation needs the FAT volume.
 */
static int reboot_to_msd(libusb_context *ctx, int tries, int wait_s)
{
    for (int a = 0; a < tries; a++) {
        unsigned vid = 0, pid = 0;
        libusb_device **lst = NULL;
        libusb_device *target = NULL;
        libusb_device_handle *h = NULL;
        ssize_t cnt;
        unsigned char cdb[16] = {0}, d[2] = {0};

        if (!scan(ctx, &vid, &pid)) {
            printf("no Actions device found (10d6/20d6)\n");
            return -1;
        }
        if (!is_adfu_mode(vid, pid)) {
            printf("already in mass-storage mode (%04x:%04x) - nothing to do\n", vid, pid);
            return 0;
        }

        cnt = libusb_get_device_list(ctx, &lst);
        for (ssize_t i = 0; i < cnt; i++) {
            struct libusb_device_descriptor dd;
            libusb_get_device_descriptor(lst[i], &dd);
            for (unsigned k = 0; k < sizeof VENDORS / sizeof *VENDORS; k++)
                if (dd.idVendor == VENDORS[k] &&
                    (dd.idProduct == VENDORS[k] ||
                     dd.idProduct == VENDORS[k] + 0x2b))
                    target = lst[i];
        }
        if (!target) { libusb_free_device_list(lst, 1); continue; }
        if (libusb_open(target, &h)) {
            printf("libusb_open failed (busy or permissions?)\n");
            libusb_free_device_list(lst, 1);
            return -1;
        }
        if (prepare(h) == 0) {
            printf("attempt %d: sending reboot-to-firmware sequence\n", a + 1);
            cdb[0] = 0xcb; cdb[1] = 0x21; cdb[7] = 2;
            if (send_usbc(h, 0, 16, cdb, 2, 1) == 0) {
                int got = recv_data(h, d, 2);
                if (got != 2 || d[0] != 0xff || d[1] != 0x00)
                    printf("  unexpected response (%d bytes)\n", got);
            }
            recv_usbs(h, 0);
        }
        libusb_close(h);
        libusb_free_device_list(lst, 1);

        for (int s = 0; s < wait_s; s++) {
            sleep(1);
            if (!scan(ctx, &vid, &pid)) continue;
            printf("device back after %ds: %04x:%04x -> %s\n", s + 1, vid, pid,
                   is_adfu_mode(vid, pid) ? "ADFU mode" : "mass-storage mode");
            if (!is_adfu_mode(vid, pid)) return 0;
            break;
        }
    }
    printf("could not return to mass-storage mode after %d attempts\n", tries);
    printf("note: this ROM does not implement the reverse switch \u2014 0xcb/0x21 times\n"
           "      out and 0xcc/len11 returns a longer (CADFUD) reply. Power-cycle the\n"
           "      unit (power button only, no replug needed) to get the FAT volume back.\n");
    return -1;
}

/*
 * Send the 0xcc/0xcb reset and wait for the device to come back.
 *
 * The device leaves an ADFU session by rebooting, and can land back in
 * mass-storage mode; so retry and report the mode actually reached instead of
 * telling the user to run 'status' and hope.
 */
static int reset_to_adfu(libusb_context *ctx, int tries, int wait_s)
{
    for (int a = 0; a < tries; a++) {
        unsigned vid = 0, pid = 0;
        libusb_device **lst = NULL;
        libusb_device *target = NULL;
        libusb_device_handle *h = NULL;
        ssize_t cnt;

        if (!scan(ctx, &vid, &pid)) {
            printf("no Actions device found (10d6/20d6)\n");
            return -1;
        }
        if (is_adfu_mode(vid, pid)) {
            printf("already in ADFU mode (%04x:%04x) - nothing to do\n", vid, pid);
            return 0;
        }

        cnt = libusb_get_device_list(ctx, &lst);
        for (ssize_t i = 0; i < cnt; i++) {
            struct libusb_device_descriptor d;
            libusb_get_device_descriptor(lst[i], &d);
            for (unsigned k = 0; k < sizeof VENDORS / sizeof *VENDORS; k++)
                if (d.idVendor == VENDORS[k] &&
                    (d.idProduct == VENDORS[k] ||
                     d.idProduct == VENDORS[k] + 0x2b))
                    target = lst[i];
        }
        if (!target) { libusb_free_device_list(lst, 1); continue; }

        if (libusb_open(target, &h)) {
            printf("libusb_open failed (busy or permissions?)\n");
            libusb_free_device_list(lst, 1);
            return -1;
        }
        if (prepare(h) == 0) {
            printf("attempt %d: sending reset sequence\n", a + 1);
            cmd_reset(h);
        }
        libusb_close(h);
        libusb_free_device_list(lst, 1);

        for (int s = 0; s < wait_s; s++) {
            sleep(1);
            if (!scan(ctx, &vid, &pid)) continue;
            printf("device back after %ds: %04x:%04x -> %s\n", s + 1, vid, pid,
                   is_adfu_mode(vid, pid) ? "ADFU mode" : "mass-storage mode");
            if (is_adfu_mode(vid, pid)) return 0;
            break;   /* came back as mass storage: retry the sequence */
        }
    }
    printf("could not reach ADFU mode after %d attempts\n", tries);
    return -1;
}

int main(int argc, char **argv)
{
    libusb_context *ctx = NULL;
    libusb_device **lst = NULL;
    libusb_device *target = NULL;
    libusb_device_handle *h = NULL;
    struct libusb_device_descriptor dp = {0};
    ssize_t cnt, i;

    const char *cmd = argc > 1 ? argv[1] : "status";

    libusb_init(&ctx);

    if (!strcmp(cmd, "wait")) {
        unsigned vid = 0, pid = 0;
        for (int s = 0; s < 300; s++) {
            if (scan(ctx, &vid, &pid)) {
                printf("device back: %04x:%04x -> %s\n", vid, pid,
                       is_adfu_mode(vid, pid) ? "ADFU mode" : "mass-storage mode");
                if (!is_adfu_mode(vid, pid))
                    printf("run './adfu reset' to switch it into ADFU mode\n");
                break;
            }
            if (!(s % 10)) printf("waiting for device (%ds)\n", s);
            sleep(1);
        }
        libusb_exit(ctx);
        return 0;
    }

    /* 'reset' waits and retries, so it does not need the target lookup below. */
    if (!strcmp(cmd, "reset") || !strcmp(cmd, "reboot")) {
        int rc = reset_to_adfu(ctx, 3, 25);
        libusb_exit(ctx);
        return rc ? 1 : 0;
    }

    /* 'msd' is the opposite direction: ADFU -> mass storage, without replugging. */
    if (!strcmp(cmd, "msd")) {
        int rc = reboot_to_msd(ctx, 3, 25);
        libusb_exit(ctx);
        return rc ? 1 : 0;
    }

    cnt = libusb_get_device_list(ctx, &lst);
    for (i = 0; i < cnt; i++) {
        struct libusb_device_descriptor d;
        libusb_get_device_descriptor(lst[i], &d);
        for (unsigned k = 0; k < sizeof VENDORS / sizeof *VENDORS; k++) {
            if (d.idVendor == VENDORS[k] &&
                (d.idProduct == VENDORS[k] || d.idProduct == VENDORS[k] + 0x2b)) {
                target = lst[i];
                dp = d;
            }
        }
    }
    if (!target) {
        printf("no Actions Semiconductor device found (10d6/20d6)\n");
        printf("the unit is unplugged - replug it, then run './adfu wait'\n");
        libusb_free_device_list(lst, 1); libusb_exit(ctx);
        return 1;
    }

    printf("found %04x:%04x bcdDevice=%d.%02d -> %s\n",
           dp.idVendor, dp.idProduct, dp.bcdDevice >> 8, dp.bcdDevice & 0xff,
           is_adfu_mode(dp.idVendor, dp.idProduct) ? "ADFU mode" : "mass-storage mode");

    if (!is_adfu_mode(dp.idVendor, dp.idProduct) && strcmp(cmd, "reset")) {
        printf("device is in mass-storage mode: run './adfu reset' first\n");
        libusb_free_device_list(lst, 1); libusb_exit(ctx);
        return 2;
    }

    if (libusb_open(target, &h)) {
        printf("libusb_open failed (busy or permissions?)\n");
        libusb_free_device_list(lst, 1); libusb_exit(ctx);
        return 1;
    }

    if (!strcmp(cmd, "status")) {
        /* nothing sent: descriptor-only report */
    } else if (prepare(h)) {
        printf("cannot take over the interface\n");
    } else if (!strcmp(cmd, "inquiry")) {
        cmd_inquiry(h);
    } else if (!strcmp(cmd, "info")) {
        cmd_info(h);
    } else if (!strcmp(cmd, "reset")) {
        cmd_reset(h);
    } else if (!strcmp(cmd, "read_mem")) {
        if (argc <= 3) {
            printf("usage: adfu read_mem <addr> <size> [path]\n");
        } else {
            char def[64];
            const char *path = argc > 4 ? argv[4] : NULL;
            if (!path) {
                snprintf(def, sizeof def, "mem_%08x.bin",
                         (unsigned)strtoull(argv[2], NULL, 0));
                path = def;
            }
            cmd_read_mem(h, (uint32_t)strtoull(argv[2], NULL, 0),
                         (uint32_t)strtoull(argv[3], NULL, 0), 0, path);
        }
    } else if (!strcmp(cmd, "lfi")) {
        if (argc <= 3) {
            printf("usage: adfu lfi <byte_addr> <byte_size> [path]\n");
        } else {
            char def[64];
            uint32_t a = (uint32_t)strtoull(argv[2], NULL, 0);
            uint32_t s = (uint32_t)strtoull(argv[3], NULL, 0);
            const char *path = argc > 4 ? argv[4] : NULL;
            if (!path) {
                snprintf(def, sizeof def, "lfi_%08x.bin", a);
                path = def;
            }
            cmd_lfi(h, a, s, path);
        }
    } else if (!strcmp(cmd, "scsi")) {
        /* scsi <cdb_len> <hex cdb> [data_len] */
        if (argc <= 3) { printf("usage: adfu scsi <cdb_len> <hex-cdb> [data_len]\n"); }
        else {
            unsigned char cdb16[16] = {0};
            unsigned clen = (unsigned)strtoul(argv[2], NULL, 0);
            const char *hexs = argv[3];
            unsigned i;
            for (i = 0; i + 1 < strlen(hexs) && i / 2 < 16; i += 2) {
                char tmp[3] = { hexs[i], hexs[i+1], 0 };
                cdb16[i / 2] = (unsigned)strtoul(tmp, NULL, 16);
            }
            uint32_t dl = argc > 4 ? (uint32_t)strtoull(argv[4], NULL, 0) : 0;
            cmd_scsi(h, clen, cdb16, dl);
        }
    } else {
        printf("usage: %s [status|wait|inquiry|info|reset|reboot|msd|read_mem|lfi|scsi]\n", argv[0]);
    }

    libusb_close(h);
    libusb_free_device_list(lst, 1);
    libusb_exit(ctx);
    return 0;
}
