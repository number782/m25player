; ADWMA.AL  code seg file=0x1000..0x1f68 runtime=0x303e00..0x304d68 mode=arm32 insns=1433 skipped=3
00303e00  movs       r1, #0
00303e02  strb       r1, [r0, #4]
00303e04  movw       r1, #0x3132
00303e08  movt       r1, #0x5835
00303e0c  str        r1, [r0]
00303e0e  bx         lr
00303e10  push       {r4, r5, r7, lr}
00303e12  sub        sp, #8
00303e14  ldrd       r5, r4, [r0]
00303e18  mov        r0, sp
00303e1a  movs       r1, #0
00303e1c  movs       r2, #0
00303e1e  movs       r3, #0x43
00303e20  bl         #0x304a00
00303e24  add        r0, sp, #4
00303e26  movs       r1, #0
00303e28  movs       r2, #0
00303e2a  movs       r3, #0x51
00303e2c  bl         #0x304a00
00303e30  ldr        r1, [sp, #4]
00303e32  cmp        r1, #5
00303e34  bhi.w      #0x303ebe
00303e38  tbb        [pc, r1]
00303e3c  lsrs       r3, r0, #0x18
00303e3e  asrs       r6, r2
00303e40  movs       r5, #0x41
00303e42  cmp        r5, #5
00303e44  bhi        #0x303eba
00303e46  movs       r0, #0
00303e48  tbb        [pc, r5]
00303e4c  movs       r5, #0x39
00303e4e  adds       r7, #0x39
00303e50  lsls       r1, r7, #0xc
00303e52  subs.w     r0, r4, #0x10
00303e56  b          #0x303e7e
00303e58  cmp        r5, #5
00303e5a  bhi        #0x303eba
00303e5c  movs       r0, #0
00303e5e  tbb        [pc, r5]
00303e62  subs       r6, r5, r0
00303e64  cmp        r4, #0x2c
00303e66  movs       r0, #0x2e
00303e68  cmp        r5, #5
00303e6a  bhi        #0x303eba
00303e6c  movs       r0, #0
00303e6e  tbb        [pc, r5]
00303e72  asrs       r6, r4, #8
00303e74  movs       r4, #0x26
00303e76  lsls       r6, r4, #0xc
00303e78  orr        r0, r4, #1
00303e7c  subs       r0, #9
00303e7e  it         ne
00303e80  movne.w    r0, #-1
00303e84  b          #0x303ebe
00303e86  cmp        r5, #5
00303e88  bhi        #0x303eba
00303e8a  movs       r0, #0
00303e8c  tbb        [pc, r5]
00303e90  lsls       r7, r2, #0xc
00303e92  asrs       r5, r2, #0x14
00303e94  lsrs       r7, r2, #4
00303e96  movs       r0, #0
00303e98  cmp        r4, #1
00303e9a  it         hi
00303e9c  movhi.w    r0, #-1
00303ea0  b          #0x303ebe
00303ea2  cmp        r4, #0x10
00303ea4  bhi        #0x303eba
00303ea6  movs       r0, #1
00303ea8  movw       r1, #0x300
00303eac  lsls       r0, r4
00303eae  movt       r1, #1
00303eb2  tst        r0, r1
00303eb4  beq        #0x303eba
00303eb6  movs       r0, #0
00303eb8  b          #0x303ebe
00303eba  mov.w      r0, #-1
00303ebe  add        sp, #8
00303ec0  pop        {r4, r5, r7, pc}
00303ec2  push       {r4, lr}
00303ec4  mov        r4, r0
00303ec6  movw       r0, #0x63f8
00303eca  add        r0, r4
00303ecc  bl         #0x304c9c
00303ed0  movw       r0, #0x66c4
00303ed4  movs       r1, #0
00303ed6  str        r1, [r4, r0]
00303ed8  movw       r0, #0x66c0
00303edc  str        r1, [r4, r0]
00303ede  str        r1, [r4, #0x14]
00303ee0  pop        {r4, pc}
00303ee2  movw       r1, #0x63f8
00303ee6  add        r0, r1
00303ee8  b.w        #0x304ca6
00303eec  push       {r4, lr}
00303eee  mov        r4, r0
00303ef0  movw       r0, #0x63f8
00303ef4  movw       r1, #0x6ce0
00303ef8  add        r0, r4
00303efa  add        r1, r4
00303efc  bl         #0x304cb0
00303f00  cmp        r0, #0
00303f02  it         lt
00303f04  poplt      {r4, pc}
00303f06  movw       r0, #0x6cec
00303f0a  ldr        r0, [r4, r0]
00303f0c  pop        {r4, pc}
00303f0e  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303f12  sub.w      sp, sp, #0x264
00303f16  add        r5, sp, #0x24
00303f18  mov        r8, r0
00303f1a  movs       r1, #0
00303f1c  mov.w      r2, #0x240
00303f20  movs       r3, #1
00303f22  movs       r4, #0
00303f24  mov        r0, r5
00303f26  bl         #0x304a16
00303f2a  movs       r0, #2
00303f2c  movs       r1, #0x10
00303f2e  str.w      r4, [r8]
00303f32  strd       r4, r4, [r8, #0x44]
00303f36  strd       r0, r1, [r8, #0x14]
00303f3a  ldr.w      r0, [r8, #0x28]
00303f3e  cmp.w      r0, #0x200
00303f42  blo.w      #0x304362
00303f46  add.w      r6, r5, #0x200
00303f4a  mov        r0, r8
00303f4c  movs       r1, #0xa
00303f4e  strd       r5, r4, [r8, #0x30]
00303f52  mov        r2, r6
00303f54  bl         #0x3043b4
00303f58  cmp        r0, #0
00303f5a  blt.w      #0x304362
00303f5e  movs       r7, #0
00303f60  ldrb.w     r0, [sp, #0x224]
00303f64  cmp        r0, #0x49
00303f66  bne        #0x303fc8
00303f68  ldrb.w     r0, [sp, #0x225]
00303f6c  cmp        r0, #0x44
00303f6e  bne        #0x303fc8
00303f70  ldrb.w     r0, [sp, #0x226]
00303f74  cmp        r0, #0x33
00303f76  bne        #0x303fc8
00303f78  ldrb.w     r0, [sp, #0x22a]
00303f7c  ldrb.w     r3, [sp, #0x22b]
00303f80  ldrb.w     r1, [sp, #0x22c]
00303f84  ldrb.w     r2, [sp, #0x22d]
00303f88  orr.w      r4, r3, r0
00303f8c  orrs       r4, r1
00303f8e  orrs       r4, r2
00303f90  sxtb       r4, r4
00303f92  cmp        r4, #0
00303f94  blt        #0x303fc8
00303f96  lsls       r3, r3, #0xe
00303f98  orr.w      r0, r3, r0, lsl #21
00303f9c  orr.w      r0, r0, r1, lsl #7
00303fa0  orrs       r0, r2
00303fa2  adds       r1, r0, r7
00303fa4  ldr.w      r0, [r8, #0x28]
00303fa8  add.w      r7, r1, #0xa
00303fac  cmp        r0, r7
00303fae  blo.w      #0x304362
00303fb2  mov        r0, r8
00303fb4  bl         #0x304426
00303fb8  mov        r0, r8
00303fba  movs       r1, #0xa
00303fbc  mov        r2, r6
00303fbe  bl         #0x3043b4
00303fc2  cmp        r0, #0xa
00303fc4  bge        #0x303f60
00303fc6  b          #0x304362
00303fc8  addw       r2, r5, #0x20a
00303fcc  mov        r0, r8
00303fce  movs       r1, #2
00303fd0  str.w      r7, [r8, #0x2c]
00303fd4  bl         #0x3043b4
00303fd8  ldr        r0, [sp, #0x224]
00303fda  movw       r1, #0xb275
00303fde  movt       r1, #0x3026
00303fe2  rev        r0, r0
00303fe4  cmp        r0, r1
00303fe6  bne.w      #0x304362
00303fea  ldr.w      r0, [r8, #0x2c]
00303fee  cmp        r0, #0
00303ff0  bne.w      #0x304362
00303ff4  ldr.w      r5, [r8, #0x40]
00303ff8  movs       r1, #0
00303ffa  movs       r2, #0
00303ffc  ldr        r3, [r5, #8]
00303ffe  mov        r0, r5
00304000  blx        r3
00304002  ldr        r7, [r5]
00304004  ldr.w      r0, [r8, #0x30]
00304008  movs       r1, #1
0030400a  mov.w      r2, #0x200
0030400e  mov        r3, r5
00304010  blx        r7
00304012  cmp        r0, #1
00304014  it         ge
00304016  strge.w    r0, [r8, #0x34]
0030401a  mov        r0, r8
0030401c  movs       r1, #0x18
0030401e  ldr.w      r4, [r8, #0x30]
00304022  add.w      r6, r4, #0x200
00304026  mov        r2, r6
00304028  bl         #0x3043b4
0030402c  movw       r1, #0x4d0f
00304030  mov        r0, r6
00304032  movs       r2, #0x10
00304034  movs       r3, #2
00304036  movt       r1, #0x30
0030403a  bl         #0x304a16
0030403e  cmp        r0, #0
00304040  bne.w      #0x304362
00304044  ldr.w      sb, [r4, #0x210]
00304048  mov        r0, r8
0030404a  movs       r1, #6
0030404c  bl         #0x304426
00304050  cmp.w      sb, #0x1f
00304054  blt.w      #0x304362
00304058  movs       r0, #0
0030405a  movw       sl, #0x4d4f
0030405e  movw       fp, #0x4d1f
00304062  movs       r5, #0x1e
00304064  str        r0, [sp, #0x1c]
00304066  movt       sl, #0x30
0030406a  movt       fp, #0x30
0030406e  movs       r0, #0
00304070  str        r0, [sp, #0x18]
00304072  movs       r0, #0
00304074  strd       r6, r0, [sp, #0x10]
00304078  strd       sb, r4, [sp, #8]
0030407c  mov        r0, r8
0030407e  movs       r1, #0x18
00304080  mov        r2, r6
00304082  bl         #0x3043b4
00304086  ldr.w      r0, [r4, #0x210]
0030408a  sub.w      r7, r0, #0x18
0030408e  cmp        r7, #1
00304090  blt.w      #0x304362
00304094  str        r0, [sp, #0x20]
00304096  mov        r0, r6
00304098  mov        r1, sl
0030409a  movs       r2, #0x10
0030409c  movs       r3, #2
0030409e  bl         #0x304a16
003040a2  cmp        r0, #0
003040a4  beq.w      #0x304362
003040a8  mov        r0, r6
003040aa  mov        r1, fp
003040ac  movs       r2, #0x10
003040ae  movs       r3, #2
003040b0  bl         #0x304a16
003040b4  cbz        r0, #0x3040ba
003040b6  adds       r5, #0x18
003040b8  b          #0x3041f6
003040ba  mov        r0, r8
003040bc  movs       r1, #0x20
003040be  bl         #0x304426
003040c2  mov        r0, r8
003040c4  movs       r1, #0x10
003040c6  mov        r2, r6
003040c8  bl         #0x3043b4
003040cc  ldr.w      r0, [r4, #0x200]
003040d0  movs       r1, #8
003040d2  str.w      r0, [r8, #0x1c]
003040d6  mov        r0, r8
003040d8  ldr.w      sl, [r4, #0x208]
003040dc  ldr.w      sb, [r4, #0x20c]
003040e0  bl         #0x304426
003040e4  mov        r0, r8
003040e6  movs       r1, #8
003040e8  mov        r2, r6
003040ea  bl         #0x3043b4
003040ee  ldr.w      r0, [r4, #0x200]
003040f2  movw       r3, #0x2710
003040f6  cmp        sb, r3
003040f8  str        r0, [sp, #0x18]
003040fa  blo        #0x304114
003040fc  movw       r0, #0x1759
00304100  mov.w      lr, #0
00304104  movt       r0, #0xd1b7
00304108  umull      r0, r1, sb, r0
0030410c  lsrs       r2, r1, #0xd
0030410e  mls        sb, r2, r3, sb
00304112  b          #0x30411a
00304114  mov.w      lr, #0
00304118  movs       r2, #0
0030411a  movw       r0, #0x2711
0030411e  movs       r1, #1
00304120  str        r5, [sp, #0x1c]
00304122  subs.w     r0, sl, r0
00304126  sbcs       r0, sb, #0
0030412a  blo        #0x304162
0030412c  movs       r0, #0
0030412e  movw       r4, #0x2710
00304132  movs       r3, #1
00304134  movs       r5, #0
00304136  nop        
00304138  lsls       r6, r5, #1
0030413a  lsls       r0, r0, #1
0030413c  orr.w      r5, r6, r4, lsr #31
00304140  lsls       r6, r4, #1
00304142  rsbs       r4, r1, r4, lsl #1
00304146  orr.w      r0, r0, r3, lsr #31
0030414a  lsl.w      r3, r3, #1
0030414e  sbcs       r4, r5, #0
00304152  blt        #0x30416c
00304154  subs.w     r4, r6, sl
00304158  sbcs.w     r4, r5, sb
0030415c  mov        r4, r6
0030415e  blo        #0x304138
00304160  b          #0x30416c
00304162  movs       r5, #0
00304164  movs       r3, #1
00304166  movw       r6, #0x2710
0030416a  movs       r0, #0
0030416c  subs.w     r4, sl, r6
00304170  mov.w      r1, #0
00304174  sbcs.w     r7, sb, r5
00304178  it         lo
0030417a  movlo      r1, #1
0030417c  adds.w     ip, lr, r3
00304180  adc.w      fp, r2, r0
00304184  cmp        r1, #0
00304186  itttt      eq
00304188  moveq      r2, fp
0030418a  moveq      lr, ip
0030418c  moveq      sb, r7
0030418e  moveq      sl, r4
00304190  lsrs.w     r5, r5, #1
00304194  rrx        r6, r6
00304198  lsrs.w     r0, r0, #1
0030419c  rrx        r3, r3
003041a0  orrs.w     r1, r3, r0
003041a4  bne        #0x30416c
003041a6  ldr        r0, [sp, #0x18]
003041a8  movs       r1, #4
003041aa  sub.w      r0, lr, r0
003041ae  str.w      r0, [r8, #4]
003041b2  mov        r0, r8
003041b4  bl         #0x304426
003041b8  ldr        r6, [sp, #0x10]
003041ba  mov        r0, r8
003041bc  movs       r1, #4
003041be  mov        r2, r6
003041c0  bl         #0x3043b4
003041c4  ldr        r4, [sp, #0xc]
003041c6  movw       sl, #0x4d4f
003041ca  movw       fp, #0x4d1f
003041ce  ldr.w      sb, [sp, #8]
003041d2  movt       sl, #0x30
003041d6  movt       fp, #0x30
003041da  ldr.w      r1, [r4, #0x200]
003041de  mov        r0, r1
003041e0  str        r1, [sp, #0x18]
003041e2  str.w      r1, [r8, #0x20]
003041e6  ldr        r0, [sp, #0x20]
003041e8  sub.w      r7, r0, #0x60
003041ec  ldr        r0, [sp, #0x1c]
003041ee  add.w      r5, r0, #0x60
003041f2  adds       r0, #0x5c
003041f4  str        r0, [sp, #0x1c]
003041f6  movw       r1, #0x4d2f
003041fa  mov        r0, r6
003041fc  movs       r2, #0x10
003041fe  movs       r3, #2
00304200  movt       r1, #0x30
00304204  bl         #0x304a16
00304208  cmp        r0, #0
0030420a  bne        #0x3042be
0030420c  mov        r0, r8
0030420e  movs       r1, #0x18
00304210  mov        r2, r6
00304212  bl         #0x3043b4
00304216  movw       r1, #0x4d3f
0030421a  mov        r0, r6
0030421c  movs       r2, #0x10
0030421e  movs       r3, #2
00304220  movt       r1, #0x30
00304224  bl         #0x304a16
00304228  cmp        r0, #0
0030422a  bne.w      #0x304362
0030422e  mov        r0, r8
00304230  movs       r1, #0x1e
00304232  bl         #0x304426
00304236  mov        r0, r8
00304238  movs       r1, #0x10
0030423a  mov        r2, r6
0030423c  bl         #0x3043b4
00304240  ldrb.w     r0, [r4, #0x200]
00304244  ldrb.w     r1, [r4, #0x201]
00304248  subs       r7, #0x46
0030424a  orr.w      r0, r0, r1, lsl #8
0030424e  str.w      r0, [r8, #0x24]
00304252  ldrb.w     r0, [r4, #0x202]
00304256  str.w      r0, [r8, #0x14]
0030425a  ldrb.w     r0, [r4, #0x204]
0030425e  ldrb.w     r1, [r4, #0x205]
00304262  orr.w      r0, r0, r1, lsl #8
00304266  movw       r1, #0x4dd3
0030426a  movt       r1, #0x1062
0030426e  str.w      r0, [r8, #0x10]
00304272  mov        r2, r1
00304274  umull      r0, r1, r0, r1
00304278  lsrs       r0, r1, #6
0030427a  str.w      r0, [r8, #0xc]
0030427e  ldrb.w     r0, [r4, #0x208]
00304282  ldrb.w     r1, [r4, #0x209]
00304286  orr.w      r0, r0, r1, lsl #8
0030428a  umull      r0, r1, r0, r2
0030428e  lsrs       r0, r1, #3
00304290  str.w      r0, [r8, #8]
00304294  ldrb.w     r0, [r4, #0x20e]
00304298  ldrb.w     r1, [r4, #0x20f]
0030429c  orr.w      r0, r0, r1, lsl #8
003042a0  str.w      r0, [r8, #0x18]
003042a4  add.w      r0, r5, #0x42
003042a8  adds       r5, #0x46
003042aa  str        r0, [sp]
003042ac  ldrb.w     r0, [r4, #0x20c]
003042b0  ldrb.w     r1, [r4, #0x20d]
003042b4  orr.w      r0, r0, r1, lsl #8
003042b8  str        r0, [sp, #4]
003042ba  movs       r0, #1
003042bc  str        r0, [sp, #0x14]
003042be  mov        r0, r8
003042c0  mov        r1, r7
003042c2  bl         #0x304426
003042c6  add        r5, r7
003042c8  cmp        r5, sb
003042ca  blt.w      #0x30407c
003042ce  ldr        r0, [sp, #0x14]
003042d0  cmp        r0, #0
003042d2  beq        #0x304362
003042d4  ldr.w      r1, [r8, #0x24]
003042d8  ldr.w      r0, [r8, #0x2c]
003042dc  add        r0, sb
003042de  bic        r1, r1, #1
003042e2  adds       r0, #0x32
003042e4  cmp.w      r1, #0x160
003042e8  str.w      r0, [r8, #0x2c]
003042ec  bne        #0x304362
003042ee  ldr        r1, [sp, #0x18]
003042f0  ldr.w      r7, [r8, #0x40]
003042f4  movs       r2, #0
003042f6  adds       r5, r0, r1
003042f8  movw       r0, #0x1ff
003042fc  ldr        r3, [r7, #8]
003042fe  bic.w      r1, r5, r0
00304302  mov        r0, r7
00304304  blx        r3
00304306  ldr.w      ip, [r7]
0030430a  ldr.w      r0, [r8, #0x30]
0030430e  movs       r1, #1
00304310  mov.w      r2, #0x200
00304314  mov        r3, r7
00304316  blx        ip
00304318  cmp        r0, #1
0030431a  ittt       ge
0030431c  bfcge      r5, #9, #0x17
00304320  subge      r0, r0, r5
00304322  strge.w    r0, [r8, #0x34]
00304326  movs       r1, #0x1d
00304328  mov        r2, r6
0030432a  mov        r0, r8
0030432c  bl         #0x3043b4
00304330  ldrb       r0, [r6]
00304332  cmp        r0, #0x82
00304334  bne        #0x3043b0
00304336  ldrb.w     r0, [r4, #0x204]
0030433a  cmp        r0, #0x5d
0030433c  bne        #0x3043b0
0030433e  ldrb.w     r0, [r4, #0x203]
00304342  cmp        r0, #0x48
00304344  beq        #0x30436e
00304346  cmp        r0, #0x40
00304348  bne        #0x3043b0
0030434a  ldr        r0, [sp, #4]
0030434c  ldrb.w     r1, [r4, #0x207]
00304350  ldr        r2, [sp, #0x18]
00304352  adds       r0, #0x1c
00304354  add        r1, r0
00304356  cmp        r2, r1
00304358  beq        #0x3043b0
0030435a  ldr        r1, [sp, #0x18]
0030435c  movs       r2, #0x13
0030435e  adds       r1, #1
00304360  b          #0x30437c
00304362  mov.w      r0, #-1
00304366  add.w      sp, sp, #0x264
0030436a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030436e  ldr        r0, [sp, #4]
00304370  ldr        r1, [sp, #0x18]
00304372  adds       r0, #0x1d
00304374  cmp        r1, r0
00304376  beq        #0x3043b0
00304378  ldr        r1, [sp, #0x18]
0030437a  movs       r2, #0x14
0030437c  ldrb       r2, [r6, r2]
0030437e  cmp        r2, #8
00304380  bne        #0x3043b0
00304382  ldr        r2, [sp, #0x18]
00304384  ldr        r3, [sp, #0x1c]
00304386  subs       r0, r2, r0
00304388  ldr        r2, [sp]
0030438a  orr.w      r2, r2, r3, lsl #16
0030438e  str.w      r2, [r8, #0x30]
00304392  ldrd       r2, r3, [r8, #0x20]
00304396  orr        r3, r3, #0x8000
0030439a  subs       r1, r1, r2
0030439c  str.w      r3, [r8, #0x24]
003043a0  ldr        r3, [sp, #4]
003043a2  add        r3, r0
003043a4  orr.w      r0, r3, r0, lsl #24
003043a8  orr.w      r0, r0, r1, lsl #16
003043ac  str.w      r0, [r8, #0x34]
003043b0  movs       r0, #0
003043b2  b          #0x304366
003043b4  push.w     {r4, r5, r6, r7, r8, sb, lr}
003043b8  sub        sp, #4
003043ba  mov        r4, r1
003043bc  cmp        r1, #1
003043be  blt        #0x30441e
003043c0  mov        r6, r0
003043c2  ldr.w      sb, [r0, #0x40]
003043c6  ldr        r0, [r0, #0x30]
003043c8  mov        r8, r2
003043ca  movs       r5, #0
003043cc  ldr        r1, [r6, #0x34]
003043ce  subs       r0, r0, r1
003043d0  add.w      r0, r0, #0x200
003043d4  cmp        r1, #1
003043d6  blt        #0x3043e8
003043d8  ldrb       r1, [r0, r5]
003043da  strb.w     r1, [r8, r5]
003043de  adds       r5, #1
003043e0  ldr        r1, [r6, #0x34]
003043e2  subs       r1, #1
003043e4  b          #0x304412
003043e6  nop        
003043e8  ldr        r0, [r6, #0x30]
003043ea  movs       r1, #0
003043ec  mov.w      r2, #0x200
003043f0  movs       r3, #1
003043f2  bl         #0x304a16
003043f6  ldr.w      r7, [sb]
003043fa  ldr        r0, [r6, #0x30]
003043fc  movs       r1, #1
003043fe  mov.w      r2, #0x200
00304402  mov        r3, sb
00304404  blx        r7
00304406  cmp        r0, #1
00304408  blt        #0x30441a
0030440a  ldrd       r2, r1, [r6, #0x30]
0030440e  add        r1, r0
00304410  subs       r0, r2, r5
00304412  str        r1, [r6, #0x34]
00304414  cmp        r5, r4
00304416  blt        #0x3043d4
00304418  b          #0x30441e
0030441a  mov.w      r4, #-1
0030441e  mov        r0, r4
00304420  add        sp, #4
00304422  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00304426  push       {r4, r5, r6, lr}
00304428  mov        r4, r0
0030442a  ldr        r0, [r0, #0x34]
0030442c  mov        r5, r1
0030442e  cmp        r0, r1
00304430  ble        #0x304436
00304432  subs       r0, r0, r5
00304434  b          #0x30446c
00304436  subs       r0, r5, r0
00304438  movw       r1, #0x1ff
0030443c  ldr        r6, [r4, #0x40]
0030443e  bic.w      r1, r0, r1
00304442  cbz        r1, #0x30444c
00304444  ldr        r3, [r6, #8]
00304446  mov        r0, r6
00304448  movs       r2, #1
0030444a  blx        r3
0030444c  ldr        r0, [r4, #0x30]
0030444e  ldr.w      ip, [r6]
00304452  movs       r1, #1
00304454  mov.w      r2, #0x200
00304458  mov        r3, r6
0030445a  blx        ip
0030445c  cmp        r0, #1
0030445e  it         lt
00304460  poplt      {r4, r5, r6, pc}
00304462  ldr        r1, [r4, #0x34]
00304464  subs       r1, r5, r1
00304466  bfc        r1, #9, #0x17
0030446a  subs       r0, r0, r1
0030446c  str        r0, [r4, #0x34]
0030446e  pop        {r4, r5, r6, pc}
00304470  push.w     {r4, r5, r6, r7, r8, sb, lr}
00304474  sub        sp, #0x14
00304476  ldr        r5, [r1, #0x4c]
00304478  mov        r6, r1
0030447a  mov        r8, r0
0030447c  movs       r1, #0
0030447e  movw       r2, #0xaf10
00304482  movs       r3, #1
00304484  movs       r4, #0
00304486  mov        r0, r5
00304488  bl         #0x304a16
0030448c  ldr        r0, [r6, #0x64]
0030448e  movw       r1, #0x63f4
00304492  str        r0, [r5, r1]
00304494  movs       r0, #6
00304496  strd       r4, r0, [sp, #8]
0030449a  add        r0, sp, #8
0030449c  bl         #0x303e10
003044a0  cbz        r0, #0x3044ac
003044a2  mvn        r0, #2
003044a6  add        sp, #0x14
003044a8  pop.w      {r4, r5, r6, r7, r8, sb, pc}
003044ac  ldr        r7, [r6, #0x40]
003044ae  movw       r0, #0x6630
003044b2  str        r7, [r5, r0]
003044b4  ldr        r0, [r6, #0xc]
003044b6  cmp        r0, #0
003044b8  ble        #0x304536
003044ba  movw       r0, #0x63f8
003044be  movs       r1, #0
003044c0  movs       r2, #0
003044c2  mov.w      sb, #0
003044c6  adds       r4, r5, r0
003044c8  movs       r0, #2
003044ca  str        r0, [r6]
003044cc  mov        r0, r7
003044ce  ldr        r3, [r7, #8]
003044d0  blx        r3
003044d2  ldr        r0, [r6, #0x7c]
003044d4  movw       r1, #0x63f0
003044d8  movs       r2, #0
003044da  movs       r3, #0
003044dc  str        r0, [r5, r1]
003044de  movw       r1, #0x6c78
003044e2  ldr        r0, [r6, #0x28]
003044e4  str.w      sb, [r5, r1]
003044e8  movw       r1, #0x68cc
003044ec  str        r0, [r5, r1]
003044ee  movw       r1, #0x6c7c
003044f2  ldr        r0, [r6, #4]
003044f4  str        r0, [r5, r1]
003044f6  mov        r0, r4
003044f8  movs       r1, #0
003044fa  str.w      sb, [sp]
003044fe  bl         #0x304cba
00304502  cmp        r0, #0
00304504  blt        #0x3044a2
00304506  movw       r1, #0x6650
0030450a  movw       r0, #0x6654
0030450e  ldr        r1, [r5, r1]
00304510  ldr        r0, [r5, r0]
00304512  subs       r1, #1
00304514  sbcs       r0, r0, #0
00304518  blt        #0x3044a2
0030451a  movw       r0, #0x6638
0030451e  ldr        r0, [r5, r0]
00304520  add.w      r1, r0, #8
00304524  mov        r0, r5
00304526  bl         #0x304cc4
0030452a  cmp        r0, #0
0030452c  blt        #0x3044a2
0030452e  movs       r0, #0
00304530  str.w      r5, [r8]
00304534  b          #0x3044a6
00304536  ldr        r3, [r7, #8]
00304538  mov        r0, r7
0030453a  movs       r1, #0
0030453c  movs       r2, #2
0030453e  blx        r3
00304540  ldr        r2, [r7, #0xc]
00304542  mov        r0, r7
00304544  movs       r1, #1
00304546  blx        r2
00304548  str        r0, [r6, #0x28]
0030454a  mov        r0, r7
0030454c  movs       r1, #0
0030454e  movs       r2, #0
00304550  ldr        r3, [r7, #8]
00304552  blx        r3
00304554  mov        r0, r6
00304556  bl         #0x303f0e
0030455a  cmp        r0, #0
0030455c  bne        #0x3044a2
0030455e  b          #0x3044ba
00304560  bx         lr
00304562  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00304566  movw       r8, #0x6bd0
0030456a  movs       r4, #0
0030456c  movw       sb, #0x6cdc
00304570  movw       sl, #0x66c0
00304574  movw       r7, #0x66bc
00304578  mov        r5, r0
0030457a  movw       r6, #0x66b8
0030457e  movs       r1, #0
00304580  movs       r2, #0
00304582  str.w      r4, [r0, r8]
00304586  strb.w     r4, [r0, sb]
0030458a  str.w      r4, [r0, sl]
0030458e  str        r4, [r0, r7]
00304590  movw       r0, #0x6630
00304594  ldr        r0, [r5, r0]
00304596  str        r4, [r5, r6]
00304598  str        r4, [r5, #0x14]
0030459a  ldr        r3, [r0, #8]
0030459c  blx        r3
0030459e  movw       r0, #0x642c
003045a2  str        r4, [r5, r0]
003045a4  movw       r0, #0x6428
003045a8  str        r4, [r5, r0]
003045aa  movw       r0, #0x6424
003045ae  str        r4, [r5, r0]
003045b0  mov        r0, r5
003045b2  bl         #0x304cce
003045b6  movw       r0, #0x6c78
003045ba  movs       r1, #0
003045bc  movs       r3, #0
003045be  ldr        r2, [r5, r0]
003045c0  movw       r0, #0x63f8
003045c4  add        r0, r5
003045c6  bl         #0x304cd8
003045ca  adds       r0, #2
003045cc  str.w      r4, [r5, r8]
003045d0  strb.w     r4, [r5, sb]
003045d4  str.w      r4, [r5, sl]
003045d8  str        r4, [r5, r7]
003045da  str        r4, [r5, r6]
003045dc  it         eq
003045de  mvneq      r4, #2
003045e2  mov        r0, r4
003045e4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003045e8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003045ec  sub        sp, #0x6c
003045ee  mov        r5, r0
003045f0  ldrh.w     r0, [r0, #0x33a]
003045f4  ldr.w      sl, [r1, #0x10]
003045f8  movs       r4, #0
003045fa  mov        r7, r1
003045fc  str        r0, [sp, #8]
003045fe  movw       r0, #0x8f0c
00304602  str.w      r4, [sl, #0xc]
00304606  add        r0, r5
00304608  str        r0, [sp, #0x60]
0030460a  movw       r0, #0x6f0c
0030460e  add        r0, r5
00304610  str        r0, [sp, #0x5c]
00304612  movw       r0, #0x66c8
00304616  add        r0, r5
00304618  str        r0, [sp, #0x3c]
0030461a  movw       r0, #0x6424
0030461e  add        r0, r5
00304620  str        r0, [sp, #0x38]
00304622  movw       r0, #0x6698
00304626  add        r0, r5
00304628  str        r0, [sp, #0x34]
0030462a  movw       r0, #0x6cdc
0030462e  add        r0, r5
00304630  str        r0, [sp, #0x2c]
00304632  movw       r0, #0x66c0
00304636  add        r0, r5
00304638  str        r0, [sp, #0x28]
0030463a  movw       r0, #0x66bc
0030463e  add        r0, r5
00304640  str        r0, [sp, #0x24]
00304642  movw       r0, #0x66b8
00304646  add        r0, r5
00304648  str        r0, [sp, #0x20]
0030464a  movw       r0, #0x63f0
0030464e  add        r0, r5
00304650  str        r0, [sp, #0x64]
00304652  movw       r0, #0x6cd0
00304656  add        r0, r5
00304658  str        r0, [sp, #0x30]
0030465a  movw       r0, #0x6ccc
0030465e  add        r0, r5
00304660  str        r0, [sp, #0x18]
00304662  movw       r0, #0x6cec
00304666  add.w      fp, r5, r0
0030466a  movw       r0, #0x6bd0
0030466e  add        r0, r5
00304670  str        r0, [sp, #0x58]
00304672  movw       r0, #0x6638
00304676  add        r0, r5
00304678  str        r0, [sp, #0x40]
0030467a  movw       r0, #0x68cc
0030467e  add        r0, r5
00304680  str        r0, [sp, #0x44]
00304682  movw       r0, #0x6428
00304686  add        r0, r5
00304688  str        r0, [sp, #0x48]
0030468a  movw       r0, #0x63f8
0030468e  add        r0, r5
00304690  str        r0, [sp, #0x1c]
00304692  strd       sl, r1, [sp, #0xc]
00304696  nop        
00304698  ldr        r0, [sp, #0x44]
0030469a  ldr        r1, [sp, #0x48]
0030469c  ldr        r0, [r0]
0030469e  ldr        r1, [r1]
003046a0  cmp        r1, r0
003046a2  bge.w      #0x30493a
003046a6  ldr        r0, [sp, #0x58]
003046a8  ldr.w      sb, [r0]
003046ac  ldr        r0, [sp, #0x40]
003046ae  ldr.w      r8, [r0]
003046b2  add.w      r6, r8, #8
003046b6  nop        
003046b8  mov        r0, r5
003046ba  mov        r1, r6
003046bc  movs       r2, #0
003046be  add        r3, sp, #0x68
003046c0  str        r4, [sp, #0x68]
003046c2  strd       r4, sb, [sp]
003046c6  bl         #0x304ce2
003046ca  cmp        r0, #0
003046cc  blt.w      #0x3048d6
003046d0  ldr        r2, [sp, #0x68]
003046d2  cmp        r2, #1
003046d4  bge        #0x3046e0
003046d6  ldr.w      r1, [fp]
003046da  cmp        sb, r1
003046dc  blt        #0x3046b8
003046de  b          #0x3048d6
003046e0  add        sb, r0
003046e2  cmp        r0, #1
003046e4  itt        ge
003046e6  ldrge      r1, [sp, #0x58]
003046e8  strge.w    sb, [r1]
003046ec  ldr.w      ip, [r8, #0x1c]
003046f0  cmp.w      ip, #1
003046f4  beq.w      #0x304804
003046f8  cmp.w      ip, #2
003046fc  bne.w      #0x30489a
00304700  ldr        r1, [sp, #0x18]
00304702  cmp        r2, #4
00304704  ldr.w      lr, [r1]
00304708  blt.w      #0x3048a2
0030470c  ldr        r1, [sp, #0x30]
0030470e  movs       r6, #0
00304710  str.w      lr, [sp, #0x4c]
00304714  str.w      lr, [sp, #0x14]
00304718  ldr        r3, [r1]
0030471a  ldr        r1, [sp, #8]
0030471c  add.w      r7, lr, r1, lsl #1
00304720  add.w      r1, r3, r1, lsl #1
00304724  mov        sl, r3
00304726  str        r7, [sp, #0x54]
00304728  str        r1, [sp, #0x50]
0030472a  nop        
0030472c  ldr        r1, [sp, #0x54]
0030472e  ldrsh.w    r7, [r1, r6, lsl #1]
00304732  ldr        r1, [sp, #0x64]
00304734  ldr        r1, [r1]
00304736  cmp        r1, #0x10
00304738  bne        #0x304748
0030473a  cmp.w      r7, #0x4000
0030473e  blt        #0x304754
00304740  movw       r1, #0x7fff
00304744  b          #0x304764
00304746  nop        
00304748  cmp.w      r7, #0x4000
0030474c  blt        #0x304780
0030474e  movw       r1, #0x7fff
00304752  b          #0x304790
00304754  movw       r1, #0x8000
00304758  cmn.w      r7, #0x4000
0030475c  movt       r1, #0xffff
00304760  it         ge
00304762  lslge      r1, r7, #1
00304764  ldr        r7, [sp, #0x5c]
00304766  str.w      r1, [r7, r6, lsl #2]
0030476a  strh       r1, [lr], #2
0030476e  ldr        r1, [sp, #0x50]
00304770  ldrsh.w    r1, [r1, r6, lsl #1]
00304774  cmp.w      r1, #0x4000
00304778  blt        #0x3047b4
0030477a  movw       r7, #0x7fff
0030477e  b          #0x3047c4
00304780  movw       r1, #0x8000
00304784  cmn.w      r7, #0x4000
00304788  movt       r1, #0xffff
0030478c  it         ge
0030478e  lslge      r1, r7, #1
00304790  ldr        r2, [sp, #0x5c]
00304792  str.w      r1, [r2, r6, lsl #2]
00304796  ldr        r2, [sp, #0x4c]
00304798  lsls       r1, r1, #0x10
0030479a  str        r1, [r2], #4
0030479e  ldr        r1, [sp, #0x50]
003047a0  str        r2, [sp, #0x4c]
003047a2  ldrsh.w    r2, [r1, r6, lsl #1]
003047a6  cmp.w      r2, #0x4000
003047aa  blt        #0x3047d0
003047ac  movw       r1, #0x7fff
003047b0  b          #0x3047e0
003047b2  nop        
003047b4  movw       r7, #0x8000
003047b8  cmn.w      r1, #0x4000
003047bc  movt       r7, #0xffff
003047c0  it         ge
003047c2  lslge      r7, r1, #1
003047c4  ldr        r1, [sp, #0x60]
003047c6  str.w      r7, [r1, r6, lsl #2]
003047ca  strh       r7, [r3], #2
003047ce  b          #0x3047ee
003047d0  movw       r1, #0x8000
003047d4  cmn.w      r2, #0x4000
003047d8  movt       r1, #0xffff
003047dc  it         ge
003047de  lslge      r1, r2, #1
003047e0  ldr        r2, [sp, #0x60]
003047e2  str.w      r1, [r2, r6, lsl #2]
003047e6  lsls       r1, r1, #0x10
003047e8  str        r1, [sl], #4
003047ec  ldr        r2, [sp, #0x68]
003047ee  add.w      r1, r2, r2, lsr #31
003047f2  ldr.w      ip, [r8, #0x1c]
003047f6  adds       r6, #1
003047f8  asrs       r1, r1, #1
003047fa  sdiv       r1, r1, ip
003047fe  cmp        r6, r1
00304800  blt        #0x30472c
00304802  b          #0x3048b2
00304804  ldr        r1, [sp, #0x18]
00304806  cmp        r2, #2
00304808  ldr        r7, [r1]
0030480a  str        r7, [sp, #0x14]
0030480c  blt        #0x3048a8
0030480e  ldr        r1, [sp, #8]
00304810  movs       r3, #0
00304812  mov        sl, r7
00304814  add.w      lr, r7, r1, lsl #1
00304818  ldr        r6, [sp, #0x64]
0030481a  ldrsh.w    r1, [lr, r3, lsl #1]
0030481e  ldr        r6, [r6]
00304820  cmp        r6, #0x10
00304822  bne        #0x304830
00304824  cmp.w      r1, #0x4000
00304828  blt        #0x30483c
0030482a  movw       r6, #0x7fff
0030482e  b          #0x30484c
00304830  cmp.w      r1, #0x4000
00304834  blt        #0x304860
00304836  movw       r2, #0x7fff
0030483a  b          #0x304870
0030483c  movw       r6, #0x8000
00304840  cmn.w      r1, #0x4000
00304844  movt       r6, #0xffff
00304848  it         ge
0030484a  lslge      r6, r1, #1
0030484c  ldr        r1, [sp, #0x5c]
0030484e  str.w      r6, [r1, r3, lsl #2]
00304852  ldr        r1, [sp, #0x60]
00304854  str.w      r6, [r1, r3, lsl #2]
00304858  strh       r6, [r7], #2
0030485c  b          #0x304884
0030485e  nop        
00304860  movw       r2, #0x8000
00304864  cmn.w      r1, #0x4000
00304868  movt       r2, #0xffff
0030486c  it         ge
0030486e  lslge      r2, r1, #1
00304870  ldr        r1, [sp, #0x5c]
00304872  str.w      r2, [r1, r3, lsl #2]
00304876  ldr        r1, [sp, #0x60]
00304878  str.w      r2, [r1, r3, lsl #2]
0030487c  lsls       r1, r2, #0x10
0030487e  str        r1, [sl], #4
00304882  ldr        r2, [sp, #0x68]
00304884  add.w      r1, r2, r2, lsr #31
00304888  ldr.w      ip, [r8, #0x1c]
0030488c  adds       r3, #1
0030488e  asrs       r1, r1, #1
00304890  sdiv       r1, r1, ip
00304894  cmp        r3, r1
00304896  blt        #0x304818
00304898  b          #0x3048ae
0030489a  ldr        r1, [sp, #0x18]
0030489c  ldr.w      lr, [r1]
003048a0  b          #0x3048ba
003048a2  mov.w      ip, #2
003048a6  b          #0x3048ba
003048a8  mov.w      ip, #1
003048ac  movs       r2, #1
003048ae  lsls       r2, r2, #1
003048b0  str        r2, [sp, #0x68]
003048b2  ldrd       sl, r7, [sp, #0xc]
003048b6  ldr.w      lr, [sp, #0x14]
003048ba  ldr        r1, [sp, #0x30]
003048bc  str.w      lr, [sl]
003048c0  ldr        r1, [r1]
003048c2  strd       r1, ip, [sl, #4]
003048c6  asrs       r1, r2, #0x1f
003048c8  add.w      r1, r2, r1, lsr #30
003048cc  ldr        r2, [sp, #0x64]
003048ce  asrs       r1, r1, #2
003048d0  ldr        r2, [r2]
003048d2  strd       r1, r2, [sl, #0xc]
003048d6  ldr.w      r1, [fp]
003048da  cmp        sb, r1
003048dc  itt        ge
003048de  ldrge      r1, [sp, #0x58]
003048e0  strge      r4, [r1]
003048e2  cmp        r0, #0
003048e4  blt        #0x304908
003048e6  ldr        r0, [sp, #0x34]
003048e8  ldr        r1, [sp, #0x48]
003048ea  ldr        r0, [r0]
003048ec  str        r0, [r7, #4]
003048ee  ldr        r1, [r1]
003048f0  str        r1, [r7, #0x18]
003048f2  ldr        r1, [sp, #0x38]
003048f4  ldr        r1, [r1]
003048f6  str        r0, [r7, #0x1c]
003048f8  ldr        r0, [sp, #0x3c]
003048fa  str        r1, [r7, #0x14]
003048fc  ldr        r0, [r0]
003048fe  str        r0, [r7, #0x20]
00304900  ldr.w      r1, [sl, #0xc]
00304904  b          #0x304930
00304906  nop        
00304908  adds       r0, #1
0030490a  beq        #0x30493a
0030490c  ldr        r0, [sp, #0x1c]
0030490e  bl         #0x304cec
00304912  ldr        r2, [sp, #0x58]
00304914  movs       r1, #0
00304916  cmp        r0, #0
00304918  str        r1, [r2]
0030491a  ldr        r2, [sp, #0x20]
0030491c  str        r1, [r2]
0030491e  ldr        r2, [sp, #0x24]
00304920  str        r1, [r2]
00304922  ldr        r2, [sp, #0x28]
00304924  str        r1, [r2]
00304926  ldr        r2, [sp, #0x2c]
00304928  strb       r1, [r2]
0030492a  str.w      r1, [sl, #0xc]
0030492e  bne        #0x30493c
00304930  cmp        r1, #0
00304932  beq.w      #0x304698
00304936  movs       r0, #0
00304938  b          #0x30493c
0030493a  movs       r0, #1
0030493c  add        sp, #0x6c
0030493e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304942  ldr        r2, [r1, #0x1c]
00304944  cmp.w      r2, #-1
00304948  bgt        #0x304954
0030494a  movw       r3, #0x6c7c
0030494e  ldr        r3, [r0, r3]
00304950  add        r2, r3
00304952  str        r2, [r1, #0x1c]
00304954  str        r2, [r1, #4]
00304956  movw       r1, #0x6c78
0030495a  str        r2, [r0, r1]
0030495c  bx         lr
0030495e  push       {r4, lr}
00304960  movs       r1, #0
00304962  movs       r2, #0x1c
00304964  movs       r3, #1
00304966  mov        r4, r0
00304968  bl         #0x304a16
0030496c  movw       r0, #0x107c
00304970  str        r0, [r4, #0xc]
00304972  movw       r0, #0xaf10
00304976  str        r0, [r4]
00304978  pop        {r4, pc}
0030497a  movw       r1, #0x4cfc
0030497e  movs       r2, #0x13
00304980  movt       r1, #0x30
00304984  b.w        #0x304b60
00304988  push       {r4, lr}
0030498a  cmp        r1, #9
0030498c  bhi        #0x3049fa
0030498e  mov        r4, r2
00304990  tbb        [pc, r1]
00304994  adds       r3, #5
00304996  lsrs       r3, r6, #4
00304998  asrs       r4, r1, #0x20
0030499a  subs       r3, r6, #0
0030499c  cmp        r3, #0x33
0030499e  mov        r1, r4
003049a0  pop.w      {r4, lr}
003049a4  b          #0x304470
003049a6  pop.w      {r4, lr}
003049aa  b          #0x304562
003049ac  mov        r1, r4
003049ae  pop.w      {r4, lr}
003049b2  b          #0x3045e8
003049b4  ldr        r1, [r4, #0x1c]
003049b6  cmp.w      r1, #-1
003049ba  bgt        #0x3049c6
003049bc  movw       r2, #0x6c7c
003049c0  ldr        r2, [r0, r2]
003049c2  add        r1, r2
003049c4  str        r1, [r4, #0x1c]
003049c6  movw       r2, #0x6c78
003049ca  str        r1, [r4, #4]
003049cc  str        r1, [r0, r2]
003049ce  b          #0x3049fa
003049d0  mov        r0, r4
003049d2  movs       r1, #0
003049d4  movs       r2, #0x1c
003049d6  movs       r3, #1
003049d8  bl         #0x304a16
003049dc  movw       r0, #0x107c
003049e0  str        r0, [r4, #0xc]
003049e2  movw       r0, #0xaf10
003049e6  str        r0, [r4]
003049e8  b          #0x3049fa
003049ea  movw       r1, #0x4cfc
003049ee  mov        r0, r4
003049f0  movs       r2, #0x13
003049f2  movt       r1, #0x30
003049f6  bl         #0x304b60
003049fa  movs       r0, #0
003049fc  pop        {r4, pc}
003049fe  movs       r0, r0
00304a00  svc        #0xf
00304a02  svc        #0xb
00304a04  svc        #0x41
00304a06  svc        #0x11
00304a08  svc        #6
00304a0a  svc        #2
00304a0c  svc        #0x41
00304a0e  svc        #0x40
00304a10  svc        #0x40
00304a12  svc        #0x42
00304a14  svc        #0x40
00304a16  svc        #0x10
00304a18  svc        #7
00304a1a  svc        #9
00304a1c  svc        #0xa
00304a1e  svc        #8
00304a20  svc        #1
00304a22  svc        #0x41
00304a24  svc        #0x43
00304a26  svc        #0x45
00304a28  svc        #0
00304a2a  orrs.w     ip, r3, r2
00304a2e  beq.w      #0x304b04
00304a32  push.w     {r4, r5, r6, r7, r8, sb, fp, lr}
00304a36  mov.w      r6, #0
00304a3a  cmp        r3, #0
00304a3c  itttt      ne
00304a3e  clzne      r5, r3
00304a42  lslne.w    r4, r3, r5
00304a46  lsrne.w    r6, r4, r5
00304a4a  eorne      r6, r3
00304a4c  itee       ne
00304a4e  orrne      r6, r2
00304a50  clzeq      r5, r2
00304a54  lsleq.w    r4, r2, r5
00304a58  rsb.w      r5, r5, #0x20
00304a5c  ittt       ne
00304a5e  lsrne.w    ip, r2, r5
00304a62  orrne.w    r4, r4, ip
00304a66  addne      r5, #0x20
00304a68  orrs.w     ip, r6, r4, lsl #16
00304a6c  lsr.w      r4, r4, #0x10
00304a70  it         ne
00304a72  addne      r4, r4, #1
00304a74  mov.w      r8, #0
00304a78  mov.w      sb, #0
00304a7c  cmp        r0, r2
00304a7e  sbcs.w     ip, r1, r3
00304a82  blo        #0x304af8
00304a84  cmp        r1, #0
00304a86  ittee      ne
00304a88  clzne      r7, r1
00304a8c  lslne.w    r6, r1, r7
00304a90  clzeq      r7, r0
00304a94  lsleq.w    r6, r0, r7
00304a98  rsb.w      r7, r7, #0x20
00304a9c  ittt       ne
00304a9e  lsrne.w    ip, r0, r7
00304aa2  orrne.w    r6, r6, ip
00304aa6  addne      r7, #0x20
00304aa8  udiv       ip, r6, r4
00304aac  sub.w      r7, r7, r5
00304ab0  subs       r7, #0x10
00304ab2  and        fp, r7, #0x1f
00304ab6  rsb.w      r6, fp, #0x20
00304aba  lsr.w      r6, ip, r6
00304abe  lsl.w      fp, ip, fp
00304ac2  itt        mi
00304ac4  movmi      fp, r6
00304ac6  movmi      r6, #0
00304ac8  cmp        r7, #0x20
00304aca  itt        ge
00304acc  movge      r6, fp
00304ace  movge.w    fp, #0
00304ad2  orrs.w     ip, fp, r6
00304ad6  it         eq
00304ad8  moveq.w    fp, #1
00304adc  adds.w     sb, sb, fp
00304ae0  adc.w      r8, r8, r6
00304ae4  umull      r7, ip, fp, r2
00304ae8  mla        ip, r6, r2, ip
00304aec  mla        ip, fp, r3, ip
00304af0  subs       r0, r0, r7
00304af2  sbcs.w     r1, r1, ip
00304af6  b          #0x304a7c
00304af8  mov        r3, r1
00304afa  mov        r2, r0
00304afc  mov        r1, r8
00304afe  mov        r0, sb
00304b00  pop.w      {r4, r5, r6, r7, r8, sb, fp, pc}
00304b04  push       {r0, r1, r4, lr}
00304b06  mov.w      r0, #0
00304b0a  mov.w      r1, #0
00304b0e  nop.w      
00304b12  pop.w      {r2, r3, r4, lr}
00304b16  bx         lr
00304b18  push       {r4, lr}
00304b1a  asrs       r4, r1, #1
00304b1c  eor.w      r4, r4, r3, lsr #1
00304b20  bpl        #0x304b2c
00304b22  rsbs       r0, r0, #0
00304b24  rsb.w      r1, r1, #0
00304b28  it         lo
00304b2a  sublo      r1, r1, #1
00304b2c  tst        r3, r3
00304b2e  bpl        #0x304b3a
00304b30  rsbs       r2, r2, #0
00304b32  rsb.w      r3, r3, #0
00304b36  it         lo
00304b38  sublo      r3, r3, #1
00304b3a  bl         #0x304a2a
00304b3e  tst.w      r4, #0x40000000
00304b42  beq        #0x304b4e
00304b44  rsbs       r0, r0, #0
00304b46  rsb.w      r1, r1, #0
00304b4a  it         lo
00304b4c  sublo      r1, r1, #1
00304b4e  tst.w      r4, #-0x80000000
00304b52  beq        #0x304b5e
00304b54  rsbs       r2, r2, #0
00304b56  rsb.w      r3, r3, #0
00304b5a  it         lo
00304b5c  sublo      r3, r3, #1
00304b5e  pop        {r4, pc}
00304b60  cmp        r2, #3
00304b62  bls.w      #0x304bc6
00304b66  ands       ip, r0, #3
00304b6a  beq.w      #0x304b98
00304b6e  ldrb       r3, [r1], #1
00304b72  cmp.w      ip, #2
00304b76  add        r2, ip
00304b78  it         ls
00304b7a  ldrbls     ip, [r1], #1
00304b7e  strb       r3, [r0], #1
00304b82  it         lo
00304b84  ldrblo     r3, [r1], #1
00304b88  sub.w      r2, r2, #4
00304b8c  it         ls
00304b8e  strbls     ip, [r0], #1
00304b92  it         lo
00304b94  strblo     r3, [r0], #1
00304b98  ands       r3, r1, #3
00304b9c  beq.w      #0x304c38
00304ba0  subs       r2, #8
00304ba2  blo.w      #0x304bb6
00304ba6  ldr        r3, [r1], #4
00304baa  subs       r2, #8
00304bac  ldr        ip, [r1], #4
00304bb0  stm.w      r0!, {r3, ip}
00304bb4  b          #0x304ba2
00304bb6  adds       r2, r2, #4
00304bb8  itt        pl
00304bba  ldrpl      r3, [r1], #4
00304bbe  strpl      r3, [r0], #4
00304bc2  nop.w      
00304bc6  lsls       r2, r2, #0x1f
00304bc8  itt        hs
00304bca  ldrbhs     r3, [r1], #1
00304bce  ldrbhs     ip, [r1], #1
00304bd2  it         mi
00304bd4  ldrbmi     r2, [r1], #1
00304bd8  itt        hs
00304bda  strbhs     r3, [r0], #1
00304bde  strbhs     ip, [r0], #1
00304be2  it         mi
00304be4  strbmi     r2, [r0], #1
00304be8  bx         lr
00304bea  mov.w      r2, #0
00304bee  push       {lr}
00304bf0  mov        r3, r2
00304bf2  mov        ip, r2
00304bf4  mov        lr, r2
00304bf6  subs       r1, #0x20
00304bf8  ittt       hs
00304bfa  stmhs.w    r0!, {r2, r3, ip, lr}
00304bfe  stmhs.w    r0!, {r2, r3, ip, lr}
00304c02  subshs.w   r1, r1, #0x20
00304c06  bhs.w      #0x304bf8
00304c0a  lsls       r1, r1, #0x1c
00304c0c  it         hs
00304c0e  stmhs.w    r0!, {r2, r3, ip, lr}
00304c12  it         mi
00304c14  stmmi      r0!, {r2, r3}
00304c16  ldr        lr, [sp], #4
00304c1a  lsls       r1, r1, #2
00304c1c  it         hs
00304c1e  strhs      r2, [r0], #4
00304c22  it         eq
00304c24  bxeq       lr
00304c26  it         mi
00304c28  strhmi     r2, [r0], #2
00304c2c  tst.w      r1, #0x40000000
00304c30  it         ne
00304c32  strbne     r2, [r0], #1
00304c36  bx         lr
00304c38  push       {r4, lr}
00304c3a  subs       r2, #0x20
00304c3c  blo.w      #0x304c56
00304c40  ldm.w      r1!, {r3, r4, ip, lr}
00304c44  stm.w      r0!, {r3, r4, ip, lr}
00304c48  ldm.w      r1!, {r3, r4, ip, lr}
00304c4c  stm.w      r0!, {r3, r4, ip, lr}
00304c50  subs       r2, #0x20
00304c52  bhs.w      #0x304c40
00304c56  lsls.w     ip, r2, #0x1c
00304c5a  itt        hs
00304c5c  ldmhs.w    r1!, {r3, r4, ip, lr}
00304c60  stmhs.w    r0!, {r3, r4, ip, lr}
00304c64  itt        mi
00304c66  ldmmi      r1!, {r3, r4}
00304c68  stmmi      r0!, {r3, r4}
00304c6a  pop.w      {r4, lr}
00304c6e  lsls.w     ip, r2, #0x1e
00304c72  itt        hs
00304c74  ldrhs      r3, [r1], #4
00304c78  strhs      r3, [r0], #4
00304c7c  it         eq
00304c7e  bxeq       lr
00304c80  lsls       r2, r2, #0x1f
00304c82  it         hs
00304c84  ldrhhs     r3, [r1], #2
00304c88  it         mi
00304c8a  ldrbmi     r2, [r1], #1
00304c8e  it         hs
00304c90  strhhs     r3, [r0], #2
00304c94  it         mi
00304c96  strbmi     r2, [r0], #1
00304c9a  bx         lr
00304c9c  movw       ip, #0xa53d
00304ca0  movt       ip, #0x1b00
00304ca4  bx         ip
00304ca6  movw       ip, #0xa50d
00304caa  movt       ip, #0x1b00
00304cae  bx         ip
00304cb0  movw       ip, #0xacf7
00304cb4  movt       ip, #0x1b00
00304cb8  bx         ip
00304cba  movw       ip, #0xacf1
00304cbe  movt       ip, #0x1b00
00304cc2  bx         ip
00304cc4  movw       ip, #0xbeff
00304cc8  movt       ip, #0x1b00
00304ccc  bx         ip
00304cce  movw       ip, #0xd83f
00304cd2  movt       ip, #0x1b00
00304cd6  bx         ip
00304cd8  movw       ip, #0xaa5d
00304cdc  movt       ip, #0x1b00
00304ce0  bx         ip
00304ce2  movw       ip, #0xd68b
00304ce6  movt       ip, #0x1b00
00304cea  bx         ip
00304cec  movw       ip, #0xaa03
00304cf0  movt       ip, #0x1b00
00304cf4  bx         ip
00304cf6  adds       r1, #0x32
00304cf8  ldr        r5, [r6, r0]
00304cfa  movs       r0, r0
00304cfc  adds       r1, #0x56
00304cfe  adds       r0, #0x2e
00304d00  adds       r0, #0x2e
00304d02  adds       r2, #0x28
00304d04  adds       r2, #0x30
00304d06  cmp        r5, #0x30
00304d08  adds       r4, #0x30
00304d0a  adds       r1, #0x2d
00304d0c  cmp        r1, #0x36
00304d0e  adds       r0, #0
00304d10  sxth       r6, r4
00304d12  ldrh       r5, [r6, #0x32]
00304d14  ldm        r7!, {r1, r2, r5, r6}
00304d16  adr        r6, #0x44
00304d18  lsls       r1, r3, #3
00304d1a  lsls       r2, r5, #2
00304d1c  ldm        r6, {r1, r5, r6}
00304d1e  adr        r1, #0x1b0
00304d20  add        r3, sp, #0x370
00304d22  blxns      r1
00304d24  ldm        r7, {r0, r3, r5, r7}
00304d26  ldrh       r1, [r2, #0x30]
00304d28  lsls       r4, r4, #3
00304d2a  lsrs       r0, r0, #0x13
00304d2c  strh       r0, [r4, r4]
00304d2e  str        r1, [sp, #0x194]
00304d30  bgt        #0x304d42
00304d32  .data      ; b7b7
00304d34  ldm        r7, {r0, r3, r5, r7}
00304d36  ldrh       r1, [r2, #0x30]
00304d38  lsls       r6, r4, #3
00304d3a  lsrs       r0, r0, #0x13
00304d3c  strh       r0, [r4, r4]
00304d3e  eors       r5, r4
00304d40  ldr        r6, [r3, #0x18]
00304d42  ldr        r5, [pc, #0x3e0]
00304d44  ldm        r7!, {r0, r1, r3, r4, r6}
00304d46  add        r0, sp, #0x44
00304d48  lsls       r5, r7, #3
00304d4a  ldrsh      r0, [r0, r6]
00304d4c  add        r4, fp
00304d4e  .data      ; 2bfb
00304d50  asrs       r3, r6, #6
00304d52  movs       r3, #0x22
00304d54  bhs        #0x304cd2
00304d56  push       {r0, r4}
00304d58  lsls       r7, r6, #2
00304d5a  ldm        r1!, {r5, r7}
00304d5c  mrrc2      p0, #6, r0, r5, c14
00304d60  .data      ; a0f0
00304d62  ldrb       r7, [r7, #0x1f]
00304d64  movs       r1, r0
00304d66  movs       r0, r0
