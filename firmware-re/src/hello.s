/*
 * HELLO.AP - a minimal application for the Actions ATJ2157 firmware.
 *
 * The entry sequence is copied from the prologue that every AP in this
 * firmware uses (see work/disasm/ALARM.AP.code.asm 0x110000 and
 * work/disasm/FWUPDATE.AP.code.asm 0x110000):
 *
 *   svc 0x10, r3 = 0x10  -> resolve this application's index
 *   svc 0x0f, r3 = 0x33  -> register the application's scene table
 *   svc 0x10, r3 = 0x0d  -> run the application body
 *
 * The scene registration must contain an executable Thumb callback and a
 * context pointer. Earlier versions passed a data-table address as the
 * callback and the string pointer as the context; the framework then jumped
 * into data and reset the player. This minimal callback safely accepts scene
 * events. Text rendering is intentionally not attempted through an unknown
 * syscall.
 *
 * Code is placed at the runtime base 0x110000 and data at 0x200000,
 * exactly as the yqhx header for every AP declares.
 */

    .syntax unified
    .arch   armv7
    .thumb

    .section .text
    .global entry
    .type   entry, function

entry:
    push    {r1, r2, r3, r4, r5, lr}
    mov     r5, r0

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
    ldr     r0, lit_scene         /* executable Thumb scene callback */
    str     r0, [sp]
    str     r5, [sp, #4]
    ldr     r0, lit_context         /* address of stock context slot */
    ldr     r0, [r0]                /* dereference like stock AP prologues */
    str     r0, [sp, #8]

    movs    r3, #0x33
    movs    r2, #0
    mov     r1, r2
    mov     r0, r2
    bl      svc0f

    movs    r3, #0x0d
    mov     r2, r4
    ldr     r0, lit_context         /* stock context slot, not its contents */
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

/* Framework callback: accept the event and leave state untouched. */
hello_scene:
    movs    r0, #0
    bx      lr

/* Syscall stubs.  Each entry is a single svc followed by bx lr, which is
 * correct whether the kernel's SVC handler returns to the instruction after
 * the svc or to the bl return address. */
svc10:
    svc     #0x10
    bx      lr
svc0f:
    svc     #0x0f
    bx      lr
    .align 4
lit_scene:
    .long   hello_scene + 1
lit_context:
    .long   hello_context + 0x10

    .section .data
hello_context:
    .space  0x08, 0
    .long   0xff000100
    .long   0x000000ff
    .long   0x00206ac0              /* matches stock CONFIG/AP shared UI ctx */
    .long   0x00000007
    .long   0
    .long   0
    .global hello_msg
hello_msg:
    .ascii  "HELLO WORLD"
    .byte   0
    .align 4
