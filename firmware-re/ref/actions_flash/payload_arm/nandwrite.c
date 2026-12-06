/*
 * NAND erase / program self-test payload for the ATJ2157 (ARM).
 *
 * The read path is a *verbatim port* of ref/actions_flash/payload_arm/nandread.c
 * (its `nand_read`), because that is the only implementation known to produce
 * correct data on this unit. Reads must agree with `nandread` byte-for-byte
 * before any write result can be trusted.
 *
 * Erase and page-program sequences are recovered from BREC
 * (notes/70-hello-menu.md sections 33-36):
 *
 *   erase   0x18=page(block*256), 0x20=0xd060, 0x24=0x6068, 0x38|=1, wait
 *   program 0x18=page, 0x14=col, 0x20=0x80, 0x24=0x6c,
 *           0x28=0x8585, 0x2c=0x7565, 0x30=0x10, 0x34=0x60,
 *           0x4c/0x50 = 8 bytes of page user data, 0x38|=3,
 *           then system DMA channel at 0xc0070400 feeds the NAND data register.
 *
 * Control block (little endian) at CMDBLK:
 *   +0x00 u32 mode      0 = read only, 1 = erase + program + verify
 *   +0x04 u32 page      page index (block * 256 + page-in-block)
 *   +0x08 u32 pattern   32-bit pattern written for the write test
 *
 * Results are written to OUT (0x124008) and returned, so `exec_ret` prints them.
 * MODE 0 IS READ-ONLY.
 */

#include <stdint.h>

#define MEM4(a)        (*(volatile uint32_t *)(a))
#define MEM2(a)        (*(volatile uint16_t *)(a))

#define NAND_BASE      0xc0150000u
#define NAND_REG(x)    MEM4(NAND_BASE + (x))
#define DMA_BASE       0xc0070000u
#define DMA_REG(x)     MEM4(DMA_BASE + (x))

#define CMDBLK         0x11ffe0u
#define PAGEBUF        0x11a000u
#define VERIFYBUF      0x11a800u   /* DMA only reaches the 0x11a000 window */
#define OUT            0x124008u
#define BSELCODE       MEM4(CMDBLK + 0xc)

typedef struct {
	uint32_t rowaddr;
	void *buf;
	uint32_t readmsk;
	uint8_t udata[8];
} nand_args_t;

typedef struct {
	uint8_t psec, b1, b2, rsize, b4, b5, cmd_fe, unused;
	uint16_t h8, psize;
} nand_conf_t;

#define nand_args ((nand_args_t *)0x100920u)
#define nand_conf ((nand_conf_t *)0x100934u)

#define DEF_FN(addr, ret, name, args) \
	static ret (*const name) args = (ret (*)args)((addr) | 1)

DEF_FN(0x4ca0, int, wait_bits, (uint32_t, uint32_t, uint32_t, unsigned));
DEF_FN(0x2620, void, device_reset, (uint32_t, uint32_t));
DEF_FN(0x26d8, void, nand_clean, (void));
DEF_FN(0x2704, void, nand_power, (int, int, int));
DEF_FN(0x1430, void, nand_init, (void));
DEF_FN(0x2638, void, nand_reset, (void));
DEF_FN(0x17ec, int, read_mbrec, (void));

#define RTC_BASE 0xc0030000u

static void wd_clear(void)
{
	MEM4(RTC_BASE + 0x1c) = 0x1d;
}

/*
 * Full initialisation, mirroring nandread.c's entry_main (flags 1 then 2).
 * Skipping this is why a bare nand_init() + read returned rc=1: read_mbrec()
 * derives the geometry and leaves the controller in the right state.
 */
#define REG_SAVE_AREA 0x100000u

/*
 * Faithful port of nandread.c's entry_main init (flags 1 then 2).
 *
 * The part that was missing here and made every previous measurement wrong:
 * nandread stores 0x11a000 in REG_SAVE_AREA *before* nand_init()/read_mbrec(),
 * so read_mbrec() deposits the boot record at 0x11a000, and then it derives the
 * NAND geometry from THAT copy (mbrec[5..15]).  Without this the payload ran on
 * whatever stale values happened to sit at the nand_conf address, which reads
 * pages with a shifted/misaligned layout and reports the wrong user data.
 */
