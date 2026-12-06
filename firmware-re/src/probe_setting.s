/*
 * SETTING.AP probe (step 2): read-only register snapshot into RAM, then loop until the
 * stock watchdog resets the device. Built on the probe_lcd.s register dump.
 *
 * On entry it copies 8 blocks of 16 words (64 bytes each) from the peripheral
 * ranges listed in `bases` into probe_buf, after a magic word. The results stay
 * in RAM at probe_buf's runtime address (0x200000 + its .data offset) and can be
 * read back with `adfu read_mem`. Nothing is written to peripherals.
 */

    .syntax unified
    .arch   armv7
    .thumb

    .section .text
    .global entry
    .type   entry, function

entry:
    push    {r4, r5, r6, r7, lr}
    bl      probe_run
loop:
    b       loop

probe_run:
    push    {r4, r5, r6, r7, lr}
    ldr     r4, lit_buf
    ldr     r0, lit_magic
    str     r0, [r4], #4
    ldr     r5, lit_bases
    movs    r6, #5
blk:
    ldr     r7, [r5], #4
    movs    r2, #0
word:
    lsls    r3, r2, #2
    ldr     r1, [r7, r3]
    str     r1, [r4], #4
    adds    r2, r2, #1
    cmp     r2, #10
    blt     word
    subs    r6, r6, #1
    bne     blk
    pop     {r4, r5, r6, r7, pc}

svc10:
    svc     #0x10
    bx      lr
svc0f:
    svc     #0x0f
    bx      lr

    .align 4
lit_buf:
    .long   probe_buf
lit_magic:
    .long   0x50524f42
lit_bases:
    .long   bases

bases:
    .long   0xc0001000
    .long   0xc01a0000
    .long   0xc01c0000
    .long   0xc0070000
    .long   0xc0070200

    .section .data
probe_buf:
    .space  0xcc, 0
