; KERNEL.DRV  code seg file=0x200..0x4194 runtime=0x119f80..0x11df14 mode=arm32 insns=6753 skipped=28
; export=0x108001 init=0x0 exit=0x0 data=0x201e00..0x2020c8 extra(file off,size)=0x6600,0xa200
00119f80  ldr        r1, [pc, #0x28]
00119f82  ldr        r2, [pc, #0x2c]
00119f84  str        r1, [r2]
00119f86  movs       r0, #0
00119f88  b          #0x119f9c
00119f8a  ldr        r2, [pc, #0x20]
00119f8c  adds       r1, r0, #1
00119f8e  add.w      r1, r2, r1, lsl #4
00119f92  add.w      r2, r2, r0, lsl #4
00119f96  str        r1, [r2]
00119f98  adds       r1, r0, #1
00119f9a  uxtb       r0, r1
00119f9c  cmp        r0, #6
00119f9e  blt        #0x119f8a
00119fa0  movs       r1, #0
00119fa2  ldr        r2, [pc, #8]
00119fa4  add.w      r2, r2, r0, lsl #4
00119fa8  str        r1, [r2]
00119faa  bx         lr
00119fac  cmp        r1, #0x84
00119fae  movs       r0, r4
00119fb0  movs       r0, #0xc4
00119fb2  movs       r0, r4
00119fb4  push       {r4, r5, r6, lr}
00119fb6  mov        r4, r0
00119fb8  mov        r6, r1
00119fba  mov        r5, r2
00119fbc  nop        
00119fbe  mov        r1, r6
00119fc0  mov        r0, r4
00119fc2  bl         #0x11bc14
00119fc6  uxtb       r0, r4
00119fc8  bl         #0x11c774
00119fcc  uxtb       r0, r4
00119fce  movs       r1, #6
00119fd0  bl         #0x11c960
00119fd4  movs       r0, #0
00119fd6  pop        {r4, r5, r6, pc}
00119fd8  push       {r4, r5, r6, lr}
00119fda  mov        r4, r0
00119fdc  mov        r5, r1
00119fde  mov        r6, r2
00119fe0  nop        
00119fe2  nop        
00119fe4  movs       r1, #0
00119fe6  mov        r0, r4
00119fe8  bl         #0x11bc14
00119fec  uxtb       r0, r4
00119fee  bl         #0x11c62c
00119ff2  pop        {r4, r5, r6, pc}
00119ff4  bx         lr
00119ff6  push       {r4, lr}
00119ff8  mov        r3, r0
00119ffa  mov.w      r0, #-1
00119ffe  pop        {r4, pc}
0011a000  push       {r4, lr}
0011a002  mov        r3, r0
0011a004  ldr        r0, [pc, #0xc]
0011a006  pop        {r4, pc}
0011a008  mov        r3, r0
0011a00a  ldr        r0, [pc, #0xc]
0011a00c  str        r3, [r0]
0011a00e  movs       r0, #0
0011a010  bx         lr
0011a012  movs       r0, r0
0011a014  add        r1, sp, #0x3cc
0011a016  movs       r1, r2
0011a018  movs       r0, #0x68
0011a01a  movs       r0, r4
0011a01c  ldr        r0, [pc, #0x208]
0011a01e  ldr        r0, [r0, #8]
0011a020  orr        r0, r0, #0x8000
0011a024  ldr        r1, [pc, #0x200]
0011a026  str        r0, [r1, #8]
0011a028  mov.w      r0, #-0x40000000
0011a02c  ldr        r0, [r0]
0011a02e  bic        r0, r0, #0x10000
0011a032  mov.w      r1, #-0x40000000
0011a036  str        r0, [r1]
0011a038  mov        r0, r1
0011a03a  ldr        r0, [r0]
0011a03c  orr        r0, r0, #0x10000
0011a040  str        r0, [r1]
0011a042  movw       r0, #0x3055
0011a046  ldr        r1, [pc, #0x1e4]
0011a048  str        r0, [r1]
0011a04a  mov.w      r0, #-0x40000000
0011a04e  ldr        r0, [r0]
0011a050  bic        r0, r0, #0x8000
0011a054  mov.w      r1, #-0x40000000
0011a058  str        r0, [r1]
0011a05a  mov        r0, r1
0011a05c  ldr        r0, [r0]
0011a05e  orr        r0, r0, #0x8000
0011a062  str        r0, [r1]
0011a064  movs       r0, #7
0011a066  ldr        r1, [pc, #0x1c8]
0011a068  str.w      r0, [r1, #0x124]
0011a06c  mov        r0, r1
0011a06e  ldr.w      r0, [r0, #0x100]
0011a072  orr        r0, r0, #0x20
0011a076  str.w      r0, [r1, #0x100]
0011a07a  mov        r0, r1
0011a07c  ldr.w      r0, [r0, #0x108]
0011a080  orr        r0, r0, #1
0011a084  str.w      r0, [r1, #0x108]
0011a088  mov        r0, r1
0011a08a  ldr.w      r0, [r0, #0x100]
0011a08e  orr        r0, r0, #0x10
0011a092  str.w      r0, [r1, #0x100]
0011a096  nop        
0011a098  ldr        r0, [pc, #0x198]
0011a09a  ldr        r0, [r0]
0011a09c  and        r0, r0, #0x10
0011a0a0  cmp        r0, #0
0011a0a2  bne        #0x11a098
0011a0a4  movs       r0, #0x20
0011a0a6  ldr        r1, [pc, #0x18c]
0011a0a8  adds       r1, #0x44
0011a0aa  str        r0, [r1]
0011a0ac  movw       r0, #0x1ff
0011a0b0  ldr        r1, [pc, #0x17c]
0011a0b2  str.w      r0, [r1, #0x14c]
0011a0b6  mov        r0, r1
0011a0b8  ldr.w      r0, [r0, #0x100]
0011a0bc  orr        r0, r0, #2
0011a0c0  str.w      r0, [r1, #0x100]
0011a0c4  mov        r0, r1
0011a0c6  ldr.w      r0, [r0, #0x100]
0011a0ca  orr        r0, r0, #0x200
0011a0ce  str.w      r0, [r1, #0x100]
0011a0d2  mov        r0, r1
0011a0d4  ldr.w      r0, [r0, #0x114]
0011a0d8  bic        r0, r0, #1
0011a0dc  str.w      r0, [r1, #0x114]
0011a0e0  movs       r0, #0
0011a0e2  bx         lr
0011a0e4  ldr        r0, [pc, #0x14c]
0011a0e6  adds       r0, #0xc
0011a0e8  ldr        r0, [r0]
0011a0ea  ubfx       r0, r0, #0, #0xb
0011a0ee  cmp        r0, #1
0011a0f0  bls        #0x11a0f6
0011a0f2  movs       r0, #1
0011a0f4  bx         lr
0011a0f6  movs       r0, #0
0011a0f8  b          #0x11a0f4
0011a0fa  push       {r4, lr}
0011a0fc  ldr        r0, [pc, #0x134]
0011a0fe  adds       r0, #0x14
0011a100  ldr        r0, [r0]
0011a102  orr        r0, r0, #1
0011a106  ldr        r1, [pc, #0x128]
0011a108  str.w      r0, [r1, #0x114]
0011a10c  movs       r2, #0
0011a10e  mov        r1, r2
0011a110  movs       r0, #5
0011a112  bl         #0x11a4d2
0011a116  mov.w      r0, #-0x40000000
0011a11a  ldr        r0, [r0]
0011a11c  bic        r0, r0, #0x8000
0011a120  mov.w      r1, #-0x40000000
0011a124  str        r0, [r1]
0011a126  movs       r2, #0
0011a128  mov        r1, r2
0011a12a  movs       r0, #5
0011a12c  bl         #0x11a4d2
0011a130  mov.w      r0, #-0x40000000
0011a134  ldr        r0, [r0]
0011a136  bic        r0, r0, #0x10000
0011a13a  mov.w      r1, #-0x40000000
0011a13e  str        r0, [r1]
0011a140  movs       r2, #0
0011a142  mov        r1, r2
0011a144  movs       r0, #5
0011a146  bl         #0x11a4d2
0011a14a  ldr        r0, [pc, #0xdc]
0011a14c  ldr        r0, [r0, #8]
0011a14e  bic        r0, r0, #0x8000
0011a152  ldr        r1, [pc, #0xd4]
0011a154  str        r0, [r1, #8]
0011a156  pop        {r4, pc}
0011a158  ldr        r0, [pc, #0xdc]
0011a15a  ldr        r2, [r0, #0x28]
0011a15c  ldr        r1, [r0, #0x40]
0011a15e  and        r0, r2, #0x40000000
0011a162  cbz        r0, #0x11a168
0011a164  movs       r0, #1
0011a166  bx         lr
0011a168  cmp.w      r1, #0x200
0011a16c  bls        #0x11a172
0011a16e  movs       r0, #1
0011a170  b          #0x11a166
0011a172  movs       r0, #0
0011a174  b          #0x11a166
0011a176  push       {r4, lr}
0011a178  bl         #0x11a158
0011a17c  cbz        r0, #0x11a19c
0011a17e  ldr        r0, [pc, #0xbc]
0011a180  ldr        r0, [r0]
0011a182  cbnz       r0, #0x11a1b0
0011a184  bl         #0x11a01c
0011a188  bl         #0x11a0e4
0011a18c  cbz        r0, #0x11a192
0011a18e  bl         #0x11a01c
0011a192  movs       r0, #1
0011a194  ldr        r1, [pc, #0xa4]
0011a196  str        r0, [r1]
0011a198  subs       r0, r0, #2
0011a19a  pop        {r4, pc}
0011a19c  ldr        r0, [pc, #0x9c]
0011a19e  ldr        r0, [r0]
0011a1a0  cbz        r0, #0x11a1a6
0011a1a2  bl         #0x11a0fa
0011a1a6  movs       r0, #0
0011a1a8  ldr        r1, [pc, #0x90]
0011a1aa  str        r0, [r1]
0011a1ac  subs       r0, r0, #1
0011a1ae  b          #0x11a19a
0011a1b0  ldr        r0, [pc, #0x88]
0011a1b2  ldr        r0, [r0]
0011a1b4  cmp.w      r0, #0x1f4
0011a1b8  bhi        #0x11a1d0
0011a1ba  bl         #0x11a0e4
0011a1be  cbz        r0, #0x11a1d0
0011a1c0  mov.w      r0, #0x1f6
0011a1c4  ldr        r1, [pc, #0x74]
0011a1c6  str        r0, [r1]
0011a1c8  bl         #0x11a0fa
0011a1cc  movs       r0, #0
0011a1ce  b          #0x11a19a
0011a1d0  ldr        r0, [pc, #0x68]
0011a1d2  ldr        r0, [r0]
0011a1d4  cmp.w      r0, #0x1f4
0011a1d8  bhi        #0x11a1f8
0011a1da  ldr        r0, [pc, #0x60]
0011a1dc  ldr        r0, [r0]
0011a1de  adds       r0, r0, #1
0011a1e0  ldr        r1, [pc, #0x58]
0011a1e2  str        r0, [r1]
0011a1e4  mov        r0, r1
0011a1e6  ldr        r0, [r0]
0011a1e8  movw       r1, #0x1f5
0011a1ec  cmp        r0, r1
0011a1ee  bne        #0x11a1f4
0011a1f0  bl         #0x11a0fa
0011a1f4  movs       r0, #1
0011a1f6  b          #0x11a19a
0011a1f8  ldr        r0, [pc, #0x40]
0011a1fa  ldr        r0, [r0]
0011a1fc  cmp.w      r0, #0x1f6
0011a200  bne        #0x11a206
0011a202  movs       r0, #0
0011a204  b          #0x11a19a
0011a206  ldr        r0, [pc, #0x34]
0011a208  ldr        r0, [r0]
0011a20a  movw       r1, #0x1f5
0011a20e  cmp        r0, r1
0011a210  bne        #0x11a216
0011a212  movs       r0, #1
0011a214  b          #0x11a19a
0011a216  movs       r2, #2
0011a218  ldr        r0, [pc, #0x20]
0011a21a  ldr        r1, [r0]
0011a21c  adr        r0, #0x20
0011a21e  bl         #0x11c078
0011a222  mov.w      r0, #-1
0011a226  b          #0x11a19a
0011a228  asrs       r0, r0, #0x20
0011a22a  .data      ; 00c0
0011a22c  asrs       r0, r0, #4
0011a22e  .data      ; 00c0
0011a230  movs       r0, r0
0011a232  stm        r0!, {r2, r4}
0011a234  lsls       r0, r0, #4
0011a236  stm        r0!, {r2, r4}
0011a238  movs       r0, r0
0011a23a  stm        r0!, {r0}
0011a23c  subs       r0, r5, #7
0011a23e  movs       r0, r4
0011a240  strb       r5, [r6, #0xd]
0011a242  movs       r0, #0x62
0011a244  str        r4, [r4, #0x54]
0011a246  movs       r0, #0x74
0011a248  strb       r5, [r4, #9]
0011a24a  subs       r2, #0x72
0011a24c  movs       r0, r0
0011a24e  movs       r0, r0
0011a250  tst.w      lr, #4
0011a254  ite        eq
0011a256  .data      ; eff3
0011a258  strheq     r0, [r1, #8]
0011a25a  .data      ; eff3
0011a25c  strhne     r1, [r1, #8]
0011a25e  ldr        r0, [r1, #0x18]
0011a260  push       {r1, lr}
0011a262  bl         #0x11a7cc
0011a266  nop        
0011a268  cbz        r0, #0x11a270
0011a26a  ldr        r1, [pc, #0x80]
0011a26c  ldr        r1, [r1]
0011a26e  bx         r1
0011a270  pop.w      {r1, lr}
0011a274  tst.w      lr, #4
0011a278  ite        eq
0011a27a  .data      ; 81f3
0011a27c  ldrheq     r0, [r1]
0011a27e  .data      ; 81f3
0011a280  ldrhne     r1, [r1]
0011a282  bx         lr
0011a284  tst.w      lr, #4
0011a288  ite        eq
0011a28a  .data      ; eff3
0011a28c  strheq     r0, [r1]
0011a28e  .data      ; eff3
0011a290  strhne     r1, [r1]
0011a292  ldr        r1, [r0, #0x18]
0011a294  ldrb       r1, [r1, #-0x2]
0011a298  cmp        r1, #0x40
0011a29a  blt        #0x11a2ac
0011a29c  ldr        r2, [pc, #0x50]
0011a29e  and        r1, r1, #0xf
0011a2a2  lsl.w      r1, r1, #2
0011a2a6  add        r2, r1
0011a2a8  ldr        r2, [r2]
0011a2aa  b          #0x11a2c6
0011a2ac  cmp        r1, #0x11
0011a2ae  blt        #0x11a2b4
0011a2b0  ldr        r2, [pc, #0x40]
0011a2b2  b          #0x11a2c6
0011a2b4  ldr        r2, [pc, #0x40]
0011a2b6  lsl.w      r1, r1, #2
0011a2ba  add        r2, r1
0011a2bc  lsl.w      r3, r3, #2
0011a2c0  ldr        r2, [r2]
0011a2c2  add        r2, r3
0011a2c4  ldr        r2, [r2]
0011a2c6  str        r2, [r0, #0x18]
0011a2c8  bx         lr
0011a2ca  tst.w      lr, #4
0011a2ce  ite        eq
0011a2d0  .data      ; eff3
0011a2d2  strheq     r0, [r1, #8]
0011a2d4  .data      ; eff3
0011a2d6  strhne     r1, [r1, #8]
0011a2d8  mov        r0, lr
0011a2da  push       {lr}
0011a2dc  bl         #0x11bc5e
0011a2e0  ldr        lr, [sp], #4
0011a2e4  b          #0x11a2e4
0011a2e6  bx         lr
0011a2e8  nop        
0011a2ea  nop        
0011a2ec  subs       r4, r5, #7
0011a2ee  movs       r0, r4
0011a2f0  movs       r0, #0xf4
0011a2f2  movs       r0, r4
0011a2f4  cbnz       r7, #0x11a32c
0011a2f6  movs       r1, r2
0011a2f8  cmp        r1, #0x20
0011a2fa  movs       r0, r4
0011a2fc  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011a300  mov        r4, r0
0011a302  mov.w      sl, #0
0011a306  ldr        r1, [pc, #0x144]
0011a308  ldr        r0, [r4]
0011a30a  ldr        r1, [r1]
0011a30c  add.w      sb, r0, r1
0011a310  ldr        r6, [pc, #0x13c]
0011a312  bl         #0x11bd8c
0011a316  mov        sl, r0
0011a318  lsr.w      r0, sb, #0xa
0011a31c  lsl.w      r0, r0, #0xa
0011a320  ldr        r1, [pc, #0x130]
0011a322  ldr        r1, [r1]
0011a324  cmp        r0, r1
0011a326  beq        #0x11a364
0011a328  lsr.w      r0, sb, #0xa
0011a32c  lsl.w      r0, r0, #0xa
0011a330  str        r0, [sp]
0011a332  ldr        r1, [pc, #0x120]
0011a334  ldr        r0, [sp]
0011a336  str        r0, [r1]
0011a338  str        r6, [sp, #4]
0011a33a  movs       r0, #2
0011a33c  str        r0, [sp, #8]
0011a33e  ldrd       ip, r1, [sp]
0011a342  lsr.w      r0, ip, #9
0011a346  ldr.w      ip, [pc, #0x110]
0011a34a  ldr        r2, [sp, #8]
0011a34c  ldr.w      r3, [ip]
0011a350  blx        r3
0011a352  adds       r0, r0, #1
0011a354  cbnz       r0, #0x11a364
0011a356  mov        r0, sl
0011a358  bl         #0x11bd94
0011a35c  mov.w      r0, #-1
0011a360  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011a364  ubfx       r5, sb, #0, #0xa
0011a368  rsb.w      r0, r5, #0x400
0011a36c  ldr        r1, [r4, #8]
0011a36e  cmp        r0, r1
0011a370  blo        #0x11a386
0011a372  adds       r1, r6, r5
0011a374  ldrd       r0, r2, [r4, #4]
0011a378  bl         #0x11be62
0011a37c  mov        r0, sl
0011a37e  bl         #0x11bd94
0011a382  movs       r0, #0
0011a384  b          #0x11a360
0011a386  rsb.w      r2, r5, #0x400
0011a38a  adds       r1, r6, r5
0011a38c  ldr        r0, [r4, #4]
0011a38e  bl         #0x11be62
0011a392  rsb.w      r1, r5, #0x400
0011a396  ldr        r0, [r4, #8]
0011a398  subs       r0, r0, r1
0011a39a  str        r0, [r4, #8]
0011a39c  rsb.w      r0, r5, #0x400
0011a3a0  add        r0, sb
0011a3a2  str        r0, [sp]
0011a3a4  rsb.w      r1, r5, #0x400
0011a3a8  ldr        r0, [r4, #4]
0011a3aa  add        r0, r1
0011a3ac  str        r0, [r4, #4]
0011a3ae  ldr        r0, [r4, #8]
0011a3b0  lsr.w      r8, r0, #0xa
0011a3b4  cmp.w      r8, #0
0011a3b8  beq        #0x11a400
0011a3ba  ldr        r0, [r4, #4]
0011a3bc  str        r0, [sp, #4]
0011a3be  lsl.w      r0, r8, #1
0011a3c2  str        r0, [sp, #8]
0011a3c4  ldrd       ip, r1, [sp]
0011a3c8  lsr.w      r0, ip, #9
0011a3cc  ldr.w      ip, [pc, #0x88]
0011a3d0  ldr        r2, [sp, #8]
0011a3d2  ldr.w      r3, [ip]
0011a3d6  blx        r3
0011a3d8  cmp.w      r0, #-1
0011a3dc  bne        #0x11a3ea
0011a3de  mov        r0, sl
0011a3e0  bl         #0x11bd94
0011a3e4  mov.w      r0, #-1
0011a3e8  b          #0x11a360
0011a3ea  lsl.w      r7, r8, #0xa
0011a3ee  ldr        r0, [sp]
0011a3f0  add        r0, r7
0011a3f2  str        r0, [sp]
0011a3f4  ldr        r0, [r4, #4]
0011a3f6  add        r0, r7
0011a3f8  str        r0, [r4, #4]
0011a3fa  ldr        r0, [r4, #8]
0011a3fc  subs       r0, r0, r7
0011a3fe  str        r0, [r4, #8]
0011a400  ldr        r0, [r4, #8]
0011a402  cbz        r0, #0x11a440
0011a404  str        r6, [sp, #4]
0011a406  movs       r0, #2
0011a408  str        r0, [sp, #8]
0011a40a  ldrd       ip, r1, [sp]
0011a40e  lsr.w      r0, ip, #9
0011a412  ldr.w      ip, [pc, #0x44]
0011a416  ldr        r2, [sp, #8]
0011a418  ldr.w      r3, [ip]
0011a41c  blx        r3
0011a41e  cmp.w      r0, #-1
0011a422  bne        #0x11a430
0011a424  mov        r0, sl
0011a426  bl         #0x11bd94
0011a42a  mov.w      r0, #-1
0011a42e  b          #0x11a360
0011a430  mov        r1, r6
0011a432  ldrd       r0, r2, [r4, #4]
0011a436  bl         #0x11be62
0011a43a  ldr        r1, [pc, #0x18]
0011a43c  ldr        r0, [sp]
0011a43e  str        r0, [r1]
0011a440  mov        r0, sl
0011a442  bl         #0x11bd94
0011a446  movs       r0, #0
0011a448  b          #0x11a360
0011a44a  movs       r0, r0
0011a44c  cmp        r1, #0x64
0011a44e  movs       r0, r4
0011a450  ldr        r4, [pc, #0]
0011a452  movs       r0, r4
0011a454  subs       r4, r6, #7
0011a456  movs       r0, r4
0011a458  movs       r3, #0xe8
0011a45a  movs       r0, r4
0011a45c  push.w     {r4, r5, r6, r7, r8, lr}
0011a460  mov        r5, r0
0011a462  mov        r7, r1
0011a464  mov        r8, r2
0011a466  movs       r0, #0x64
0011a468  mul        r4, r5, r0
0011a46c  lsrs       r6, r4, #0xf
0011a46e  ubfx       r4, r4, #0, #0xf
0011a472  mov        r0, r4
0011a474  movs       r2, #0
0011a476  mov        r1, r2
0011a478  bl         #0x11b8c8
0011a47c  b          #0x11a48c
0011a47e  movs       r2, #0
0011a480  mov        r1, r2
0011a482  mov.w      r0, #0x8000
0011a486  bl         #0x11b8c8
0011a48a  subs       r6, r6, #1
0011a48c  cmp        r6, #0
0011a48e  bne        #0x11a47e
0011a490  pop.w      {r4, r5, r6, r7, r8, pc}
0011a494  push.w     {r4, r5, r6, r7, r8, lr}
0011a498  mov        r5, r0
0011a49a  mov        r6, r1
0011a49c  mov        r7, r2
0011a49e  movs       r0, #0x64
0011a4a0  muls       r0, r5, r0
0011a4a2  ldr        r1, [pc, #0x11c]
0011a4a4  udiv       r4, r0, r1
0011a4a8  cbnz       r4, #0x11a4ae
0011a4aa  movs       r4, #1
0011a4ac  b          #0x11a4c4
0011a4ae  movs       r0, #0x64
0011a4b0  muls       r0, r5, r0
0011a4b2  movw       r1, #0x3d09
0011a4b6  muls       r1, r4, r1
0011a4b8  sub.w      r0, r0, r1, lsl #6
0011a4bc  ldr        r1, [pc, #0x104]
0011a4be  cmp        r0, r1
0011a4c0  blo        #0x11a4c4
0011a4c2  adds       r4, r4, #1
0011a4c4  uxth       r0, r4
0011a4c6  movs       r2, #0
0011a4c8  mov        r1, r2
0011a4ca  bl         #0x11b8c8
0011a4ce  pop.w      {r4, r5, r6, r7, r8, pc}
0011a4d2  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011a4d6  mov        r3, r0
0011a4d8  mov        r8, r1
0011a4da  mov        sb, r2
0011a4dc  ldr.w      ip, [pc, #0xe8]
0011a4e0  ldr.w      r4, [ip]
0011a4e4  ubfx       sl, r4, #4, #2
0011a4e8  mov.w      ip, #1
0011a4ec  lsl.w      r5, ip, sl
0011a4f0  and        ip, r4, #3
0011a4f4  cmp.w      ip, #0
0011a4f8  bne        #0x11a526
0011a4fa  addw       ip, r3, #0x3e7
0011a4fe  mov.w      sl, #0x3e8
0011a502  sdiv       r3, ip, sl
0011a506  movs       r0, #0x20
0011a508  mul        ip, r3, r0
0011a50c  asr.w      sl, ip, #0x1f
0011a510  add.w      sl, ip, sl, lsr #30
0011a514  asr.w      r2, sl, #2
0011a518  movs       r1, #0
0011a51a  b          #0x11a51e
0011a51c  adds       r1, r1, #1
0011a51e  cmp        r1, r2
0011a520  blt        #0x11a51c
0011a522  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011a526  and        ip, r4, #3
0011a52a  cmp.w      ip, #1
0011a52e  beq        #0x11a53e
0011a530  cmp.w      ip, #2
0011a534  beq        #0x11a548
0011a536  cmp.w      ip, #3
0011a53a  bne        #0x11a57c
0011a53c  b          #0x11a562
0011a53e  mov.w      ip, #0x18
0011a542  udiv       r0, ip, r5
0011a546  b          #0x11a57e
0011a548  mov.w      ip, #-0x40000000
0011a54c  ldr.w      ip, [ip, #0x114]
0011a550  and        ip, ip, #0x7f
0011a554  add.w      ip, ip, ip, lsl #1
0011a558  lsl.w      r6, ip, #1
0011a55c  udiv       r0, r6, r5
0011a560  b          #0x11a57e
0011a562  mov.w      ip, #-0x40000000
0011a566  ldr.w      ip, [ip, #0x110]
0011a56a  and        ip, ip, #0x7f
0011a56e  add.w      ip, ip, ip, lsl #1
0011a572  lsl.w      r7, ip, #1
0011a576  udiv       r0, r7, r5
0011a57a  b          #0x11a57e
0011a57c  b          #0x11a522
0011a57e  nop        
0011a580  mul        ip, r3, r0
0011a584  asr.w      sl, ip, #0x1f
0011a588  add.w      sl, ip, sl, lsr #30
0011a58c  asr.w      r2, sl, #2
0011a590  movs       r1, #0
0011a592  b          #0x11a596
0011a594  adds       r1, r1, #1
0011a596  cmp        r1, r2
0011a598  blt        #0x11a594
0011a59a  nop        
0011a59c  b          #0x11a522
0011a59e  push       {r4, r5, r6, r7, lr}
0011a5a0  mov        r4, r0
0011a5a2  mov        r6, r1
0011a5a4  mov        r7, r2
0011a5a6  movs       r5, #0
0011a5a8  mov        r5, r4
0011a5aa  b          #0x11a5ba
0011a5ac  movs       r2, #0
0011a5ae  mov        r1, r2
0011a5b0  mov.w      r0, #0x3e8
0011a5b4  bl         #0x11a4d2
0011a5b8  subs       r5, r5, #1
0011a5ba  cmp        r5, #0
0011a5bc  bne        #0x11a5ac
0011a5be  pop        {r4, r5, r6, r7, pc}
0011a5c0  rsbs       r0, r0, #0
0011a5c2  movs       r7, r1
0011a5c4  adr        r1, #0x80
0011a5c6  movs       r7, r0
0011a5c8  asrs       r0, r0, #0x20
0011a5ca  .data      ; 00c0
0011a5cc  push       {r4, lr}
0011a5ce  ldr        r0, [pc, #0x54]
0011a5d0  ldr        r0, [r0]
0011a5d2  ldr        r1, [pc, #0x54]
0011a5d4  str.w      r0, [r1, #0x120]
0011a5d8  movs       r4, #0
0011a5da  b          #0x11a61c
0011a5dc  ldr        r0, [pc, #0x4c]
0011a5de  add.w      r0, r0, r4, lsl #3
0011a5e2  ldrh       r0, [r0, #4]
0011a5e4  cbz        r0, #0x11a61a
0011a5e6  ldr        r0, [pc, #0x44]
0011a5e8  add.w      r0, r0, r4, lsl #3
0011a5ec  ldrh       r0, [r0, #6]
0011a5ee  subs       r0, r0, #1
0011a5f0  ldr        r1, [pc, #0x38]
0011a5f2  add.w      r1, r1, r4, lsl #3
0011a5f6  strh       r0, [r1, #6]
0011a5f8  ldr        r0, [pc, #0x30]
0011a5fa  add.w      r0, r0, r4, lsl #3
0011a5fe  ldrh       r0, [r0, #6]
0011a600  cbnz       r0, #0x11a61a
0011a602  ldr        r0, [pc, #0x28]
0011a604  add.w      r0, r0, r4, lsl #3
0011a608  ldrh       r0, [r0, #4]
0011a60a  ldr        r1, [pc, #0x20]
0011a60c  add.w      r1, r1, r4, lsl #3
0011a610  strh       r0, [r1, #6]
0011a612  ldr        r1, [pc, #0x18]
0011a614  ldr.w      r0, [r1, r4, lsl #3]
0011a618  blx        r0
0011a61a  adds       r4, r4, #1
0011a61c  cmp        r4, #6
0011a61e  blo        #0x11a5dc
0011a620  pop        {r4, pc}
0011a622  movs       r0, r0
0011a624  lsls       r0, r4, #4
0011a626  stm        r0!, {r0, r1}
0011a628  movs       r0, r0
0011a62a  stm        r0!, {r0, r1}
0011a62c  movs       r5, #0x94
0011a62e  movs       r0, r4
0011a630  push       {r4, r5, r6, lr}
0011a632  mov        r4, r0
0011a634  mov        r5, r1
0011a636  mov        r6, r2
0011a638  movs       r2, #0
0011a63a  movs       r1, #1
0011a63c  mov        r0, r4
0011a63e  bl         #0x11ba94
0011a642  pop        {r4, r5, r6, pc}
0011a644  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011a648  sub        sp, #0x1c
0011a64a  mov        sb, r0
0011a64c  mov.w      sl, #0xff
0011a650  lsr.w      r8, sb, #0x11
0011a654  lsl.w      r8, r8, #0x11
0011a658  ubfx       fp, r8, #0x17, #6
0011a65c  ubfx       r0, r8, #0x11, #6
0011a660  str        r0, [sp, #0x18]
0011a662  sub.w      r0, fp, #0x30
0011a666  cmp        r0, #0xe
0011a668  bhs        #0x11a70e
0011a66a  tbb        [pc, r0]
0011a66e  lsrs       r7, r0, #0xc
0011a670  asrs       r0, r2, #0x18
0011a672  subs       r2, r3, #0
0011a674  cmp        r3, #0x24
0011a676  adds       r5, #0x2f
0011a678  ands       r2, r7
0011a67a  ldr        r3, [pc, #0x11c]
0011a67c  movs       r5, #0
0011a67e  movs       r6, #4
0011a680  lsls       r4, r6, #9
0011a682  b          #0x11a712
0011a684  movs       r5, #0
0011a686  movs       r6, #5
0011a688  mov.w      r4, #0x1000
0011a68c  b          #0x11a712
0011a68e  movs       r5, #1
0011a690  movs       r6, #6
0011a692  mov.w      sl, #0xc
0011a696  lsls       r4, r5, #0xb
0011a698  b          #0x11a712
0011a69a  movs       r5, #2
0011a69c  movs       r6, #7
0011a69e  lsls       r4, r5, #0xa
0011a6a0  b          #0x11a712
0011a6a2  movs       r5, #3
0011a6a4  movs       r6, #8
0011a6a6  lsls       r4, r6, #8
0011a6a8  b          #0x11a712
0011a6aa  movs       r5, #4
0011a6ac  movs       r6, #9
0011a6ae  mov.w      sl, #0xe
0011a6b2  lsls       r4, r5, #9
0011a6b4  b          #0x11a712
0011a6b6  movs       r5, #5
0011a6b8  movs       r6, #0xa
0011a6ba  mov.w      sl, #0xf
0011a6be  mov.w      r4, #0x800
0011a6c2  b          #0x11a712
0011a6c4  movs       r5, #8
0011a6c6  movs       r6, #0xb
0011a6c8  lsls       r4, r5, #8
0011a6ca  b          #0x11a712
0011a6cc  movs       r5, #0
0011a6ce  movs       r6, #0xc
0011a6d0  mov.w      sl, #6
0011a6d4  lsls       r4, r6, #9
0011a6d6  b          #0x11a712
0011a6d8  movs       r5, #0
0011a6da  movs       r6, #0xd
0011a6dc  mov.w      r4, #0x2000
0011a6e0  b          #0x11a712
0011a6e2  movs       r5, #3
0011a6e4  movs       r6, #0xe
0011a6e6  mov.w      sl, #9
0011a6ea  lsls       r4, r5, #0xb
0011a6ec  b          #0x11a712
0011a6ee  movs       r5, #3
0011a6f0  movs       r6, #0xf
0011a6f2  mov.w      sl, #0xa
0011a6f6  mov.w      r4, #0x2000
0011a6fa  b          #0x11a712
0011a6fc  movs       r5, #9
0011a6fe  movs       r6, #0x10
0011a700  lsls       r4, r6, #7
0011a702  b          #0x11a712
0011a704  movs       r5, #0xa
0011a706  movs       r6, #0x11
0011a708  mov.w      r4, #0x800
0011a70c  b          #0x11a712
0011a70e  movs       r7, #0xae
0011a710  b          #0x11a7b2
0011a712  nop        
0011a714  movs       r1, #0xc
0011a716  ldr        r0, [sp, #0x18]
0011a718  mla        r4, r1, r0, r4
0011a71c  ldr        r0, [pc, #0xd4]
0011a71e  ldr.w      r0, [r0, r5, lsl #2]
0011a722  add        r4, r0
0011a724  str        r4, [sp]
0011a726  add        r0, sp, #0xc
0011a728  str        r0, [sp, #4]
0011a72a  movs       r0, #0xc
0011a72c  str        r0, [sp, #8]
0011a72e  mov        r0, sp
0011a730  ldr        r1, [pc, #0xc4]
0011a732  ldr        r1, [r1]
0011a734  blx        r1
0011a736  cmp.w      r0, #-1
0011a73a  bne        #0x11a740
0011a73c  movs       r7, #0xbb
0011a73e  b          #0x11a7b2
0011a740  ldr        r0, [sp, #0x14]
0011a742  cbnz       r0, #0x11a748
0011a744  movs       r7, #0xc1
0011a746  b          #0x11a7b2
0011a748  ldr        r1, [pc, #0xb0]
0011a74a  add.w      r0, r1, r6, lsl #2
0011a74e  ldr.w      r0, [r0, #0x80]
0011a752  cmp        r0, r8
0011a754  bne        #0x11a75a
0011a756  movs       r7, #0xc8
0011a758  b          #0x11a7b2
0011a75a  ldr        r1, [pc, #0xa0]
0011a75c  add.w      r0, r1, r6, lsl #2
0011a760  str.w      r8, [r0, #0x80]
0011a764  ldr        r1, [pc, #0x8c]
0011a766  ldr.w      r1, [r1, r5, lsl #2]
0011a76a  ldr        r0, [sp, #0xc]
0011a76c  add        r0, r1
0011a76e  str        r0, [sp]
0011a770  ldr        r0, [sp, #0x10]
0011a772  ubfx       r0, r0, #0, #0x11
0011a776  add.w      r0, r0, #0x100000
0011a77a  str        r0, [sp, #4]
0011a77c  ldr        r0, [sp, #0x14]
0011a77e  str        r0, [sp, #8]
0011a780  mov        r0, sp
0011a782  ldr        r1, [pc, #0x74]
0011a784  ldr        r1, [r1]
0011a786  blx        r1
0011a788  cmp.w      r0, #-1
0011a78c  bne        #0x11a792
0011a78e  movs       r7, #0xd7
0011a790  b          #0x11a7b2
0011a792  cmp.w      sl, #0xff
0011a796  beq        #0x11a7aa
0011a798  ldr        r0, [pc, #0x64]
0011a79a  ldrb       r0, [r0]
0011a79c  cbz        r0, #0x11a7aa
0011a79e  movs       r0, #0
0011a7a0  ldr        r2, [pc, #0x58]
0011a7a2  add.w      r1, r2, sl, lsl #2
0011a7a6  str.w      r0, [r1, #0x80]
0011a7aa  movs       r0, #0
0011a7ac  add        sp, #0x1c
0011a7ae  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011a7b2  movs       r2, #2
0011a7b4  mov        r1, sb
0011a7b6  adr        r0, #0x4c
0011a7b8  bl         #0x11c078
0011a7bc  movs       r2, #2
0011a7be  mov        r1, r7
0011a7c0  adr        r0, #0x50
0011a7c2  bl         #0x11c078
0011a7c6  mov.w      r0, #-1
0011a7ca  b          #0x11a7ac
0011a7cc  push       {r4, r5, r6, lr}
0011a7ce  mov        r4, r0
0011a7d0  ubfx       r5, r4, #0x1b, #2
0011a7d4  cmp        r5, #3
0011a7d6  bls        #0x11a7de
0011a7d8  mov.w      r0, #-1
0011a7dc  pop        {r4, r5, r6, pc}
0011a7de  cmp        r5, #3
0011a7e0  bhs        #0x11a7ea
0011a7e2  mov        r0, r4
0011a7e4  bl         #0x11bab8
0011a7e8  b          #0x11a7dc
0011a7ea  mov        r0, r4
0011a7ec  bl         #0x11a644
0011a7f0  b          #0x11a7dc
0011a7f2  movs       r0, r0
0011a7f4  movs       r0, #0xc8
0011a7f6  movs       r0, r4
0011a7f8  subs       r4, r7, #7
0011a7fa  movs       r0, r4
0011a7fc  movs       r0, r0
0011a7fe  stm        r0!, {r2}
0011a800  subs       r0, r2, #7
0011a802  movs       r0, r4
0011a804  strb       r1, [r4, #1]
0011a806  str        r7, [r3, #0x24]
0011a808  ldr        r1, [r4, #0x64]
0011a80a  movs       r0, #0x6b
0011a80c  strb       r5, [r4, #1]
0011a80e  subs       r2, #0x63
0011a810  movs       r0, r0
0011a812  movs       r0, r0
0011a814  strb       r5, [r4, #9]
0011a816  ldrsh      r2, [r6, r5]
0011a818  ldr        r4, [r5, #0x14]
0011a81a  str        r6, [r5, #0x54]
0011a81c  movs       r2, r7
0011a81e  movs       r0, r0
0011a820  mov        r2, r0
0011a822  movs       r1, #0
0011a824  b          #0x11a838
0011a826  ldr        r0, [pc, #0x104]
0011a828  add.w      r0, r0, r1, lsl #4
0011a82c  cmp        r0, r2
0011a82e  bne        #0x11a834
0011a830  movs       r0, #1
0011a832  bx         lr
0011a834  adds       r0, r1, #1
0011a836  uxtb       r1, r0
0011a838  cmp        r1, #8
0011a83a  blt        #0x11a826
0011a83c  movs       r0, #0
0011a83e  b          #0x11a832
0011a840  push       {r4, r5, lr}
0011a842  mov        r3, r0
0011a844  mov        r4, r1
0011a846  mov        r5, r2
0011a848  mov        r0, r3
0011a84a  bl         #0x11a820
0011a84e  cbnz       r0, #0x11a856
0011a850  mov.w      r0, #-1
0011a854  pop        {r4, r5, pc}
0011a856  movs       r0, #0
0011a858  strb       r0, [r3]
0011a85a  nop        
0011a85c  b          #0x11a854
0011a85e  push       {r4, lr}
0011a860  mov        r3, r0
0011a862  cbnz       r1, #0x11a87c
0011a864  ldrd       r4, r0, [r3, #4]
0011a868  subs       r0, r0, r4
0011a86a  cmp        r0, r2
0011a86c  bhs        #0x11a874
0011a86e  mov.w      r0, #-1
0011a872  pop        {r4, pc}
0011a874  ldr        r0, [r3, #4]
0011a876  add        r0, r2
0011a878  str        r0, [r3, #0xc]
0011a87a  b          #0x11a8ca
0011a87c  cmp        r1, #1
0011a87e  bne        #0x11a8aa
0011a880  cmp        r2, #0
0011a882  blt        #0x11a892
0011a884  ldrd       r0, r4, [r3, #8]
0011a888  subs       r0, r0, r4
0011a88a  cmp        r0, r2
0011a88c  bhs        #0x11a8a2
0011a88e  subs       r0, r1, #2
0011a890  b          #0x11a872
0011a892  ldr        r0, [r3, #0xc]
0011a894  add        r0, r2
0011a896  ldr        r4, [r3, #4]
0011a898  cmp        r0, r4
0011a89a  bge        #0x11a8a2
0011a89c  mov.w      r0, #-1
0011a8a0  b          #0x11a872
0011a8a2  ldr        r0, [r3, #0xc]
0011a8a4  add        r0, r2
0011a8a6  str        r0, [r3, #0xc]
0011a8a8  b          #0x11a8ca
0011a8aa  cmp        r1, #2
0011a8ac  bne        #0x11a8c4
0011a8ae  ldrd       r4, r0, [r3, #4]
0011a8b2  subs       r0, r0, r4
0011a8b4  cmp        r0, r2
0011a8b6  bhs        #0x11a8bc
0011a8b8  subs       r0, r1, #3
0011a8ba  b          #0x11a872
0011a8bc  ldr        r0, [r3, #8]
0011a8be  subs       r0, r0, r2
0011a8c0  str        r0, [r3, #0xc]
0011a8c2  b          #0x11a8ca
0011a8c4  mov.w      r0, #-1
0011a8c8  b          #0x11a872
0011a8ca  movs       r0, #0
0011a8cc  b          #0x11a872
0011a8ce  mov        r3, r0
0011a8d0  ldr        r0, [r3, #0xc]
0011a8d2  bx         lr
0011a8d4  push       {r1, r2, r3, r4, r5, r6, r7, lr}
0011a8d6  mov        r4, r0
0011a8d8  mov        r6, r1
0011a8da  mov        r5, r2
0011a8dc  mov        r0, r4
0011a8de  bl         #0x11a820
0011a8e2  cbz        r0, #0x11a8ec
0011a8e4  ldrd       r1, r0, [r4, #8]
0011a8e8  cmp        r0, r1
0011a8ea  bls        #0x11a8f2
0011a8ec  mov.w      r0, #-1
0011a8f0  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
0011a8f2  ldr        r0, [r4, #0xc]
0011a8f4  add        r0, r5
0011a8f6  subs       r0, r0, #1
0011a8f8  ldr        r1, [r4, #8]
0011a8fa  cmp        r0, r1
0011a8fc  bls        #0x11a906
0011a8fe  ldrd       r0, r1, [r4, #8]
0011a902  subs       r0, r0, r1
0011a904  adds       r5, r0, #1
0011a906  ldr        r0, [r4, #0xc]
0011a908  str        r0, [sp]
0011a90a  str        r6, [sp, #4]
0011a90c  str        r5, [sp, #8]
0011a90e  mov        r0, sp
0011a910  ldr        r1, [pc, #0x1c]
0011a912  ldr        r1, [r1]
0011a914  blx        r1
0011a916  cmp.w      r0, #-1
0011a91a  bne        #0x11a922
0011a91c  mov.w      r0, #-1
0011a920  b          #0x11a8f0
0011a922  ldr        r0, [r4, #0xc]
0011a924  add        r0, r5
0011a926  str        r0, [r4, #0xc]
0011a928  mov        r0, r5
0011a92a  b          #0x11a8f0
0011a92c  movs       r2, #0x5c
0011a92e  movs       r0, r4
0011a930  subs       r4, r7, #7
0011a932  movs       r0, r4
0011a934  push       {r3, lr}
0011a936  ldr        r0, [pc, #0x150]
0011a938  ldr        r0, [r0]
0011a93a  ldr        r1, [pc, #0x14c]
0011a93c  str        r0, [r1]
0011a93e  movw       r0, #0xa596
0011a942  str        r0, [r1, #4]
0011a944  movs       r0, #0x83
0011a946  str        r0, [sp]
0011a948  movs       r2, #0
0011a94a  mov        r1, sp
0011a94c  movs       r0, #3
0011a94e  bl         #0x11c300
0011a952  pop        {r3, pc}
0011a954  ldr        r0, [pc, #0x130]
0011a956  ldr        r0, [r0, #0x1c]
0011a958  orr        r0, r0, #1
0011a95c  ldr        r1, [pc, #0x128]
0011a95e  str        r0, [r1, #0x1c]
0011a960  bx         lr
0011a962  push       {r4, lr}
0011a964  bl         #0x11cd5c
0011a968  bl         #0x11ad4a
0011a96c  pop        {r4, pc}
0011a96e  push       {r4, lr}
0011a970  movs       r0, #0
0011a972  ldr        r1, [pc, #0x118]
0011a974  str        r0, [r1]
0011a976  mov        r0, r1
0011a978  ldr        r0, [r0]
0011a97a  ldr        r1, [pc, #0x10c]
0011a97c  str.w      r0, [r1, #0x100]
0011a980  ldr        r0, [pc, #0x10c]
0011a982  ldr        r0, [r0, #8]
0011a984  orr        r0, r0, #0x1000000
0011a988  ldr        r1, [pc, #0x104]
0011a98a  str        r0, [r1, #8]
0011a98c  ldr        r4, [pc, #0x104]
0011a98e  ldr        r0, [pc, #0xf8]
0011a990  str.w      r4, [r0, #0x104]
0011a994  movs       r0, #0x18
0011a996  udiv       r0, r4, r0
0011a99a  ldr        r1, [pc, #0xfc]
0011a99c  udiv       r0, r0, r1
0011a9a0  ldr        r1, [pc, #0xf8]
0011a9a2  str        r0, [r1]
0011a9a4  movs       r0, #0x18
0011a9a6  udiv       r0, r4, r0
0011a9aa  ldr        r1, [pc, #0xec]
0011a9ac  udiv       r2, r0, r1
0011a9b0  mls        r0, r1, r2, r0
0011a9b4  ldr        r1, [pc, #0xe4]
0011a9b6  str        r0, [r1, #4]
0011a9b8  movs       r0, #0x18
0011a9ba  udiv       r0, r4, r0
0011a9be  mov.w      r1, #0x3e8
0011a9c2  udiv       r0, r0, r1
0011a9c6  ldr        r1, [pc, #0xd8]
0011a9c8  str        r0, [r1]
0011a9ca  movs       r0, #0x26
0011a9cc  ldr        r1, [pc, #0xbc]
0011a9ce  str        r0, [r1]
0011a9d0  subw       r1, pc, #0x71
0011a9d4  movs       r0, #0x12
0011a9d6  bl         #0x11bc14
0011a9da  movs       r0, #0x12
0011a9dc  bl         #0x11c774
0011a9e0  movs       r1, #4
0011a9e2  movs       r0, #0x12
0011a9e4  bl         #0x11c960
0011a9e8  pop        {r4, pc}
0011a9ea  push       {r4, lr}
0011a9ec  bl         #0x11cd5c
0011a9f0  pop        {r4, pc}
0011a9f2  push       {r3, lr}
0011a9f4  movs       r2, #0
0011a9f6  mov        r1, r2
0011a9f8  mov        r0, r2
0011a9fa  ldr        r3, [pc, #0xa8]
0011a9fc  ldr        r3, [r3]
0011a9fe  blx        r3
0011aa00  ldr        r1, [pc, #0xa4]
0011aa02  ldrsb.w    r1, [r1]
0011aa06  cmp        r0, r1
0011aa08  beq        #0x11aa3a
0011aa0a  ldr        r0, [pc, #0x9c]
0011aa0c  ldrb       r0, [r0]
0011aa0e  cbnz       r0, #0x11aa26
0011aa10  movs       r0, #0xff
0011aa12  ldr        r1, [pc, #0x94]
0011aa14  strb       r0, [r1]
0011aa16  movs       r0, #0xb1
0011aa18  str        r0, [sp]
0011aa1a  movs       r2, #0
0011aa1c  mov        r1, sp
0011aa1e  movs       r0, #3
0011aa20  bl         #0x11c300
0011aa24  b          #0x11aa3a
0011aa26  movs       r0, #0
0011aa28  ldr        r1, [pc, #0x7c]
0011aa2a  strb       r0, [r1]
0011aa2c  movs       r0, #0xb0
0011aa2e  str        r0, [sp]
0011aa30  movs       r2, #0
0011aa32  mov        r1, sp
0011aa34  movs       r0, #3
0011aa36  bl         #0x11c300
0011aa3a  pop        {r3, pc}
0011aa3c  push       {r3, r4, r5, lr}
0011aa3e  ldr        r0, [pc, #0x6c]
0011aa40  ldr        r0, [r0]
0011aa42  blx        r0
0011aa44  mov        r4, r0
0011aa46  ldr        r0, [pc, #0x68]
0011aa48  ldrsb.w    r0, [r0]
0011aa4c  cmp        r0, r4
0011aa4e  beq        #0x11aa7e
0011aa50  sxtb       r0, r4
0011aa52  ldr        r1, [pc, #0x5c]
0011aa54  strb       r0, [r1]
0011aa56  mov        r0, r1
0011aa58  ldrb       r0, [r0]
0011aa5a  cbnz       r0, #0x11aa62
0011aa5c  movs       r0, #0x90
0011aa5e  str        r0, [sp]
0011aa60  b          #0x11aa74
0011aa62  ldr        r0, [pc, #0x4c]
0011aa64  ldrb       r0, [r0]
0011aa66  cmp        r0, #1
0011aa68  bne        #0x11aa70
0011aa6a  movs       r0, #0xa0
0011aa6c  str        r0, [sp]
0011aa6e  b          #0x11aa74
0011aa70  movs       r0, #0x91
0011aa72  str        r0, [sp]
0011aa74  movs       r2, #0
0011aa76  mov        r1, sp
0011aa78  movs       r0, #3
0011aa7a  bl         #0x11c300
0011aa7e  pop        {r3, r4, r5, pc}
0011aa80  movs       r0, #0
0011aa82  bx         lr
0011aa84  bx         lr
0011aa86  movs       r0, r0
0011aa88  movs       r0, r0
0011aa8a  stm        r0!, {r0, r1}
0011aa8c  lsls       r0, r0, #4
0011aa8e  stm        r0!, {r0, r1}
0011aa90  asrs       r0, r0, #0x20
0011aa92  .data      ; 00c0
0011aa94  add        r1, sp, #0x200
0011aa96  movs       r3, r0
0011aa98  rsbs       r0, r0, #0
0011aa9a  movs       r7, r1
0011aa9c  movs       r0, #0x78
0011aa9e  movs       r0, r4
0011aaa0  movs       r0, #0x74
0011aaa2  movs       r0, r4
0011aaa4  movs       r0, #0x68
0011aaa6  movs       r0, r4
0011aaa8  movs       r0, #0x70
0011aaaa  movs       r0, r4
0011aaac  movs       r0, #0x6c
0011aaae  movs       r0, r4
0011aab0  movs       r0, #0x71
0011aab2  movs       r0, r4
0011aab4  bx         lr
0011aab6  ldr        r0, [pc, #0x2c8]
0011aab8  mov.w      r1, #0x180
0011aabc  b          #0x11aac6
0011aabe  subs       r1, r1, #1
0011aac0  mov.w      r2, #0x5a5a5a5a
0011aac4  stm        r0!, {r2}
0011aac6  cmp        r1, #0
0011aac8  bne        #0x11aabe
0011aaca  ldr        r2, [pc, #0x2b8]
0011aacc  ldr        r3, [pc, #0x2b8]
0011aace  str        r2, [r3]
0011aad0  mov        r2, r3
0011aad2  ldr        r2, [r2]
0011aad4  bic        r2, r2, #7
0011aad8  str        r2, [r3]
0011aada  bx         lr
0011aadc  bx         lr
0011aade  bx         lr
0011aae0  bx         lr
0011aae2  bx         lr
0011aae4  bx         lr
0011aae6  bx         lr
0011aae8  push       {r4, r5, r6, lr}
0011aaea  mov        r5, r0
0011aaec  mov        r6, r5
0011aaee  ldr        r1, [pc, #0x29c]
0011aaf0  subs       r0, r6, r1
0011aaf2  cmp        r6, r1
0011aaf4  beq        #0x11ab20
0011aaf6  bgt        #0x11ab06
0011aaf8  ldr        r0, [pc, #0x294]
0011aafa  add        r0, r6
0011aafc  cbz        r0, #0x11ab14
0011aafe  cmp.w      r0, #0x500
0011ab02  bne        #0x11ab32
0011ab04  b          #0x11ab1a
0011ab06  cmp.w      r0, #0x500
0011ab0a  beq        #0x11ab26
0011ab0c  cmp.w      r0, #0xd00
0011ab10  bne        #0x11ab32
0011ab12  b          #0x11ab2c
0011ab14  mov.w      r4, #0x300
0011ab18  b          #0x11ab40
0011ab1a  mov.w      r4, #0x500
0011ab1e  b          #0x11ab40
0011ab20  mov.w      r4, #0x5c0
0011ab24  b          #0x11ab40
0011ab26  mov.w      r4, #0x500
0011ab2a  b          #0x11ab40
0011ab2c  mov.w      r4, #0x800
0011ab30  b          #0x11ab40
0011ab32  movs       r2, #2
0011ab34  mov        r1, r5
0011ab36  adr        r0, #0x25c
0011ab38  bl         #0x11c078
0011ab3c  movs       r4, #0
0011ab3e  nop        
0011ab40  nop        
0011ab42  cbz        r4, #0x11ab4e
0011ab44  subs       r0, r6, r4
0011ab46  mov        r2, r4
0011ab48  movs       r1, #0x5a
0011ab4a  bl         #0x11be50
0011ab4e  pop        {r4, r5, r6, pc}
0011ab50  push       {r4, lr}
0011ab52  ldr        r0, [pc, #0x250]
0011ab54  ldr        r0, [r0]
0011ab56  bl         #0x11aae4
0011ab5a  movs       r2, #0
0011ab5c  mov        r1, r2
0011ab5e  movs       r0, #0xff
0011ab60  bl         #0x11b5c2
0011ab64  pop        {r4, pc}
0011ab66  push.w     {r4, r5, r6, r7, r8, lr}
0011ab6a  mov        r6, r0
0011ab6c  mov        r7, r1
0011ab6e  mov        r5, r2
0011ab70  mov        r8, r3
0011ab72  ldr        r0, [pc, #0x234]
0011ab74  ldrb       r0, [r0]
0011ab76  cmp        r0, #1
0011ab78  bne        #0x11ab80
0011ab7a  mov        r0, r5
0011ab7c  bl         #0x11aae8
0011ab80  adds       r4, r5, #4
0011ab82  bic        r4, r4, #7
0011ab86  mov.w      r1, #0x1000000
0011ab8a  subs       r0, r4, #4
0011ab8c  mov        r4, r0
0011ab8e  str        r1, [r0]
0011ab90  subs       r0, r4, #4
0011ab92  mov        r4, r0
0011ab94  str        r6, [r0]
0011ab96  subw       r1, pc, #0x47
0011ab9a  subs       r0, r4, #4
0011ab9c  mov        r4, r0
0011ab9e  str        r1, [r0]
0011aba0  mov.w      r1, #0x12121212
0011aba4  subs       r0, r4, #4
0011aba6  mov        r4, r0
0011aba8  str        r1, [r0]
0011abaa  mov.w      r1, #0x3030303
0011abae  subs       r0, r4, #4
0011abb0  mov        r4, r0
0011abb2  str        r1, [r0]
0011abb4  mov.w      r1, #0x2020202
0011abb8  subs       r0, r4, #4
0011abba  mov        r4, r0
0011abbc  str        r1, [r0]
0011abbe  asrs       r1, r1, #1
0011abc0  subs       r0, r4, #4
0011abc2  mov        r4, r0
0011abc4  str        r1, [r0]
0011abc6  subs       r0, r4, #4
0011abc8  mov        r4, r0
0011abca  str        r7, [r0]
0011abcc  mov.w      r1, #0x11111111
0011abd0  subs       r0, r4, #4
0011abd2  mov        r4, r0
0011abd4  str        r1, [r0]
0011abd6  mov.w      r1, #0x10101010
0011abda  subs       r0, r4, #4
0011abdc  mov        r4, r0
0011abde  str        r1, [r0]
0011abe0  mov.w      r1, #0x9090909
0011abe4  subs       r0, r4, #4
0011abe6  mov        r4, r0
0011abe8  str        r1, [r0]
0011abea  mov.w      r1, #0x8080808
0011abee  subs       r0, r4, #4
0011abf0  mov        r4, r0
0011abf2  str        r1, [r0]
0011abf4  mov.w      r1, #0x7070707
0011abf8  subs       r0, r4, #4
0011abfa  mov        r4, r0
0011abfc  str        r1, [r0]
0011abfe  mov.w      r1, #0x6060606
0011ac02  subs       r0, r4, #4
0011ac04  mov        r4, r0
0011ac06  str        r1, [r0]
0011ac08  mov.w      r1, #0x5050505
0011ac0c  subs       r0, r4, #4
0011ac0e  mov        r4, r0
0011ac10  str        r1, [r0]
0011ac12  mov.w      r1, #0x4040404
0011ac16  subs       r0, r4, #4
0011ac18  mov        r4, r0
0011ac1a  str        r1, [r0]
0011ac1c  and        r0, r8, #4
0011ac20  cmp        r0, #0
0011ac22  beq        #0x11ad20
0011ac24  lsls       r1, r1, #0x17
0011ac26  subs       r0, r4, #4
0011ac28  mov        r4, r0
0011ac2a  str        r1, [r0]
0011ac2c  ldr        r1, [pc, #0x17c]
0011ac2e  subs       r0, r4, #4
0011ac30  mov        r4, r0
0011ac32  str        r1, [r0]
0011ac34  ldr        r1, [pc, #0x178]
0011ac36  subs       r0, r4, #4
0011ac38  mov        r4, r0
0011ac3a  str        r1, [r0]
0011ac3c  ldr        r1, [pc, #0x174]
0011ac3e  subs       r0, r4, #4
0011ac40  mov        r4, r0
0011ac42  str        r1, [r0]
0011ac44  ldr        r1, [pc, #0x170]
0011ac46  subs       r0, r4, #4
0011ac48  mov        r4, r0
0011ac4a  str        r1, [r0]
0011ac4c  ldr        r1, [pc, #0x16c]
0011ac4e  subs       r0, r4, #4
0011ac50  mov        r4, r0
0011ac52  str        r1, [r0]
0011ac54  ldr        r1, [pc, #0x168]
0011ac56  subs       r0, r4, #4
0011ac58  mov        r4, r0
0011ac5a  str        r1, [r0]
0011ac5c  ldr        r1, [pc, #0x164]
0011ac5e  subs       r0, r4, #4
0011ac60  mov        r4, r0
0011ac62  str        r1, [r0]
0011ac64  ldr        r1, [pc, #0x160]
0011ac66  subs       r0, r4, #4
0011ac68  mov        r4, r0
0011ac6a  str        r1, [r0]
0011ac6c  ldr        r1, [pc, #0x15c]
0011ac6e  subs       r0, r4, #4
0011ac70  mov        r4, r0
0011ac72  str        r1, [r0]
0011ac74  ldr        r1, [pc, #0x158]
0011ac76  subs       r0, r4, #4
0011ac78  mov        r4, r0
0011ac7a  str        r1, [r0]
0011ac7c  ldr        r1, [pc, #0x154]
0011ac7e  subs       r0, r4, #4
0011ac80  mov        r4, r0
0011ac82  str        r1, [r0]
0011ac84  ldr        r1, [pc, #0x150]
0011ac86  subs       r0, r4, #4
0011ac88  mov        r4, r0
0011ac8a  str        r1, [r0]
0011ac8c  ldr        r1, [pc, #0x14c]
0011ac8e  subs       r0, r4, #4
0011ac90  mov        r4, r0
0011ac92  str        r1, [r0]
0011ac94  ldr        r1, [pc, #0x148]
0011ac96  subs       r0, r4, #4
0011ac98  mov        r4, r0
0011ac9a  str        r1, [r0]
0011ac9c  ldr        r1, [pc, #0x144]
0011ac9e  subs       r0, r4, #4
0011aca0  mov        r4, r0
0011aca2  str        r1, [r0]
0011aca4  mov.w      r1, #0x41800000
0011aca8  subs       r0, r4, #4
0011acaa  mov        r4, r0
0011acac  str        r1, [r0]
0011acae  ldr        r1, [pc, #0x138]
0011acb0  subs       r0, r4, #4
0011acb2  mov        r4, r0
0011acb4  str        r1, [r0]
0011acb6  ldr        r1, [pc, #0x134]
0011acb8  subs       r0, r4, #4
0011acba  mov        r4, r0
0011acbc  str        r1, [r0]
0011acbe  ldr        r1, [pc, #0x130]
0011acc0  subs       r0, r4, #4
0011acc2  mov        r4, r0
0011acc4  str        r1, [r0]
0011acc6  ldr        r1, [pc, #0x12c]
0011acc8  subs       r0, r4, #4
0011acca  mov        r4, r0
0011accc  str        r1, [r0]
0011acce  ldr        r1, [pc, #0x128]
0011acd0  subs       r0, r4, #4
0011acd2  mov        r4, r0
0011acd4  str        r1, [r0]
0011acd6  ldr        r1, [pc, #0x124]
0011acd8  subs       r0, r4, #4
0011acda  mov        r4, r0
0011acdc  str        r1, [r0]
0011acde  ldr        r1, [pc, #0x120]
0011ace0  subs       r0, r4, #4
0011ace2  mov        r4, r0
0011ace4  str        r1, [r0]
0011ace6  mov.w      r1, #0x41000000
0011acea  subs       r0, r4, #4
0011acec  mov        r4, r0
0011acee  str        r1, [r0]
0011acf0  ldr        r1, [pc, #0x110]
0011acf2  subs       r0, r4, #4
0011acf4  mov        r4, r0
0011acf6  str        r1, [r0]
0011acf8  ldr        r1, [pc, #0x10c]
0011acfa  subs       r0, r4, #4
0011acfc  mov        r4, r0
0011acfe  str        r1, [r0]
0011ad00  ldr        r1, [pc, #0x108]
0011ad02  subs       r0, r4, #4
0011ad04  mov        r4, r0
0011ad06  str        r1, [r0]
0011ad08  mov.w      r1, #0x40800000
0011ad0c  subs       r0, r4, #4
0011ad0e  mov        r4, r0
0011ad10  str        r1, [r0]
0011ad12  ldr        r1, [pc, #0xfc]
0011ad14  subs       r0, r4, #4
0011ad16  mov        r4, r0
0011ad18  str        r1, [r0]
0011ad1a  lsls       r1, r1, #8
0011ad1c  subs       r0, r4, #4
0011ad1e  b          #0x11ad22
0011ad20  b          #0x11ad38
0011ad22  mov        r4, r0
0011ad24  str        r1, [r0]
0011ad26  mov.w      r1, #0x3f800000
0011ad2a  subs       r0, r4, #4
0011ad2c  mov        r4, r0
0011ad2e  str        r1, [r0]
0011ad30  movs       r1, #0
0011ad32  subs       r0, r4, #4
0011ad34  mov        r4, r0
0011ad36  str        r1, [r0]
0011ad38  mov        r0, r4
0011ad3a  pop.w      {r4, r5, r6, r7, r8, pc}
0011ad3e  bx         lr
0011ad40  bx         lr
0011ad42  push       {r4, lr}
0011ad44  bl         #0x11a96e
0011ad48  pop        {r4, pc}
0011ad4a  push       {r4, lr}
0011ad4c  bl         #0x11bd8c
0011ad50  mov        r4, r0
0011ad52  ldr        r0, [pc, #0xc0]
0011ad54  ldrb       r0, [r0]
0011ad56  adds       r0, r0, #1
0011ad58  ldr        r1, [pc, #0xb8]
0011ad5a  strb       r0, [r1]
0011ad5c  mov        r0, r4
0011ad5e  bl         #0x11bd94
0011ad62  bl         #0x11b128
0011ad66  bl         #0x11b008
0011ad6a  pop        {r4, pc}
0011ad6c  nop        
0011ad6e  nop        
0011ad70  ldr        r1, [pc, #0xa4]
0011ad72  ldr        r1, [r1]
0011ad74  adds       r1, r1, #1
0011ad76  ldr        r2, [pc, #0xa0]
0011ad78  str        r1, [r2]
0011ad7a  wfi        
0011ad7c  b          #0x11ad70
0011ad7e  movs       r0, r0
0011ad80  strb       r0, [r0, #8]
0011ad82  movs       r0, r4
0011ad84  ldrb       r0, [r0]
0011ad86  movs       r0, r4
0011ad88  movs       r0, #0x80
0011ad8a  movs       r0, r4
0011ad8c  ldrb       r0, [r0, r7]
0011ad8e  movs       r0, r4
0011ad90  add        r5, sp, #0
0011ad92  vsra.u16   q11, q10, #1
0011ad96  ldr        r3, [r6, #0x34]
0011ad98  strb       r0, [r4, #0xc]
0011ad9a  ldr        r4, [r6, #0x34]
0011ad9c  str        r0, [r4, #0x50]
0011ad9e  strb       r2, [r6, #9]
0011ada0  movs       r1, r4
0011ada2  movs       r0, r0
0011ada4  movs       r0, #0xa4
0011ada6  movs       r0, r4
0011ada8  movs       r0, #0x9c
0011adaa  movs       r0, r4
0011adac  movs       r0, r0
0011adae  rors       r0, r7
0011adb0  movs       r0, r0
0011adb2  rors       r0, r6
0011adb4  movs       r0, r0
0011adb6  rors       r0, r5
0011adb8  movs       r0, r0
0011adba  rors       r0, r4
0011adbc  movs       r0, r0
0011adbe  rors       r0, r3
0011adc0  movs       r0, r0
0011adc2  rors       r0, r2
0011adc4  movs       r0, r0
0011adc6  rors       r0, r1
0011adc8  movs       r0, r0
0011adca  rors       r0, r0
0011adcc  movs       r0, r0
0011adce  sbcs       r0, r7
0011add0  movs       r0, r0
0011add2  sbcs       r0, r6
0011add4  movs       r0, r0
0011add6  sbcs       r0, r5
0011add8  movs       r0, r0
0011adda  sbcs       r0, r4
0011addc  movs       r0, r0
0011adde  sbcs       r0, r3
0011ade0  movs       r0, r0
0011ade2  sbcs       r0, r2
0011ade4  movs       r0, r0
0011ade6  sbcs       r0, r1
0011ade8  movs       r0, r0
0011adea  adcs       r0, r6
0011adec  movs       r0, r0
0011adee  adcs       r0, r4
0011adf0  movs       r0, r0
0011adf2  adcs       r0, r2
0011adf4  movs       r0, r0
0011adf6  adcs       r0, r0
0011adf8  movs       r0, r0
0011adfa  asrs       r0, r6
0011adfc  movs       r0, r0
0011adfe  asrs       r0, r4
0011ae00  movs       r0, r0
0011ae02  asrs       r0, r2
0011ae04  movs       r0, r0
0011ae06  lsrs       r0, r4
0011ae08  movs       r0, r0
0011ae0a  lsrs       r0, r0
0011ae0c  movs       r0, r0
0011ae0e  lsls       r0, r4
0011ae10  movs       r0, r0
0011ae12  eors       r0, r0
0011ae14  movs       r0, #0x94
0011ae16  movs       r0, r4
0011ae18  movs       r0, #0xa0
0011ae1a  movs       r0, r4
0011ae1c  push.w     {r4, r5, r6, r7, r8, lr}
0011ae20  mov        r6, r0
0011ae22  mov        r7, r1
0011ae24  movs       r5, #0
0011ae26  bl         #0x11bd8c
0011ae2a  mov        r5, r0
0011ae2c  ldr        r0, [pc, #0x3f8]
0011ae2e  ldrb       r0, [r0]
0011ae30  cbnz       r0, #0x11ae84
0011ae32  ldr        r0, [pc, #0x3f8]
0011ae34  ldrb       r0, [r0]
0011ae36  cbnz       r0, #0x11ae84
0011ae38  ldr        r0, [pc, #0x3f4]
0011ae3a  ldr        r1, [pc, #0x3f8]
0011ae3c  ldrb       r1, [r1]
0011ae3e  ldrb       r4, [r0, r1]
0011ae40  ldr        r0, [pc, #0x3f4]
0011ae42  ldrb       r0, [r0, r4]
0011ae44  ldr        r1, [pc, #0x3e8]
0011ae46  ldrb       r0, [r1, r0]
0011ae48  add.w      r0, r0, r4, lsl #3
0011ae4c  ldr        r1, [pc, #0x3ec]
0011ae4e  strb       r0, [r1]
0011ae50  ldr        r0, [pc, #0x3ec]
0011ae52  ldrb       r1, [r1]
0011ae54  ldr.w      r0, [r0, r1, lsl #2]
0011ae58  ldr        r1, [pc, #0x3e8]
0011ae5a  str        r0, [r1]
0011ae5c  ldr        r0, [pc, #0x3dc]
0011ae5e  ldrb       r0, [r0]
0011ae60  ldr        r1, [pc, #0x3e4]
0011ae62  ldrb       r1, [r1]
0011ae64  cmp        r0, r1
0011ae66  beq        #0x11ae84
0011ae68  ldr        r0, [pc, #0x3dc]
0011ae6a  ldrb       r1, [r0]
0011ae6c  ldr        r0, [pc, #0x3cc]
0011ae6e  ldrb       r0, [r0]
0011ae70  ldr        r2, [pc, #0x3d8]
0011ae72  ldr        r2, [r2]
0011ae74  blx        r2
0011ae76  ldr        r0, [pc, #0x3d8]
0011ae78  ldr        r0, [r0]
0011ae7a  adds       r0, r0, #1
0011ae7c  ldr        r1, [pc, #0x3d0]
0011ae7e  str        r0, [r1]
0011ae80  bl         #0x11bdd4
0011ae84  mov        r0, r5
0011ae86  bl         #0x11bd94
0011ae8a  pop.w      {r4, r5, r6, r7, r8, pc}
0011ae8e  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011ae92  mov        r5, r0
0011ae94  mov        r6, r1
0011ae96  mov        r7, r2
0011ae98  ldrd       sb, sl, [sp, #0x2c]
0011ae9c  ldr.w      r8, [sp, #0x28]
0011aea0  mov.w      fp, #0
0011aea4  bl         #0x11bd8c
0011aea8  mov        fp, r0
0011aeaa  ldr        r0, [pc, #0x3a8]
0011aeac  ldr        r4, [r0]
0011aeae  cmp        r4, #0
0011aeb0  beq        #0x11af3e
0011aeb2  ldr        r1, [pc, #0x3a0]
0011aeb4  ldr        r0, [r4, #8]
0011aeb6  str        r0, [r1]
0011aeb8  mov        r0, fp
0011aeba  bl         #0x11bd94
0011aebe  str        r6, [r4]
0011aec0  strb       r5, [r4, #0x17]
0011aec2  movs       r0, #0
0011aec4  strb       r0, [r4, #0x16]
0011aec6  strh       r0, [r4, #0x14]
0011aec8  str.w      sb, [r4, #4]
0011aecc  nop        
0011aece  nop        
0011aed0  nop        
0011aed2  strb       r0, [r4, #0x1c]
0011aed4  asrs       r0, r5, #3
0011aed6  strb       r0, [r4, #0x19]
0011aed8  ldrb       r0, [r4, #0x19]
0011aeda  ldr        r1, [pc, #0x37c]
0011aedc  ldrb       r0, [r1, r0]
0011aede  strb       r0, [r4, #0x1b]
0011aee0  and        r0, r5, #7
0011aee4  strb       r0, [r4, #0x18]
0011aee6  ldrb       r0, [r4, #0x18]
0011aee8  ldrb       r0, [r1, r0]
0011aeea  strb       r0, [r4, #0x1a]
0011aeec  movs       r0, #0
0011aeee  str        r0, [r4, #0x10]
0011aef0  bl         #0x11bd8c
0011aef4  mov        fp, r0
0011aef6  ldr        r0, [pc, #0x348]
0011aef8  str.w      r4, [r0, r5, lsl #2]
0011aefc  ldr        r0, [pc, #0x35c]
0011aefe  ldr        r0, [r0]
0011af00  str        r0, [r4, #8]
0011af02  movs       r0, #0
0011af04  str        r0, [r4, #0xc]
0011af06  ldr        r0, [pc, #0x354]
0011af08  ldr        r0, [r0]
0011af0a  cbz        r0, #0x11af12
0011af0c  ldr        r0, [pc, #0x34c]
0011af0e  ldr        r0, [r0]
0011af10  str        r4, [r0, #0xc]
0011af12  ldr        r0, [pc, #0x348]
0011af14  str        r4, [r0]
0011af16  ldrb       r0, [r4, #0x1b]
0011af18  ldr        r1, [pc, #0x318]
0011af1a  ldrb       r1, [r1]
0011af1c  orrs       r0, r1
0011af1e  ldr        r1, [pc, #0x314]
0011af20  strb       r0, [r1]
0011af22  ldrb       r0, [r4, #0x19]
0011af24  ldr        r1, [pc, #0x310]
0011af26  ldrb       r0, [r1, r0]
0011af28  ldrb       r1, [r4, #0x1a]
0011af2a  orrs       r0, r1
0011af2c  ldrb       r1, [r4, #0x19]
0011af2e  ldr        r2, [pc, #0x308]
0011af30  strb       r0, [r2, r1]
0011af32  mov        r0, fp
0011af34  bl         #0x11bd94
0011af38  movs       r0, #0
0011af3a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011af3e  mov        r0, fp
0011af40  bl         #0x11bd94
0011af44  movs       r0, #0x46
0011af46  b          #0x11af3a
0011af48  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
0011af4c  mov        r5, r0
0011af4e  mov        r4, r1
0011af50  mov        r7, r2
0011af52  mov.w      r8, #0
0011af56  cmp        r4, #0xf
0011af58  ble        #0x11af60
0011af5a  movs       r0, #0x2a
0011af5c  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
0011af60  bl         #0x11bd8c
0011af64  mov        r8, r0
0011af66  ldr        r0, [pc, #0x2d8]
0011af68  ldr.w      r0, [r0, r4, lsl #2]
0011af6c  cmp        r0, #0
0011af6e  bne        #0x11afe2
0011af70  movs       r0, #1
0011af72  ldr        r1, [pc, #0x2cc]
0011af74  str.w      r0, [r1, r4, lsl #2]
0011af78  mov        r0, r8
0011af7a  bl         #0x11bd94
0011af7e  movs       r3, #0
0011af80  ldm.w      r5, {r0, r1, r2}
0011af84  bl         #0x11ab66
0011af88  mov        sb, r0
0011af8a  movs       r0, #0
0011af8c  strd       r0, r7, [sp]
0011af90  mov        r3, r0
0011af92  mov        r2, r0
0011af94  mov        r1, sb
0011af96  str        r0, [sp, #8]
0011af98  mov        r0, r4
0011af9a  bl         #0x11ae8e
0011af9e  mov        r6, r0
0011afa0  cbnz       r6, #0x11afca
0011afa2  bl         #0x11bd8c
0011afa6  mov        r8, r0
0011afa8  ldr        r0, [pc, #0x2b4]
0011afaa  ldrb       r0, [r0]
0011afac  adds       r0, r0, #1
0011afae  ldr        r1, [pc, #0x2b0]
0011afb0  strb       r0, [r1]
0011afb2  mov        r0, r8
0011afb4  bl         #0x11bd94
0011afb8  ldr        r0, [pc, #0x2a8]
0011afba  ldrb       r0, [r0]
0011afbc  cmp        r0, #1
0011afbe  bne        #0x11afde
0011afc0  movs       r1, #0
0011afc2  movs       r0, #0x80
0011afc4  bl         #0x11ae1c
0011afc8  b          #0x11afde
0011afca  bl         #0x11bd8c
0011afce  mov        r8, r0
0011afd0  movs       r0, #0
0011afd2  ldr        r1, [pc, #0x26c]
0011afd4  str.w      r0, [r1, r4, lsl #2]
0011afd8  mov        r0, r8
0011afda  bl         #0x11bd94
0011afde  mov        r0, r6
0011afe0  b          #0x11af5c
0011afe2  mov        r0, r8
0011afe4  bl         #0x11bd94
0011afe8  movs       r0, #0x28
0011afea  b          #0x11af5c
0011afec  ldr        r0, [pc, #0x274]
0011afee  ldrb       r0, [r0]
0011aff0  cmp        r0, #1
0011aff2  bne        #0x11b006
0011aff4  ldr        r0, [pc, #0x230]
0011aff6  ldrb       r0, [r0]
0011aff8  cmp        r0, #0xff
0011affa  bge        #0x11b006
0011affc  ldr        r0, [pc, #0x228]
0011affe  ldrb       r0, [r0]
0011b000  adds       r0, r0, #1
0011b002  ldr        r1, [pc, #0x224]
0011b004  strb       r0, [r1]
0011b006  bx         lr
0011b008  push       {r4, lr}
0011b00a  movs       r4, #0
0011b00c  ldr        r0, [pc, #0x254]
0011b00e  ldrb       r0, [r0]
0011b010  cmp        r0, #1
0011b012  bne        #0x11b094
0011b014  bl         #0x11bd8c
0011b018  mov        r4, r0
0011b01a  ldr        r0, [pc, #0x20c]
0011b01c  ldrb       r0, [r0]
0011b01e  cmp        r0, #0
0011b020  ble        #0x11b02c
0011b022  ldr        r0, [pc, #0x204]
0011b024  ldrb       r0, [r0]
0011b026  subs       r0, r0, #1
0011b028  ldr        r1, [pc, #0x1fc]
0011b02a  strb       r0, [r1]
0011b02c  ldr        r0, [pc, #0x1f8]
0011b02e  ldrb       r0, [r0]
0011b030  cbnz       r0, #0x11b08e
0011b032  ldr        r0, [pc, #0x1f8]
0011b034  ldrb       r0, [r0]
0011b036  cbnz       r0, #0x11b08e
0011b038  ldr        r0, [pc, #0x1f4]
0011b03a  ldr        r1, [pc, #0x1f8]
0011b03c  ldrb       r1, [r1]
0011b03e  ldrb       r0, [r0, r1]
0011b040  ldr        r1, [pc, #0x224]
0011b042  strb       r0, [r1]
0011b044  ldr        r0, [pc, #0x1f0]
0011b046  ldrb       r1, [r1]
0011b048  ldrb       r0, [r0, r1]
0011b04a  ldr        r1, [pc, #0x1e4]
0011b04c  ldrb       r0, [r1, r0]
0011b04e  ldr        r1, [pc, #0x218]
0011b050  ldrb       r1, [r1]
0011b052  add.w      r0, r0, r1, lsl #3
0011b056  ldr        r1, [pc, #0x1e4]
0011b058  strb       r0, [r1]
0011b05a  ldr        r0, [pc, #0x1e4]
0011b05c  ldrb       r1, [r1]
0011b05e  ldr.w      r0, [r0, r1, lsl #2]
0011b062  ldr        r1, [pc, #0x1e0]
0011b064  str        r0, [r1]
0011b066  ldr        r0, [pc, #0x1d4]
0011b068  ldrb       r0, [r0]
0011b06a  ldr        r1, [pc, #0x1dc]
0011b06c  ldrb       r1, [r1]
0011b06e  cmp        r0, r1
0011b070  beq        #0x11b08e
0011b072  ldr        r0, [pc, #0x1d4]
0011b074  ldrb       r1, [r0]
0011b076  ldr        r0, [pc, #0x1c4]
0011b078  ldrb       r0, [r0]
0011b07a  ldr        r2, [pc, #0x1d0]
0011b07c  ldr        r2, [r2]
0011b07e  blx        r2
0011b080  ldr        r0, [pc, #0x1e8]
0011b082  ldr        r0, [r0]
0011b084  adds       r0, r0, #1
0011b086  ldr        r1, [pc, #0x1e4]
0011b088  str        r0, [r1]
0011b08a  bl         #0x11bdde
0011b08e  mov        r0, r4
0011b090  bl         #0x11bd94
0011b094  pop        {r4, pc}
0011b096  push.w     {r4, r5, r6, r7, r8, lr}
0011b09a  mov        r5, r0
0011b09c  mov        r6, r1
0011b09e  mov        r7, r2
0011b0a0  movs       r4, #0
0011b0a2  ldr        r0, [pc, #0x1c0]
0011b0a4  ldrb       r0, [r0]
0011b0a6  cmp        r0, #1
0011b0a8  bne        #0x11b0c8
0011b0aa  bl         #0x11bd8c
0011b0ae  mov        r4, r0
0011b0b0  ldr        r0, [pc, #0x178]
0011b0b2  ldrb       r0, [r0]
0011b0b4  cmp        r0, #0xff
0011b0b6  bge        #0x11b0c2
0011b0b8  ldr        r0, [pc, #0x170]
0011b0ba  ldrb       r0, [r0]
0011b0bc  adds       r0, r0, #1
0011b0be  ldr        r1, [pc, #0x16c]
0011b0c0  strb       r0, [r1]
0011b0c2  mov        r0, r4
0011b0c4  bl         #0x11bd94
0011b0c8  pop.w      {r4, r5, r6, r7, r8, pc}
0011b0cc  push.w     {r4, r5, r6, r7, r8, lr}
0011b0d0  mov        r5, r0
0011b0d2  mov        r6, r1
0011b0d4  mov        r7, r2
0011b0d6  movs       r4, #0
0011b0d8  ldr        r0, [pc, #0x188]
0011b0da  ldrb       r0, [r0]
0011b0dc  cmp        r0, #1
0011b0de  bne        #0x11b124
0011b0e0  bl         #0x11bd8c
0011b0e4  mov        r4, r0
0011b0e6  ldr        r0, [pc, #0x144]
0011b0e8  ldrb       r0, [r0]
0011b0ea  cmp        r0, #0
0011b0ec  ble        #0x11b11e
0011b0ee  ldr        r0, [pc, #0x13c]
0011b0f0  ldrb       r0, [r0]
0011b0f2  subs       r0, r0, #1
0011b0f4  ldr        r1, [pc, #0x134]
0011b0f6  strb       r0, [r1]
0011b0f8  mov        r0, r1
0011b0fa  ldrb       r0, [r0]
0011b0fc  cbnz       r0, #0x11b116
0011b0fe  ldr        r0, [pc, #0x128]
0011b100  ldrb       r0, [r0]
0011b102  cbnz       r0, #0x11b116
0011b104  mov        r0, r4
0011b106  bl         #0x11bd94
0011b10a  movs       r1, #0
0011b10c  movw       r0, #0x103
0011b110  bl         #0x11ae1c
0011b114  b          #0x11b124
0011b116  mov        r0, r4
0011b118  bl         #0x11bd94
0011b11c  b          #0x11b124
0011b11e  mov        r0, r4
0011b120  bl         #0x11bd94
0011b124  pop.w      {r4, r5, r6, r7, r8, pc}
0011b128  push       {r4, r5, r6, lr}
0011b12a  movs       r5, #0
0011b12c  ldr        r0, [pc, #0x134]
0011b12e  ldrb       r0, [r0]
0011b130  cmp        r0, #1
0011b132  bne        #0x11b186
0011b134  ldr        r0, [pc, #0x124]
0011b136  ldr        r4, [r0]
0011b138  b          #0x11b180
0011b13a  bl         #0x11bd8c
0011b13e  mov        r5, r0
0011b140  ldrh       r0, [r4, #0x14]
0011b142  cbz        r0, #0x11b178
0011b144  ldrh       r0, [r4, #0x14]
0011b146  subs       r0, r0, #1
0011b148  uxth       r0, r0
0011b14a  strh       r0, [r4, #0x14]
0011b14c  cbnz       r0, #0x11b178
0011b14e  ldrb       r0, [r4, #0x16]
0011b150  and        r0, r0, #8
0011b154  cbnz       r0, #0x11b174
0011b156  ldrb       r0, [r4, #0x1b]
0011b158  ldr        r1, [pc, #0xd8]
0011b15a  ldrb       r1, [r1]
0011b15c  orrs       r0, r1
0011b15e  ldr        r1, [pc, #0xd4]
0011b160  strb       r0, [r1]
0011b162  ldrb       r0, [r4, #0x19]
0011b164  ldr        r1, [pc, #0xd0]
0011b166  ldrb       r0, [r1, r0]
0011b168  ldrb       r1, [r4, #0x1a]
0011b16a  orrs       r0, r1
0011b16c  ldrb       r1, [r4, #0x19]
0011b16e  ldr        r2, [pc, #0xc8]
0011b170  strb       r0, [r2, r1]
0011b172  b          #0x11b178
0011b174  movs       r0, #1
0011b176  strh       r0, [r4, #0x14]
0011b178  ldr        r4, [r4, #8]
0011b17a  mov        r0, r5
0011b17c  bl         #0x11bd94
0011b180  ldrb       r0, [r4, #0x17]
0011b182  cmp        r0, #0xf
0011b184  bne        #0x11b13a
0011b186  pop        {r4, r5, r6, pc}
0011b188  movs       r0, #0xfc
0011b18a  bx         lr
0011b18c  push.w     {r4, r5, r6, r7, r8, sb, lr}
0011b190  mov        r3, r0
0011b192  mov        r4, r1
0011b194  mov        r5, r2
0011b196  ldrb.w     r8, [r3, #1]
0011b19a  ldr.w      sb, [pc, #0x94]
0011b19e  ldrb.w     r1, [sb, r8]
0011b1a2  ldr.w      r8, [pc, #0xb4]
0011b1a6  ldrb.w     ip, [r8, r1]
0011b1aa  add.w      r8, r3, #8
0011b1ae  ldrb.w     r8, [r8, r1]
0011b1b2  ldrb.w     r6, [sb, r8]
0011b1b6  ldr.w      r8, [pc, #0xa0]
0011b1ba  ldrb.w     r7, [r8, r6]
0011b1be  add.w      r8, r6, r1, lsl #3
0011b1c2  and        r0, r8, #0xff
0011b1c6  add.w      r8, r3, #8
0011b1ca  ldrb.w     r8, [r8, r1]
0011b1ce  bic.w      r8, r8, r7
0011b1d2  add.w      sb, r3, #8
0011b1d6  strb.w     r8, [sb, r1]
0011b1da  cmp.w      r8, #0
0011b1de  bne        #0x11b1ec
0011b1e0  ldrb.w     r8, [r3, #1]
0011b1e4  bic.w      r8, r8, ip
0011b1e8  strb.w     r8, [r3, #1]
0011b1ec  ldr.w      r8, [pc, #0x50]
0011b1f0  ldr.w      r2, [r8, r0, lsl #2]
0011b1f4  mov.w      r8, #0
0011b1f8  strh.w     r8, [r2, #0x14]
0011b1fc  str.w      r8, [r2, #0x10]
0011b200  nop        
0011b202  ldrb.w     r8, [r2, #0x16]
0011b206  bic.w      r8, r8, r5
0011b20a  strb.w     r8, [r2, #0x16]
0011b20e  ldrb.w     r8, [r2, #0x16]
0011b212  cmp.w      r8, #0
0011b216  bne        #0x11b28c
0011b218  ldr.w      r8, [pc, #0x18]
0011b21c  ldrb.w     r8, [r8]
0011b220  orr.w      r8, r8, ip
0011b224  b          #0x11b270
0011b226  movs       r0, r0
0011b228  movs       r0, #0x94
0011b22a  movs       r0, r4
0011b22c  movs       r0, #0x96
0011b22e  movs       r0, r4
0011b230  ble        #0x11b1ca
0011b232  movs       r1, r2
0011b234  movs       r0, #0x99
0011b236  movs       r0, r4
0011b238  movs       r0, #0x9a
0011b23a  movs       r0, r4
0011b23c  movs       r0, #0x98
0011b23e  movs       r0, r4
0011b240  movs       r7, #0x98
0011b242  movs       r0, r4
0011b244  movs       r0, #0xac
0011b246  movs       r0, r4
0011b248  movs       r0, #0x97
0011b24a  movs       r0, r4
0011b24c  movs       r0, #0x84
0011b24e  movs       r0, r4
0011b250  movs       r0, #0x88
0011b252  movs       r0, r4
0011b254  movs       r0, #0xa8
0011b256  movs       r0, r4
0011b258  ble        #0x11b1e2
0011b25a  movs       r1, r2
0011b25c  movs       r0, #0xb0
0011b25e  movs       r0, r4
0011b260  movs       r0, #0x9d
0011b262  movs       r0, r4
0011b264  movs       r0, #0x9c
0011b266  movs       r0, r4
0011b268  movs       r0, #0x95
0011b26a  movs       r0, r4
0011b26c  movs       r0, #0x8c
0011b26e  movs       r0, r4
0011b270  ldr.w      sb, [pc, #0x410]
0011b274  strb.w     r8, [sb]
0011b278  ldr.w      r8, [pc, #0x40c]
0011b27c  ldrb.w     r8, [r8, r1]
0011b280  orr.w      r8, r8, r7
0011b284  ldr.w      sb, [pc, #0x400]
0011b288  strb.w     r8, [sb, r1]
0011b28c  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0011b290  ldr        r1, [pc, #0x3f8]
0011b292  ldr        r1, [r1]
0011b294  str        r0, [r1, #0x10]
0011b296  ldr        r1, [pc, #0x3f4]
0011b298  ldr        r1, [r1]
0011b29a  ldrb       r1, [r1, #0x19]
0011b29c  ldr        r2, [pc, #0x3e8]
0011b29e  ldrb       r1, [r2, r1]
0011b2a0  ldr        r2, [pc, #0x3e8]
0011b2a2  ldr        r2, [r2]
0011b2a4  ldrb       r2, [r2, #0x1a]
0011b2a6  bics       r1, r2
0011b2a8  ldr        r2, [pc, #0x3e0]
0011b2aa  ldr        r2, [r2]
0011b2ac  ldrb       r2, [r2, #0x19]
0011b2ae  ldr        r3, [pc, #0x3d8]
0011b2b0  strb       r1, [r3, r2]
0011b2b2  cbnz       r1, #0x11b2c4
0011b2b4  ldr        r1, [pc, #0x3d4]
0011b2b6  ldr        r1, [r1]
0011b2b8  ldrb       r2, [r1, #0x1b]
0011b2ba  ldr        r1, [pc, #0x3c8]
0011b2bc  ldrb       r1, [r1]
0011b2be  bics       r1, r2
0011b2c0  ldr        r2, [pc, #0x3c0]
0011b2c2  strb       r1, [r2]
0011b2c4  ldr        r1, [pc, #0x3c4]
0011b2c6  ldr        r1, [r1]
0011b2c8  ldrb       r2, [r1, #0x19]
0011b2ca  add.w      r1, r0, #8
0011b2ce  ldrb       r1, [r1, r2]
0011b2d0  ldr        r2, [pc, #0x3b8]
0011b2d2  ldr        r2, [r2]
0011b2d4  ldrb       r2, [r2, #0x1a]
0011b2d6  orrs       r1, r2
0011b2d8  ldr        r2, [pc, #0x3b0]
0011b2da  ldr        r2, [r2]
0011b2dc  ldrb       r3, [r2, #0x19]
0011b2de  add.w      r2, r0, #8
0011b2e2  strb       r1, [r2, r3]
0011b2e4  ldrb       r1, [r0, #1]
0011b2e6  ldr        r2, [pc, #0x3a4]
0011b2e8  ldr        r2, [r2]
0011b2ea  ldrb       r2, [r2, #0x1b]
0011b2ec  orrs       r1, r2
0011b2ee  strb       r1, [r0, #1]
0011b2f0  bx         lr
0011b2f2  ldr        r1, [pc, #0x398]
0011b2f4  ldr        r1, [r1]
0011b2f6  ldrb       r2, [r1, #0x19]
0011b2f8  add.w      r1, r0, #8
0011b2fc  ldrb       r1, [r1, r2]
0011b2fe  ldr        r2, [pc, #0x38c]
0011b300  ldr        r2, [r2]
0011b302  ldrb       r2, [r2, #0x1a]
0011b304  bics       r1, r2
0011b306  ldr        r2, [pc, #0x384]
0011b308  ldr        r2, [r2]
0011b30a  ldrb       r3, [r2, #0x19]
0011b30c  add.w      r2, r0, #8
0011b310  strb       r1, [r2, r3]
0011b312  cbnz       r1, #0x11b320
0011b314  ldrb       r1, [r0, #1]
0011b316  ldr        r2, [pc, #0x374]
0011b318  ldr        r2, [r2]
0011b31a  ldrb       r2, [r2, #0x1b]
0011b31c  bics       r1, r2
0011b31e  strb       r1, [r0, #1]
0011b320  movs       r1, #0
0011b322  ldr        r2, [pc, #0x368]
0011b324  ldr        r2, [r2]
0011b326  strb       r1, [r2, #0x16]
0011b328  ldr        r2, [pc, #0x360]
0011b32a  ldr        r2, [r2]
0011b32c  str        r1, [r2, #0x10]
0011b32e  bx         lr
0011b330  mov        r1, r0
0011b332  movs       r2, #0
0011b334  strb       r2, [r1, #1]
0011b336  add.w      r0, r1, #8
0011b33a  strb       r2, [r0], #1
0011b33e  strb       r2, [r0], #1
0011b342  bx         lr
0011b344  ldr        r0, [pc, #0x348]
0011b346  ldrb       r0, [r0]
0011b348  bx         lr
0011b34a  push.w     {r4, r5, r6, r7, r8, lr}
0011b34e  mov        r4, r0
0011b350  mov        r7, r1
0011b352  mov        r8, r2
0011b354  movs       r6, #0
0011b356  cbnz       r4, #0x11b35e
0011b358  movs       r0, #0
0011b35a  pop.w      {r4, r5, r6, r7, r8, pc}
0011b35e  ldrb       r0, [r4]
0011b360  cmp        r0, #3
0011b362  beq        #0x11b368
0011b364  movs       r0, #0
0011b366  b          #0x11b35a
0011b368  bl         #0x11bd8c
0011b36c  mov        r6, r0
0011b36e  ldrh       r5, [r4, #2]
0011b370  cmp        r5, #0
0011b372  ble        #0x11b37a
0011b374  ldrh       r0, [r4, #2]
0011b376  subs       r0, r0, #1
0011b378  strh       r0, [r4, #2]
0011b37a  mov        r0, r6
0011b37c  bl         #0x11bd94
0011b380  mov        r0, r5
0011b382  b          #0x11b35a
0011b384  push.w     {r4, r5, r6, r7, r8, lr}
0011b388  mov        r5, r0
0011b38a  mov        r7, r1
0011b38c  mov        r8, r2
0011b38e  movs       r6, #0
0011b390  movs       r4, #0
0011b392  ldr        r0, [pc, #0x300]
0011b394  ldrb       r0, [r0]
0011b396  cmp        r0, #0
0011b398  ble        #0x11b3a0
0011b39a  movs       r0, #0
0011b39c  pop.w      {r4, r5, r6, r7, r8, pc}
0011b3a0  bl         #0x11bd8c
0011b3a4  mov        r6, r0
0011b3a6  ldr        r0, [pc, #0x2f0]
0011b3a8  ldr        r4, [r0]
0011b3aa  ldr        r0, [r0]
0011b3ac  cbz        r0, #0x11b3b8
0011b3ae  ldr        r0, [pc, #0x2e8]
0011b3b0  ldr        r0, [r0]
0011b3b2  ldr        r0, [r0, #4]
0011b3b4  ldr        r1, [pc, #0x2e0]
0011b3b6  str        r0, [r1]
0011b3b8  mov        r0, r6
0011b3ba  bl         #0x11bd94
0011b3be  cbz        r4, #0x11b3d0
0011b3c0  movs       r0, #3
0011b3c2  strb       r0, [r4]
0011b3c4  strh       r5, [r4, #2]
0011b3c6  movs       r0, #0
0011b3c8  str        r0, [r4, #4]
0011b3ca  mov        r0, r4
0011b3cc  bl         #0x11b330
0011b3d0  mov        r0, r4
0011b3d2  b          #0x11b39c
0011b3d4  push.w     {r4, r5, r6, r7, r8, lr}
0011b3d8  mov        r4, r0
0011b3da  mov        r7, r1
0011b3dc  mov        r5, r2
0011b3de  mov.w      r8, #0
0011b3e2  ldr        r0, [pc, #0x2b0]
0011b3e4  ldrb       r0, [r0]
0011b3e6  cmp        r0, #0
0011b3e8  ble        #0x11b3f4
0011b3ea  movs       r0, #0x8c
0011b3ec  strb       r0, [r5]
0011b3ee  mov        r0, r4
0011b3f0  pop.w      {r4, r5, r6, r7, r8, pc}
0011b3f4  cbnz       r4, #0x11b3fe
0011b3f6  movs       r0, #4
0011b3f8  strb       r0, [r5]
0011b3fa  mov        r0, r4
0011b3fc  b          #0x11b3f0
0011b3fe  ldrb       r0, [r4]
0011b400  cmp        r0, #3
0011b402  beq        #0x11b40c
0011b404  movs       r0, #1
0011b406  strb       r0, [r5]
0011b408  mov        r0, r4
0011b40a  b          #0x11b3f0
0011b40c  bl         #0x11bd8c
0011b410  mov        r8, r0
0011b412  ldrb       r0, [r4, #1]
0011b414  cbz        r0, #0x11b41a
0011b416  movs       r6, #1
0011b418  b          #0x11b41c
0011b41a  movs       r6, #0
0011b41c  cbz        r7, #0x11b424
0011b41e  cmp        r7, #1
0011b420  bne        #0x11b484
0011b422  b          #0x11b44e
0011b424  cbnz       r6, #0x11b440
0011b426  movs       r0, #0
0011b428  strb       r0, [r4]
0011b42a  ldr        r0, [pc, #0x26c]
0011b42c  ldr        r0, [r0]
0011b42e  str        r0, [r4, #4]
0011b430  ldr        r0, [pc, #0x264]
0011b432  str        r4, [r0]
0011b434  mov        r0, r8
0011b436  bl         #0x11bd94
0011b43a  movs       r0, #0
0011b43c  strb       r0, [r5]
0011b43e  b          #0x11b3f0
0011b440  mov        r0, r8
0011b442  bl         #0x11bd94
0011b446  movs       r0, #8
0011b448  strb       r0, [r5]
0011b44a  mov        r0, r4
0011b44c  b          #0x11b3f0
0011b44e  b          #0x11b45a
0011b450  movs       r2, #1
0011b452  movs       r1, #0
0011b454  mov        r0, r4
0011b456  bl         #0x11b18c
0011b45a  ldrb       r0, [r4, #1]
0011b45c  cmp        r0, #0
0011b45e  bne        #0x11b450
0011b460  strb       r0, [r4]
0011b462  ldr        r0, [pc, #0x234]
0011b464  ldr        r0, [r0]
0011b466  str        r0, [r4, #4]
0011b468  ldr        r0, [pc, #0x22c]
0011b46a  str        r4, [r0]
0011b46c  mov        r0, r8
0011b46e  bl         #0x11bd94
0011b472  cmp        r6, #1
0011b474  bne        #0x11b47e
0011b476  mov        r1, r4
0011b478  movs       r0, #0x91
0011b47a  bl         #0x11ae1c
0011b47e  movs       r0, #0
0011b480  strb       r0, [r5]
0011b482  b          #0x11b3f0
0011b484  mov        r0, r8
0011b486  bl         #0x11bd94
0011b48a  movs       r0, #7
0011b48c  strb       r0, [r5]
0011b48e  mov        r0, r4
0011b490  b          #0x11b3f0
0011b492  push.w     {r4, r5, r6, r7, r8, lr}
0011b496  mov        r5, r0
0011b498  mov        r6, r1
0011b49a  mov        r4, r2
0011b49c  movs       r7, #0
0011b49e  ldr        r0, [pc, #0x1fc]
0011b4a0  ldrb       r0, [r0]
0011b4a2  cbnz       r0, #0x11b4ac
0011b4a4  movs       r0, #0
0011b4a6  strb       r0, [r4]
0011b4a8  pop.w      {r4, r5, r6, r7, r8, pc}
0011b4ac  ldr        r0, [pc, #0x1e4]
0011b4ae  ldrb       r0, [r0]
0011b4b0  cmp        r0, #0
0011b4b2  ble        #0x11b4ba
0011b4b4  movs       r0, #2
0011b4b6  strb       r0, [r4]
0011b4b8  b          #0x11b4a8
0011b4ba  cbnz       r5, #0x11b4c2
0011b4bc  movs       r0, #4
0011b4be  strb       r0, [r4]
0011b4c0  b          #0x11b4a8
0011b4c2  ldrb       r0, [r5]
0011b4c4  cmp        r0, #3
0011b4c6  beq        #0x11b4ce
0011b4c8  movs       r0, #1
0011b4ca  strb       r0, [r4]
0011b4cc  b          #0x11b4a8
0011b4ce  bl         #0x11bd8c
0011b4d2  mov        r7, r0
0011b4d4  ldrh       r0, [r5, #2]
0011b4d6  cmp        r0, #0
0011b4d8  ble        #0x11b4ec
0011b4da  ldrh       r0, [r5, #2]
0011b4dc  subs       r0, r0, #1
0011b4de  strh       r0, [r5, #2]
0011b4e0  mov        r0, r7
0011b4e2  bl         #0x11bd94
0011b4e6  movs       r0, #0
0011b4e8  strb       r0, [r4]
0011b4ea  b          #0x11b4a8
0011b4ec  ldr        r0, [pc, #0x19c]
0011b4ee  ldr        r0, [r0]
0011b4f0  ldrb       r0, [r0, #0x16]
0011b4f2  orr        r0, r0, #1
0011b4f6  ldr        r1, [pc, #0x194]
0011b4f8  ldr        r1, [r1]
0011b4fa  strb       r0, [r1, #0x16]
0011b4fc  ldr        r0, [pc, #0x18c]
0011b4fe  ldr        r0, [r0]
0011b500  strh       r6, [r0, #0x14]
0011b502  mov        r0, r5
0011b504  bl         #0x11b290
0011b508  mov        r0, r7
0011b50a  bl         #0x11bd94
0011b50e  mov        r1, r5
0011b510  movs       r0, #0x92
0011b512  bl         #0x11ae1c
0011b516  bl         #0x11bd8c
0011b51a  mov        r7, r0
0011b51c  ldr        r0, [pc, #0x16c]
0011b51e  ldr        r0, [r0]
0011b520  ldrb       r0, [r0, #0x16]
0011b522  and        r0, r0, #1
0011b526  cbz        r0, #0x11b53a
0011b528  mov        r0, r5
0011b52a  bl         #0x11b2f2
0011b52e  mov        r0, r7
0011b530  bl         #0x11bd94
0011b534  movs       r0, #0xa
0011b536  strb       r0, [r4]
0011b538  b          #0x11b4a8
0011b53a  movs       r0, #0
0011b53c  ldr        r1, [pc, #0x14c]
0011b53e  ldr        r1, [r1]
0011b540  str        r0, [r1, #0x10]
0011b542  mov        r0, r7
0011b544  bl         #0x11bd94
0011b548  movs       r0, #0
0011b54a  strb       r0, [r4]
0011b54c  nop        
0011b54e  b          #0x11b4a8
0011b550  push.w     {r4, r5, r6, r7, r8, lr}
0011b554  mov        r4, r0
0011b556  mov        r6, r1
0011b558  mov        r7, r2
0011b55a  movs       r5, #0
0011b55c  ldr        r0, [pc, #0x13c]
0011b55e  ldrb       r0, [r0]
0011b560  cbnz       r0, #0x11b568
0011b562  movs       r0, #0
0011b564  pop.w      {r4, r5, r6, r7, r8, pc}
0011b568  cbnz       r4, #0x11b56e
0011b56a  movs       r0, #4
0011b56c  b          #0x11b564
0011b56e  ldrb       r0, [r4]
0011b570  cmp        r0, #3
0011b572  beq        #0x11b578
0011b574  movs       r0, #1
0011b576  b          #0x11b564
0011b578  bl         #0x11bd8c
0011b57c  mov        r5, r0
0011b57e  ldrb       r0, [r4, #1]
0011b580  cbz        r0, #0x11b59e
0011b582  movs       r2, #1
0011b584  movs       r1, #0
0011b586  mov        r0, r4
0011b588  bl         #0x11b18c
0011b58c  mov        r0, r5
0011b58e  bl         #0x11bd94
0011b592  mov        r1, r4
0011b594  movs       r0, #0x93
0011b596  bl         #0x11ae1c
0011b59a  movs       r0, #0
0011b59c  b          #0x11b564
0011b59e  ldrh       r0, [r4, #2]
0011b5a0  movw       r1, #0xffff
0011b5a4  cmp        r0, r1
0011b5a6  bge        #0x11b5b8
0011b5a8  ldrh       r0, [r4, #2]
0011b5aa  adds       r0, r0, #1
0011b5ac  strh       r0, [r4, #2]
0011b5ae  mov        r0, r5
0011b5b0  bl         #0x11bd94
0011b5b4  movs       r0, #0
0011b5b6  b          #0x11b564
0011b5b8  mov        r0, r5
0011b5ba  bl         #0x11bd94
0011b5be  movs       r0, #0x32
0011b5c0  b          #0x11b564
0011b5c2  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011b5c6  mov        r5, r0
0011b5c8  mov        r8, r1
0011b5ca  mov        sb, r2
0011b5cc  movs       r7, #0
0011b5ce  ldr        r0, [pc, #0xc4]
0011b5d0  ldrb       r0, [r0]
0011b5d2  cmp        r0, #0
0011b5d4  ble        #0x11b5dc
0011b5d6  movs       r0, #0x3f
0011b5d8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011b5dc  cmp        r5, #0xf
0011b5de  bne        #0x11b5e4
0011b5e0  movs       r0, #0x3d
0011b5e2  b          #0x11b5d8
0011b5e4  cmp        r5, #0xf
0011b5e6  blt        #0x11b5f0
0011b5e8  cmp        r5, #0xff
0011b5ea  beq        #0x11b5f0
0011b5ec  movs       r0, #0x2a
0011b5ee  b          #0x11b5d8
0011b5f0  bl         #0x11bd8c
0011b5f4  mov        r7, r0
0011b5f6  cmp        r5, #0xff
0011b5f8  bne        #0x11b600
0011b5fa  ldr        r0, [pc, #0x90]
0011b5fc  ldr        r0, [r0]
0011b5fe  ldrb       r5, [r0, #0x17]
0011b600  ldr        r0, [pc, #0x9c]
0011b602  ldr.w      r4, [r0, r5, lsl #2]
0011b606  cmp        r4, #0
0011b608  beq        #0x11b6ec
0011b60a  ldrb       r0, [r4, #0x19]
0011b60c  ldr        r1, [pc, #0x78]
0011b60e  ldrb       r0, [r1, r0]
0011b610  ldrb       r1, [r4, #0x1a]
0011b612  bics       r0, r1
0011b614  ldrb       r1, [r4, #0x19]
0011b616  ldr        r2, [pc, #0x70]
0011b618  strb       r0, [r2, r1]
0011b61a  cbnz       r0, #0x11b628
0011b61c  ldrb       r1, [r4, #0x1b]
0011b61e  ldr        r0, [pc, #0x64]
0011b620  ldrb       r0, [r0]
0011b622  bics       r0, r1
0011b624  ldr        r1, [pc, #0x5c]
0011b626  strb       r0, [r1]
0011b628  ldr        r6, [r4, #0x10]
0011b62a  cbz        r6, #0x11b64a
0011b62c  ldrb       r1, [r4, #0x19]
0011b62e  add.w      r0, r6, #8
0011b632  ldrb       r0, [r0, r1]
0011b634  ldrb       r1, [r4, #0x1a]
0011b636  bics       r0, r1
0011b638  ldrb       r2, [r4, #0x19]
0011b63a  add.w      r1, r6, #8
0011b63e  strb       r0, [r1, r2]
0011b640  cbnz       r0, #0x11b64a
0011b642  ldrb       r0, [r6, #1]
0011b644  ldrb       r1, [r4, #0x1b]
0011b646  bics       r0, r1
0011b648  strb       r0, [r6, #1]
0011b64a  movs       r0, #0
0011b64c  strh       r0, [r4, #0x14]
0011b64e  strb       r0, [r4, #0x16]
0011b650  ldr        r0, [pc, #0x50]
0011b652  ldrb       r0, [r0]
0011b654  cmp        r0, #0xff
0011b656  bge        #0x11b662
0011b658  ldr        r0, [pc, #0x48]
0011b65a  ldrb       r0, [r0]
0011b65c  adds       r0, r0, #1
0011b65e  ldr        r1, [pc, #0x44]
0011b660  strb       r0, [r1]
0011b662  ldr        r0, [pc, #0x40]
0011b664  ldrb       r0, [r0]
0011b666  cmp        r0, #0
0011b668  ble        #0x11b674
0011b66a  ldr        r0, [pc, #0x38]
0011b66c  ldrb       r0, [r0]
0011b66e  subs       r0, r0, #1
0011b670  ldr        r1, [pc, #0x30]
0011b672  strb       r0, [r1]
0011b674  ldr        r0, [pc, #0x30]
0011b676  ldrb       r0, [r0]
0011b678  subs       r0, r0, #1
0011b67a  ldr        r1, [pc, #0x2c]
0011b67c  strb       r0, [r1]
0011b67e  movs       r0, #0
0011b680  ldr        r1, [pc, #0x1c]
0011b682  b          #0x11b6ac
0011b684  movs       r0, #0x99
0011b686  movs       r0, r4
0011b688  movs       r0, #0x9a
0011b68a  movs       r0, r4
0011b68c  movs       r0, #0xa4
0011b68e  movs       r0, r4
0011b690  movs       r0, #0x97
0011b692  movs       r0, r4
0011b694  movs       r0, #0x94
0011b696  movs       r0, r4
0011b698  movs       r0, #0x90
0011b69a  movs       r0, r4
0011b69c  movs       r0, #0x9c
0011b69e  movs       r0, r4
0011b6a0  movs       r7, #0x98
0011b6a2  movs       r0, r4
0011b6a4  movs       r0, #0x96
0011b6a6  movs       r0, r4
0011b6a8  movs       r0, #0x9d
0011b6aa  movs       r0, r4
0011b6ac  str.w      r0, [r1, r5, lsl #2]
0011b6b0  ldr        r0, [r4, #0xc]
0011b6b2  cbnz       r0, #0x11b6c2
0011b6b4  movs       r0, #0
0011b6b6  ldr        r1, [r4, #8]
0011b6b8  str        r0, [r1, #0xc]
0011b6ba  ldr        r1, [pc, #0x2ec]
0011b6bc  ldr        r0, [r4, #8]
0011b6be  str        r0, [r1]
0011b6c0  b          #0x11b6ce
0011b6c2  ldrd       r0, r1, [r4, #8]
0011b6c6  str        r0, [r1, #8]
0011b6c8  ldrd       r1, r0, [r4, #8]
0011b6cc  str        r0, [r1, #0xc]
0011b6ce  ldr        r0, [pc, #0x2dc]
0011b6d0  ldr        r0, [r0]
0011b6d2  str        r0, [r4, #8]
0011b6d4  ldr        r0, [pc, #0x2d4]
0011b6d6  str        r4, [r0]
0011b6d8  mov        r0, r7
0011b6da  bl         #0x11bd94
0011b6de  movs       r1, #0
0011b6e0  movs       r0, #0x81
0011b6e2  bl         #0x11ae1c
0011b6e6  movs       r0, #0
0011b6e8  b          #0x11b5d8
0011b6ea  b          #0x11b6ec
0011b6ec  mov        r0, r7
0011b6ee  bl         #0x11bd94
0011b6f2  movs       r0, #0x3c
0011b6f4  b          #0x11b5d8
0011b6f6  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011b6fa  mov        r4, r0
0011b6fc  mov        sb, r1
0011b6fe  mov        sl, r2
0011b700  mov.w      r8, #0
0011b704  cmp        r4, #0xf
0011b706  bne        #0x11b70e
0011b708  movs       r0, #0x3d
0011b70a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011b70e  cmp        r4, #0xf
0011b710  blt        #0x11b71a
0011b712  cmp        r4, #0xff
0011b714  beq        #0x11b71a
0011b716  movs       r0, #0x2a
0011b718  b          #0x11b70a
0011b71a  cmp        r4, #0xff
0011b71c  bne        #0x11b734
0011b71e  bl         #0x11bd8c
0011b722  mov        r8, r0
0011b724  ldr        r0, [pc, #0x288]
0011b726  ldr        r0, [r0]
0011b728  ldrb       r7, [r0, #0x1c]
0011b72a  mov        r0, r8
0011b72c  bl         #0x11bd94
0011b730  mov        r0, r7
0011b732  b          #0x11b70a
0011b734  bl         #0x11bd8c
0011b738  mov        r8, r0
0011b73a  ldr        r0, [pc, #0x278]
0011b73c  ldr.w      r6, [r0, r4, lsl #2]
0011b740  cbz        r6, #0x11b74a
0011b742  movs       r0, #0x3e
0011b744  strb       r0, [r6, #0x1c]
0011b746  movs       r5, #0
0011b748  b          #0x11b74c
0011b74a  movs       r5, #0xb
0011b74c  mov        r0, r8
0011b74e  bl         #0x11bd94
0011b752  mov        r0, r5
0011b754  b          #0x11b70a
0011b756  push.w     {r4, r5, r6, r7, r8, lr}
0011b75a  mov        r5, r0
0011b75c  mov        r7, r1
0011b75e  mov        r8, r2
0011b760  movs       r6, #0
0011b762  cmp        r5, #0xf
0011b764  blt        #0x11b76c
0011b766  movs       r0, #0x2a
0011b768  pop.w      {r4, r5, r6, r7, r8, pc}
0011b76c  bl         #0x11bd8c
0011b770  mov        r6, r0
0011b772  ldr        r0, [pc, #0x240]
0011b774  ldr.w      r4, [r0, r5, lsl #2]
0011b778  cbnz       r4, #0x11b784
0011b77a  mov        r0, r6
0011b77c  bl         #0x11bd94
0011b780  movs       r0, #0x64
0011b782  b          #0x11b768
0011b784  ldrb       r0, [r4, #0x16]
0011b786  and        r0, r0, #8
0011b78a  cbz        r0, #0x11b7d0
0011b78c  ldrb       r0, [r4, #0x16]
0011b78e  bic        r0, r0, #8
0011b792  strb       r0, [r4, #0x16]
0011b794  cbnz       r0, #0x11b7c6
0011b796  ldrh       r0, [r4, #0x14]
0011b798  cbnz       r0, #0x11b7c6
0011b79a  ldrb       r0, [r4, #0x1b]
0011b79c  ldr        r1, [pc, #0x218]
0011b79e  ldrb       r1, [r1]
0011b7a0  orrs       r0, r1
0011b7a2  ldr        r1, [pc, #0x214]
0011b7a4  strb       r0, [r1]
0011b7a6  ldrb       r0, [r4, #0x19]
0011b7a8  ldr        r1, [pc, #0x210]
0011b7aa  ldrb       r0, [r1, r0]
0011b7ac  ldrb       r1, [r4, #0x1a]
0011b7ae  orrs       r0, r1
0011b7b0  ldrb       r1, [r4, #0x19]
0011b7b2  ldr        r2, [pc, #0x208]
0011b7b4  strb       r0, [r2, r1]
0011b7b6  mov        r0, r6
0011b7b8  bl         #0x11bd94
0011b7bc  movs       r1, #0
0011b7be  movs       r0, #0x83
0011b7c0  bl         #0x11ae1c
0011b7c4  b          #0x11b7cc
0011b7c6  mov        r0, r6
0011b7c8  bl         #0x11bd94
0011b7cc  movs       r0, #0
0011b7ce  b          #0x11b768
0011b7d0  mov        r0, r6
0011b7d2  bl         #0x11bd94
0011b7d6  movs       r0, #0x65
0011b7d8  b          #0x11b768
0011b7da  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011b7de  mov        r5, r0
0011b7e0  mov        r8, r1
0011b7e2  mov        sb, r2
0011b7e4  movs       r7, #0
0011b7e6  cmp        r5, #0xf
0011b7e8  bne        #0x11b7f0
0011b7ea  movs       r0, #0x5b
0011b7ec  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011b7f0  cmp        r5, #0xf
0011b7f2  blt        #0x11b7fc
0011b7f4  cmp        r5, #0xff
0011b7f6  beq        #0x11b7fc
0011b7f8  movs       r0, #0x2a
0011b7fa  b          #0x11b7ec
0011b7fc  bl         #0x11bd8c
0011b800  mov        r7, r0
0011b802  cmp        r5, #0xff
0011b804  bne        #0x11b810
0011b806  ldr        r0, [pc, #0x1a8]
0011b808  ldr        r0, [r0]
0011b80a  ldrb       r5, [r0, #0x17]
0011b80c  movs       r6, #1
0011b80e  b          #0x11b820
0011b810  ldr        r0, [pc, #0x19c]
0011b812  ldr        r0, [r0]
0011b814  ldrb       r0, [r0, #0x17]
0011b816  cmp        r0, r5
0011b818  bne        #0x11b81e
0011b81a  movs       r6, #1
0011b81c  b          #0x11b820
0011b81e  movs       r6, #0
0011b820  ldr        r0, [pc, #0x190]
0011b822  ldr.w      r4, [r0, r5, lsl #2]
0011b826  cbnz       r4, #0x11b832
0011b828  mov        r0, r7
0011b82a  bl         #0x11bd94
0011b82e  movs       r0, #0x5a
0011b830  b          #0x11b7ec
0011b832  ldrb       r0, [r4, #0x19]
0011b834  ldr        r1, [pc, #0x184]
0011b836  ldrb       r0, [r1, r0]
0011b838  ldrb       r1, [r4, #0x1a]
0011b83a  bics       r0, r1
0011b83c  ldrb       r1, [r4, #0x19]
0011b83e  ldr        r2, [pc, #0x17c]
0011b840  strb       r0, [r2, r1]
0011b842  cbnz       r0, #0x11b850
0011b844  ldrb       r1, [r4, #0x1b]
0011b846  ldr        r0, [pc, #0x170]
0011b848  ldrb       r0, [r0]
0011b84a  bics       r0, r1
0011b84c  ldr        r1, [pc, #0x168]
0011b84e  strb       r0, [r1]
0011b850  ldrb       r0, [r4, #0x16]
0011b852  orr        r0, r0, #8
0011b856  strb       r0, [r4, #0x16]
0011b858  mov        r0, r7
0011b85a  bl         #0x11bd94
0011b85e  cmp        r6, #1
0011b860  bne        #0x11b86a
0011b862  movs       r1, #0
0011b864  movs       r0, #0x84
0011b866  bl         #0x11ae1c
0011b86a  movs       r0, #0
0011b86c  b          #0x11b7ec
0011b86e  push.w     {r4, r5, r6, r7, r8, lr}
0011b872  mov        r4, r0
0011b874  mov        r6, r1
0011b876  mov        r8, r2
0011b878  movs       r7, #0
0011b87a  ldr        r0, [pc, #0x144]
0011b87c  ldrb       r0, [r0]
0011b87e  cbnz       r0, #0x11b886
0011b880  movs       r0, #0xc8
0011b882  pop.w      {r4, r5, r6, r7, r8, pc}
0011b886  cmp        r4, #0xf
0011b888  ble        #0x11b892
0011b88a  cmp        r4, #0xff
0011b88c  beq        #0x11b892
0011b88e  movs       r0, #0x2a
0011b890  b          #0x11b882
0011b892  bl         #0x11bd8c
0011b896  mov        r7, r0
0011b898  cmp        r4, #0xff
0011b89a  bne        #0x11b8a2
0011b89c  ldr        r0, [pc, #0x110]
0011b89e  ldr        r0, [r0]
0011b8a0  ldrb       r4, [r0, #0x17]
0011b8a2  ldr        r0, [pc, #0x110]
0011b8a4  ldr.w      r5, [r0, r4, lsl #2]
0011b8a8  cbnz       r5, #0x11b8b4
0011b8aa  mov        r0, r7
0011b8ac  bl         #0x11bd94
0011b8b0  movs       r0, #0x29
0011b8b2  b          #0x11b882
0011b8b4  movs       r2, #0x20
0011b8b6  mov        r1, r5
0011b8b8  mov        r0, r6
0011b8ba  bl         #0x11be62
0011b8be  mov        r0, r7
0011b8c0  bl         #0x11bd94
0011b8c4  movs       r0, #0
0011b8c6  b          #0x11b882
0011b8c8  push.w     {r4, r5, r6, r7, r8, lr}
0011b8cc  mov        r4, r0
0011b8ce  mov        r6, r1
0011b8d0  mov        r7, r2
0011b8d2  movs       r5, #0
0011b8d4  cmp        r4, #0
0011b8d6  ble        #0x11b922
0011b8d8  bl         #0x11bd8c
0011b8dc  mov        r5, r0
0011b8de  ldr        r0, [pc, #0xd0]
0011b8e0  ldr        r0, [r0]
0011b8e2  ldrb       r0, [r0, #0x19]
0011b8e4  ldr        r1, [pc, #0xd4]
0011b8e6  ldrb       r0, [r1, r0]
0011b8e8  ldr        r1, [pc, #0xc4]
0011b8ea  ldr        r1, [r1]
0011b8ec  ldrb       r1, [r1, #0x1a]
0011b8ee  bics       r0, r1
0011b8f0  ldr        r1, [pc, #0xbc]
0011b8f2  ldr        r1, [r1]
0011b8f4  ldrb       r1, [r1, #0x19]
0011b8f6  ldr        r2, [pc, #0xc4]
0011b8f8  strb       r0, [r2, r1]
0011b8fa  cbnz       r0, #0x11b90c
0011b8fc  ldr        r0, [pc, #0xb0]
0011b8fe  ldr        r0, [r0]
0011b900  ldrb       r1, [r0, #0x1b]
0011b902  ldr        r0, [pc, #0xb4]
0011b904  ldrb       r0, [r0]
0011b906  bics       r0, r1
0011b908  ldr        r1, [pc, #0xac]
0011b90a  strb       r0, [r1]
0011b90c  ldr        r0, [pc, #0xa0]
0011b90e  ldr        r0, [r0]
0011b910  strh       r4, [r0, #0x14]
0011b912  mov        r0, r5
0011b914  bl         #0x11bd94
0011b918  movs       r1, #0
0011b91a  mov.w      r0, #0x102
0011b91e  bl         #0x11ae1c
0011b922  pop.w      {r4, r5, r6, r7, r8, pc}
0011b926  push.w     {r4, r5, r6, r7, r8, lr}
0011b92a  mov        r5, r0
0011b92c  mov        r7, r1
0011b92e  mov        r8, r2
0011b930  movs       r6, #0
0011b932  cmp        r5, #0xf
0011b934  blt        #0x11b93c
0011b936  movs       r0, #0x2a
0011b938  pop.w      {r4, r5, r6, r7, r8, pc}
0011b93c  bl         #0x11bd8c
0011b940  mov        r6, r0
0011b942  ldr        r0, [pc, #0x70]
0011b944  ldr.w      r4, [r0, r5, lsl #2]
0011b948  cbz        r4, #0x11b99c
0011b94a  ldrh       r0, [r4, #0x14]
0011b94c  cbz        r0, #0x11b992
0011b94e  movs       r0, #0
0011b950  strh       r0, [r4, #0x14]
0011b952  ldrb       r0, [r4, #0x16]
0011b954  and        r0, r0, #8
0011b958  cbnz       r0, #0x11b988
0011b95a  ldrb       r0, [r4, #0x1b]
0011b95c  ldr        r1, [pc, #0x58]
0011b95e  ldrb       r1, [r1]
0011b960  orrs       r0, r1
0011b962  ldr        r1, [pc, #0x54]
0011b964  strb       r0, [r1]
0011b966  ldrb       r0, [r4, #0x19]
0011b968  ldr        r1, [pc, #0x50]
0011b96a  ldrb       r0, [r1, r0]
0011b96c  ldrb       r1, [r4, #0x1a]
0011b96e  orrs       r0, r1
0011b970  ldrb       r1, [r4, #0x19]
0011b972  ldr        r2, [pc, #0x48]
0011b974  strb       r0, [r2, r1]
0011b976  mov        r0, r6
0011b978  bl         #0x11bd94
0011b97c  movs       r1, #0
0011b97e  mov.w      r0, #0x102
0011b982  bl         #0x11ae1c
0011b986  b          #0x11b98e
0011b988  mov        r0, r6
0011b98a  bl         #0x11bd94
0011b98e  movs       r0, #0
0011b990  b          #0x11b938
0011b992  mov        r0, r6
0011b994  bl         #0x11bd94
0011b998  movs       r0, #0x50
0011b99a  b          #0x11b938
0011b99c  mov        r0, r6
0011b99e  bl         #0x11bd94
0011b9a2  movs       r0, #0xb
0011b9a4  b          #0x11b938
0011b9a6  movs       r0, r0
0011b9a8  movs       r0, #0xb0
0011b9aa  movs       r0, r4
0011b9ac  movs       r0, #0xa8
0011b9ae  movs       r0, r4
0011b9b0  movs       r0, #0xa4
0011b9b2  movs       r0, r4
0011b9b4  movs       r7, #0x98
0011b9b6  movs       r0, r4
0011b9b8  movs       r0, #0x99
0011b9ba  movs       r0, r4
0011b9bc  movs       r0, #0x9a
0011b9be  movs       r0, r4
0011b9c0  movs       r0, #0x9c
0011b9c2  movs       r0, r4
0011b9c4  push       {r4, lr}
0011b9c6  mov        r3, r0
0011b9c8  add.w      r0, r3, r3, lsl #1
0011b9cc  ldr        r4, [pc, #0xa8]
0011b9ce  add.w      r0, r4, r0, lsl #2
0011b9d2  ldrb       r0, [r0, #1]
0011b9d4  pop        {r4, pc}
0011b9d6  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011b9da  mov        r4, r0
0011b9dc  mov        r8, r1
0011b9de  mov        sb, r2
0011b9e0  mov        sl, r3
0011b9e2  ldr.w      fp, [sp, #0x28]
0011b9e6  cmp        r4, #3
0011b9e8  blt        #0x11b9fa
0011b9ea  movs       r2, #2
0011b9ec  mov        r1, r4
0011b9ee  adr        r0, #0x8c
0011b9f0  bl         #0x11c078
0011b9f4  movs       r0, #0
0011b9f6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011b9fa  add.w      r0, r4, r4, lsl #1
0011b9fe  ldr        r1, [pc, #0x78]
0011ba00  add.w      r0, r1, r0, lsl #2
0011ba04  ldrb       r0, [r0, #1]
0011ba06  add.w      r1, r4, r4, lsl #1
0011ba0a  ldr        r2, [pc, #0x6c]
0011ba0c  add.w      r1, r2, r1, lsl #2
0011ba10  ldrb       r1, [r1, #3]
0011ba12  movs       r2, #3
0011ba14  smlabb     r0, r2, r1, r0
0011ba18  ldr        r1, [pc, #0x70]
0011ba1a  ldr.w      r7, [r1, r0, lsl #2]
0011ba1e  add.w      r5, r7, fp, lsl #2
0011ba22  ldr        r6, [r5]
0011ba24  add.w      r1, r4, r4, lsl #1
0011ba28  ldr        r2, [pc, #0x4c]
0011ba2a  add.w      r0, r2, r1, lsl #2
0011ba2e  mov        r3, sl
0011ba30  mov        r2, sb
0011ba32  mov        r1, r8
0011ba34  blx        r6
0011ba36  b          #0x11b9f6
0011ba38  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011ba3c  mov        r5, r0
0011ba3e  mov        sb, r1
0011ba40  mov        r4, r3
0011ba42  ldr        r6, [sp, #0x38]
0011ba44  ldrb       r0, [r6]
0011ba46  ldr        r1, [pc, #0x48]
0011ba48  ldr.w      fp, [r1, r0, lsl #2]
0011ba4c  add.w      sl, fp, r4, lsl #2
0011ba50  ldr.w      r8, [sl]
0011ba54  cbz        r4, #0x11ba5a
0011ba56  cmp        r4, #1
0011ba58  bne        #0x11ba6e
0011ba5a  mov        r7, r5
0011ba5c  ldr        r0, [r6, #4]
0011ba5e  add        r7, r0
0011ba60  mov        r1, sb
0011ba62  mov        r0, r7
0011ba64  ldr        r2, [sp, #8]
0011ba66  blx        r8
0011ba68  add        sp, #0x10
0011ba6a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011ba6e  mov        r1, sb
0011ba70  mov        r0, r5
0011ba72  ldr        r2, [sp, #8]
0011ba74  blx        r8
0011ba76  b          #0x11ba68
0011ba78  cmp        r0, #0xd8
0011ba7a  movs       r0, r4
0011ba7c  str        r6, [r6, #0x64]
0011ba7e  ldrsh      r3, [r6, r5]
0011ba80  ldr        r5, [r4, #0x64]
0011ba82  strb       r4, [r6, #9]
0011ba84  movs       r0, #0x79
0011ba86  strb       r5, [r4, #9]
0011ba88  movs       r0, #0x72
0011ba8a  movs       r0, r0
0011ba8c  cmp        r1, #8
0011ba8e  movs       r0, r4
0011ba90  cmp        r0, #0xfc
0011ba92  movs       r0, r4
0011ba94  push       {r4, r5, r6, lr}
0011ba96  mov        r4, r0
0011ba98  mov        r5, r1
0011ba9a  mov        r6, r2
0011ba9c  uxth       r0, r5
0011ba9e  movs       r2, #0
0011baa0  mov        r1, r2
0011baa2  bl         #0x11b384
0011baa6  str        r0, [r4]
0011baa8  ldr        r0, [r4]
0011baaa  cbnz       r0, #0x11bab2
0011baac  mov.w      r0, #-1
0011bab0  pop        {r4, r5, r6, pc}
0011bab2  movs       r0, #0
0011bab4  b          #0x11bab0
0011bab6  movs       r0, r0
0011bab8  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
0011babc  mov        sb, r0
0011babe  lsr.w      r4, sb, #0x11
0011bac2  lsl.w      r4, r4, #0x11
0011bac6  ubfx       r6, r4, #0x1b, #2
0011baca  ubfx       r8, r4, #0x17, #4
0011bace  ubfx       r7, r4, #0x11, #6
0011bad2  cmp.w      r8, #0xf
0011bad6  bne        #0x11bafe
0011bad8  cmp        r6, #2
0011bada  bne        #0x11baea
0011badc  ldr        r0, [pc, #0xf4]
0011bade  ldr        r0, [r0]
0011bae0  ldr        r1, [pc, #0xf4]
0011bae2  ldr        r1, [r1]
0011bae4  mla        r5, r7, r1, r0
0011bae8  b          #0x11bb3a
0011baea  cmp        r6, #1
0011baec  bne        #0x11bafc
0011baee  ldr        r0, [pc, #0xe4]
0011baf0  ldr        r0, [r0, #4]
0011baf2  ldr        r1, [pc, #0xe8]
0011baf4  ldr        r1, [r1]
0011baf6  mla        r5, r7, r1, r0
0011bafa  b          #0x11bb3a
0011bafc  b          #0x11bbc2
0011bafe  cmp        r6, #2
0011bb00  bne        #0x11bb14
0011bb02  ldr        r0, [pc, #0xdc]
0011bb04  add.w      r0, r0, r8, lsl #4
0011bb08  ldr        r0, [r0]
0011bb0a  ldr        r1, [pc, #0xcc]
0011bb0c  ldr        r1, [r1]
0011bb0e  mla        r5, r7, r1, r0
0011bb12  b          #0x11bb3a
0011bb14  cmp        r6, #1
0011bb16  bne        #0x11bb2a
0011bb18  ldr        r0, [pc, #0xc4]
0011bb1a  add.w      r0, r0, r8, lsl #4
0011bb1e  ldr        r0, [r0, #4]
0011bb20  ldr        r1, [pc, #0xb8]
0011bb22  ldr        r1, [r1]
0011bb24  mla        r5, r7, r1, r0
0011bb28  b          #0x11bb3a
0011bb2a  ldr        r0, [pc, #0xb4]
0011bb2c  add.w      r0, r0, r8, lsl #4
0011bb30  ldr        r0, [r0, #8]
0011bb32  ldr        r1, [pc, #0xb0]
0011bb34  ldr        r1, [r1]
0011bb36  mla        r5, r7, r1, r0
0011bb3a  str        r5, [sp]
0011bb3c  cmp        r6, #2
0011bb3e  bne        #0x11bb5a
0011bb40  ldr        r0, [pc, #0xa4]
0011bb42  ldr        r0, [r0]
0011bb44  str        r0, [sp, #4]
0011bb46  movs       r0, #2
0011bb48  str        r0, [sp, #8]
0011bb4a  ldr        r0, [pc, #0xa0]
0011bb4c  ldr        r0, [r0]
0011bb4e  cmp        r0, r4
0011bb50  bne        #0x11bb54
0011bb52  b          #0x11bbc2
0011bb54  ldr        r0, [pc, #0x94]
0011bb56  str        r4, [r0]
0011bb58  b          #0x11bb98
0011bb5a  cmp        r6, #1
0011bb5c  bne        #0x11bb7c
0011bb5e  ldr        r0, [pc, #0x90]
0011bb60  ldr        r0, [r0]
0011bb62  str        r0, [sp, #4]
0011bb64  movs       r0, #4
0011bb66  str        r0, [sp, #8]
0011bb68  ldr        r0, [pc, #0x80]
0011bb6a  adds       r0, r0, #4
0011bb6c  ldr        r0, [r0]
0011bb6e  cmp        r0, r4
0011bb70  bne        #0x11bb74
0011bb72  b          #0x11bbc2
0011bb74  ldr        r0, [pc, #0x74]
0011bb76  adds       r0, r0, #4
0011bb78  str        r4, [r0]
0011bb7a  b          #0x11bb98
0011bb7c  ldr        r0, [pc, #0x74]
0011bb7e  ldr        r0, [r0]
0011bb80  str        r0, [sp, #4]
0011bb82  movs       r0, #2
0011bb84  str        r0, [sp, #8]
0011bb86  ldr        r0, [pc, #0x64]
0011bb88  adds       r0, #8
0011bb8a  ldr        r0, [r0]
0011bb8c  cmp        r0, r4
0011bb8e  bne        #0x11bb92
0011bb90  b          #0x11bbc2
0011bb92  ldr        r0, [pc, #0x58]
0011bb94  adds       r0, #8
0011bb96  str        r4, [r0]
0011bb98  ldr        r1, [pc, #0x5c]
0011bb9a  ldr        r0, [sp]
0011bb9c  ldr        r1, [r1]
0011bb9e  add        r0, r1
0011bba0  str        r0, [sp]
0011bba2  ldrd       ip, r1, [sp]
0011bba6  lsr.w      r0, ip, #9
0011bbaa  ldr.w      ip, [pc, #0x50]
0011bbae  ldr        r2, [sp, #8]
0011bbb0  ldr.w      r3, [ip]
0011bbb4  blx        r3
0011bbb6  adds       r0, r0, #1
0011bbb8  cbnz       r0, #0x11bbbc
0011bbba  b          #0x11bbc2
0011bbbc  movs       r0, #0
0011bbbe  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
0011bbc2  movs       r2, #2
0011bbc4  mov        r1, sb
0011bbc6  adr        r0, #0x38
0011bbc8  bl         #0x11c078
0011bbcc  mov.w      r0, #-1
0011bbd0  b          #0x11bbbe
0011bbd2  movs       r0, r0
0011bbd4  subs       r4, r3, #7
0011bbd6  movs       r0, r4
0011bbd8  movs       r0, #0x2c
0011bbda  movs       r0, r4
0011bbdc  movs       r0, #0x34
0011bbde  movs       r0, r4
0011bbe0  movs       r1, #0xc
0011bbe2  movs       r0, r4
0011bbe4  movs       r0, #0x3c
0011bbe6  movs       r0, r4
0011bbe8  movs       r0, #0x28
0011bbea  movs       r0, r4
0011bbec  lsls       r4, r0, #2
0011bbee  stm        r0!, {r2}
0011bbf0  movs       r0, #0x30
0011bbf2  movs       r0, r4
0011bbf4  movs       r0, #0x38
0011bbf6  movs       r0, r4
0011bbf8  cmp        r1, #0x64
0011bbfa  movs       r0, r4
0011bbfc  movs       r3, #0xe8
0011bbfe  movs       r0, r4
0011bc00  str        r3, [r5, #0x54]
0011bc02  ldr        r2, [r6, #0x64]
0011bc04  ldr        r5, [r4, #0x44]
0011bc06  str        r7, [r3, #0x24]
0011bc08  ldr        r1, [r4, #0x64]
0011bc0a  movs       r0, #0x6b
0011bc0c  strb       r5, [r4, #1]
0011bc0e  subs       r2, #0x63
0011bc10  movs       r0, r0
0011bc12  movs       r0, r0
0011bc14  push.w     {r4, r5, r6, r7, r8, lr}
0011bc18  mov        r4, r0
0011bc1a  mov        r5, r1
0011bc1c  movs       r6, #0
0011bc1e  mov        r7, r5
0011bc20  cmp        r4, #0
0011bc22  blt        #0x11bc2a
0011bc24  cmp        r4, #0x3a
0011bc26  bge        #0x11bc2a
0011bc28  cbnz       r5, #0x11bc32
0011bc2a  mov.w      r0, #-1
0011bc2e  pop.w      {r4, r5, r6, r7, r8, pc}
0011bc32  bl         #0x11bd8c
0011bc36  mov        r6, r0
0011bc38  ldr        r0, [pc, #0xb8]
0011bc3a  str.w      r7, [r0, r4, lsl #2]
0011bc3e  mov        r0, r6
0011bc40  bl         #0x11bd94
0011bc44  movs       r0, #0
0011bc46  b          #0x11bc2e
0011bc48  ldr        r0, [pc, #0xac]
0011bc4a  ldr        r0, [r0]
0011bc4c  orr        r0, r0, #0x40000
0011bc50  ldr        r1, [pc, #0xa4]
0011bc52  str        r0, [r1]
0011bc54  ldr        r0, [pc, #0x9c]
0011bc56  ldr        r1, [pc, #0xa0]
0011bc58  subs       r1, #0x1c
0011bc5a  str        r0, [r1]
0011bc5c  bx         lr
0011bc5e  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011bc62  mov        r4, r0
0011bc64  mov        r5, r1
0011bc66  ldr        r0, [pc, #0x90]
0011bc68  subs       r0, #0x20
0011bc6a  ldr.w      r8, [r0]
0011bc6e  ldr.w      sb, [r5, #0x14]
0011bc72  ldr        r7, [r5, #0x18]
0011bc74  movs       r2, #2
0011bc76  mov        r1, r8
0011bc78  adr        r0, #0x80
0011bc7a  bl         #0x11c078
0011bc7e  movs       r2, #2
0011bc80  mov        r1, r5
0011bc82  adr        r0, #0x84
0011bc84  bl         #0x11c078
0011bc88  movs       r2, #2
0011bc8a  mov        r1, r4
0011bc8c  adr        r0, #0x8c
0011bc8e  bl         #0x11c078
0011bc92  movs       r2, #2
0011bc94  mov        r1, r7
0011bc96  adr        r0, #0x98
0011bc98  bl         #0x11c078
0011bc9c  movs       r2, #2
0011bc9e  mov        r1, sb
0011bca0  adr        r0, #0x94
0011bca2  bl         #0x11c078
0011bca6  and        r0, r4, #4
0011bcaa  cbz        r0, #0x11bce2
0011bcac  ldr        r0, [pc, #0x8c]
0011bcae  ldr        r0, [r0]
0011bcb0  ldrb       r1, [r0, #0x17]
0011bcb2  movs       r2, #2
0011bcb4  adr        r0, #0x88
0011bcb6  bl         #0x11c078
0011bcba  ldr        r0, [pc, #0x80]
0011bcbc  ldr        r0, [r0]
0011bcbe  movs       r2, #2
0011bcc0  ldr        r1, [r0]
0011bcc2  adr        r0, #0x84
0011bcc4  bl         #0x11c078
0011bcc8  movs       r6, #0
0011bcca  b          #0x11bcdc
0011bccc  ldr        r0, [pc, #0x80]
0011bcce  ldr.w      r1, [r0, r6, lsl #2]
0011bcd2  movs       r2, #2
0011bcd4  adr        r0, #0x7c
0011bcd6  bl         #0x11c078
0011bcda  adds       r6, r6, #1
0011bcdc  cmp        r6, #0xb
0011bcde  blt        #0x11bccc
0011bce0  nop        
0011bce2  movs       r2, #0
0011bce4  mov        r1, r2
0011bce6  adr        r0, #0x4c
0011bce8  bl         #0x11c078
0011bcec  mov        r0, r7
0011bcee  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011bcf2  movs       r0, r0
0011bcf4  movs       r3, #0
0011bcf6  movs       r0, r4
0011bcf8  stc        p0, c14, [r4, #-0]!
0011bcfc  muls       r1, r1, r1
0011bcfe  strh       r3, [r2, r1]
0011bd00  strb       r7, [r3, #0x19]
0011bd02  ldr        r1, [r4, #0x44]
0011bd04  movs       r2, r7
0011bd06  movs       r0, r0
0011bd08  str        r6, [r4, #0x14]
0011bd0a  ldr        r5, [r6, #0x44]
0011bd0c  ldrsh      r4, [r6, r5]
0011bd0e  str        r0, [r5, #0x14]
0011bd10  str        r6, [r5, #0x44]
0011bd12  str        r4, [r5, #0x54]
0011bd14  ldrsh      r2, [r6, r5]
0011bd16  strb       r3, [r6, #1]
0011bd18  movs       r2, r7
0011bd1a  movs       r0, r0
0011bd1c  str        r6, [r4, #0x14]
0011bd1e  ldr        r5, [r6, #0x44]
0011bd20  ldrsh      r4, [r6, r5]
0011bd22  str        r0, [r5, #0x14]
0011bd24  str        r6, [r5, #0x44]
0011bd26  str        r4, [r5, #0x54]
0011bd28  ldrsh      r2, [r6, r5]
0011bd2a  strb       r4, [r5, #9]
0011bd2c  movs       r2, r7
0011bd2e  movs       r0, r0
0011bd30  strb       r5, [r4, #1]
0011bd32  subs       r2, #0x63
0011bd34  movs       r0, r0
0011bd36  movs       r0, r0
0011bd38  strb       r4, [r5, #9]
0011bd3a  movs       r2, r7
0011bd3c  movs       r0, #0xa4
0011bd3e  movs       r0, r4
0011bd40  strb       r0, [r6, #9]
0011bd42  ldr        r1, [r5, #0x74]
0011bd44  movs       r2, r7
0011bd46  movs       r0, r0
0011bd48  strb       r0, [r6, #0xd]
0011bd4a  ldr        r4, [r6, #0x34]
0011bd4c  movs       r2, r7
0011bd4e  movs       r0, r0
0011bd50  movs       r0, #0xc8
0011bd52  movs       r0, r4
0011bd54  strb       r1, [r4, #1]
0011bd56  movs       r0, #0x70
0011bd58  ldr        r6, [r4, #0x14]
0011bd5a  str        r4, [r5, #0x54]
0011bd5c  movs       r2, r7
0011bd5e  movs       r0, r0
0011bd60  .data      ; eff3
0011bd62  strh       r1, [r1, #8]
0011bd64  cbz        r1, #0x11bd78
0011bd66  vmrs       r1, fpscr
0011bd6a  str        r1, [r0, #-0x4]!
0011bd6e  vstmdb     r0!, {s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31}
0011bd72  ldr        r1, [pc, #0xb8]
0011bd74  ldr        r2, [r1]
0011bd76  str        r0, [r2]
0011bd78  bx         lr
0011bd7a  vldmia     r0!, {s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31}
0011bd7e  ldm        r0!, {r1}
0011bd80  vmsr       fpscr, r1
0011bd84  ldr        r1, [pc, #0xa8]
0011bd86  ldr        r2, [r1]
0011bd88  str        r0, [r2]
0011bd8a  bx         lr
0011bd8c  .data      ; eff3
0011bd8e  strh       r0, [r2]
0011bd90  cpsid      i
0011bd92  bx         lr
0011bd94  .data      ; 80f3
0011bd96  ldrh       r0, [r2]
0011bd98  bx         lr
0011bd9a  .data      ; eff3
0011bd9c  strh       r1, [r2]
0011bd9e  movs       r1, #0x20
0011bda0  .data      ; 81f3
0011bda2  ldrh       r1, [r2]
0011bda4  bx         lr
0011bda6  .data      ; 80f3
0011bda8  ldrh       r1, [r2]
0011bdaa  bx         lr
0011bdac  ldr        r0, [pc, #0x84]
0011bdae  mov.w      r1, #0xff
0011bdb2  strb       r1, [r0]
0011bdb4  movs       r0, #0
0011bdb6  .data      ; 80f3
0011bdb8  ldrh       r1, [r1]
0011bdba  ldr        r0, [pc, #0x7c]
0011bdbc  ldr        r1, [r0]
0011bdbe  .data      ; 81f3
0011bdc0  ldrh       r0, [r1]
0011bdc2  ldr        r0, [pc, #0x78]
0011bdc4  movs       r1, #1
0011bdc6  strb       r1, [r0]
0011bdc8  ldr        r0, [pc, #0x74]
0011bdca  mov.w      r1, #0x10000000
0011bdce  str        r1, [r0]
0011bdd0  cpsie      i
0011bdd2  b          #0x11bdd2
0011bdd4  ldr        r0, [pc, #0x68]
0011bdd6  mov.w      r1, #0x10000000
0011bdda  str        r1, [r0]
0011bddc  bx         lr
0011bdde  ldr        r0, [pc, #0x60]
0011bde0  mov.w      r1, #0x10000000
0011bde4  str        r1, [r0]
0011bde6  bx         lr
0011bde8  cpsid      i
0011bdea  .data      ; eff3
0011bdec  strh       r1, [r1]
0011bdee  cbz        r0, #0x11bdfc
0011bdf0  subs       r0, #0x20
0011bdf2  stm.w      r0, {r4, r5, r6, r7, r8, sb, sl, fp}
0011bdf6  ldr        r1, [pc, #0x34]
0011bdf8  ldr        r1, [r1]
0011bdfa  str        r0, [r1]
0011bdfc  push       {lr}
0011bdfe  ldr        r0, [pc, #0x44]
0011be00  blx        r0
0011be02  ldr        lr, [sp], #4
0011be06  ldr        r0, [pc, #0x40]
0011be08  ldr        r1, [pc, #0x40]
0011be0a  ldrb       r2, [r1]
0011be0c  strb       r2, [r0]
0011be0e  ldr        r0, [pc, #0x1c]
0011be10  ldr        r1, [pc, #0x1c]
0011be12  ldr        r2, [r1]
0011be14  str        r2, [r0]
0011be16  ldr        r0, [r2]
0011be18  ldm.w      r0, {r4, r5, r6, r7, r8, sb, sl, fp}
0011be1c  adds       r0, #0x20
0011be1e  .data      ; 80f3
0011be20  ldrh       r1, [r1]
0011be22  orr        lr, lr, #4
0011be26  cpsie      i
0011be28  bx         lr
0011be2a  nop        
0011be2c  movs       r0, #0xa4
0011be2e  movs       r0, r4
0011be30  movs       r0, #0xac
0011be32  movs       r0, r4
0011be34  stc        p0, c14, [r2, #-0]!
0011be38  movs       r0, #0x80
0011be3a  movs       r0, r4
0011be3c  movs       r0, #0x9c
0011be3e  movs       r0, r4
0011be40  stc        p0, c14, [r4, #-0]
0011be44  add        r5, sp, #0xfc
0011be46  movs       r1, r2
0011be48  movs       r0, #0x97
0011be4a  movs       r0, r4
0011be4c  movs       r0, #0x98
0011be4e  movs       r0, r4
0011be50  push       {r4, lr}
0011be52  mov        r3, r0
0011be54  b          #0x11be5c
0011be56  strb       r1, [r3]
0011be58  adds       r3, r3, #1
0011be5a  subs       r2, r2, #1
0011be5c  cmp        r2, #0
0011be5e  bne        #0x11be56
0011be60  pop        {r4, pc}
0011be62  push       {r4, r5, lr}
0011be64  mov        r3, r0
0011be66  mov        r4, r1
0011be68  b          #0x11be74
0011be6a  ldrb       r5, [r4]
0011be6c  strb       r5, [r3]
0011be6e  adds       r4, r4, #1
0011be70  adds       r3, r3, #1
0011be72  subs       r2, r2, #1
0011be74  cmp        r2, #0
0011be76  bne        #0x11be6a
0011be78  pop        {r4, r5, pc}
0011be7a  push       {r4, r5, r6, r7, lr}
0011be7c  mov        r3, r0
0011be7e  movs       r0, #0
0011be80  mov        r6, r3
0011be82  mov        r4, r1
0011be84  mov        r5, r2
0011be86  b          #0x11be9c
0011be88  ldrb       r7, [r6]
0011be8a  ldrb.w     ip, [r4]
0011be8e  sub.w      r0, r7, ip
0011be92  cbz        r0, #0x11be96
0011be94  b          #0x11bea0
0011be96  adds       r6, r6, #1
0011be98  adds       r4, r4, #1
0011be9a  subs       r5, r5, #1
0011be9c  cmp        r5, #0
0011be9e  bne        #0x11be88
0011bea0  nop        
0011bea2  pop        {r4, r5, r6, r7, pc}
0011bea4  push       {r4, lr}
0011bea6  mov        r3, r0
0011bea8  mov        r4, r1
0011beaa  mov        r1, r3
0011beac  b          #0x11beb0
0011beae  adds       r1, r1, #1
0011beb0  ldrb       r0, [r1]
0011beb2  cmp        r0, #0
0011beb4  bne        #0x11beae
0011beb6  subs       r0, r1, r3
0011beb8  pop        {r4, pc}
0011beba  push       {r4, lr}
0011bebc  mov        r3, r0
0011bebe  mov        r0, r3
0011bec0  cbz        r3, #0x11bec4
0011bec2  cbnz       r1, #0x11bec6
0011bec4  pop        {r4, pc}
0011bec6  cbz        r2, #0x11bef2
0011bec8  b          #0x11becc
0011beca  adds       r3, r3, #1
0011becc  ldrb       r4, [r3]
0011bece  cmp        r4, #0
0011bed0  bne        #0x11beca
0011bed2  ldrb       r4, [r1]
0011bed4  strb       r4, [r3]
0011bed6  b          #0x11beea
0011bed8  adds       r3, r3, #1
0011beda  adds       r1, r1, #1
0011bedc  ldrb       r4, [r1]
0011bede  strb       r4, [r3]
0011bee0  subs       r2, r2, #1
0011bee2  cbnz       r2, #0x11beea
0011bee4  movs       r4, #0
0011bee6  strb       r4, [r3]
0011bee8  b          #0x11bef0
0011beea  ldrb       r4, [r3]
0011beec  cmp        r4, #0
0011beee  bne        #0x11bed8
0011bef0  nop        
0011bef2  nop        
0011bef4  b          #0x11bec4
0011bef6  push       {r4, r5, lr}
0011bef8  mov        r3, r0
0011befa  mov        r4, r1
0011befc  movs       r1, #0
0011befe  movs       r5, #0
0011bf00  b          #0x11bf16
0011bf02  ldrb       r1, [r3]
0011bf04  adds       r3, r3, #1
0011bf06  ldrb       r5, [r4]
0011bf08  adds       r4, r4, #1
0011bf0a  cbz        r1, #0x11bf10
0011bf0c  cmp        r1, r5
0011bf0e  beq        #0x11bf14
0011bf10  subs       r0, r1, r5
0011bf12  pop        {r4, r5, pc}
0011bf14  subs       r2, r2, #1
0011bf16  cmp        r2, #0
0011bf18  bne        #0x11bf02
0011bf1a  subs       r0, r1, r5
0011bf1c  b          #0x11bf12
0011bf1e  push       {r4, lr}
0011bf20  mov        r3, r0
0011bf22  mov        r0, r3
0011bf24  b          #0x11bf38
0011bf26  ldrb       r4, [r1]
0011bf28  strb       r4, [r3]
0011bf2a  ldrb       r4, [r3]
0011bf2c  cbz        r4, #0x11bf36
0011bf2e  subs       r2, r2, #1
0011bf30  adds       r3, r3, #1
0011bf32  adds       r1, r1, #1
0011bf34  b          #0x11bf38
0011bf36  b          #0x11bf3c
0011bf38  cmp        r2, #0
0011bf3a  bne        #0x11bf26
0011bf3c  nop        
0011bf3e  cbz        r2, #0x11bf44
0011bf40  adds       r3, r3, #1
0011bf42  subs       r2, r2, #1
0011bf44  b          #0x11bf4e
0011bf46  movs       r4, #0
0011bf48  strb       r4, [r3]
0011bf4a  adds       r3, r3, #1
0011bf4c  subs       r2, r2, #1
0011bf4e  cmp        r2, #0
0011bf50  bne        #0x11bf46
0011bf52  pop        {r4, pc}
0011bf54  push       {r4, lr}
0011bf56  mov        r3, r0
0011bf58  mov        r4, r1
0011bf5a  mov        r1, r3
0011bf5c  b          #0x11bf60
0011bf5e  adds       r1, r1, #2
0011bf60  ldrh       r0, [r1]
0011bf62  cmp        r0, #0
0011bf64  bne        #0x11bf5e
0011bf66  subs       r0, r1, r3
0011bf68  pop        {r4, pc}
0011bf6a  push       {r4, r5, lr}
0011bf6c  mov        r3, r1
0011bf6e  mov        r1, r0
0011bf70  mov        r4, r3
0011bf72  b          #0x11bf86
0011bf74  ldrh       r5, [r4]
0011bf76  strh       r5, [r1]
0011bf78  ldrh       r5, [r1]
0011bf7a  cbz        r5, #0x11bf84
0011bf7c  subs       r2, r2, #1
0011bf7e  adds       r1, r1, #2
0011bf80  adds       r4, r4, #2
0011bf82  b          #0x11bf86
0011bf84  b          #0x11bf8a
0011bf86  cmp        r2, #0
0011bf88  bgt        #0x11bf74
0011bf8a  nop        
0011bf8c  cbnz       r2, #0x11bf94
0011bf8e  movs       r5, #0
0011bf90  strh       r5, [r1]
0011bf92  adds       r1, r1, #2
0011bf94  pop        {r4, r5, pc}
0011bf96  push       {r4, r5, lr}
0011bf98  mov        r3, r1
0011bf9a  mov        r1, r0
0011bf9c  mov        r4, r3
0011bf9e  cbz        r0, #0x11bfa2
0011bfa0  cbnz       r3, #0x11bfa4
0011bfa2  pop        {r4, r5, pc}
0011bfa4  cbz        r2, #0x11bfd0
0011bfa6  b          #0x11bfaa
0011bfa8  adds       r1, r1, #2
0011bfaa  ldrh       r5, [r1]
0011bfac  cmp        r5, #0
0011bfae  bne        #0x11bfa8
0011bfb0  ldrh       r5, [r4]
0011bfb2  strh       r5, [r1]
0011bfb4  b          #0x11bfc8
0011bfb6  adds       r1, r1, #2
0011bfb8  adds       r4, r4, #2
0011bfba  ldrh       r5, [r4]
0011bfbc  strh       r5, [r1]
0011bfbe  subs       r2, r2, #1
0011bfc0  cbnz       r2, #0x11bfc8
0011bfc2  movs       r5, #0
0011bfc4  strh       r5, [r1]
0011bfc6  b          #0x11bfce
0011bfc8  ldrh       r5, [r1]
0011bfca  cmp        r5, #0
0011bfcc  bne        #0x11bfb6
0011bfce  nop        
0011bfd0  nop        
0011bfd2  b          #0x11bfa2
0011bfd4  push.w     {r4, r5, r6, r7, r8, sb, lr}
0011bfd8  mov        r3, r0
0011bfda  mov        r6, r1
0011bfdc  mov        r4, r2
0011bfde  mov        r1, r6
0011bfe0  movs       r0, #0
0011bfe2  nop        
0011bfe4  mov.w      ip, #0xa
0011bfe8  udiv       r8, r3, ip
0011bfec  mls        ip, ip, r8, r3
0011bff0  add.w      ip, ip, #0x30
0011bff4  mov        r8, r0
0011bff6  add.w      sb, r0, #1
0011bffa  and        r0, sb, #0xff
0011bffe  strb.w     ip, [r1, r8]
0011c002  mov.w      ip, #0xa
0011c006  udiv       r3, r3, ip
0011c00a  cmp        r3, #0
0011c00c  bne        #0x11bfe4
0011c00e  cmp        r4, #1
0011c010  ble        #0x11c02e
0011c012  cmp        r4, #8
0011c014  bgt        #0x11c02e
0011c016  b          #0x11c02a
0011c018  mov.w      sb, #0x30
0011c01c  mov        ip, r0
0011c01e  add.w      r8, r0, #1
0011c022  and        r0, r8, #0xff
0011c026  strb.w     sb, [r1, ip]
0011c02a  cmp        r0, r4
0011c02c  blt        #0x11c018
0011c02e  mov.w      ip, #0
0011c032  strb.w     ip, [r1, r0]
0011c036  cmp        r0, #1
0011c038  ble        #0x11c074
0011c03a  sub.w      ip, r0, #1
0011c03e  and        r5, ip, #0xff
0011c042  movs       r2, #0
0011c044  b          #0x11c066
0011c046  ldrb       r7, [r1, r2]
0011c048  ldrb.w     ip, [r1, r5]
0011c04c  strb.w     ip, [r1, r2]
0011c050  mov        ip, r5
0011c052  sub.w      r8, r5, #1
0011c056  and        r5, r8, #0xff
0011c05a  strb.w     r7, [r1, ip]
0011c05e  add.w      ip, r2, #1
0011c062  and        r2, ip, #0xff
0011c066  add.w      ip, r0, #1
0011c06a  add.w      r8, ip, ip, lsr #31
0011c06e  cmp.w      r2, r8, asr #1
0011c072  blt        #0x11c046
0011c074  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0011c078  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011c07c  sub        sp, #0x18
0011c07e  mov        r6, r0
0011c080  mov        r5, r2
0011c082  ldr.w      sl, [pc, #0x268]
0011c086  str.w      sl, [sp, #4]
0011c08a  ldr.w      sl, [sp, #4]
0011c08e  ldrb.w     sb, [sl, #7]
0011c092  ldr.w      sl, [sp, #4]
0011c096  ldrb.w     sl, [sl, #8]
0011c09a  str.w      sl, [sp]
0011c09e  mov.w      sl, #-0x40000000
0011c0a2  ldr.w      r8, [sl]
0011c0a6  bic        sl, r8, #0x100000
0011c0aa  mov.w      fp, #-0x40000000
0011c0ae  str.w      sl, [fp]
0011c0b2  orr        sl, r8, #0x100000
0011c0b6  str.w      sl, [fp]
0011c0ba  ldr.w      sl, [pc, #0x234]
0011c0be  ldr.w      sl, [sl, #8]
0011c0c2  str.w      sl, [sp, #0x14]
0011c0c6  ldr.w      sl, [sp, #0x14]
0011c0ca  orr        sl, sl, #0x100000
0011c0ce  ldr.w      fp, [pc, #0x220]
0011c0d2  str.w      sl, [fp, #8]
0011c0d6  ldr.w      fp, [pc, #0x21c]
0011c0da  add.w      sl, fp, sb, lsl #2
0011c0de  ldr.w      sl, [sl, #4]
0011c0e2  str.w      sl, [sp, #0x10]
0011c0e6  movw       sl, #0x3029
0011c0ea  mov        lr, fp
0011c0ec  add.w      fp, lr, sb, lsl #2
0011c0f0  str.w      sl, [fp, #4]
0011c0f4  ldr.w      sl, [pc, #0x200]
0011c0f8  ldr.w      sl, [sl, #0x10]
0011c0fc  str.w      sl, [sp, #8]
0011c100  mov.w      sl, #0xd000d0
0011c104  ldr.w      fp, [pc, #0x1f0]
0011c108  str.w      sl, [fp, #0x10]
0011c10c  mov        sl, fp
0011c10e  ldr.w      sl, [sl]
0011c112  str.w      sl, [sp, #0xc]
0011c116  ldr.w      sl, [pc, #0x1e4]
0011c11a  str.w      sl, [fp]
0011c11e  mov.w      sl, #0x1f
0011c122  str.w      sl, [fp, #0xc]
0011c126  cmp        r5, #3
0011c128  bne        #0x11c1be
0011c12a  mov        r0, r6
0011c12c  movs       r7, #0
0011c12e  movs       r3, #0
0011c130  b          #0x11c1b4
0011c132  ldrb       r4, [r0]
0011c134  adds       r0, r0, #1
0011c136  and        r1, r4, #0xf
0011c13a  lsrs       r2, r4, #4
0011c13c  cmp        r2, #0xa
0011c13e  bge        #0x11c14a
0011c140  add.w      sl, r2, #0x30
0011c144  and        r2, sl, #0xff
0011c148  b          #0x11c152
0011c14a  add.w      sl, r2, #0x57
0011c14e  and        r2, sl, #0xff
0011c152  cmp        r1, #0xa
0011c154  bge        #0x11c160
0011c156  add.w      sl, r1, #0x30
0011c15a  and        r1, sl, #0xff
0011c15e  b          #0x11c168
0011c160  add.w      sl, r1, #0x57
0011c164  and        r1, sl, #0xff
0011c168  and        sl, r3, #0xf
0011c16c  cmp.w      sl, #0
0011c170  bne        #0x11c17e
0011c172  mov.w      sl, #0xa
0011c176  ldr.w      fp, [pc, #0x180]
0011c17a  str.w      sl, [fp, #8]
0011c17e  ldr.w      sl, [pc, #0x178]
0011c182  str.w      r2, [sl, #8]
0011c186  str.w      r1, [sl, #8]
0011c18a  mov.w      sl, #0x20
0011c18e  ldr.w      fp, [pc, #0x168]
0011c192  str.w      sl, [fp, #8]
0011c196  adds       r7, r7, #3
0011c198  cmp        r7, #0xe
0011c19a  bls        #0x11c1b2
0011c19c  movs       r7, #0
0011c19e  nop        
0011c1a0  ldr.w      sl, [pc, #0x154]
0011c1a4  ldr.w      sl, [sl, #0xc]
0011c1a8  and        sl, sl, #0x200000
0011c1ac  cmp.w      sl, #0
0011c1b0  bne        #0x11c1a0
0011c1b2  adds       r3, r3, #1
0011c1b4  ldr.w      sl, [sp, #0x1c]
0011c1b8  cmp        r3, sl
0011c1ba  blo        #0x11c132
0011c1bc  b          #0x11c28c
0011c1be  cbz        r5, #0x11c1c4
0011c1c0  cmp        r5, #2
0011c1c2  bne        #0x11c21e
0011c1c4  mov        r0, r6
0011c1c6  mov.w      ip, #0
0011c1ca  b          #0x11c200
0011c1cc  ldrb.w     sl, [r0]
0011c1d0  ldr.w      fp, [pc, #0x124]
0011c1d4  str.w      sl, [fp, #8]
0011c1d8  adds       r0, r0, #1
0011c1da  add.w      sl, ip, #1
0011c1de  and        ip, sl, #0xff
0011c1e2  cmp.w      ip, #0x10
0011c1e6  blt        #0x11c200
0011c1e8  mov.w      ip, #0
0011c1ec  nop        
0011c1ee  ldr.w      sl, [pc, #0x108]
0011c1f2  ldr.w      sl, [sl, #0xc]
0011c1f6  and        sl, sl, #0x200000
0011c1fa  cmp.w      sl, #0
0011c1fe  bne        #0x11c1ee
0011c200  ldrb.w     sl, [r0]
0011c204  cmp.w      sl, #0
0011c208  bne        #0x11c1cc
0011c20a  nop        
0011c20c  ldr.w      sl, [pc, #0xe8]
0011c210  ldr.w      sl, [sl, #0xc]
0011c214  and        sl, sl, #0x200000
0011c218  cmp.w      sl, #0
0011c21c  bne        #0x11c20c
0011c21e  cbnz       r5, #0x11c222
0011c220  b          #0x11c28c
0011c222  add        r0, sp, #0x1c
0011c224  adds       r0, r0, #3
0011c226  mov.w      sl, #0x30
0011c22a  ldr.w      fp, [pc, #0xcc]
0011c22e  str.w      sl, [fp, #8]
0011c232  mov.w      sl, #0x78
0011c236  str.w      sl, [fp, #8]
0011c23a  movs       r3, #0
0011c23c  b          #0x11c286
0011c23e  ldrb       r4, [r0], #-1
0011c242  and        r1, r4, #0xf
0011c246  lsrs       r2, r4, #4
0011c248  cmp        r2, #0xa
0011c24a  bge        #0x11c25a
0011c24c  add.w      sl, r2, #0x30
0011c250  ldr.w      fp, [pc, #0xa4]
0011c254  str.w      sl, [fp, #8]
0011c258  b          #0x11c266
0011c25a  add.w      sl, r2, #0x57
0011c25e  ldr.w      fp, [pc, #0x98]
0011c262  str.w      sl, [fp, #8]
0011c266  cmp        r1, #0xa
0011c268  bge        #0x11c278
0011c26a  add.w      sl, r1, #0x30
0011c26e  ldr.w      fp, [pc, #0x88]
0011c272  str.w      sl, [fp, #8]
0011c276  b          #0x11c284
0011c278  add.w      sl, r1, #0x57
0011c27c  ldr.w      fp, [pc, #0x78]
0011c280  str.w      sl, [fp, #8]
0011c284  adds       r3, r3, #1
0011c286  cmp        r3, #4
0011c288  blo        #0x11c23e
0011c28a  nop        
0011c28c  mov.w      sl, #0xa
0011c290  ldr.w      fp, [pc, #0x64]
0011c294  str.w      sl, [fp, #8]
0011c298  nop        
0011c29a  ldr.w      sl, [pc, #0x5c]
0011c29e  ldr.w      sl, [sl, #0xc]
0011c2a2  and        sl, sl, #0x200000
0011c2a6  cmp.w      sl, #0
0011c2aa  bne        #0x11c29a
0011c2ac  mov.w      sl, #-0x40000000
0011c2b0  str.w      r8, [sl]
0011c2b4  ldr.w      fp, [pc, #0x38]
0011c2b8  ldr.w      sl, [sp, #0x14]
0011c2bc  str.w      sl, [fp, #8]
0011c2c0  ldr.w      lr, [pc, #0x30]
0011c2c4  add.w      fp, lr, sb, lsl #2
0011c2c8  ldr.w      sl, [sp, #0x10]
0011c2cc  str.w      sl, [fp, #4]
0011c2d0  ldr.w      fp, [pc, #0x24]
0011c2d4  ldr.w      sl, [sp, #8]
0011c2d8  str.w      sl, [fp, #0x10]
0011c2dc  ldr.w      sl, [sp, #0xc]
0011c2e0  str.w      sl, [fp]
0011c2e4  add        sp, #0x24
0011c2e6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011c2ea  movs       r0, r0
0011c2ec  ldrb       r0, [r0, #0x1f]
0011c2ee  movs       r0, r4
0011c2f0  asrs       r0, r0, #0x20
0011c2f2  .data      ; 00c0
0011c2f4  movs       r0, r0
0011c2f6  stm        r0!, {r2, r3, r4}
0011c2f8  movs       r0, r0
0011c2fa  stm        r0!, {r0, r2, r3}
0011c2fc  strh       r3, [r0]
0011c2fe  .data      ; 00f0
0011c300  push.w     {r4, r5, r6, r7, r8, lr}
0011c304  mov        r4, r0
0011c306  mov        r5, r1
0011c308  mov        r6, r2
0011c30a  movs       r7, #0
0011c30c  nop        
0011c30e  cmp        r4, #6
0011c310  bne        #0x11c376
0011c312  cbnz       r5, #0x11c31a
0011c314  subs       r0, r0, #7
0011c316  pop.w      {r4, r5, r6, r7, r8, pc}
0011c31a  bl         #0x11bd8c
0011c31e  mov        r7, r0
0011c320  ldr        r0, [pc, #0x254]
0011c322  ldrb       r0, [r0]
0011c324  cbnz       r0, #0x11c33c
0011c326  mov        r0, r7
0011c328  bl         #0x11bd94
0011c32c  movs       r2, #2
0011c32e  movs       r1, #0x52
0011c330  adr        r0, #0x248
0011c332  bl         #0x11c078
0011c336  mvn        r0, #0x83
0011c33a  b          #0x11c316
0011c33c  ldr        r1, [pc, #0x250]
0011c33e  ldr        r2, [pc, #0x254]
0011c340  ldrb       r2, [r2]
0011c342  add.w      r0, r1, r2, lsl #4
0011c346  movs       r2, #0x10
0011c348  mov        r1, r5
0011c34a  bl         #0x11be62
0011c34e  ldr        r0, [pc, #0x244]
0011c350  ldrb       r0, [r0]
0011c352  adds       r0, r0, #1
0011c354  movs       r1, #5
0011c356  sdiv       r2, r0, r1
0011c35a  mls        r0, r1, r2, r0
0011c35e  ldr        r1, [pc, #0x234]
0011c360  strb       r0, [r1]
0011c362  ldr        r0, [pc, #0x214]
0011c364  ldrb       r0, [r0]
0011c366  subs       r0, r0, #1
0011c368  ldr        r1, [pc, #0x20c]
0011c36a  strb       r0, [r1]
0011c36c  mov        r0, r7
0011c36e  bl         #0x11bd94
0011c372  movs       r0, #0
0011c374  b          #0x11c316
0011c376  cbz        r5, #0x11c37c
0011c378  cmp        r4, #5
0011c37a  blt        #0x11c382
0011c37c  mov.w      r0, #-1
0011c380  b          #0x11c316
0011c382  bl         #0x11bd8c
0011c386  mov        r7, r0
0011c388  ldr        r0, [pc, #0x20c]
0011c38a  ldrb       r0, [r0, r4]
0011c38c  cbnz       r0, #0x11c3a4
0011c38e  mov        r0, r7
0011c390  bl         #0x11bd94
0011c394  movs       r2, #2
0011c396  movs       r1, #0x67
0011c398  adr        r0, #0x1e0
0011c39a  bl         #0x11c078
0011c39e  mvn        r0, #0x83
0011c3a2  b          #0x11c316
0011c3a4  cmp        r4, #3
0011c3a6  bne        #0x11c3b8
0011c3a8  ldr        r0, [pc, #0x1f0]
0011c3aa  ldrb       r0, [r0, r4]
0011c3ac  ldr        r1, [pc, #0x1f0]
0011c3ae  add.w      r0, r1, r0, lsl #1
0011c3b2  ldrh       r1, [r5]
0011c3b4  strh       r1, [r0]
0011c3b6  b          #0x11c3e6
0011c3b8  cmp        r4, #4
0011c3ba  bne        #0x11c3cc
0011c3bc  ldr        r0, [pc, #0x1dc]
0011c3be  ldrb       r0, [r0, r4]
0011c3c0  ldr        r1, [pc, #0x1e0]
0011c3c2  add.w      r0, r1, r0, lsl #2
0011c3c6  ldr        r1, [r5]
0011c3c8  str        r1, [r0]
0011c3ca  b          #0x11c3e6
0011c3cc  add.w      r1, r4, r4, lsl #2
0011c3d0  ldr        r2, [pc, #0x1d4]
0011c3d2  add.w      r1, r2, r1, lsl #4
0011c3d6  ldr        r2, [pc, #0x1c4]
0011c3d8  ldrb       r2, [r2, r4]
0011c3da  add.w      r0, r1, r2, lsl #4
0011c3de  movs       r2, #0x10
0011c3e0  mov        r1, r5
0011c3e2  bl         #0x11be62
0011c3e6  ldr        r0, [pc, #0x1b4]
0011c3e8  ldrb       r0, [r0, r4]
0011c3ea  adds       r0, r0, #1
0011c3ec  ldr        r1, [pc, #0x1bc]
0011c3ee  ldrb       r1, [r1, r4]
0011c3f0  sdiv       r2, r0, r1
0011c3f4  mls        r0, r1, r2, r0
0011c3f8  ldr        r1, [pc, #0x1a0]
0011c3fa  strb       r0, [r1, r4]
0011c3fc  ldr        r0, [pc, #0x198]
0011c3fe  ldrb       r0, [r0, r4]
0011c400  subs       r0, r0, #1
0011c402  ldr        r1, [pc, #0x194]
0011c404  strb       r0, [r1, r4]
0011c406  mov        r0, r7
0011c408  bl         #0x11bd94
0011c40c  movs       r0, #0
0011c40e  b          #0x11c316
0011c410  push.w     {r4, r5, r6, r7, r8, lr}
0011c414  mov        r4, r0
0011c416  mov        r5, r1
0011c418  mov        r6, r2
0011c41a  nop        
0011c41c  nop        
0011c41e  movs       r7, #0
0011c420  cmp        r4, #6
0011c422  bne        #0x11c446
0011c424  bl         #0x11bd8c
0011c428  mov        r7, r0
0011c42a  movs       r0, #0
0011c42c  ldr        r1, [pc, #0x180]
0011c42e  strb       r0, [r1]
0011c430  ldr        r1, [pc, #0x160]
0011c432  strb       r0, [r1]
0011c434  movs       r0, #5
0011c436  ldr        r1, [pc, #0x140]
0011c438  strb       r0, [r1]
0011c43a  mov        r0, r7
0011c43c  bl         #0x11bd94
0011c440  movs       r0, #0
0011c442  pop.w      {r4, r5, r6, r7, r8, pc}
0011c446  cmp        r4, #5
0011c448  blt        #0x11c450
0011c44a  mov.w      r0, #-1
0011c44e  b          #0x11c442
0011c450  bl         #0x11bd8c
0011c454  mov        r7, r0
0011c456  movs       r0, #0
0011c458  ldr        r1, [pc, #0x158]
0011c45a  strb       r0, [r1, r4]
0011c45c  ldr        r1, [pc, #0x13c]
0011c45e  strb       r0, [r1, r4]
0011c460  ldr        r0, [pc, #0x148]
0011c462  ldrb       r0, [r0, r4]
0011c464  ldr        r1, [pc, #0x130]
0011c466  strb       r0, [r1, r4]
0011c468  mov        r0, r7
0011c46a  bl         #0x11bd94
0011c46e  movs       r0, #0
0011c470  b          #0x11c442
0011c472  push.w     {r4, r5, r6, r7, r8, lr}
0011c476  mov        r4, r0
0011c478  mov        r5, r1
0011c47a  mov        r6, r2
0011c47c  movs       r7, #0
0011c47e  nop        
0011c480  cmp        r4, #6
0011c482  bne        #0x11c4e0
0011c484  cbnz       r5, #0x11c48c
0011c486  subs       r0, r0, #7
0011c488  pop.w      {r4, r5, r6, r7, r8, pc}
0011c48c  bl         #0x11bd8c
0011c490  mov        r7, r0
0011c492  ldr        r0, [pc, #0xe4]
0011c494  ldrb       r0, [r0]
0011c496  cmp        r0, #5
0011c498  blt        #0x11c4a6
0011c49a  mov        r0, r7
0011c49c  bl         #0x11bd94
0011c4a0  mvn        r0, #0x22
0011c4a4  b          #0x11c488
0011c4a6  ldr        r0, [pc, #0xe8]
0011c4a8  ldr        r2, [pc, #0x104]
0011c4aa  ldrb       r2, [r2]
0011c4ac  add.w      r1, r0, r2, lsl #4
0011c4b0  movs       r2, #0x10
0011c4b2  mov        r0, r5
0011c4b4  bl         #0x11be62
0011c4b8  ldr        r0, [pc, #0xf4]
0011c4ba  ldrb       r0, [r0]
0011c4bc  adds       r0, r0, #1
0011c4be  movs       r1, #5
0011c4c0  sdiv       r2, r0, r1
0011c4c4  mls        r0, r1, r2, r0
0011c4c8  ldr        r1, [pc, #0xe4]
0011c4ca  strb       r0, [r1]
0011c4cc  ldr        r0, [pc, #0xa8]
0011c4ce  ldrb       r0, [r0]
0011c4d0  adds       r0, r0, #1
0011c4d2  ldr        r1, [pc, #0xa4]
0011c4d4  strb       r0, [r1]
0011c4d6  mov        r0, r7
0011c4d8  bl         #0x11bd94
0011c4dc  movs       r0, #0
0011c4de  b          #0x11c488
0011c4e0  cbz        r5, #0x11c4e6
0011c4e2  cmp        r4, #5
0011c4e4  blt        #0x11c4ec
0011c4e6  mov.w      r0, #-1
0011c4ea  b          #0x11c488
0011c4ec  bl         #0x11bd8c
0011c4f0  mov        r7, r0
0011c4f2  ldr        r0, [pc, #0xa4]
0011c4f4  ldrb       r0, [r0, r4]
0011c4f6  ldr        r1, [pc, #0xb4]
0011c4f8  ldrb       r1, [r1, r4]
0011c4fa  cmp        r0, r1
0011c4fc  blt        #0x11c50a
0011c4fe  mov        r0, r7
0011c500  bl         #0x11bd94
0011c504  mvn        r0, #0x22
0011c508  b          #0x11c488
0011c50a  cmp        r4, #3
0011c50c  bne        #0x11c51e
0011c50e  ldr        r0, [pc, #0xa4]
0011c510  ldrb       r0, [r0, r4]
0011c512  ldr        r1, [pc, #0x8c]
0011c514  add.w      r0, r1, r0, lsl #1
0011c518  ldrh       r0, [r0]
0011c51a  strh       r0, [r5]
0011c51c  b          #0x11c54c
0011c51e  cmp        r4, #4
0011c520  bne        #0x11c532
0011c522  ldr        r0, [pc, #0x90]
0011c524  ldrb       r0, [r0, r4]
0011c526  ldr        r1, [pc, #0x7c]
0011c528  add.w      r0, r1, r0, lsl #2
0011c52c  ldr        r0, [r0]
0011c52e  str        r0, [r5]
0011c530  b          #0x11c54c
0011c532  add.w      r0, r4, r4, lsl #2
0011c536  ldr        r2, [pc, #0x70]
0011c538  add.w      r0, r2, r0, lsl #4
0011c53c  ldr        r2, [pc, #0x74]
0011c53e  ldrb       r2, [r2, r4]
0011c540  add.w      r1, r0, r2, lsl #4
0011c544  movs       r2, #0x10
0011c546  mov        r0, r5
0011c548  bl         #0x11be62
0011c54c  ldr        r0, [pc, #0x64]
0011c54e  ldrb       r0, [r0, r4]
0011c550  adds       r0, r0, #1
0011c552  ldr        r1, [pc, #0x58]
0011c554  ldrb       r1, [r1, r4]
0011c556  sdiv       r2, r0, r1
0011c55a  mls        r0, r1, r2, r0
0011c55e  ldr        r1, [pc, #0x54]
0011c560  strb       r0, [r1, r4]
0011c562  ldr        r0, [pc, #0x34]
0011c564  ldrb       r0, [r0, r4]
0011c566  adds       r0, r0, #1
0011c568  ldr        r1, [pc, #0x2c]
0011c56a  strb       r0, [r1, r4]
0011c56c  mov        r0, r7
0011c56e  bl         #0x11bd94
0011c572  movs       r0, #0
0011c574  b          #0x11c488
0011c576  movs       r0, r0
0011c578  movs       r0, #0x1b
0011c57a  movs       r0, r4
0011c57c  strb       r5, [r5, #5]
0011c57e  strb       r7, [r3, #0xd]
0011c580  ldr        r5, [r4, #0x64]
0011c582  movs       r0, #0x64
0011c584  strb       r5, [r4, #9]
0011c586  movs       r0, #0x72
0011c588  ldr        r4, [r5, #0x14]
0011c58a  str        r6, [r5, #0x54]
0011c58c  movs       r0, #0x3a
0011c58e  movs       r0, r0
0011c590  movs       r5, #0x24
0011c592  movs       r0, r4
0011c594  movs       r0, #0x1d
0011c596  movs       r0, r4
0011c598  movs       r0, #0xc
0011c59a  movs       r0, r4
0011c59c  movs       r0, #0x16
0011c59e  movs       r0, r4
0011c5a0  movs       r0, #4
0011c5a2  movs       r0, r4
0011c5a4  movs       r4, #0x14
0011c5a6  movs       r0, r4
0011c5a8  movs       r4, #0x34
0011c5aa  movs       r0, r4
0011c5ac  ble        #0x11c52a
0011c5ae  movs       r1, r2
0011c5b0  movs       r0, #0x1c
0011c5b2  movs       r0, r4
0011c5b4  movs       r0, #0x11
0011c5b6  movs       r0, r4
0011c5b8  push       {r4, lr}
0011c5ba  cmp.w      r0, #0x20000000
0011c5be  blo        #0x11c5d6
0011c5c0  ldr        r4, [pc, #0x3dc]
0011c5c2  cmp        r0, r4
0011c5c4  bhi        #0x11c5d6
0011c5c6  lsls       r4, r0, #5
0011c5c8  add.w      r3, r4, r1, lsl #2
0011c5cc  add.w      r2, r3, #0x22000000
0011c5d0  movs       r4, #0
0011c5d2  str        r4, [r2]
0011c5d4  b          #0x11c5f0
0011c5d6  cmp.w      r0, #0x40000000
0011c5da  blo        #0x11c5f0
0011c5dc  ldr        r4, [pc, #0x3c4]
0011c5de  cmp        r0, r4
0011c5e0  bhi        #0x11c5f0
0011c5e2  lsls       r4, r0, #5
0011c5e4  add.w      r3, r4, r1, lsl #2
0011c5e8  add.w      r2, r3, #0x42000000
0011c5ec  movs       r4, #0
0011c5ee  str        r4, [r2]
0011c5f0  pop        {r4, pc}
0011c5f2  push       {r4, lr}
0011c5f4  cmp.w      r0, #0x20000000
0011c5f8  blo        #0x11c610
0011c5fa  ldr        r4, [pc, #0x3a4]
0011c5fc  cmp        r0, r4
0011c5fe  bhi        #0x11c610
0011c600  lsls       r4, r0, #5
0011c602  add.w      r3, r4, r1, lsl #2
0011c606  add.w      r2, r3, #0x22000000
0011c60a  movs       r4, #1
0011c60c  str        r4, [r2]
0011c60e  b          #0x11c62a
0011c610  cmp.w      r0, #0x40000000
0011c614  blo        #0x11c62a
0011c616  ldr        r4, [pc, #0x38c]
0011c618  cmp        r0, r4
0011c61a  bhi        #0x11c62a
0011c61c  lsls       r4, r0, #5
0011c61e  add.w      r3, r4, r1, lsl #2
0011c622  add.w      r2, r3, #0x42000000
0011c626  movs       r4, #1
0011c628  str        r4, [r2]
0011c62a  pop        {r4, pc}
0011c62c  push.w     {r4, r5, r6, r7, r8, lr}
0011c630  mov        r4, r0
0011c632  mov.w      r8, #0
0011c636  cmp        r4, #0x10
0011c638  bhs        #0x11c712
0011c63a  tbb        [pc, r4]
0011c63e  lsrs       r0, r1, #0x18
0011c640  asrs       r7, r1, #0x20
0011c642  cmp        r1, #0x14
0011c644  lsrs       r6, r7, #4
0011c646  lsrs       r2, r1, #0xc
0011c648  asrs       r4, r1, #4
0011c64a  lsrs       r2, r2, #0x14
0011c64c  strh       r3, [r2, r4]
0011c64e  nop        
0011c650  nop        
0011c652  nop        
0011c654  nop        
0011c656  nop        
0011c658  b          #0x11c76e
0011c65a  nop        
0011c65c  nop        
0011c65e  nop        
0011c660  nop        
0011c662  nop        
0011c664  b          #0x11c76e
0011c666  nop        
0011c668  nop        
0011c66a  bl         #0x11cdb4
0011c66e  mov        r8, r0
0011c670  nop        
0011c672  nop        
0011c674  ldr        r0, [pc, #0x330]
0011c676  ldr        r0, [r0]
0011c678  bic        r0, r0, #0x10000
0011c67c  ldr        r1, [pc, #0x328]
0011c67e  str        r0, [r1]
0011c680  nop        
0011c682  nop        
0011c684  mov        r0, r8
0011c686  bl         #0x11cdbc
0011c68a  nop        
0011c68c  nop        
0011c68e  b          #0x11c76e
0011c690  nop        
0011c692  nop        
0011c694  bl         #0x11cdb4
0011c698  mov        r8, r0
0011c69a  nop        
0011c69c  nop        
0011c69e  ldr        r0, [pc, #0x308]
0011c6a0  ldr        r0, [r0]
0011c6a2  bic        r0, r0, #0x20000
0011c6a6  ldr        r1, [pc, #0x300]
0011c6a8  str        r0, [r1]
0011c6aa  nop        
0011c6ac  nop        
0011c6ae  mov        r0, r8
0011c6b0  bl         #0x11cdbc
0011c6b4  nop        
0011c6b6  nop        
0011c6b8  b          #0x11c76e
0011c6ba  nop        
0011c6bc  nop        
0011c6be  bl         #0x11cdb4
0011c6c2  mov        r8, r0
0011c6c4  nop        
0011c6c6  nop        
0011c6c8  ldr        r0, [pc, #0x2dc]
0011c6ca  ldr        r0, [r0]
0011c6cc  bic        r0, r0, #0x40000
0011c6d0  ldr        r1, [pc, #0x2d4]
0011c6d2  str        r0, [r1]
0011c6d4  nop        
0011c6d6  nop        
0011c6d8  mov        r0, r8
0011c6da  bl         #0x11cdbc
0011c6de  nop        
0011c6e0  nop        
0011c6e2  b          #0x11c76e
0011c6e4  nop        
0011c6e6  nop        
0011c6e8  bl         #0x11cdb4
0011c6ec  mov        r8, r0
0011c6ee  nop        
0011c6f0  nop        
0011c6f2  mov.w      r0, #-0x1fff2000
0011c6f6  ldr        r0, [r0, #0x10]
0011c6f8  bic        r0, r0, #1
0011c6fc  mov.w      r1, #-0x1fff2000
0011c700  str        r0, [r1, #0x10]
0011c702  nop        
0011c704  nop        
0011c706  mov        r0, r8
0011c708  bl         #0x11cdbc
0011c70c  nop        
0011c70e  nop        
0011c710  b          #0x11c76e
0011c712  mov.w      r0, #-0x1fff2000
0011c716  ldr        r0, [r0, #4]
0011c718  adds       r0, r0, #1
0011c71a  movs       r1, #0x10
0011c71c  add.w      r0, r1, r0, lsl #5
0011c720  uxtb       r6, r0
0011c722  cmp        r4, r6
0011c724  bge        #0x11c76c
0011c726  sub.w      r0, r4, #0x10
0011c72a  asrs       r1, r0, #0x1f
0011c72c  add.w      r1, r0, r1, lsr #27
0011c730  ubfx       r5, r1, #5, #8
0011c734  asrs       r1, r0, #0x1f
0011c736  add.w      r1, r0, r1, lsr #27
0011c73a  asrs       r1, r1, #5
0011c73c  sub.w      r1, r0, r1, lsl #5
0011c740  uxtb       r7, r1
0011c742  nop        
0011c744  nop        
0011c746  bl         #0x11cdb4
0011c74a  mov        r8, r0
0011c74c  nop        
0011c74e  nop        
0011c750  movs       r0, #1
0011c752  lsls       r0, r7
0011c754  lsls       r1, r5, #2
0011c756  add.w      r1, r1, #-0x1fff2000
0011c75a  str.w      r0, [r1, #0x180]
0011c75e  nop        
0011c760  nop        
0011c762  mov        r0, r8
0011c764  bl         #0x11cdbc
0011c768  nop        
0011c76a  nop        
0011c76c  nop        
0011c76e  nop        
0011c770  pop.w      {r4, r5, r6, r7, r8, pc}
0011c774  push.w     {r4, r5, r6, r7, r8, lr}
0011c778  mov        r4, r0
0011c77a  mov.w      r8, #0
0011c77e  cmp        r4, #0x10
0011c780  bhs        #0x11c85a
0011c782  tbb        [pc, r4]
0011c786  lsrs       r0, r1, #0x18
0011c788  asrs       r7, r1, #0x20
0011c78a  cmp        r1, #0x14
0011c78c  lsrs       r6, r7, #4
0011c78e  lsrs       r2, r1, #0xc
0011c790  asrs       r4, r1, #4
0011c792  lsrs       r2, r2, #0x14
0011c794  strh       r3, [r2, r4]
0011c796  nop        
0011c798  nop        
0011c79a  nop        
0011c79c  nop        
0011c79e  nop        
0011c7a0  b          #0x11c8b6
0011c7a2  nop        
0011c7a4  nop        
0011c7a6  nop        
0011c7a8  nop        
0011c7aa  nop        
0011c7ac  b          #0x11c8b6
0011c7ae  nop        
0011c7b0  nop        
0011c7b2  bl         #0x11cdb4
0011c7b6  mov        r8, r0
0011c7b8  nop        
0011c7ba  nop        
0011c7bc  ldr        r0, [pc, #0x1e8]
0011c7be  ldr        r0, [r0]
0011c7c0  orr        r0, r0, #0x10000
0011c7c4  ldr        r1, [pc, #0x1e0]
0011c7c6  str        r0, [r1]
0011c7c8  nop        
0011c7ca  nop        
0011c7cc  mov        r0, r8
0011c7ce  bl         #0x11cdbc
0011c7d2  nop        
0011c7d4  nop        
0011c7d6  b          #0x11c8b6
0011c7d8  nop        
0011c7da  nop        
0011c7dc  bl         #0x11cdb4
0011c7e0  mov        r8, r0
0011c7e2  nop        
0011c7e4  nop        
0011c7e6  ldr        r0, [pc, #0x1c0]
0011c7e8  ldr        r0, [r0]
0011c7ea  orr        r0, r0, #0x20000
0011c7ee  ldr        r1, [pc, #0x1b8]
0011c7f0  str        r0, [r1]
0011c7f2  nop        
0011c7f4  nop        
0011c7f6  mov        r0, r8
0011c7f8  bl         #0x11cdbc
0011c7fc  nop        
0011c7fe  nop        
0011c800  b          #0x11c8b6
0011c802  nop        
0011c804  nop        
0011c806  bl         #0x11cdb4
0011c80a  mov        r8, r0
0011c80c  nop        
0011c80e  nop        
0011c810  ldr        r0, [pc, #0x194]
0011c812  ldr        r0, [r0]
0011c814  orr        r0, r0, #0x40000
0011c818  ldr        r1, [pc, #0x18c]
0011c81a  str        r0, [r1]
0011c81c  nop        
0011c81e  nop        
0011c820  mov        r0, r8
0011c822  bl         #0x11cdbc
0011c826  nop        
0011c828  nop        
0011c82a  b          #0x11c8b6
0011c82c  nop        
0011c82e  nop        
0011c830  bl         #0x11cdb4
0011c834  mov        r8, r0
0011c836  nop        
0011c838  nop        
0011c83a  mov.w      r0, #-0x1fff2000
0011c83e  ldr        r0, [r0, #0x10]
0011c840  orr        r0, r0, #1
0011c844  mov.w      r1, #-0x1fff2000
0011c848  str        r0, [r1, #0x10]
0011c84a  nop        
0011c84c  nop        
0011c84e  mov        r0, r8
0011c850  bl         #0x11cdbc
0011c854  nop        
0011c856  nop        
0011c858  b          #0x11c8b6
0011c85a  mov.w      r0, #-0x1fff2000
0011c85e  ldr        r0, [r0, #4]
0011c860  adds       r0, r0, #1
0011c862  movs       r1, #0x10
0011c864  add.w      r0, r1, r0, lsl #5
0011c868  uxtb       r7, r0
0011c86a  cmp        r4, r7
0011c86c  bge        #0x11c8b4
0011c86e  sub.w      r0, r4, #0x10
0011c872  asrs       r1, r0, #0x1f
0011c874  add.w      r1, r0, r1, lsr #27
0011c878  ubfx       r5, r1, #5, #8
0011c87c  asrs       r1, r0, #0x1f
0011c87e  add.w      r1, r0, r1, lsr #27
0011c882  asrs       r1, r1, #5
0011c884  sub.w      r1, r0, r1, lsl #5
0011c888  uxtb       r6, r1
0011c88a  nop        
0011c88c  nop        
0011c88e  bl         #0x11cdb4
0011c892  mov        r8, r0
0011c894  nop        
0011c896  nop        
0011c898  movs       r0, #1
0011c89a  lsls       r0, r6
0011c89c  lsls       r1, r5, #2
0011c89e  add.w      r1, r1, #-0x1fff2000
0011c8a2  str.w      r0, [r1, #0x100]
0011c8a6  nop        
0011c8a8  nop        
0011c8aa  mov        r0, r8
0011c8ac  bl         #0x11cdbc
0011c8b0  nop        
0011c8b2  nop        
0011c8b4  nop        
0011c8b6  nop        
0011c8b8  pop.w      {r4, r5, r6, r7, r8, pc}
0011c8bc  push.w     {r4, r5, r6, r7, r8, lr}
0011c8c0  mov        r4, r0
0011c8c2  mov.w      r8, #0
0011c8c6  cmp        r4, #0x10
0011c8c8  bhs        #0x11c8fe
0011c8ca  tbb        [pc, r4]
0011c8ce  lsrs       r0, r1, #0x18
0011c8d0  asrs       r7, r1, #0x20
0011c8d2  asrs       r1, r2, #0x14
0011c8d4  lsrs       r6, r2, #4
0011c8d6  lsrs       r2, r1, #0xc
0011c8d8  asrs       r4, r1, #8
0011c8da  lsrs       r3, r2, #0x14
0011c8dc  asrs       r4, r2, #0x1c
0011c8de  nop        
0011c8e0  nop        
0011c8e2  nop        
0011c8e4  nop        
0011c8e6  nop        
0011c8e8  b          #0x11c95a
0011c8ea  nop        
0011c8ec  nop        
0011c8ee  nop        
0011c8f0  nop        
0011c8f2  nop        
0011c8f4  nop        
0011c8f6  nop        
0011c8f8  nop        
0011c8fa  nop        
0011c8fc  b          #0x11c95a
0011c8fe  mov.w      r0, #-0x1fff2000
0011c902  ldr        r0, [r0, #4]
0011c904  adds       r0, r0, #1
0011c906  movs       r1, #0x10
0011c908  add.w      r0, r1, r0, lsl #5
0011c90c  uxtb       r7, r0
0011c90e  cmp        r4, r7
0011c910  bge        #0x11c958
0011c912  sub.w      r0, r4, #0x10
0011c916  asrs       r1, r0, #0x1f
0011c918  add.w      r1, r0, r1, lsr #27
0011c91c  ubfx       r5, r1, #5, #8
0011c920  asrs       r1, r0, #0x1f
0011c922  add.w      r1, r0, r1, lsr #27
0011c926  asrs       r1, r1, #5
0011c928  sub.w      r1, r0, r1, lsl #5
0011c92c  uxtb       r6, r1
0011c92e  nop        
0011c930  nop        
0011c932  bl         #0x11cdb4
0011c936  mov        r8, r0
0011c938  nop        
0011c93a  nop        
0011c93c  movs       r0, #1
0011c93e  lsls       r0, r6
0011c940  lsls       r1, r5, #2
0011c942  add.w      r1, r1, #-0x1fff2000
0011c946  str.w      r0, [r1, #0x280]
0011c94a  nop        
0011c94c  nop        
0011c94e  mov        r0, r8
0011c950  bl         #0x11cdbc
0011c954  nop        
0011c956  nop        
0011c958  nop        
0011c95a  nop        
0011c95c  pop.w      {r4, r5, r6, r7, r8, pc}
0011c960  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011c964  mov        r6, r0
0011c966  mov        r5, r1
0011c968  mov.w      sl, #0
0011c96c  cmp        r5, #7
0011c96e  ble        #0x11c972
0011c970  movs       r5, #7
0011c972  lsls       r0, r5, #0x1d
0011c974  lsrs       r5, r0, #0x18
0011c976  cmp        r6, #0x10
0011c978  bhs        #0x11ca5c
0011c97a  tbb        [pc, r6]
0011c97e  lsrs       r0, r1, #0x18
0011c980  asrs       r7, r1, #0x20
0011c982  cmp        r4, #0x17
0011c984  lsrs       r2, r0, #5
0011c986  lsrs       r2, r1, #0xc
0011c988  ldr        r4, [r1, r0]
0011c98a  lsrs       r0, r6, #0x15
0011c98c  ldr        r5, [sp, #0x218]
0011c98e  nop        
0011c990  nop        
0011c992  nop        
0011c994  nop        
0011c996  nop        
0011c998  b          #0x11cb60
0011c99a  nop        
0011c99c  nop        
0011c99e  b          #0x11cb60
0011c9a0  .data      ; ffff
0011c9a2  movs       r0, #0xf
0011c9a4  .data      ; ffff
0011c9a6  ands       r7, r1
0011c9a8  stc        p0, c14, [r4, #-0]!
0011c9ac  nop        
0011c9ae  nop        
0011c9b0  bl         #0x11cdb4
0011c9b4  mov        sl, r0
0011c9b6  nop        
0011c9b8  nop        
0011c9ba  ldr        r0, [pc, #0x36c]
0011c9bc  ldr        r4, [r0]
0011c9be  bic        r4, r4, #0xff
0011c9c2  orrs       r4, r5
0011c9c4  str        r4, [r0]
0011c9c6  nop        
0011c9c8  nop        
0011c9ca  mov        r0, sl
0011c9cc  bl         #0x11cdbc
0011c9d0  nop        
0011c9d2  nop        
0011c9d4  b          #0x11cb60
0011c9d6  nop        
0011c9d8  nop        
0011c9da  bl         #0x11cdb4
0011c9de  mov        sl, r0
0011c9e0  nop        
0011c9e2  nop        
0011c9e4  ldr        r0, [pc, #0x340]
0011c9e6  ldr        r4, [r0]
0011c9e8  bic        r4, r4, #0xff00
0011c9ec  orr.w      r4, r4, r5, lsl #8
0011c9f0  str        r4, [r0]
0011c9f2  nop        
0011c9f4  nop        
0011c9f6  mov        r0, sl
0011c9f8  bl         #0x11cdbc
0011c9fc  nop        
0011c9fe  nop        
0011ca00  b          #0x11cb60
0011ca02  nop        
0011ca04  nop        
0011ca06  bl         #0x11cdb4
0011ca0a  mov        sl, r0
0011ca0c  nop        
0011ca0e  nop        
0011ca10  ldr        r0, [pc, #0x314]
0011ca12  ldr        r4, [r0]
0011ca14  bic        r4, r4, #0xff0000
0011ca18  orr.w      r4, r4, r5, lsl #16
0011ca1c  str        r4, [r0]
0011ca1e  nop        
0011ca20  nop        
0011ca22  mov        r0, sl
0011ca24  bl         #0x11cdbc
0011ca28  nop        
0011ca2a  nop        
0011ca2c  b          #0x11cb60
0011ca2e  nop        
0011ca30  nop        
0011ca32  bl         #0x11cdb4
0011ca36  mov        sl, r0
0011ca38  nop        
0011ca3a  nop        
0011ca3c  ldr        r0, [pc, #0x2e8]
0011ca3e  adds       r0, r0, #4
0011ca40  ldr        r4, [r0]
0011ca42  bic        r4, r4, #0xff000000
0011ca46  orr.w      r4, r4, r5, lsl #24
0011ca4a  str        r4, [r0]
0011ca4c  nop        
0011ca4e  nop        
0011ca50  mov        r0, sl
0011ca52  bl         #0x11cdbc
0011ca56  nop        
0011ca58  nop        
0011ca5a  b          #0x11cb60
0011ca5c  b          #0x11cae6
0011ca5e  nop        
0011ca60  nop        
0011ca62  bl         #0x11cdb4
0011ca66  mov        sl, r0
0011ca68  nop        
0011ca6a  nop        
0011ca6c  ldr        r0, [pc, #0x2b8]
0011ca6e  adds       r0, #8
0011ca70  ldr        r4, [r0]
0011ca72  bic        r4, r4, #0xff
0011ca76  orrs       r4, r5
0011ca78  str        r4, [r0]
0011ca7a  nop        
0011ca7c  nop        
0011ca7e  mov        r0, sl
0011ca80  bl         #0x11cdbc
0011ca84  nop        
0011ca86  nop        
0011ca88  b          #0x11cb60
0011ca8a  nop        
0011ca8c  nop        
0011ca8e  bl         #0x11cdb4
0011ca92  mov        sl, r0
0011ca94  nop        
0011ca96  nop        
0011ca98  ldr        r0, [pc, #0x28c]
0011ca9a  adds       r0, #8
0011ca9c  ldr        r4, [r0]
0011ca9e  bic        r4, r4, #0xff0000
0011caa2  orr.w      r4, r4, r5, lsl #16
0011caa6  str        r4, [r0]
0011caa8  nop        
0011caaa  nop        
0011caac  mov        r0, sl
0011caae  bl         #0x11cdbc
0011cab2  nop        
0011cab4  nop        
0011cab6  b          #0x11cb60
0011cab8  nop        
0011caba  nop        
0011cabc  bl         #0x11cdb4
0011cac0  mov        sl, r0
0011cac2  nop        
0011cac4  nop        
0011cac6  ldr        r0, [pc, #0x260]
0011cac8  adds       r0, #8
0011caca  ldr        r4, [r0]
0011cacc  bic        r4, r4, #0xff000000
0011cad0  orr.w      r4, r4, r5, lsl #24
0011cad4  str        r4, [r0]
0011cad6  nop        
0011cad8  nop        
0011cada  mov        r0, sl
0011cadc  bl         #0x11cdbc
0011cae0  nop        
0011cae2  nop        
0011cae4  b          #0x11cb60
0011cae6  mov.w      r0, #-0x1fff2000
0011caea  ldr        r0, [r0, #4]
0011caec  adds       r0, r0, #1
0011caee  movs       r1, #0x10
0011caf0  add.w      r0, r1, r0, lsl #5
0011caf4  and        sb, r0, #0xff
0011caf8  cmp        r6, sb
0011cafa  bge        #0x11cb5e
0011cafc  sub.w      r0, r6, #0x10
0011cb00  asrs       r1, r0, #0x1f
0011cb02  add.w      r1, r0, r1, lsr #30
0011cb06  ubfx       r7, r1, #2, #8
0011cb0a  asrs       r1, r0, #0x1f
0011cb0c  add.w      r1, r0, r1, lsr #30
0011cb10  asrs       r1, r1, #2
0011cb12  sub.w      r1, r0, r1, lsl #2
0011cb16  and        r8, r1, #0xff
0011cb1a  nop        
0011cb1c  nop        
0011cb1e  bl         #0x11cdb4
0011cb22  mov        sl, r0
0011cb24  nop        
0011cb26  nop        
0011cb28  lsls       r0, r7, #2
0011cb2a  add.w      r0, r0, #-0x1fff2000
0011cb2e  ldr.w      r4, [r0, #0x400]
0011cb32  lsl.w      r1, r8, #3
0011cb36  movs       r0, #0xff
0011cb38  lsls       r0, r1
0011cb3a  bics       r4, r0
0011cb3c  lsl.w      r1, r8, #3
0011cb40  lsl.w      r0, r5, r1
0011cb44  orrs       r4, r0
0011cb46  lsls       r0, r7, #2
0011cb48  add.w      r0, r0, #-0x1fff2000
0011cb4c  str.w      r4, [r0, #0x400]
0011cb50  nop        
0011cb52  nop        
0011cb54  mov        r0, sl
0011cb56  bl         #0x11cdbc
0011cb5a  nop        
0011cb5c  nop        
0011cb5e  nop        
0011cb60  nop        
0011cb62  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011cb66  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011cb6a  mov        r6, r0
0011cb6c  mov.w      sl, #0
0011cb70  cmp        r6, #0x10
0011cb72  bhs        #0x11cc64
0011cb74  tbb        [pc, r6]
0011cb78  lsrs       r0, r1, #0x1c
0011cb7a  asrs       r2, r2, #0x14
0011cb7c  cmp        r2, #0x18
0011cb7e  lsrs       r5, r7, #4
0011cb80  lsrs       r2, r1, #0xc
0011cb82  str        r4, [r1, r0]
0011cb84  lsrs       r3, r4, #0x15
0011cb86  ldrh       r7, [r6, #0x1a]
0011cb88  nop        
0011cb8a  nop        
0011cb8c  nop        
0011cb8e  nop        
0011cb90  nop        
0011cb92  ldr        r4, [pc, #0x198]
0011cb94  b          #0x11cd1e
0011cb96  mvn        r4, #2
0011cb9a  b          #0x11cd1e
0011cb9c  mvn        r4, #1
0011cba0  b          #0x11cd1e
0011cba2  mov.w      r4, #-1
0011cba6  b          #0x11cd1e
0011cba8  nop        
0011cbaa  nop        
0011cbac  bl         #0x11cdb4
0011cbb0  mov        sl, r0
0011cbb2  nop        
0011cbb4  nop        
0011cbb6  ldr        r0, [pc, #0x170]
0011cbb8  ldr        r5, [r0]
0011cbba  uxtb       r4, r5
0011cbbc  nop        
0011cbbe  nop        
0011cbc0  mov        r0, sl
0011cbc2  bl         #0x11cdbc
0011cbc6  nop        
0011cbc8  nop        
0011cbca  b          #0x11cd1e
0011cbcc  nop        
0011cbce  nop        
0011cbd0  bl         #0x11cdb4
0011cbd4  mov        sl, r0
0011cbd6  nop        
0011cbd8  nop        
0011cbda  ldr        r0, [pc, #0x14c]
0011cbdc  ldr        r5, [r0]
0011cbde  ubfx       r4, r5, #8, #8
0011cbe2  nop        
0011cbe4  nop        
0011cbe6  mov        r0, sl
0011cbe8  bl         #0x11cdbc
0011cbec  nop        
0011cbee  nop        
0011cbf0  b          #0x11cd1e
0011cbf2  nop        
0011cbf4  nop        
0011cbf6  bl         #0x11cdb4
0011cbfa  mov        sl, r0
0011cbfc  nop        
0011cbfe  nop        
0011cc00  ldr        r0, [pc, #0x124]
0011cc02  ldr        r5, [r0]
0011cc04  ubfx       r4, r5, #0x10, #8
0011cc08  nop        
0011cc0a  nop        
0011cc0c  mov        r0, sl
0011cc0e  bl         #0x11cdbc
0011cc12  nop        
0011cc14  nop        
0011cc16  b          #0x11cd1e
0011cc18  nop        
0011cc1a  nop        
0011cc1c  bl         #0x11cdb4
0011cc20  mov        sl, r0
0011cc22  nop        
0011cc24  nop        
0011cc26  ldr        r0, [pc, #0x100]
0011cc28  adds       r0, r0, #4
0011cc2a  ldr        r5, [r0]
0011cc2c  lsrs       r4, r5, #0x18
0011cc2e  nop        
0011cc30  nop        
0011cc32  mov        r0, sl
0011cc34  bl         #0x11cdbc
0011cc38  nop        
0011cc3a  nop        
0011cc3c  b          #0x11cd1e
0011cc3e  nop        
0011cc40  nop        
0011cc42  bl         #0x11cdb4
0011cc46  mov        sl, r0
0011cc48  nop        
0011cc4a  nop        
0011cc4c  ldr        r0, [pc, #0xd8]
0011cc4e  adds       r0, #8
0011cc50  ldr        r5, [r0]
0011cc52  uxtb       r4, r5
0011cc54  nop        
0011cc56  nop        
0011cc58  mov        r0, sl
0011cc5a  bl         #0x11cdbc
0011cc5e  nop        
0011cc60  nop        
0011cc62  b          #0x11cd1e
0011cc64  b          #0x11ccb4
0011cc66  nop        
0011cc68  nop        
0011cc6a  bl         #0x11cdb4
0011cc6e  mov        sl, r0
0011cc70  nop        
0011cc72  nop        
0011cc74  ldr        r0, [pc, #0xb0]
0011cc76  adds       r0, #8
0011cc78  ldr        r5, [r0]
0011cc7a  ubfx       r4, r5, #0x10, #8
0011cc7e  nop        
0011cc80  nop        
0011cc82  mov        r0, sl
0011cc84  bl         #0x11cdbc
0011cc88  nop        
0011cc8a  nop        
0011cc8c  b          #0x11cd1e
0011cc8e  nop        
0011cc90  nop        
0011cc92  bl         #0x11cdb4
0011cc96  mov        sl, r0
0011cc98  nop        
0011cc9a  nop        
0011cc9c  ldr        r0, [pc, #0x88]
0011cc9e  adds       r0, #8
0011cca0  ldr        r5, [r0]
0011cca2  lsrs       r4, r5, #0x18
0011cca4  nop        
0011cca6  nop        
0011cca8  mov        r0, sl
0011ccaa  bl         #0x11cdbc
0011ccae  nop        
0011ccb0  nop        
0011ccb2  b          #0x11cd1e
0011ccb4  mov.w      r0, #-0x1fff2000
0011ccb8  ldr        r0, [r0, #4]
0011ccba  adds       r0, r0, #1
0011ccbc  movs       r1, #0x10
0011ccbe  add.w      r0, r1, r0, lsl #5
0011ccc2  and        sb, r0, #0xff
0011ccc6  cmp        r6, sb
0011ccc8  bge        #0x11cd1a
0011ccca  sub.w      r0, r6, #0x10
0011ccce  asrs       r1, r0, #0x1f
0011ccd0  add.w      r1, r0, r1, lsr #30
0011ccd4  ubfx       r7, r1, #2, #8
0011ccd8  asrs       r1, r0, #0x1f
0011ccda  add.w      r1, r0, r1, lsr #30
0011ccde  asrs       r1, r1, #2
0011cce0  sub.w      r1, r0, r1, lsl #2
0011cce4  and        r8, r1, #0xff
0011cce8  nop        
0011ccea  nop        
0011ccec  bl         #0x11cdb4
0011ccf0  mov        sl, r0
0011ccf2  nop        
0011ccf4  nop        
0011ccf6  lsls       r0, r7, #2
0011ccf8  add.w      r0, r0, #-0x1fff2000
0011ccfc  ldr.w      r5, [r0, #0x400]
0011cd00  nop        
0011cd02  nop        
0011cd04  mov        r0, sl
0011cd06  bl         #0x11cdbc
0011cd0a  nop        
0011cd0c  nop        
0011cd0e  lsl.w      r0, r8, #3
0011cd12  lsr.w      r0, r5, r0
0011cd16  uxtb       r4, r0
0011cd18  b          #0x11cd1c
0011cd1a  ldr        r4, [pc, #0x10]
0011cd1c  nop        
0011cd1e  nop        
0011cd20  mov        r0, r4
0011cd22  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011cd26  movs       r0, r0
0011cd28  ldc        p0, c14, [r8, #-0]
0011cd2c  strh       r0, [r0]
0011cd2e  vsli.32    d27, d16, #0x1f
0011cd32  mov        r3, r0
0011cd34  ldr        r4, [r2]
0011cd36  add        r4, r3
0011cd38  str        r4, [r2]
0011cd3a  ldr        r4, [r2, #4]
0011cd3c  adds       r0, r4, r1
0011cd3e  ldr        r4, [pc, #0x50]
0011cd40  cmp        r0, r4
0011cd42  blt        #0x11cd58
0011cd44  sdiv       r4, r0, r4
0011cd48  ldr        r5, [r2]
0011cd4a  add        r4, r5
0011cd4c  str        r4, [r2]
0011cd4e  ldr        r4, [pc, #0x40]
0011cd50  sdiv       r5, r0, r4
0011cd54  mls        r0, r4, r5, r0
0011cd58  str        r0, [r2, #4]
0011cd5a  pop        {r4, r5, pc}
0011cd5c  push       {lr}
0011cd5e  ldr        r2, [pc, #0x34]
0011cd60  ldr        r1, [r2, #4]
0011cd62  ldr        r0, [r2]
0011cd64  ldr        r2, [pc, #0x30]
0011cd66  bl         #0x11cd30
0011cd6a  ldr        r0, [pc, #0x30]
0011cd6c  ldr        r0, [r0]
0011cd6e  ldr        r1, [pc, #0x30]
0011cd70  ldr        r1, [r1]
0011cd72  add        r0, r1
0011cd74  ldr        r1, [pc, #0x24]
0011cd76  str        r0, [r1]
0011cd78  ldr        r0, [pc, #0x28]
0011cd7a  ldr        r0, [r0]
0011cd7c  ldr        r1, [pc, #0x28]
0011cd7e  str.w      r0, [r1, #0x100]
0011cd82  pop        {pc}
0011cd84  mov        r3, r0
0011cd86  ldr        r0, [pc, #0x1c]
0011cd88  adds       r0, #8
0011cd8a  ldr        r0, [r0]
0011cd8c  bx         lr
0011cd8e  movs       r0, r0
0011cd90  rsbs       r0, r0, #0
0011cd92  movs       r7, r1
0011cd94  movs       r0, #0x78
0011cd96  movs       r0, r4
0011cd98  movs       r0, #0x40
0011cd9a  movs       r0, r4
0011cd9c  movs       r0, #0x50
0011cd9e  movs       r0, r4
0011cda0  movs       r0, #0x74
0011cda2  movs       r0, r4
0011cda4  lsls       r0, r0, #4
0011cda6  stm        r0!, {r0, r1}
0011cda8  movs       r0, r0
0011cdaa  stm        r0!, {r0, r1}
0011cdac  cpsid      i
0011cdae  bx         lr
0011cdb0  cpsie      i
0011cdb2  bx         lr
0011cdb4  .data      ; eff3
0011cdb6  strh       r0, [r2]
0011cdb8  cpsid      i
0011cdba  bx         lr
0011cdbc  .data      ; 80f3
0011cdbe  ldrh       r0, [r2]
0011cdc0  bx         lr
0011cdc2  wfi        
0011cdc4  bx         lr
0011cdc6  wfe        
0011cdc8  bx         lr
0011cdca  clz        r0, r0
0011cdce  bx         lr
0011cdd0  rbit       r0, r0
0011cdd4  clz        r0, r0
0011cdd8  bx         lr
0011cdda  rbit       r0, r0
0011cdde  bx         lr
0011cde0  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011cde4  mov        r5, r0
0011cde6  mov        r8, r1
0011cde8  mov        sb, r2
0011cdea  movs       r6, #0
0011cdec  subs       r7, r6, #1
0011cdee  cmp        r5, #0x80
0011cdf0  blt        #0x11ce1a
0011cdf2  bl         #0x11bd8c
0011cdf6  mov        r6, r0
0011cdf8  and        r4, r5, #0x7f
0011cdfc  cmp        r4, #0x14
0011cdfe  bge        #0x11ce0e
0011ce00  movs       r0, #0
0011ce02  ldr        r2, [pc, #0x80]
0011ce04  add.w      r1, r2, r4, lsl #2
0011ce08  str.w      r0, [r1, #0x80]
0011ce0c  movs       r7, #0
0011ce0e  mov        r0, r6
0011ce10  bl         #0x11bd94
0011ce14  mov        r0, r7
0011ce16  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011ce1a  sub.w      r0, r5, #0x30
0011ce1e  cmp        r0, #0xc
0011ce20  bhs        #0x11ce5e
0011ce22  tbb        [pc, r0]
0011ce26  subs       r0, r3, r0
0011ce28  lsrs       r6, r0, #0x20
0011ce2a  lsrs       r4, r3, #8
0011ce2c  lsrs       r4, r1, #0x18
0011ce2e  asrs       r0, r2, #8
0011ce30  asrs       r4, r2, #0x18
0011ce32  movs       r4, #6
0011ce34  b          #0x11ce60
0011ce36  movs       r4, #7
0011ce38  b          #0x11ce60
0011ce3a  movs       r4, #9
0011ce3c  b          #0x11ce60
0011ce3e  movs       r4, #0xa
0011ce40  b          #0x11ce60
0011ce42  movs       r4, #0xb
0011ce44  b          #0x11ce60
0011ce46  movs       r4, #0xc
0011ce48  b          #0x11ce60
0011ce4a  movs       r4, #0xd
0011ce4c  b          #0x11ce60
0011ce4e  movs       r4, #0xe
0011ce50  b          #0x11ce60
0011ce52  movs       r4, #0xf
0011ce54  b          #0x11ce60
0011ce56  movs       r4, #4
0011ce58  b          #0x11ce60
0011ce5a  movs       r4, #5
0011ce5c  b          #0x11ce60
0011ce5e  b          #0x11ce7e
0011ce60  nop        
0011ce62  bl         #0x11bd8c
0011ce66  mov        r6, r0
0011ce68  movs       r0, #0
0011ce6a  ldr        r2, [pc, #0x18]
0011ce6c  add.w      r1, r2, r4, lsl #2
0011ce70  str.w      r0, [r1, #0x80]
0011ce74  mov        r0, r6
0011ce76  bl         #0x11bd94
0011ce7a  movs       r0, #0
0011ce7c  b          #0x11ce16
0011ce7e  mov.w      r0, #-1
0011ce82  b          #0x11ce16
0011ce84  movs       r0, r0
0011ce86  stm        r0!, {r2}
0011ce88  push       {r3, r4, r5, r6, r7, lr}
0011ce8a  mov        r4, r0
0011ce8c  mov        r5, r1
0011ce8e  mov        r6, r2
0011ce90  nop        
0011ce92  nop        
0011ce94  movs       r0, #1
0011ce96  str        r0, [sp]
0011ce98  cmp        r4, #2
0011ce9a  ble        #0x11ce9e
0011ce9c  subs       r7, r0, #2
0011ce9e  ldr        r0, [pc, #0x38]
0011cea0  ldrsb.w    r0, [r0, #0x10]
0011cea4  cmp        r0, r4
0011cea6  bne        #0x11ceac
0011cea8  movs       r7, #0
0011ceaa  b          #0x11ced2
0011ceac  cmp        r4, #2
0011ceae  bne        #0x11cebc
0011ceb0  movs       r2, #0
0011ceb2  mov        r1, r2
0011ceb4  mov        r0, r2
0011ceb6  bl         #0x11dda4
0011ceba  pop        {r3, r4, r5, r6, r7, pc}
0011cebc  cmp        r4, #1
0011cebe  bne        #0x11ced0
0011cec0  mov        r2, sp
0011cec2  movs       r1, #0
0011cec4  mov        r0, r1
0011cec6  ldr        r3, [pc, #0x14]
0011cec8  ldr        r3, [r3]
0011ceca  blx        r3
0011cecc  mov        r7, r0
0011cece  b          #0x11ced2
0011ced0  movs       r7, #0
0011ced2  mov        r0, r7
0011ced4  b          #0x11ceba
0011ced6  movs       r0, r0
0011ced8  movs       r3, #0xe8
0011ceda  movs       r0, r4
0011cedc  movs       r0, #0x68
0011cede  movs       r0, r4
0011cee0  push       {r4, r5, lr}
0011cee2  mov        r3, r0
0011cee4  nop        
0011cee6  nop        
0011cee8  cmp        r3, #5
0011ceea  bgt        #0x11cf02
0011ceec  ldr        r0, [pc, #0x24]
0011ceee  ldrsb      r4, [r0, r3]
0011cef0  movs       r0, #1
0011cef2  lsls       r0, r3
0011cef4  ldr        r5, [pc, #0x20]
0011cef6  ldrsb.w    r5, [r5]
0011cefa  ands       r0, r5
0011cefc  orr.w      r0, r4, r0, lsl #8
0011cf00  pop        {r4, r5, pc}
0011cf02  cmp        r3, #0xd
0011cf04  bge        #0x11cf0c
0011cf06  ldr        r0, [pc, #0xc]
0011cf08  ldrsb      r0, [r0, r3]
0011cf0a  b          #0x11cf00
0011cf0c  mov.w      r0, #-1
0011cf10  b          #0x11cf00
0011cf12  movs       r0, r0
0011cf14  movs       r1, #0xdc
0011cf16  movs       r0, r4
0011cf18  subs       r4, r4, #7
0011cf1a  movs       r0, r4
0011cf1c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011cf20  mov        r7, r0
0011cf22  mov        r6, r1
0011cf24  mov        r8, r2
0011cf26  mov.w      sl, #0
0011cf2a  mov        sb, sl
0011cf2c  nop        
0011cf2e  cbnz       r6, #0x11cf38
0011cf30  mov.w      r0, #-1
0011cf34  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011cf38  adds       r0, r6, #3
0011cf3a  lsrs       r0, r0, #2
0011cf3c  lsls       r6, r0, #2
0011cf3e  ldr        r4, [pc, #0xbc]
0011cf40  bl         #0x11bd8c
0011cf44  mov        sl, r0
0011cf46  ldr        r0, [r7]
0011cf48  cbz        r0, #0x11cf7c
0011cf4a  b          #0x11cf62
0011cf4c  ldr        r0, [r4, #8]
0011cf4e  ldr        r0, [r0]
0011cf50  ldr        r1, [r7]
0011cf52  cmp        r0, r1
0011cf54  bne        #0x11cf60
0011cf56  ldr        r0, [r4, #8]
0011cf58  ldr        r0, [r0]
0011cf5a  ubfx       sb, r0, #0, #0x12
0011cf5e  b          #0x11cf68
0011cf60  ldr        r4, [r4, #8]
0011cf62  ldr        r0, [r4, #8]
0011cf64  cmp        r0, #0
0011cf66  bne        #0x11cf4c
0011cf68  nop        
0011cf6a  cmp.w      sb, #0
0011cf6e  bne        #0x11cf7c
0011cf70  mov        r0, sl
0011cf72  bl         #0x11bd94
0011cf76  mov.w      r0, #-1
0011cf7a  b          #0x11cf34
0011cf7c  ldr        r4, [pc, #0x7c]
0011cf7e  b          #0x11cf98
0011cf80  ldrd       r0, r1, [r4]
0011cf84  add.w      r0, r0, r1, lsr #20
0011cf88  adds       r0, #0x18
0011cf8a  add        r0, r6
0011cf8c  ldr        r1, [r4, #8]
0011cf8e  ldr        r1, [r1]
0011cf90  cmp        r0, r1
0011cf92  bhi        #0x11cf96
0011cf94  b          #0x11cfa0
0011cf96  ldr        r4, [r4, #8]
0011cf98  cbz        r4, #0x11cfa0
0011cf9a  ldr        r0, [r4, #8]
0011cf9c  cmp        r0, #0
0011cf9e  bne        #0x11cf80
0011cfa0  nop        
0011cfa2  cbz        r4, #0x11cfa8
0011cfa4  ldr        r0, [r4, #8]
0011cfa6  cbnz       r0, #0x11cfb4
0011cfa8  mov        r0, sl
0011cfaa  bl         #0x11bd94
0011cfae  mov.w      r0, #-1
0011cfb2  b          #0x11cf34
0011cfb4  ldrd       r0, r1, [r4]
0011cfb8  add.w      r5, r0, r1, lsr #20
0011cfbc  ldrd       r0, r1, [r4]
0011cfc0  add.w      r0, r0, r1, lsr #20
0011cfc4  adds       r0, #0xc
0011cfc6  str        r0, [r5]
0011cfc8  ldr        r0, [r5]
0011cfca  add        r0, r6
0011cfcc  ldr        r1, [pc, #0x30]
0011cfce  ldr        r1, [r1]
0011cfd0  cmp        r0, r1
0011cfd2  bls        #0x11cfe0
0011cfd4  mov        r0, sl
0011cfd6  bl         #0x11bd94
0011cfda  mov.w      r0, #-1
0011cfde  b          #0x11cf34
0011cfe0  add.w      r0, sb, r6, lsl #20
0011cfe4  str        r0, [r5, #4]
0011cfe6  ldr        r0, [r4, #8]
0011cfe8  str        r0, [r5, #8]
0011cfea  str        r5, [r4, #8]
0011cfec  ldr        r0, [r5]
0011cfee  str        r0, [r7]
0011cff0  mov        r0, sl
0011cff2  bl         #0x11bd94
0011cff6  movs       r0, #0
0011cff8  b          #0x11cf34
0011cffa  movs       r0, r0
0011cffc  movs       r3, #0xfc
0011cffe  movs       r0, r4
0011d000  movs       r4, #8
0011d002  movs       r0, r4
0011d004  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011d008  mov        r5, r0
0011d00a  mov        r7, r1
0011d00c  mov        r8, r2
0011d00e  mov.w      sb, #0
0011d012  nop        
0011d014  nop        
0011d016  ldr        r4, [pc, #0x6c]
0011d018  bl         #0x11bd8c
0011d01c  mov        sb, r0
0011d01e  b          #0x11d02e
0011d020  ldr        r0, [r4, #8]
0011d022  ldr        r0, [r0]
0011d024  ldr        r1, [r5]
0011d026  cmp        r0, r1
0011d028  bne        #0x11d02c
0011d02a  b          #0x11d034
0011d02c  ldr        r4, [r4, #8]
0011d02e  ldr        r0, [r4, #8]
0011d030  cmp        r0, #0
0011d032  bne        #0x11d020
0011d034  nop        
0011d036  ldr        r1, [pc, #0x50]
0011d038  ldr        r0, [r4]
0011d03a  ldr        r1, [r1]
0011d03c  cmp        r0, r1
0011d03e  beq        #0x11d044
0011d040  ldr        r0, [r4, #8]
0011d042  cbnz       r0, #0x11d052
0011d044  mov        r0, sb
0011d046  bl         #0x11bd94
0011d04a  mov.w      r0, #-1
0011d04e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011d052  ldr        r0, [r4, #8]
0011d054  ldr        r0, [r0, #4]
0011d056  ubfx       r0, r0, #0, #0x12
0011d05a  cbz        r0, #0x11d06c
0011d05c  ldr        r0, [r4, #8]
0011d05e  ldr        r0, [r0, #4]
0011d060  ubfx       r0, r0, #0, #0x12
0011d064  orr        r0, r0, #0x100000
0011d068  str        r0, [r5]
0011d06a  b          #0x11d070
0011d06c  movs       r0, #0
0011d06e  str        r0, [r5]
0011d070  mov        r6, r4
0011d072  ldr        r4, [r4, #8]
0011d074  ldr        r0, [r4, #8]
0011d076  str        r0, [r6, #8]
0011d078  mov        r0, sb
0011d07a  bl         #0x11bd94
0011d07e  movs       r0, #0
0011d080  b          #0x11d04e
0011d082  movs       r0, r0
0011d084  movs       r3, #0xfc
0011d086  movs       r0, r4
0011d088  movs       r4, #8
0011d08a  movs       r0, r4
0011d08c  push       {r4, lr}
0011d08e  movw       r0, #0xa596
0011d092  ldr        r1, [pc, #0x1a4]
0011d094  str        r0, [r1, #4]
0011d096  movs       r4, #0
0011d098  b          #0x11d0aa
0011d09a  ldr        r0, [pc, #0x19c]
0011d09c  ldr        r0, [r0, #4]
0011d09e  movw       r1, #0x5a69
0011d0a2  cmp        r0, r1
0011d0a4  bne        #0x11d0a8
0011d0a6  b          #0x11d0b2
0011d0a8  adds       r4, r4, #1
0011d0aa  movw       r0, #0x2710
0011d0ae  cmp        r4, r0
0011d0b0  blo        #0x11d09a
0011d0b2  nop        
0011d0b4  movw       r0, #0x2710
0011d0b8  cmp        r4, r0
0011d0ba  bne        #0x11d0c6
0011d0bc  movs       r2, #0
0011d0be  mov        r1, r2
0011d0c0  adr        r0, #0x178
0011d0c2  bl         #0x11c078
0011d0c6  pop        {r4, pc}
0011d0c8  push.w     {r4, r5, r6, r7, r8, lr}
0011d0cc  mov        r4, r0
0011d0ce  mov        r6, r1
0011d0d0  mov        r7, r2
0011d0d2  movs       r5, #0
0011d0d4  ldr        r0, [pc, #0x160]
0011d0d6  ldr        r0, [r0]
0011d0d8  bic        r0, r0, #0x10
0011d0dc  ldr        r1, [pc, #0x158]
0011d0de  str        r0, [r1]
0011d0e0  bl         #0x11d08c
0011d0e4  ldrb       r0, [r4]
0011d0e6  orr.w      r5, r5, r0, lsl #16
0011d0ea  ldrb       r0, [r4, #1]
0011d0ec  orr.w      r5, r5, r0, lsl #8
0011d0f0  ldrb       r0, [r4, #2]
0011d0f2  orrs       r5, r0
0011d0f4  ldr        r0, [pc, #0x140]
0011d0f6  str        r5, [r0, #0xc]
0011d0f8  bl         #0x11d08c
0011d0fc  ldr        r0, [pc, #0x138]
0011d0fe  ldr        r0, [r0]
0011d100  orr        r0, r0, #0x10
0011d104  ldr        r1, [pc, #0x130]
0011d106  str        r0, [r1]
0011d108  bl         #0x11d08c
0011d10c  pop.w      {r4, r5, r6, r7, r8, pc}
0011d110  ldr        r3, [pc, #0x124]
0011d112  ldr        r3, [r3, #0xc]
0011d114  ubfx       r3, r3, #0x10, #5
0011d118  strb       r3, [r0]
0011d11a  ldr        r3, [pc, #0x11c]
0011d11c  ldr        r3, [r3, #0xc]
0011d11e  ubfx       r3, r3, #8, #6
0011d122  strb       r3, [r0, #1]
0011d124  ldr        r3, [pc, #0x110]
0011d126  ldr        r3, [r3, #0xc]
0011d128  and        r3, r3, #0x3f
0011d12c  strb       r3, [r0, #2]
0011d12e  bx         lr
0011d130  push.w     {r4, r5, r6, r7, r8, lr}
0011d134  mov        r4, r0
0011d136  mov        r6, r1
0011d138  mov        r7, r2
0011d13a  movs       r5, #0
0011d13c  ldr        r0, [pc, #0xf8]
0011d13e  ldr        r0, [r0]
0011d140  bic        r0, r0, #0x10
0011d144  ldr        r1, [pc, #0xf0]
0011d146  str        r0, [r1]
0011d148  bl         #0x11d08c
0011d14c  ldrh       r0, [r4]
0011d14e  cmp.w      r0, #0x7d0
0011d152  blt        #0x11d160
0011d154  ldrh       r0, [r4]
0011d156  sub.w      r0, r0, #0x7d0
0011d15a  orr.w      r5, r5, r0, lsl #16
0011d15e  b          #0x11d168
0011d160  mov.w      r0, #-1
0011d164  pop.w      {r4, r5, r6, r7, r8, pc}
0011d168  ldrb       r0, [r4, #2]
0011d16a  orr.w      r5, r5, r0, lsl #8
0011d16e  ldrb       r0, [r4, #3]
0011d170  orrs       r5, r0
0011d172  ldr        r0, [pc, #0xc4]
0011d174  str        r5, [r0, #0x10]
0011d176  bl         #0x11d08c
0011d17a  ldr        r0, [pc, #0xbc]
0011d17c  ldr        r0, [r0]
0011d17e  orr        r0, r0, #0x10
0011d182  ldr        r1, [pc, #0xb4]
0011d184  str        r0, [r1]
0011d186  bl         #0x11d08c
0011d18a  movs       r0, #0
0011d18c  b          #0x11d164
0011d18e  ldr        r3, [pc, #0xa8]
0011d190  ldr        r3, [r3, #0x10]
0011d192  ubfx       r3, r3, #0x10, #7
0011d196  add.w      r3, r3, #0x7d0
0011d19a  strh       r3, [r0]
0011d19c  ldr        r3, [pc, #0x98]
0011d19e  ldr        r3, [r3, #0x10]
0011d1a0  ubfx       r3, r3, #8, #4
0011d1a4  strb       r3, [r0, #2]
0011d1a6  ldr        r3, [pc, #0x90]
0011d1a8  ldr        r3, [r3, #0x10]
0011d1aa  and        r3, r3, #0x1f
0011d1ae  strb       r3, [r0, #3]
0011d1b0  bx         lr
0011d1b2  push.w     {r4, r5, r6, r7, r8, lr}
0011d1b6  mov        r4, r0
0011d1b8  mov        r6, r1
0011d1ba  mov        r7, r2
0011d1bc  movs       r5, #0
0011d1be  ldr        r0, [pc, #0x78]
0011d1c0  ldr        r0, [r0]
0011d1c2  bic        r0, r0, #0x10
0011d1c6  ldr        r1, [pc, #0x70]
0011d1c8  str        r0, [r1]
0011d1ca  bl         #0x11d08c
0011d1ce  ldrb       r0, [r4]
0011d1d0  orr.w      r5, r5, r0, lsl #16
0011d1d4  ldrb       r0, [r4, #1]
0011d1d6  orr.w      r5, r5, r0, lsl #8
0011d1da  ldrb       r0, [r4, #2]
0011d1dc  orrs       r5, r0
0011d1de  ldr        r0, [pc, #0x58]
0011d1e0  str        r5, [r0, #8]
0011d1e2  movs       r0, #0
0011d1e4  ldr        r1, [pc, #0x50]
0011d1e6  str        r0, [r1, #0x18]
0011d1e8  mov        r0, r1
0011d1ea  ldr        r0, [r0]
0011d1ec  orr        r0, r0, #0x13
0011d1f0  str        r0, [r1]
0011d1f2  bl         #0x11d08c
0011d1f6  ldr        r0, [pc, #0x40]
0011d1f8  ldr        r0, [r0, #0x18]
0011d1fa  cbz        r0, #0x11d212
0011d1fc  movs       r2, #0
0011d1fe  mov        r1, r2
0011d200  adr        r0, #0x48
0011d202  bl         #0x11c078
0011d206  ldr        r0, [pc, #0x30]
0011d208  ldr        r1, [r0, #0x18]
0011d20a  movs       r2, #2
0011d20c  adr        r0, #0x4c
0011d20e  bl         #0x11c078
0011d212  pop.w      {r4, r5, r6, r7, r8, pc}
0011d216  ldr        r3, [pc, #0x20]
0011d218  ldr        r3, [r3, #8]
0011d21a  ubfx       r3, r3, #0x10, #5
0011d21e  strb       r3, [r0]
0011d220  ldr        r3, [pc, #0x14]
0011d222  ldr        r3, [r3, #8]
0011d224  ubfx       r3, r3, #8, #6
0011d228  strb       r3, [r0, #1]
0011d22a  ldr        r3, [pc, #0xc]
0011d22c  ldr        r3, [r3, #8]
0011d22e  and        r3, r3, #0x3f
0011d232  strb       r3, [r0, #2]
0011d234  bx         lr
0011d236  movs       r0, r0
0011d238  movs       r0, r0
0011d23a  stm        r0!, {r0, r1}
0011d23c  ldr        r6, [r4, #0x44]
0011d23e  strb       r5, [r6, #0xd]
0011d240  ldrsh      r0, [r5, r5]
0011d242  strb       r2, [r6, #0x11]
0011d244  movs       r0, #0x63
0011d246  str        r6, [r4, #0x14]
0011d248  ldr        r1, [r5, #0x44]
0011d24a  movs       r2, r1
0011d24c  str        r3, [r6, #0x54]
0011d24e  movs       r0, #0x74
0011d250  ldr        r1, [r4, #0x44]
0011d252  strb       r1, [r4, #9]
0011d254  movs       r0, #0x6d
0011d256  strb       r5, [r4, #9]
0011d258  movs       r1, #0x72
0011d25a  movs       r2, r1
0011d25c  strb       r2, [r2, r1]
0011d25e  ldrsh      r3, [r0, r5]
0011d260  ldr        r5, [pc, #0x164]
0011d262  adcs       r4, r0
0011d264  ldr        r5, [pc, #0x130]
0011d266  movs       r2, r7
0011d268  push       {r4, r5, r6, r7, lr}
0011d26a  sub        sp, #0x2c
0011d26c  mov        r6, r0
0011d26e  mov        r4, r1
0011d270  mov        r7, r2
0011d272  add.w      r0, r4, r4, lsl #1
0011d276  adds       r0, r0, #2
0011d278  ldr        r1, [pc, #0xe8]
0011d27a  ldr.w      r0, [r1, r0, lsl #2]
0011d27e  cbz        r0, #0x11d288
0011d280  mov.w      r0, #-1
0011d284  add        sp, #0x2c
0011d286  pop        {r4, r5, r6, r7, pc}
0011d288  movs       r2, #0
0011d28a  mov        r1, r2
0011d28c  mov        r0, r6
0011d28e  bl         #0x11ddae
0011d292  mov        r5, r0
0011d294  cbnz       r5, #0x11d29c
0011d296  mov.w      r0, #-1
0011d29a  b          #0x11d284
0011d29c  movs       r2, #0
0011d29e  mov        r1, r2
0011d2a0  mov        r0, r5
0011d2a2  bl         #0x11a85e
0011d2a6  movs       r2, #0x2c
0011d2a8  mov        r1, sp
0011d2aa  mov        r0, r5
0011d2ac  bl         #0x11a8d4
0011d2b0  movs       r2, #4
0011d2b2  ldr        r1, [pc, #0xb4]
0011d2b4  add        r0, sp, #4
0011d2b6  bl         #0x11be7a
0011d2ba  cbz        r0, #0x11d2c2
0011d2bc  mov.w      r0, #-1
0011d2c0  b          #0x11d284
0011d2c2  ldr        r0, [sp, #0xc]
0011d2c4  cbz        r0, #0x11d2da
0011d2c6  movs       r1, #0
0011d2c8  mov        r0, r5
0011d2ca  ldr        r2, [sp, #8]
0011d2cc  bl         #0x11a85e
0011d2d0  mov        r0, r5
0011d2d2  ldrd       r2, r1, [sp, #0xc]
0011d2d6  bl         #0x11a8d4
0011d2da  ldr        r0, [sp, #0x18]
0011d2dc  cbz        r0, #0x11d2f2
0011d2de  movs       r1, #0
0011d2e0  mov        r0, r5
0011d2e2  ldr        r2, [sp, #0x14]
0011d2e4  bl         #0x11a85e
0011d2e8  mov        r0, r5
0011d2ea  ldrd       r2, r1, [sp, #0x18]
0011d2ee  bl         #0x11a8d4
0011d2f2  movs       r1, #0
0011d2f4  ldrd       r2, r0, [sp, #0x20]
0011d2f8  bl         #0x11be50
0011d2fc  add.w      r0, r4, r4, lsl #1
0011d300  adds       r0, r0, #2
0011d302  ldr        r2, [pc, #0x60]
0011d304  ldr        r1, [r5, #4]
0011d306  str.w      r1, [r2, r0, lsl #2]
0011d30a  ldr        r1, [pc, #0x60]
0011d30c  add.w      r1, r1, r4, lsl #3
0011d310  ldr        r0, [sp, #0x28]
0011d312  str        r0, [r1, #4]
0011d314  movs       r2, #0
0011d316  mov        r1, r2
0011d318  mov        r0, r5
0011d31a  bl         #0x11a840
0011d31e  movs       r0, #0
0011d320  b          #0x11d284
0011d322  push       {r4, r5, lr}
0011d324  movs       r3, #0
0011d326  ldr        r4, [pc, #0x44]
0011d328  add.w      r4, r4, r0, lsl #3
0011d32c  str        r3, [r4, #4]
0011d32e  movs       r4, #0
0011d330  add.w      r3, r0, r0, lsl #1
0011d334  adds       r3, r3, #2
0011d336  ldr        r5, [pc, #0x2c]
0011d338  str.w      r4, [r5, r3, lsl #2]
0011d33c  nop        
0011d33e  nop        
0011d340  cbnz       r0, #0x11d34a
0011d342  movs       r3, #0
0011d344  ldr        r4, [pc, #0x28]
0011d346  str        r3, [r4]
0011d348  b          #0x11d360
0011d34a  cmp        r0, #2
0011d34c  bne        #0x11d358
0011d34e  movs       r3, #0
0011d350  ldr        r4, [pc, #0x1c]
0011d352  adds       r4, #0x10
0011d354  str        r3, [r4]
0011d356  b          #0x11d360
0011d358  movs       r3, #0
0011d35a  ldr        r4, [pc, #0x14]
0011d35c  adds       r4, #0xc
0011d35e  str        r3, [r4]
0011d360  pop        {r4, r5, pc}
0011d362  movs       r0, r0
0011d364  movs       r0, #0xc8
0011d366  movs       r0, r4
0011d368  ble        #0x11d2dc
0011d36a  movs       r1, r2
0011d36c  movs       r0, #0xf4
0011d36e  movs       r0, r4
0011d370  lsls       r4, r3, #2
0011d372  stm        r0!, {r2}
0011d374  push.w     {r4, r5, r6, r7, r8, lr}
0011d378  mov        r4, r0
0011d37a  movs       r5, #0
0011d37c  movs       r6, #0
0011d37e  ldr        r0, [pc, #0xc4]
0011d380  ldr        r6, [r0]
0011d382  movs       r0, #0x18
0011d384  udiv       r5, r6, r0
0011d388  ldr        r0, [pc, #0xbc]
0011d38a  sdiv       r1, r5, r0
0011d38e  mls        r7, r0, r1, r5
0011d392  sdiv       r8, r5, r0
0011d396  mov        r2, r4
0011d398  mov        r1, r7
0011d39a  mov        r0, r8
0011d39c  bl         #0x11cd30
0011d3a0  pop.w      {r4, r5, r6, r7, r8, pc}
0011d3a4  push.w     {r2, r3, r4, r5, r6, r7, r8, lr}
0011d3a8  mov        r4, r0
0011d3aa  mov        r5, r1
0011d3ac  mov        r6, r2
0011d3ae  movs       r7, #0
0011d3b0  nop        
0011d3b2  nop        
0011d3b4  cbnz       r4, #0x11d3ba
0011d3b6  pop.w      {r2, r3, r4, r5, r6, r7, r8, pc}
0011d3ba  bl         #0x11bd8c
0011d3be  mov        r7, r0
0011d3c0  ldr        r1, [pc, #0x88]
0011d3c2  ldm        r1, {r0, r1}
0011d3c4  strd       r0, r1, [sp]
0011d3c8  mov        r0, sp
0011d3ca  bl         #0x11d374
0011d3ce  ldr        r0, [pc, #0x80]
0011d3d0  ldr        r1, [r0]
0011d3d2  ldr        r0, [sp]
0011d3d4  adds       r0, r0, #2
0011d3d6  cmp        r1, r0
0011d3d8  blt        #0x11d3ec
0011d3da  bl         #0x11cd5c
0011d3de  ldr        r1, [pc, #0x6c]
0011d3e0  ldm        r1, {r0, r1}
0011d3e2  strd       r0, r1, [sp]
0011d3e6  mov        r0, sp
0011d3e8  bl         #0x11d374
0011d3ec  ldr        r0, [pc, #0x60]
0011d3ee  ldrd       r1, r2, [sp]
0011d3f2  stm        r0!, {r1, r2}
0011d3f4  ldrd       r0, r1, [sp]
0011d3f8  strd       r0, r1, [r4]
0011d3fc  mov        r0, r7
0011d3fe  bl         #0x11bd94
0011d402  nop        
0011d404  b          #0x11d3b6
0011d406  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011d40a  mov        r8, r0
0011d40c  mov        sb, r1
0011d40e  mov        sl, r2
0011d410  movs       r6, #0
0011d412  movs       r4, #0
0011d414  bl         #0x11bd8c
0011d418  mov        r6, r0
0011d41a  movw       r7, #0x5dc0
0011d41e  ldr        r0, [pc, #0x24]
0011d420  adds       r0, r0, #4
0011d422  ldr        r0, [r0]
0011d424  udiv       r4, r0, r7
0011d428  ldr        r0, [pc, #0x28]
0011d42a  ldr        r0, [r0]
0011d42c  subs       r4, r0, r4
0011d42e  ldr        r0, [pc, #0x28]
0011d430  ldr        r0, [r0]
0011d432  adds       r5, r0, r4
0011d434  ldr        r0, [pc, #0x24]
0011d436  str        r5, [r0]
0011d438  mov        r0, r6
0011d43a  bl         #0x11bd94
0011d43e  mov        r0, r5
0011d440  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011d444  lsls       r4, r0, #4
0011d446  stm        r0!, {r0, r1}
0011d448  rsbs       r0, r0, #0
0011d44a  movs       r7, r1
0011d44c  movs       r0, #0x40
0011d44e  movs       r0, r4
0011d450  movs       r0, #0x48
0011d452  movs       r0, r4
0011d454  movs       r0, #0x74
0011d456  movs       r0, r4
0011d458  movs       r0, #0x50
0011d45a  movs       r0, r4
0011d45c  movs       r0, #0x54
0011d45e  movs       r0, r4
0011d460  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011d464  mov        sl, r0
0011d466  mov        r4, r1
0011d468  mov        r6, r2
0011d46a  mov.w      fp, #0
0011d46e  mov        sb, sl
0011d470  movs       r2, #0
0011d472  mov        r1, r2
0011d474  ldr        r0, [pc, #0x18c]
0011d476  ldr        r0, [r0]
0011d478  bl         #0x11da58
0011d47c  ldr.w      r8, [pc, #0x188]
0011d480  mov.w      r0, #-1
0011d484  ldr        r1, [pc, #0x184]
0011d486  str        r0, [r1]
0011d488  ldr        r0, [pc, #0x184]
0011d48a  ldr        r0, [r0, #8]
0011d48c  add        r4, r0
0011d48e  lsrs       r0, r4, #0xa
0011d490  lsls       r0, r0, #0xa
0011d492  str        r0, [sp]
0011d494  movs       r0, #2
0011d496  str        r0, [sp, #8]
0011d498  str.w      r8, [sp, #4]
0011d49c  ldrd       ip, r1, [sp]
0011d4a0  lsr.w      r0, ip, #9
0011d4a4  ldr.w      ip, [pc, #0x16c]
0011d4a8  ldr        r2, [sp, #8]
0011d4aa  ldr.w      r3, [ip, #8]
0011d4ae  blx        r3
0011d4b0  adds       r0, r0, #1
0011d4b2  cbnz       r0, #0x11d4ba
0011d4b4  mov.w      fp, #-1
0011d4b8  b          #0x11d56a
0011d4ba  ubfx       r5, r4, #0, #0xa
0011d4be  rsb.w      r0, r5, #0x400
0011d4c2  cmp        r0, r6
0011d4c4  blo        #0x11d4d8
0011d4c6  add.w      r1, r8, r5
0011d4ca  mov        r2, r6
0011d4cc  mov        r0, sb
0011d4ce  bl         #0x11be62
0011d4d2  mov.w      fp, #0
0011d4d6  b          #0x11d56a
0011d4d8  rsb.w      r2, r5, #0x400
0011d4dc  add.w      r1, r8, r5
0011d4e0  mov        r0, sb
0011d4e2  bl         #0x11be62
0011d4e6  rsb.w      r0, r5, #0x400
0011d4ea  add        r4, r0
0011d4ec  rsb.w      r0, r5, #0x400
0011d4f0  add        sb, r0
0011d4f2  rsb.w      r0, r5, #0x400
0011d4f6  subs       r6, r6, r0
0011d4f8  lsrs       r7, r6, #0xa
0011d4fa  cbz        r7, #0x11d532
0011d4fc  str        r4, [sp]
0011d4fe  str.w      sb, [sp, #4]
0011d502  lsls       r0, r7, #1
0011d504  str        r0, [sp, #8]
0011d506  ldrd       ip, r1, [sp]
0011d50a  lsr.w      r0, ip, #9
0011d50e  ldr.w      ip, [pc, #0x104]
0011d512  ldr        r2, [sp, #8]
0011d514  ldr.w      r3, [ip, #8]
0011d518  blx        r3
0011d51a  cmp.w      r0, #-1
0011d51e  bne        #0x11d526
0011d520  mov.w      fp, #-1
0011d524  b          #0x11d56a
0011d526  add.w      r4, r4, r7, lsl #10
0011d52a  add.w      sb, sb, r7, lsl #10
0011d52e  sub.w      r6, r6, r7, lsl #10
0011d532  cbz        r6, #0x11d568
0011d534  str        r4, [sp]
0011d536  str.w      r8, [sp, #4]
0011d53a  movs       r0, #2
0011d53c  str        r0, [sp, #8]
0011d53e  ldrd       ip, r1, [sp]
0011d542  lsr.w      r0, ip, #9
0011d546  ldr.w      ip, [pc, #0xcc]
0011d54a  ldr        r2, [sp, #8]
0011d54c  ldr.w      r3, [ip, #8]
0011d550  blx        r3
0011d552  cmp.w      r0, #-1
0011d556  bne        #0x11d55e
0011d558  mov.w      fp, #-1
0011d55c  b          #0x11d56a
0011d55e  mov        r2, r6
0011d560  mov        r1, r8
0011d562  mov        r0, sb
0011d564  bl         #0x11be62
0011d568  nop        
0011d56a  movs       r2, #0
0011d56c  mov        r1, r2
0011d56e  ldr        r0, [pc, #0x94]
0011d570  ldr        r0, [r0]
0011d572  bl         #0x11da80
0011d576  mov        r0, fp
0011d578  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011d57c  push       {r1, r2, r3, r4, r5, r6, r7, lr}
0011d57e  mov        r5, r0
0011d580  mov        r4, r1
0011d582  mov        r6, r2
0011d584  movs       r2, #0
0011d586  mov        r1, r2
0011d588  ldr        r0, [pc, #0x78]
0011d58a  ldr        r0, [r0]
0011d58c  bl         #0x11da58
0011d590  ldr        r0, [pc, #0x7c]
0011d592  ldr        r0, [r0, #8]
0011d594  add        r4, r0
0011d596  ubfx       r0, r4, #0, #9
0011d59a  cbz        r0, #0x11d5ae
0011d59c  movs       r2, #0
0011d59e  mov        r1, r2
0011d5a0  ldr        r0, [pc, #0x60]
0011d5a2  ldr        r0, [r0]
0011d5a4  bl         #0x11da80
0011d5a8  mov.w      r0, #-1
0011d5ac  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
0011d5ae  str        r4, [sp]
0011d5b0  addw       r0, r6, #0x1ff
0011d5b4  lsrs       r0, r0, #9
0011d5b6  str        r0, [sp, #8]
0011d5b8  str        r5, [sp, #4]
0011d5ba  ldrd       r7, r1, [sp]
0011d5be  lsrs       r0, r7, #9
0011d5c0  ldr        r7, [pc, #0x50]
0011d5c2  ldr        r2, [sp, #8]
0011d5c4  ldr        r3, [r7, #0xc]
0011d5c6  blx        r3
0011d5c8  adds       r0, r0, #1
0011d5ca  cbnz       r0, #0x11d5de
0011d5cc  movs       r2, #0
0011d5ce  mov        r1, r2
0011d5d0  ldr        r0, [pc, #0x30]
0011d5d2  ldr        r0, [r0]
0011d5d4  bl         #0x11da80
0011d5d8  mov.w      r0, #-1
0011d5dc  b          #0x11d5ac
0011d5de  movs       r2, #0
0011d5e0  mov        r1, r2
0011d5e2  ldr        r0, [pc, #0x20]
0011d5e4  ldr        r0, [r0]
0011d5e6  bl         #0x11da80
0011d5ea  movs       r0, #0
0011d5ec  b          #0x11d5ac
0011d5ee  push       {r4, r5, r6, lr}
0011d5f0  mov        r4, r0
0011d5f2  mov        r5, r1
0011d5f4  mov        r6, r2
0011d5f6  mov.w      r2, #0x200
0011d5fa  mov        r1, r5
0011d5fc  mov        r0, r4
0011d5fe  bl         #0x11d57c
0011d602  pop        {r4, r5, r6, pc}
0011d604  subs       r0, r7, #7
0011d606  movs       r0, r4
0011d608  ldr        r4, [pc, #0]
0011d60a  movs       r0, r4
0011d60c  subs       r4, r6, #7
0011d60e  movs       r0, r4
0011d610  cmp        r1, #0x64
0011d612  movs       r0, r4
0011d614  movs       r3, #0xe8
0011d616  movs       r0, r4
0011d618  push       {r1, r2, r3, r4, r5, r6, r7, lr}
0011d61a  mov        r4, r0
0011d61c  mov        r5, r1
0011d61e  mov        r6, r2
0011d620  str        r4, [sp, #4]
0011d622  str        r5, [sp]
0011d624  str        r6, [sp, #8]
0011d626  mov        r0, sp
0011d628  bl         #0x11a2fc
0011d62c  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
0011d62e  movs       r0, r0
0011d630  push       {r4, r5, r6, lr}
0011d632  mov        r4, r0
0011d634  mov        r5, r1
0011d636  mov        r6, r2
0011d638  ldr        r0, [pc, #0x24]
0011d63a  ldr        r0, [r0]
0011d63c  cbnz       r0, #0x11d64a
0011d63e  mov        r2, r6
0011d640  mov        r1, r5
0011d642  mov        r0, r4
0011d644  bl         #0x11c078
0011d648  b          #0x11d656
0011d64a  mov        r2, r6
0011d64c  mov        r1, r5
0011d64e  mov        r0, r4
0011d650  ldr        r3, [pc, #0xc]
0011d652  ldr        r3, [r3]
0011d654  blx        r3
0011d656  pop        {r4, r5, r6, pc}
0011d658  ldr        r1, [pc, #4]
0011d65a  str        r0, [r1]
0011d65c  bx         lr
0011d65e  movs       r0, r0
0011d660  movs       r0, #0
0011d662  movs       r0, r4
0011d664  ubfx       r1, r0, #0, #0x11
0011d668  ldr        r2, [pc, #0x44]
0011d66a  str        r1, [r2]
0011d66c  bx         lr
0011d66e  push       {r4, r5, r6, lr}
0011d670  mov        r4, r0
0011d672  mov        r5, r1
0011d674  mov        r6, r2
0011d676  ldr        r0, [pc, #0x3c]
0011d678  ldr        r0, [r0]
0011d67a  cmp        r0, #0xff
0011d67c  bge        #0x11d688
0011d67e  ldr        r0, [pc, #0x34]
0011d680  ldr        r0, [r0]
0011d682  adds       r0, r0, #1
0011d684  ldr        r1, [pc, #0x2c]
0011d686  str        r0, [r1]
0011d688  bl         #0x11bd9a
0011d68c  pop        {r4, r5, r6, pc}
0011d68e  push       {r4, r5, r6, lr}
0011d690  mov        r4, r0
0011d692  mov        r5, r1
0011d694  mov        r6, r2
0011d696  ldr        r0, [pc, #0x1c]
0011d698  ldr        r0, [r0]
0011d69a  cmp        r0, #0
0011d69c  ble        #0x11d6a8
0011d69e  ldr        r0, [pc, #0x14]
0011d6a0  ldr        r0, [r0]
0011d6a2  subs       r0, r0, #1
0011d6a4  ldr        r1, [pc, #0xc]
0011d6a6  str        r0, [r1]
0011d6a8  mov        r0, r4
0011d6aa  bl         #0x11bda6
0011d6ae  pop        {r4, r5, r6, pc}
0011d6b0  movs       r0, #0x20
0011d6b2  movs       r0, r4
0011d6b4  movs       r0, #0x24
0011d6b6  movs       r0, r4
0011d6b8  svc        #0xf
0011d6ba  svc        #0xb
0011d6bc  svc        #0x41
0011d6be  svc        #0x11
0011d6c0  svc        #6
0011d6c2  svc        #2
0011d6c4  svc        #0x41
0011d6c6  svc        #0x40
0011d6c8  svc        #0x40
0011d6ca  svc        #0x42
0011d6cc  svc        #0x40
0011d6ce  svc        #0x10
0011d6d0  svc        #7
0011d6d2  svc        #9
0011d6d4  svc        #0xa
0011d6d6  svc        #8
0011d6d8  svc        #1
0011d6da  svc        #0x41
0011d6dc  svc        #0x43
0011d6de  svc        #0x45
0011d6e0  svc        #0
0011d6e2  push       {lr}
0011d6e4  sub        sp, #0x24
0011d6e6  movs       r2, #0
0011d6e8  add        r1, sp, #4
0011d6ea  movs       r0, #0xff
0011d6ec  bl         #0x11b86e
0011d6f0  ldr        r0, [sp, #8]
0011d6f2  add        sp, #0x24
0011d6f4  pop        {pc}
0011d6f6  push       {r4, lr}
0011d6f8  sub        sp, #0x20
0011d6fa  mov        r4, r0
0011d6fc  movs       r2, #0
0011d6fe  mov        r1, sp
0011d700  mov        r0, r4
0011d702  bl         #0x11b86e
0011d706  ldr        r0, [sp, #4]
0011d708  add        sp, #0x20
0011d70a  pop        {r4, pc}
0011d70c  push       {r4, r5, r6, lr}
0011d70e  mov        r5, r0
0011d710  movs       r6, #0
0011d712  mov        r0, r5
0011d714  bl         #0x11d6f6
0011d718  mov        r4, r0
0011d71a  cbnz       r4, #0x11d720
0011d71c  movs       r0, #3
0011d71e  pop        {r4, r5, r6, pc}
0011d720  movs       r0, #1
0011d722  strb       r0, [r4, #0xd]
0011d724  movs       r2, #0
0011d726  mov        r1, r2
0011d728  mov        r0, r2
0011d72a  bl         #0x11b096
0011d72e  ldrb       r1, [r4, #0xc]
0011d730  mov        r0, r4
0011d732  bl         #0x11dbfc
0011d736  movs       r2, #0
0011d738  mov        r1, r2
0011d73a  mov        r0, r2
0011d73c  bl         #0x11b0cc
0011d740  movs       r0, #1
0011d742  lsls       r0, r5
0011d744  ldr        r1, [pc, #0x20]
0011d746  ldr        r1, [r1]
0011d748  bics       r1, r0
0011d74a  ldr        r0, [pc, #0x1c]
0011d74c  str        r1, [r0]
0011d74e  bl         #0x11bd8c
0011d752  mov        r6, r0
0011d754  movs       r2, #0
0011d756  mov        r1, r2
0011d758  mov        r0, r5
0011d75a  bl         #0x11b5c2
0011d75e  mov        r0, r6
0011d760  bl         #0x11bd94
0011d764  movs       r0, #0
0011d766  b          #0x11d71e
0011d768  movs       r0, #0xc0
0011d76a  movs       r0, r4
0011d76c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011d770  mov        r6, r0
0011d772  mov        r8, r1
0011d774  mov        sb, r2
0011d776  bl         #0x11d6e2
0011d77a  mov        r7, r0
0011d77c  ldrb       r0, [r7, #0xc]
0011d77e  add.w      r0, r0, r0, lsl #1
0011d782  ldr        r1, [pc, #0x34]
0011d784  add.w      r5, r1, r0, lsl #2
0011d788  cbnz       r5, #0x11d78e
0011d78a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011d78e  ldr        r1, [pc, #0x2c]
0011d790  adds       r0, r5, #4
0011d792  bl         #0x11da94
0011d796  mov        r4, r0
0011d798  cbnz       r4, #0x11d7a4
0011d79a  strb       r6, [r5, #0xa]
0011d79c  ldrb       r0, [r7, #0xe]
0011d79e  bl         #0x11d70c
0011d7a2  b          #0x11d7b2
0011d7a4  b          #0x11d7b0
0011d7a6  movs       r2, #0
0011d7a8  mov        r1, r2
0011d7aa  movs       r0, #1
0011d7ac  bl         #0x11b8c8
0011d7b0  b          #0x11d7a6
0011d7b2  nop        
0011d7b4  b          #0x11d78a
0011d7b6  movs       r0, r0
0011d7b8  cmp        r1, #0xf4
0011d7ba  movs       r0, r4
0011d7bc  bhi        #0x11d82a
0011d7be  movs       r1, r2
0011d7c0  push       {r4, lr}
0011d7c2  add.w      r3, r0, r0, lsl #1
0011d7c6  ldr        r4, [pc, #0x10]
0011d7c8  add.w      r3, r4, r3, lsl #2
0011d7cc  movs       r4, #0
0011d7ce  str        r4, [r3]
0011d7d0  str        r4, [r3, #4]
0011d7d2  str        r4, [r3, #8]
0011d7d4  pop        {r4, pc}
0011d7d6  movs       r0, r0
0011d7d8  cmp        r1, #0xf4
0011d7da  movs       r0, r4
0011d7dc  push.w     {r4, r5, r6, r7, r8, lr}
0011d7e0  mov        r6, r0
0011d7e2  mov        r7, r1
0011d7e4  mov        r8, r2
0011d7e6  movs       r5, #0
0011d7e8  bl         #0x11bd8c
0011d7ec  mov        r5, r0
0011d7ee  movs       r4, #0
0011d7f0  b          #0x11d814
0011d7f2  add.w      r0, r4, r4, lsl #1
0011d7f6  ldr        r1, [pc, #0x38]
0011d7f8  add.w      r0, r1, r0, lsl #2
0011d7fc  ldrb       r0, [r0, #9]
0011d7fe  cbnz       r0, #0x11d810
0011d800  movs       r0, #1
0011d802  add.w      r1, r4, r4, lsl #1
0011d806  ldr        r2, [pc, #0x28]
0011d808  add.w      r1, r2, r1, lsl #2
0011d80c  strb       r0, [r1, #9]
0011d80e  b          #0x11d818
0011d810  adds       r0, r4, #1
0011d812  sxtb       r4, r0
0011d814  cmp        r4, #4
0011d816  blt        #0x11d7f2
0011d818  nop        
0011d81a  mov        r0, r5
0011d81c  bl         #0x11bd94
0011d820  cmp        r4, #4
0011d822  bne        #0x11d82a
0011d824  subs       r0, r4, #5
0011d826  pop.w      {r4, r5, r6, r7, r8, pc}
0011d82a  mov        r0, r4
0011d82c  b          #0x11d826
0011d82e  movs       r0, r0
0011d830  cmp        r1, #0xf4
0011d832  movs       r0, r4
0011d834  push.w     {r4, r5, r6, r7, r8, lr}
0011d838  movs       r5, #0
0011d83a  movs       r2, #0
0011d83c  mov        r1, r2
0011d83e  mov        r0, r2
0011d840  bl         #0x11b096
0011d844  bl         #0x11d6e2
0011d848  mov        r5, r0
0011d84a  ldrb       r0, [r5, #0xc]
0011d84c  add.w      r0, r0, r0, lsl #1
0011d850  ldr        r1, [pc, #0x30]
0011d852  add.w      r7, r1, r0, lsl #2
0011d856  ldr        r4, [r7]
0011d858  b          #0x11d86e
0011d85a  cmp        r4, r5
0011d85c  bne        #0x11d862
0011d85e  ldr        r4, [r4]
0011d860  b          #0x11d86e
0011d862  ldr        r6, [r4]
0011d864  ldrb       r0, [r4, #0xe]
0011d866  bl         #0x11d70c
0011d86a  mov        r4, r6
0011d86c  nop        
0011d86e  cmp        r4, #0
0011d870  bne        #0x11d85a
0011d872  movs       r0, #0
0011d874  str        r0, [r5]
0011d876  movs       r2, #0
0011d878  mov        r1, r2
0011d87a  mov        r0, r2
0011d87c  bl         #0x11b0cc
0011d880  pop.w      {r4, r5, r6, r7, r8, pc}
0011d884  cmp        r1, #0xf4
0011d886  movs       r0, r4
0011d888  push       {r4, r5, r6, lr}
0011d88a  mov        r4, r0
0011d88c  mov        r5, r1
0011d88e  mov        r6, r2
0011d890  movs       r2, #0
0011d892  mov        r1, r2
0011d894  mov        r0, r4
0011d896  bl         #0x11dacc
0011d89a  pop        {r4, r5, r6, pc}
0011d89c  push       {r4, r5, r6, lr}
0011d89e  mov        r4, r0
0011d8a0  mov        r5, r1
0011d8a2  mov        r6, r2
0011d8a4  movs       r2, #0
0011d8a6  mov        r1, r5
0011d8a8  mov        r0, r4
0011d8aa  bl         #0x11ba94
0011d8ae  pop        {r4, r5, r6, pc}
0011d8b0  push       {r4, r5, r6, lr}
0011d8b2  mov        r4, r0
0011d8b4  mov        r5, r1
0011d8b6  mov        r6, r2
0011d8b8  movs       r2, #0
0011d8ba  mov        r1, r2
0011d8bc  mov        r0, r4
0011d8be  bl         #0x11db26
0011d8c2  pop        {r4, r5, r6, pc}
0011d8c4  push.w     {r4, r5, r6, r7, r8, lr}
0011d8c8  mov        r6, r0
0011d8ca  mov        r4, r1
0011d8cc  mov        r5, r2
0011d8ce  movs       r2, #0
0011d8d0  mov        r1, r2
0011d8d2  mov        r0, r4
0011d8d4  bl         #0x11da80
0011d8d8  movs       r2, #0
0011d8da  mov        r1, r5
0011d8dc  mov        r0, r6
0011d8de  bl         #0x11db6c
0011d8e2  mov        r7, r0
0011d8e4  movs       r2, #0
0011d8e6  mov        r1, r2
0011d8e8  mov        r0, r4
0011d8ea  bl         #0x11da58
0011d8ee  mov        r0, r7
0011d8f0  pop.w      {r4, r5, r6, r7, r8, pc}
0011d8f4  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
0011d8f8  mov        r5, r0
0011d8fa  mov        r6, r1
0011d8fc  mov        r7, r2
0011d8fe  mov.w      r8, #0
0011d902  cbz        r5, #0x11d908
0011d904  ldr        r0, [r5, #8]
0011d906  cbnz       r0, #0x11d910
0011d908  mov.w      r0, #-1
0011d90c  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
0011d910  movs       r0, #1
0011d912  lsls       r0, r6
0011d914  ldr        r1, [pc, #0x94]
0011d916  ldr        r1, [r1]
0011d918  ands       r0, r1
0011d91a  cbz        r0, #0x11d922
0011d91c  mvn        r0, #1
0011d920  b          #0x11d90c
0011d922  movs       r0, #1
0011d924  lsls       r0, r6
0011d926  ldr        r1, [pc, #0x84]
0011d928  ldr        r1, [r1]
0011d92a  orrs       r0, r1
0011d92c  ldr        r1, [pc, #0x7c]
0011d92e  str        r0, [r1]
0011d930  bl         #0x11bd8c
0011d934  mov        r8, r0
0011d936  ldr        r0, [pc, #0x78]
0011d938  ldr        r4, [r0]
0011d93a  cbnz       r4, #0x11d948
0011d93c  mov        r0, r8
0011d93e  bl         #0x11bd94
0011d942  mvn        r0, #2
0011d946  b          #0x11d90c
0011d948  ldr        r0, [pc, #0x64]
0011d94a  ldr        r0, [r0]
0011d94c  ldr        r0, [r0]
0011d94e  ldr        r1, [pc, #0x60]
0011d950  str        r0, [r1]
0011d952  movs       r0, #0
0011d954  strb       r0, [r4, #0xd]
0011d956  ldr        r0, [r5]
0011d958  str        r0, [r4, #4]
0011d95a  ldr        r1, [r5, #4]
0011d95c  str        r1, [r4, #8]
0011d95e  strb       r6, [r4, #0xe]
0011d960  movs       r0, #0
0011d962  str        r0, [r4]
0011d964  cmp        r7, #0xff
0011d966  bne        #0x11d972
0011d968  bl         #0x11d6e2
0011d96c  ldrb       r0, [r0, #0xc]
0011d96e  strb       r0, [r4, #0xc]
0011d970  b          #0x11d974
0011d972  strb       r7, [r4, #0xc]
0011d974  ldrb       r1, [r4, #0xc]
0011d976  mov        r0, r4
0011d978  bl         #0x11dbb4
0011d97c  mov        r0, r8
0011d97e  bl         #0x11bd94
0011d982  ldr        r0, [pc, #0x30]
0011d984  str        r0, [sp]
0011d986  movs       r0, #0
0011d988  str        r0, [sp, #4]
0011d98a  ldr        r0, [r5, #8]
0011d98c  str        r0, [sp, #8]
0011d98e  mov        r2, r4
0011d990  mov        r1, r6
0011d992  mov        r0, sp
0011d994  bl         #0x11af48
0011d998  cbz        r0, #0x11d9a8
0011d99a  mov        r1, r7
0011d99c  mov        r0, r4
0011d99e  bl         #0x11dbfc
0011d9a2  mvn        r0, #3
0011d9a6  b          #0x11d90c
0011d9a8  movs       r0, #0
0011d9aa  b          #0x11d90c
0011d9ac  movs       r0, #0xc0
0011d9ae  movs       r0, r4
0011d9b0  movs       r0, #0xc4
0011d9b2  movs       r0, r4
0011d9b4  blt        #0x11d8e6
0011d9b6  movs       r1, r2
0011d9b8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011d9bc  mov        r7, r0
0011d9be  mov        r8, r1
0011d9c0  mov        sb, r2
0011d9c2  movs       r5, #0
0011d9c4  movs       r2, #0
0011d9c6  mov        r1, r2
0011d9c8  mov        r0, r2
0011d9ca  bl         #0x11b096
0011d9ce  bl         #0x11d6e2
0011d9d2  mov        r4, r0
0011d9d4  movs       r0, #1
0011d9d6  strb       r0, [r4, #0xd]
0011d9d8  ldrb       r0, [r4, #0xc]
0011d9da  add.w      r0, r0, r0, lsl #1
0011d9de  ldr        r1, [pc, #0x5c]
0011d9e0  add.w      r6, r1, r0, lsl #2
0011d9e4  ldrb       r1, [r4, #0xc]
0011d9e6  mov        r0, r4
0011d9e8  bl         #0x11dbfc
0011d9ec  ldrsb.w    r0, [r6, #8]
0011d9f0  cmp        r0, #0
0011d9f2  bgt        #0x11da08
0011d9f4  movs       r2, #0
0011d9f6  mov        r1, r2
0011d9f8  mov        r0, r2
0011d9fa  bl         #0x11b0cc
0011d9fe  movs       r2, #0
0011da00  mov        r1, r2
0011da02  mov        r0, r2
0011da04  bl         #0x11d76c
0011da08  movs       r2, #0
0011da0a  mov        r1, r2
0011da0c  mov        r0, r2
0011da0e  bl         #0x11b0cc
0011da12  ldrb       r1, [r4, #0xe]
0011da14  movs       r0, #1
0011da16  lsls       r0, r1
0011da18  ldr        r1, [pc, #0x24]
0011da1a  ldr        r1, [r1]
0011da1c  bics       r1, r0
0011da1e  ldr        r0, [pc, #0x20]
0011da20  str        r1, [r0]
0011da22  bl         #0x11bd8c
0011da26  mov        r5, r0
0011da28  movs       r2, #0
0011da2a  mov        r1, r2
0011da2c  movs       r0, #0xff
0011da2e  bl         #0x11b5c2
0011da32  mov        r0, r5
0011da34  bl         #0x11bd94
0011da38  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011da3c  cmp        r1, #0xf4
0011da3e  movs       r0, r4
0011da40  movs       r0, #0xc0
0011da42  movs       r0, r4
0011da44  push       {r4, r5, r6, lr}
0011da46  mov        r4, r0
0011da48  mov        r5, r1
0011da4a  mov        r6, r2
0011da4c  movs       r2, #0
0011da4e  mov        r1, r2
0011da50  mov        r0, r4
0011da52  bl         #0x11dacc
0011da56  pop        {r4, r5, r6, pc}
0011da58  push       {r4, r5, r6, lr}
0011da5a  mov        r4, r0
0011da5c  mov        r5, r1
0011da5e  mov        r6, r2
0011da60  movs       r2, #0
0011da62  mov        r1, r2
0011da64  mov        r0, r4
0011da66  bl         #0x11db6c
0011da6a  pop        {r4, r5, r6, pc}
0011da6c  push       {r4, r5, r6, lr}
0011da6e  mov        r4, r0
0011da70  mov        r5, r1
0011da72  mov        r6, r2
0011da74  movs       r2, #0
0011da76  mov        r1, r2
0011da78  mov        r0, r4
0011da7a  bl         #0x11db44
0011da7e  pop        {r4, r5, r6, pc}
0011da80  push       {r4, r5, r6, lr}
0011da82  mov        r4, r0
0011da84  mov        r5, r1
0011da86  mov        r6, r2
0011da88  movs       r2, #0
0011da8a  mov        r1, r2
0011da8c  mov        r0, r4
0011da8e  bl         #0x11db26
0011da92  pop        {r4, r5, r6, pc}
0011da94  push       {r4, r5, r6, lr}
0011da96  mov        r4, r0
0011da98  mov        r5, r1
0011da9a  movs       r2, #0
0011da9c  mov        r1, r2
0011da9e  mov        r0, r2
0011daa0  bl         #0x11b096
0011daa4  ldr        r0, [r4]
0011daa6  cbnz       r0, #0x11dabe
0011daa8  ldr        r0, [r4]
0011daaa  adds       r0, r0, #1
0011daac  str        r0, [r4]
0011daae  movs       r2, #0
0011dab0  mov        r1, r2
0011dab2  mov        r0, r2
0011dab4  bl         #0x11b0cc
0011dab8  blx        r5
0011daba  movs       r0, #0
0011dabc  pop        {r4, r5, r6, pc}
0011dabe  movs       r2, #0
0011dac0  mov        r1, r2
0011dac2  mov        r0, r2
0011dac4  bl         #0x11b0cc
0011dac8  movs       r0, #5
0011daca  b          #0x11dabc
0011dacc  push       {r3, r4, r5, r6, r7, lr}
0011dace  mov        r4, r0
0011dad0  mov        r5, r1
0011dad2  mov        r6, r2
0011dad4  movs       r2, #0
0011dad6  mov        r1, r2
0011dad8  mov        r0, r2
0011dada  bl         #0x11b096
0011dade  ldr        r0, [r4]
0011dae0  cbnz       r0, #0x11daf2
0011dae2  movs       r2, #0
0011dae4  mov        r1, r2
0011dae6  mov        r0, r2
0011dae8  bl         #0x11b0cc
0011daec  mov.w      r0, #-1
0011daf0  pop        {r3, r4, r5, r6, r7, pc}
0011daf2  mov        r2, sp
0011daf4  movs       r1, #0
0011daf6  ldr        r0, [r4]
0011daf8  bl         #0x11b3d4
0011dafc  ldrb.w     r0, [sp]
0011db00  cmp        r0, #8
0011db02  bne        #0x11db14
0011db04  movs       r2, #0
0011db06  mov        r1, r2
0011db08  mov        r0, r2
0011db0a  bl         #0x11b0cc
0011db0e  mov.w      r0, #-1
0011db12  b          #0x11daf0
0011db14  movs       r0, #0
0011db16  str        r0, [r4]
0011db18  movs       r2, #0
0011db1a  mov        r1, r2
0011db1c  mov        r0, r2
0011db1e  bl         #0x11b0cc
0011db22  movs       r0, #0
0011db24  b          #0x11daf0
0011db26  push       {r4, r5, r6, lr}
0011db28  mov        r4, r0
0011db2a  mov        r5, r1
0011db2c  mov        r6, r2
0011db2e  cbnz       r4, #0x11db36
0011db30  mov.w      r0, #-1
0011db34  pop        {r4, r5, r6, pc}
0011db36  movs       r2, #0
0011db38  mov        r1, r2
0011db3a  mov        r0, r4
0011db3c  bl         #0x11b550
0011db40  movs       r0, #0
0011db42  b          #0x11db34
0011db44  push       {r4, r5, r6, lr}
0011db46  mov        r4, r0
0011db48  mov        r5, r1
0011db4a  mov        r6, r2
0011db4c  cbnz       r4, #0x11db54
0011db4e  mov.w      r0, #-1
0011db52  pop        {r4, r5, r6, pc}
0011db54  movs       r2, #0
0011db56  mov        r1, r2
0011db58  mov        r0, r4
0011db5a  bl         #0x11b34a
0011db5e  cmp        r0, #0
0011db60  bgt        #0x11db68
0011db62  mov.w      r0, #-1
0011db66  b          #0x11db52
0011db68  movs       r0, #0
0011db6a  b          #0x11db52
0011db6c  push       {r3, r4, r5, r6, r7, lr}
0011db6e  mov        r4, r0
0011db70  mov        r5, r1
0011db72  mov        r6, r2
0011db74  cbnz       r4, #0x11db7c
0011db76  mov.w      r0, #-1
0011db7a  pop        {r3, r4, r5, r6, r7, pc}
0011db7c  mov        r2, sp
0011db7e  mov        r1, r5
0011db80  mov        r0, r4
0011db82  bl         #0x11b492
0011db86  ldrb.w     r0, [sp]
0011db8a  cbz        r0, #0x11db92
0011db8c  mov.w      r0, #-1
0011db90  b          #0x11db7a
0011db92  movs       r0, #0
0011db94  b          #0x11db7a
0011db96  push       {r4, r5, r6, lr}
0011db98  mov        r5, r0
0011db9a  bl         #0x11d6e2
0011db9e  mov        r4, r0
0011dba0  ldrd       r1, r0, [r4, #4]
0011dba4  blx        r1
0011dba6  movs       r2, #0
0011dba8  mov        r1, r2
0011dbaa  mov        r0, r2
0011dbac  bl         #0x11d9b8
0011dbb0  pop        {r4, r5, r6, pc}
0011dbb2  movs       r0, r0
0011dbb4  push.w     {r4, r5, r6, r7, r8, lr}
0011dbb8  mov        r4, r0
0011dbba  mov        r7, r1
0011dbbc  movs       r2, #0
0011dbbe  mov        r1, r2
0011dbc0  mov        r0, r2
0011dbc2  bl         #0x11b096
0011dbc6  add.w      r0, r7, r7, lsl #1
0011dbca  ldr        r1, [pc, #0x2c]
0011dbcc  add.w      r6, r1, r0, lsl #2
0011dbd0  ldrb       r0, [r6, #8]
0011dbd2  adds       r0, r0, #1
0011dbd4  sxtb       r0, r0
0011dbd6  strb       r0, [r6, #8]
0011dbd8  mov        r5, r6
0011dbda  ldr        r0, [r5]
0011dbdc  cbnz       r0, #0x11dbe2
0011dbde  str        r4, [r5]
0011dbe0  b          #0x11dbe8
0011dbe2  ldr        r0, [r5]
0011dbe4  str        r0, [r4]
0011dbe6  str        r4, [r5]
0011dbe8  movs       r2, #0
0011dbea  mov        r1, r2
0011dbec  mov        r0, r2
0011dbee  bl         #0x11b0cc
0011dbf2  pop.w      {r4, r5, r6, r7, r8, pc}
0011dbf6  movs       r0, r0
0011dbf8  cmp        r1, #0xf4
0011dbfa  movs       r0, r4
0011dbfc  push.w     {r4, r5, r6, r7, r8, lr}
0011dc00  mov        r5, r0
0011dc02  mov        r7, r1
0011dc04  mov.w      r8, #-1
0011dc08  movs       r2, #0
0011dc0a  mov        r1, r2
0011dc0c  mov        r0, r2
0011dc0e  bl         #0x11b096
0011dc12  add.w      r0, r7, r7, lsl #1
0011dc16  ldr        r1, [pc, #0x70]
0011dc18  add.w      r6, r1, r0, lsl #2
0011dc1c  ldrb       r0, [r6, #8]
0011dc1e  cbnz       r0, #0x11dc30
0011dc20  movs       r2, #0
0011dc22  mov        r1, r2
0011dc24  mov        r0, r2
0011dc26  bl         #0x11b0cc
0011dc2a  movs       r0, #0
0011dc2c  pop.w      {r4, r5, r6, r7, r8, pc}
0011dc30  ldrb       r0, [r6, #8]
0011dc32  subs       r0, r0, #1
0011dc34  sxtb       r0, r0
0011dc36  strb       r0, [r6, #8]
0011dc38  ldr        r4, [r6]
0011dc3a  cmp        r4, r5
0011dc3c  bne        #0x11dc52
0011dc3e  ldr        r0, [r4]
0011dc40  str        r0, [r6]
0011dc42  ldr        r0, [pc, #0x48]
0011dc44  ldr        r0, [r0]
0011dc46  str        r0, [r4]
0011dc48  ldr        r0, [pc, #0x40]
0011dc4a  str        r4, [r0]
0011dc4c  mov.w      r8, #0
0011dc50  b          #0x11dc7a
0011dc52  b          #0x11dc72
0011dc54  ldr        r0, [r4]
0011dc56  cmp        r0, r5
0011dc58  bne        #0x11dc70
0011dc5a  ldr        r0, [r4]
0011dc5c  ldr        r0, [r0]
0011dc5e  str        r0, [r4]
0011dc60  ldr        r0, [pc, #0x28]
0011dc62  ldr        r0, [r0]
0011dc64  str        r0, [r5]
0011dc66  ldr        r0, [pc, #0x24]
0011dc68  str        r5, [r0]
0011dc6a  mov.w      r8, #0
0011dc6e  b          #0x11dc78
0011dc70  ldr        r4, [r4]
0011dc72  ldr        r0, [r4]
0011dc74  cmp        r0, #0
0011dc76  bne        #0x11dc54
0011dc78  nop        
0011dc7a  movs       r2, #0
0011dc7c  mov        r1, r2
0011dc7e  mov        r0, r2
0011dc80  bl         #0x11b0cc
0011dc84  mov        r0, r8
0011dc86  b          #0x11dc2c
0011dc88  cmp        r1, #0xf4
0011dc8a  movs       r0, r4
0011dc8c  movs       r0, #0xc4
0011dc8e  movs       r0, r4
0011dc90  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0011dc94  mov        r5, r0
0011dc96  mov        r7, r1
0011dc98  mov        sl, r2
0011dc9a  mov.w      r8, #0
0011dc9e  mov.w      r6, #-1
0011dca2  bl         #0x11d6e2
0011dca6  ldrb.w     sb, [r0, #0xc]
0011dcaa  movs       r2, #0
0011dcac  mov        r1, r2
0011dcae  mov        r0, r2
0011dcb0  bl         #0x11b096
0011dcb4  b          #0x11dd6a
0011dcb6  movs       r4, #0
0011dcb8  b          #0x11dcda
0011dcba  cmp        sb, r4
0011dcbc  bne        #0x11dcc0
0011dcbe  b          #0x11dcd6
0011dcc0  add.w      r0, r4, r4, lsl #1
0011dcc4  ldr        r1, [pc, #0xd8]
0011dcc6  add.w      r0, r1, r0, lsl #2
0011dcca  ldrb       r0, [r0, #9]
0011dccc  cbz        r0, #0x11dcd4
0011dcce  mov.w      r8, #1
0011dcd2  b          #0x11dcde
0011dcd4  nop        
0011dcd6  adds       r0, r4, #1
0011dcd8  uxtb       r4, r0
0011dcda  cmp        r4, #4
0011dcdc  blt        #0x11dcba
0011dcde  nop        
0011dce0  cmp.w      r8, #0
0011dce4  bne        #0x11dcf8
0011dce6  movs       r2, #0
0011dce8  mov        r1, r2
0011dcea  mov        r0, r2
0011dcec  bl         #0x11b0cc
0011dcf0  mov.w      r0, #-1
0011dcf4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011dcf8  mov.w      r8, #0
0011dcfc  movs       r4, #0
0011dcfe  b          #0x11dd2a
0011dd00  cmp        sb, r4
0011dd02  bne        #0x11dd06
0011dd04  b          #0x11dd26
0011dd06  add.w      r0, r4, r4, lsl #1
0011dd0a  ldr        r1, [pc, #0x94]
0011dd0c  add.w      r0, r1, r0, lsl #2
0011dd10  ldrb       r0, [r0, #9]
0011dd12  cbz        r0, #0x11dd24
0011dd14  add.w      r0, r4, r4, lsl #1
0011dd18  ldr.w      r0, [r1, r0, lsl #2]
0011dd1c  cbnz       r0, #0x11dd24
0011dd1e  mov.w      r8, #1
0011dd22  b          #0x11dd2e
0011dd24  nop        
0011dd26  adds       r0, r4, #1
0011dd28  uxtb       r4, r0
0011dd2a  cmp        r4, #4
0011dd2c  blt        #0x11dd00
0011dd2e  nop        
0011dd30  cmp.w      r8, #1
0011dd34  bne        #0x11dd3a
0011dd36  sxtb       r6, r4
0011dd38  b          #0x11dd6c
0011dd3a  uxtb       r0, r7
0011dd3c  cbz        r0, #0x11dd4c
0011dd3e  movs       r2, #0
0011dd40  mov        r1, r2
0011dd42  mov        r0, r2
0011dd44  bl         #0x11b0cc
0011dd48  movs       r0, #0xf
0011dd4a  b          #0x11dcf4
0011dd4c  movs       r2, #0
0011dd4e  mov        r1, r2
0011dd50  mov        r0, r2
0011dd52  bl         #0x11b0cc
0011dd56  movs       r2, #0
0011dd58  mov        r1, r2
0011dd5a  movs       r0, #5
0011dd5c  bl         #0x11b8c8
0011dd60  movs       r2, #0
0011dd62  mov        r1, r2
0011dd64  mov        r0, r2
0011dd66  bl         #0x11b096
0011dd6a  b          #0x11dcb6
0011dd6c  nop        
0011dd6e  cbz        r5, #0x11dd7e
0011dd70  add.w      r0, r6, r6, lsl #1
0011dd74  ldr        r1, [pc, #0x28]
0011dd76  add.w      r0, r1, r0, lsl #2
0011dd7a  ldrb       r0, [r0, #0xa]
0011dd7c  strb       r0, [r5]
0011dd7e  add.w      r0, r6, r6, lsl #1
0011dd82  ldr        r1, [pc, #0x1c]
0011dd84  add.w      r0, r1, r0, lsl #2
0011dd88  movs       r1, #0
0011dd8a  str        r1, [r0]
0011dd8c  str        r1, [r0, #4]
0011dd8e  str        r1, [r0, #8]
0011dd90  movs       r2, #0
0011dd92  mov        r1, r2
0011dd94  mov        r0, r2
0011dd96  bl         #0x11b0cc
0011dd9a  mov        r0, r6
0011dd9c  b          #0x11dcf4
0011dd9e  movs       r0, r0
0011dda0  cmp        r1, #0xf4
0011dda2  movs       r0, r4
0011dda4  movw       ip, #0x401
0011dda8  movt       ip, #0xf86
0011ddac  bx         ip
0011ddae  movw       ip, #1
0011ddb2  movt       ip, #0x1784
0011ddb6  bx         ip
0011ddb8  strb       r1, [r7, #5]
0011ddba  ldrb       r0, [r5, #1]
0011ddbc  lsls       r0, r0, #0x14
0011ddbe  lsls       r5, r0, #0x14
0011ddc0  lsrs       r4, r0, #0x20
0011ddc2  lsls       r5, r0, #4
0011ddc4  lsls       r2, r0, #0x10
0011ddc6  asrs       r0, r1, #0x20
0011ddc8  ands       r0, r4
0011ddca  lsls       r0, r0, #2
0011ddcc  lsls       r0, r0, #4
0011ddce  lsls       r0, r0, #8
0011ddd0  lsls       r0, r0, #4
0011ddd2  lsls       r0, r0, #0xc
0011ddd4  lsls       r0, r0, #4
0011ddd6  lsls       r0, r0, #8
0011ddd8  lsls       r0, r0, #4
0011ddda  lsls       r0, r0, #0x10
0011dddc  lsls       r0, r0, #4
0011ddde  lsls       r0, r0, #8
0011dde0  lsls       r0, r0, #4
0011dde2  lsls       r0, r0, #0xc
0011dde4  lsls       r0, r0, #4
0011dde6  lsls       r0, r0, #8
0011dde8  lsls       r0, r0, #4
0011ddea  lsls       r0, r0, #0x14
0011ddec  lsls       r0, r0, #4
0011ddee  lsls       r0, r0, #8
0011ddf0  lsls       r0, r0, #4
0011ddf2  lsls       r0, r0, #0xc
0011ddf4  lsls       r0, r0, #4
0011ddf6  lsls       r0, r0, #8
0011ddf8  lsls       r0, r0, #4
0011ddfa  lsls       r0, r0, #0x10
0011ddfc  lsls       r0, r0, #4
0011ddfe  lsls       r0, r0, #8
0011de00  lsls       r0, r0, #4
0011de02  lsls       r0, r0, #0xc
0011de04  lsls       r0, r0, #4
0011de06  lsls       r0, r0, #8
0011de08  lsls       r0, r0, #4
0011de0a  lsls       r0, r0, #0x18
0011de0c  lsls       r0, r0, #4
0011de0e  lsls       r0, r0, #8
0011de10  lsls       r0, r0, #4
0011de12  lsls       r0, r0, #0xc
0011de14  lsls       r0, r0, #4
0011de16  lsls       r0, r0, #8
0011de18  lsls       r0, r0, #4
0011de1a  lsls       r0, r0, #0x10
0011de1c  lsls       r0, r0, #4
0011de1e  lsls       r0, r0, #8
0011de20  lsls       r0, r0, #4
0011de22  lsls       r0, r0, #0xc
0011de24  lsls       r0, r0, #4
0011de26  lsls       r0, r0, #8
0011de28  lsls       r0, r0, #4
0011de2a  lsls       r0, r0, #0x14
0011de2c  lsls       r0, r0, #4
0011de2e  lsls       r0, r0, #8
0011de30  lsls       r0, r0, #4
0011de32  lsls       r0, r0, #0xc
0011de34  lsls       r0, r0, #4
0011de36  lsls       r0, r0, #8
0011de38  lsls       r0, r0, #4
0011de3a  lsls       r0, r0, #0x10
0011de3c  lsls       r0, r0, #4
0011de3e  lsls       r0, r0, #8
0011de40  lsls       r0, r0, #4
0011de42  lsls       r0, r0, #0xc
0011de44  lsls       r0, r0, #4
0011de46  lsls       r0, r0, #8
0011de48  lsls       r0, r0, #4
0011de4a  lsls       r0, r0, #0x1c
0011de4c  lsls       r0, r0, #4
0011de4e  lsls       r0, r0, #8
0011de50  lsls       r0, r0, #4
0011de52  lsls       r0, r0, #0xc
0011de54  lsls       r0, r0, #4
0011de56  lsls       r0, r0, #8
0011de58  lsls       r0, r0, #4
0011de5a  lsls       r0, r0, #0x10
0011de5c  lsls       r0, r0, #4
0011de5e  lsls       r0, r0, #8
0011de60  lsls       r0, r0, #4
0011de62  lsls       r0, r0, #0xc
0011de64  lsls       r0, r0, #4
0011de66  lsls       r0, r0, #8
0011de68  lsls       r0, r0, #4
0011de6a  lsls       r0, r0, #0x14
0011de6c  lsls       r0, r0, #4
0011de6e  lsls       r0, r0, #8
0011de70  lsls       r0, r0, #4
0011de72  lsls       r0, r0, #0xc
0011de74  lsls       r0, r0, #4
0011de76  lsls       r0, r0, #8
0011de78  lsls       r0, r0, #4
0011de7a  lsls       r0, r0, #0x10
0011de7c  lsls       r0, r0, #4
0011de7e  lsls       r0, r0, #8
0011de80  lsls       r0, r0, #4
0011de82  lsls       r0, r0, #0xc
0011de84  lsls       r0, r0, #4
0011de86  lsls       r0, r0, #8
0011de88  lsls       r0, r0, #4
0011de8a  lsls       r0, r0, #0x18
0011de8c  lsls       r0, r0, #4
0011de8e  lsls       r0, r0, #8
0011de90  lsls       r0, r0, #4
0011de92  lsls       r0, r0, #0xc
0011de94  lsls       r0, r0, #4
0011de96  lsls       r0, r0, #8
0011de98  lsls       r0, r0, #4
0011de9a  lsls       r0, r0, #0x10
0011de9c  lsls       r0, r0, #4
0011de9e  lsls       r0, r0, #8
0011dea0  lsls       r0, r0, #4
0011dea2  lsls       r0, r0, #0xc
0011dea4  lsls       r0, r0, #4
0011dea6  lsls       r0, r0, #8
0011dea8  lsls       r0, r0, #4
0011deaa  lsls       r0, r0, #0x14
0011deac  lsls       r0, r0, #4
0011deae  lsls       r0, r0, #8
0011deb0  lsls       r0, r0, #4
0011deb2  lsls       r0, r0, #0xc
0011deb4  lsls       r0, r0, #4
0011deb6  lsls       r0, r0, #8
0011deb8  lsls       r0, r0, #4
0011deba  lsls       r0, r0, #0x10
0011debc  lsls       r0, r0, #4
0011debe  lsls       r0, r0, #8
0011dec0  lsls       r0, r0, #4
0011dec2  lsls       r0, r0, #0xc
0011dec4  lsls       r0, r0, #4
0011dec6  lsls       r0, r0, #8
0011dec8  lsls       r0, r0, #4
0011deca  str        r0, [r0, #0x60]
0011decc  strb       r1, [r4, #0x11]
0011dece  adds       r2, #0x33
0011ded0  cmp        r6, #0x6e
0011ded2  strb       r4, [r4, #9]
0011ded4  lsls       r6, r6, #1
0011ded6  str        r0, [r0, #0x60]
0011ded8  strb       r1, [r4, #0x11]
0011deda  adds       r2, #0x33
0011dedc  cmp        r6, #0x73
0011dede  strb       r4, [r4, #9]
0011dee0  lsls       r6, r6, #1
0011dee2  str        r0, [r0, #0x60]
0011dee4  strb       r1, [r4, #0x11]
0011dee6  adds       r6, #0x31
0011dee8  cmp        r6, #0x6e
0011deea  strb       r4, [r4, #9]
0011deec  lsls       r6, r6, #1
0011deee  str        r0, [r0, #0x60]
0011def0  strb       r1, [r4, #0x11]
0011def2  adds       r6, #0x31
0011def4  cmp        r6, #0x73
0011def6  strb       r4, [r4, #9]
0011def8  lsls       r6, r6, #1
0011defa  str        r0, [r0, #0x50]
0011defc  str        r0, [r7, #0x64]
0011defe  strb       r1, [r4, #0x11]
0011df00  cmp        r6, #0x6e
0011df02  strb       r4, [r4, #9]
0011df04  lsls       r6, r6, #1
0011df06  str        r0, [r0, #0x50]
0011df08  str        r0, [r7, #0x64]
0011df0a  strb       r1, [r4, #0x11]
0011df0c  cmp        r6, #0x73
0011df0e  strb       r4, [r4, #9]
0011df10  lsls       r6, r6, #1
0011df12  movs       r0, r0
