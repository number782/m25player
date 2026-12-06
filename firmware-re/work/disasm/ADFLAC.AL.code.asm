; ADFLAC.AL  code seg file=0x1000..0x1d68 runtime=0x303e00..0x304b68 mode=arm32 insns=1174 skipped=0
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
00303e20  bl         #0x304b08
00303e24  add        r0, sp, #4
00303e26  movs       r1, #0
00303e28  movs       r2, #0
00303e2a  movs       r3, #0x51
00303e2c  bl         #0x304b08
00303e30  ldr        r1, [sp, #4]
00303e32  cmp        r1, #5
00303e34  bhi.w      #0x303ec4
00303e38  tbb        [pc, r1]
00303e3c  asrs       r3, r0, #0xc
00303e3e  add        r4, r5
00303e40  subs       r4, #0x44
00303e42  cmp        r5, #5
00303e44  bhi.w      #0x303f08
00303e48  movs       r0, #0
00303e4a  tbb        [pc, r5]
00303e4e  subs       r5, #0x3b
00303e50  ldrb       r3, [r7, r4]
00303e52  lsls       r3, r7, #0xc
00303e54  subs.w     r0, r4, #0x10
00303e58  it         ne
00303e5a  movne.w    r0, #-1
00303e5e  add        sp, #8
00303e60  pop        {r4, r5, r7, pc}
00303e62  cmp        r5, #5
00303e64  bhi        #0x303ed6
00303e66  movs       r0, #0
00303e68  tbb        [pc, r5]
00303e6c  cmp        r6, #0x2c
00303e6e  adds       r5, #0x35
00303e70  lsls       r4, r5, #0xc
00303e72  cmp        r4, #0x10
00303e74  bhi        #0x303e8c
00303e76  movs       r0, #1
00303e78  movw       r1, #0x300
00303e7c  lsls       r0, r4
00303e7e  movt       r1, #1
00303e82  tst        r0, r1
00303e84  ittt       ne
00303e86  movne      r0, #0
00303e88  addne      sp, #8
00303e8a  popne      {r4, r5, r7, pc}
00303e8c  mov.w      r0, #-1
00303e90  add        sp, #8
00303e92  pop        {r4, r5, r7, pc}
00303e94  cmp        r5, #5
00303e96  bhi        #0x303f10
00303e98  movs       r0, #0
00303e9a  tbb        [pc, r5]
00303e9e  asrs       r3, r2, #0x14
00303ea0  subs       r1, #0x13
00303ea2  lsls       r3, r2, #0xc
00303ea4  orr        r0, r4, #1
00303ea8  subs       r0, #9
00303eaa  it         ne
00303eac  movne.w    r0, #-1
00303eb0  add        sp, #8
00303eb2  pop        {r4, r5, r7, pc}
00303eb4  cmp        r5, #5
00303eb6  bhi        #0x303ede
00303eb8  movs       r0, #0
00303eba  tbb        [pc, r5]
00303ebe  lsls       r3, r0, #0x14
00303ec0  asrs       r0, r2, #0x20
00303ec2  asrs       r3, r0, #0x10
00303ec4  add        sp, #8
00303ec6  pop        {r4, r5, r7, pc}
00303ec8  movs       r0, #0
00303eca  cmp        r4, #1
00303ecc  it         hi
00303ece  movhi.w    r0, #-1
00303ed2  add        sp, #8
00303ed4  pop        {r4, r5, r7, pc}
00303ed6  mov.w      r0, #-1
00303eda  add        sp, #8
00303edc  pop        {r4, r5, r7, pc}
00303ede  mov.w      r0, #-1
00303ee2  add        sp, #8
00303ee4  pop        {r4, r5, r7, pc}
00303ee6  cmp        r4, #0x10
00303ee8  bhi        #0x303f00
00303eea  movs       r0, #1
00303eec  movw       r1, #0x300
00303ef0  lsls       r0, r4
00303ef2  movt       r1, #1
00303ef6  tst        r0, r1
00303ef8  ittt       ne
00303efa  movne      r0, #0
00303efc  addne      sp, #8
00303efe  popne      {r4, r5, r7, pc}
00303f00  mov.w      r0, #-1
00303f04  add        sp, #8
00303f06  pop        {r4, r5, r7, pc}
00303f08  mov.w      r0, #-1
00303f0c  add        sp, #8
00303f0e  pop        {r4, r5, r7, pc}
00303f10  mov.w      r0, #-1
00303f14  add        sp, #8
00303f16  pop        {r4, r5, r7, pc}
00303f18  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303f1c  sub        sp, #4
00303f1e  mov        lr, r0
00303f20  cmp        r1, r2
00303f22  blo        #0x303f30
00303f24  udiv       r0, r1, r2
00303f28  mls        r0, r0, r2, r1
00303f2c  subs       r0, r0, r1
00303f2e  add        r1, r0
00303f30  movs       r0, #0
00303f32  mov.w      ip, #1
00303f36  cmp        r2, #0
00303f38  beq        #0x303fec
00303f3a  subs.w     r3, r2, lr
00303f3e  mov.w      sb, #0
00303f42  mov.w      r8, #0
00303f46  sbcs.w     r3, r0, r1
00303f4a  bhs        #0x304020
00303f4c  mov.w      r8, #0
00303f50  movs       r5, #1
00303f52  mov.w      ip, #1
00303f56  mov        r6, r2
00303f58  mov.w      sb, #0
00303f5c  lsl.w      r2, sb, #1
00303f60  rsbs       r4, r5, r6, lsl #1
00303f64  orr.w      r3, r2, r6, lsr #31
00303f68  lsl.w      r2, r6, #1
00303f6c  sbcs       r4, r3, #0
00303f70  blt        #0x303ff6
00303f72  subs.w     r4, r2, lr
00303f76  sbcs.w     r4, r3, r1
00303f7a  bhs        #0x303ff6
00303f7c  lsl.w      r2, sb, #2
00303f80  rsbs       r7, r5, r6, lsl #2
00303f84  orr.w      r3, r2, r6, lsr #30
00303f88  lsl.w      r2, r6, #2
00303f8c  sbcs       r7, r3, #0
00303f90  blt        #0x304004
00303f92  subs.w     r7, r2, lr
00303f96  sbcs.w     r7, r3, r1
00303f9a  bhs        #0x304004
00303f9c  lsl.w      r2, sb, #3
00303fa0  rsbs       r7, r5, r6, lsl #3
00303fa4  orr.w      r3, r2, r6, lsr #29
00303fa8  lsl.w      r2, r6, #3
00303fac  sbcs       r7, r3, #0
00303fb0  blt        #0x304012
00303fb2  subs.w     r7, r2, lr
00303fb6  sbcs.w     r7, r3, r1
00303fba  bhs        #0x304012
00303fbc  lsl.w      r2, r8, #4
00303fc0  rsbs       r3, r5, r6, lsl #4
00303fc4  orr.w      r8, r2, ip, lsr #28
00303fc8  lsl.w      r2, sb, #4
00303fcc  lsl.w      ip, ip, #4
00303fd0  orr.w      sb, r2, r6, lsr #28
00303fd4  lsl.w      r2, r6, #4
00303fd8  sbcs       r3, sb, #0
00303fdc  blt        #0x304020
00303fde  subs.w     r3, r2, lr
00303fe2  mov        r6, r2
00303fe4  sbcs.w     r3, sb, r1
00303fe8  blo        #0x303f5c
00303fea  b          #0x304020
00303fec  mov.w      sb, #0
00303ff0  mov.w      r8, #0
00303ff4  b          #0x304020
00303ff6  lsl.w      r4, r8, #1
00303ffa  orr.w      r8, r4, ip, lsr #31
00303ffe  lsl.w      ip, ip, #1
00304002  b          #0x30401e
00304004  lsl.w      r4, r8, #2
00304008  orr.w      r8, r4, ip, lsr #30
0030400c  lsl.w      ip, ip, #2
00304010  b          #0x30401e
00304012  lsl.w      r4, r8, #3
00304016  orr.w      r8, r4, ip, lsr #29
0030401a  lsl.w      ip, ip, #3
0030401e  mov        sb, r3
00304020  movs       r5, #0
00304022  nop        
00304024  subs.w     r6, lr, r2
00304028  mov.w      r4, #0
0030402c  sbcs.w     r3, r1, sb
00304030  it         lo
00304032  movlo      r4, #1
00304034  adds.w     sl, r0, ip
00304038  adc.w      r7, r5, r8
0030403c  cmp        r4, #0
0030403e  itett      ne
00304040  movne      r7, r5
00304042  moveq      r0, sl
00304044  movne      r3, r1
00304046  movne      r6, lr
00304048  lsrs.w     lr, sb, #1
0030404c  rrx        sl, r2
00304050  lsrs.w     r4, r8, #1
00304054  rrx        r5, ip
00304058  orrs.w     r1, r5, r4
0030405c  beq        #0x304126
0030405e  adds.w     fp, r0, r5
00304062  str.w      ip, [sp]
00304066  mov.w      r1, #0
0030406a  adcs       r4, r7
0030406c  subs.w     ip, r6, sl
00304070  sbcs.w     r5, r3, lr
00304074  it         lo
00304076  movlo      r1, #1
00304078  cmp        r1, #0
0030407a  ite        ne
0030407c  movne      r4, r7
0030407e  moveq      r0, fp
00304080  ldr.w      fp, [sp]
00304084  itt        ne
00304086  movne      r5, r3
00304088  movne      ip, r6
0030408a  lsr.w      r1, fp, #2
0030408e  orr.w      r3, r1, r8, lsl #30
00304092  orr.w      r1, r3, r8, lsr #2
00304096  cmp        r1, #0
00304098  beq        #0x304126
0030409a  lsrs       r1, r2, #2
0030409c  lsr.w      r7, r8, #2
003040a0  adds       r6, r0, r3
003040a2  orr.w      lr, r1, sb, lsl #30
003040a6  adcs       r7, r4
003040a8  lsr.w      r1, sb, #2
003040ac  subs.w     sl, ip, lr
003040b0  sbcs.w     r3, r5, r1
003040b4  mov.w      r1, #0
003040b8  it         lo
003040ba  movlo      r1, #1
003040bc  cmp        r1, #0
003040be  itttt      ne
003040c0  movne      r7, r4
003040c2  movne      r6, r0
003040c4  movne      r3, r5
003040c6  movne      sl, ip
003040c8  lsr.w      r0, fp, #3
003040cc  orr.w      r0, r0, r8, lsl #29
003040d0  orr.w      r1, r0, r8, lsr #3
003040d4  cbz        r1, #0x30412c
003040d6  lsrs       r1, r2, #3
003040d8  lsr.w      r5, r8, #3
003040dc  adds       r0, r0, r6
003040de  lsr.w      r4, sb, #3
003040e2  lsr.w      r2, r2, #4
003040e6  orr.w      r1, r1, sb, lsl #29
003040ea  adcs       r5, r7
003040ec  orr.w      r2, r2, sb, lsl #28
003040f0  lsr.w      sb, sb, #4
003040f4  subs.w     lr, sl, r1
003040f8  sbcs.w     r1, r3, r4
003040fc  mov.w      r4, #0
00304100  it         lo
00304102  movlo      r4, #1
00304104  cmp        r4, #0
00304106  itttt      ne
00304108  movne      r5, r7
0030410a  movne      r0, r6
0030410c  movne      r1, r3
0030410e  movne      lr, sl
00304110  lsr.w      r3, fp, #4
00304114  orr.w      ip, r3, r8, lsl #28
00304118  orr.w      r3, ip, r8, lsr #4
0030411c  lsr.w      r8, r8, #4
00304120  cmp        r3, #0
00304122  bne.w      #0x304024
00304126  add        sp, #4
00304128  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030412c  mov        r0, r6
0030412e  add        sp, #4
00304130  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304134  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304138  sub        sp, #0x1c
0030413a  mov        r6, r0
0030413c  ldr        r0, [r1, #0x10]
0030413e  mov        r5, r1
00304140  str.w      r0, [r6, #0x80]
00304144  ldr        r0, [r6]
00304146  ldr        r1, [r6, #0x30]
00304148  cmp        r1, r0
0030414a  bge.w      #0x304274
0030414e  movs       r4, #0
00304150  movs       r0, #0
00304152  cbnz       r0, #0x304166
00304154  mov        r0, r6
00304156  movs       r1, #0
00304158  movs       r2, #0
0030415a  movs       r3, #0
0030415c  str        r4, [sp]
0030415e  bl         #0x304b32
00304162  cmp        r0, #0
00304164  beq        #0x304154
00304166  cmp        r0, #1
00304168  beq.w      #0x304274
0030416c  cmp        r0, #2
0030416e  ittt       ne
00304170  mvnne      r0, #2
00304174  addne      sp, #0x1c
00304176  popne.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030417a  mov        r2, r6
0030417c  movs       r0, #1
0030417e  ldr        r3, [r2, #0x88]!
00304182  str        r0, [r2, #-0x30]
00304186  mov.w      r0, #0x3e8
0030418a  ldr        r4, [r2, #4]
0030418c  umull      r8, r1, r3, r0
00304190  ldr        sb, [r2, #-0x38]
00304194  mla        r0, r4, r0, r1
00304198  cmp        sb, r0
0030419a  bhi        #0x3041a8
0030419c  udiv       r1, r0, sb
003041a0  mls        r1, r1, sb, r0
003041a4  subs       r1, r1, r0
003041a6  add        r0, r1
003041a8  mov.w      ip, #0
003041ac  mov.w      lr, #1
003041b0  cmp.w      sb, #0
003041b4  str        r5, [sp, #0x18]
003041b6  strd       r2, r6, [sp, #0x10]
003041ba  strd       r4, r3, [sp, #8]
003041be  beq        #0x30427c
003041c0  subs.w     r1, sb, r8
003041c4  mov.w      fp, #0
003041c8  mov.w      sl, #0
003041cc  sbcs.w     r1, ip, r0
003041d0  bhs        #0x3042b0
003041d2  mov.w      sl, #0
003041d6  movs       r2, #1
003041d8  mov.w      lr, #1
003041dc  mov        r1, sb
003041de  mov.w      fp, #0
003041e2  nop        
003041e4  lsl.w      r3, fp, #1
003041e8  rsbs       r5, r2, r1, lsl #1
003041ec  lsl.w      sb, r1, #1
003041f0  orr.w      r3, r3, r1, lsr #31
003041f4  sbcs       r5, r3, #0
003041f8  blt        #0x304286
003041fa  subs.w     r5, sb, r8
003041fe  sbcs.w     r5, r3, r0
00304202  bhs        #0x304286
00304204  lsl.w      r3, fp, #2
00304208  rsbs       r4, r2, r1, lsl #2
0030420c  lsl.w      sb, r1, #2
00304210  orr.w      r3, r3, r1, lsr #30
00304214  sbcs       r4, r3, #0
00304218  blt        #0x304294
0030421a  subs.w     r4, sb, r8
0030421e  sbcs.w     r4, r3, r0
00304222  bhs        #0x304294
00304224  lsl.w      r3, fp, #3
00304228  rsbs       r4, r2, r1, lsl #3
0030422c  lsl.w      sb, r1, #3
00304230  orr.w      r3, r3, r1, lsr #29
00304234  sbcs       r4, r3, #0
00304238  blt        #0x3042a2
0030423a  subs.w     r4, sb, r8
0030423e  sbcs.w     r4, r3, r0
00304242  bhs        #0x3042a2
00304244  lsl.w      r3, sl, #4
00304248  lsl.w      sb, r1, #4
0030424c  orr.w      sl, r3, lr, lsr #28
00304250  lsl.w      r3, fp, #4
00304254  lsl.w      lr, lr, #4
00304258  orr.w      fp, r3, r1, lsr #28
0030425c  rsbs       r1, r2, r1, lsl #4
00304260  sbcs       r1, fp, #0
00304264  blt        #0x3042b0
00304266  subs.w     r1, sb, r8
0030426a  sbcs.w     r1, fp, r0
0030426e  mov        r1, sb
00304270  blo        #0x3041e4
00304272  b          #0x3042b0
00304274  movs       r0, #1
00304276  add        sp, #0x1c
00304278  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030427c  mov.w      fp, #0
00304280  mov.w      sl, #0
00304284  b          #0x3042b0
00304286  lsl.w      r1, sl, #1
0030428a  orr.w      sl, r1, lr, lsr #31
0030428e  lsl.w      lr, lr, #1
00304292  b          #0x3042ae
00304294  lsl.w      r1, sl, #2
00304298  orr.w      sl, r1, lr, lsr #30
0030429c  lsl.w      lr, lr, #2
003042a0  b          #0x3042ae
003042a2  lsl.w      r1, sl, #3
003042a6  orr.w      sl, r1, lr, lsr #29
003042aa  lsl.w      lr, lr, #3
003042ae  mov        fp, r3
003042b0  movs       r1, #0
003042b2  nop        
003042b4  subs.w     r2, r8, sb
003042b8  mov.w      r5, #0
003042bc  sbcs.w     r3, r0, fp
003042c0  it         lo
003042c2  movlo      r5, #1
003042c4  adds.w     r7, ip, lr
003042c8  adc.w      r6, r1, sl
003042cc  cmp        r5, #0
003042ce  itett      ne
003042d0  movne      r6, r1
003042d2  moveq      ip, r7
003042d4  movne      r3, r0
003042d6  movne      r2, r8
003042d8  lsrs.w     r1, fp, #1
003042dc  rrx        r0, sb
003042e0  lsrs.w     r5, sl, #1
003042e4  rrx        r7, lr
003042e8  orrs.w     r4, r7, r5
003042ec  beq        #0x3043b4
003042ee  adds.w     r4, ip, r7
003042f2  mov.w      r7, #0
003042f6  adcs       r5, r6
003042f8  subs       r0, r2, r0
003042fa  sbcs.w     r1, r3, r1
003042fe  it         lo
00304300  movlo      r7, #1
00304302  cmp        r7, #0
00304304  itett      ne
00304306  movne      r5, r6
00304308  moveq      ip, r4
0030430a  movne      r1, r3
0030430c  movne      r0, r2
0030430e  lsr.w      r2, lr, #2
00304312  orr.w      r2, r2, sl, lsl #30
00304316  orr.w      r3, r2, sl, lsr #2
0030431a  cmp        r3, #0
0030431c  beq        #0x3043b4
0030431e  lsr.w      r3, sb, #2
00304322  lsr.w      r6, sl, #2
00304326  lsr.w      r7, fp, #2
0030432a  orr.w      r4, r3, fp, lsl #30
0030432e  adds.w     r3, ip, r2
00304332  adcs       r6, r5
00304334  subs       r2, r0, r4
00304336  mov.w      r4, #0
0030433a  sbcs.w     r7, r1, r7
0030433e  it         lo
00304340  movlo      r4, #1
00304342  cmp        r4, #0
00304344  itttt      ne
00304346  movne      r6, r5
00304348  movne      r3, ip
0030434a  movne      r7, r1
0030434c  movne      r2, r0
0030434e  lsr.w      r0, lr, #3
00304352  orr.w      r0, r0, sl, lsl #29
00304356  orr.w      r1, r0, sl, lsr #3
0030435a  cbz        r1, #0x3043b2
0030435c  lsr.w      r1, sb, #3
00304360  adds.w     ip, r3, r0
00304364  lsr.w      r5, fp, #3
00304368  orr.w      r4, r1, fp, lsl #29
0030436c  lsr.w      r1, sl, #3
00304370  adcs       r1, r6
00304372  subs.w     r8, r2, r4
00304376  mov.w      r4, #0
0030437a  sbcs.w     r0, r7, r5
0030437e  it         lo
00304380  movlo      r4, #1
00304382  cmp        r4, #0
00304384  itttt      ne
00304386  movne      r1, r6
00304388  movne      ip, r3
0030438a  movne      r0, r7
0030438c  movne      r8, r2
0030438e  lsr.w      r2, sb, #4
00304392  orr.w      sb, r2, fp, lsl #28
00304396  lsr.w      r2, lr, #4
0030439a  lsr.w      fp, fp, #4
0030439e  orr.w      lr, r2, sl, lsl #28
003043a2  orr.w      r2, lr, sl, lsr #4
003043a6  lsr.w      sl, sl, #4
003043aa  cmp        r2, #0
003043ac  bne.w      #0x3042b4
003043b0  b          #0x3043b4
003043b2  mov        ip, r3
003043b4  ldr        r3, [sp, #0x14]
003043b6  ldr.w      r1, [r3, #0x94]
003043ba  ldr.w      r0, [r3, #0x80]
003043be  strd       ip, r1, [r3, #0x2c]
003043c2  ldr        r0, [r0, #0xc]
003043c4  ldr        r2, [sp, #0xc]
003043c6  ldr        r7, [sp, #8]
003043c8  adds       r2, r2, r0
003043ca  adc.w      r0, r7, r0, asr #31
003043ce  ldr        r7, [sp, #0x10]
003043d0  strd       r2, r0, [r7]
003043d4  ldr        r0, [r3, #0x28]
003043d6  ldr        r2, [sp, #0x18]
003043d8  str        r1, [r2, #0x14]
003043da  strd       r0, ip, [r2]
003043de  ldr        r0, [r3, #0x44]
003043e0  strd       ip, r1, [r2, #0x1c]
003043e4  str        r0, [r2, #8]
003043e6  movs       r0, #0
003043e8  add        sp, #0x1c
003043ea  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003043ee  nop        
003043f0  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003043f4  sub        sp, #0x1c
003043f6  mov        r6, r0
003043f8  ldr        r5, [r0, #0x40]
003043fa  movs       r0, #3
003043fc  movs       r4, #0
003043fe  str        r0, [sp, #0x14]
00304400  add        r0, sp, #0x10
00304402  str        r4, [sp, #0x10]
00304404  bl         #0x303e10
00304408  cbz        r0, #0x304412
0030440a  mov        r0, r4
0030440c  add        sp, #0x1c
0030440e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304412  ldr        r0, [r6, #0x4c]
00304414  cmp        r0, #0
00304416  beq.w      #0x304522
0030441a  ldr        r2, [r6, #0x58]
0030441c  movs       r1, #0
0030441e  movs       r3, #1
00304420  bl         #0x304b1e
00304424  ldr        r4, [r6, #0x4c]
00304426  cmp        r4, #0
00304428  beq.w      #0x30452c
0030442c  add.w      r2, r4, #0x540
00304430  addw       r0, r4, #0xb48
00304434  add.w      r1, r4, #0x940
00304438  str.w      r2, [r4, #0x528]
0030443c  str.w      r1, [r4, #0x52c]
00304440  str.w      r0, [r4, #0x530]
00304444  ldr        r0, [r6, #0x70]
00304446  cmp        r0, #1
00304448  blt        #0x30445e
0030444a  ldr        r0, [r6, #0x64]
0030444c  cmp        r0, #0
0030444e  beq.w      #0x304646
00304452  add.w      r1, r0, #0x200
00304456  str.w      r0, [r4, #0x534]
0030445a  str.w      r1, [r4, #0x538]
0030445e  movs       r0, #0x10
00304460  movs       r2, #0
00304462  movs       r7, #0
00304464  str.w      r0, [r4, #0x53c]
00304468  ldr        r1, [r6, #0x7c]
0030446a  cmp        r1, #0x10
0030446c  it         gt
0030446e  movgt      r0, #0x20
00304470  str.w      r0, [r4, #0x53c]
00304474  ldr        r0, [r6, #4]
00304476  str        r0, [r4, #0x5c]
00304478  ldr        r0, [r6, #0x1c]
0030447a  str        r0, [r4, #0x14]
0030447c  ldr        r0, [r6, #0x14]
0030447e  str        r0, [r4, #0xc]
00304480  ldr        r0, [r6, #0x18]
00304482  str        r0, [r4, #0x40]
00304484  ldr        r0, [r6, #8]
00304486  str        r0, [r4, #0x44]
00304488  ldr        r0, [r6, #0xc]
0030448a  str        r0, [r4, #8]
0030448c  ldr        r0, [r6, #0x10]
0030448e  str        r0, [r4, #0x50]
00304490  ldr        r0, [r6, #0x2c]
00304492  str        r0, [r4, #4]
00304494  ldr        r1, [r6, #0x28]
00304496  str        r1, [r4]
00304498  ldr        r1, [r6, #0x40]
0030449a  str        r0, [r4, #0x24]
0030449c  mov        r0, r5
0030449e  str        r1, [r4, #0x48]
003044a0  movs       r1, #0
003044a2  ldr        r3, [r5, #8]
003044a4  blx        r3
003044a6  str.w      r7, [r4, #0x90]
003044aa  add.w      r5, r4, #0xb0
003044ae  movs       r1, #0
003044b0  movs       r2, #0x38
003044b2  movs       r3, #1
003044b4  ldr        r0, [r6, #0x28]
003044b6  str.w      r0, [r4, #0x98]
003044ba  mov        r0, r5
003044bc  bl         #0x304b1e
003044c0  ldr        r0, [r6, #0x1c]
003044c2  strd       r0, r0, [r4, #0xb0]
003044c6  ldr        r0, [r6, #0x20]
003044c8  str.w      r0, [r4, #0xb8]
003044cc  ldr        r0, [r6, #0x3c]
003044ce  str.w      r0, [r4, #0xbc]
003044d2  ldr        r0, [r6, #0x10]
003044d4  str.w      r0, [r4, #0xc0]
003044d8  ldr        r1, [r6, #0x14]
003044da  str.w      r1, [r4, #0xc4]
003044de  ldr        r1, [r6, #0x18]
003044e0  str.w      r1, [r4, #0xc8]
003044e4  ldr        r1, [r6, #4]
003044e6  strd       r5, r4, [sp, #4]
003044ea  cbz        r1, #0x304536
003044ec  sub.w      r3, r1, #0x5f000
003044f0  movw       r2, #0x4b68
003044f4  sub.w      r3, r3, #0x758
003044f8  movt       r2, #0x30
003044fc  lsrs       r3, r3, #3
003044fe  str        r7, [r2]
00304500  cmp        r3, #0x7c
00304502  bhi        #0x30455e
00304504  movw       r7, #0xc181
00304508  ldr        r3, [r6, #0x28]
0030450a  movt       r7, #0x23c
0030450e  cmp        r3, r7
00304510  itt        eq
00304512  moveq      r3, #1
00304514  streq      r3, [r2]
00304516  smull      sl, r3, r1, r0
0030451a  cmp.w      r3, #0x3e8
0030451e  bhs        #0x304568
00304520  b          #0x30457e
00304522  movs       r4, #0
00304524  mov        r0, r4
00304526  add        sp, #0x1c
00304528  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030452c  movs       r4, #0
0030452e  mov        r0, r4
00304530  add        sp, #0x1c
00304532  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304536  movw       r3, #0xef1d
0030453a  ldr        r1, [r6, #0x28]
0030453c  movs       r2, #0
0030453e  movt       r3, #0xf5
00304542  cmp        r1, r3
00304544  movw       r3, #0x4b68
00304548  mov.w      r1, #0
0030454c  movt       r3, #0x30
00304550  ittt       eq
00304552  movweq     r1, #0x7e88
00304556  movteq     r1, #3
0030455a  streq      r1, [r6, #4]
0030455c  str        r2, [r3]
0030455e  smull      sl, r3, r1, r0
00304562  cmp.w      r3, #0x3e8
00304566  blo        #0x30457e
00304568  movw       r0, #0x4dd3
0030456c  movt       r0, #0x1062
00304570  umull      r0, r1, r3, r0
00304574  lsrs       r0, r1, #6
00304576  mov.w      r1, #0x3e8
0030457a  mls        r3, r0, r1, r3
0030457e  movw       r1, #0x3e9
00304582  mov.w      sb, #0
00304586  movs       r0, #1
00304588  subs.w     r1, sl, r1
0030458c  sbcs       r1, r3, #0
00304590  blo        #0x304634
00304592  mov.w      fp, #0
00304596  mov.w      r6, #0x3e8
0030459a  mov.w      lr, #1
0030459e  mov.w      ip, #0
003045a2  nop        
003045a4  lsl.w      r1, ip, #1
003045a8  rsbs       r4, r0, r6, lsl #1
003045ac  lsl.w      r8, r6, #1
003045b0  orr.w      r1, r1, r6, lsr #31
003045b4  sbcs       r4, r1, #0
003045b8  blt        #0x304650
003045ba  subs.w     r4, r8, sl
003045be  sbcs.w     r4, r1, r3
003045c2  bhs        #0x304650
003045c4  lsl.w      r1, ip, #2
003045c8  rsbs       r2, r0, r6, lsl #2
003045cc  lsl.w      r8, r6, #2
003045d0  orr.w      r1, r1, r6, lsr #30
003045d4  sbcs       r2, r1, #0
003045d8  blt        #0x30465e
003045da  subs.w     r2, r8, sl
003045de  sbcs.w     r2, r1, r3
003045e2  bhs        #0x30465e
003045e4  lsl.w      r1, ip, #3
003045e8  rsbs       r2, r0, r6, lsl #3
003045ec  lsl.w      r8, r6, #3
003045f0  orr.w      r1, r1, r6, lsr #29
003045f4  sbcs       r2, r1, #0
003045f8  blt        #0x30466c
003045fa  subs.w     r2, r8, sl
003045fe  sbcs.w     r2, r1, r3
00304602  bhs        #0x30466c
00304604  lsl.w      r1, fp, #4
00304608  lsl.w      r8, r6, #4
0030460c  orr.w      fp, r1, lr, lsr #28
00304610  lsl.w      r1, ip, #4
00304614  lsl.w      lr, lr, #4
00304618  orr.w      ip, r1, r6, lsr #28
0030461c  rsbs       r1, r0, r6, lsl #4
00304620  sbcs       r1, ip, #0
00304624  blt        #0x30467a
00304626  subs.w     r1, r8, sl
0030462a  mov        r6, r8
0030462c  sbcs.w     r1, ip, r3
00304630  blo        #0x3045a4
00304632  b          #0x30467a
00304634  mov.w      r8, #0x3e8
00304638  mov.w      ip, #0
0030463c  mov.w      lr, #1
00304640  mov.w      fp, #0
00304644  b          #0x30467a
00304646  movs       r4, #0
00304648  mov        r0, r4
0030464a  add        sp, #0x1c
0030464c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304650  lsl.w      r0, fp, #1
00304654  orr.w      fp, r0, lr, lsr #31
00304658  lsl.w      lr, lr, #1
0030465c  b          #0x304678
0030465e  lsl.w      r0, fp, #2
00304662  orr.w      fp, r0, lr, lsr #30
00304666  lsl.w      lr, lr, #2
0030466a  b          #0x304678
0030466c  lsl.w      r0, fp, #3
00304670  orr.w      fp, r0, lr, lsr #29
00304674  lsl.w      lr, lr, #3
00304678  mov        ip, r1
0030467a  movs       r6, #0
0030467c  subs.w     r0, sl, r8
00304680  mov.w      r4, #0
00304684  sbcs.w     r1, r3, ip
00304688  it         lo
0030468a  movlo      r4, #1
0030468c  adds.w     r7, sb, lr
00304690  adc.w      r5, r6, fp
00304694  cmp        r4, #0
00304696  itett      ne
00304698  movne      r5, r6
0030469a  moveq      sb, r7
0030469c  movne      r1, r3
0030469e  movne      r0, sl
003046a0  lsrs.w     r6, ip, #1
003046a4  rrx        r3, r8
003046a8  lsrs.w     r4, fp, #1
003046ac  rrx        r7, lr
003046b0  orrs.w     r2, r7, r4
003046b4  beq        #0x304782
003046b6  adds.w     r2, sb, r7
003046ba  mov.w      r7, #0
003046be  adcs       r4, r5
003046c0  subs       r3, r0, r3
003046c2  sbcs.w     r6, r1, r6
003046c6  it         lo
003046c8  movlo      r7, #1
003046ca  cmp        r7, #0
003046cc  itett      ne
003046ce  movne      r4, r5
003046d0  moveq      sb, r2
003046d2  movne      r6, r1
003046d4  movne      r3, r0
003046d6  lsr.w      r0, lr, #2
003046da  orr.w      r0, r0, fp, lsl #30
003046de  orr.w      r1, r0, fp, lsr #2
003046e2  cmp        r1, #0
003046e4  beq        #0x304782
003046e6  lsr.w      r1, r8, #2
003046ea  lsr.w      r2, fp, #2
003046ee  adds.w     r0, r0, sb
003046f2  orr.w      r5, r1, ip, lsl #30
003046f6  adc.w      r7, r4, r2
003046fa  lsr.w      r1, ip, #2
003046fe  movs       r2, #0
00304700  subs       r5, r3, r5
00304702  sbcs.w     r1, r6, r1
00304706  it         lo
00304708  movlo      r2, #1
0030470a  cmp        r2, #0
0030470c  lsr.w      r2, lr, #3
00304710  itttt      ne
00304712  movne      r7, r4
00304714  movne      r0, sb
00304716  movne      r1, r6
00304718  movne      r5, r3
0030471a  orr.w      r2, r2, fp, lsl #29
0030471e  orr.w      r3, r2, fp, lsr #3
00304722  cbz        r3, #0x304780
00304724  lsr.w      r3, r8, #3
00304728  adds.w     sb, r0, r2
0030472c  lsr.w      r4, fp, #3
00304730  str.w      lr, [sp, #0xc]
00304734  lsr.w      lr, ip, #3
00304738  mov.w      r2, #0
0030473c  orr.w      r3, r3, ip, lsl #29
00304740  adc.w      r6, r7, r4
00304744  subs.w     sl, r5, r3
00304748  sbcs.w     r3, r1, lr
0030474c  it         lo
0030474e  movlo      r2, #1
00304750  cmp        r2, #0
00304752  itttt      ne
00304754  movne      r6, r7
00304756  movne      sb, r0
00304758  movne      r3, r1
0030475a  movne      sl, r5
0030475c  lsr.w      r0, r8, #4
00304760  orr.w      r8, r0, ip, lsl #28
00304764  ldr        r0, [sp, #0xc]
00304766  lsr.w      ip, ip, #4
0030476a  lsrs       r0, r0, #4
0030476c  orr.w      lr, r0, fp, lsl #28
00304770  orr.w      r0, lr, fp, lsr #4
00304774  lsr.w      fp, fp, #4
00304778  cmp        r0, #0
0030477a  bne.w      #0x30467c
0030477e  b          #0x304782
00304780  mov        sb, r0
00304782  ldr        r4, [sp, #8]
00304784  movs       r0, #0
00304786  strd       sb, r0, [r4, #0xd0]
0030478a  ldr        r1, [sp, #4]
0030478c  str        r1, [r4, #0x78]
0030478e  str        r0, [r4, #0x58]
00304790  mov        r0, r4
00304792  add        sp, #0x1c
00304794  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304798  bx         lr
0030479a  nop        
0030479c  push       {r4, lr}
0030479e  movs       r1, #0
003047a0  movs       r2, #0x1c
003047a2  movs       r3, #1
003047a4  mov        r4, r0
003047a6  bl         #0x304b1e
003047aa  movw       r0, #0x9320
003047ae  str        r0, [r4, #0xc]
003047b0  movw       r0, #0xd48
003047b4  str        r0, [r4]
003047b6  pop        {r4, pc}
003047b8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003047bc  sub        sp, #0x14
003047be  movs       r5, #0
003047c0  cmp        r1, #7
003047c2  bhi        #0x304870
003047c4  mov        r4, r0
003047c6  mov        r6, r2
003047c8  tbb        [pc, r1]
003047cc  strh       r4, [r0, r0]
003047ce  asrs       r2, r2, #5
003047d0  subs       r7, #0x24
003047d2  ldrsb      r2, [r2, r1]
003047d4  mov        r0, r6
003047d6  bl         #0x3043f0
003047da  cmp        r0, #0
003047dc  itee       eq
003047de  mvneq      r5, #2
003047e2  strne      r0, [r4]
003047e4  movne      r5, #0
003047e6  mov        r0, r5
003047e8  add        sp, #0x14
003047ea  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003047ee  ldr        r0, [r4, #4]
003047f0  mov        r1, r4
003047f2  str        r0, [sp, #0x10]
003047f4  movs       r0, #0
003047f6  str        r0, [r1, #0x88]!
003047fa  str        r0, [r1, #4]
003047fc  str        r0, [r1, #-0x30]
00304800  str        r1, [sp, #4]
00304802  ldr        r6, [r1, #-0x5c]
00304806  str.w      r6, [r1, #0x84]
0030480a  ldr        r2, [r1, #0xc]
0030480c  cmp        r2, #0
0030480e  beq        #0x30489a
00304810  str        r2, [sp, #0x10]
00304812  b          #0x3048b0
00304814  mov        r0, r4
00304816  mov        r1, r6
00304818  bl         #0x304134
0030481c  movw       r1, #0x6cc5
00304820  mov        r5, r0
00304822  ldr        r0, [r4]
00304824  movt       r1, #0x435
00304828  cmp        r0, r1
0030482a  bne        #0x304870
0030482c  movw       r1, #0x1880
00304830  ldr        r0, [r4, #0x5c]
00304832  movt       r1, #8
00304836  cmp        r0, r1
00304838  mov        r0, r5
0030483a  it         eq
0030483c  moveq      r0, #1
0030483e  cmp        r5, #0
00304840  it         eq
00304842  moveq      r0, r5
00304844  add        sp, #0x14
00304846  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030484a  ldr        r0, [r6, #0x1c]
0030484c  cmp.w      r0, #-1
00304850  bgt        #0x304858
00304852  ldr        r1, [r4, #0x5c]
00304854  add        r0, r1
00304856  str        r0, [r6, #0x1c]
00304858  movs       r5, #0
0030485a  str        r0, [r6, #4]
0030485c  str.w      r5, [r4, #0x94]
00304860  str        r0, [r4, #0x2c]
00304862  ldr        r0, [r6, #0x20]
00304864  str.w      r0, [r4, #0x94]
00304868  ldr        r0, [r6, #0x1c]
0030486a  cmp        r0, #0
0030486c  beq.w      #0x3049a6
00304870  mov        r0, r5
00304872  add        sp, #0x14
00304874  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304878  mov        r0, r6
0030487a  movs       r1, #0
0030487c  movs       r2, #0x1c
0030487e  movs       r3, #1
00304880  movs       r5, #0
00304882  bl         #0x304b1e
00304886  movw       r0, #0x9320
0030488a  str        r0, [r6, #0xc]
0030488c  movw       r0, #0xd48
00304890  str        r0, [r6]
00304892  mov        r0, r5
00304894  add        sp, #0x14
00304896  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030489a  str        r0, [r4, #0x2c]
0030489c  add        r3, sp, #0x10
0030489e  mov        r0, r4
003048a0  mov        r2, r6
003048a2  ldr        r1, [r4, #0x78]
003048a4  bl         #0x304b3c
003048a8  str        r0, [r4, #0x2c]
003048aa  ldr        r2, [sp, #0x10]
003048ac  str.w      r2, [r4, #0x94]
003048b0  ldr        r1, [r4, #0x48]
003048b2  mov        r0, r4
003048b4  bl         #0x304b46
003048b8  ldr        r0, [r4, #0x2c]
003048ba  ldr        r1, [r4, #0x50]
003048bc  smull      sl, r3, r0, r1
003048c0  cmp.w      r3, #0x3e8
003048c4  blo        #0x3048dc
003048c6  movw       r0, #0x4dd3
003048ca  movt       r0, #0x1062
003048ce  umull      r0, r1, r3, r0
003048d2  lsrs       r0, r1, #6
003048d4  mov.w      r1, #0x3e8
003048d8  mls        r3, r0, r1, r3
003048dc  movw       r0, #0x3e9
003048e0  mov.w      ip, #0
003048e4  movs       r2, #1
003048e6  str        r4, [sp, #8]
003048e8  subs.w     r0, sl, r0
003048ec  sbcs       r0, r3, #0
003048f0  blo        #0x304994
003048f2  mov.w      fp, #0
003048f6  mov.w      r6, #0x3e8
003048fa  mov.w      lr, #1
003048fe  mov.w      sb, #0
00304902  nop        
00304904  lsl.w      r0, sb, #1
00304908  rsbs       r1, r2, r6, lsl #1
0030490c  lsl.w      r8, r6, #1
00304910  orr.w      r0, r0, r6, lsr #31
00304914  sbcs       r1, r0, #0
00304918  blt        #0x3049b6
0030491a  subs.w     r1, r8, sl
0030491e  sbcs.w     r1, r0, r3
00304922  bhs        #0x3049b6
00304924  lsl.w      r0, sb, #2
00304928  rsbs       r1, r2, r6, lsl #2
0030492c  lsl.w      r8, r6, #2
00304930  orr.w      r0, r0, r6, lsr #30
00304934  sbcs       r1, r0, #0
00304938  blt        #0x3049c4
0030493a  subs.w     r1, r8, sl
0030493e  sbcs.w     r1, r0, r3
00304942  bhs        #0x3049c4
00304944  lsl.w      r0, sb, #3
00304948  rsbs       r1, r2, r6, lsl #3
0030494c  lsl.w      r8, r6, #3
00304950  orr.w      r0, r0, r6, lsr #29
00304954  sbcs       r1, r0, #0
00304958  blt        #0x3049d2
0030495a  subs.w     r1, r8, sl
0030495e  sbcs.w     r1, r0, r3
00304962  bhs        #0x3049d2
00304964  lsl.w      r0, fp, #4
00304968  lsl.w      r8, r6, #4
0030496c  orr.w      fp, r0, lr, lsr #28
00304970  lsl.w      r0, sb, #4
00304974  lsl.w      lr, lr, #4
00304978  orr.w      sb, r0, r6, lsr #28
0030497c  rsbs       r0, r2, r6, lsl #4
00304980  sbcs       r0, sb, #0
00304984  blt        #0x3049e0
00304986  subs.w     r0, r8, sl
0030498a  mov        r6, r8
0030498c  sbcs.w     r0, sb, r3
00304990  blo        #0x304904
00304992  b          #0x3049e0
00304994  mov.w      r8, #0x3e8
00304998  mov.w      sb, #0
0030499c  mov.w      lr, #1
003049a0  mov.w      fp, #0
003049a4  b          #0x3049e0
003049a6  ldr        r0, [r4, #4]
003049a8  movs       r5, #0
003049aa  str.w      r0, [r4, #0x94]
003049ae  mov        r0, r5
003049b0  add        sp, #0x14
003049b2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003049b6  lsl.w      r1, fp, #1
003049ba  orr.w      fp, r1, lr, lsr #31
003049be  lsl.w      lr, lr, #1
003049c2  b          #0x3049de
003049c4  lsl.w      r1, fp, #2
003049c8  orr.w      fp, r1, lr, lsr #30
003049cc  lsl.w      lr, lr, #2
003049d0  b          #0x3049de
003049d2  lsl.w      r1, fp, #3
003049d6  orr.w      fp, r1, lr, lsr #29
003049da  lsl.w      lr, lr, #3
003049de  mov        sb, r0
003049e0  movs       r6, #0
003049e2  nop        
003049e4  subs.w     r0, sl, r8
003049e8  mov.w      r5, #0
003049ec  sbcs.w     r1, r3, sb
003049f0  it         lo
003049f2  movlo      r5, #1
003049f4  adds.w     r4, ip, lr
003049f8  adc.w      r7, r6, fp
003049fc  cmp        r5, #0
003049fe  itett      ne
00304a00  movne      r7, r6
00304a02  moveq      ip, r4
00304a04  movne      r1, r3
00304a06  movne      r0, sl
00304a08  lsrs.w     r6, sb, #1
00304a0c  rrx        r3, r8
00304a10  lsrs.w     r5, fp, #1
00304a14  rrx        r4, lr
00304a18  orrs.w     r2, r4, r5
00304a1c  beq        #0x304aec
00304a1e  adds.w     r2, ip, r4
00304a22  adc.w      r4, r7, r5
00304a26  subs       r3, r0, r3
00304a28  mov.w      r5, #0
00304a2c  sbcs.w     r6, r1, r6
00304a30  it         lo
00304a32  movlo      r5, #1
00304a34  cmp        r5, #0
00304a36  itett      ne
00304a38  movne      r4, r7
00304a3a  moveq      ip, r2
00304a3c  movne      r6, r1
00304a3e  movne      r3, r0
00304a40  lsr.w      r0, lr, #2
00304a44  orr.w      r0, r0, fp, lsl #30
00304a48  orr.w      r1, r0, fp, lsr #2
00304a4c  cmp        r1, #0
00304a4e  beq        #0x304aec
00304a50  lsr.w      r1, r8, #2
00304a54  lsr.w      r2, fp, #2
00304a58  adds.w     r0, r0, ip
00304a5c  orr.w      r5, r1, sb, lsl #30
00304a60  adc.w      r7, r4, r2
00304a64  lsr.w      r1, sb, #2
00304a68  movs       r2, #0
00304a6a  subs       r5, r3, r5
00304a6c  sbcs.w     r1, r6, r1
00304a70  it         lo
00304a72  movlo      r2, #1
00304a74  cmp        r2, #0
00304a76  lsr.w      r2, lr, #3
00304a7a  itttt      ne
00304a7c  movne      r7, r4
00304a7e  movne      r0, ip
00304a80  movne      r1, r6
00304a82  movne      r5, r3
00304a84  orr.w      r2, r2, fp, lsl #29
00304a88  orr.w      r3, r2, fp, lsr #3
00304a8c  cbz        r3, #0x304aea
00304a8e  lsr.w      r3, r8, #3
00304a92  adds.w     ip, r0, r2
00304a96  lsr.w      r4, fp, #3
00304a9a  str.w      lr, [sp, #0xc]
00304a9e  lsr.w      lr, sb, #3
00304aa2  mov.w      r2, #0
00304aa6  orr.w      r3, r3, sb, lsl #29
00304aaa  adc.w      r6, r7, r4
00304aae  subs.w     sl, r5, r3
00304ab2  sbcs.w     r3, r1, lr
00304ab6  it         lo
00304ab8  movlo      r2, #1
00304aba  cmp        r2, #0
00304abc  itttt      ne
00304abe  movne      r6, r7
00304ac0  movne      ip, r0
00304ac2  movne      r3, r1
00304ac4  movne      sl, r5
00304ac6  lsr.w      r0, r8, #4
00304aca  orr.w      r8, r0, sb, lsl #28
00304ace  ldr        r0, [sp, #0xc]
00304ad0  lsr.w      sb, sb, #4
00304ad4  lsrs       r0, r0, #4
00304ad6  orr.w      lr, r0, fp, lsl #28
00304ada  orr.w      r0, lr, fp, lsr #4
00304ade  lsr.w      fp, fp, #4
00304ae2  cmp        r0, #0
00304ae4  bne.w      #0x3049e4
00304ae8  b          #0x304aec
00304aea  mov        ip, r0
00304aec  ldr        r0, [sp, #4]
00304aee  movs       r5, #0
00304af0  strd       ip, r5, [r0]
00304af4  ldr        r4, [sp, #8]
00304af6  ldr        r1, [r4, #0x78]
00304af8  mov        r0, r4
00304afa  bl         #0x304b50
00304afe  str        r0, [r4, #0x7c]
00304b00  mov        r0, r5
00304b02  add        sp, #0x14
00304b04  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304b08  svc        #0xf
00304b0a  svc        #0xb
00304b0c  svc        #0x41
00304b0e  svc        #0x11
00304b10  svc        #6
00304b12  svc        #2
00304b14  svc        #0x41
00304b16  svc        #0x40
00304b18  svc        #0x40
00304b1a  svc        #0x42
00304b1c  svc        #0x40
00304b1e  svc        #0x10
00304b20  svc        #7
00304b22  svc        #9
00304b24  svc        #0xa
00304b26  svc        #8
00304b28  svc        #1
00304b2a  svc        #0x41
00304b2c  svc        #0x43
00304b2e  svc        #0x45
00304b30  svc        #0
00304b32  movw       ip, #0xb76d
00304b36  movt       ip, #0x1b00
00304b3a  bx         ip
00304b3c  movw       ip, #0xc151
00304b40  movt       ip, #0x1b00
00304b44  bx         ip
00304b46  movw       ip, #0xaebd
00304b4a  movt       ip, #0x1b00
00304b4e  bx         ip
00304b50  movw       ip, #0xb84d
00304b54  movt       ip, #0x1b00
00304b58  bx         ip
00304b5a  adds       r1, #0x32
00304b5c  ldr        r5, [r6, r0]
00304b5e  movs       r0, r0
00304b60  subw       pc, r0, #0x7ff
00304b64  movs       r1, r0
00304b66  movs       r0, r0