static int nand_setup(void)
{
	unsigned i;
	int ret;
	uint8_t *mbrec = (uint8_t *)PAGEBUF;

	MEM4(REG_SAVE_AREA) = PAGEBUF;

	nand_init();
	ret = read_mbrec();
	if (ret)
		return ret;

	wd_clear();
	NAND_REG(8) &= ~0xf0u;
	NAND_REG(0x38) &= ~0x1cu;
	NAND_REG(0x38) |= 0x9cu;
	NAND_REG(0) |= 0x100u;
	NAND_REG(0) &= ~0x78u;
	NAND_REG(0) |= 9u;
	nand_reset();
	for (i = 0; i < 0x500 * 2; i++)
		__asm__ __volatile__("");

	if (mbrec[0x3c0] == 3) {
		NAND_REG(0x20) = 0x38u;
		NAND_REG(0x24) = 0x62u;
		NAND_REG(0x38) |= 1u;
		while ((int32_t)NAND_REG(4) < 0)
			;
	}

	/* geometry straight from the boot record, as nandread does */
	nand_conf->psec   = mbrec[5];
	nand_conf->b1     = mbrec[6];
	nand_conf->b2     = mbrec[7];
	nand_conf->rsize  = mbrec[8];
	nand_conf->b4     = mbrec[9];
	nand_conf->b5     = mbrec[10];
	nand_conf->cmd_fe = mbrec[11];
	nand_conf->h8     = *(uint16_t *)&mbrec[12];
	nand_conf->psize  = *(uint16_t *)&mbrec[14];

	if (NAND_REG(0) & 0x2000u)
		nand_conf->cmd_fe = 1;
	if (nand_conf->h8 == 0xc0)
		nand_conf->h8 = 0x100;

	return 0;
}

/* Values decoded from mbrec0.bin and confirmed against the dumped struct. */
static void set_conf(void)
{
	nand_conf->psec = 8;
	nand_conf->b1 = 3;
	nand_conf->b2 = 0x2a;
	nand_conf->rsize = 4;
	nand_conf->b4 = 0x18;
	nand_conf->b5 = 0;
	nand_conf->cmd_fe = 0;
	nand_conf->h8 = 0x100;
	nand_conf->psize = 0x1000;
}

/* Ported from nandread.c: must stay behaviourally identical. */
/* status: 1 = DMA wait failed, 2 = NAND status 0x3f0000 seen, 4 = read ok */
static int nand_read_page(uint32_t page, void *buf, uint32_t *status)
{
	nand_args_t *args = nand_args;
	const nand_conf_t *conf = nand_conf;
	unsigned ret = 4, rsize, udata_size;
	uint8_t *dst;
	uint32_t readmsk, coladdr;
	unsigned i, n;

	args->rowaddr = page;
	args->buf = buf;
	args->readmsk = (2u << (conf->psec - 1)) - 1;
	*(uint32_t *)&args->udata[0] = 0;
	*(uint32_t *)&args->udata[4] = 0;

	rsize = conf->rsize << 8;
	dst = (uint8_t *)args->buf;

	if (!conf->cmd_fe) {
		NAND_REG(0) &= ~0x3000u;
		NAND_REG(0x5c) = 0;
	} else {
		MEM4(0xc01c0048) |= 0x200u;
		NAND_REG(0) &= ~0x3000u;
		NAND_REG(0) |= 0x2000u;
		NAND_REG(0x5c) = 0x84011085u;
	}

	NAND_REG(0x18) = args->rowaddr;
	NAND_REG(0x14) = 0;
	NAND_REG(8) &= ~0x70u;
	NAND_REG(8) |= (uint32_t)(conf->b1 - 1) << 4;
	NAND_REG(0x38) |= 0x84u;
	NAND_REG(8) &= ~0x303u;

	if (!conf->b4)
		NAND_REG(0x38) &= ~4u;

	udata_size = 2;
	if (conf->b4 > 0xc) {
		unsigned tmp = (conf->b4 + 7) >> 4;
		if (tmp > 3)
			tmp = 3;
		NAND_REG(8) |= tmp | 0x100u;
		udata_size = 4;
	}
	NAND_REG(0xc) = udata_size << 8;

	if (conf->b5 >= 3) {
		nand_clean();
		if (status) *status = 1;
		return 1;
	}

	if (conf->b5 == 1) {
		NAND_REG(0x20) = 0x3000a2u;
		NAND_REG(0x24) = 0x626c60u;
	} else {
		NAND_REG(0x20) = 0x3000u;
		NAND_REG(0x24) = 0x626cu;
	}
	NAND_REG(0x38) &= ~2u;
	NAND_REG(0x38) |= 1u;
	wait_bits(NAND_BASE + 4, 1u << 31, 0, 2);
	wait_bits(NAND_BASE + 4, 2, 2, 2);

	n = conf->psec;
	if (conf->rsize == 4)
		n >>= 1;

	readmsk = args->readmsk;
	coladdr = (uint32_t)conf->psize << 16;

	for (i = 0; i < n; i++) {
		NAND_REG(0x14) = coladdr;
		if (readmsk & 1) {
			NAND_REG(0x20) = 0xe005e005u;
			if (conf->b5 == 2)
				NAND_REG(0x24) = 0x5141u;
			else if (conf->b5 == 1)
				NAND_REG(0x24) = 0x717c616cu;
			else
				NAND_REG(0x24) = 0x71746164u;
			NAND_REG(0x38) &= ~2u;
			NAND_REG(0x38) |= 1u;

			DMA_REG(0x100) = 0x98u;
			DMA_REG(0x108) = NAND_BASE + 0x10u;
			DMA_REG(0x110) = (uint32_t)dst;
			DMA_REG(0x118) = rsize;
			DMA_REG(0x104) |= 1u;

			wait_bits(NAND_BASE + 4, 1u << 31, 0, 2);
			if (wait_bits(DMA_BASE + 0x104, 1, 0, 2)) {
				device_reset(2, 0);
				NAND_REG(8) &= ~0xf0u;
				NAND_REG(0x38) &= ~0x1cu;
				NAND_REG(0x38) |= 0xcu;
				NAND_REG(0) |= 0x100u;
				nand_clean();
				NAND_REG(0) &= ~0x78u;
				NAND_REG(0) |= 9u;
				DMA_REG(0x104) &= 0xfeu;
				ret = 1;
				break;
			}
			if ((NAND_REG(4) & 0x3f0000u) == 0x3f0000u)
				ret |= 2;
			dst += rsize;
			if (conf->b4 < 0xd) {
				if (i < 4)
					MEM2(&args->udata[i << 1]) =
						(uint16_t)NAND_REG(0x4c);
			} else if (i < 2) {
				MEM4(&args->udata[i << 2]) = NAND_REG(0x4c);
			}
		}
		readmsk >>= 1;
		coladdr += rsize;
		coladdr += (uint32_t)(udata_size + conf->b2) << 16;
	}

	nand_clean();
	if (status) *status = ret;
	return ret;
}

