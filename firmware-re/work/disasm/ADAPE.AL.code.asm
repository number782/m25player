; ADAPE.AL  code seg file=0x1000..0x1bd8 runtime=0x303e00..0x3049d8 mode=arm32 insns=1120 skipped=0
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
00303e20  bl         #0x3044f8
00303e24  add        r0, sp, #4
00303e26  movs       r1, #0
00303e28  movs       r2, #0
00303e2a  movs       r3, #0x51
00303e2c  bl         #0x3044f8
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
00303ec2  push.w     {r4, r5, r6, r7, r8, lr}
00303ec6  sub        sp, #8
00303ec8  mov        r6, r1
00303eca  add.w      r8, r1, #0x800
00303ece  ldrh.w     r1, [r0, #0x52]
00303ed2  mov        r7, r0
00303ed4  ldr        r0, [r0, #0x6c]
00303ed6  mov        r5, r3
00303ed8  mov        r4, r2
00303eda  cmp        r1, #1
00303edc  beq        #0x303f22
00303ede  and        r1, r0, #7
00303ee2  cmp        r1, #4
00303ee4  beq        #0x303f22
00303ee6  and        r0, r0, #3
00303eea  cmp        r0, #3
00303eec  beq        #0x303f4a
00303eee  ldrh.w     r0, [r7, #0x40]
00303ef2  movw       r1, #0xbb8
00303ef6  cmp        r0, r1
00303ef8  beq        #0x303f50
00303efa  cmp.w      r0, #0x7d0
00303efe  bne        #0x303f70
00303f00  ldrsh.w    r0, [r7, #0x10]
00303f04  movs       r1, #0
00303f06  mov        r2, r6
00303f08  mov        r3, r4
00303f0a  str        r5, [sp]
00303f0c  bl         #0x304948
00303f10  ldrsh.w    r0, [r7, #0x10]
00303f14  movs       r1, #1
00303f16  mov        r2, r8
00303f18  mov        r3, r4
00303f1a  str        r5, [sp]
00303f1c  bl         #0x304948
00303f20  b          #0x303f70
00303f22  lsls       r0, r0, #0x1f
00303f24  bne        #0x303f4a
00303f26  ldrh.w     r0, [r7, #0x40]
00303f2a  movw       r1, #0xbb8
00303f2e  cmp        r0, r1
00303f30  beq        #0x303f84
00303f32  cmp.w      r0, #0x7d0
00303f36  bne        #0x303f94
00303f38  ldrsh.w    r0, [r7, #0x10]
00303f3c  movs       r1, #0
00303f3e  mov        r2, r6
00303f40  mov        r3, r4
00303f42  str        r5, [sp]
00303f44  bl         #0x304948
00303f48  b          #0x303f94
00303f4a  add        sp, #8
00303f4c  pop.w      {r4, r5, r6, r7, r8, pc}
00303f50  ldrsh.w    r0, [r7, #0x10]
00303f54  movs       r1, #0
00303f56  mov        r2, r6
00303f58  mov        r3, r4
00303f5a  str        r5, [sp]
00303f5c  bl         #0x304952
00303f60  ldrsh.w    r0, [r7, #0x10]
00303f64  movs       r1, #1
00303f66  mov        r2, r8
00303f68  mov        r3, r4
00303f6a  str        r5, [sp]
00303f6c  bl         #0x304952
00303f70  add.w      r0, r7, #0x7c
00303f74  mov        r1, r6
00303f76  mov        r2, r8
00303f78  mov        r3, r4
00303f7a  add        sp, #8
00303f7c  pop.w      {r4, r5, r6, r7, r8, lr}
00303f80  b.w        #0x30495c
00303f84  ldrsh.w    r0, [r7, #0x10]
00303f88  movs       r1, #0
00303f8a  mov        r2, r6
00303f8c  mov        r3, r4
00303f8e  str        r5, [sp]
00303f90  bl         #0x304952
00303f94  add.w      r0, r7, #0x7c
00303f98  mov        r1, r6
00303f9a  mov        r2, r8
00303f9c  mov        r3, r4
00303f9e  add        sp, #8
00303fa0  pop.w      {r4, r5, r6, r7, r8, lr}
00303fa4  b.w        #0x304966
00303fa8  push       {r4, r5, r6, r7, lr}
00303faa  sub        sp, #4
00303fac  ldr        r6, [sp, #0x18]
00303fae  mov        r5, r3
00303fb0  mov        r4, r2
00303fb2  mov        r7, r0
00303fb4  cmp.w      r1, #-1
00303fb8  bgt        #0x303fc6
00303fba  bic        r1, r1, #0x80000000
00303fbe  mov        r0, r7
00303fc0  mov        r2, r6
00303fc2  bl         #0x304970
00303fc6  mov        r0, r7
00303fc8  mov        r1, r5
00303fca  mov        r2, r4
00303fcc  mov        r3, r6
00303fce  add        sp, #4
00303fd0  pop.w      {r4, r5, r6, r7, lr}
00303fd4  b.w        #0x30497a
00303fd8  push.w     {r4, r5, r6, r7, r8, lr}
00303fdc  mov        r4, r1
00303fde  mov        r5, r0
00303fe0  mov.w      r0, #0x1a20
00303fe4  movs       r1, #0
00303fe6  str        r1, [r4, r0]
00303fe8  add.w      r1, r4, #0x78
00303fec  mov        r0, r5
00303fee  mov        r2, r4
00303ff0  bl         #0x304984
00303ff4  cmp        r0, #0
00303ff6  blt        #0x304004
00303ff8  ldrsh.w    r0, [r4, #0x88]
00303ffc  movw       r1, #0xf82
00304000  cmp        r0, r1
00304002  bge        #0x30400c
00304004  mov.w      r0, #-1
00304008  pop.w      {r4, r5, r6, r7, r8, pc}
0030400c  movw       r1, #0x1a24
00304010  add.w      r0, r4, #0x1a20
00304014  movw       r8, #0x2e50
00304018  movw       r7, #0x1a28
0030401c  ldr        r1, [r4, r1]
0030401e  str        r1, [r0]
00304020  ldr.w      r1, [r4, #0x98]
00304024  ldr        r0, [r4, #0x78]
00304026  rsbs       r1, r1, #0
00304028  and        r1, r1, #3
0030402c  str.w      r1, [r4, r8]
00304030  ldr        r2, [r4, r7]
00304032  add        r2, r1
00304034  bic        r2, r2, #3
00304038  subs       r1, r2, r1
0030403a  mov        r2, r4
0030403c  bic        r1, r1, #0x80000000
00304040  add        r1, r0
00304042  mov        r0, r5
00304044  bl         #0x304970
00304048  movw       r0, #0x2e34
0030404c  mov.w      r1, #0x1400
00304050  movw       r6, #0x1a2c
00304054  str        r1, [r4, r0]
00304056  add        r0, r4
00304058  mov        r1, r4
0030405a  str        r0, [r4, r6]
0030405c  mov        r0, r5
0030405e  bl         #0x30498e
00304062  mov.w      r1, #0x2e40
00304066  movs       r2, #0
00304068  str        r2, [r4, r1]
0030406a  ldr        r1, [r4, r7]
0030406c  ldr.w      r2, [r4, r8]
00304070  add        r1, r2
00304072  ldr        r2, [r4, r6]
00304074  and        r1, r1, #3
00304078  add        r1, r2
0030407a  str        r1, [r4, r6]
0030407c  pop.w      {r4, r5, r6, r7, r8, pc}
00304080  cmp        r1, r2
00304082  blo        #0x304090
00304084  udiv       r3, r1, r2
00304088  mls        r3, r3, r2, r1
0030408c  subs       r3, r3, r1
0030408e  add        r1, r3
00304090  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00304094  mov.w      ip, #0
00304098  movs       r3, #1
0030409a  cbz        r2, #0x3040e0
0030409c  subs       r6, r2, r0
0030409e  mov.w      r4, #0
003040a2  mov.w      lr, #0
003040a6  sbcs.w     r6, ip, r1
003040aa  bhs        #0x3040e6
003040ac  mov.w      lr, #0
003040b0  movs       r5, #1
003040b2  movs       r3, #1
003040b4  mov        r6, r2
003040b6  movs       r4, #0
003040b8  lsl.w      r2, lr, #1
003040bc  orr.w      lr, r2, r3, lsr #31
003040c0  lsls       r2, r4, #1
003040c2  lsls       r3, r3, #1
003040c4  orr.w      r4, r2, r6, lsr #31
003040c8  lsls       r2, r6, #1
003040ca  rsbs       r6, r5, r6, lsl #1
003040ce  sbcs       r6, r4, #0
003040d2  blt        #0x3040e6
003040d4  subs       r6, r2, r0
003040d6  sbcs.w     r6, r4, r1
003040da  mov        r6, r2
003040dc  blo        #0x3040b8
003040de  b          #0x3040e6
003040e0  movs       r4, #0
003040e2  mov.w      lr, #0
003040e6  movs       r5, #0
003040e8  subs.w     r8, r0, r2
003040ec  mov.w      r6, #0
003040f0  sbcs.w     sb, r1, r4
003040f4  it         lo
003040f6  movlo      r6, #1
003040f8  adds.w     sl, ip, r3
003040fc  adc.w      r7, r5, lr
00304100  cmp        r6, #0
00304102  itttt      eq
00304104  moveq      r5, r7
00304106  moveq      ip, sl
00304108  moveq      r1, sb
0030410a  moveq      r0, r8
0030410c  lsrs.w     r4, r4, #1
00304110  rrx        r2, r2
00304114  lsrs.w     lr, lr, #1
00304118  rrx        r3, r3
0030411c  orrs.w     r6, r3, lr
00304120  bne        #0x3040e8
00304122  mov        r0, ip
00304124  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00304128  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030412c  sub        sp, #0x2c
0030412e  mov        r5, r0
00304130  ldr        r0, [r0, #0x48]
00304132  ldr.w      fp, [r1, #0x10]
00304136  movs       r4, #0
00304138  str        r0, [sp, #0x24]
0030413a  movs       r0, #0
0030413c  str.w      r0, [fp, #0xc]
00304140  ldr        r0, [r5]
00304142  ldr        r2, [r5, #0x38]
00304144  cmp        r2, r0
00304146  bge.w      #0x304392
0030414a  movw       r0, #0x2e38
0030414e  add.w      r7, r5, #0x78
00304152  mov.w      r6, #0x1220
00304156  mov.w      r8, #0
0030415a  str        r1, [sp, #4]
0030415c  add.w      sb, r5, r0
00304160  add.w      r0, r5, #0xa20
00304164  str        r0, [sp, #0x20]
00304166  add.w      r0, r5, #0x1a20
0030416a  str        r0, [sp, #0x10]
0030416c  movw       r0, #0x3a78
00304170  add        r0, r5
00304172  str        r0, [sp, #0x14]
00304174  movw       r0, #0x2e44
00304178  add        r0, r5
0030417a  str        r0, [sp, #0xc]
0030417c  movw       r0, #0x2e4c
00304180  add        r0, r5
00304182  str        r0, [sp, #8]
00304184  movw       r0, #0x1a34
00304188  add        r0, r5
0030418a  str        r0, [sp, #0x28]
0030418c  add.w      r0, r5, #0x1220
00304190  str        r0, [sp, #0x1c]
00304192  add.w      r0, r5, #0xf4
00304196  str        r0, [sp, #0x18]
00304198  ldr        r0, [r5, #0x5c]
0030419a  clz        r0, r0
0030419e  lsrs       r0, r0, #5
003041a0  b          #0x30433e
003041a2  nop        
003041a4  str.w      r4, [sb, #0x10]
003041a8  ldr.w      r3, [sb, #8]
003041ac  cbnz       r3, #0x3041d6
003041ae  subs       r1, #1
003041b0  cmp        r0, r1
003041b2  mov.w      r0, #0xbc
003041b6  it         eq
003041b8  moveq      r0, #0xc0
003041ba  ldr        r1, [sp, #0x28]
003041bc  ldr        r0, [r5, r0]
003041be  str.w      r0, [sb, #8]
003041c2  str.w      r0, [r5, #0xe8]
003041c6  str        r5, [sp]
003041c8  mov        r0, r7
003041ca  ldrd       r2, r3, [sp, #8]
003041ce  bl         #0x304998
003041d2  ldr.w      r3, [sb, #8]
003041d6  cmp        r3, #1
003041d8  blt.w      #0x304304
003041dc  cmp.w      r3, #0x200
003041e0  it         ge
003041e2  movge.w    r3, #0x200
003041e6  ldr.w      r8, [sp, #0x20]
003041ea  ldr        r1, [sp, #0x28]
003041ec  mov        r0, r7
003041ee  str.w      r3, [sb, #0x10]
003041f2  str        r5, [sp]
003041f4  mov        r2, r8
003041f6  bl         #0x3049a2
003041fa  cmp.w      r0, #-1
003041fe  ble.w      #0x304328
00304202  ldr.w      r0, [r5, #0xf0]
00304206  cbz        r0, #0x304234
00304208  ldr        r0, [sp, #0x18]
0030420a  bl         #0x3049ac
0030420e  ldrh.w     r0, [r5, #0xb8]
00304212  movw       r1, #0xbb8
00304216  cmp        r0, r1
00304218  beq        #0x30422c
0030421a  cmp.w      r0, #0x7d0
0030421e  bne        #0x304234
00304220  ldr        r0, [sp, #0x14]
00304222  mov        r1, r5
00304224  bl         #0x3049b6
00304228  b          #0x304234
0030422a  nop        
0030422c  ldr        r0, [sp, #0x14]
0030422e  mov        r1, r5
00304230  bl         #0x3049c0
00304234  ldr.w      r2, [sb, #0x10]
00304238  mov        r0, r7
0030423a  mov        r1, r8
0030423c  mov        r3, r5
0030423e  mov        sl, r7
00304240  bl         #0x303ec2
00304244  ldr.w      r0, [sb, #0x10]
00304248  cmp        r0, #1
0030424a  blt        #0x304282
0030424c  ldrh.w     r1, [r5, #0xc8]
00304250  movs       r2, #0
00304252  rsb.w      r1, r1, #0x20
00304256  nop        
00304258  add.w      r4, r5, r2, lsl #2
0030425c  add.w      r3, r5, r2, lsl #1
00304260  adds       r2, #1
00304262  ldr.w      r7, [r4, #0xa20]
00304266  cmp        r2, r0
00304268  lsl.w      r7, r7, r1
0030426c  lsr.w      r7, r7, #0x10
00304270  strh.w     r7, [r3, #0xa20]
00304274  ldr        r7, [r4, r6]
00304276  lsl.w      r7, r7, r1
0030427a  lsr.w      r7, r7, #0x10
0030427e  strh       r7, [r3, r6]
00304280  blt        #0x304258
00304282  ldr        r1, [sp, #0x1c]
00304284  str.w      r8, [fp]
00304288  movs       r3, #0
0030428a  movs       r4, #0
0030428c  str.w      r1, [fp, #4]
00304290  movs       r1, #2
00304292  strd       r1, r0, [fp, #8]
00304296  movs       r1, #0x10
00304298  str.w      r1, [fp, #0x10]
0030429c  str.w      r3, [fp, #0x14]
003042a0  ldrd       r1, r2, [sb]
003042a4  adds       r1, r1, r0
003042a6  adc.w      r0, r2, r0, asr #31
003042aa  strd       r1, r0, [sb]
003042ae  mov        r1, r5
003042b0  str.w      r3, [r5, #0xf0]
003042b4  ldr        r0, [sp, #0x24]
003042b6  bl         #0x30498e
003042ba  mov        r8, r0
003042bc  cmp        r0, #0
003042be  blt        #0x304396
003042c0  ldr.w      r1, [sb, #8]
003042c4  ldr.w      r0, [sb, #0x10]
003042c8  ldr.w      r2, [sb, #0x1c]
003042cc  ldr.w      r7, [sb, #0x28]
003042d0  subs       r3, r1, r0
003042d2  adds       r1, r2, r0
003042d4  str.w      r3, [sb, #8]
003042d8  str.w      r1, [sb, #0x1c]
003042dc  adds       r1, r7, r0
003042de  str.w      r1, [sb, #0x28]
003042e2  ldr.w      r2, [sb, #0x2c]
003042e6  cmp        r1, r2
003042e8  ble        #0x3042f8
003042ea  subs       r1, r1, r2
003042ec  str.w      r1, [sb, #0x28]
003042f0  ldr        r1, [r5, #0x34]
003042f2  add.w      r1, r1, #0x3e8
003042f6  str        r1, [r5, #0x34]
003042f8  cmp        r0, #0
003042fa  mov        r7, sl
003042fc  bne        #0x304304
003042fe  cmp        r3, #0
00304300  bgt.w      #0x3041dc
00304304  cbnz       r3, #0x304310
00304306  ldr        r0, [sp, #0x10]
00304308  mov        r1, r0
0030430a  ldr        r0, [r0]
0030430c  adds       r0, #1
0030430e  str        r0, [r1]
00304310  ldr.w      r0, [sb, #0x10]
00304314  cmp        r0, #0
00304316  bne        #0x30439e
00304318  ldr        r0, [sp, #0x10]
0030431a  ldr.w      r1, [r5, #0xc4]
0030431e  ldr        r0, [r0]
00304320  cmp        r0, r1
00304322  blo.w      #0x3041a8
00304326  b          #0x30439e
00304328  ldr        r0, [sp, #0x10]
0030432a  mov.w      r8, #-1
0030432e  mov        r1, r0
00304330  ldr        r0, [r0]
00304332  adds       r0, #1
00304334  str        r0, [r1, #4]
00304336  movs       r0, #1
00304338  str.w      r0, [sb, #0x30]
0030433c  str        r4, [r5, #0x5c]
0030433e  lsls       r0, r0, #0x1f
00304340  beq        #0x304384
00304342  mov        sl, r7
00304344  ldr        r7, [sp, #0x24]
00304346  movs       r1, #0
00304348  mov        r2, r5
0030434a  mov        r0, r7
0030434c  bl         #0x304970
00304350  mov        r0, r7
00304352  mov        r1, r5
00304354  bl         #0x303fd8
00304358  cbnz       r0, #0x3043d0
0030435a  ldr.w      r0, [sb, #0x24]
0030435e  mov.w      r8, #0
00304362  mov        r7, sl
00304364  str        r0, [r5, #0x34]
00304366  ldr        r0, [sp, #0x10]
00304368  str.w      r8, [sb, #0x30]
0030436c  ldr.w      r1, [r5, #0xbc]
00304370  ldr        r0, [r0]
00304372  umull      ip, r3, r1, r0
00304376  asrs       r2, r0, #0x1f
00304378  mla        r1, r1, r2, r3
0030437c  strd       ip, r1, [sb]
00304380  b          #0x304388
00304382  nop        
00304384  ldr        r0, [sp, #0x10]
00304386  ldr        r0, [r0]
00304388  ldr.w      r1, [r5, #0xc4]
0030438c  cmp        r0, r1
0030438e  blo.w      #0x3041a4
00304392  mov.w      r8, #1
00304396  mov        r0, r8
00304398  add        sp, #0x2c
0030439a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030439e  movs       r0, #1
003043a0  mov.w      r3, #0x3e8
003043a4  str        r0, [r5, #0x5c]
003043a6  ldrd       r0, r1, [sb]
003043aa  ldr.w      r2, [sb, #0x2c]
003043ae  umull      r0, r7, r0, r3
003043b2  mla        r1, r1, r3, r7
003043b6  bl         #0x304080
003043ba  str        r0, [r5, #0x34]
003043bc  ldr        r2, [sp, #4]
003043be  ldr        r1, [r5, #0x30]
003043c0  strd       r1, r0, [r2]
003043c4  ldr        r1, [r5, #0x38]
003043c6  str        r1, [r2, #0x14]
003043c8  ldr        r1, [r5, #0x44]
003043ca  str        r0, [r2, #0x1c]
003043cc  str        r1, [r2, #8]
003043ce  b          #0x304396
003043d0  mov        r8, r0
003043d2  b          #0x304396
003043d4  push       {r4, r5, r6, r7, lr}
003043d6  sub        sp, #0xc
003043d8  mov        r5, r0
003043da  ldr        r6, [r0, #0x40]
003043dc  movs       r0, #7
003043de  movs       r4, #0
003043e0  str        r0, [sp, #4]
003043e2  mov        r0, sp
003043e4  str        r4, [sp]
003043e6  bl         #0x303e10
003043ea  cbnz       r0, #0x30444a
003043ec  ldr        r7, [r5, #0x4c]
003043ee  movs       r1, #0
003043f0  movw       r2, #0x45d8
003043f4  movs       r3, #1
003043f6  mov        r0, r7
003043f8  bl         #0x30450e
003043fc  ldr        r0, [r5, #4]
003043fe  movs       r2, #0
00304400  str        r0, [r7, #0x60]
00304402  ldr        r0, [r5, #0x20]
00304404  str        r0, [r7, #0x18]
00304406  ldr        r0, [r5, #0x14]
00304408  str        r0, [r7, #0xc]
0030440a  ldr        r0, [r5, #0x18]
0030440c  str        r0, [r7, #0x40]
0030440e  ldr        r0, [r5, #8]
00304410  str        r0, [r7, #0x44]
00304412  ldr        r0, [r5, #0xc]
00304414  str        r0, [r7, #8]
00304416  ldr        r0, [r5, #0x10]
00304418  str        r0, [r7, #0x50]
0030441a  ldr        r0, [r5, #0x2c]
0030441c  str        r0, [r7, #4]
0030441e  ldr        r1, [r5, #0x28]
00304420  str        r1, [r7]
00304422  ldr        r1, [r5, #0x40]
00304424  str        r0, [r7, #0x2c]
00304426  movw       r0, #0x2e78
0030442a  add        r0, r7
0030442c  str        r0, [r7, #0x24]
0030442e  str        r1, [r7, #0x48]
00304430  mov        r0, r6
00304432  movs       r1, #0
00304434  ldr        r3, [r6, #8]
00304436  blx        r3
00304438  movw       r0, #0x2e70
0030443c  movw       r1, #0x2e74
00304440  str        r4, [r7, r0]
00304442  ldr        r0, [r5, #0x28]
00304444  str        r0, [r7, r1]
00304446  str        r4, [r7, #0x5c]
00304448  mov        r4, r7
0030444a  mov        r0, r4
0030444c  add        sp, #0xc
0030444e  pop        {r4, r5, r6, r7, pc}
00304450  bx         lr
00304452  nop        
00304454  push       {r4, r5, r6, lr}
00304456  movs       r6, #0
00304458  cmp        r1, #7
0030445a  bhi        #0x3044da
0030445c  mov        r4, r0
0030445e  mov        r5, r2
00304460  tbb        [pc, r1]
00304464  subs       r3, #4
00304466  lsrs       r3, r7, #0xc
00304468  movs       r6, #0x21
0030446a  adds       r1, #0x3b
0030446c  mov        r0, r5
0030446e  bl         #0x3047a0
00304472  cbz        r0, #0x3044de
00304474  mov.w      r6, #-1
00304478  b          #0x3044da
0030447a  movs       r0, #0
0030447c  movw       r2, #0xeba4
00304480  str        r0, [r4, #0x5c]
00304482  movt       r2, #0xd5
00304486  ldr        r1, [r4]
00304488  ldr        r0, [r4, #0x34]
0030448a  cmp        r1, r2
0030448c  bne        #0x30449c
0030448e  movw       r1, #0xdac
00304492  cmp        r0, r1
00304494  itt        le
00304496  strle      r1, [r4, #0x34]
00304498  movwle     r0, #0xdac
0030449c  movw       r1, #0x2e58
003044a0  movs       r6, #0
003044a2  str        r0, [r4, r1]
003044a4  b          #0x3044da
003044a6  mov        r0, r4
003044a8  mov        r1, r5
003044aa  pop.w      {r4, r5, r6, lr}
003044ae  b          #0x304128
003044b0  ldr        r0, [r5, #0x1c]
003044b2  cmp.w      r0, #-1
003044b6  bgt        #0x3044be
003044b8  ldr        r1, [r4, #0x60]
003044ba  add        r0, r1
003044bc  str        r0, [r5, #0x1c]
003044be  str        r0, [r5, #4]
003044c0  str        r0, [r4, #0x34]
003044c2  movs       r6, #0
003044c4  b          #0x3044da
003044c6  mov        r0, r5
003044c8  movs       r1, #0
003044ca  movs       r2, #0x1c
003044cc  movs       r3, #1
003044ce  movs       r6, #0
003044d0  bl         #0x30450e
003044d4  movw       r0, #0x45d8
003044d8  str        r0, [r5]
003044da  mov        r0, r6
003044dc  pop        {r4, r5, r6, pc}
003044de  mov        r0, r5
003044e0  bl         #0x3043d4
003044e4  cbz        r0, #0x3044f2
003044e6  movw       r1, #0x2e6c
003044ea  movs       r6, #0
003044ec  str        r0, [r4]
003044ee  str        r6, [r0, r1]
003044f0  b          #0x3044da
003044f2  mvn        r6, #2
003044f6  b          #0x3044da
003044f8  svc        #0xf
003044fa  svc        #0xb
003044fc  svc        #0x41
003044fe  svc        #0x11
00304500  svc        #6
00304502  svc        #2
00304504  svc        #0x41
00304506  svc        #0x40
00304508  svc        #0x40
0030450a  svc        #0x42
0030450c  svc        #0x40
0030450e  svc        #0x10
00304510  svc        #7
00304512  svc        #9
00304514  svc        #0xa
00304516  svc        #8
00304518  svc        #1
0030451a  svc        #0x41
0030451c  svc        #0x43
0030451e  svc        #0x45
00304520  svc        #0
00304522  movs       r0, r0
00304524  push.w     {r4, r5, r6, r7, r8, sb, lr}
00304528  sub        sp, #4
0030452a  mov        r4, r1
0030452c  cmp        r1, #1
0030452e  blt        #0x304580
00304530  mov        r6, r0
00304532  ldr        r0, [r0, #0x30]
00304534  mov        r8, r2
00304536  movs       r5, #0
00304538  ldr        r1, [r6, #0x34]
0030453a  ldr.w      sb, [r6, #0x40]
0030453e  subs       r0, r0, r1
00304540  add.w      r0, r0, #0x200
00304544  cmp        r1, #1
00304546  blt        #0x304558
00304548  ldrb       r1, [r0, r5]
0030454a  strb.w     r1, [r8, r5]
0030454e  adds       r5, #1
00304550  ldr        r1, [r6, #0x34]
00304552  subs       r1, #1
00304554  b          #0x304574
00304556  nop        
00304558  ldr        r0, [r6, #0x30]
0030455a  ldr.w      r7, [sb]
0030455e  movs       r1, #1
00304560  mov.w      r2, #0x200
00304564  mov        r3, sb
00304566  blx        r7
00304568  cmp        r0, #1
0030456a  blt        #0x30457c
0030456c  ldrd       r2, r1, [r6, #0x30]
00304570  add        r1, r0
00304572  subs       r0, r2, r5
00304574  str        r1, [r6, #0x34]
00304576  cmp        r5, r4
00304578  blt        #0x304544
0030457a  b          #0x304580
0030457c  mov.w      r4, #-1
00304580  mov        r0, r4
00304582  add        sp, #4
00304584  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00304588  push       {r4, r5, r6, lr}
0030458a  mov        r4, r0
0030458c  ldr        r0, [r0, #0x34]
0030458e  mov        r5, r1
00304590  cmp        r0, r1
00304592  ble        #0x304598
00304594  subs       r0, r0, r5
00304596  b          #0x3045d2
00304598  subs       r0, r5, r0
0030459a  movw       r1, #0x1ff
0030459e  ldr        r6, [r4, #0x40]
003045a0  bic.w      r1, r0, r1
003045a4  cbz        r1, #0x3045ae
003045a6  ldr        r3, [r6, #8]
003045a8  mov        r0, r6
003045aa  movs       r2, #1
003045ac  blx        r3
003045ae  ldr        r0, [r4, #0x30]
003045b0  ldr.w      ip, [r6]
003045b4  movs       r1, #1
003045b6  mov.w      r2, #0x200
003045ba  mov        r3, r6
003045bc  blx        ip
003045be  cmp        r0, #1
003045c0  itt        lt
003045c2  movlt.w    r0, #-1
003045c6  poplt      {r4, r5, r6, pc}
003045c8  ldr        r1, [r4, #0x34]
003045ca  subs       r1, r5, r1
003045cc  bfc        r1, #9, #0x17
003045d0  subs       r0, r0, r1
003045d2  str        r0, [r4, #0x34]
003045d4  movs       r0, #0
003045d6  pop        {r4, r5, r6, pc}
003045d8  push       {r4, r5, r6, lr}
003045da  mov        r4, r0
003045dc  movw       r0, #0x1ff
003045e0  mov        r5, r1
003045e2  movs       r2, #0
003045e4  ldr        r6, [r4, #0x40]
003045e6  bics       r1, r0
003045e8  ldr        r3, [r6, #8]
003045ea  mov        r0, r6
003045ec  blx        r3
003045ee  ldr.w      ip, [r6]
003045f2  ldr        r0, [r4, #0x30]
003045f4  movs       r1, #1
003045f6  mov.w      r2, #0x200
003045fa  mov        r3, r6
003045fc  blx        ip
003045fe  cmp        r0, #1
00304600  iteee      lt
00304602  movlt.w    r0, #-1
00304606  bfcge      r5, #9, #0x17
0030460a  subge      r0, r0, r5
0030460c  strge      r0, [r4, #0x34]
0030460e  it         ge
00304610  movge      r0, #0
00304612  pop        {r4, r5, r6, pc}
00304614  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304618  sub        sp, #0xc
0030461a  ldr        r1, [r0, #0x2c]
0030461c  mov        r4, r0
0030461e  bl         #0x3045d8
00304622  ldr        r6, [r4, #0x30]
00304624  mov        r0, r4
00304626  movs       r1, #6
00304628  add.w      r7, r6, #0x200
0030462c  mov        r2, r7
0030462e  bl         #0x304524
00304632  ldrb.w     r0, [r6, #0x204]
00304636  ldrb.w     r1, [r6, #0x205]
0030463a  orr.w      r0, r0, r1, lsl #8
0030463e  movw       r1, #0xf8c
00304642  cmp        r0, r1
00304644  blo        #0x3046f6
00304646  mov        r0, r4
00304648  movs       r1, #2
0030464a  bl         #0x304588
0030464e  mov        r0, r4
00304650  movs       r1, #0x1c
00304652  mov        r2, r7
00304654  bl         #0x304524
00304658  ldr.w      r0, [r6, #0x208]
0030465c  ldr.w      sl, [r6, #0x200]
00304660  ldr.w      r5, [r6, #0x204]
00304664  str        r0, [sp, #4]
00304666  ldr.w      r0, [r6, #0x20c]
0030466a  sub.w      r1, sl, #0x24
0030466e  str        r0, [sp, #8]
00304670  mov        r0, r4
00304672  bl         #0x304588
00304676  mov        r0, r4
00304678  mov        r1, r5
0030467a  mov        r2, r7
0030467c  bl         #0x304524
00304680  ldrb.w     r0, [r6, #0x211]
00304684  ldrb.w     r1, [r6, #0x210]
00304688  ldr.w      fp, [r6, #0x208]
0030468c  ldrb.w     r8, [r6, #0x201]
00304690  ldr.w      sb, [r6, #0x204]
00304694  ldr.w      r7, [r6, #0x20c]
00304698  mov.w      r3, #0x3e8
0030469c  orr.w      r0, r1, r0, lsl #8
003046a0  ldrb.w     r1, [r6, #0x200]
003046a4  mov        r2, fp
003046a6  str        r0, [r4, #0x18]
003046a8  str        r1, [sp]
003046aa  ldrb.w     r0, [r6, #0x212]
003046ae  ldrb.w     r1, [r6, #0x213]
003046b2  orr.w      r0, r0, r1, lsl #8
003046b6  asr.w      r1, fp, #0x1f
003046ba  str        r0, [r4, #0x14]
003046bc  subs       r0, r7, #1
003046be  smlal      r2, r1, r0, sb
003046c2  umull      r0, r2, r2, r3
003046c6  mla        r1, r1, r3, r2
003046ca  ldr.w      r2, [r6, #0x214]
003046ce  str        r2, [r4, #0x10]
003046d0  bl         #0x304080
003046d4  strd       sb, fp, [r4, #0x1c]
003046d8  str        r0, [r4, #4]
003046da  mov        r0, r4
003046dc  ldr        r1, [sp, #4]
003046de  bl         #0x304588
003046e2  ldr        r1, [sp, #8]
003046e4  mov        r0, r4
003046e6  bl         #0x304588
003046ea  ldr        r0, [sp]
003046ec  add.w      r6, r5, sl
003046f0  orr.w      r5, r0, r8, lsl #8
003046f4  b          #0x30477c
003046f6  movw       r1, #0xf6f
003046fa  cmp        r0, r1
003046fc  ittt       lo
003046fe  movlo.w    r0, #-1
00304702  addlo      sp, #0xc
00304704  poplo.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304708  mov        r0, r4
0030470a  movs       r1, #0x1a
0030470c  mov        r2, r7
0030470e  bl         #0x304524
00304712  movs       r0, #0x10
00304714  ldr.w      r5, [r6, #0x216]
00304718  ldrb.w     r8, [r6, #0x200]
0030471c  ldrb.w     sb, [r6, #0x201]
00304720  ldr.w      sl, [r6, #0x20a]
00304724  ldr.w      r7, [r6, #0x212]
00304728  mov.w      fp, #0x48000
0030472c  mov.w      r3, #0x3e8
00304730  str        r0, [r4, #0x18]
00304732  ldrb.w     r0, [r6, #0x204]
00304736  ldrb.w     r1, [r6, #0x205]
0030473a  mov        r2, r5
0030473c  orr.w      r0, r0, r1, lsl #8
00304740  asrs       r1, r5, #0x1f
00304742  str        r0, [r4, #0x14]
00304744  subs       r0, r7, #1
00304746  smlal      r2, r1, r0, fp
0030474a  umull      r0, r2, r2, r3
0030474e  mla        r1, r1, r3, r2
00304752  ldr.w      r2, [r6, #0x206]
00304756  str        r2, [r4, #0x10]
00304758  bl         #0x304080
0030475c  str        r0, [r4, #4]
0030475e  add.w      r1, sl, #8
00304762  mov        r0, r4
00304764  bl         #0x304588
00304768  lsls       r1, r7, #2
0030476a  mov        r0, r4
0030476c  strd       fp, r5, [r4, #0x1c]
00304770  bl         #0x304588
00304774  add.w      r6, sl, #0x28
00304778  orr.w      r5, r8, sb, lsl #8
0030477c  ldr        r1, [r4, #0x28]
0030477e  ldr        r2, [r4, #4]
00304780  lsls       r0, r1, #3
00304782  lsrs       r1, r1, #0x1d
00304784  bl         #0x304080
00304788  strd       r6, r7, [r4, #0x30]
0030478c  str        r0, [r4, #8]
0030478e  movs       r0, #0
00304790  cmp.w      r5, #0xfa0
00304794  it         ge
00304796  movge.w    r0, #-1
0030479a  add        sp, #0xc
0030479c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003047a0  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003047a4  sub        sp, #4
003047a6  movs       r7, #0
003047a8  mov        r4, r0
003047aa  movs       r1, #0
003047ac  movs       r2, #2
003047ae  strd       r7, r7, [r0, #0x44]
003047b2  movs       r0, #2
003047b4  str        r0, [r4, #0x14]
003047b6  ldrd       sb, r8, [r4, #0x30]
003047ba  ldr        r5, [r4, #0x40]
003047bc  ldr.w      sl, [r4, #0x4c]
003047c0  ldr        r3, [r5, #8]
003047c2  mov        r0, r5
003047c4  blx        r3
003047c6  ldr        r2, [r5, #0xc]
003047c8  mov        r0, r5
003047ca  movs       r1, #0
003047cc  blx        r2
003047ce  ldr        r3, [r5, #8]
003047d0  mov        fp, r0
003047d2  mov        r0, r5
003047d4  movs       r1, #0
003047d6  movs       r2, #0
003047d8  blx        r3
003047da  cmp.w      fp, #0x200
003047de  str.w      fp, [r4, #0x28]
003047e2  blo        #0x3048d2
003047e4  movw       r0, #0x3078
003047e8  movs       r1, #0xa
003047ea  add.w      r5, sl, r0
003047ee  movw       r0, #0x2e78
003047f2  add        r0, sl
003047f4  mov        r2, r5
003047f6  strd       r0, r7, [r4, #0x30]
003047fa  mov        r0, r4
003047fc  bl         #0x304524
00304800  cmp        r0, #0
00304802  blt        #0x3048d2
00304804  movs       r7, #0
00304806  nop        
00304808  ldrb       r0, [r5]
0030480a  cmp        r0, #0x49
0030480c  bne        #0x30485c
0030480e  ldrb       r0, [r5, #1]
00304810  cmp        r0, #0x44
00304812  bne        #0x30485c
00304814  ldrb       r0, [r5, #2]
00304816  cmp        r0, #0x33
00304818  bne        #0x30485c
0030481a  ldrb       r0, [r5, #6]
0030481c  ldrb       r3, [r5, #7]
0030481e  ldrb       r1, [r5, #8]
00304820  ldrb       r2, [r5, #9]
00304822  orr.w      r6, r3, r0
00304826  orrs       r6, r1
00304828  orrs       r6, r2
0030482a  sxtb       r6, r6
0030482c  cmp        r6, #0
0030482e  blt        #0x30485c
00304830  lsls       r3, r3, #0xe
00304832  orr.w      r0, r3, r0, lsl #21
00304836  orr.w      r0, r0, r1, lsl #7
0030483a  orrs       r0, r2
0030483c  adds       r1, r0, r7
0030483e  add.w      r7, r1, #0xa
00304842  cmp        fp, r7
00304844  blo        #0x3048d2
00304846  mov        r0, r4
00304848  bl         #0x304588
0030484c  mov        r0, r4
0030484e  movs       r1, #0xa
00304850  mov        r2, r5
00304852  bl         #0x304524
00304856  cmp        r0, #0xa
00304858  bge        #0x304808
0030485a  b          #0x3048d2
0030485c  movw       r6, #0x3082
00304860  mov        r0, r4
00304862  movs       r1, #2
00304864  str        r7, [r4, #0x2c]
00304866  add.w      r2, sl, r6
0030486a  bl         #0x304524
0030486e  ldrb       r1, [r5, #1]
00304870  ldrb       r0, [r5]
00304872  movw       r3, #0x307b
00304876  ldrb       r2, [r5, #2]
00304878  ldrb.w     r3, [sl, r3]
0030487c  lsls       r1, r1, #0x10
0030487e  orr.w      r0, r1, r0, lsl #24
00304882  orr.w      r0, r0, r2, lsl #8
00304886  movw       r2, #0x4320
0030488a  adds       r1, r0, r3
0030488c  movt       r2, #0x4d41
00304890  mov.w      r0, #-1
00304894  cmp        r1, r2
00304896  bne        #0x3048d6
00304898  ldrb       r3, [r5, #9]
0030489a  ldrb       r2, [r5, #8]
0030489c  ldrb.w     r1, [sl, r6]
003048a0  lsls       r3, r3, #0x10
003048a2  orr.w      r2, r3, r2, lsl #24
003048a6  orr.w      r1, r2, r1, lsl #8
003048aa  movw       r2, #0x3083
003048ae  ldrb.w     r2, [sl, r2]
003048b2  add        r1, r2
003048b4  movw       r2, #0x5645
003048b8  movt       r2, #0x5741
003048bc  cmp        r1, r2
003048be  beq        #0x3048d6
003048c0  mov        r0, r4
003048c2  bl         #0x304614
003048c6  cmp        r0, #0
003048c8  blt        #0x3048d6
003048ca  bne        #0x3048d2
003048cc  ldr        r0, [r4, #0x24]
003048ce  cmp        r0, #0x55
003048d0  bne        #0x3048e0
003048d2  mov.w      r0, #-1
003048d6  strd       sb, r8, [r4, #0x30]
003048da  add        sp, #4
003048dc  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003048e0  movw       r1, #0x4dd3
003048e4  ldr        r0, [r4, #0x10]
003048e6  movt       r1, #0x1062
003048ea  smmul      r0, r0, r1
003048ee  asrs       r1, r0, #6
003048f0  add.w      r0, r1, r0, lsr #31
003048f4  str        r0, [r4, #0xc]
003048f6  movs       r0, #0
003048f8  b          #0x3048d6
003048fa  mov.w      r2, #0
003048fe  push       {lr}
00304900  mov        r3, r2
00304902  mov        ip, r2
00304904  mov        lr, r2
00304906  subs       r1, #0x20
00304908  ittt       hs
0030490a  stmhs.w    r0!, {r2, r3, ip, lr}
0030490e  stmhs.w    r0!, {r2, r3, ip, lr}
00304912  subshs.w   r1, r1, #0x20
00304916  bhs.w      #0x304908
0030491a  lsls       r1, r1, #0x1c
0030491c  it         hs
0030491e  stmhs.w    r0!, {r2, r3, ip, lr}
00304922  it         mi
00304924  stmmi      r0!, {r2, r3}
00304926  ldr        lr, [sp], #4
0030492a  lsls       r1, r1, #2
0030492c  it         hs
0030492e  strhs      r2, [r0], #4
00304932  it         eq
00304934  bxeq       lr
00304936  it         mi
00304938  strhmi     r2, [r0], #2
0030493c  tst.w      r1, #0x40000000
00304940  it         ne
00304942  strbne     r2, [r0], #1
00304946  bx         lr
00304948  movw       ip, #0xaccb
0030494c  movt       ip, #0x1b00
00304950  bx         ip
00304952  movw       ip, #0xb14b
00304956  movt       ip, #0x1b00
0030495a  bx         ip
0030495c  movw       ip, #0xbd5d
00304960  movt       ip, #0x1b00
00304964  bx         ip
00304966  movw       ip, #0xc0ed
0030496a  movt       ip, #0x1b00
0030496e  bx         ip
00304970  movw       ip, #0xa123
00304974  movt       ip, #0x1b00
00304978  bx         ip
0030497a  movw       ip, #0xa001
0030497e  movt       ip, #0x1b00
00304982  bx         ip
00304984  movw       ip, #0xb901
00304988  movt       ip, #0x1b00
0030498c  bx         ip
0030498e  movw       ip, #0xa1fd
00304992  movt       ip, #0x1b00
00304996  bx         ip
00304998  movw       ip, #0xa1a1
0030499c  movt       ip, #0x1b00
003049a0  bx         ip
003049a2  movw       ip, #0xa1b9
003049a6  movt       ip, #0x1b00
003049aa  bx         ip
003049ac  movw       ip, #0xbcf9
003049b0  movt       ip, #0x1b00
003049b4  bx         ip
003049b6  movw       ip, #0xac51
003049ba  movt       ip, #0x1b00
003049be  bx         ip
003049c0  movw       ip, #0xb0cd
003049c4  movt       ip, #0x1b00
003049c8  bx         ip
003049ca  adds       r1, #0x32
003049cc  ldr        r5, [r6, r0]
003049ce  movs       r0, r0
003049d0  bics       pc, r0, #0x1fe
003049d4  movs       r1, r0
003049d6  movs       r0, r0
