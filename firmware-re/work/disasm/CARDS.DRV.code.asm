; CARDS.DRV  code seg file=0x800..0x13d0 runtime=0x11e200..0x11edd0 mode=arm32 insns=1232 skipped=3
; export=0x11edb0 init=0x8800a4d exit=0x1080004b data=0x203600..0x203608 extra(file off,size)=0x2000,0x2800
0011e200  push       {r4, r5, r6, lr}
0011e202  mov        r4, r0
0011e204  mov        r5, r1
0011e206  mov        r6, r2
0011e208  mov        r3, r6
0011e20a  mov        r2, r5
0011e20c  mov        r1, r4
0011e20e  movs       r0, #0
0011e210  bl         #0x11e8f6
0011e214  pop        {r4, r5, r6, pc}
0011e216  push       {r4, r5, r6, lr}
0011e218  mov        r4, r0
0011e21a  mov        r5, r1
0011e21c  mov        r6, r2
0011e21e  mov        r3, r6
0011e220  mov        r2, r5
0011e222  mov        r1, r4
0011e224  movs       r0, #1
0011e226  bl         #0x11e8f6
0011e22a  pop        {r4, r5, r6, pc}
0011e22c  push       {r4, lr}
0011e22e  mov        r3, r0
0011e230  movs       r0, #0
0011e232  pop        {r4, pc}
0011e234  mov        r3, r0
0011e236  ldr        r0, [pc, #0x14]
0011e238  ldr        r0, [r0]
0011e23a  ldr        r0, [r0]
0011e23c  bx         lr
0011e23e  mov        r3, r0
0011e240  movs       r0, #1
0011e242  bx         lr
0011e244  mov        r3, r0
0011e246  movs       r0, #0
0011e248  bx         lr
0011e24a  movs       r0, r0
0011e24c  adds       r6, #4
0011e24e  movs       r0, r4
0011e250  push       {r4, lr}
0011e252  movs       r0, #0
0011e254  ldr        r2, [pc, #0x168]
0011e256  ldrb       r2, [r2]
0011e258  ldr        r3, [pc, #0x168]
0011e25a  mov.w      r4, #0x10000
0011e25e  mla        r2, r4, r2, r3
0011e262  ldr        r1, [r2, #8]
0011e264  movw       r2, #0x8017
0011e268  ands       r2, r1
0011e26a  cbz        r2, #0x11e296
0011e26c  and        r2, r1, #0x8000
0011e270  cbz        r2, #0x11e276
0011e272  movs       r0, #5
0011e274  b          #0x11e296
0011e276  and        r2, r1, #0x10
0011e27a  cbz        r2, #0x11e280
0011e27c  movs       r0, #4
0011e27e  b          #0x11e296
0011e280  and        r2, r1, #1
0011e284  cbz        r2, #0x11e28a
0011e286  movs       r0, #1
0011e288  b          #0x11e296
0011e28a  and        r2, r1, #4
0011e28e  cbz        r2, #0x11e294
0011e290  movs       r0, #3
0011e292  b          #0x11e296
0011e294  movs       r0, #2
0011e296  pop        {r4, pc}
0011e298  push.w     {r4, r5, r6, r7, r8, lr}
0011e29c  mov        r5, r0
0011e29e  mov        r6, r1
0011e2a0  mov        r4, r2
0011e2a2  movs       r3, #0x2d
0011e2a4  movs       r2, #0
0011e2a6  mov        r1, r2
0011e2a8  mov        r0, r2
0011e2aa  bl         #0x11ed6c
0011e2ae  ldr        r1, [pc, #0x118]
0011e2b0  str        r0, [r1]
0011e2b2  and        r0, r4, #0xf
0011e2b6  cbnz       r0, #0x11e2bc
0011e2b8  orr        r4, r4, #0x20
0011e2bc  and        r0, r4, #0xf
0011e2c0  cmp        r0, #4
0011e2c2  beq        #0x11e2d0
0011e2c4  and        r0, r4, #0xf
0011e2c8  cmp        r0, #6
0011e2ca  beq        #0x11e2d0
0011e2cc  orr        r4, r4, #0x40
0011e2d0  ldr        r0, [pc, #0xf8]
0011e2d2  ldr        r0, [r0]
0011e2d4  ldrb       r0, [r0, #0x10]
0011e2d6  movs       r1, #0x80
0011e2d8  orr.w      r0, r1, r0, lsl #16
0011e2dc  orrs       r4, r0
0011e2de  ldr        r0, [pc, #0xe0]
0011e2e0  ldrb       r0, [r0]
0011e2e2  ldr        r1, [pc, #0xe0]
0011e2e4  mov.w      r2, #0x10000
0011e2e8  mla        r0, r2, r0, r1
0011e2ec  str        r6, [r0, #0x10]
0011e2ee  ldr        r0, [pc, #0xd0]
0011e2f0  ldrb       r0, [r0]
0011e2f2  mla        r0, r2, r0, r1
0011e2f6  str        r5, [r0, #0xc]
0011e2f8  ldr        r0, [pc, #0xc4]
0011e2fa  ldrb       r0, [r0]
0011e2fc  mla        r0, r2, r0, r1
0011e300  str        r4, [r0, #4]
0011e302  b          #0x11e328
0011e304  ldr        r0, [pc, #0xb8]
0011e306  ldrb       r0, [r0]
0011e308  ldr        r1, [pc, #0xb8]
0011e30a  mov.w      r2, #0x10000
0011e30e  mla        r0, r2, r0, r1
0011e312  ldr        r0, [r0, #4]
0011e314  and        r0, r0, #0x80
0011e318  cbnz       r0, #0x11e31c
0011e31a  b          #0x11e32a
0011e31c  ldr        r0, [pc, #0xb0]
0011e31e  ldr        r0, [r0, #0x1c]
0011e320  orr        r0, r0, #1
0011e324  ldr        r1, [pc, #0xa8]
0011e326  str        r0, [r1, #0x1c]
0011e328  b          #0x11e304
0011e32a  nop        
0011e32c  bl         #0x11e250
0011e330  mov        r7, r0
0011e332  movs       r3, #0x2e
0011e334  movs       r2, #0
0011e336  mov        r1, r2
0011e338  ldr        r0, [pc, #0x8c]
0011e33a  ldr        r0, [r0]
0011e33c  bl         #0x11ed6c
0011e340  mov        r0, r7
0011e342  pop.w      {r4, r5, r6, r7, r8, pc}
0011e346  push       {r4, lr}
0011e348  ldr        r0, [pc, #0x80]
0011e34a  ldr        r0, [r0]
0011e34c  ldrh       r0, [r0, #0x18]
0011e34e  lsls       r1, r0, #0x10
0011e350  movs       r2, #1
0011e352  movs       r0, #0xd
0011e354  bl         #0x11e298
0011e358  mov        r4, r0
0011e35a  cbz        r4, #0x11e360
0011e35c  movs       r0, #0xff
0011e35e  pop        {r4, pc}
0011e360  ldr        r0, [pc, #0x5c]
0011e362  ldrb       r0, [r0]
0011e364  ldr        r1, [pc, #0x5c]
0011e366  mov.w      r2, #0x10000
0011e36a  mla        r0, r2, r0, r1
0011e36e  ldr        r0, [r0, #0x14]
0011e370  ubfx       r0, r0, #0x11, #4
0011e374  b          #0x11e35e
0011e376  push       {r4, r5, r6, lr}
0011e378  mov        r6, r0
0011e37a  mov        r5, r1
0011e37c  movs       r4, #0
0011e37e  bl         #0x11e346
0011e382  mov        r4, r0
0011e384  cmp        r4, r5
0011e386  bne        #0x11e38c
0011e388  movs       r0, #0
0011e38a  pop        {r4, r5, r6, pc}
0011e38c  cmp        r4, #0xff
0011e38e  bne        #0x11e394
0011e390  uxtb       r0, r4
0011e392  b          #0x11e38a
0011e394  lsls       r1, r6, #0x10
0011e396  movs       r2, #3
0011e398  movs       r0, #7
0011e39a  bl         #0x11e298
0011e39e  mov        r4, r0
0011e3a0  cbz        r4, #0x11e3ae
0011e3a2  cmp        r4, #4
0011e3a4  bne        #0x11e3aa
0011e3a6  cmp        r5, #3
0011e3a8  beq        #0x11e3ae
0011e3aa  uxtb       r0, r4
0011e3ac  b          #0x11e38a
0011e3ae  bl         #0x11e346
0011e3b2  mov        r4, r0
0011e3b4  cmp        r4, r5
0011e3b6  beq        #0x11e3bc
0011e3b8  uxtb       r0, r4
0011e3ba  b          #0x11e38a
0011e3bc  movs       r0, #0
0011e3be  b          #0x11e38a
0011e3c0  ldrb       r0, [r6, #0x1f]
0011e3c2  movs       r0, r4
0011e3c4  movs       r0, r0
0011e3c6  stm        r0!, {r1, r2, r4}
0011e3c8  adds       r6, #0
0011e3ca  movs       r0, r4
0011e3cc  adds       r6, #4
0011e3ce  movs       r0, r4
0011e3d0  movs       r0, r0
0011e3d2  stm        r0!, {r0, r1}
0011e3d4  push       {r4, r5, r6, lr}
0011e3d6  mov        r4, r0
0011e3d8  ldr        r1, [pc, #0x3e4]
0011e3da  add.w      r1, r1, r4, lsl #8
0011e3de  adds       r0, r1, #4
0011e3e0  bl         #0x11e86e
0011e3e4  bic        r5, r0, #1
0011e3e8  ldr        r0, [pc, #0x3d4]
0011e3ea  add.w      r0, r0, r4, lsl #8
0011e3ee  adds       r1, r0, #4
0011e3f0  mov        r0, r5
0011e3f2  bl         #0x11e86a
0011e3f6  pop        {r4, r5, r6, pc}
0011e3f8  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011e3fc  mov        r8, r0
0011e3fe  mov        r7, r1
0011e400  mov        sb, r2
0011e402  mov        sl, r3
0011e404  movs       r0, #0
0011e406  str        r0, [sp]
0011e408  movs       r4, #4
0011e40a  mov        r5, r7
0011e40c  mov        r6, sb
0011e40e  and        r0, r5, #3
0011e412  cbnz       r0, #0x11e41a
0011e414  and        r0, r6, #3
0011e418  cbz        r0, #0x11e42a
0011e41a  movs       r3, #0xb
0011e41c  movs       r2, #0
0011e41e  mov        r1, r2
0011e420  adr        r0, #0x3a0
0011e422  bl         #0x11ed82
0011e426  nop        
0011e428  b          #0x11e428
0011e42a  cmp.w      r5, #0x200000
0011e42e  blo        #0x11e43c
0011e430  cmp.w      r5, #0x208000
0011e434  bhs        #0x11e43c
0011e436  add.w      r5, r5, #0xfe00000
0011e43a  b          #0x11e466
0011e43c  cmp.w      r5, #0x300000
0011e440  blo        #0x11e452
0011e442  cmp.w      r5, #0x308000
0011e446  bhs        #0x11e452
0011e448  sub.w      r0, r5, #0x300000
0011e44c  add.w      r5, r0, #0x18000000
0011e450  b          #0x11e466
0011e452  cmp.w      r5, #0x308000
0011e456  blo        #0x11e466
0011e458  cmp.w      r5, #0x20000000
0011e45c  bhi        #0x11e466
0011e45e  ubfx       r0, r5, #0, #0x11
0011e462  add.w      r5, r0, #0x100000
0011e466  cmp.w      r6, #0x200000
0011e46a  blo        #0x11e478
0011e46c  cmp.w      r6, #0x208000
0011e470  bhs        #0x11e478
0011e472  add.w      r6, r6, #0xfe00000
0011e476  b          #0x11e4a2
0011e478  cmp.w      r6, #0x300000
0011e47c  blo        #0x11e48e
0011e47e  cmp.w      r6, #0x308000
0011e482  bhs        #0x11e48e
0011e484  sub.w      r0, r6, #0x300000
0011e488  add.w      r6, r0, #0x18000000
0011e48c  b          #0x11e4a2
0011e48e  cmp.w      r6, #0x308000
0011e492  blo        #0x11e4a2
0011e494  cmp.w      r6, #0x20000000
0011e498  bhi        #0x11e4a2
0011e49a  ubfx       r0, r6, #0, #0x11
0011e49e  add.w      r6, r0, #0x100000
0011e4a2  mov        r0, r4
0011e4a4  bl         #0x11e3d4
0011e4a8  nop        
0011e4aa  movs       r1, #1
0011e4ac  lsl.w      r0, r1, r4
0011e4b0  ldr        r1, [pc, #0x31c]
0011e4b2  bl         #0x11e86a
0011e4b6  nop        
0011e4b8  nop        
0011e4ba  add.w      r1, r4, #0x10
0011e4be  movs       r2, #1
0011e4c0  lsl.w      r0, r2, r1
0011e4c4  ldr        r1, [pc, #0x308]
0011e4c6  bl         #0x11e86a
0011e4ca  nop        
0011e4cc  nop        
0011e4ce  ldr        r0, [pc, #0x300]
0011e4d0  adds       r0, r0, #4
0011e4d2  bl         #0x11e86e
0011e4d6  movs       r1, #1
0011e4d8  lsls       r1, r4
0011e4da  bic.w      fp, r0, r1
0011e4de  ldr        r1, [pc, #0x2f0]
0011e4e0  adds       r1, r1, #4
0011e4e2  mov        r0, fp
0011e4e4  bl         #0x11e86a
0011e4e8  nop        
0011e4ea  nop        
0011e4ec  ldr        r0, [pc, #0x2e0]
0011e4ee  adds       r0, r0, #4
0011e4f0  bl         #0x11e86e
0011e4f4  add.w      r1, r4, #0x10
0011e4f8  movs       r2, #1
0011e4fa  lsls       r2, r1
0011e4fc  bic.w      fp, r0, r2
0011e500  ldr        r1, [pc, #0x2cc]
0011e502  adds       r1, r1, #4
0011e504  mov        r0, fp
0011e506  bl         #0x11e86a
0011e50a  nop        
0011e50c  cmp.w      r8, #0
0011e510  beq        #0x11e520
0011e512  cmp.w      r8, #1
0011e516  beq        #0x11e548
0011e518  cmp.w      r8, #2
0011e51c  bne        #0x11e596
0011e51e  b          #0x11e574
0011e520  ldr        r0, [pc, #0x2b0]
0011e522  ldrb       r0, [r0]
0011e524  add.w      r1, r0, #0x85
0011e528  mov        r0, r4
0011e52a  bl         #0x11e874
0011e52e  mov        r1, r5
0011e530  mov        r0, r4
0011e532  bl         #0x11e888
0011e536  mov        r1, r6
0011e538  mov        r0, r4
0011e53a  bl         #0x11e8a0
0011e53e  mov        r1, sl
0011e540  mov        r0, r4
0011e542  bl         #0x11e8b8
0011e546  b          #0x11e59c
0011e548  ldr        r0, [pc, #0x288]
0011e54a  ldrb       r0, [r0]
0011e54c  adds       r0, #0x85
0011e54e  movs       r2, #0
0011e550  orr.w      r1, r2, r0, lsl #8
0011e554  mov        r0, r4
0011e556  bl         #0x11e874
0011e55a  mov        r1, r5
0011e55c  mov        r0, r4
0011e55e  bl         #0x11e888
0011e562  mov        r1, r6
0011e564  mov        r0, r4
0011e566  bl         #0x11e8a0
0011e56a  mov        r1, sl
0011e56c  mov        r0, r4
0011e56e  bl         #0x11e8b8
0011e572  b          #0x11e59c
0011e574  movs       r1, #0
0011e576  mov        r0, r4
0011e578  bl         #0x11e874
0011e57c  mov        r1, r5
0011e57e  mov        r0, r4
0011e580  bl         #0x11e888
0011e584  mov        r1, r6
0011e586  mov        r0, r4
0011e588  bl         #0x11e8a0
0011e58c  mov        r1, sl
0011e58e  mov        r0, r4
0011e590  bl         #0x11e8b8
0011e594  b          #0x11e59c
0011e596  movs       r0, #0xb
0011e598  str        r0, [sp]
0011e59a  nop        
0011e59c  nop        
0011e59e  ldr        r0, [sp]
0011e5a0  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011e5a4  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011e5a8  mov        sb, r0
0011e5aa  mov        r6, r1
0011e5ac  mov        sl, r2
0011e5ae  mov        r8, r3
0011e5b0  ldr.w      fp, [sp, #0x30]
0011e5b4  movs       r3, #0x2d
0011e5b6  movs       r2, #0
0011e5b8  mov        r1, r2
0011e5ba  mov        r0, r2
0011e5bc  bl         #0x11ed6c
0011e5c0  ldr        r1, [pc, #0x214]
0011e5c2  str        r0, [r1]
0011e5c4  ldr        r0, [pc, #0x20c]
0011e5c6  ldrb       r0, [r0]
0011e5c8  ldr        r1, [pc, #0x210]
0011e5ca  add.w      r0, r1, r0, lsl #16
0011e5ce  ldr        r0, [r0]
0011e5d0  orr        r0, r0, #0x40
0011e5d4  ldr        r1, [pc, #0x1fc]
0011e5d6  ldrb       r1, [r1]
0011e5d8  ldr        r2, [pc, #0x200]
0011e5da  add.w      r1, r2, r1, lsl #16
0011e5de  str        r0, [r1]
0011e5e0  mul        r0, r8, fp
0011e5e4  str        r0, [sp, #4]
0011e5e6  cmp.w      sb, #0
0011e5ea  bne        #0x11e612
0011e5ec  ldr        r0, [pc, #0x1e4]
0011e5ee  ldrb       r0, [r0]
0011e5f0  mov.w      r3, #0x10000
0011e5f4  mla        r0, r3, r0, r2
0011e5f8  add.w      r1, r0, #0x28
0011e5fc  movs       r0, #0
0011e5fe  ldr        r3, [sp, #4]
0011e600  ldr        r2, [sp, #0x34]
0011e602  bl         #0x11e3f8
0011e606  cmp        r6, #0xff
0011e608  beq        #0x11e60e
0011e60a  movs       r4, #4
0011e60c  b          #0x11e638
0011e60e  movs       r4, #6
0011e610  b          #0x11e638
0011e612  ldr        r0, [pc, #0x1c0]
0011e614  ldrb       r0, [r0]
0011e616  ldr        r1, [pc, #0x1c4]
0011e618  mov.w      r3, #0x10000
0011e61c  mla        r0, r3, r0, r1
0011e620  add.w      r2, r0, #0x28
0011e624  movs       r0, #1
0011e626  ldr        r3, [sp, #4]
0011e628  ldr        r1, [sp, #0x34]
0011e62a  bl         #0x11e3f8
0011e62e  cmp        r6, #0xff
0011e630  beq        #0x11e636
0011e632  movs       r4, #5
0011e634  b          #0x11e638
0011e636  movs       r4, #7
0011e638  ldr        r0, [pc, #0x1a4]
0011e63a  ldr        r0, [r0]
0011e63c  ldrb       r0, [r0, #0x10]
0011e63e  mov.w      r1, #-0x80000000
0011e642  orr.w      r0, r1, r0, lsl #16
0011e646  orr        r0, r0, #0x3f000000
0011e64a  orrs       r4, r0
0011e64c  ldr        r0, [pc, #0x184]
0011e64e  ldrb       r0, [r0]
0011e650  ldr        r1, [pc, #0x188]
0011e652  mov.w      r2, #0x10000
0011e656  mla        r0, r2, r0, r1
0011e65a  str.w      r8, [r0, #0x30]
0011e65e  ldr        r0, [pc, #0x174]
0011e660  ldrb       r0, [r0]
0011e662  mla        r0, r2, r0, r1
0011e666  str.w      fp, [r0, #0x2c]
0011e66a  ldr        r0, [pc, #0x168]
0011e66c  ldrb       r0, [r0]
0011e66e  mla        r0, r2, r0, r1
0011e672  str.w      sl, [r0, #0x10]
0011e676  ldr        r0, [pc, #0x15c]
0011e678  ldrb       r0, [r0]
0011e67a  mla        r0, r2, r0, r1
0011e67e  str        r6, [r0, #0xc]
0011e680  ldr        r0, [pc, #0x150]
0011e682  ldrb       r0, [r0]
0011e684  mla        r0, r2, r0, r1
0011e688  str        r4, [r0, #4]
0011e68a  movs       r5, #4
0011e68c  ldr        r1, [pc, #0x130]
0011e68e  add.w      r1, r1, r5, lsl #8
0011e692  adds       r0, r1, #4
0011e694  bl         #0x11e86e
0011e698  orr        r0, r0, #1
0011e69c  str        r0, [sp]
0011e69e  ldr        r0, [pc, #0x120]
0011e6a0  add.w      r0, r0, r5, lsl #8
0011e6a4  adds       r1, r0, #4
0011e6a6  ldr        r0, [sp]
0011e6a8  bl         #0x11e86a
0011e6ac  nop        
0011e6ae  ldr        r0, [pc, #0x124]
0011e6b0  ldrb       r0, [r0]
0011e6b2  ldr        r1, [pc, #0x128]
0011e6b4  lsls       r2, r5, #0xe
0011e6b6  mla        r0, r2, r0, r1
0011e6ba  ldr        r0, [r0, #4]
0011e6bc  orr        r0, r0, #0x80
0011e6c0  ldr        r1, [pc, #0x110]
0011e6c2  ldrb       r1, [r1]
0011e6c4  ldr        r2, [pc, #0x114]
0011e6c6  lsls       r3, r5, #0xe
0011e6c8  mla        r1, r3, r1, r2
0011e6cc  str        r0, [r1, #4]
0011e6ce  b          #0x11e794
0011e6d0  ldr        r0, [pc, #0x100]
0011e6d2  ldrb       r0, [r0]
0011e6d4  ldr        r1, [pc, #0x104]
0011e6d6  mov.w      r2, #0x10000
0011e6da  mla        r0, r2, r0, r1
0011e6de  ldr        r0, [r0, #4]
0011e6e0  and        r0, r0, #0x80
0011e6e4  cbnz       r0, #0x11e71e
0011e6e6  ldr        r0, [pc, #0xec]
0011e6e8  ldrb       r0, [r0]
0011e6ea  mla        r0, r2, r0, r1
0011e6ee  ldr        r0, [r0, #8]
0011e6f0  movw       r1, #0x8017
0011e6f4  ands       r0, r1
0011e6f6  cbz        r0, #0x11e700
0011e6f8  movs       r0, #4
0011e6fa  bl         #0x11e3d4
0011e6fe  b          #0x11e796
0011e700  nop        
0011e702  movs       r5, #4
0011e704  ldr        r1, [pc, #0xb8]
0011e706  add.w      r1, r1, r5, lsl #8
0011e70a  adds       r0, r1, #4
0011e70c  bl         #0x11e86e
0011e710  and        r0, r0, #1
0011e714  eor        r0, r0, #1
0011e718  cmp        r0, #0
0011e71a  beq        #0x11e702
0011e71c  b          #0x11e796
0011e71e  ldr        r0, [pc, #0xc0]
0011e720  ldr        r0, [r0]
0011e722  ldr        r0, [r0, #0x28]
0011e724  ldrb       r0, [r0]
0011e726  cbnz       r0, #0x11e786
0011e728  ldr        r0, [pc, #0xa8]
0011e72a  ldrb       r0, [r0]
0011e72c  ldr        r1, [pc, #0xac]
0011e72e  mov.w      r2, #0x10000
0011e732  mla        r0, r2, r0, r1
0011e736  ldr        r0, [r0, #4]
0011e738  bic        r0, r0, #0x80
0011e73c  ldr        r1, [pc, #0x94]
0011e73e  ldrb       r1, [r1]
0011e740  ldr        r2, [pc, #0x98]
0011e742  mov.w      r3, #0x10000
0011e746  mla        r1, r3, r1, r2
0011e74a  str        r0, [r1, #4]
0011e74c  ldr        r0, [pc, #0x84]
0011e74e  ldrb       r0, [r0]
0011e750  mla        r0, r3, r0, r2
0011e754  ldr        r1, [r0, #4]
0011e756  movs       r3, #0xb
0011e758  movs       r2, #2
0011e75a  adr        r0, #0x88
0011e75c  bl         #0x11ed82
0011e760  nop        
0011e762  ldr        r0, [pc, #0x70]
0011e764  ldrb       r0, [r0]
0011e766  ldr        r1, [pc, #0x74]
0011e768  mov.w      r2, #0x10000
0011e76c  mla        r0, r2, r0, r1
0011e770  ldr        r0, [r0, #4]
0011e772  and        r0, r0, #0x80
0011e776  cmp        r0, #0
0011e778  bne        #0x11e762
0011e77a  movs       r0, #4
0011e77c  bl         #0x11e3d4
0011e780  movs       r0, #7
0011e782  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011e786  b          #0x11e788
0011e788  ldr        r0, [pc, #0x64]
0011e78a  ldr        r0, [r0, #0x1c]
0011e78c  orr        r0, r0, #1
0011e790  ldr        r1, [pc, #0x5c]
0011e792  str        r0, [r1, #0x1c]
0011e794  b          #0x11e6d0
0011e796  nop        
0011e798  bl         #0x11e250
0011e79c  mov        r7, r0
0011e79e  movs       r3, #0x2e
0011e7a0  movs       r2, #0
0011e7a2  mov        r1, r2
0011e7a4  ldr        r0, [pc, #0x30]
0011e7a6  ldr        r0, [r0]
0011e7a8  bl         #0x11ed6c
0011e7ac  cbz        r7, #0x11e7ba
0011e7ae  movs       r3, #0xb
0011e7b0  movs       r2, #2
0011e7b2  mov        r1, r7
0011e7b4  adr        r0, #0x3c
0011e7b6  bl         #0x11ed82
0011e7ba  mov        r0, r7
0011e7bc  b          #0x11e782
0011e7be  movs       r0, r0
0011e7c0  lsls       r0, r0, #4
0011e7c2  stm        r0!, {r0, r1, r2}
0011e7c4  str        r3, [r4, #0x14]
0011e7c6  str        r2, [r6, #0x44]
0011e7c8  str        r0, [r4, #0x50]
0011e7ca  strb       r2, [r6, #9]
0011e7cc  lsrs       r1, r4, #8
0011e7ce  movs       r0, r0
0011e7d0  movs       r0, r0
0011e7d2  stm        r0!, {r0, r1, r2}
0011e7d4  ldrb       r0, [r6, #0x1f]
0011e7d6  movs       r0, r4
0011e7d8  adds       r6, #0
0011e7da  movs       r0, r4
0011e7dc  movs       r0, r0
0011e7de  stm        r0!, {r1, r2, r4}
0011e7e0  adds       r6, #4
0011e7e2  movs       r0, r4
0011e7e4  ldr        r0, [r6, #0x44]
0011e7e6  str        r5, [r6, #0x74]
0011e7e8  strb       r7, [r5, #0x15]
0011e7ea  subs       r2, #0x74
0011e7ec  movs       r0, r0
0011e7ee  movs       r0, r0
0011e7f0  movs       r0, r0
0011e7f2  stm        r0!, {r0, r1}
0011e7f4  strb       r2, [r6, #0x1d]
0011e7f6  str        r7, [r3, #0x54]
0011e7f8  strb       r2, [r6, #9]
0011e7fa  movs       r2, r7
0011e7fc  push       {r4, lr}
0011e7fe  ldr        r3, [pc, #0xd0]
0011e800  ldr        r3, [r3]
0011e802  and        r0, r3, #0x3f
0011e806  ldr        r3, [pc, #0xcc]
0011e808  ldr        r3, [r3]
0011e80a  ldr        r3, [r3, #0x28]
0011e80c  ldrb       r3, [r3]
0011e80e  and        r3, r3, #3
0011e812  cmp        r3, #1
0011e814  bne        #0x11e85a
0011e816  ldr        r3, [pc, #0xbc]
0011e818  ldr        r3, [r3]
0011e81a  ldr        r3, [r3, #0x28]
0011e81c  ldrb       r3, [r3]
0011e81e  and        r3, r3, #0x10
0011e822  cbz        r3, #0x11e85a
0011e824  ldr        r3, [pc, #0xa8]
0011e826  ldr        r3, [r3]
0011e828  and        r3, r3, #0x80
0011e82c  cbz        r3, #0x11e85a
0011e82e  cmp        r0, #4
0011e830  ble        #0x11e85a
0011e832  mov.w      r1, #0x200
0011e836  ble        #0x11e85c
0011e838  mov        r3, r0
0011e83a  asrs       r4, r0, #0x1f
0011e83c  add.w      r4, r0, r4, lsr #30
0011e840  ubfx       r2, r4, #2, #8
0011e844  asrs       r4, r0, #0x1f
0011e846  add.w      r4, r0, r4, lsr #30
0011e84a  asrs       r4, r4, #2
0011e84c  sub.w      r4, r0, r4, lsl #2
0011e850  cbnz       r4, #0x11e856
0011e852  subs       r3, r2, #1
0011e854  uxtb       r2, r3
0011e856  orrs       r1, r2
0011e858  b          #0x11e85c
0011e85a  movs       r1, #0
0011e85c  ldr        r3, [pc, #0x78]
0011e85e  ldrb       r3, [r3]
0011e860  ldr        r4, [pc, #0x78]
0011e862  add.w      r3, r4, r3, lsl #2
0011e866  str        r1, [r3, #0x14]
0011e868  pop        {r4, pc}
0011e86a  str        r0, [r1]
0011e86c  bx         lr
0011e86e  mov        r1, r0
0011e870  ldr        r0, [r1]
0011e872  bx         lr
0011e874  push       {r4, r5, r6, lr}
0011e876  mov        r4, r0
0011e878  mov        r5, r1
0011e87a  ldr        r0, [pc, #0x64]
0011e87c  add.w      r1, r0, r4, lsl #8
0011e880  mov        r0, r5
0011e882  bl         #0x11e86a
0011e886  pop        {r4, r5, r6, pc}
0011e888  push       {r4, r5, r6, lr}
0011e88a  mov        r4, r0
0011e88c  mov        r5, r1
0011e88e  ldr        r0, [pc, #0x50]
0011e890  add.w      r0, r0, r4, lsl #8
0011e894  add.w      r1, r0, #8
0011e898  mov        r0, r5
0011e89a  bl         #0x11e86a
0011e89e  pop        {r4, r5, r6, pc}
0011e8a0  push       {r4, r5, r6, lr}
0011e8a2  mov        r4, r0
0011e8a4  mov        r5, r1
0011e8a6  ldr        r0, [pc, #0x38]
0011e8a8  add.w      r0, r0, r4, lsl #8
0011e8ac  add.w      r1, r0, #0x10
0011e8b0  mov        r0, r5
0011e8b2  bl         #0x11e86a
0011e8b6  pop        {r4, r5, r6, pc}
0011e8b8  push       {r4, r5, r6, lr}
0011e8ba  mov        r4, r0
0011e8bc  mov        r5, r1
0011e8be  ldr        r0, [pc, #0x20]
0011e8c0  add.w      r0, r0, r4, lsl #8
0011e8c4  add.w      r1, r0, #0x18
0011e8c8  mov        r0, r5
0011e8ca  bl         #0x11e86a
0011e8ce  pop        {r4, r5, r6, pc}
0011e8d0  lsls       r0, r2, #4
0011e8d2  .data      ; 00c0
0011e8d4  adds       r6, #4
0011e8d6  movs       r0, r4
0011e8d8  ldrb       r0, [r6, #0x1f]
0011e8da  movs       r0, r4
0011e8dc  asrs       r0, r0, #0x20
0011e8de  .data      ; 00c0
0011e8e0  lsls       r0, r0, #4
0011e8e2  stm        r0!, {r0, r1, r2}
0011e8e4  push       {r4, lr}
0011e8e6  mov        r3, r0
0011e8e8  movs       r0, #1
0011e8ea  ldr        r4, [pc, #0x158]
0011e8ec  ldr        r4, [r4]
0011e8ee  strb.w     r0, [r4, #0x2c]
0011e8f2  movs       r0, #0
0011e8f4  pop        {r4, pc}
0011e8f6  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr}
0011e8fa  mov        r5, r0
0011e8fc  mov        r4, r1
0011e8fe  mov        sb, r2
0011e900  mov        r6, r3
0011e902  mov.w      r8, #0
0011e906  ldr        r0, [pc, #0x13c]
0011e908  ldr        r0, [r0]
0011e90a  ldr        r0, [r0, #0x28]
0011e90c  ldrb       r0, [r0]
0011e90e  cbnz       r0, #0x11e916
0011e910  movs       r0, #7
0011e912  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, pc}
0011e916  ldr        r0, [pc, #0x12c]
0011e918  ldr        r0, [r0]
0011e91a  ldr        r0, [r0]
0011e91c  cmp        r0, r4
0011e91e  bhi        #0x11e924
0011e920  movs       r0, #8
0011e922  b          #0x11e912
0011e924  adds       r0, r4, r6
0011e926  ldr        r1, [pc, #0x11c]
0011e928  ldr        r1, [r1]
0011e92a  ldr        r1, [r1]
0011e92c  cmp        r0, r1
0011e92e  bls        #0x11e960
0011e930  movs       r3, #0xb
0011e932  movs       r2, #2
0011e934  mov        r1, r4
0011e936  adr        r0, #0x110
0011e938  bl         #0x11ed82
0011e93c  ldr        r0, [pc, #0x104]
0011e93e  ldr        r0, [r0]
0011e940  movs       r3, #0xb
0011e942  movs       r2, #2
0011e944  ldr        r1, [r0]
0011e946  adr        r0, #0x108
0011e948  bl         #0x11ed82
0011e94c  movs       r3, #0xb
0011e94e  movs       r2, #2
0011e950  mov        r1, r6
0011e952  adr        r0, #0x104
0011e954  bl         #0x11ed82
0011e958  ldr        r0, [pc, #0xe8]
0011e95a  ldr        r0, [r0]
0011e95c  ldr        r0, [r0]
0011e95e  subs       r6, r0, r4
0011e960  cbnz       r6, #0x11e966
0011e962  movs       r0, #0
0011e964  b          #0x11e912
0011e966  bl         #0x11e7fc
0011e96a  nop        
0011e96c  ldr        r0, [pc, #0xd4]
0011e96e  ldr        r0, [r0]
0011e970  ldrb.w     r0, [r0, #0x2c]
0011e974  cmp        r0, #1
0011e976  bne        #0x11e9ba
0011e978  ldr        r1, [pc, #0xc8]
0011e97a  ldr        r1, [r1]
0011e97c  ldrh       r0, [r1, #0x18]
0011e97e  movs       r1, #4
0011e980  bl         #0x11e376
0011e984  mov        r8, r0
0011e986  cmp.w      r8, #0
0011e98a  beq        #0x11e98e
0011e98c  b          #0x11ea00
0011e98e  ldr        r0, [pc, #0xb4]
0011e990  ldr        r0, [r0]
0011e992  ldr        r0, [r0, #0x28]
0011e994  ldrb       r0, [r0]
0011e996  and        r0, r0, #0x80
0011e99a  cbnz       r0, #0x11e99e
0011e99c  lsls       r4, r4, #9
0011e99e  cbnz       r5, #0x11e9a4
0011e9a0  movs       r7, #0x12
0011e9a2  b          #0x11e9a6
0011e9a4  movs       r7, #0x19
0011e9a6  movs       r0, #2
0011e9a8  ldr        r1, [pc, #0x98]
0011e9aa  ldr        r1, [r1]
0011e9ac  strb.w     r0, [r1, #0x2c]
0011e9b0  ldr        r1, [pc, #0x90]
0011e9b2  ldr        r1, [r1]
0011e9b4  strb.w     r5, [r1, #0x2d]
0011e9b8  b          #0x11e9e0
0011e9ba  ldr        r0, [pc, #0x88]
0011e9bc  ldr        r0, [r0]
0011e9be  ldrb.w     r0, [r0, #0x2c]
0011e9c2  cmp        r0, #2
0011e9c4  bne        #0x11e9da
0011e9c6  movs       r7, #0xff
0011e9c8  ldr        r0, [pc, #0x78]
0011e9ca  ldr        r0, [r0]
0011e9cc  ldrb.w     r0, [r0, #0x2d]
0011e9d0  cmp        r0, r5
0011e9d2  beq        #0x11e9e0
0011e9d4  mov.w      r8, #0xb
0011e9d8  b          #0x11ea00
0011e9da  mov.w      r8, #0xb
0011e9de  b          #0x11ea00
0011e9e0  mov.w      r0, #0x200
0011e9e4  mov        r3, r6
0011e9e6  mov        r2, r4
0011e9e8  mov        r1, r7
0011e9ea  strd       r0, sb, [sp]
0011e9ee  mov        r0, r5
0011e9f0  bl         #0x11e5a4
0011e9f4  mov        r8, r0
0011e9f6  cmp.w      r8, #0
0011e9fa  beq        #0x11e9fe
0011e9fc  b          #0x11ea00
0011e9fe  nop        
0011ea00  nop        
0011ea02  mov        r0, r8
0011ea04  b          #0x11e912
0011ea06  push.w     {r4, r5, r6, r7, r8, lr}
0011ea0a  mov        r5, r0
0011ea0c  mov        r6, r1
0011ea0e  mov        r7, r2
0011ea10  movs       r4, #0
0011ea12  nop        
0011ea14  movs       r2, #3
0011ea16  movs       r1, #0
0011ea18  movs       r0, #0xc
0011ea1a  bl         #0x11e298
0011ea1e  mov        r4, r0
0011ea20  cbz        r4, #0x11ea24
0011ea22  b          #0x11ea30
0011ea24  movs       r1, #3
0011ea26  movs       r0, #0
0011ea28  bl         #0x11e376
0011ea2c  mov        r4, r0
0011ea2e  nop        
0011ea30  nop        
0011ea32  movs       r0, #0
0011ea34  ldr        r1, [pc, #0xc]
0011ea36  ldr        r1, [r1]
0011ea38  strb.w     r0, [r1, #0x2c]
0011ea3c  mov        r0, r4
0011ea3e  pop.w      {r4, r5, r6, r7, r8, pc}
0011ea42  movs       r0, r0
0011ea44  adds       r6, #4
0011ea46  movs       r0, r4
0011ea48  str        r4, [r5, #0x24]
0011ea4a  subs       r2, #0x61
0011ea4c  movs       r0, r0
0011ea4e  movs       r0, r0
0011ea50  str        r3, [r4, #0x14]
0011ea52  subs       r2, #0x70
0011ea54  movs       r0, r0
0011ea56  movs       r0, r0
0011ea58  strb       r6, [r5, #0x15]
0011ea5a  subs       r2, #0x6d
0011ea5c  movs       r0, r0
0011ea5e  movs       r0, r0
0011ea60  push       {r4, lr}
0011ea62  mov        r4, r0
0011ea64  movs       r2, #1
0011ea66  mov        r1, r4
0011ea68  movs       r0, #0x10
0011ea6a  bl         #0x11e298
0011ea6e  pop        {r4, pc}
0011ea70  push.w     {r2, r3, r4, r5, r6, r7, r8, lr}
0011ea74  mov        r6, r0
0011ea76  mov        r7, r1
0011ea78  mov        r5, r2
0011ea7a  mov.w      r8, #0
0011ea7e  ldr        r0, [pc, #0xec]
0011ea80  ldr        r0, [r0]
0011ea82  ldr        r4, [r0, #0xc]
0011ea84  strb       r6, [r4]
0011ea86  strb       r5, [r4, #1]
0011ea88  movs       r3, #0
0011ea8a  mov        r2, r5
0011ea8c  mov        r1, r7
0011ea8e  adds       r0, r4, #2
0011ea90  bl         #0x11ed82
0011ea94  ldrb       r1, [r4]
0011ea96  movs       r3, #0xb
0011ea98  movs       r2, #2
0011ea9a  adr        r0, #0xd4
0011ea9c  bl         #0x11ed82
0011eaa0  adds       r0, r5, #2
0011eaa2  bl         #0x11ea60
0011eaa6  adds       r0, r5, #2
0011eaa8  movs       r3, #1
0011eaaa  movs       r2, #0
0011eaac  movs       r1, #0x2a
0011eaae  strd       r0, r4, [sp]
0011eab2  mov        r0, r3
0011eab4  bl         #0x11e5a4
0011eab8  mov        r8, r0
0011eaba  mov.w      r0, #0x200
0011eabe  bl         #0x11ea60
0011eac2  mov        r0, r8
0011eac4  pop.w      {r2, r3, r4, r5, r6, r7, r8, pc}
0011eac8  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
0011eacc  mov        r4, r0
0011eace  adr        r0, #0xa8
0011ead0  ldr        r0, [r0]
0011ead2  str        r0, [sp]
0011ead4  ldr        r0, [pc, #0xa4]
0011ead6  ldrb       r0, [r0]
0011ead8  ldr        r1, [pc, #0xa4]
0011eada  mov.w      r2, #0x10000
0011eade  mla        r0, r2, r0, r1
0011eae2  ldr        r0, [r0, #0x18]
0011eae4  and        r7, r0, #2
0011eae8  and        r6, r4, #3
0011eaec  ldrb.w     r5, [sp, r6]
0011eaf0  mov.w      r8, #0
0011eaf4  ldr        r0, [pc, #0x74]
0011eaf6  ldr        r0, [r0]
0011eaf8  ldr        r0, [r0, #0x14]
0011eafa  ldrb       r1, [r0]
0011eafc  movs       r3, #0xb
0011eafe  movs       r2, #2
0011eb00  adr        r0, #0x80
0011eb02  bl         #0x11ed82
0011eb06  nop        
0011eb08  cbnz       r6, #0x11eb0c
0011eb0a  b          #0x11eb62
0011eb0c  cbz        r7, #0x11eb28
0011eb0e  ldr        r0, [pc, #0x5c]
0011eb10  ldr        r0, [r0]
0011eb12  ldr        r0, [r0, #0x28]
0011eb14  ldrb       r0, [r0]
0011eb16  orr        r0, r0, #0x40
0011eb1a  ldr        r1, [pc, #0x50]
0011eb1c  ldr        r1, [r1]
0011eb1e  ldr        r1, [r1, #0x28]
0011eb20  strb       r0, [r1]
0011eb22  cmp        r5, #5
0011eb24  bne        #0x11eb38
0011eb26  b          #0x11eb62
0011eb28  cmp        r5, #5
0011eb2a  beq        #0x11eb38
0011eb2c  and        r0, r4, #4
0011eb30  cbz        r0, #0x11eb36
0011eb32  mov.w      r8, #-1
0011eb36  b          #0x11eb62
0011eb38  movs       r2, #8
0011eb3a  adr        r1, #0x50
0011eb3c  mov        r0, r5
0011eb3e  bl         #0x11ea70
0011eb42  bl         #0x11e346
0011eb46  ldr        r0, [pc, #0x34]
0011eb48  ldrb       r0, [r0]
0011eb4a  ldr        r2, [pc, #0x34]
0011eb4c  mov.w      r3, #0x10000
0011eb50  mla        r0, r3, r0, r2
0011eb54  ldr        r1, [r0, #0x18]
0011eb56  movs       r3, #0xb
0011eb58  movs       r2, #2
0011eb5a  adr        r0, #0x3c
0011eb5c  bl         #0x11ed82
0011eb60  nop        
0011eb62  nop        
0011eb64  mov        r0, r8
0011eb66  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
0011eb6a  movs       r0, r0
0011eb6c  adds       r6, #4
0011eb6e  movs       r0, r4
0011eb70  str        r4, [r4, #0x14]
0011eb72  str        r4, [r6, #0x14]
0011eb74  movs       r2, r7
0011eb76  movs       r0, r0
0011eb78  lsls       r0, r0, #8
0011eb7a  movs       r5, r0
0011eb7c  ldrb       r0, [r6, #0x1f]
0011eb7e  movs       r0, r4
0011eb80  movs       r0, r0
0011eb82  stm        r0!, {r1, r2, r4}
0011eb84  str        r0, [r6, #0x14]
0011eb86  str        r2, [r6, #0x14]
0011eb88  movs       r2, r7
0011eb8a  movs       r0, r0
0011eb8c  ldr        r3, [r0, #4]
0011eb8e  ldr        r1, [r4, #0x64]
0011eb90  ldr        r7, [r4, #4]
0011eb92  str        r5, [r6, #0x14]
0011eb94  movs       r0, r0
0011eb96  movs       r0, r0
0011eb98  strb       r2, [r6, #0xd]
0011eb9a  adds       r1, #0x70
0011eb9c  movs       r2, r7
0011eb9e  movs       r0, r0
0011eba0  push.w     {r4, r5, r6, r7, r8, lr}
0011eba4  mov        r4, r0
0011eba6  mov        r6, r1
0011eba8  mov        r7, r2
0011ebaa  movs       r5, #0
0011ebac  b          #0x11ebc6
0011ebae  ldr        r0, [pc, #0xb8]
0011ebb0  ldrb       r0, [r0]
0011ebb2  ldr        r1, [pc, #0xb8]
0011ebb4  mov.w      r2, #0x10000
0011ebb8  mla        r0, r2, r0, r1
0011ebbc  ldr        r0, [r0, #4]
0011ebbe  and        r0, r0, #0x80
0011ebc2  cbnz       r0, #0x11ebc6
0011ebc4  b          #0x11ebc8
0011ebc6  b          #0x11ebae
0011ebc8  nop        
0011ebca  ldr        r0, [pc, #0x9c]
0011ebcc  ldrb       r0, [r0]
0011ebce  ldr        r1, [pc, #0xa0]
0011ebd0  add.w      r0, r1, r0, lsl #2
0011ebd4  ldr        r0, [r0, #0x14]
0011ebd6  ldr        r1, [pc, #0x9c]
0011ebd8  ldr        r1, [r1]
0011ebda  str        r0, [r1, #0x1c]
0011ebdc  ldr        r0, [pc, #0x88]
0011ebde  ldrb       r0, [r0]
0011ebe0  ldr        r1, [pc, #0x88]
0011ebe2  add.w      r0, r1, r0, lsl #16
0011ebe6  ldr        r0, [r0]
0011ebe8  ldr        r1, [pc, #0x88]
0011ebea  ldr        r1, [r1]
0011ebec  str        r0, [r1, #0x20]
0011ebee  ldr        r0, [pc, #0x78]
0011ebf0  ldrb       r0, [r0]
0011ebf2  ldr        r1, [pc, #0x78]
0011ebf4  mov.w      r2, #0x10000
0011ebf8  mla        r0, r2, r0, r1
0011ebfc  ldr        r0, [r0, #4]
0011ebfe  ldr        r1, [pc, #0x74]
0011ec00  ldr        r1, [r1]
0011ec02  str        r0, [r1, #0x24]
0011ec04  add.w      r0, r4, r4, lsl #1
0011ec08  ldr        r1, [pc, #0x6c]
0011ec0a  add.w      r0, r1, r0, lsl #4
0011ec0e  ldr        r1, [pc, #0x64]
0011ec10  str        r0, [r1]
0011ec12  mov        r0, r1
0011ec14  ldr        r0, [r0]
0011ec16  ldr        r0, [r0]
0011ec18  cbnz       r0, #0x11ec28
0011ec1a  movs       r2, #0
0011ec1c  mov        r1, r4
0011ec1e  mov        r0, r2
0011ec20  bl         #0x11ed96
0011ec24  mov        r5, r0
0011ec26  b          #0x11ec62
0011ec28  ldr        r0, [pc, #0x48]
0011ec2a  ldr        r0, [r0]
0011ec2c  ldr        r0, [r0, #0x1c]
0011ec2e  ldr        r1, [pc, #0x38]
0011ec30  ldrb       r1, [r1]
0011ec32  ldr        r2, [pc, #0x3c]
0011ec34  add.w      r1, r2, r1, lsl #2
0011ec38  str        r0, [r1, #0x14]
0011ec3a  ldr        r0, [pc, #0x38]
0011ec3c  ldr        r0, [r0]
0011ec3e  ldr        r0, [r0, #0x20]
0011ec40  ldr        r1, [pc, #0x24]
0011ec42  ldrb       r1, [r1]
0011ec44  ldr        r2, [pc, #0x24]
0011ec46  add.w      r1, r2, r1, lsl #16
0011ec4a  str        r0, [r1]
0011ec4c  ldr        r0, [pc, #0x24]
0011ec4e  ldr        r0, [r0]
0011ec50  ldr        r0, [r0, #0x24]
0011ec52  ldr        r1, [pc, #0x14]
0011ec54  ldrb       r1, [r1]
0011ec56  mov.w      r3, #0x10000
0011ec5a  mla        r1, r3, r1, r2
0011ec5e  str        r0, [r1, #4]
0011ec60  nop        
0011ec62  mov        r0, r5
0011ec64  pop.w      {r4, r5, r6, r7, r8, pc}
0011ec68  ldrb       r0, [r6, #0x1f]
0011ec6a  movs       r0, r4
0011ec6c  movs       r0, r0
0011ec6e  stm        r0!, {r1, r2, r4}
0011ec70  asrs       r0, r0, #0x20
0011ec72  .data      ; 00c0
0011ec74  adds       r6, #4
0011ec76  movs       r0, r4
0011ec78  adds       r6, #8
0011ec7a  movs       r0, r4
0011ec7c  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011ec80  ldr        r0, [pc, #0xe0]
0011ec82  ldr        r0, [r0]
0011ec84  ldrb       r0, [r0, #0x10]
0011ec86  and        r8, r0, #0xf
0011ec8a  mov.w      sb, #0
0011ec8e  movs       r6, #0
0011ec90  mov        sl, r6
0011ec92  movs       r7, #0
0011ec94  ldr        r0, [pc, #0xcc]
0011ec96  ldr        r0, [r0]
0011ec98  ldr        r0, [r0, #0xc]
0011ec9a  str        r0, [sp]
0011ec9c  movs       r0, #3
0011ec9e  str        r0, [sp, #4]
0011eca0  movw       r5, #0xffff
0011eca4  movs       r4, #0
0011eca6  b          #0x11ed16
0011eca8  orr.w      r0, r8, r4, lsl #4
0011ecac  ldr        r1, [pc, #0xb4]
0011ecae  ldr        r1, [r1]
0011ecb0  strb       r0, [r1, #0x10]
0011ecb2  movs       r2, #0
0011ecb4  mov        r1, r2
0011ecb6  mov        r0, r2
0011ecb8  bl         #0x11e8e4
0011ecbc  mov        r5, r0
0011ecbe  cbz        r5, #0x11ecc2
0011ecc0  b          #0x11ed12
0011ecc2  adds       r7, r7, #3
0011ecc4  mov        r0, r7
0011ecc6  ldrd       r1, r2, [sp]
0011ecca  bl         #0x11e200
0011ecce  mov        r5, r0
0011ecd0  cbz        r5, #0x11ecee
0011ecd2  bl         #0x11e346
0011ecd6  cmp        r0, #3
0011ecd8  beq        #0x11ece4
0011ecda  movs       r2, #3
0011ecdc  movs       r1, #0
0011ecde  movs       r0, #0xc
0011ece0  bl         #0x11e298
0011ece4  cmp.w      sb, #0
0011ece8  beq        #0x11ecec
0011ecea  b          #0x11ed1a
0011ecec  b          #0x11ed12
0011ecee  cmp.w      sb, #0
0011ecf2  bne        #0x11ecfe
0011ecf4  mov.w      sb, #1
0011ecf8  mov        r6, r4
0011ecfa  mov        sl, r4
0011ecfc  b          #0x11ed00
0011ecfe  mov        sl, r4
0011ed00  movs       r2, #0
0011ed02  mov        r1, r2
0011ed04  mov        r0, r2
0011ed06  bl         #0x11ea06
0011ed0a  mov        r5, r0
0011ed0c  cbz        r5, #0x11ed10
0011ed0e  b          #0x11ed12
0011ed10  nop        
0011ed12  adds       r0, r4, #1
0011ed14  uxtb       r4, r0
0011ed16  cmp        r4, #0xf
0011ed18  blt        #0x11eca8
0011ed1a  nop        
0011ed1c  ldr        r1, [pc, #0x48]
0011ed1e  ldrb       r1, [r1, r6]
0011ed20  ldr        r2, [pc, #0x44]
0011ed22  ldrb.w     r2, [r2, sl]
0011ed26  adds       r0, r1, r2
0011ed28  add.w      r1, r0, r0, lsr #31
0011ed2c  ubfx       fp, r1, #1, #8
0011ed30  mov        r4, r6
0011ed32  b          #0x11ed42
0011ed34  ldr        r0, [pc, #0x30]
0011ed36  ldrb       r0, [r0, r4]
0011ed38  cmp        r0, fp
0011ed3a  blt        #0x11ed3e
0011ed3c  b          #0x11ed46
0011ed3e  adds       r0, r4, #1
0011ed40  uxtb       r4, r0
0011ed42  cmp        r4, sl
0011ed44  ble        #0x11ed34
0011ed46  nop        
0011ed48  orr.w      r0, r8, r4, lsl #4
0011ed4c  ldr        r1, [pc, #0x14]
0011ed4e  ldr        r1, [r1]
0011ed50  strb       r0, [r1, #0x10]
0011ed52  movs       r1, #3
0011ed54  movs       r0, #0
0011ed56  bl         #0x11e376
0011ed5a  mov        r5, r0
0011ed5c  mov        r0, r5
0011ed5e  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011ed62  movs       r0, r0
0011ed64  adds       r6, #4
0011ed66  movs       r0, r4
0011ed68  stc        p0, c0, [r0, #0x44]!
0011ed6c  svc        #0xf
0011ed6e  svc        #0xb
0011ed70  svc        #0x41
0011ed72  svc        #0x11
0011ed74  svc        #6
0011ed76  svc        #2
0011ed78  svc        #0x41
0011ed7a  svc        #0x40
0011ed7c  svc        #0x40
0011ed7e  svc        #0x42
0011ed80  svc        #0x40
0011ed82  svc        #0x10
0011ed84  svc        #7
0011ed86  svc        #9
0011ed88  svc        #0xa
0011ed8a  svc        #8
0011ed8c  svc        #1
0011ed8e  svc        #0x41
0011ed90  svc        #0x43
0011ed92  svc        #0x45
0011ed94  svc        #0
0011ed96  movw       ip, #0xa4d
0011ed9a  movt       ip, #0x880
0011ed9e  bx         ip
0011eda0  lsls       r0, r0, #0x14
0011eda2  lsrs       r2, r1, #0x1c
0011eda4  adds       r4, r2, r4
0011eda6  movs       r3, #0x1e
0011eda8  cmp        r5, #0x28
0011edaa  asrs       r7, r6
0011edac  strb       r3, [r1, r5]
0011edae  str        r2, [sp, #0x17c]
0011edb0  b          #0x11f1b6
0011edb2  movs       r1, r2
0011edb4  b          #0x11f1e6
0011edb6  movs       r1, r2
0011edb8  strd       r0, r0, [r5], #0x44
0011edbc  b          #0x11f22a
0011edbe  movs       r1, r2
0011edc0  b          #0x11f242
0011edc2  movs       r1, r2
0011edc4  and.w      r0, r7, r1, lsr #32
0011edc8  sub.w      r0, r1, r1, lsr #32
0011edcc  movs       r1, r0
0011edce  asrs       r0, r0, #2