/* BREC 0x67e8 does power + NAND_REG(0) = (old & ~0x78) | (1 << (cs+3)).
 * Power rails are already up from nand_init(); what matters here is the select. */
static void nand_select_cs(unsigned cs)
{
	uint32_t old = NAND_REG(0);
	NAND_REG(0) = (old & ~0x78u) | (1u << (cs + 3)) | 1u;
}

/* BREC program path: bsel lives in NAND_REG(0x38) bits 8..11,
 * value = (NAND_BASE >> 22) | (code << 8). */
static uint32_t nand_bsel(uint32_t code)
{
	uint32_t r = NAND_REG(0x38) & ~0xf00u;
	uint32_t v = (NAND_BASE >> 22) | ((code & 0xfu) << 8);
	NAND_REG(0x38) = r | v;
	return v;
}

/*
 * Configure the controller for a row operation. This must mirror what the
 * working read path does (see nand_read_page) - register-state diffing
 * (mode 12) showed the old erase config differed in exactly two places:
 *
 *   reg 0x0c   erase left 0x200, read leaves 0x400
 *   reg 0x08   erase left 0x020, read leaves 0x122
 *
 * Both come from the user-data size: this part reports b4 = 0x28 (> 0xc),
 * so it uses *four* 32-bit user-data words and sets reg 8 bit 0x100.
 * The old code hardcoded 2 and never set that bit.
 */
static uint32_t nand_udata_cfg(void)
{
	uint32_t udata_size = 2;

	NAND_REG(8) &= ~0x303u;
	if (nand_conf->b4 > 0xc) {
		uint32_t tmp = ((uint32_t)nand_conf->b4 + 7) >> 4;
		if (tmp > 3)
			tmp = 3;
		NAND_REG(8) |= tmp | 0x100u;
		udata_size = 4;
	}
	NAND_REG(0xc) = udata_size << 8;
	return udata_size;
}

static void nand_cfg(uint32_t page, uint32_t udata_size)
{
	NAND_REG(0x18) = page;
	NAND_REG(0x14) = 0;
	NAND_REG(8) &= ~0x70u;
	NAND_REG(8) |= (uint32_t)(nand_conf->b1 - 1) << 4;
	NAND_REG(0x38) |= 0x84u;
	NAND_REG(8) &= ~0x303u;
	if (udata_size == 0)
		udata_size = nand_udata_cfg();
	else
		NAND_REG(0xc) = udata_size << 8;
}

/* read the chip status register (cmd 0x70). read-only. */
static uint32_t nand_status(void)
{
	uint32_t i, v = 0;

	nand_select_cs(0);
	NAND_REG(0xc) = 8;
	NAND_REG(0x18) = 0;
	NAND_REG(0) &= ~0x100u;
	NAND_REG(8) &= ~0x70u;
	NAND_REG(0x20) = 0x70u;
	NAND_REG(0x24) = 0x69u;
	NAND_REG(0x38) &= ~0xffu;
	NAND_REG(0x38) |= 1u;
	for (i = 0; i < 0x20000; i++)
		if (!(NAND_REG(4) & 0x80000000u)) break;
	for (i = 0; i < 0x20000; i++)
		if (NAND_REG(4) & 0x10u) break;
	if (i < 0x20000) v = NAND_REG(0x10) & 0xffu;
	return v;
}

