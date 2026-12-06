#include "mips.h"

    .extern main
    .global start

    .set mips32r2
    .set noreorder
    .set noat

    .section .init.text,"ax"

start:
    di

    # cache init
    la      t0, 0x80000000     # an idx op should use an unmappable address
    ori     t1, t0, 0x4000     # 16kB cache
    mtc0    zero, C0_TAGLO
    mtc0    zero, C0_TAGHI

cache_init_loop:
    cache   ICIndexStTag, 0(t0)           # index store icache tag
    cache   DCIndexStTag, 0(t0)           # index store dcache tag
    bne     t0, t1, cache_init_loop
    addiu   t0, t0, 0x10

    li      t0, 3              # enable cache for kseg0 accesses
    mtc0    t0, C0_CONFIG
    ehb

    # clear bss
    la t0, bssbegin
    la t1, bssend
    beq t0, t1, j_main
    nop

clear_bss_loop:
    addiu t0, 4
    bne t0, t1, clear_bss_loop
    sw zero, -4(t0)

j_main:
    # moving stack should break 'back to BROM' but it works
    # because BROM calls this app from lowest call stack
    la sp, stackend

    b main
    nop


.set noreorder
.text
.global target_flush_caches
target_flush_caches:
    mfc0    t2,C0_CONFIG1
    sll     t3,t2,0x1
    srl     t3,t3,0x1a
    li      t0,4096
    mtc0    t0,C0_PAGEMASK
    lui     t4,0x8000
reloc_tlbwrite:
    mtc0    t3,C0_INDEX
    mtc0    t4,C0_ENTRYHI
    ehb
    tlbwi
    lui     $at,0x10
    addu    t4,t4,$at
    addi    t3,t3,-1
    bnez    t3,reloc_tlbwrite
    nop

    /* commit dcache and invalidate icache */
    lui     t0, 0x8000   /* an idx op should use an unmappable address */
    ori     t1, t0, 16384   /* cache size */
reloc_dcache_loop:
    cache   1, 0(t0) /* invalidate and write-back dcache index */
    addiu   t0, t0, 16 /* bytes per cache line */
    bne     t0, t1, reloc_dcache_loop
    nop
    lui     t0, 0x8000   /* an idx op should use an unmappable address */
    ori     t1, t0, 16384   /* cache size */
reloc_icache_loop:
    cache   0, 0(t0) /* invalidate icache index */
    addiu   t0, t0, 16  /* bytes per cache line */
    bne     t0, t1, reloc_icache_loop
    nop
    jr      ra
    nop
