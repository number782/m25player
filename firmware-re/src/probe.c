/* Phase 1 recon: strictly passive.
 * Finds the Actions Semiconductor device (10d6:10d6), dumps the resolved
 * descriptor, and issues SCSI INQUIRY (opcode 0x12) over Bulk-Only Transport.
 * Nothing here writes to the device.
 */
#include <libusb-1.0/libusb.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define VENDOR  0x10d6
#define PRODUCT 0x10d6
#define EP_IN   0x81
#define EP_OUT  0x02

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

static void dump_descriptor(libusb_device *d)
{
    struct libusb_device_descriptor dp;
    struct libusb_config_descriptor *cfg = NULL;

    if (libusb_get_device_descriptor(d, &dp)) { printf("no device descriptor\n"); return; }

    printf("idVendor=0x%04x idProduct=0x%04x bcdDevice=%d.%02d bcdUSB=%d.%02d\n",
           dp.idVendor, dp.idProduct, dp.bcdDevice >> 8, dp.bcdDevice & 0xff,
           dp.bcdUSB >> 8, dp.bcdUSB & 0xff);
    printf("class=0x%02x subclass=0x%02x protocol=0x%02x bMaxPacketSize0=%d numCfg=%d\n",
           dp.bDeviceClass, dp.bDeviceSubClass, dp.bDeviceProtocol,
           dp.bMaxPacketSize0, dp.bNumConfigurations);

    if (libusb_get_active_config_descriptor(d, &cfg)) { printf("no active config\n"); return; }

    for (int j = 0; j < cfg->bNumInterfaces; j++) {
        const struct libusb_interface *iface = &cfg->interface[j];
        printf("interface[%d] numAlt=%d\n", j, iface->num_altsetting);
        for (int a = 0; a < iface->num_altsetting; a++) {
            const struct libusb_interface_descriptor *id = &iface->altsetting[a];
            printf("  alt[%d] class=0x%02x sub=0x%02x proto=0x%02x nEP=%d\n",
                   a, id->bInterfaceClass, id->bInterfaceSubClass,
                   id->bInterfaceProtocol, id->bNumEndpoints);
            for (int e = 0; e < id->bNumEndpoints; e++) {
                const struct libusb_endpoint_descriptor *ep = &id->endpoint[e];
                printf("    ep 0x%02x attrs=0x%02x mps=%d interval=%d\n",
                       ep->bEndpointAddress, ep->bmAttributes,
                       ep->wMaxPacketSize, ep->bInterval);
            }
        }
    }
    libusb_free_config_descriptor(cfg);
}

/* Bulk-Only Transport round trip: CDB out, response in. */
static int bot(libusb_device_handle *h, const unsigned char *cdb, size_t cdblen,
               unsigned char *resp, size_t resplen, int timeout)
{
    int sent = 0, got = 0, rc;

    printf("  CDB (%zu bytes):\n", cdblen);
    hexdump(cdb, cdblen);

    rc = libusb_bulk_transfer(h, EP_OUT, (unsigned char *)cdb, (int)cdblen, &sent, timeout);
    if (rc) { printf("  OUT failed: %s\n", libusb_strerror(rc)); return -1; }
    printf("  OUT accepted %d byte(s)\n", sent);

    rc = libusb_bulk_transfer(h, EP_IN, resp, (int)resplen, &got, timeout);
    if (rc) { printf("  IN failed: %s\n", libusb_strerror(rc)); return -1; }
    printf("  IN returned %d byte(s):\n", got);
    hexdump(resp, got);
    return got;
}

int main(void)
{
    libusb_context *ctx = NULL;
    libusb_device **lst = NULL;
    ssize_t cnt, i;

    if (libusb_init(&ctx)) { printf("libusb_init failed\n"); return 1; }

    cnt = libusb_get_device_list(ctx, &lst);
    for (i = 0; i < cnt; i++) {
        libusb_device *d = lst[i];
        struct libusb_device_descriptor dp;
        libusb_device_handle *h = NULL;

        libusb_get_device_descriptor(d, &dp);
        if (dp.idVendor != VENDOR || dp.idProduct != PRODUCT)
            continue;

        printf("=== target: bus %u ===\n", libusb_get_bus_number(d));
        dump_descriptor(d);

        if (libusb_open(d, &h)) { printf("open failed\n"); break; }

        {
            unsigned char cdb[36] = {0};
            unsigned char resp[256] = {0};
            cdb[0] = 0x12;   /* SCSI INQUIRY - read-only */
            cdb[4] = 0x00;   /* vendor-specific id length */
            cdb[8] = 0x00;   /* expected vendor id length */
            cdb[7] = 36;     /* transfer length */
            bot(h, cdb, sizeof cdb, resp, sizeof resp, 5000);
        }

        libusb_close(h);
        break;
    }

    libusb_free_device_list(lst, 1);
    libusb_exit(ctx);
    return 0;
}