static uint32_t fsm_asserted, fsm_final;

/*
 * Mode 11: ONFI Block Lock Status (cmd 0x7A).
 * Reads 3 bytes per block: [lock_status, lock_tight_status, reserved]
 *   lock_status bit 0 = locked, bit 1 = lock-tight
 *   lock_tight_status bit 0 = lock-tight enabled
 * page arg = starting block index, pattern arg = number of blocks to check
 */
void mode11_block_lock_status(uint32_t page, uint32_t pattern, uint8_t *out)
{
	uint32_t start_block = page;
	uint32_t num_blocks = pattern ? pattern : 16;
	uint8_t *buf = (uint8_t *)PAGEBUF;
	unsigned k, b;

	if (num_blocks > 64) num_blocks = 64;

	for (k = 0; k < num_blocks; k++) {
		uint32_t block = start_block + k;
		uint32_t page_addr = block * 256u;

		nand_select_cs(0);
		NAND_REG(0xc) = 3;              /* expect 3 bytes per block */
		NAND_REG(0x18) = page_addr;
		NAND_REG(0) &= ~0x100u;
		NAND_REG(8) &= ~0x70u;
		NAND_REG(0x20) = 0x7au;        /* READ BLOCK LOCK STATUS */
		NAND_REG(0x24) = 0x69u;
		NAND_REG(0x38) &= ~0xffu;
		NAND_REG(0x38) |= 1u;

		/* wait for FSM to complete */
		for (b = 0; b < 0x20000; b++)
			if (!(NAND_REG(4) & 0x80000000u)) break;
		for (b = 0; b < 0x20000; b++)
			if (NAND_REG(4) & 0x10u) break;

		/* read 3 bytes from NAND data register */
		buf[k * 3 + 0] = NAND_REG(0x10) & 0xff;        /* lock status */
		buf[k * 3 + 1] = NAND_REG(0x10) & 0xff;        /* lock-tight status */
		buf[k * 3 + 2] = NAND_REG(0x10) & 0xff;        /* reserved */
	}

	/* copy results to output */
	for (k = 0; k < num_blocks * 3; k++)
		out[0x50 + k] = buf[k];
	MEM4(&out[0x4c]) = num_blocks;
	out[0x48] = 'B'; out[0x49] = 'L'; out[0x4a] = 'K';
}

/*
 * Start of an FSM is only proven if NAND_REG(4) bit31 goes SET.  Waiting for it to
 * be clear "succeeds" instantly when the command was never accepted, which is how
 * earlier runs produced meaningless results.
 *   1 = command accepted (bit31 asserted, then cleared)
 *   0 = never asserted -> the command was not accepted at all
 */
static int fsm_run(unsigned spins)
{
	unsigned i;

	fsm_asserted = 0;
	for (i = 0; i < spins; i++) {
		if (NAND_REG(4) & 0x80000000u) { fsm_asserted = 1; break; }
	}
	if (!fsm_asserted) {
		fsm_final = NAND_REG(4);
		return 0;
	}
	for (i = 0; i < 0x400000; i++) {
		if (!(NAND_REG(4) & 0x80000000u)) {
			fsm_final = NAND_REG(4);
			return 1;
		}
	}
	fsm_final = NAND_REG(4);
	return 2;   /* asserted but never cleared */
}

static int nand_erase_block(uint32_t block)
{
	uint32_t page = block * 256u;

	nand_select_cs(0);
	nand_cfg(page, 0);	/* 0 = derive from b4, as the read path does */
	nand_bsel(BSELCODE);

	/* same preamble the read path uses before starting an FSM */
	NAND_REG(0) &= ~0x3000u;
	NAND_REG(0x5c) = 0;

	NAND_REG(8) = (NAND_REG(8) & ~0x70u) | 0x20u;
	NAND_REG(0x18) = page;
	NAND_REG(0x20) = 0xd060u;
	NAND_REG(0x24) = 0x6068u;
	NAND_REG(0x38) &= ~2u;          /* clear before start, like nand_read */
	NAND_REG(0x38) |= 1u;
	return fsm_run(0x20000);
}

/* DMA needs physical addresses: DRAM 0x200000..0x207fff -> 0x10000000.. */
static uint32_t dma_addr(const void *p)
{
	uint32_t a = (uint32_t)p;
	if (a >= 0x200000u && a < 0x208000u)
		a += 0xfe00000u;
	return a;
}

