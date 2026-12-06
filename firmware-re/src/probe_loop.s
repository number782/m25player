/*
 * LOOPPROBE.AP - test: first instruction loops forever. If the device freezes after Hello, the app runs.
 * PATPROBE.AP - test-pattern probe on the HELLO.AP layout. Writes magic 0x50524f42 then
 * 50 words 0x41500000+i ("PAT" + index). No peripheral access. Verifies run and readback.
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
    b       .
    push    {r1, r2, r3, r4, r5, lr}
    mov     r5, r0
    bl      probe_run

    movs    r3, #0x10
    movs    r2, #0
    mov     r1, r2
    mov     r0, r2
    bl      svc10
    sxtb    r4, r0
    adds    r0, r4, #1
    cbnz    r0, ok
    mov.w   r0, #-1
    pop     {r1, r2, r3, r4, r5, pc}

ok:
    ldr     r0, lit_scene
    str     r0, [sp]
    str     r5, [sp, #4]
    ldr     r0, lit_context
    ldr     r0, [r0]
    str     r0, [sp, #8]

    movs    r3, #0x33
    movs    r2, #0
    mov     r1, r2
    mov     r0, r2
    bl      svc0f

    movs    r3, #0x0d
    mov     r2, r4
    ldr     r0, lit_context
    ldrb    r1, [r0]
    mov     r0, sp
    bl      svc10
    cmp     r0, #0
    bge     done
    mov.w   r0, #-1
    pop     {r1, r2, r3, r4, r5, pc}

done:
    movs    r0, #0
    pop     {r1, r2, r3, r4, r5, pc}

probe_run:
    push    {r4, r5, r6, r7, lr}
    ldr     r4, lit_buf
    ldr     r0, lit_magic
    str     r0, [r4], #4
    movw    r5, #0x0000
    movt    r5, #0x4150
    movs    r6, #50
pat:
    str     r5, [r4], #4
    adds    r5, r5, #1
    subs    r6, r6, #1
    bne     pat
    pop     {r4, r5, r6, r7, pc}

svc10:
    svc     #0x10
    bx      lr
svc0f:
    svc     #0x0f
    bx      lr

    .align 4
lit_scene:
    .long   probe_scene + 1
lit_context:
    .long   probe_context + 0x10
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

probe_scene:
    movs    r0, #0
    bx      lr

    .section .data
probe_context:
    .space  0x08, 0
    .long   0xff000100
    .long   0x000000ff
    .long   0x00206ac0
probe_buf:
    .space  0xcc, 0
