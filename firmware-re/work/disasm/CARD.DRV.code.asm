; CARD.DRV  code seg file=0x800..0x1638 runtime=0x11e200..0x11f038 mode=arm32 insns=1495 skipped=3
; export=0x11f018 init=0x8800a55 exit=0x10800051 data=0x203600..0x203608 extra(file off,size)=0x2000,0x2800
0011e200  push       {r4, r5, r6, lr}
0011e202  mov        r4, r0
0011e204  mov        r5, r1
0011e206  mov        r6, r2
0011e208  mov        r3, r6
0011e20a  mov        r2, r5
0011e20c  mov        r1, r4
0011e20e  movs       r0, #0
0011e210  bl         #0x11ea58
0011e214  pop        {r4, r5, r6, pc}
0011e216  push       {r4, r5, r6, lr}
0011e218  mov        r4, r0
0011e21a  mov        r5, r1
0011e21c  mov        r6, r2
0011e21e  mov        r3, r6
0011e220  mov        r2, r5
0011e222  mov        r1, r4
0011e224  movs       r0, #1
0011e226  bl         #0x11ea58
0011e22a  pop        {r4, r5, r6, pc}
0011e22c  push.w     {r4, r5, r6, r7, r8, lr}
0011e230  mov        r6, r0
0011e232  mov        r7, r1
0011e234  mov        r8, r2
0011e236  movs       r4, #0
0011e238  movs       r3, #0x2d
0011e23a  movs       r2, #0
0011e23c  mov        r1, r2
0011e23e  mov        r0, r2
0011e240  bl         #0x11efd4
0011e244  mov        r5, r0
0011e246  ldr        r0, [pc, #0x74]
0011e248  ldr        r0, [r0]
0011e24a  ldrb       r0, [r0, #4]
0011e24c  cmp        r0, #1
0011e24e  bne        #0x11e278
0011e250  movs       r0, #0
0011e252  ldr        r1, [pc, #0x68]
0011e254  ldr        r1, [r1]
0011e256  strb       r0, [r1, #4]
0011e258  ldr        r0, [pc, #0x60]
0011e25a  ldr        r0, [r0]
0011e25c  ldr        r3, [r0, #0xc]
0011e25e  ldr        r0, [pc, #0x5c]
0011e260  ldr        r0, [r0]
0011e262  movs       r2, #3
0011e264  ldr        r1, [r0, #8]
0011e266  movs       r0, #1
0011e268  bl         #0x11e906
0011e26c  mov        r4, r0
0011e26e  mov.w      r1, #-1
0011e272  ldr        r0, [pc, #0x48]
0011e274  ldr        r0, [r0]
0011e276  str        r1, [r0, #8]
0011e278  ldr        r0, [pc, #0x40]
0011e27a  ldr        r0, [r0]
0011e27c  ldrb.w     r0, [r0, #0x30]
0011e280  cbz        r0, #0x11e292
0011e282  ldr        r0, [pc, #0x38]
0011e284  ldr        r0, [r0]
0011e286  movs       r2, #1
0011e288  movs       r1, #0
0011e28a  ldr        r3, [r0, #0xc]
0011e28c  mov        r0, r1
0011e28e  bl         #0x11e906
0011e292  movs       r3, #0x2e
0011e294  movs       r2, #0
0011e296  mov        r1, r2
0011e298  mov        r0, r5
0011e29a  bl         #0x11efd4
0011e29e  mov        r0, r4
0011e2a0  pop.w      {r4, r5, r6, r7, r8, pc}
0011e2a4  mov        r3, r0
0011e2a6  ldr        r0, [pc, #0x14]
0011e2a8  ldr        r0, [r0]
0011e2aa  ldr        r0, [r0]
0011e2ac  bx         lr
0011e2ae  mov        r3, r0
0011e2b0  movs       r0, #1
0011e2b2  bx         lr
0011e2b4  mov        r3, r0
0011e2b6  movs       r0, #0
0011e2b8  bx         lr
0011e2ba  movs       r0, r0
0011e2bc  adds       r6, #4
0011e2be  movs       r0, r4
0011e2c0  push       {r4, lr}
0011e2c2  movs       r0, #0
0011e2c4  ldr        r2, [pc, #0x168]
0011e2c6  ldrb       r2, [r2]
0011e2c8  ldr        r3, [pc, #0x168]
0011e2ca  mov.w      r4, #0x10000
0011e2ce  mla        r2, r4, r2, r3
0011e2d2  ldr        r1, [r2, #8]
0011e2d4  movw       r2, #0x8017
0011e2d8  ands       r2, r1
0011e2da  cbz        r2, #0x11e306
0011e2dc  and        r2, r1, #0x8000
0011e2e0  cbz        r2, #0x11e2e6
0011e2e2  movs       r0, #5
0011e2e4  b          #0x11e306
0011e2e6  and        r2, r1, #0x10
0011e2ea  cbz        r2, #0x11e2f0
0011e2ec  movs       r0, #4
0011e2ee  b          #0x11e306
0011e2f0  and        r2, r1, #1
0011e2f4  cbz        r2, #0x11e2fa
0011e2f6  movs       r0, #1
0011e2f8  b          #0x11e306
0011e2fa  and        r2, r1, #4
0011e2fe  cbz        r2, #0x11e304
0011e300  movs       r0, #3
0011e302  b          #0x11e306
0011e304  movs       r0, #2
0011e306  pop        {r4, pc}
0011e308  push.w     {r4, r5, r6, r7, r8, lr}
0011e30c  mov        r5, r0
0011e30e  mov        r6, r1
0011e310  mov        r4, r2
0011e312  movs       r3, #0x2d
0011e314  movs       r2, #0
0011e316  mov        r1, r2
0011e318  mov        r0, r2
0011e31a  bl         #0x11efd4
0011e31e  ldr        r1, [pc, #0x118]
0011e320  str        r0, [r1]
0011e322  and        r0, r4, #0xf
0011e326  cbnz       r0, #0x11e32c
0011e328  orr        r4, r4, #0x20
0011e32c  and        r0, r4, #0xf
0011e330  cmp        r0, #4
0011e332  beq        #0x11e340
0011e334  and        r0, r4, #0xf
0011e338  cmp        r0, #6
0011e33a  beq        #0x11e340
0011e33c  orr        r4, r4, #0x40
0011e340  ldr        r0, [pc, #0xf8]
0011e342  ldr        r0, [r0]
0011e344  ldrb       r0, [r0, #0x10]
0011e346  movs       r1, #0x80
0011e348  orr.w      r0, r1, r0, lsl #16
0011e34c  orrs       r4, r0
0011e34e  ldr        r0, [pc, #0xe0]
0011e350  ldrb       r0, [r0]
0011e352  ldr        r1, [pc, #0xe0]
0011e354  mov.w      r2, #0x10000
0011e358  mla        r0, r2, r0, r1
0011e35c  str        r6, [r0, #0x10]
0011e35e  ldr        r0, [pc, #0xd0]
0011e360  ldrb       r0, [r0]
0011e362  mla        r0, r2, r0, r1
0011e366  str        r5, [r0, #0xc]
0011e368  ldr        r0, [pc, #0xc4]
0011e36a  ldrb       r0, [r0]
0011e36c  mla        r0, r2, r0, r1
0011e370  str        r4, [r0, #4]
0011e372  b          #0x11e398
0011e374  ldr        r0, [pc, #0xb8]
0011e376  ldrb       r0, [r0]
0011e378  ldr        r1, [pc, #0xb8]
0011e37a  mov.w      r2, #0x10000
0011e37e  mla        r0, r2, r0, r1
0011e382  ldr        r0, [r0, #4]
0011e384  and        r0, r0, #0x80
0011e388  cbnz       r0, #0x11e38c
0011e38a  b          #0x11e39a
0011e38c  ldr        r0, [pc, #0xb0]
0011e38e  ldr        r0, [r0, #0x1c]
0011e390  orr        r0, r0, #1
0011e394  ldr        r1, [pc, #0xa8]
0011e396  str        r0, [r1, #0x1c]
0011e398  b          #0x11e374
0011e39a  nop        
0011e39c  bl         #0x11e2c0
0011e3a0  mov        r7, r0
0011e3a2  movs       r3, #0x2e
0011e3a4  movs       r2, #0
0011e3a6  mov        r1, r2
0011e3a8  ldr        r0, [pc, #0x8c]
0011e3aa  ldr        r0, [r0]
0011e3ac  bl         #0x11efd4
0011e3b0  mov        r0, r7
0011e3b2  pop.w      {r4, r5, r6, r7, r8, pc}
0011e3b6  push       {r4, lr}
0011e3b8  ldr        r0, [pc, #0x80]
0011e3ba  ldr        r0, [r0]
0011e3bc  ldrh       r0, [r0, #0x18]
0011e3be  lsls       r1, r0, #0x10
0011e3c0  movs       r2, #1
0011e3c2  movs       r0, #0xd
0011e3c4  bl         #0x11e308
0011e3c8  mov        r4, r0
0011e3ca  cbz        r4, #0x11e3d0
0011e3cc  movs       r0, #0xff
0011e3ce  pop        {r4, pc}
0011e3d0  ldr        r0, [pc, #0x5c]
0011e3d2  ldrb       r0, [r0]
0011e3d4  ldr        r1, [pc, #0x5c]
0011e3d6  mov.w      r2, #0x10000
0011e3da  mla        r0, r2, r0, r1
0011e3de  ldr        r0, [r0, #0x14]
0011e3e0  ubfx       r0, r0, #0x11, #4
0011e3e4  b          #0x11e3ce
0011e3e6  push       {r4, r5, r6, lr}
0011e3e8  mov        r6, r0
0011e3ea  mov        r5, r1
0011e3ec  movs       r4, #0
0011e3ee  bl         #0x11e3b6
0011e3f2  mov        r4, r0
0011e3f4  cmp        r4, r5
0011e3f6  bne        #0x11e3fc
0011e3f8  movs       r0, #0
0011e3fa  pop        {r4, r5, r6, pc}
0011e3fc  cmp        r4, #0xff
0011e3fe  bne        #0x11e404
0011e400  uxtb       r0, r4
0011e402  b          #0x11e3fa
0011e404  lsls       r1, r6, #0x10
0011e406  movs       r2, #3
0011e408  movs       r0, #7
0011e40a  bl         #0x11e308
0011e40e  mov        r4, r0
0011e410  cbz        r4, #0x11e41e
0011e412  cmp        r4, #4
0011e414  bne        #0x11e41a
0011e416  cmp        r5, #3
0011e418  beq        #0x11e41e
0011e41a  uxtb       r0, r4
0011e41c  b          #0x11e3fa
0011e41e  bl         #0x11e3b6
0011e422  mov        r4, r0
0011e424  cmp        r4, r5
0011e426  beq        #0x11e42c
0011e428  uxtb       r0, r4
0011e42a  b          #0x11e3fa
0011e42c  movs       r0, #0
0011e42e  b          #0x11e3fa
0011e430  ldrb       r0, [r6, #0x1f]
0011e432  movs       r0, r4
0011e434  movs       r0, r0
0011e436  stm        r0!, {r1, r2, r4}
0011e438  adds       r6, #0
0011e43a  movs       r0, r4
0011e43c  adds       r6, #4
0011e43e  movs       r0, r4
0011e440  movs       r0, r0
0011e442  stm        r0!, {r0, r1}
0011e444  push       {r4, r5, r6, lr}
0011e446  mov        r4, r0
0011e448  ldr        r1, [pc, #0x3e0]
0011e44a  add.w      r1, r1, r4, lsl #8
0011e44e  adds       r0, r1, #4
0011e450  bl         #0x11ec1e
0011e454  orr        r5, r0, #1
0011e458  ldr        r0, [pc, #0x3d0]
0011e45a  add.w      r0, r0, r4, lsl #8
0011e45e  adds       r1, r0, #4
0011e460  mov        r0, r5
0011e462  bl         #0x11ec1a
0011e466  pop        {r4, r5, r6, pc}
0011e468  push       {r4, r5, r6, lr}
0011e46a  mov        r4, r0
0011e46c  ldr        r1, [pc, #0x3bc]
0011e46e  add.w      r1, r1, r4, lsl #8
0011e472  adds       r0, r1, #4
0011e474  bl         #0x11ec1e
0011e478  bic        r5, r0, #1
0011e47c  ldr        r0, [pc, #0x3ac]
0011e47e  add.w      r0, r0, r4, lsl #8
0011e482  adds       r1, r0, #4
0011e484  mov        r0, r5
0011e486  bl         #0x11ec1a
0011e48a  pop        {r4, r5, r6, pc}
0011e48c  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011e490  mov        r8, r0
0011e492  mov        r7, r1
0011e494  mov        sb, r2
0011e496  mov        sl, r3
0011e498  movs       r0, #0
0011e49a  str        r0, [sp]
0011e49c  movs       r4, #4
0011e49e  mov        r5, r7
0011e4a0  mov        r6, sb
0011e4a2  and        r0, r5, #3
0011e4a6  cbnz       r0, #0x11e4ae
0011e4a8  and        r0, r6, #3
0011e4ac  cbz        r0, #0x11e4be
0011e4ae  movs       r3, #0xb
0011e4b0  movs       r2, #0
0011e4b2  mov        r1, r2
0011e4b4  adr        r0, #0x378
0011e4b6  bl         #0x11efea
0011e4ba  nop        
0011e4bc  b          #0x11e4bc
0011e4be  cmp.w      r5, #0x200000
0011e4c2  blo        #0x11e4d0
0011e4c4  cmp.w      r5, #0x208000
0011e4c8  bhs        #0x11e4d0
0011e4ca  add.w      r5, r5, #0xfe00000
0011e4ce  b          #0x11e4fa
0011e4d0  cmp.w      r5, #0x300000
0011e4d4  blo        #0x11e4e6
0011e4d6  cmp.w      r5, #0x308000
0011e4da  bhs        #0x11e4e6
0011e4dc  sub.w      r0, r5, #0x300000
0011e4e0  add.w      r5, r0, #0x18000000
0011e4e4  b          #0x11e4fa
0011e4e6  cmp.w      r5, #0x308000
0011e4ea  blo        #0x11e4fa
0011e4ec  cmp.w      r5, #0x20000000
0011e4f0  bhi        #0x11e4fa
0011e4f2  ubfx       r0, r5, #0, #0x11
0011e4f6  add.w      r5, r0, #0x100000
0011e4fa  cmp.w      r6, #0x200000
0011e4fe  blo        #0x11e50c
0011e500  cmp.w      r6, #0x208000
0011e504  bhs        #0x11e50c
0011e506  add.w      r6, r6, #0xfe00000
0011e50a  b          #0x11e536
0011e50c  cmp.w      r6, #0x300000
0011e510  blo        #0x11e522
0011e512  cmp.w      r6, #0x308000
0011e516  bhs        #0x11e522
0011e518  sub.w      r0, r6, #0x300000
0011e51c  add.w      r6, r0, #0x18000000
0011e520  b          #0x11e536
0011e522  cmp.w      r6, #0x308000
0011e526  blo        #0x11e536
0011e528  cmp.w      r6, #0x20000000
0011e52c  bhi        #0x11e536
0011e52e  ubfx       r0, r6, #0, #0x11
0011e532  add.w      r6, r0, #0x100000
0011e536  mov        r0, r4
0011e538  bl         #0x11e468
0011e53c  nop        
0011e53e  movs       r1, #1
0011e540  lsl.w      r0, r1, r4
0011e544  ldr        r1, [pc, #0x2f4]
0011e546  bl         #0x11ec1a
0011e54a  nop        
0011e54c  nop        
0011e54e  add.w      r1, r4, #0x10
0011e552  movs       r2, #1
0011e554  lsl.w      r0, r2, r1
0011e558  ldr        r1, [pc, #0x2e0]
0011e55a  bl         #0x11ec1a
0011e55e  nop        
0011e560  nop        
0011e562  ldr        r0, [pc, #0x2d8]
0011e564  adds       r0, r0, #4
0011e566  bl         #0x11ec1e
0011e56a  movs       r1, #1
0011e56c  lsls       r1, r4
0011e56e  bic.w      fp, r0, r1
0011e572  ldr        r1, [pc, #0x2c8]
0011e574  adds       r1, r1, #4
0011e576  mov        r0, fp
0011e578  bl         #0x11ec1a
0011e57c  nop        
0011e57e  nop        
0011e580  ldr        r0, [pc, #0x2b8]
0011e582  adds       r0, r0, #4
0011e584  bl         #0x11ec1e
0011e588  add.w      r1, r4, #0x10
0011e58c  movs       r2, #1
0011e58e  lsls       r2, r1
0011e590  bic.w      fp, r0, r2
0011e594  ldr        r1, [pc, #0x2a4]
0011e596  adds       r1, r1, #4
0011e598  mov        r0, fp
0011e59a  bl         #0x11ec1a
0011e59e  nop        
0011e5a0  cmp.w      r8, #0
0011e5a4  beq        #0x11e5b4
0011e5a6  cmp.w      r8, #1
0011e5aa  beq        #0x11e5dc
0011e5ac  cmp.w      r8, #2
0011e5b0  bne        #0x11e62a
0011e5b2  b          #0x11e608
0011e5b4  ldr        r0, [pc, #0x288]
0011e5b6  ldrb       r0, [r0]
0011e5b8  add.w      r1, r0, #0x85
0011e5bc  mov        r0, r4
0011e5be  bl         #0x11ec7c
0011e5c2  mov        r1, r5
0011e5c4  mov        r0, r4
0011e5c6  bl         #0x11ec90
0011e5ca  mov        r1, r6
0011e5cc  mov        r0, r4
0011e5ce  bl         #0x11eca8
0011e5d2  mov        r1, sl
0011e5d4  mov        r0, r4
0011e5d6  bl         #0x11ecc0
0011e5da  b          #0x11e630
0011e5dc  ldr        r0, [pc, #0x260]
0011e5de  ldrb       r0, [r0]
0011e5e0  adds       r0, #0x85
0011e5e2  movs       r2, #0
0011e5e4  orr.w      r1, r2, r0, lsl #8
0011e5e8  mov        r0, r4
0011e5ea  bl         #0x11ec7c
0011e5ee  mov        r1, r5
0011e5f0  mov        r0, r4
0011e5f2  bl         #0x11ec90
0011e5f6  mov        r1, r6
0011e5f8  mov        r0, r4
0011e5fa  bl         #0x11eca8
0011e5fe  mov        r1, sl
0011e600  mov        r0, r4
0011e602  bl         #0x11ecc0
0011e606  b          #0x11e630
0011e608  movs       r1, #0
0011e60a  mov        r0, r4
0011e60c  bl         #0x11ec7c
0011e610  mov        r1, r5
0011e612  mov        r0, r4
0011e614  bl         #0x11ec90
0011e618  mov        r1, r6
0011e61a  mov        r0, r4
0011e61c  bl         #0x11eca8
0011e620  mov        r1, sl
0011e622  mov        r0, r4
0011e624  bl         #0x11ecc0
0011e628  b          #0x11e630
0011e62a  movs       r0, #0xb
0011e62c  str        r0, [sp]
0011e62e  nop        
0011e630  nop        
0011e632  ldr        r0, [sp]
0011e634  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011e638  push.w     {r4, r5, r6, r7, r8, lr}
0011e63c  mov        r4, r0
0011e63e  mov        r5, r1
0011e640  mov        r6, r2
0011e642  movs       r7, #4
0011e644  mov        r3, r6
0011e646  mov        r2, r5
0011e648  mov        r1, r4
0011e64a  movs       r0, #2
0011e64c  bl         #0x11e48c
0011e650  mov        r0, r7
0011e652  bl         #0x11e444
0011e656  b          #0x11e664
0011e658  ldr        r0, [pc, #0x1e8]
0011e65a  ldr        r0, [r0, #0x1c]
0011e65c  orr        r0, r0, #1
0011e660  ldr        r1, [pc, #0x1e0]
0011e662  str        r0, [r1, #0x1c]
0011e664  mov        r0, r7
0011e666  bl         #0x11ec24
0011e66a  cmp        r0, #0
0011e66c  beq        #0x11e658
0011e66e  movs       r0, #0
0011e670  pop.w      {r4, r5, r6, r7, r8, pc}
0011e674  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011e678  mov        r8, r0
0011e67a  mov        r5, r1
0011e67c  mov        sb, r2
0011e67e  mov        r7, r3
0011e680  ldrd       sl, fp, [sp, #0x28]
0011e684  movs       r3, #0x2d
0011e686  movs       r2, #0
0011e688  mov        r1, r2
0011e68a  mov        r0, r2
0011e68c  bl         #0x11efd4
0011e690  ldr        r1, [pc, #0x1b4]
0011e692  str        r0, [r1]
0011e694  ldr        r0, [pc, #0x1a8]
0011e696  ldrb       r0, [r0]
0011e698  ldr        r1, [pc, #0x1b0]
0011e69a  add.w      r0, r1, r0, lsl #16
0011e69e  ldr        r0, [r0]
0011e6a0  orr        r0, r0, #0x40
0011e6a4  ldr        r1, [pc, #0x198]
0011e6a6  ldrb       r1, [r1]
0011e6a8  ldr        r2, [pc, #0x1a0]
0011e6aa  add.w      r1, r2, r1, lsl #16
0011e6ae  str        r0, [r1]
0011e6b0  mul        r0, r7, sl
0011e6b4  str        r0, [sp]
0011e6b6  cmp.w      r8, #0
0011e6ba  bne        #0x11e6e2
0011e6bc  ldr        r0, [pc, #0x180]
0011e6be  ldrb       r0, [r0]
0011e6c0  mov.w      r3, #0x10000
0011e6c4  mla        r0, r3, r0, r2
0011e6c8  add.w      r1, r0, #0x28
0011e6cc  mov        r2, fp
0011e6ce  movs       r0, #0
0011e6d0  ldr        r3, [sp]
0011e6d2  bl         #0x11e48c
0011e6d6  cmp        r5, #0xff
0011e6d8  beq        #0x11e6de
0011e6da  movs       r4, #4
0011e6dc  b          #0x11e708
0011e6de  movs       r4, #6
0011e6e0  b          #0x11e708
0011e6e2  ldr        r0, [pc, #0x15c]
0011e6e4  ldrb       r0, [r0]
0011e6e6  ldr        r1, [pc, #0x164]
0011e6e8  mov.w      r3, #0x10000
0011e6ec  mla        r0, r3, r0, r1
0011e6f0  add.w      r2, r0, #0x28
0011e6f4  mov        r1, fp
0011e6f6  movs       r0, #1
0011e6f8  ldr        r3, [sp]
0011e6fa  bl         #0x11e48c
0011e6fe  cmp        r5, #0xff
0011e700  beq        #0x11e706
0011e702  movs       r4, #5
0011e704  b          #0x11e708
0011e706  movs       r4, #7
0011e708  ldr        r0, [pc, #0x144]
0011e70a  ldr        r0, [r0]
0011e70c  ldrb       r0, [r0, #0x10]
0011e70e  mov.w      r1, #-0x80000000
0011e712  orr.w      r0, r1, r0, lsl #16
0011e716  orr        r0, r0, #0x3f000000
0011e71a  orrs       r4, r0
0011e71c  ldr        r0, [pc, #0x120]
0011e71e  ldrb       r0, [r0]
0011e720  ldr        r1, [pc, #0x128]
0011e722  mov.w      r2, #0x10000
0011e726  mla        r0, r2, r0, r1
0011e72a  str        r7, [r0, #0x30]
0011e72c  ldr        r0, [pc, #0x110]
0011e72e  ldrb       r0, [r0]
0011e730  mla        r0, r2, r0, r1
0011e734  str.w      sl, [r0, #0x2c]
0011e738  ldr        r0, [pc, #0x104]
0011e73a  ldrb       r0, [r0]
0011e73c  mla        r0, r2, r0, r1
0011e740  str.w      sb, [r0, #0x10]
0011e744  ldr        r0, [pc, #0xf8]
0011e746  ldrb       r0, [r0]
0011e748  mla        r0, r2, r0, r1
0011e74c  str        r5, [r0, #0xc]
0011e74e  ldr        r0, [pc, #0xf0]
0011e750  ldrb       r0, [r0]
0011e752  mla        r0, r2, r0, r1
0011e756  str        r4, [r0, #4]
0011e758  movs       r0, #4
0011e75a  bl         #0x11e444
0011e75e  ldr        r0, [pc, #0xe0]
0011e760  ldrb       r0, [r0]
0011e762  ldr        r1, [pc, #0xe8]
0011e764  mov.w      r2, #0x10000
0011e768  mla        r0, r2, r0, r1
0011e76c  ldr        r0, [r0, #4]
0011e76e  orr        r0, r0, #0x80
0011e772  ldr        r1, [pc, #0xcc]
0011e774  ldrb       r1, [r1]
0011e776  ldr        r2, [pc, #0xd4]
0011e778  mov.w      r3, #0x10000
0011e77c  mla        r1, r3, r1, r2
0011e780  str        r0, [r1, #4]
0011e782  b          #0x11e86c
0011e784  ldr        r0, [pc, #0xb8]
0011e786  ldrb       r0, [r0]
0011e788  ldr        r1, [pc, #0xc0]
0011e78a  mov.w      r2, #0x10000
0011e78e  mla        r0, r2, r0, r1
0011e792  ldr        r0, [r0, #4]
0011e794  and        r0, r0, #0x80
0011e798  cbnz       r0, #0x11e7c2
0011e79a  ldr        r0, [pc, #0xa4]
0011e79c  ldrb       r0, [r0]
0011e79e  mla        r0, r2, r0, r1
0011e7a2  ldr        r0, [r0, #8]
0011e7a4  movw       r1, #0x8017
0011e7a8  ands       r0, r1
0011e7aa  cbz        r0, #0x11e7b4
0011e7ac  movs       r0, #4
0011e7ae  bl         #0x11e468
0011e7b2  b          #0x11e86e
0011e7b4  nop        
0011e7b6  movs       r0, #4
0011e7b8  bl         #0x11ec24
0011e7bc  cmp        r0, #0
0011e7be  beq        #0x11e7b6
0011e7c0  b          #0x11e86e
0011e7c2  ldr        r0, [pc, #0x8c]
0011e7c4  ldr        r0, [r0]
0011e7c6  ldr        r0, [r0, #0x28]
0011e7c8  ldrb       r0, [r0]
0011e7ca  cbnz       r0, #0x11e82a
0011e7cc  ldr        r0, [pc, #0x70]
0011e7ce  ldrb       r0, [r0]
0011e7d0  ldr        r1, [pc, #0x78]
0011e7d2  mov.w      r2, #0x10000
0011e7d6  mla        r0, r2, r0, r1
0011e7da  ldr        r0, [r0, #4]
0011e7dc  bic        r0, r0, #0x80
0011e7e0  ldr        r1, [pc, #0x5c]
0011e7e2  ldrb       r1, [r1]
0011e7e4  ldr        r2, [pc, #0x64]
0011e7e6  mov.w      r3, #0x10000
0011e7ea  mla        r1, r3, r1, r2
0011e7ee  str        r0, [r1, #4]
0011e7f0  ldr        r0, [pc, #0x4c]
0011e7f2  ldrb       r0, [r0]
0011e7f4  mla        r0, r3, r0, r2
0011e7f8  ldr        r1, [r0, #4]
0011e7fa  movs       r3, #0xb
0011e7fc  movs       r2, #2
0011e7fe  adr        r0, #0x54
0011e800  bl         #0x11efea
0011e804  nop        
0011e806  ldr        r0, [pc, #0x38]
0011e808  ldrb       r0, [r0]
0011e80a  ldr        r1, [pc, #0x40]
0011e80c  mov.w      r2, #0x10000
0011e810  mla        r0, r2, r0, r1
0011e814  ldr        r0, [r0, #4]
0011e816  and        r0, r0, #0x80
0011e81a  cmp        r0, #0
0011e81c  bne        #0x11e806
0011e81e  movs       r0, #4
0011e820  bl         #0x11e468
0011e824  movs       r0, #7
0011e826  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011e82a  b          #0x11e860
0011e82c  lsls       r0, r0, #4
0011e82e  stm        r0!, {r0, r1, r2}
0011e830  str        r3, [r4, #0x14]
0011e832  str        r2, [r6, #0x44]
0011e834  str        r0, [r4, #0x50]
0011e836  strb       r2, [r6, #9]
0011e838  lsrs       r1, r4, #8
0011e83a  movs       r0, r0
0011e83c  movs       r0, r0
0011e83e  stm        r0!, {r0, r1, r2}
0011e840  ldrb       r0, [r6, #0x1f]
0011e842  movs       r0, r4
0011e844  movs       r0, r0
0011e846  stm        r0!, {r0, r1}
0011e848  adds       r6, #0
0011e84a  movs       r0, r4
0011e84c  movs       r0, r0
0011e84e  stm        r0!, {r1, r2, r4}
0011e850  adds       r6, #4
0011e852  movs       r0, r4
0011e854  ldr        r0, [r6, #0x44]
0011e856  str        r5, [r6, #0x74]
0011e858  strb       r7, [r5, #0x15]
0011e85a  subs       r2, #0x74
0011e85c  movs       r0, r0
0011e85e  movs       r0, r0
0011e860  ldr        r0, [pc, #0x3dc]
0011e862  ldr        r0, [r0, #0x1c]
0011e864  orr        r0, r0, #1
0011e868  ldr        r1, [pc, #0x3d4]
0011e86a  str        r0, [r1, #0x1c]
0011e86c  b          #0x11e784
0011e86e  nop        
0011e870  bl         #0x11e2c0
0011e874  mov        r6, r0
0011e876  movs       r3, #0x2e
0011e878  movs       r2, #0
0011e87a  mov        r1, r2
0011e87c  ldr        r0, [pc, #0x3c4]
0011e87e  ldr        r0, [r0]
0011e880  bl         #0x11efd4
0011e884  cbz        r6, #0x11e892
0011e886  movs       r3, #0xb
0011e888  movs       r2, #2
0011e88a  mov        r1, r6
0011e88c  adr        r0, #0x3b8
0011e88e  bl         #0x11efea
0011e892  mov        r0, r6
0011e894  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011e898  push       {r4, lr}
0011e89a  ldr        r3, [pc, #0x3b4]
0011e89c  ldr        r3, [r3]
0011e89e  and        r0, r3, #0x3f
0011e8a2  ldr        r3, [pc, #0x3b0]
0011e8a4  ldr        r3, [r3]
0011e8a6  ldr        r3, [r3, #0x28]
0011e8a8  ldrb       r3, [r3]
0011e8aa  and        r3, r3, #3
0011e8ae  cmp        r3, #1
0011e8b0  bne        #0x11e8f6
0011e8b2  ldr        r3, [pc, #0x3a0]
0011e8b4  ldr        r3, [r3]
0011e8b6  ldr        r3, [r3, #0x28]
0011e8b8  ldrb       r3, [r3]
0011e8ba  and        r3, r3, #0x10
0011e8be  cbz        r3, #0x11e8f6
0011e8c0  ldr        r3, [pc, #0x38c]
0011e8c2  ldr        r3, [r3]
0011e8c4  and        r3, r3, #0x80
0011e8c8  cbz        r3, #0x11e8f6
0011e8ca  cmp        r0, #4
0011e8cc  ble        #0x11e8f6
0011e8ce  mov.w      r1, #0x200
0011e8d2  ble        #0x11e8f8
0011e8d4  mov        r3, r0
0011e8d6  asrs       r4, r0, #0x1f
0011e8d8  add.w      r4, r0, r4, lsr #30
0011e8dc  ubfx       r2, r4, #2, #8
0011e8e0  asrs       r4, r0, #0x1f
0011e8e2  add.w      r4, r0, r4, lsr #30
0011e8e6  asrs       r4, r4, #2
0011e8e8  sub.w      r4, r0, r4, lsl #2
0011e8ec  cbnz       r4, #0x11e8f2
0011e8ee  subs       r3, r2, #1
0011e8f0  uxtb       r2, r3
0011e8f2  orrs       r1, r2
0011e8f4  b          #0x11e8f8
0011e8f6  movs       r1, #0
0011e8f8  ldr        r3, [pc, #0x35c]
0011e8fa  ldrb       r3, [r3]
0011e8fc  ldr        r4, [pc, #0x35c]
0011e8fe  add.w      r3, r4, r3, lsl #2
0011e902  str        r1, [r3, #0x14]
0011e904  pop        {r4, pc}
0011e906  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr}
0011e90a  mov        r8, r0
0011e90c  mov        r5, r1
0011e90e  mov        r4, r2
0011e910  mov        sb, r3
0011e912  movs       r6, #0
0011e914  mov        sl, r5
0011e916  bl         #0x11e898
0011e91a  nop        
0011e91c  ldr        r0, [pc, #0x334]
0011e91e  ldr        r0, [r0]
0011e920  ldrb.w     r0, [r0, #0x31]
0011e924  cbnz       r0, #0x11e934
0011e926  ldr        r0, [pc, #0x32c]
0011e928  ldr        r0, [r0]
0011e92a  ldr        r0, [r0, #0x14]
0011e92c  ldrb       r0, [r0]
0011e92e  and        r0, r0, #8
0011e932  cbnz       r0, #0x11e94c
0011e934  movs       r0, #0
0011e936  ldr        r1, [pc, #0x31c]
0011e938  ldr        r1, [r1]
0011e93a  strb.w     r0, [r1, #0x31]
0011e93e  ldr        r1, [pc, #0x314]
0011e940  ldr        r1, [r1]
0011e942  ldrh       r0, [r1, #0x18]
0011e944  movs       r1, #4
0011e946  bl         #0x11e3e6
0011e94a  mov        r6, r0
0011e94c  cbz        r6, #0x11e950
0011e94e  b          #0x11ea50
0011e950  ldr        r0, [pc, #0x300]
0011e952  ldr        r0, [r0]
0011e954  ldr        r0, [r0, #0x28]
0011e956  ldrb       r0, [r0]
0011e958  and        r0, r0, #0x80
0011e95c  cbnz       r0, #0x11e960
0011e95e  lsls       r5, r5, #9
0011e960  cmp.w      r8, #0
0011e964  bne        #0x11e9a6
0011e966  ldr        r0, [pc, #0x2ec]
0011e968  ldr        r0, [r0]
0011e96a  ldr        r0, [r0, #0x14]
0011e96c  ldrb       r0, [r0]
0011e96e  and        r0, r0, #8
0011e972  cbz        r0, #0x11e99a
0011e974  ldr        r0, [pc, #0x2dc]
0011e976  ldr        r0, [r0]
0011e978  ldrb.w     r0, [r0, #0x30]
0011e97c  cbz        r0, #0x11e988
0011e97e  movs       r2, #3
0011e980  movs       r1, #0
0011e982  movs       r0, #0xc
0011e984  bl         #0x11e308
0011e988  movs       r0, #0
0011e98a  ldr        r1, [pc, #0x2c8]
0011e98c  ldr        r1, [r1]
0011e98e  strb.w     r0, [r1, #0x30]
0011e992  subs       r0, r0, #1
0011e994  ldr        r1, [pc, #0x2bc]
0011e996  ldr        r1, [r1]
0011e998  str        r0, [r1, #0x2c]
0011e99a  cmp        r4, #1
0011e99c  bne        #0x11e9a2
0011e99e  movs       r7, #0x11
0011e9a0  b          #0x11e9f4
0011e9a2  movs       r7, #0x12
0011e9a4  b          #0x11e9f4
0011e9a6  movs       r7, #0x19
0011e9a8  ldr        r0, [pc, #0x2a8]
0011e9aa  ldr        r0, [r0]
0011e9ac  ldr        r0, [r0, #0x14]
0011e9ae  ldrb       r0, [r0]
0011e9b0  and        r0, r0, #8
0011e9b4  cbz        r0, #0x11e9ee
0011e9b6  ldr        r0, [pc, #0x29c]
0011e9b8  ldr        r0, [r0]
0011e9ba  ldrb.w     r0, [r0, #0x30]
0011e9be  cbz        r0, #0x11e9d8
0011e9c0  ldr        r0, [pc, #0x290]
0011e9c2  ldr        r0, [r0]
0011e9c4  ldr        r0, [r0, #0x2c]
0011e9c6  cmp        r0, sl
0011e9c8  beq        #0x11e9d6
0011e9ca  movs       r2, #3
0011e9cc  movs       r1, #0
0011e9ce  movs       r0, #0xc
0011e9d0  bl         #0x11e308
0011e9d4  b          #0x11e9d8
0011e9d6  movs       r7, #0xff
0011e9d8  add.w      r0, sl, r4
0011e9dc  ldr        r1, [pc, #0x274]
0011e9de  ldr        r1, [r1]
0011e9e0  str        r0, [r1, #0x2c]
0011e9e2  movs       r0, #1
0011e9e4  ldr        r1, [pc, #0x26c]
0011e9e6  ldr        r1, [r1]
0011e9e8  strb.w     r0, [r1, #0x30]
0011e9ec  b          #0x11e9f4
0011e9ee  cmp        r4, #1
0011e9f0  bne        #0x11e9f4
0011e9f2  movs       r7, #0x18
0011e9f4  mov.w      r0, #0x200
0011e9f8  mov        r3, r4
0011e9fa  mov        r2, r5
0011e9fc  mov        r1, r7
0011e9fe  strd       r0, sb, [sp]
0011ea02  mov        r0, r8
0011ea04  bl         #0x11e674
0011ea08  mov        r6, r0
0011ea0a  cbz        r6, #0x11ea0e
0011ea0c  b          #0x11ea50
0011ea0e  ldr        r0, [pc, #0x244]
0011ea10  ldr        r0, [r0]
0011ea12  ldrb.w     r0, [r0, #0x30]
0011ea16  cbz        r0, #0x11ea26
0011ea18  ldr        r0, [pc, #0x238]
0011ea1a  ldr        r0, [r0]
0011ea1c  ldr        r0, [r0, #0x14]
0011ea1e  ldrb       r0, [r0]
0011ea20  and        r0, r0, #8
0011ea24  cbnz       r0, #0x11ea4e
0011ea26  cmp        r4, #1
0011ea28  bls        #0x11ea3a
0011ea2a  movs       r2, #3
0011ea2c  movs       r1, #0
0011ea2e  movs       r0, #0xc
0011ea30  bl         #0x11e308
0011ea34  mov        r6, r0
0011ea36  cbz        r6, #0x11ea3a
0011ea38  b          #0x11ea50
0011ea3a  movs       r0, #1
0011ea3c  ldr        r1, [pc, #0x214]
0011ea3e  ldr        r1, [r1]
0011ea40  strb.w     r0, [r1, #0x31]
0011ea44  movs       r1, #3
0011ea46  movs       r0, #0
0011ea48  bl         #0x11e3e6
0011ea4c  mov        r6, r0
0011ea4e  nop        
0011ea50  nop        
0011ea52  mov        r0, r6
0011ea54  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, pc}
0011ea58  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011ea5c  sub        sp, #0xc
0011ea5e  mov        r8, r1
0011ea60  mov        sb, r2
0011ea62  mov        r4, r3
0011ea64  movs       r6, #0
0011ea66  add.w      r0, r8, r4
0011ea6a  ldr        r1, [pc, #0x1e8]
0011ea6c  ldr        r1, [r1]
0011ea6e  ldr        r1, [r1]
0011ea70  cmp        r0, r1
0011ea72  bls        #0x11ea7c
0011ea74  movs       r0, #8
0011ea76  add        sp, #0x1c
0011ea78  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011ea7c  cbnz       r4, #0x11ea82
0011ea7e  movs       r0, #0
0011ea80  b          #0x11ea76
0011ea82  movs       r3, #0x2d
0011ea84  movs       r2, #0
0011ea86  mov        r1, r2
0011ea88  mov        r0, r2
0011ea8a  bl         #0x11efd4
0011ea8e  str        r0, [sp]
0011ea90  ldr        r0, [pc, #0x1c0]
0011ea92  ldr        r0, [r0]
0011ea94  ldr        r0, [r0, #0x14]
0011ea96  ldrb       r0, [r0]
0011ea98  and        r0, r0, #8
0011ea9c  cbz        r0, #0x11eaca
0011ea9e  mov        r3, sb
0011eaa0  mov        r2, r4
0011eaa2  mov        r1, r8
0011eaa4  ldr        r0, [sp, #0xc]
0011eaa6  bl         #0x11e906
0011eaaa  mov        r6, r0
0011eaac  cmp        r6, #0
0011eaae  beq        #0x11eac8
0011eab0  movs       r3, #0xb
0011eab2  movs       r2, #2
0011eab4  mov        r1, r6
0011eab6  adr        r0, #0x1a8
0011eab8  bl         #0x11efea
0011eabc  movs       r3, #7
0011eabe  movs       r2, #0
0011eac0  mov        r1, r2
0011eac2  movs       r0, #1
0011eac4  bl         #0x11efd4
0011eac8  b          #0x11ec0a
0011eaca  b          #0x11ec02
0011eacc  movs       r0, #3
0011eace  udiv       r1, r8, r0
0011ead2  mls        sl, r0, r1, r8
0011ead6  sub.w      r7, r8, sl
0011eada  rsb.w      r5, sl, #3
0011eade  cmp        r4, r5
0011eae0  bls        #0x11eae6
0011eae2  subs       r4, r4, r5
0011eae4  b          #0x11eaea
0011eae6  mov        r5, r4
0011eae8  movs       r4, #0
0011eaea  ldr        r0, [pc, #0x168]
0011eaec  ldr        r0, [r0]
0011eaee  ldr        r0, [r0, #8]
0011eaf0  cmp        r0, r7
0011eaf2  beq        #0x11eb9e
0011eaf4  ldr        r0, [pc, #0x15c]
0011eaf6  ldr        r0, [r0]
0011eaf8  ldrb       r0, [r0, #4]
0011eafa  cmp        r0, #1
0011eafc  bne        #0x11eb52
0011eafe  movs       r0, #0
0011eb00  ldr        r1, [pc, #0x150]
0011eb02  ldr        r1, [r1]
0011eb04  strb       r0, [r1, #4]
0011eb06  ldr        r0, [pc, #0x14c]
0011eb08  ldr        r0, [r0]
0011eb0a  ldr        r0, [r0, #8]
0011eb0c  adds       r0, r0, #3
0011eb0e  ldr        r1, [pc, #0x144]
0011eb10  ldr        r1, [r1]
0011eb12  ldr        r1, [r1]
0011eb14  cmp        r0, r1
0011eb16  bls        #0x11eb36
0011eb18  ldr        r0, [pc, #0x138]
0011eb1a  ldr        r0, [r0]
0011eb1c  ldr        r1, [r0]
0011eb1e  ldr        r0, [pc, #0x134]
0011eb20  ldr        r0, [r0]
0011eb22  ldr        r0, [r0, #8]
0011eb24  sub.w      fp, r1, r0
0011eb28  movs       r3, #0xb
0011eb2a  movs       r2, #2
0011eb2c  mov        r1, fp
0011eb2e  adr        r0, #0x138
0011eb30  bl         #0x11efea
0011eb34  b          #0x11eb3a
0011eb36  mov.w      fp, #3
0011eb3a  ldr        r0, [pc, #0x118]
0011eb3c  ldr        r0, [r0]
0011eb3e  ldr        r3, [r0, #0xc]
0011eb40  ldr        r0, [pc, #0x110]
0011eb42  ldr        r0, [r0]
0011eb44  mov        r2, fp
0011eb46  ldr        r1, [r0, #8]
0011eb48  movs       r0, #1
0011eb4a  bl         #0x11e906
0011eb4e  mov        r6, r0
0011eb50  nop        
0011eb52  ldr        r0, [pc, #0x100]
0011eb54  ldr        r0, [r0]
0011eb56  str        r7, [r0, #8]
0011eb58  ldr        r0, [sp, #0xc]
0011eb5a  cmp        r0, #1
0011eb5c  bne        #0x11eb62
0011eb5e  cmp        r5, #3
0011eb60  beq        #0x11eb9e
0011eb62  ldr        r0, [pc, #0xf0]
0011eb64  ldr        r0, [r0]
0011eb66  ldr        r1, [r0]
0011eb68  adds       r0, r7, #3
0011eb6a  cmp        r1, r0
0011eb6c  bhs        #0x11eb86
0011eb6e  ldr        r0, [pc, #0xe4]
0011eb70  ldr        r0, [r0]
0011eb72  ldr        r0, [r0]
0011eb74  sub.w      fp, r0, r7
0011eb78  movs       r3, #0xb
0011eb7a  movs       r2, #2
0011eb7c  mov        r1, fp
0011eb7e  adr        r0, #0xf0
0011eb80  bl         #0x11efea
0011eb84  b          #0x11eb8a
0011eb86  mov.w      fp, #3
0011eb8a  ldr        r0, [pc, #0xc8]
0011eb8c  ldr        r0, [r0]
0011eb8e  mov        r2, fp
0011eb90  mov        r1, r7
0011eb92  ldr        r3, [r0, #0xc]
0011eb94  movs       r0, #0
0011eb96  bl         #0x11e906
0011eb9a  mov        r6, r0
0011eb9c  nop        
0011eb9e  cbz        r6, #0x11ebc0
0011eba0  mov.w      r1, #-1
0011eba4  ldr        r0, [pc, #0xac]
0011eba6  ldr        r0, [r0]
0011eba8  str        r1, [r0, #8]
0011ebaa  movs       r0, #0
0011ebac  ldr        r1, [pc, #0xa4]
0011ebae  ldr        r1, [r1]
0011ebb0  strb       r0, [r1, #4]
0011ebb2  movs       r3, #7
0011ebb4  movs       r2, #0
0011ebb6  mov        r1, r2
0011ebb8  movs       r0, #1
0011ebba  bl         #0x11efd4
0011ebbe  b          #0x11ec08
0011ebc0  ldr        r0, [pc, #0x90]
0011ebc2  ldr        r0, [r0]
0011ebc4  ldr        r0, [r0, #0xc]
0011ebc6  add.w      r0, r0, sl, lsl #9
0011ebca  str        r0, [sp, #4]
0011ebcc  lsls       r0, r5, #9
0011ebce  str        r0, [sp, #8]
0011ebd0  ldr        r0, [sp, #0xc]
0011ebd2  cbnz       r0, #0x11ebe2
0011ebd4  mov        r1, sb
0011ebd6  ldrd       r0, r2, [sp, #4]
0011ebda  bl         #0x11e638
0011ebde  mov        r6, r0
0011ebe0  b          #0x11ebf8
0011ebe2  mov        r0, sb
0011ebe4  ldrd       r1, r2, [sp, #4]
0011ebe8  bl         #0x11e638
0011ebec  mov        r6, r0
0011ebee  cbnz       r6, #0x11ebf8
0011ebf0  movs       r0, #1
0011ebf2  ldr        r1, [pc, #0x60]
0011ebf4  ldr        r1, [r1]
0011ebf6  strb       r0, [r1, #4]
0011ebf8  cbz        r6, #0x11ebfc
0011ebfa  b          #0x11ec08
0011ebfc  add        r8, r5
0011ebfe  add.w      sb, sb, r5, lsl #9
0011ec02  cmp        r4, #0
0011ec04  bne.w      #0x11eacc
0011ec08  nop        
0011ec0a  movs       r3, #0x2e
0011ec0c  movs       r2, #0
0011ec0e  mov        r1, r2
0011ec10  ldr        r0, [sp]
0011ec12  bl         #0x11efd4
0011ec16  mov        r0, r6
0011ec18  b          #0x11ea76
0011ec1a  str        r0, [r1]
0011ec1c  bx         lr
0011ec1e  mov        r1, r0
0011ec20  ldr        r0, [r1]
0011ec22  bx         lr
0011ec24  push       {r4, lr}
0011ec26  mov        r4, r0
0011ec28  ldr        r1, [pc, #0x4c]
0011ec2a  add.w      r1, r1, r4, lsl #8
0011ec2e  adds       r0, r1, #4
0011ec30  bl         #0x11ec1e
0011ec34  and        r0, r0, #1
0011ec38  eor        r0, r0, #1
0011ec3c  pop        {r4, pc}
0011ec3e  movs       r0, r0
0011ec40  movs       r0, r0
0011ec42  stm        r0!, {r0, r1}
0011ec44  adds       r6, #0
0011ec46  movs       r0, r4
0011ec48  strb       r2, [r6, #0x1d]
0011ec4a  str        r7, [r3, #0x54]
0011ec4c  strb       r2, [r6, #9]
0011ec4e  movs       r2, r7
0011ec50  lsls       r0, r2, #4
0011ec52  .data      ; 00c0
0011ec54  adds       r6, #4
0011ec56  movs       r0, r4
0011ec58  ldrb       r0, [r6, #0x1f]
0011ec5a  movs       r0, r4
0011ec5c  asrs       r0, r0, #0x20
0011ec5e  .data      ; 00c0
0011ec60  strh       r5, [r0, r1]
0011ec62  subs       r2, #0x52
0011ec64  movs       r0, r0
0011ec66  movs       r0, r0
0011ec68  str        r7, [r6, #0x34]
0011ec6a  strb       r6, [r5, #0x11]
0011ec6c  movs       r2, r7
0011ec6e  movs       r0, r0
0011ec70  str        r2, [r6, #0x34]
0011ec72  strb       r6, [r5, #0x11]
0011ec74  movs       r2, r7
0011ec76  movs       r0, r0
0011ec78  lsls       r0, r0, #4
0011ec7a  stm        r0!, {r0, r1, r2}
0011ec7c  push       {r4, r5, r6, lr}
0011ec7e  mov        r4, r0
0011ec80  mov        r5, r1
0011ec82  ldr        r0, [pc, #0x54]
0011ec84  add.w      r1, r0, r4, lsl #8
0011ec88  mov        r0, r5
0011ec8a  bl         #0x11ec1a
0011ec8e  pop        {r4, r5, r6, pc}
0011ec90  push       {r4, r5, r6, lr}
0011ec92  mov        r4, r0
0011ec94  mov        r5, r1
0011ec96  ldr        r0, [pc, #0x40]
0011ec98  add.w      r0, r0, r4, lsl #8
0011ec9c  add.w      r1, r0, #8
0011eca0  mov        r0, r5
0011eca2  bl         #0x11ec1a
0011eca6  pop        {r4, r5, r6, pc}
0011eca8  push       {r4, r5, r6, lr}
0011ecaa  mov        r4, r0
0011ecac  mov        r5, r1
0011ecae  ldr        r0, [pc, #0x28]
0011ecb0  add.w      r0, r0, r4, lsl #8
0011ecb4  add.w      r1, r0, #0x10
0011ecb8  mov        r0, r5
0011ecba  bl         #0x11ec1a
0011ecbe  pop        {r4, r5, r6, pc}
0011ecc0  push       {r4, r5, r6, lr}
0011ecc2  mov        r4, r0
0011ecc4  mov        r5, r1
0011ecc6  ldr        r0, [pc, #0x10]
0011ecc8  add.w      r0, r0, r4, lsl #8
0011eccc  add.w      r1, r0, #0x18
0011ecd0  mov        r0, r5
0011ecd2  bl         #0x11ec1a
0011ecd6  pop        {r4, r5, r6, pc}
0011ecd8  lsls       r0, r0, #4
0011ecda  stm        r0!, {r0, r1, r2}
0011ecdc  push       {r4, lr}
0011ecde  mov        r4, r0
0011ece0  movs       r2, #1
0011ece2  mov        r1, r4
0011ece4  movs       r0, #0x10
0011ece6  bl         #0x11e308
0011ecea  pop        {r4, pc}
0011ecec  push.w     {r2, r3, r4, r5, r6, r7, r8, lr}
0011ecf0  mov        r6, r0
0011ecf2  mov        r7, r1
0011ecf4  mov        r5, r2
0011ecf6  mov.w      r8, #0
0011ecfa  ldr        r0, [pc, #0xec]
0011ecfc  ldr        r0, [r0]
0011ecfe  ldr        r4, [r0, #0xc]
0011ed00  strb       r6, [r4]
0011ed02  strb       r5, [r4, #1]
0011ed04  movs       r3, #0
0011ed06  mov        r2, r5
0011ed08  mov        r1, r7
0011ed0a  adds       r0, r4, #2
0011ed0c  bl         #0x11efea
0011ed10  ldrb       r1, [r4]
0011ed12  movs       r3, #0xb
0011ed14  movs       r2, #2
0011ed16  adr        r0, #0xd4
0011ed18  bl         #0x11efea
0011ed1c  adds       r0, r5, #2
0011ed1e  bl         #0x11ecdc
0011ed22  adds       r0, r5, #2
0011ed24  movs       r3, #1
0011ed26  movs       r2, #0
0011ed28  movs       r1, #0x2a
0011ed2a  strd       r0, r4, [sp]
0011ed2e  mov        r0, r3
0011ed30  bl         #0x11e674
0011ed34  mov        r8, r0
0011ed36  mov.w      r0, #0x200
0011ed3a  bl         #0x11ecdc
0011ed3e  mov        r0, r8
0011ed40  pop.w      {r2, r3, r4, r5, r6, r7, r8, pc}
0011ed44  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
0011ed48  mov        r4, r0
0011ed4a  adr        r0, #0xa8
0011ed4c  ldr        r0, [r0]
0011ed4e  str        r0, [sp]
0011ed50  ldr        r0, [pc, #0xa4]
0011ed52  ldrb       r0, [r0]
0011ed54  ldr        r1, [pc, #0xa4]
0011ed56  mov.w      r2, #0x10000
0011ed5a  mla        r0, r2, r0, r1
0011ed5e  ldr        r0, [r0, #0x18]
0011ed60  and        r7, r0, #2
0011ed64  and        r6, r4, #3
0011ed68  ldrb.w     r5, [sp, r6]
0011ed6c  mov.w      r8, #0
0011ed70  ldr        r0, [pc, #0x74]
0011ed72  ldr        r0, [r0]
0011ed74  ldr        r0, [r0, #0x14]
0011ed76  ldrb       r1, [r0]
0011ed78  movs       r3, #0xb
0011ed7a  movs       r2, #2
0011ed7c  adr        r0, #0x80
0011ed7e  bl         #0x11efea
0011ed82  nop        
0011ed84  cbnz       r6, #0x11ed88
0011ed86  b          #0x11edde
0011ed88  cbz        r7, #0x11eda4
0011ed8a  ldr        r0, [pc, #0x5c]
0011ed8c  ldr        r0, [r0]
0011ed8e  ldr        r0, [r0, #0x28]
0011ed90  ldrb       r0, [r0]
0011ed92  orr        r0, r0, #0x40
0011ed96  ldr        r1, [pc, #0x50]
0011ed98  ldr        r1, [r1]
0011ed9a  ldr        r1, [r1, #0x28]
0011ed9c  strb       r0, [r1]
0011ed9e  cmp        r5, #5
0011eda0  bne        #0x11edb4
0011eda2  b          #0x11edde
0011eda4  cmp        r5, #5
0011eda6  beq        #0x11edb4
0011eda8  and        r0, r4, #4
0011edac  cbz        r0, #0x11edb2
0011edae  mov.w      r8, #-1
0011edb2  b          #0x11edde
0011edb4  movs       r2, #8
0011edb6  adr        r1, #0x50
0011edb8  mov        r0, r5
0011edba  bl         #0x11ecec
0011edbe  bl         #0x11e3b6
0011edc2  ldr        r0, [pc, #0x34]
0011edc4  ldrb       r0, [r0]
0011edc6  ldr        r2, [pc, #0x34]
0011edc8  mov.w      r3, #0x10000
0011edcc  mla        r0, r3, r0, r2
0011edd0  ldr        r1, [r0, #0x18]
0011edd2  movs       r3, #0xb
0011edd4  movs       r2, #2
0011edd6  adr        r0, #0x3c
0011edd8  bl         #0x11efea
0011eddc  nop        
0011edde  nop        
0011ede0  mov        r0, r8
0011ede2  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
0011ede6  movs       r0, r0
0011ede8  adds       r6, #4
0011edea  movs       r0, r4
0011edec  str        r4, [r4, #0x14]
0011edee  str        r4, [r6, #0x14]
0011edf0  movs       r2, r7
0011edf2  movs       r0, r0
0011edf4  lsls       r0, r0, #8
0011edf6  movs       r5, r0
0011edf8  ldrb       r0, [r6, #0x1f]
0011edfa  movs       r0, r4
0011edfc  movs       r0, r0
0011edfe  stm        r0!, {r1, r2, r4}
0011ee00  str        r0, [r6, #0x14]
0011ee02  str        r2, [r6, #0x14]
0011ee04  movs       r2, r7
0011ee06  movs       r0, r0
0011ee08  ldr        r3, [r0, #4]
0011ee0a  ldr        r1, [r4, #0x64]
0011ee0c  ldr        r7, [r4, #4]
0011ee0e  str        r5, [r6, #0x14]
0011ee10  movs       r0, r0
0011ee12  movs       r0, r0
0011ee14  strb       r2, [r6, #0xd]
0011ee16  adds       r1, #0x70
0011ee18  movs       r2, r7
0011ee1a  movs       r0, r0
0011ee1c  push.w     {r4, r5, r6, r7, r8, lr}
0011ee20  mov        r4, r0
0011ee22  mov        r6, r1
0011ee24  mov        r7, r2
0011ee26  movs       r5, #0
0011ee28  b          #0x11ee42
0011ee2a  ldr        r0, [pc, #0xbc]
0011ee2c  ldrb       r0, [r0]
0011ee2e  ldr        r1, [pc, #0xbc]
0011ee30  mov.w      r2, #0x10000
0011ee34  mla        r0, r2, r0, r1
0011ee38  ldr        r0, [r0, #4]
0011ee3a  and        r0, r0, #0x80
0011ee3e  cbnz       r0, #0x11ee42
0011ee40  b          #0x11ee44
0011ee42  b          #0x11ee2a
0011ee44  nop        
0011ee46  ldr        r0, [pc, #0xa0]
0011ee48  ldrb       r0, [r0]
0011ee4a  ldr        r1, [pc, #0xa4]
0011ee4c  add.w      r0, r1, r0, lsl #2
0011ee50  ldr        r0, [r0, #0x14]
0011ee52  ldr        r1, [pc, #0xa0]
0011ee54  ldr        r1, [r1]
0011ee56  str        r0, [r1, #0x1c]
0011ee58  ldr        r0, [pc, #0x8c]
0011ee5a  ldrb       r0, [r0]
0011ee5c  ldr        r1, [pc, #0x8c]
0011ee5e  add.w      r0, r1, r0, lsl #16
0011ee62  ldr        r0, [r0]
0011ee64  ldr        r1, [pc, #0x8c]
0011ee66  ldr        r1, [r1]
0011ee68  str        r0, [r1, #0x20]
0011ee6a  ldr        r0, [pc, #0x7c]
0011ee6c  ldrb       r0, [r0]
0011ee6e  ldr        r1, [pc, #0x7c]
0011ee70  mov.w      r2, #0x10000
0011ee74  mla        r0, r2, r0, r1
0011ee78  ldr        r0, [r0, #4]
0011ee7a  ldr        r1, [pc, #0x78]
0011ee7c  ldr        r1, [r1]
0011ee7e  str        r0, [r1, #0x24]
0011ee80  add.w      r0, r4, r4, lsl #2
0011ee84  add.w      r0, r0, r4, lsl #3
0011ee88  ldr        r1, [pc, #0x6c]
0011ee8a  add.w      r0, r1, r0, lsl #2
0011ee8e  ldr        r1, [pc, #0x64]
0011ee90  str        r0, [r1]
0011ee92  mov        r0, r1
0011ee94  ldr        r0, [r0]
0011ee96  ldr        r0, [r0]
0011ee98  cbnz       r0, #0x11eea8
0011ee9a  movs       r2, #0
0011ee9c  mov        r1, r4
0011ee9e  mov        r0, r2
0011eea0  bl         #0x11effe
0011eea4  mov        r5, r0
0011eea6  b          #0x11eee2
0011eea8  ldr        r0, [pc, #0x48]
0011eeaa  ldr        r0, [r0]
0011eeac  ldr        r0, [r0, #0x1c]
0011eeae  ldr        r1, [pc, #0x38]
0011eeb0  ldrb       r1, [r1]
0011eeb2  ldr        r2, [pc, #0x3c]
0011eeb4  add.w      r1, r2, r1, lsl #2
0011eeb8  str        r0, [r1, #0x14]
0011eeba  ldr        r0, [pc, #0x38]
0011eebc  ldr        r0, [r0]
0011eebe  ldr        r0, [r0, #0x20]
0011eec0  ldr        r1, [pc, #0x24]
0011eec2  ldrb       r1, [r1]
0011eec4  ldr        r2, [pc, #0x24]
0011eec6  add.w      r1, r2, r1, lsl #16
0011eeca  str        r0, [r1]
0011eecc  ldr        r0, [pc, #0x24]
0011eece  ldr        r0, [r0]
0011eed0  ldr        r0, [r0, #0x24]
0011eed2  ldr        r1, [pc, #0x14]
0011eed4  ldrb       r1, [r1]
0011eed6  mov.w      r3, #0x10000
0011eeda  mla        r1, r3, r1, r2
0011eede  str        r0, [r1, #4]
0011eee0  nop        
0011eee2  mov        r0, r5
0011eee4  pop.w      {r4, r5, r6, r7, r8, pc}
0011eee8  ldrb       r0, [r6, #0x1f]
0011eeea  movs       r0, r4
0011eeec  movs       r0, r0
0011eeee  stm        r0!, {r1, r2, r4}
0011eef0  asrs       r0, r0, #0x20
0011eef2  .data      ; 00c0
0011eef4  adds       r6, #4
0011eef6  movs       r0, r4
0011eef8  adds       r6, #8
0011eefa  movs       r0, r4
0011eefc  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0011ef00  ldr        r0, [pc, #0xc8]
0011ef02  ldr        r0, [r0]
0011ef04  ldrb       r0, [r0, #0x10]
0011ef06  and        r8, r0, #0xf
0011ef0a  mov.w      sb, #0
0011ef0e  movs       r5, #0
0011ef10  mov        sl, r5
0011ef12  movs       r6, #0
0011ef14  ldr        r0, [pc, #0xb4]
0011ef16  ldr        r0, [r0]
0011ef18  ldr        r0, [r0, #0xc]
0011ef1a  str        r0, [sp]
0011ef1c  movs       r0, #3
0011ef1e  str        r0, [sp, #4]
0011ef20  movw       r7, #0xffff
0011ef24  movs       r4, #0
0011ef26  b          #0x11ef76
0011ef28  orr.w      r0, r8, r4, lsl #4
0011ef2c  ldr        r1, [pc, #0x9c]
0011ef2e  ldr        r1, [r1]
0011ef30  strb       r0, [r1, #0x10]
0011ef32  adds       r6, r6, #3
0011ef34  mov        r0, r6
0011ef36  ldrd       r1, r2, [sp]
0011ef3a  bl         #0x11e200
0011ef3e  mov        r7, r0
0011ef40  cbz        r7, #0x11ef5e
0011ef42  bl         #0x11e3b6
0011ef46  cmp        r0, #3
0011ef48  beq        #0x11ef54
0011ef4a  movs       r2, #3
0011ef4c  movs       r1, #0
0011ef4e  movs       r0, #0xc
0011ef50  bl         #0x11e308
0011ef54  cmp.w      sb, #0
0011ef58  beq        #0x11ef5c
0011ef5a  b          #0x11ef7a
0011ef5c  b          #0x11ef72
0011ef5e  cmp.w      sb, #0
0011ef62  bne        #0x11ef6e
0011ef64  mov.w      sb, #1
0011ef68  mov        r5, r4
0011ef6a  mov        sl, r4
0011ef6c  b          #0x11ef70
0011ef6e  mov        sl, r4
0011ef70  nop        
0011ef72  adds       r0, r4, #1
0011ef74  uxtb       r4, r0
0011ef76  cmp        r4, #0xf
0011ef78  blt        #0x11ef28
0011ef7a  nop        
0011ef7c  ldr        r1, [pc, #0x50]
0011ef7e  ldrb       r1, [r1, r5]
0011ef80  ldr        r2, [pc, #0x4c]
0011ef82  ldrb.w     r2, [r2, sl]
0011ef86  adds       r0, r1, r2
0011ef88  add.w      r1, r0, r0, lsr #31
0011ef8c  ubfx       fp, r1, #1, #8
0011ef90  mov        r4, r5
0011ef92  b          #0x11efa2
0011ef94  ldr        r0, [pc, #0x38]
0011ef96  ldrb       r0, [r0, r4]
0011ef98  cmp        r0, fp
0011ef9a  blt        #0x11ef9e
0011ef9c  b          #0x11efa6
0011ef9e  adds       r0, r4, #1
0011efa0  uxtb       r4, r0
0011efa2  cmp        r4, sl
0011efa4  ble        #0x11ef94
0011efa6  nop        
0011efa8  orr.w      r0, r8, r4, lsl #4
0011efac  ldr        r1, [pc, #0x1c]
0011efae  ldr        r1, [r1]
0011efb0  strb       r0, [r1, #0x10]
0011efb2  movs       r0, #1
0011efb4  ldr        r1, [pc, #0x14]
0011efb6  ldr        r1, [r1]
0011efb8  strb.w     r0, [r1, #0x31]
0011efbc  movs       r1, #3
0011efbe  movs       r0, #0
0011efc0  bl         #0x11e3e6
0011efc4  mov        r7, r0
0011efc6  mov        r0, r7
0011efc8  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0011efcc  adds       r6, #4
0011efce  movs       r0, r4
0011efd0  and        r0, r8, #0x11
0011efd4  svc        #0xf
0011efd6  svc        #0xb
0011efd8  svc        #0x41
0011efda  svc        #0x11
0011efdc  svc        #6
0011efde  svc        #2
0011efe0  svc        #0x41
0011efe2  svc        #0x40
0011efe4  svc        #0x40
0011efe6  svc        #0x42
0011efe8  svc        #0x40
0011efea  svc        #0x10
0011efec  svc        #7
0011efee  svc        #9
0011eff0  svc        #0xa
0011eff2  svc        #8
0011eff4  svc        #1
0011eff6  svc        #0x41
0011eff8  svc        #0x43
0011effa  svc        #0x45
0011effc  svc        #0
0011effe  movw       ip, #0xa55
0011f002  movt       ip, #0x880
0011f006  bx         ip
0011f008  lsls       r0, r0, #0x14
0011f00a  lsrs       r2, r1, #0x1c
0011f00c  adds       r4, r2, r4
0011f00e  movs       r3, #0x1e
0011f010  cmp        r5, #0x28
0011f012  asrs       r7, r6
0011f014  strb       r3, [r1, r5]
0011f016  str        r2, [sp, #0x17c]
0011f018  b          #0x11f41e
0011f01a  movs       r1, r2
0011f01c  b          #0x11f44e
0011f01e  movs       r1, r2
0011f020  b          #0x11f47e
0011f022  movs       r1, r2
0011f024  b          #0x11f572
0011f026  movs       r1, r2
0011f028  b          #0x11f58a
0011f02a  movs       r1, r2
0011f02c  b          #0x11f59a
0011f02e  movs       r1, r2
0011f030  mrc        p0, #0, r0, c13, c1, #0
0011f034  movs       r1, r0
0011f036  asrs       r0, r0, #2