static void nand_program_page(uint32_t page, const void *data, uint32_t len,
			      const uint8_t *udata)
{
	uint32_t u0 = MEM4(&udata[0]);
	uint32_t u1 = MEM4(&udata[4]);

	nand_select_cs(0);
	nand_cfg(page, 0);	/* same udata config as the read path */
	nand_bsel(BSELCODE);
	NAND_REG(8) = (NAND_REG(8) & ~0x70u) | 0x20u;
	NAND_REG(0x18) = page;	/* rowaddr */
	NAND_REG(0x14) = 0;	/* coladdr */
	NAND_REG(0x20) = 0x80u;	/* PAGE PROGRAM */
	NAND_REG(0x24) = 0x6cu;
	NAND_REG(0x28) = 0x8585u;
	NAND_REG(0x2c) = 0x7565u;
	NAND_REG(0x30) = 0x10u;
	NAND_REG(0x34) = 0x60u;
	NAND_REG(0x4c) = u0;
	NAND_REG(0x50) = u1;
	NAND_REG(0x38) |= 3u;

	DMA_REG(0x400) = 0x9800u;
	DMA_REG(0x408) = dma_addr(data);
	DMA_REG(0x410) = NAND_BASE + 0x10u;
	DMA_REG(0x418) = len & 0xffffu;
	DMA_REG(0x404) = 1u;
	while (DMA_REG(0x404) & 0x80000000u)
		;

	fsm_run(0x20000);
}

