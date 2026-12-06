; ADWAV.AL  code seg file=0x1000..0x1fbc runtime=0x303e00..0x304dbc mode=arm32 insns=1436 skipped=0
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
00303e20  bl         #0x304cf8
00303e24  add        r0, sp, #4
00303e26  movs       r1, #0
00303e28  movs       r2, #0
00303e2a  movs       r3, #0x51
00303e2c  bl         #0x304cf8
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
00303ec2  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303ec6  sub        sp, #0xc
00303ec8  mov        sl, r0
00303eca  movw       r0, #0x22ec
00303ece  ldr        r6, [r1, #0x10]
00303ed0  mov        sb, r1
00303ed2  movs       r1, #0
00303ed4  mov.w      r2, #0xa00
00303ed8  movs       r3, #1
00303eda  add        r0, sl
00303edc  ldr.w      fp, [sl, #0x2c4]
00303ee0  str        r0, [r6, #4]
00303ee2  add.w      r0, sl, #0x2ec
00303ee6  str        r0, [r6]
00303ee8  ldr.w      r0, [sl, #0xc]
00303eec  str        r0, [r6, #8]
00303eee  ldr.w      r0, [sl, #0x2e0]
00303ef2  strd       r1, r0, [r6, #0xc]
00303ef6  movs       r1, #0
00303ef8  ldr.w      r0, [sl, #0x2e8]
00303efc  ldr.w      r8, [sl, #0x2bc]
00303f00  bl         #0x304d0e
00303f04  ldr.w      r0, [sl, #0x2b4]
00303f08  cmp        r0, #0x11
00303f0a  blt.w      #0x304020
00303f0e  ldr.w      r0, [sl, #0xc]
00303f12  cmp        r0, #2
00303f14  blt.w      #0x304020
00303f18  ldr.w      r0, [sl, #0x2bc]
00303f1c  ldr.w      r8, [sl, #0x2e8]
00303f20  ldr        r4, [r6]
00303f22  str        r6, [sp, #4]
00303f24  ldr        r6, [r6, #4]
00303f26  str.w      sb, [sp, #8]
00303f2a  add.w      sb, sl, #0x20
00303f2e  movs       r5, #0
00303f30  str        r0, [sp]
00303f32  nop        
00303f34  mov        r0, r8
00303f36  mov        r1, sb
00303f38  mov.w      r2, #0x200
00303f3c  movs       r3, #0
00303f3e  bl         #0x304d0e
00303f42  ldr.w      r7, [fp]
00303f46  add.w      r0, r8, #0x200
00303f4a  movs       r1, #1
00303f4c  mov.w      r2, #0x200
00303f50  mov        r3, fp
00303f52  blx        r7
00303f54  ldr.w      r7, [fp]
00303f58  add.w      r0, r8, #0x400
00303f5c  movs       r1, #1
00303f5e  mov.w      r2, #0x200
00303f62  mov        r3, fp
00303f64  blx        r7
00303f66  ldr.w      r7, [fp]
00303f6a  add.w      r0, r8, #0x600
00303f6e  movs       r1, #1
00303f70  mov.w      r2, #0x200
00303f74  mov        r3, fp
00303f76  blx        r7
00303f78  ldr.w      r1, [sl, #0x2e4]
00303f7c  mov        r7, r0
00303f7e  ldr.w      r0, [sl, #0x2b4]
00303f82  add.w      r1, r1, #0x600
00303f86  cmp        r0, #0x19
00303f88  str.w      r1, [sl, #0x2e4]
00303f8c  blt        #0x303fb4
00303f8e  ldr.w      r7, [fp]
00303f92  add.w      r0, r8, #0x800
00303f96  movs       r1, #1
00303f98  mov.w      r2, #0x200
00303f9c  mov        r3, fp
00303f9e  blx        r7
00303fa0  mov        r7, r0
00303fa2  ldr.w      r0, [sl, #0x2e4]
00303fa6  add.w      r0, r0, #0x200
00303faa  str.w      r0, [sl, #0x2e4]
00303fae  mov.w      r0, #0xa00
00303fb2  b          #0x303fb8
00303fb4  mov.w      r0, #0x800
00303fb8  add        r0, r8
00303fba  mov.w      r2, #0x200
00303fbe  movs       r3, #0
00303fc0  sub.w      r1, r0, #0x200
00303fc4  mov        r0, sb
00303fc6  bl         #0x304d0e
00303fca  cmp.w      r7, #0x200
00303fce  bne.w      #0x30418e
00303fd2  ldr.w      r0, [sl]
00303fd6  ldr.w      r1, [sl, #0x2e4]
00303fda  cmp        r1, r0
00303fdc  bhi.w      #0x30418e
00303fe0  ldr.w      r1, [sl, #0x1c]
00303fe4  ldr.w      r0, [sl, #0x2e8]
00303fe8  rsb.w      r1, r1, #0x200
00303fec  adds       r2, r0, r1
00303fee  ldr.w      r0, [sl, #0x2b4]
00303ff2  cmp        r0, #0x19
00303ff4  blt        #0x304000
00303ff6  mov        r0, r4
00303ff8  mov        r1, r6
00303ffa  bl         #0x304d86
00303ffe  b          #0x304008
00304000  mov        r0, r4
00304002  mov        r1, r6
00304004  bl         #0x304d90
00304008  adds       r5, #1
0030400a  ldr.w      r8, [sl, #0x2e8]
0030400e  add.w      r6, r6, #0x400
00304012  add.w      r4, r4, #0x400
00304016  cmp        r5, #2
00304018  blo        #0x303f34
0030401a  ldm.w      sp, {r4, r6, sb}
0030401e  b          #0x304110
00304020  ldr.w      r5, [sl, #0x1c]
00304024  ldr.w      r4, [sl, #0x2e8]
00304028  cmp        r5, #1
0030402a  blt        #0x304056
0030402c  rsb.w      r0, r5, #0x200
00304030  cmp        r8, r5
00304032  add        r0, sl
00304034  add.w      r1, r0, #0x20
00304038  ble        #0x3040ee
0030403a  mov        r0, r4
0030403c  mov        r2, r5
0030403e  movs       r3, #0
00304040  mov        r7, r6
00304042  movs       r6, #0
00304044  bl         #0x304d0e
00304048  str.w      r6, [sl, #0x1c]
0030404c  mov        r6, r7
0030404e  sub.w      r0, r8, r5
00304052  add        r4, r5
00304054  b          #0x304058
00304056  mov        r0, r8
00304058  cmp        r0, #1
0030405a  blt        #0x304106
0030405c  strd       r6, sb, [sp, #4]
00304060  add.w      r6, sl, #0x20
00304064  movs       r1, #1
00304066  mov.w      r2, #0x200
0030406a  mov        r3, fp
0030406c  mov.w      sb, #1
00304070  ldr.w      r7, [fp]
00304074  mov        r0, r6
00304076  blx        r7
00304078  ldr.w      r1, [sl, #0x2e4]
0030407c  cmp.w      r0, #0x200
00304080  add.w      r1, r1, #0x200
00304084  str.w      r1, [sl, #0x2e4]
00304088  bne.w      #0x30424c
0030408c  subw       r0, r8, #0x201
00304090  mvns       r2, r5
00304092  mov.w      sb, #1
00304096  subs       r0, r0, r5
00304098  orr.w      r2, r2, r2, asr #31
0030409c  subs       r5, r0, r2
0030409e  nop        
003040a0  ldr.w      r0, [sl]
003040a4  cmp        r1, r0
003040a6  bhi        #0x30418e
003040a8  add.w      r2, r5, #0x200
003040ac  cmp.w      r2, #0x200
003040b0  ble.w      #0x304254
003040b4  mov        r0, r4
003040b6  mov        r1, r6
003040b8  mov.w      r2, #0x200
003040bc  movs       r3, #0
003040be  bl         #0x304d0e
003040c2  ldr.w      r7, [fp]
003040c6  mov        r0, r6
003040c8  movs       r1, #1
003040ca  mov.w      r2, #0x200
003040ce  mov        r3, fp
003040d0  blx        r7
003040d2  ldr.w      r1, [sl, #0x2e4]
003040d6  sub.w      r5, r5, #0x200
003040da  add.w      r4, r4, #0x200
003040de  cmp.w      r0, #0x200
003040e2  add.w      r1, r1, #0x200
003040e6  str.w      r1, [sl, #0x2e4]
003040ea  beq        #0x3040a0
003040ec  b          #0x30424c
003040ee  mov        r0, r4
003040f0  mov        r2, r8
003040f2  movs       r3, #0
003040f4  bl         #0x304d0e
003040f8  ldr.w      r0, [sl, #0x1c]
003040fc  sub.w      r0, r0, r8
00304100  str.w      r0, [sl, #0x1c]
00304104  movs       r0, #0
00304106  ldr.w      r1, [sl, #0x2bc]
0030410a  ldr.w      r8, [sl, #0x2e8]
0030410e  subs       r4, r1, r0
00304110  ldr.w      r0, [sl, #0x2ac]
00304114  ldr.w      r1, [sl, #0x2b8]
00304118  add        r0, r4
0030411a  str.w      r0, [sl, #0x2ac]
0030411e  str        r1, [r6, #0xc]
00304120  ldr.w      r0, [sl, #0x2b4]
00304124  cmp        r0, #0x11
00304126  blt        #0x304130
00304128  ldr.w      r0, [sl, #0xc]
0030412c  cmp        r0, #1
0030412e  bgt        #0x30413c
00304130  ldrd       r0, r7, [sl, #0x2c8]
00304134  mov        r1, r8
00304136  mov        r2, r6
00304138  mov        r3, r4
0030413a  blx        r7
0030413c  ldr        r2, [r6, #8]
0030413e  cmp        r2, #1
00304140  bne        #0x304152
00304142  ldrd       r1, r0, [r6]
00304146  ldr        r2, [r6, #0xc]
00304148  movs       r3, #0
0030414a  lsls       r2, r2, #2
0030414c  bl         #0x304d0e
00304150  ldr        r2, [r6, #8]
00304152  ldr.w      r1, [sl, #0x2e0]
00304156  cmp        r2, #2
00304158  str        r1, [r6, #0x10]
0030415a  ldr        r0, [r6]
0030415c  blt        #0x304176
0030415e  cmp        r1, #0x20
00304160  bne        #0x304194
00304162  ldr        r0, [r6, #0xc]
00304164  cmp        r0, #1
00304166  blt        #0x3041dc
00304168  movs       r0, #0
0030416a  nop        
0030416c  ldr        r1, [r6, #0xc]
0030416e  adds       r0, #1
00304170  cmp        r0, r1
00304172  blt        #0x30416c
00304174  b          #0x3041dc
00304176  cmp        r1, #0x20
00304178  bne        #0x3041c0
0030417a  ldr        r0, [r6, #0xc]
0030417c  cmp        r0, #1
0030417e  blt        #0x3041dc
00304180  movs       r0, #0
00304182  nop        
00304184  ldr        r1, [r6, #0xc]
00304186  adds       r0, #1
00304188  cmp        r0, r1
0030418a  blt        #0x304184
0030418c  b          #0x3041dc
0030418e  mov.w      sb, #1
00304192  b          #0x30424c
00304194  cmp        r1, #0x10
00304196  bne        #0x3041dc
00304198  ldr        r1, [r6, #0xc]
0030419a  cmp        r1, #1
0030419c  blt        #0x3041dc
0030419e  ldr        r2, [r6, #4]
003041a0  movs       r3, #0
003041a2  nop        
003041a4  add.w      r7, r0, r3, lsl #2
003041a8  ldrh       r7, [r7, #2]
003041aa  strh.w     r7, [r0, r3, lsl #1]
003041ae  add.w      r7, r2, r3, lsl #2
003041b2  ldrh       r7, [r7, #2]
003041b4  strh.w     r7, [r2, r3, lsl #1]
003041b8  adds       r3, #1
003041ba  cmp        r3, r1
003041bc  blt        #0x3041a4
003041be  b          #0x3041dc
003041c0  cmp        r1, #0x10
003041c2  bne        #0x3041dc
003041c4  ldr        r1, [r6, #0xc]
003041c6  cmp        r1, #1
003041c8  blt        #0x3041dc
003041ca  movs       r2, #0
003041cc  add.w      r3, r0, r2, lsl #2
003041d0  ldrh       r3, [r3, #2]
003041d2  strh.w     r3, [r0, r2, lsl #1]
003041d6  adds       r2, #1
003041d8  cmp        r2, r1
003041da  blt        #0x3041cc
003041dc  movs       r0, #1
003041de  mov.w      r7, #0x3e8
003041e2  str.w      r0, [sl, #0x2d8]
003041e6  ldr.w      r2, [sl, #0x2b8]
003041ea  ldrd       r1, r0, [sl, #0x2d0]
003041ee  adds       r0, #1
003041f0  smull      r2, r3, r0, r2
003041f4  str.w      r0, [sl, #0x2d4]
003041f8  umull      r2, r6, r2, r7
003041fc  mla        r3, r3, r7, r6
00304200  cbz        r3, #0x304216
00304202  nop        
00304204  lsrs.w     r7, r3, #1
00304208  lsr.w      r1, r1, #1
0030420c  rrx        r2, r2
00304210  cmp        r3, #1
00304212  mov        r3, r7
00304214  bhi        #0x304204
00304216  cmp        r1, #0
00304218  it         eq
0030421a  moveq      r1, #1
0030421c  udiv       r1, r2, r1
00304220  str.w      r1, [sl, #0x2a8]
00304224  str.w      r1, [sb, #0x1c]
00304228  ldr.w      r2, [sl, #0x2ac]
0030422c  str.w      r4, [sb, #0x18]
00304230  strd       r2, r0, [sb, #0x20]
00304234  ldr.w      r0, [sl, #0x2a4]
00304238  strd       r0, r1, [sb]
0030423c  ldr.w      r0, [sl, #0x2c0]
00304240  str.w      r2, [sb, #0x14]
00304244  str.w      r0, [sb, #8]
00304248  mov.w      sb, #0
0030424c  mov        r0, sb
0030424e  add        sp, #0xc
00304250  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304254  mov        r0, r4
00304256  mov        r1, r6
00304258  movs       r3, #0
0030425a  bl         #0x304d0e
0030425e  ldrd       r6, sb, [sp, #4]
00304262  rsbs       r0, r5, #0
00304264  b          #0x304100
00304266  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030426a  sub        sp, #0x24
0030426c  mov        r5, r1
0030426e  mov        sb, r0
00304270  movs       r0, #0
00304272  movs       r1, #2
00304274  str.w      r0, [sb]
00304278  strd       r0, r0, [sb, #0x44]
0030427c  str.w      r1, [sb, #0x14]
00304280  add.w      r1, r5, #0x20
00304284  add.w      r6, r5, #0x220
00304288  strd       r1, r0, [sb, #0x30]
0030428c  mov        r0, sb
0030428e  movs       r1, #0xa
00304290  mov        r2, r6
00304292  bl         #0x304664
00304296  cmp        r0, #0
00304298  blt.w      #0x304574
0030429c  movs       r1, #0
0030429e  nop        
003042a0  ldrb       r0, [r6]
003042a2  cmp        r0, #0x49
003042a4  bne        #0x3042fe
003042a6  ldrb.w     r0, [r5, #0x221]
003042aa  cmp        r0, #0x44
003042ac  bne        #0x3042fe
003042ae  ldrb.w     r0, [r5, #0x222]
003042b2  cmp        r0, #0x33
003042b4  bne        #0x3042fe
003042b6  ldrb.w     r0, [r5, #0x226]
003042ba  ldrb.w     r7, [r5, #0x227]
003042be  ldrb.w     r2, [r5, #0x228]
003042c2  ldrb.w     r3, [r5, #0x229]
003042c6  orr.w      r4, r7, r0
003042ca  orrs       r4, r2
003042cc  orrs       r4, r3
003042ce  sxtb       r4, r4
003042d0  cmp        r4, #0
003042d2  blt        #0x3042fe
003042d4  lsls       r7, r7, #0xe
003042d6  orr.w      r0, r7, r0, lsl #21
003042da  orr.w      r0, r0, r2, lsl #7
003042de  orrs       r0, r3
003042e0  adds       r7, r0, r1
003042e2  mov        r0, sb
003042e4  mov        r1, r7
003042e6  bl         #0x3046fe
003042ea  mov        r0, sb
003042ec  movs       r1, #0xa
003042ee  mov        r2, r6
003042f0  bl         #0x304664
003042f4  add.w      r1, r7, #0xa
003042f8  cmp        r0, #0xa
003042fa  bge        #0x3042a0
003042fc  b          #0x304574
003042fe  str.w      r1, [sb, #0x2c]
00304302  addw       r2, r5, #0x22a
00304306  mov        r0, sb
00304308  movs       r1, #2
0030430a  bl         #0x304664
0030430e  ldr.w      r0, [r5, #0x220]
00304312  movw       r1, #0x4646
00304316  movt       r1, #0x5249
0030431a  rev        r0, r0
0030431c  cmp        r0, r1
0030431e  bne.w      #0x304574
00304322  ldr.w      r5, [sb, #0x40]
00304326  ldr.w      r6, [sb, #0x2c]
0030432a  movw       r0, #0x1ff
0030432e  movs       r2, #0
00304330  ldr        r3, [r5, #8]
00304332  bic.w      r1, r6, r0
00304336  mov        r0, r5
00304338  blx        r3
0030433a  ldr        r7, [r5]
0030433c  ldr.w      r0, [sb, #0x30]
00304340  movs       r1, #1
00304342  mov.w      r2, #0x200
00304346  mov        r3, r5
00304348  blx        r7
0030434a  cmp        r0, #1
0030434c  ittt       ge
0030434e  bfcge      r6, #9, #0x17
00304352  subge      r0, r0, r6
00304354  strge.w    r0, [sb, #0x34]
00304358  movs       r1, #0xc
0030435a  ldr.w      r6, [sb, #0x30]
0030435e  ldr.w      r4, [sb, #0x28]
00304362  mov        r0, sb
00304364  ldr.w      r7, [r6, #0x204]
00304368  bl         #0x3046fe
0030436c  add.w      r5, r6, #0x200
00304370  mov        r0, sb
00304372  movs       r1, #8
00304374  mov        r2, r5
00304376  bl         #0x304664
0030437a  cmp        r0, #8
0030437c  blt.w      #0x304574
00304380  add.w      r0, r7, #8
00304384  str        r4, [sp, #0x20]
00304386  add.w      r4, r6, #0x214
0030438a  mov.w      r8, #0xc
0030438e  mov.w      sl, #0x14
00304392  str        r0, [sp, #0x1c]
00304394  ldrb.w     r7, [r6, #0x206]
00304398  ldrb.w     r1, [r6, #0x207]
0030439c  ldrb.w     r3, [r6, #0x205]
003043a0  ldrb.w     r0, [r6, #0x200]
003043a4  ldrb.w     r2, [r6, #0x204]
003043a8  lsls       r7, r7, #0x10
003043aa  cmp        r0, #0x64
003043ac  orr.w      r7, r7, r1, lsl #24
003043b0  orr.w      r3, r7, r3, lsl #8
003043b4  add.w      r7, r3, r2
003043b8  bne        #0x3043d4
003043ba  ldrb.w     r2, [r6, #0x201]
003043be  cmp        r2, #0x61
003043c0  bne        #0x3043d4
003043c2  ldrb.w     r2, [r6, #0x202]
003043c6  cmp        r2, #0x74
003043c8  bne        #0x3043d4
003043ca  ldrb.w     r2, [r6, #0x203]
003043ce  cmp        r2, #0x61
003043d0  beq        #0x30449a
003043d2  nop        
003043d4  cmp        r1, #0
003043d6  bne.w      #0x304574
003043da  ldr.w      r1, [sb, #0x28]
003043de  cmp        r7, r1
003043e0  bhi.w      #0x304574
003043e4  cmp        r0, #0x66
003043e6  bne        #0x304470
003043e8  ldrb.w     r0, [r6, #0x201]
003043ec  cmp        r0, #0x6d
003043ee  bne        #0x304470
003043f0  ldrb.w     r0, [r6, #0x202]
003043f4  cmp        r0, #0x74
003043f6  bne        #0x304470
003043f8  ldrb.w     r0, [r6, #0x203]
003043fc  cmp        r0, #0x20
003043fe  bne        #0x304470
00304400  movs       r0, #0
00304402  mov        r1, r7
00304404  mov        r2, r4
00304406  mov        r8, r4
00304408  strh.w     r0, [r6, #0x226]
0030440c  mov        r0, sb
0030440e  bl         #0x304664
00304412  ldrb.w     fp, [r6, #0x214]
00304416  cmp.w      fp, #0xfe
0030441a  it         eq
0030441c  ldrbeq.w   fp, [r6, #0x22c]
00304420  ldrb.w     r0, [r6, #0x221]
00304424  ldrb.w     r1, [r6, #0x220]
00304428  ldr.w      r4, [r6, #0x21c]
0030442c  ldr.w      r2, [r6, #0x218]
00304430  cmp.w      fp, #0x11
00304434  orr.w      r3, r1, r0, lsl #8
00304438  ldrb.w     r1, [r6, #0x222]
0030443c  ldrb.w     r0, [r6, #0x216]
00304440  strd       r1, r0, [sp, #0x10]
00304444  strd       r3, r2, [sp, #8]
00304448  str        r4, [sp, #0x18]
0030444a  bhi        #0x304492
0030444c  movs       r0, #1
0030444e  movs       r1, #0xc4
00304450  mov        r4, r8
00304452  lsl.w      r0, r0, fp
00304456  movt       r1, #2
0030445a  tst        r0, r1
0030445c  iteee      eq
0030445e  moveq      r0, #0
00304460  ldrbne.w   r0, [r6, #0x226]
00304464  ldrbne.w   r1, [r6, #0x227]
00304468  orrne.w    r0, r0, r1, lsl #8
0030446c  str        r0, [sp, #4]
0030446e  b          #0x304478
00304470  mov        r0, sb
00304472  mov        r1, r7
00304474  bl         #0x3046fe
00304478  mov        r0, sb
0030447a  movs       r1, #8
0030447c  mov        r2, r5
0030447e  bl         #0x304664
00304482  add.w      r8, r7, sl
00304486  cmp        r0, #8
00304488  add.w      sl, r8, #8
0030448c  bge.w      #0x304394
00304490  b          #0x304574
00304492  movs       r4, #0
00304494  str        r4, [sp, #4]
00304496  mov        r4, r8
00304498  b          #0x304478
0030449a  add.w      r0, r7, sl
0030449e  movs       r1, #6
003044a0  mov        r2, r5
003044a2  str.w      r0, [sb, #0x28]
003044a6  ldr.w      r0, [sb, #0x2c]
003044aa  add        r0, sl
003044ac  str.w      r0, [sb, #0x2c]
003044b0  mov        r0, sb
003044b2  bl         #0x304664
003044b6  ldr.w      r0, [r6, #0x200]
003044ba  movw       r2, #0xe7ff
003044be  movt       r2, #0x1fff
003044c2  rev        r1, r0
003044c4  mov.w      r0, #-1
003044c8  cmp        r1, r2
003044ca  ble        #0x3044f4
003044cc  movw       r2, #0xe800
003044d0  movt       r2, #0x1fff
003044d4  cmp        r1, r2
003044d6  ldr        r2, [sp, #0x18]
003044d8  beq        #0x30451e
003044da  movw       r3, #0x2025
003044de  movt       r3, #0x6458
003044e2  cmp        r1, r3
003044e4  beq        #0x304578
003044e6  movw       r3, #0x8001
003044ea  movt       r3, #0x7ffe
003044ee  cmp        r1, r3
003044f0  beq        #0x304578
003044f2  b          #0x30452e
003044f4  movw       r2, #0x180
003044f8  movt       r2, #0xfe7f
003044fc  cmp        r1, r2
003044fe  ldr        r2, [sp, #0x18]
00304500  beq        #0x304578
00304502  movs       r0, #0xe8
00304504  movt       r0, #0xff1f
00304508  cmp        r1, r0
0030450a  bne        #0x30452e
0030450c  ldrb.w     r0, [r6, #0x204]
00304510  cmp        r0, #0xf0
00304512  blo        #0x30452e
00304514  ldrb.w     r0, [r6, #0x205]
00304518  cmp        r0, #7
0030451a  bne        #0x30452e
0030451c  b          #0x304574
0030451e  ldrb.w     r0, [r6, #0x204]
00304522  cmp        r0, #7
00304524  bne        #0x30452e
00304526  ldrb.w     r0, [r6, #0x205]
0030452a  cmp        r0, #0xef
0030452c  bhi        #0x304574
0030452e  cmp.w      fp, #0x11
00304532  beq        #0x30453a
00304534  cmp.w      fp, #2
00304538  bne        #0x30457e
0030453a  movw       r1, #0x4dd3
0030453e  lsls       r0, r2, #3
00304540  movt       r1, #0x1062
00304544  smmul      r0, r0, r1
00304548  asrs       r1, r0, #6
0030454a  add.w      r0, r1, r0, lsr #31
0030454e  str.w      r0, [sb, #8]
00304552  mov.w      r0, #0x3e8
00304556  umull      r0, r1, r7, r0
0030455a  bl         #0x304778
0030455e  ldr        r1, [sp, #4]
00304560  mov        r2, r1
00304562  str.w      r1, [sb, #0x1c]
00304566  ldr        r1, [sp, #8]
00304568  cmp        r2, #0
0030456a  str.w      r1, [sb, #0x20]
0030456e  str.w      r0, [sb, #4]
00304572  bne        #0x3045e2
00304574  mov.w      r0, #-1
00304578  add        sp, #0x24
0030457a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030457e  ldr        r2, [sp, #0x10]
00304580  ldr        r3, [sp, #0xc]
00304582  ldr        r4, [sp, #0x14]
00304584  mov.w      r0, #0x3e8
00304588  umull      r0, r1, r7, r0
0030458c  lsrs       r2, r2, #3
0030458e  muls       r2, r3, r2
00304590  mul        r7, r2, r4
00304594  mov        r2, r7
00304596  bl         #0x304778
0030459a  ldr        r1, [sp, #8]
0030459c  str.w      r4, [sb, #0x1c]
003045a0  str.w      r1, [sb, #0x20]
003045a4  movw       r1, #0x4dd3
003045a8  movt       r1, #0x1062
003045ac  smmul      r1, r7, r1
003045b0  asrs       r2, r1, #3
003045b2  add.w      r1, r2, r1, lsr #31
003045b6  strd       r0, r1, [sb, #4]
003045ba  ldrd       r2, r3, [sp, #0x1c]
003045be  cmp        r2, r3
003045c0  beq        #0x3045e2
003045c2  movw       r2, #0x2710
003045c6  subs       r2, r2, r0
003045c8  ldr.w      r0, [sb, #0x2c]
003045cc  subs       r0, r3, r0
003045ce  lsls       r0, r0, #3
003045d0  udiv       r0, r0, r1
003045d4  adds       r1, r2, r0
003045d6  movw       r2, #0x4e21
003045da  cmp        r1, r2
003045dc  it         hs
003045de  strhs.w    r0, [sb, #4]
003045e2  ldr        r0, [sp, #0xc]
003045e4  str.w      fp, [sb, #0x24]
003045e8  cmp.w      r8, #0xf1
003045ec  str.w      r0, [sb, #0x10]
003045f0  ldr        r0, [sp, #0x14]
003045f2  str.w      r0, [sb, #0x14]
003045f6  ldr        r0, [sp, #0x10]
003045f8  str.w      r0, [sb, #0x18]
003045fc  bgt        #0x304630
003045fe  rsb.w      r1, r8, #0xe2
00304602  mov        r0, sb
00304604  bl         #0x3046fe
00304608  mov        r0, sb
0030460a  movs       r1, #0x20
0030460c  mov        r2, r5
0030460e  bl         #0x304664
00304612  ldrb.w     r0, [r6, #0x210]
00304616  cmp        r0, #0x84
00304618  bne        #0x304630
0030461a  add.w      r3, r6, #0x200
0030461e  ldm        r3, {r0, r1, r2, r3}
00304620  orrs       r0, r1
00304622  orrs       r0, r2
00304624  ldrd       r1, r2, [r6, #0x218]
00304628  orrs       r0, r3
0030462a  orrs       r0, r1
0030462c  orrs       r0, r2
0030462e  beq        #0x304634
00304630  movs       r0, #0
00304632  b          #0x304578
00304634  movs       r0, #8
00304636  str.w      r0, [sb, #8]
0030463a  ldrb.w     r1, [r6, #0x214]
0030463e  ldrb.w     r0, [r6, #0x213]
00304642  ldrb.w     r2, [r6, #0x215]
00304646  rsb        r1, r1, r1, lsl #4
0030464a  add.w      r0, r0, r1, lsl #2
0030464e  mov.w      r1, #0xe10
00304652  smlabb     r0, r2, r1, r0
00304656  mov.w      r1, #0x3e8
0030465a  muls       r0, r1, r0
0030465c  str.w      r0, [sb, #4]
00304660  movs       r0, #1
00304662  b          #0x304578
00304664  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00304668  mov        r4, r1
0030466a  cmp        r1, #1
0030466c  blt        #0x3046f8
0030466e  mov        r6, r0
00304670  ldr.w      sl, [r0, #0x40]
00304674  ldr        r0, [r0, #0x30]
00304676  mov        sb, r2
00304678  mov.w      r8, #0
0030467c  movs       r5, #0
0030467e  ldr        r1, [r6, #0x34]
00304680  subs       r0, r0, r1
00304682  add.w      r0, r0, #0x200
00304686  b          #0x30468a
00304688  ldr        r1, [r6, #0x34]
0030468a  cmp        r1, #1
0030468c  blt        #0x3046b8
0030468e  ldrb       r1, [r0, r5]
00304690  strb.w     r1, [sb, r5]
00304694  adds       r5, #1
00304696  ldr        r2, [r6, #0x34]
00304698  ldr        r1, [r6, #0x44]
0030469a  subs       r2, #1
0030469c  cmp        r1, #0
0030469e  str        r2, [r6, #0x34]
003046a0  beq        #0x3046ee
003046a2  ldr        r2, [r1]
003046a4  cmp        r2, #1
003046a6  blt        #0x3046ee
003046a8  sub.w      r2, r2, #1
003046ac  str        r2, [r1]
003046ae  it         eq
003046b0  streq.w    r8, [r6, #0x34]
003046b4  b          #0x3046ee
003046b6  nop        
003046b8  ldr        r0, [r6, #0x30]
003046ba  movs       r1, #0
003046bc  mov.w      r2, #0x200
003046c0  movs       r3, #1
003046c2  bl         #0x304d0e
003046c6  ldr.w      r7, [sl]
003046ca  ldr        r0, [r6, #0x30]
003046cc  movs       r1, #1
003046ce  mov.w      r2, #0x200
003046d2  mov        r3, sl
003046d4  blx        r7
003046d6  cmp        r0, #1
003046d8  blt        #0x3046f4
003046da  ldr        r1, [r6, #0x44]
003046dc  cbz        r1, #0x3046e4
003046de  str        r0, [r6, #0x44]
003046e0  mov.w      r0, #0x200
003046e4  ldrd       r1, r2, [r6, #0x30]
003046e8  add        r0, r2
003046ea  str        r0, [r6, #0x34]
003046ec  subs       r0, r1, r5
003046ee  cmp        r5, r4
003046f0  blt        #0x304688
003046f2  b          #0x3046f8
003046f4  mov.w      r4, #-1
003046f8  mov        r0, r4
003046fa  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003046fe  push       {r4, r5, r6, lr}
00304700  mov        r4, r0
00304702  ldr        r0, [r0, #0x34]
00304704  mov        r5, r1
00304706  cmp        r0, r1
00304708  ble        #0x304724
0030470a  subs       r0, r0, r5
0030470c  str        r0, [r4, #0x34]
0030470e  ldr        r0, [r4, #0x44]
00304710  cbz        r0, #0x304776
00304712  ldr        r1, [r0]
00304714  cmp        r1, #1
00304716  blt        #0x304776
00304718  subs       r1, r1, r5
0030471a  cmp        r1, #0
0030471c  str        r1, [r0]
0030471e  bgt        #0x304776
00304720  movs       r0, #0
00304722  b          #0x304774
00304724  subs       r0, r5, r0
00304726  movw       r1, #0x1ff
0030472a  ldr        r6, [r4, #0x40]
0030472c  bic.w      r1, r0, r1
00304730  cbz        r1, #0x30473c
00304732  ldr        r3, [r6, #8]
00304734  mov        r0, r6
00304736  movs       r2, #1
00304738  blx        r3
0030473a  cbnz       r0, #0x304776
0030473c  ldr        r0, [r4, #0x30]
0030473e  ldr.w      ip, [r6]
00304742  movs       r1, #1
00304744  mov.w      r2, #0x200
00304748  mov        r3, r6
0030474a  blx        ip
0030474c  cmp        r0, #1
0030474e  blt        #0x304776
00304750  cmp.w      r0, #0x200
00304754  beq        #0x304766
00304756  ldr        r1, [r4, #0x44]
00304758  cbz        r1, #0x30476a
0030475a  ldr        r2, [r4, #0x34]
0030475c  subs       r2, r5, r2
0030475e  bfc        r2, #9, #0x17
00304762  subs       r0, r0, r2
00304764  str        r0, [r1]
00304766  mov.w      r0, #0x200
0030476a  ldr        r1, [r4, #0x34]
0030476c  subs       r1, r5, r1
0030476e  bfc        r1, #9, #0x17
00304772  subs       r0, r0, r1
00304774  str        r0, [r4, #0x34]
00304776  pop        {r4, r5, r6, pc}
00304778  cmp        r1, r2
0030477a  blo        #0x304788
0030477c  udiv       r3, r1, r2
00304780  mls        r3, r3, r2, r1
00304784  subs       r3, r3, r1
00304786  add        r1, r3
00304788  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0030478c  mov.w      ip, #0
00304790  movs       r3, #1
00304792  cbz        r2, #0x3047d8
00304794  subs       r6, r2, r0
00304796  mov.w      r4, #0
0030479a  mov.w      lr, #0
0030479e  sbcs.w     r6, ip, r1
003047a2  bhs        #0x3047de
003047a4  mov.w      lr, #0
003047a8  movs       r5, #1
003047aa  movs       r3, #1
003047ac  mov        r6, r2
003047ae  movs       r4, #0
003047b0  lsl.w      r2, lr, #1
003047b4  orr.w      lr, r2, r3, lsr #31
003047b8  lsls       r2, r4, #1
003047ba  lsls       r3, r3, #1
003047bc  orr.w      r4, r2, r6, lsr #31
003047c0  lsls       r2, r6, #1
003047c2  rsbs       r6, r5, r6, lsl #1
003047c6  sbcs       r6, r4, #0
003047ca  blt        #0x3047de
003047cc  subs       r6, r2, r0
003047ce  sbcs.w     r6, r4, r1
003047d2  mov        r6, r2
003047d4  blo        #0x3047b0
003047d6  b          #0x3047de
003047d8  movs       r4, #0
003047da  mov.w      lr, #0
003047de  movs       r5, #0
003047e0  subs.w     r8, r0, r2
003047e4  mov.w      r6, #0
003047e8  sbcs.w     sb, r1, r4
003047ec  it         lo
003047ee  movlo      r6, #1
003047f0  adds.w     sl, ip, r3
003047f4  adc.w      r7, r5, lr
003047f8  cmp        r6, #0
003047fa  itttt      eq
003047fc  moveq      r5, r7
003047fe  moveq      ip, sl
00304800  moveq      r1, sb
00304802  moveq      r0, r8
00304804  lsrs.w     r4, r4, #1
00304808  rrx        r2, r2
0030480c  lsrs.w     lr, lr, #1
00304810  rrx        r3, r3
00304814  orrs.w     r6, r3, lr
00304818  bne        #0x3047e0
0030481a  mov        r0, ip
0030481c  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00304820  push.w     {r4, r5, r6, r7, r8, lr}
00304824  sub        sp, #8
00304826  ldr        r4, [r0, #0x4c]
00304828  mov        r8, r0
0030482a  movs       r1, #0
0030482c  movw       r2, #0x4348
00304830  movs       r3, #1
00304832  movs       r6, #0
00304834  movs       r5, #1
00304836  mov        r0, r4
00304838  bl         #0x304d0e
0030483c  ldr.w      r0, [r8, #0x64]
00304840  str.w      r0, [r4, #0x2e8]
00304844  mov        r0, sp
00304846  ldr.w      r7, [r8, #0x40]
0030484a  strd       r6, r5, [sp]
0030484e  bl         #0x303e10
00304852  cmp        r0, #0
00304854  bne.w      #0x304a48
00304858  ldr.w      r3, [r8, #0xc]
0030485c  cmp        r3, #0
0030485e  ble        #0x3048fe
00304860  ldr.w      r0, [r8, #4]
00304864  movs       r6, #0
00304866  str.w      r0, [r4, #0x2dc]
0030486a  ldr.w      r2, [r8, #0x24]
0030486e  str.w      r2, [r4, #0x2b0]
00304872  ldr.w      r0, [r8, #0x14]
00304876  str        r0, [r4, #0xc]
00304878  ldr.w      r1, [r8, #0x18]
0030487c  str.w      r1, [r4, #0x2b4]
00304880  ldr.w      r7, [r8, #0x1c]
00304884  str.w      r7, [r4, #0x2b8]
00304888  ldr.w      r7, [r8, #0x20]
0030488c  str.w      r7, [r4, #0x2bc]
00304890  ldr.w      r7, [r8, #8]
00304894  str        r3, [r4, #8]
00304896  str.w      r7, [r4, #0x2c0]
0030489a  ldr.w      r3, [r8, #0x10]
0030489e  strd       r3, r6, [r4, #0x2d0]
003048a2  ldr.w      r3, [r8, #0x2c]
003048a6  str        r3, [r4, #4]
003048a8  ldr.w      r3, [r8, #0x28]
003048ac  str        r3, [r4]
003048ae  ldr.w      r3, [r8, #0x40]
003048b2  str.w      r3, [r4, #0x2c4]
003048b6  ldr.w      r3, [r8, #0x7c]
003048ba  str.w      r6, [r4, #0x2cc]
003048be  str.w      r3, [r4, #0x2e0]
003048c2  subs       r3, r2, #1
003048c4  cmp        r3, #6
003048c6  bhi        #0x304934
003048c8  tbb        [pc, r3]
003048cc  lsls       r1, r7, #0x10
003048ce  bkpt       #0xbe
003048d0  str        r6, [r7, #8]
003048d2  lsls       r7, r7, #1
003048d4  movw       r5, #0x4314
003048d8  movs       r1, #0
003048da  movs       r2, #0x28
003048dc  movs       r3, #1
003048de  adds       r6, r4, r5
003048e0  mov        r0, r6
003048e2  bl         #0x304d0e
003048e6  ldr.w      r0, [r4, #0x2b8]
003048ea  movw       r1, #0x4318
003048ee  str        r0, [r4, r1]
003048f0  ldr        r0, [r4, #0xc]
003048f2  str        r0, [r4, r5]
003048f4  movw       r0, #0xa337
003048f8  movt       r0, #0x1b00
003048fc  b          #0x304a30
003048fe  ldr        r3, [r7, #8]
00304900  mov        r0, r7
00304902  movs       r1, #0
00304904  movs       r2, #2
00304906  movs       r6, #0
00304908  blx        r3
0030490a  ldr        r2, [r7, #0xc]
0030490c  mov        r0, r7
0030490e  movs       r1, #1
00304910  blx        r2
00304912  str.w      r0, [r8, #0x28]
00304916  mov        r0, r7
00304918  movs       r1, #0
0030491a  movs       r2, #0
0030491c  ldr        r3, [r7, #8]
0030491e  blx        r3
00304920  mov        r0, r8
00304922  mov        r1, r4
00304924  bl         #0x304266
00304928  cmp        r0, #0
0030492a  bne.w      #0x304a48
0030492e  ldr.w      r3, [r8, #0xc]
00304932  b          #0x304860
00304934  cmp        r2, #0x11
00304936  beq        #0x304a08
00304938  cmp        r2, #0x21
0030493a  bne.w      #0x304a48
0030493e  lsrs       r1, r1, #3
00304940  movw       r5, #0x42ec
00304944  mov.w      r2, #0x200
00304948  movs       r3, #1
0030494a  muls       r0, r1, r0
0030494c  adds       r6, r4, r5
0030494e  movs       r1, #0
00304950  lsls       r0, r0, #9
00304952  strd       r2, r0, [r4, #0x2b8]
00304956  mov        r0, r6
00304958  movs       r2, #0x10
0030495a  bl         #0x304d0e
0030495e  add.w      r2, r4, #0x2b0
00304962  movw       r3, #0x42f0
00304966  ldm        r2, {r0, r1, r2}
00304968  str        r2, [r4, r3]
0030496a  movw       r2, #0x42f4
0030496e  str        r1, [r4, r2]
00304970  subs       r0, #0x21
00304972  ldr        r1, [r4, #0xc]
00304974  clz        r0, r0
00304978  lsrs       r0, r0, #5
0030497a  str        r1, [r4, r5]
0030497c  movw       r1, #0x42f8
00304980  str        r0, [r4, r1]
00304982  movw       r0, #0xa181
00304986  movt       r0, #0x1b00
0030498a  b          #0x304a30
0030498c  lsrs       r1, r1, #3
0030498e  movw       r5, #0x433c
00304992  mov.w      r2, #0x400
00304996  movs       r3, #1
00304998  muls       r0, r1, r0
0030499a  adds       r6, r4, r5
0030499c  movs       r1, #0
0030499e  lsls       r0, r0, #0xa
003049a0  strd       r2, r0, [r4, #0x2b8]
003049a4  mov        r0, r6
003049a6  movs       r2, #0x28
003049a8  bl         #0x304d0e
003049ac  ldrd       r0, r1, [r4, #0x2b4]
003049b0  movw       r2, #0x4340
003049b4  str        r1, [r4, r2]
003049b6  ldr        r1, [r4, #0xc]
003049b8  str        r1, [r4, r5]
003049ba  movw       r1, #0x4344
003049be  str        r0, [r4, r1]
003049c0  movw       r0, #0xa651
003049c4  movt       r0, #0x1b00
003049c8  b          #0x304a30
003049ca  lsrs       r1, r1, #3
003049cc  movw       r5, #0x433c
003049d0  mov.w      r2, #0x400
003049d4  movs       r3, #1
003049d6  muls       r0, r1, r0
003049d8  adds       r6, r4, r5
003049da  movs       r1, #0
003049dc  lsls       r0, r0, #0xa
003049de  strd       r2, r0, [r4, #0x2b8]
003049e2  mov        r0, r6
003049e4  movs       r2, #0x28
003049e6  bl         #0x304d0e
003049ea  ldrd       r0, r1, [r4, #0x2b4]
003049ee  movw       r2, #0x4340
003049f2  str        r1, [r4, r2]
003049f4  ldr        r1, [r4, #0xc]
003049f6  str        r1, [r4, r5]
003049f8  movw       r1, #0x4344
003049fc  str        r0, [r4, r1]
003049fe  movw       r0, #0xa54f
00304a02  movt       r0, #0x1b00
00304a06  b          #0x304a30
00304a08  movw       r5, #0x42fc
00304a0c  movs       r1, #0
00304a0e  movs       r2, #0x18
00304a10  movs       r3, #1
00304a12  adds       r6, r4, r5
00304a14  mov        r0, r6
00304a16  bl         #0x304d0e
00304a1a  ldr.w      r0, [r4, #0x2b8]
00304a1e  mov.w      r1, #0x4300
00304a22  str        r0, [r4, r1]
00304a24  ldr        r0, [r4, #0xc]
00304a26  str        r0, [r4, r5]
00304a28  movw       r0, #0xa001
00304a2c  movt       r0, #0x1b00
00304a30  strd       r6, r0, [r4, #0x2c8]
00304a34  movs       r1, #0
00304a36  mov        r6, r4
00304a38  ldr.w      r0, [r8, #0x34]
00304a3c  str.w      r1, [r4, #0x2d8]
00304a40  ldr        r1, [r4, #4]
00304a42  str.w      r1, [r4, #0x2ac]
00304a46  str        r0, [r4, #0x1c]
00304a48  mov        r0, r6
00304a4a  add        sp, #8
00304a4c  pop.w      {r4, r5, r6, r7, r8, pc}
00304a50  bx         lr
00304a52  push       {r4, lr}
00304a54  movs       r1, #0
00304a56  movs       r2, #0x1c
00304a58  movs       r3, #1
00304a5a  mov        r4, r0
00304a5c  bl         #0x304d0e
00304a60  mov.w      r0, #0xa00
00304a64  str        r0, [r4, #0xc]
00304a66  movw       r0, #0x4348
00304a6a  str        r0, [r4]
00304a6c  pop        {r4, pc}
00304a6e  movw       r1, #0x4da0
00304a72  movs       r2, #0x13
00304a74  movt       r1, #0x30
00304a78  b.w        #0x304c6e
00304a7c  push.w     {r4, r5, r6, r7, r8, lr}
00304a80  mov        r4, r0
00304a82  ldr.w      r8, [r0, #0x2c4]
00304a86  ldr.w      r0, [r0, #0x2d8]
00304a8a  mov        r6, r1
00304a8c  cbz        r0, #0x304a94
00304a8e  movs       r0, #0
00304a90  str.w      r0, [r4, #0x2d8]
00304a94  ldr        r1, [r6, #0x20]
00304a96  cbz        r1, #0x304a9c
00304a98  ldr        r0, [r4, #4]
00304a9a  b          #0x304b1c
00304a9c  ldr        r1, [r6, #0x1c]
00304a9e  cmp.w      r1, #-1
00304aa2  bgt        #0x304aac
00304aa4  ldr.w      r0, [r4, #0x2dc]
00304aa8  add        r1, r0
00304aaa  str        r1, [r6, #0x1c]
00304aac  ldr.w      r0, [r4, #0x2d0]
00304ab0  ldr.w      r2, [r4, #0x2b8]
00304ab4  mov.w      ip, #0x3e8
00304ab8  smull      r1, r5, r0, r1
00304abc  mul        r3, r2, ip
00304ac0  cbz        r5, #0x304ad6
00304ac2  nop        
00304ac4  lsrs.w     r7, r5, #1
00304ac8  lsr.w      r3, r3, #1
00304acc  rrx        r1, r1
00304ad0  cmp        r5, #1
00304ad2  mov        r5, r7
00304ad4  bhi        #0x304ac4
00304ad6  cmp        r3, #0
00304ad8  it         eq
00304ada  moveq      r3, #1
00304adc  udiv       r1, r1, r3
00304ae0  smull      r2, r3, r2, r1
00304ae4  umull      r2, r7, r2, ip
00304ae8  mla        r3, r3, ip, r7
00304aec  cbz        r3, #0x304b02
00304aee  nop        
00304af0  lsrs.w     r7, r3, #1
00304af4  lsr.w      r0, r0, #1
00304af8  rrx        r2, r2
00304afc  cmp        r3, #1
00304afe  mov        r3, r7
00304b00  bhi        #0x304af0
00304b02  cmp        r0, #0
00304b04  it         eq
00304b06  moveq      r0, #1
00304b08  udiv       r0, r2, r0
00304b0c  str        r0, [r6, #0x1c]
00304b0e  ldr.w      r2, [r4, #0x2bc]
00304b12  ldr        r0, [r4, #4]
00304b14  str        r1, [r6, #0x24]
00304b16  mla        r1, r2, r1, r0
00304b1a  str        r1, [r6, #0x20]
00304b1c  cmp        r1, r0
00304b1e  bls        #0x304b28
00304b20  ldr        r2, [r6, #0x1c]
00304b22  cbz        r2, #0x304b28
00304b24  movs       r0, #0
00304b26  b          #0x304b44
00304b28  movs       r5, #0
00304b2a  movs       r1, #0
00304b2c  movs       r2, #0
00304b2e  strd       r5, r0, [r6, #0x1c]
00304b32  str        r5, [r6, #0x24]
00304b34  mov        r0, r8
00304b36  ldr.w      r3, [r8, #8]
00304b3a  blx        r3
00304b3c  str.w      r5, [r4, #0x2e4]
00304b40  ldrd       r2, r1, [r6, #0x1c]
00304b44  strd       r2, r1, [r4, #0x2a8]
00304b48  cmp        r0, #0
00304b4a  ldr        r3, [r6, #0x24]
00304b4c  str.w      r3, [r4, #0x2d4]
00304b50  str        r1, [r6, #0x14]
00304b52  str        r2, [r6, #4]
00304b54  beq        #0x304b5a
00304b56  pop.w      {r4, r5, r6, r7, r8, pc}
00304b5a  ldr        r0, [r4, #4]
00304b5c  cmp        r1, r0
00304b5e  bhs        #0x304b66
00304b60  movs       r0, #0
00304b62  pop.w      {r4, r5, r6, r7, r8, pc}
00304b66  movw       r0, #0x1ff
00304b6a  ldr.w      r3, [r8, #8]
00304b6e  movs       r2, #0
00304b70  movs       r5, #0
00304b72  bics       r1, r0
00304b74  mov        r0, r8
00304b76  blx        r3
00304b78  ldr.w      r1, [r4, #0x2ac]
00304b7c  cmp        r0, #0
00304b7e  bfc        r1, #0, #9
00304b82  str.w      r1, [r4, #0x2e4]
00304b86  beq        #0x304b8e
00304b88  str        r5, [r4, #0x1c]
00304b8a  pop.w      {r4, r5, r6, r7, r8, pc}
00304b8e  ldr.w      r7, [r8]
00304b92  add.w      r0, r4, #0x20
00304b96  movs       r1, #1
00304b98  mov.w      r2, #0x200
00304b9c  mov        r3, r8
00304b9e  blx        r7
00304ba0  ldr.w      r1, [r4, #0x2e4]
00304ba4  cmp.w      r0, #0x200
00304ba8  add.w      r1, r1, #0x200
00304bac  str.w      r1, [r4, #0x2e4]
00304bb0  blt        #0x304bb8
00304bb2  ldr        r2, [r4]
00304bb4  cmp        r1, r2
00304bb6  bls        #0x304bc2
00304bb8  movs       r0, #0
00304bba  str        r0, [r4, #0x1c]
00304bbc  movs       r0, #1
00304bbe  pop.w      {r4, r5, r6, r7, r8, pc}
00304bc2  ldr.w      r1, [r4, #0x2ac]
00304bc6  bfc        r1, #9, #0x17
00304bca  subs       r0, r0, r1
00304bcc  str        r0, [r4, #0x1c]
00304bce  b          #0x304b60
00304bd0  push       {r4, r5, r6, lr}
00304bd2  movs       r4, #0
00304bd4  cmp        r1, #9
00304bd6  bhi        #0x304c64
00304bd8  mov        r5, r0
00304bda  mov        r6, r2
00304bdc  tbb        [pc, r1]
00304be0  tst        r5, r0
00304be2  lsrs       r2, r0, #0xd
00304be4  movs       r6, #0x20
00304be6  cmp        r3, #0x42
00304be8  subs       r1, #0x42
00304bea  mov        r0, r6
00304bec  bl         #0x304820
00304bf0  cbz        r0, #0x304c68
00304bf2  str        r0, [r5]
00304bf4  b          #0x304c62
00304bf6  add.w      r0, r5, #0x2ec
00304bfa  movs       r1, #0
00304bfc  mov.w      r2, #0x2000
00304c00  movs       r3, #1
00304c02  movs       r4, #0
00304c04  bl         #0x304d0e
00304c08  movw       r0, #0x22ec
00304c0c  movs       r1, #0
00304c0e  mov.w      r2, #0x2000
00304c12  movs       r3, #1
00304c14  add        r0, r5
00304c16  bl         #0x304d0e
00304c1a  str.w      r4, [r5, #0x2d8]
00304c1e  b          #0x304c64
00304c20  mov        r0, r5
00304c22  mov        r1, r6
00304c24  pop.w      {r4, r5, r6, lr}
00304c28  b.w        #0x303ec2
00304c2c  mov        r0, r5
00304c2e  mov        r1, r6
00304c30  pop.w      {r4, r5, r6, lr}
00304c34  b          #0x304a7c
00304c36  mov        r0, r6
00304c38  movs       r1, #0
00304c3a  movs       r2, #0x1c
00304c3c  movs       r3, #1
00304c3e  movs       r4, #0
00304c40  bl         #0x304d0e
00304c44  mov.w      r0, #0xa00
00304c48  str        r0, [r6, #0xc]
00304c4a  movw       r0, #0x4348
00304c4e  str        r0, [r6]
00304c50  b          #0x304c64
00304c52  movw       r1, #0x4da0
00304c56  mov        r0, r6
00304c58  movs       r2, #0x13
00304c5a  movt       r1, #0x30
00304c5e  bl         #0x304c6e
00304c62  movs       r4, #0
00304c64  mov        r0, r4
00304c66  pop        {r4, r5, r6, pc}
00304c68  mvn        r4, #2
00304c6c  b          #0x304c64
00304c6e  cmp        r2, #3
00304c70  bls.w      #0x304cd4
00304c74  ands       ip, r0, #3
00304c78  beq.w      #0x304ca6
00304c7c  ldrb       r3, [r1], #1
00304c80  cmp.w      ip, #2
00304c84  add        r2, ip
00304c86  it         ls
00304c88  ldrbls     ip, [r1], #1
00304c8c  strb       r3, [r0], #1
00304c90  it         lo
00304c92  ldrblo     r3, [r1], #1
00304c96  sub.w      r2, r2, #4
00304c9a  it         ls
00304c9c  strbls     ip, [r0], #1
00304ca0  it         lo
00304ca2  strblo     r3, [r0], #1
00304ca6  ands       r3, r1, #3
00304caa  beq.w      #0x304d22
00304cae  subs       r2, #8
00304cb0  blo.w      #0x304cc4
00304cb4  ldr        r3, [r1], #4
00304cb8  subs       r2, #8
00304cba  ldr        ip, [r1], #4
00304cbe  stm.w      r0!, {r3, ip}
00304cc2  b          #0x304cb0
00304cc4  adds       r2, r2, #4
00304cc6  itt        pl
00304cc8  ldrpl      r3, [r1], #4
00304ccc  strpl      r3, [r0], #4
00304cd0  nop.w      
00304cd4  lsls       r2, r2, #0x1f
00304cd6  itt        hs
00304cd8  ldrbhs     r3, [r1], #1
00304cdc  ldrbhs     ip, [r1], #1
00304ce0  it         mi
00304ce2  ldrbmi     r2, [r1], #1
00304ce6  itt        hs
00304ce8  strbhs     r3, [r0], #1
00304cec  strbhs     ip, [r0], #1
00304cf0  it         mi
00304cf2  strbmi     r2, [r0], #1
00304cf6  bx         lr
00304cf8  svc        #0xf
00304cfa  svc        #0xb
00304cfc  svc        #0x41
00304cfe  svc        #0x11
00304d00  svc        #6
00304d02  svc        #2
00304d04  svc        #0x41
00304d06  svc        #0x40
00304d08  svc        #0x40
00304d0a  svc        #0x42
00304d0c  svc        #0x40
00304d0e  svc        #0x10
00304d10  svc        #7
00304d12  svc        #9
00304d14  svc        #0xa
00304d16  svc        #8
00304d18  svc        #1
00304d1a  svc        #0x41
00304d1c  svc        #0x43
00304d1e  svc        #0x45
00304d20  svc        #0
00304d22  push       {r4, lr}
00304d24  subs       r2, #0x20
00304d26  blo.w      #0x304d40
00304d2a  ldm.w      r1!, {r3, r4, ip, lr}
00304d2e  stm.w      r0!, {r3, r4, ip, lr}
00304d32  ldm.w      r1!, {r3, r4, ip, lr}
00304d36  stm.w      r0!, {r3, r4, ip, lr}
00304d3a  subs       r2, #0x20
00304d3c  bhs.w      #0x304d2a
00304d40  lsls.w     ip, r2, #0x1c
00304d44  itt        hs
00304d46  ldmhs.w    r1!, {r3, r4, ip, lr}
00304d4a  stmhs.w    r0!, {r3, r4, ip, lr}
00304d4e  itt        mi
00304d50  ldmmi      r1!, {r3, r4}
00304d52  stmmi      r0!, {r3, r4}
00304d54  pop.w      {r4, lr}
00304d58  lsls.w     ip, r2, #0x1e
00304d5c  itt        hs
00304d5e  ldrhs      r3, [r1], #4
00304d62  strhs      r3, [r0], #4
00304d66  it         eq
00304d68  bxeq       lr
00304d6a  lsls       r2, r2, #0x1f
00304d6c  it         hs
00304d6e  ldrhhs     r3, [r1], #2
00304d72  it         mi
00304d74  ldrbmi     r2, [r1], #1
00304d78  it         hs
00304d7a  strhhs     r3, [r0], #2
00304d7e  it         mi
00304d80  strbmi     r2, [r0], #1
00304d84  bx         lr
00304d86  movw       ip, #0xa481
00304d8a  movt       ip, #0x1b00
00304d8e  bx         ip
00304d90  movw       ip, #0xa4bb
00304d94  movt       ip, #0x1b00
00304d98  bx         ip
00304d9a  adds       r1, #0x32
00304d9c  ldr        r5, [r6, r0]
00304d9e  movs       r0, r0
00304da0  adds       r1, #0x56
00304da2  adds       r0, #0x2e
00304da4  adds       r0, #0x2e
00304da6  adds       r2, #0x28
00304da8  adds       r2, #0x30
00304daa  cmp        r5, #0x30
00304dac  adds       r4, #0x30
00304dae  adds       r1, #0x2d
00304db0  cmp        r1, #0x36
00304db2  movs       r0, r0
00304db4  orr        pc, ip, #0x1fe0000
00304db8  movs       r1, r0
00304dba  movs       r0, r0