void *entry_main(void)
{
	uint32_t mode = MEM4(CMDBLK + 0);
	uint32_t page = MEM4(CMDBLK + 4);
	uint32_t pattern = MEM4(CMDBLK + 8);
	uint8_t *out = (uint8_t *)OUT;
	uint8_t saved[8];
	uint32_t i, len = 0x1000;
	int rc;
	uint32_t st0 = 0;
	void *retp = (void *)OUT;
	uint32_t retn = 0x60;

	for (i = 0; i < 0x100; i++)
		out[i] = 0;

	out[0] = 'N';
	out[1] = 'W';
	MEM4(&out[4]) = mode;
	MEM4(&out[8]) = page;

	/* read_mbrec() fills nand_conf; set_conf() is only a fallback shape. */
	set_conf();
	rc = nand_setup();
	*(int32_t *)&out[0x4c] = rc;

	{
		uint32_t st = 0;
		unsigned n = mode == 2 ? (pattern > 48 ? 48 : pattern) : 1;

		/* mode 2: scan a run of pages and classify each one */
		if (mode == 2) {
			for (i = 0; i < n; i++) {
				uint32_t k, blank = 1, ublank = 1;
				st = 0;
				nand_read_page(page + i, (void *)PAGEBUF, &st);
				for (k = 0; k < 0x200; k++)
					if (((uint8_t *)PAGEBUF)[k] != 0xff) { blank = 0; break; }
				for (k = 0; k < 8; k++)
					if (nand_args->udata[k] != 0xff) { ublank = 0; break; }
				out[0x50 + i] = (uint8_t)(st | (blank ? 8 : 0) |
							  (ublank ? 16 : 0));
			}
			MEM4(&out[0x4c]) = n;
			goto done;
		}
	}

	if (mode == 10) {
		/* poisoned-buffer read test: prove the transfer actually lands.
		 * Fill the buffer with 0xA5, read a page, and report what is there. */
		uint32_t rst;

		/* page 0xfe000 = LFI start, first word must be 0x0ff0aa55 */
		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0xa5;
		rst = 0;
		nand_read_page(0xfe000u, (void *)PAGEBUF, &rst);
		*(uint32_t *)&out[0x50] = rst;
		for (i = 0; i < 16; i++) out[0x54 + i] = ((uint8_t *)PAGEBUF)[i];
		*(uint32_t *)&out[0x64] = MEM4((char *)PAGEBUF + 0x800);

		/* page 0 = boot record area, different content */
		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0x5a;
		rst = 0;
		nand_read_page(0, (void *)PAGEBUF, &rst);
		*(uint32_t *)&out[0x68] = rst;
		for (i = 0; i < 16; i++) out[0x6c + i] = ((uint8_t *)PAGEBUF)[i];
		goto done;
	}

	if (mode == 9) {
		/* calibrate the status byte: read it idle, after a known-good page read,
		 * then again. If it never changes, 0xE0 is just the idle value and bit7
		 * is not a /WP indication. */
		uint32_t s0 = nand_status();
		uint32_t rst = 0;
		uint32_t s1, s2;

		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0;
		rst = 0;
		nand_read_page(0xfe000u, (void *)PAGEBUF, &rst);     /* known-good LFI page */
		s1 = nand_status();
		s2 = nand_status();

		*(uint32_t *)&out[0x50] = s0;
		*(uint32_t *)&out[0x54] = s1;
		*(uint32_t *)&out[0x58] = s2;
		*(uint32_t *)&out[0x5c] = rst;                 /* read status bits */
		*(uint32_t *)&out[0x60] = MEM4(PAGEBUF);       /* first word of the page */
		*(uint32_t *)&out[0x64] = MEM4(VERIFYBUF);     /* control: unusable buffer? */
		goto done;
	}

	if (mode == 8) {
		/* GPIO sweep: make each pin an output, drive it high then low, and read
		 * the NAND status after each. Looking for status bit7 (/WP) to clear.
		 * Every pin is restored immediately after its test. */
		uint32_t outen = MEM4(0xc01c0200u);
		unsigned pin;

		for (pin = 0; pin < 48; pin++) {
			uint32_t bit = 1u << pin;

			MEM4(0xc01c0200u) = outen | bit;   /* output enable */
			MEM4(0xc01c0210u) = bit;           /* drive high */
			for (i = 0; i < 0x400; i++) __asm__ __volatile__("");
			out[0x50 + pin] = (uint8_t)nand_status();
			MEM4(0xc01c0220u) = bit;           /* drive low */
			for (i = 0; i < 0x400; i++) __asm__ __volatile__("");
			out[0x80 + pin] = (uint8_t)nand_status();
			MEM4(0xc01c0200u) = outen;         /* restore */
		}
		MEM4(&out[0x4c]) = 48;
		goto done;
	}

	if (mode == 7) {
		/* pulse a pad register and watch the NAND status: pad index = page,
		 * value = pattern.  Restores the pad afterwards. */
		uint32_t padreg = 0xc01c0004u + page * 4u;
		uint32_t old = MEM4(padreg);
		uint32_t s_before = nand_status();

		MEM4(padreg) = pattern;
		for (i = 0; i < 0x8000; i++)
			__asm__ __volatile__("");
		{
			uint32_t s_after = nand_status();
			MEM4(padreg) = old;                 /* always restore */
			*(uint32_t *)&out[0x50] = old;
			*(uint32_t *)&out[0x54] = s_before;
			*(uint32_t *)&out[0x58] = s_after;
			*(uint32_t *)&out[0x5c] = MEM4(padreg);
		}
		goto done;
	}

	if (mode == 5) {
		*(uint32_t *)&out[0x50] = nand_status();   /* status byte */
		*(uint32_t *)&out[0x54] = NAND_REG(4);
		goto done;
	}

	if (mode == 6) {
		/* cycle nand_power() combinations, reading status 0x70 after each.
		 * Looking for status bit7 (write protect) to clear. Read-only. */
		static const uint8_t tab[6][3] = {
			{ 0, 0, 0 }, { 1, 1, 1 }, { 1, 2, 1 },
			{ 3, 2, 1 }, { 4, 3, 2 }, { 4, 4, 3 },
		};
		unsigned k;

		for (k = 0; k < 6; k++) {
			nand_power(tab[k][0], tab[k][1], tab[k][2]);
			for (i = 0; i < 0x4000; i++)
				__asm__ __volatile__("");
			out[0x50 + k] = (uint8_t)nand_status();
		}
		nand_power(3, 2, 1);      /* restore the known-good combination */
		for (i = 0; i < 0x4000; i++)
			__asm__ __volatile__("");
		out[0x58] = (uint8_t)nand_status();
		MEM4(&out[0x4c]) = 6;
		goto done;
	}

	if (mode == 4) {
		/* erase a few blocks at varying magnitudes; report (asserted, final) each.
		 * Blocks chosen well away from the boot area and from the LFI at 0xfe0. */
		static const uint32_t blocks[] = { 0x800, 0x801, 0x1000, 0x1f00, 0x2000 };
		unsigned k;

		for (k = 0; k < sizeof blocks / sizeof *blocks && k < 8; k++) {
			uint32_t st;
			fsm_asserted = 0; fsm_final = 0;
			st = nand_erase_block(blocks[k]);
			MEM4(&out[0x50 + k * 8]) = blocks[k];
			MEM4(&out[0x54 + k * 8]) = (st & 0xff) | (fsm_asserted << 8) |
						   ((fsm_final & 0xff) << 16);
		}
		MEM4(&out[0x4c]) = k;
		goto done;
	}

	if (mode == 11) {
		mode11_block_lock_status(page, pattern, out);
		goto done;
	}

	if (mode == 12) {
		/* Register-state diff: snapshot the NAND controller around a
		 * known-good read and around a failing erase, then report every
		 * register whose value differs between the three states.
		 * 	 0 = idle (after nand_setup)
		 * 	 1 = after a successful page read
		 * 	 2 = after the erase attempt
		 * page = page to read / block to erase (block = page>>8).
		 *
		 * The point: the read path configures the controller far more
		 * thoroughly than the erase path. Whatever the read sets and the
		 * erase does not is the shortlist of "why the erase is rejected". */
		static uint32_t snap[3][24];
		uint32_t rst = 0, rd0, rdue;
		unsigned r;

		rd0 = 0;
		rdue = 0;

		for (r = 0; r < 24; r++)
			snap[0][r] = NAND_REG(r * 4);

		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0xa5;
		rst = 0;
		nand_read_page(page, (void *)PAGEBUF, &rst);
		rd0 = MEM4(PAGEBUF);
		rdue = (uint32_t)nand_args->udata[0] |
		       ((uint32_t)nand_args->udata[1] << 8) |
		       ((uint32_t)nand_args->udata[2] << 16) |
		       ((uint32_t)nand_args->udata[3] << 24);
		for (r = 0; r < 24; r++)
			snap[1][r] = NAND_REG(r * 4);

		rc = nand_erase_block(page >> 8);
		for (r = 0; r < 24; r++)
			snap[2][r] = NAND_REG(r * 4);

		/* hand back all three snapshots verbatim (3 * 24 * 4 = 288 B)
		 * so nothing is lost to a compressed diff format. */
		for (r = 0; r < 24; r++) {
			MEM4(PAGEBUF + r * 4)          = snap[0][r];
			MEM4(PAGEBUF + 96 + r * 4)     = snap[1][r];
			MEM4(PAGEBUF + 192 + r * 4)    = snap[2][r];
		}

		out[0x48] = 'R'; out[0x49] = 'E'; out[0x4a] = 'G';
		out[0x4b] = 24;
		MEM4(&out[0x4c]) = rst;              /* read status */
		MEM4(&out[0x50]) = rd0;              /* first data word of the page */
		MEM4(&out[0x54]) = rdue;             /* its 4 user-data bytes */
		MEM4(&out[0x58]) = (uint32_t)rc;     /* erase rc */
		MEM4(&out[0x5c]) = fsm_asserted;
		MEM4(&out[0x60]) = fsm_final;
		MEM4(&out[0x64]) = (uint32_t)nand_conf->b4 |
				   ((uint32_t)nand_conf->b5 << 8) |
				   ((uint32_t)nand_conf->cmd_fe << 16) |
				   ((uint32_t)nand_conf->psec << 24);
		retp = (void *)PAGEBUF;
		retn = 288;
		goto done;
	}

	if (mode == 13) {
		/* Block-tag map: for `pattern` consecutive blocks starting at
		 * block `page`, read the first page and report its 8 user-data
		 * bytes (the `ff 40 <tag> 00` tag find_lfi uses). Lets us see
		 * which physical blocks belong to the FAT volume, which to the
		 * LFI, and which are blank - without guessing. */
		uint32_t nb = pattern ? pattern : 16;
		unsigned k, j;

		if (nb > 32) nb = 32;
		for (k = 0; k < nb; k++) {
			uint32_t st = 0;
			nand_read_page((page + k) * 256u, (void *)PAGEBUF, &st);
			for (j = 0; j < 8; j++)
				out[0x50 + k * 8 + j] = nand_args->udata[j];
		}
		MEM4(&out[0x4c]) = nb;
		out[0x48] = 'T'; out[0x49] = 'A'; out[0x4a] = 'G';
		goto done;
	}

	if (mode == 14) {
		/* A/B poison probe: read a known-good page and a "blank-looking" page
		 * back to back with the SAME payload, then read the first page again.
		 * Answers one question: are the blank pages really blank, or is the
		 * read path returning stale/structural data for them?
		 *   page    = first page (default 0xfe000, the LFI start)
		 *   pattern = second page (default 0xfe400) */
		uint32_t pA = page ? page : 0xfe000u;
		uint32_t pB = pattern ? pattern : 0xfe400u;
		uint32_t stA = 0, stB = 0, stA2 = 0, poisonA, poisonB, poisonA2;
		uint8_t firstA[16];

		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0xa5;
		nand_read_page(pA, (void *)PAGEBUF, &stA);
		poisonA = (MEM4(PAGEBUF) == 0xa5a5a5a5u) ? 0u : 1u;
		for (i = 0; i < 16; i++) firstA[i] = ((uint8_t *)PAGEBUF)[i];

		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0x5a;
		nand_read_page(pB, (void *)PAGEBUF, &stB);
		poisonB = (MEM4(PAGEBUF) == 0x5a5a5a5au) ? 0u : 1u;

		/* read A again: if it now returns what B returned, the staging is stale */
		for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0xa5;
		nand_read_page(pA, (void *)PAGEBUF, &stA2);
		poisonA2 = (MEM4(PAGEBUF) == 0xa5a5a5a5u) ? 0u : 1u;

		MEM4(&out[0x08]) = pA;
		MEM4(&out[0x0c]) = pB;
		for (i = 0; i < 16; i++) out[0x10 + i] = firstA[i];
		MEM4(&out[0x20]) = stA;            /* status of the first A read */
		MEM4(&out[0x24]) = poisonA;        /* 1 = poison overwritten = read ran */
		MEM4(&out[0x28]) = stB;
		MEM4(&out[0x2c]) = poisonB;
		MEM4(&out[0x30]) = stA2;
		MEM4(&out[0x34]) = poisonA2;
		/* does the second A read agree with the first? */
		{
			uint32_t k, same = 1;
			for (k = 0; k < 16; k++)
				if (((uint8_t *)PAGEBUF)[k] != firstA[k]) same = 0;
			MEM4(&out[0x38]) = same;
		}
		/* what B actually delivered, as a 32-bit sample, plus NAND status reg */
		MEM4(&out[0x3c]) = MEM4(PAGEBUF);
		MEM4(&out[0x40]) = NAND_REG(4);
		out[0x44] = 'A'; out[0x45] = 'B'; out[0x46] = 'P'; out[0x47] = 0;
		goto done;
	}

	if (mode == 3) {
		/* cleanest possible test: erase is the FIRST NAND operation of the session */
		for (i = 0; i < 8; i++) saved[i] = 0xff;
		rc = nand_erase_block(page / 256u);
		*(int32_t *)&out[0x2c] = rc;
		for (i = 0; i < len; i += 4)
			MEM4(&((uint8_t *)PAGEBUF)[i]) = pattern + i;
		nand_program_page(page, (void *)PAGEBUF, len, saved);
		for (i = 0; i < 0x1000; i++) ((uint8_t *)VERIFYBUF)[i] = 0;
		st0 = 0;
		rc = nand_read_page(page, (void *)VERIFYBUF, &st0);
		*(int32_t *)&out[0x30] = rc;
		*(uint32_t *)&out[0x3c] = st0;
		for (i = 0; i < 16; i++) out[0x34 + i] = ((uint8_t *)VERIFYBUF)[i];
		MEM4(&out[0x44]) = ((st0 & 1) == 0 && MEM4(VERIFYBUF) == pattern) ? 1u : 0u;
		MEM4(&out[0x50]) = fsm_asserted;
		MEM4(&out[0x54]) = fsm_final;
		out[0x48] = 'D'; out[0x49] = 'N'; out[0x4a] = 'E';
		goto done;
	}

	/* poison first: a failed read leaves the buffer untouched, so "all 0xff"
	 * is only meaningful if the poison was actually overwritten. */
	for (i = 0; i < 0x1000; i++) ((uint8_t *)PAGEBUF)[i] = 0xa5;
	rc = nand_read_page(page, (void *)PAGEBUF, &st0);
	*(uint32_t *)&out[0x2c] = (MEM4(PAGEBUF) == 0xa5a5a5a5u) ? 0xdeadbeefu : 1u;
	*(int32_t *)&out[0xc] = rc;
	*(uint32_t *)&out[0x28] = st0;
	for (i = 0; i < 8; i++)
		saved[i] = nand_args->udata[i];
	for (i = 0; i < 8; i++)
		out[0x10 + i] = saved[i];
	for (i = 0; i < 16; i++)
		out[0x18 + i] = ((uint8_t *)PAGEBUF)[i];

	if (mode == 1) {
		rc = nand_erase_block(page / 256u);
		*(int32_t *)&out[0x2c] = rc;
	*(uint32_t *)&out[0x40] = nand_bsel(BSELCODE);

		for (i = 0; i < len; i += 4)
			MEM4(&((uint8_t *)PAGEBUF)[i]) = pattern + i;

		nand_program_page(page, (void *)PAGEBUF, len, saved);

		for (i = 0; i < 0x1000; i++)
			((uint8_t *)VERIFYBUF)[i] = 0;
		st0 = 0;
		rc = nand_read_page(page, (void *)VERIFYBUF, &st0);
		*(int32_t *)&out[0x30] = rc;
		*(uint32_t *)&out[0x3c] = st0;
		for (i = 0; i < 16; i++)
			out[0x34 + i] = ((uint8_t *)VERIFYBUF)[i];
		/* only claim success if the read itself completed and data matches */
		MEM4(&out[0x44]) = ((st0 & 1) == 0 && MEM4(VERIFYBUF) == pattern)
					   ? 1u : 0u;
		out[0x48] = 'D';
		out[0x49] = 'N';
		out[0x4a] = 'E';
	}

done:
	for (i = 0; i < 8; i++)
		out[0x20 + i] = nand_args->udata[i];

	NAND_REG(0) &= ~0x78u;
	nand_clean();

	{
		static uint32_t hdr[2];
		hdr[0] = (uint32_t)retp;
		hdr[1] = retn;
		return hdr;
	}
}