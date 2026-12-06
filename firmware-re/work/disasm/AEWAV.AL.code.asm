; AEWAV.AL  code seg file=0x1000..0x1928 runtime=0x303e00..0x304728 mode=arm32 insns=904 skipped=17
00303e00  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303e04  sub        sp, #0x14
00303e06  mov        r8, r1
00303e08  movw       ip, #0x45bc
00303e0c  ldr        r1, [r0, #8]
00303e0e  ldr        r5, [r0]
00303e10  ldr.w      fp, [sp, #0x38]
00303e14  sub.w      sl, r3, #1
00303e18  movt       ip, #0x30
00303e1c  ldrsh.w    r6, [r8]
00303e20  ldr.w      r4, [ip, r1, lsl #2]
00303e24  cmp        r5, #2
00303e26  uxth       r3, r6
00303e28  str        r4, [r0, #0xc]
00303e2a  mov        r4, r0
00303e2c  str        r6, [r4, #4]!
00303e30  bne        #0x303f00
00303e32  ldrsh.w    lr, [r2]
00303e36  cmp.w      sl, #1
00303e3a  str.w      lr, [r0, #0x10]
00303e3e  ldr        r5, [r0, #0x14]
00303e40  ldr.w      r6, [ip, r5, lsl #2]
00303e44  str        r6, [r0, #0x18]
00303e46  strh.w     r5, [fp, #6]
00303e4a  strh.w     lr, [fp, #4]
00303e4e  strh.w     r1, [fp, #2]
00303e52  strh.w     r3, [fp]
00303e56  blt        #0x303f3e
00303e58  add.w      r6, r0, #0x10
00303e5c  add        r0, sp, #0xc
00303e5e  add.w      r7, r8, #2
00303e62  adds       r5, r2, #2
00303e64  mov.w      r8, #0
00303e68  str.w      sl, [sp, #8]
00303e6c  adds       r0, #4
00303e6e  str        r0, [sp, #4]
00303e70  ldr.w      sb, [sp, #4]
00303e74  mov.w      sl, #0
00303e78  ldrsh.w    r1, [r7, sl]
00303e7c  mov        r0, r4
00303e7e  bl         #0x303f46
00303e82  and        r0, r0, #0xf
00303e86  strb       r0, [sb, #-0x4]
00303e8a  mov        r0, r6
00303e8c  ldrsh.w    r1, [r5, sl]
00303e90  bl         #0x303f46
00303e94  and        r0, r0, #0xf
00303e98  strb.w     r0, [sb]
00303e9c  add.w      r0, r7, sl
00303ea0  ldrsh.w    r1, [r0, #2]
00303ea4  mov        r0, r4
00303ea6  bl         #0x303f46
00303eaa  ldrb       r1, [sb, #-0x4]
00303eae  orr.w      r0, r1, r0, lsl #4
00303eb2  strb       r0, [sb, #-0x4]
00303eb6  add.w      r0, r5, sl
00303eba  ldrsh.w    r1, [r0, #2]
00303ebe  mov        r0, r6
00303ec0  bl         #0x303f46
00303ec4  ldrb.w     r1, [sb]
00303ec8  add.w      sl, sl, #4
00303ecc  cmp.w      sl, #0x10
00303ed0  orr.w      r0, r1, r0, lsl #4
00303ed4  strb.w     r0, [sb]
00303ed8  add.w      sb, sb, #1
00303edc  bne        #0x303e78
00303ede  add.w      fp, fp, #8
00303ee2  add        r1, sp, #0xc
00303ee4  movs       r2, #8
00303ee6  movs       r3, #0
00303ee8  mov        r0, fp
00303eea  bl         #0x304562
00303eee  add        r5, sl
00303ef0  add        r7, sl
00303ef2  ldr.w      sl, [sp, #8]
00303ef6  add.w      r8, r8, #8
00303efa  cmp        r8, sl
00303efc  blt        #0x303e70
00303efe  b          #0x303f3e
00303f00  cmp.w      sl, #1
00303f04  strh.w     r1, [fp, #2]
00303f08  strh.w     r3, [fp]
00303f0c  blt        #0x303f3e
00303f0e  add.w      r5, fp, #4
00303f12  movs       r6, #0
00303f14  add.w      r7, r8, r6, lsl #1
00303f18  mov        r0, r4
00303f1a  ldrsh.w    r1, [r7, #2]
00303f1e  bl         #0x303f46
00303f22  ldrsh.w    r1, [r7, #4]
00303f26  and        sb, r0, #0xf
00303f2a  mov        r0, r4
00303f2c  bl         #0x303f46
00303f30  orr.w      r0, sb, r0, lsl #4
00303f34  adds       r6, #2
00303f36  strb       r0, [r5], #1
00303f3a  cmp        r6, sl
00303f3c  blt        #0x303f14
00303f3e  movs       r0, #0
00303f40  add        sp, #0x14
00303f42  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00303f46  push.w     {r4, r5, r6, r7, r8, lr}
00303f4a  ldrd       r8, ip, [r0]
00303f4e  ldr        r3, [r0, #8]
00303f50  movs       r7, #8
00303f52  subs.w     r5, r1, r8
00303f56  mov        r1, r3
00303f58  mov        r6, r5
00303f5a  and.w      lr, r7, r5, lsr #28
00303f5e  it         mi
00303f60  rsbmi      r6, r5, #0
00303f62  cmp        r6, r3
00303f64  it         lt
00303f66  movlt      r1, #0
00303f68  subs       r4, r6, r1
00303f6a  add.w      r7, r1, r3, asr #3
00303f6e  cmp        r6, r3
00303f70  mov.w      r6, #0
00303f74  mov.w      r1, #0
00303f78  it         ge
00303f7a  movge      r6, #1
00303f7c  cmp.w      r4, r3, asr #1
00303f80  lsl.w      r6, r6, #2
00303f84  blt        #0x303f90
00303f86  asrs       r2, r3, #1
00303f88  orr        r6, r6, #2
00303f8c  add        r7, r2
00303f8e  subs       r4, r4, r2
00303f90  cmp.w      r4, r3, asr #2
00303f94  it         ge
00303f96  addge.w    r7, r7, r3, asr #2
00303f9a  cmp        r5, #0
00303f9c  movw       r5, #0x8000
00303fa0  it         lt
00303fa2  rsblt      r7, r7, #0
00303fa4  add.w      r2, r7, r8
00303fa8  movt       r5, #0xffff
00303fac  cmn.w      r2, #0x8000
00303fb0  it         gt
00303fb2  movgt      r5, r2
00303fb4  movw       r2, #0x7fff
00303fb8  cmp        r5, r2
00303fba  it         ge
00303fbc  movge      r5, r2
00303fbe  str        r5, [r0]
00303fc0  orr.w      r2, r6, lr
00303fc4  cmp.w      r4, r3, asr #2
00303fc8  it         ge
00303fca  movge      r1, #1
00303fcc  movw       r3, #0x45bc
00303fd0  orrs       r1, r2
00303fd2  movw       r2, #0x457c
00303fd6  movt       r3, #0x30
00303fda  movt       r2, #0x30
00303fde  ldr.w      r2, [r2, r1, lsl #2]
00303fe2  add        r2, ip
00303fe4  cmp        r2, #0x58
00303fe6  it         ge
00303fe8  movge      r2, #0x58
00303fea  bic.w      r2, r2, r2, asr #31
00303fee  str        r2, [r0, #4]
00303ff0  ldr.w      r2, [r3, r2, lsl #2]
00303ff4  str        r2, [r0, #8]
00303ff6  mov        r0, r1
00303ff8  pop.w      {r4, r5, r6, r7, r8, pc}
00303ffc  push       {r4, lr}
00303ffe  ldrd       lr, ip, [r0]
00304002  ldr        r4, [sp, #8]
00304004  cmp.w      lr, #2
00304008  bne        #0x30402e
0030400a  cmp.w      ip, #0x10
0030400e  bne        #0x304046
00304010  cmp        r3, #1
00304012  blt.w      #0x304126
00304016  nop        
00304018  ldrh       r0, [r1], #2
0030401c  subs       r3, #1
0030401e  strh       r0, [r4]
00304020  ldrh       r0, [r2], #2
00304024  strh       r0, [r4, #2]
00304026  add.w      r4, r4, #4
0030402a  bne        #0x304018
0030402c  b          #0x304126
0030402e  cmp.w      ip, #0x10
00304032  bne        #0x30406e
00304034  cmp        r3, #1
00304036  blt        #0x304126
00304038  ldrh       r0, [r1], #2
0030403c  subs       r3, #1
0030403e  strh       r0, [r4], #2
00304042  bne        #0x304038
00304044  b          #0x304126
00304046  cmp.w      ip, #0x18
0030404a  beq        #0x30408e
0030404c  cmp.w      ip, #0x20
00304050  bne        #0x3040d2
00304052  cmp        r3, #1
00304054  blt        #0x304126
00304056  nop        
00304058  ldr        r0, [r1], #2
0030405c  subs       r3, #1
0030405e  str        r0, [r4]
00304060  ldr        r0, [r2], #2
00304064  str        r0, [r4, #4]
00304066  add.w      r4, r4, #8
0030406a  bne        #0x304058
0030406c  b          #0x304126
0030406e  cmp.w      ip, #0x18
00304072  beq        #0x3040f2
00304074  cmp.w      ip, #0x20
00304078  bne        #0x304112
0030407a  cmp        r3, #1
0030407c  blt        #0x304126
0030407e  nop        
00304080  ldr        r0, [r1], #2
00304084  subs       r3, #1
00304086  str        r0, [r4], #4
0030408a  bne        #0x304080
0030408c  b          #0x304126
0030408e  cmp        r3, #1
00304090  blt        #0x304126
00304092  mov.w      ip, #0
00304096  nop        
00304098  add.w      lr, r1, ip, lsl #2
0030409c  ldrb.w     r0, [lr, #1]
003040a0  strb       r0, [r4]
003040a2  ldrb.w     r0, [lr, #2]
003040a6  strb       r0, [r4, #1]
003040a8  ldrb.w     r0, [lr, #3]
003040ac  add.w      lr, r2, ip, lsl #2
003040b0  add.w      ip, ip, #1
003040b4  cmp        r3, ip
003040b6  strb       r0, [r4, #2]
003040b8  ldrb.w     r0, [lr, #1]
003040bc  strb       r0, [r4, #3]
003040be  ldrb.w     r0, [lr, #2]
003040c2  strb       r0, [r4, #4]
003040c4  ldrb.w     r0, [lr, #3]
003040c8  strb       r0, [r4, #5]
003040ca  add.w      r4, r4, #6
003040ce  bne        #0x304098
003040d0  b          #0x304126
003040d2  cmp        r3, #1
003040d4  blt        #0x304126
003040d6  nop        
003040d8  ldrb       r0, [r1, #1]
003040da  subs       r3, #1
003040dc  add.w      r1, r1, #2
003040e0  strb       r0, [r4]
003040e2  ldrb       r0, [r2, #1]
003040e4  add.w      r2, r2, #2
003040e8  strb       r0, [r4, #1]
003040ea  add.w      r4, r4, #2
003040ee  bne        #0x3040d8
003040f0  b          #0x304126
003040f2  cmp        r3, #1
003040f4  blt        #0x304126
003040f6  adds       r1, #1
003040f8  ldrb       r0, [r1]
003040fa  subs       r3, #1
003040fc  strb       r0, [r4]
003040fe  ldrb       r0, [r1, #1]
00304100  strb       r0, [r4, #1]
00304102  ldrb       r0, [r1, #2]
00304104  add.w      r1, r1, #4
00304108  strb       r0, [r4, #2]
0030410a  add.w      r4, r4, #3
0030410e  bne        #0x3040f8
00304110  b          #0x304126
00304112  cmp        r3, #1
00304114  blt        #0x304126
00304116  nop        
00304118  ldrb       r0, [r1, #1]
0030411a  subs       r3, #1
0030411c  add.w      r1, r1, #2
00304120  strb       r0, [r4], #1
00304124  bne        #0x304118
00304126  movs       r0, #0
00304128  pop        {r4, pc}
0030412a  movs       r0, r0
0030412c  movs       r1, #0
0030412e  strb       r1, [r0, #4]
00304130  movw       r1, #0x3132
00304134  movt       r1, #0x5835
00304138  str        r1, [r0]
0030413a  bx         lr
0030413c  push       {r4, r5, r7, lr}
0030413e  sub        sp, #8
00304140  ldrd       r5, r4, [r0]
00304144  mov        r0, sp
00304146  movs       r1, #0
00304148  movs       r2, #0
0030414a  movs       r3, #0x43
0030414c  bl         #0x30454c
00304150  add        r0, sp, #4
00304152  movs       r1, #0
00304154  movs       r2, #0
00304156  movs       r3, #0x51
00304158  bl         #0x30454c
0030415c  ldr        r1, [sp, #4]
0030415e  cmp        r1, #5
00304160  bhi.w      #0x3041ea
00304164  tbb        [pc, r1]
00304168  lsrs       r3, r0, #0x18
0030416a  asrs       r6, r2
0030416c  movs       r5, #0x41
0030416e  cmp        r5, #5
00304170  bhi        #0x3041e6
00304172  movs       r0, #0
00304174  tbb        [pc, r5]
00304178  movs       r5, #0x39
0030417a  adds       r7, #0x39
0030417c  lsls       r1, r7, #0xc
0030417e  subs.w     r0, r4, #0x10
00304182  b          #0x3041aa
00304184  cmp        r5, #5
00304186  bhi        #0x3041e6
00304188  movs       r0, #0
0030418a  tbb        [pc, r5]
0030418e  subs       r6, r5, r0
00304190  cmp        r4, #0x2c
00304192  movs       r0, #0x2e
00304194  cmp        r5, #5
00304196  bhi        #0x3041e6
00304198  movs       r0, #0
0030419a  tbb        [pc, r5]
0030419e  asrs       r6, r4, #8
003041a0  movs       r4, #0x26
003041a2  lsls       r6, r4, #0xc
003041a4  orr        r0, r4, #1
003041a8  subs       r0, #9
003041aa  it         ne
003041ac  movne.w    r0, #-1
003041b0  b          #0x3041ea
003041b2  cmp        r5, #5
003041b4  bhi        #0x3041e6
003041b6  movs       r0, #0
003041b8  tbb        [pc, r5]
003041bc  lsls       r7, r2, #0xc
003041be  asrs       r5, r2, #0x14
003041c0  lsrs       r7, r2, #4
003041c2  movs       r0, #0
003041c4  cmp        r4, #1
003041c6  it         hi
003041c8  movhi.w    r0, #-1
003041cc  b          #0x3041ea
003041ce  cmp        r4, #0x10
003041d0  bhi        #0x3041e6
003041d2  movs       r0, #1
003041d4  movw       r1, #0x300
003041d8  lsls       r0, r4
003041da  movt       r1, #1
003041de  tst        r0, r1
003041e0  beq        #0x3041e6
003041e2  movs       r0, #0
003041e4  b          #0x3041ea
003041e6  mov.w      r0, #-1
003041ea  add        sp, #8
003041ec  pop        {r4, r5, r7, pc}
003041ee  cmp        r1, r2
003041f0  blo        #0x3041fe
003041f2  udiv       r3, r1, r2
003041f6  mls        r3, r3, r2, r1
003041fa  subs       r3, r3, r1
003041fc  add        r1, r3
003041fe  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00304202  mov.w      ip, #0
00304206  movs       r3, #1
00304208  cbz        r2, #0x304250
0030420a  subs       r6, r2, r0
0030420c  mov.w      r4, #0
00304210  mov.w      lr, #0
00304214  sbcs.w     r6, ip, r1
00304218  bhs        #0x304256
0030421a  mov.w      lr, #0
0030421e  movs       r5, #1
00304220  movs       r3, #1
00304222  mov        r6, r2
00304224  movs       r4, #0
00304226  nop        
00304228  lsl.w      r2, lr, #1
0030422c  orr.w      lr, r2, r3, lsr #31
00304230  lsls       r2, r4, #1
00304232  lsls       r3, r3, #1
00304234  orr.w      r4, r2, r6, lsr #31
00304238  lsls       r2, r6, #1
0030423a  rsbs       r6, r5, r6, lsl #1
0030423e  sbcs       r6, r4, #0
00304242  blt        #0x304256
00304244  subs       r6, r2, r0
00304246  sbcs.w     r6, r4, r1
0030424a  mov        r6, r2
0030424c  blo        #0x304228
0030424e  b          #0x304256
00304250  movs       r4, #0
00304252  mov.w      lr, #0
00304256  movs       r5, #0
00304258  subs.w     r8, r0, r2
0030425c  mov.w      r6, #0
00304260  sbcs.w     sb, r1, r4
00304264  it         lo
00304266  movlo      r6, #1
00304268  adds.w     sl, ip, r3
0030426c  adc.w      r7, r5, lr
00304270  cmp        r6, #0
00304272  itttt      eq
00304274  moveq      r5, r7
00304276  moveq      ip, sl
00304278  moveq      r1, sb
0030427a  moveq      r0, r8
0030427c  lsrs.w     r4, r4, #1
00304280  rrx        r2, r2
00304284  lsrs.w     lr, lr, #1
00304288  rrx        r3, r3
0030428c  orrs.w     r6, r3, lr
00304290  bne        #0x304258
00304292  mov        r0, ip
00304294  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00304298  push       {r4, r5, r6, lr}
0030429a  sub        sp, #8
0030429c  mov        r5, r0
0030429e  movs       r0, #1
003042a0  strd       r0, r0, [sp]
003042a4  mov        r0, sp
003042a6  bl         #0x30413c
003042aa  cbz        r0, #0x3042b4
003042ac  movs       r6, #0
003042ae  mov        r0, r6
003042b0  add        sp, #8
003042b2  pop        {r4, r5, r6, pc}
003042b4  ldr        r4, [r5, #0x20]
003042b6  cmp        r4, #0
003042b8  beq        #0x3042ac
003042ba  mov        r0, r4
003042bc  movs       r1, #0
003042be  movs       r2, #0xac
003042c0  movs       r3, #1
003042c2  movs       r6, #0
003042c4  bl         #0x304562
003042c8  ldr        r1, [r5]
003042ca  str        r1, [r4, #4]
003042cc  ldr        r0, [r5, #4]
003042ce  str        r0, [r4]
003042d0  ldr        r2, [r5, #0x20]
003042d2  adds       r2, #0xac
003042d4  str.w      r2, [r4, #0xa8]
003042d8  ldr        r2, [r5, #0x10]
003042da  cmp        r2, #1
003042dc  beq        #0x304346
003042de  cmp        r2, #0
003042e0  bne        #0x3042ae
003042e2  movs       r2, #0x34
003042e4  movw       r3, #0x3ffd
003042e8  mov        r6, r4
003042ea  mov.w      ip, #0x400
003042ee  muls       r1, r0, r1
003042f0  str        r2, [r4, #0x34]
003042f2  movs       r2, #1
003042f4  movt       r3, #0x30
003042f8  str        r2, [r4, #0xc]
003042fa  ldr        r2, [r5, #0x50]
003042fc  str        r0, [r6, #0x4c]!
00304300  str        ip, [r6, #-0x3c]
00304304  str        r3, [r6, #-0x4]
00304308  mul        r3, r0, r2
0030430c  str        r2, [r6, #-0x34]
00304310  str        r2, [r6, #4]
00304312  muls       r1, r2, r1
00304314  lsls       r3, r3, #0xa
00304316  asrs       r3, r3, #3
00304318  str        r3, [r6, #-0x2c]
0030431c  movw       r3, #0x4dd3
00304320  movt       r3, #0x1062
00304324  smmul      r1, r1, r3
00304328  asrs       r3, r1, #6
0030432a  add.w      r1, r3, r1, lsr #31
0030432e  str        r1, [r6, #-0x44]
00304332  asrs       r1, r2, #0x1f
00304334  add.w      r1, r2, r1, lsr #29
00304338  asrs       r1, r1, #3
0030433a  muls       r1, r0, r1
0030433c  str        r1, [r6, #-0x30]
00304340  str        r6, [r6, #-0x8]
00304344  b          #0x304396
00304346  movs       r2, #0x38
00304348  movw       r3, #0x7f9
0030434c  str        r2, [r4, #0x34]
0030434e  movs       r2, #0x11
00304350  str        r2, [r4, #0xc]
00304352  str        r3, [r4, #0x10]
00304354  lsls       r3, r0, #0xa
00304356  add.w      r0, r4, #0x54
0030435a  movs       r2, #4
0030435c  str        r0, [r4, #0x44]
0030435e  strd       r2, r3, [r4, #0x18]
00304362  movw       r2, #0x836b
00304366  muls       r1, r3, r1
00304368  str        r3, [r4, #0x20]
0030436a  movs       r3, #1
0030436c  movt       r2, #0x8385
00304370  umull      r1, r2, r1, r2
00304374  lsrs       r1, r2, #0x11
00304376  movs       r2, #0x1c
00304378  str        r1, [r4, #8]
0030437a  movs       r1, #0
0030437c  bl         #0x304562
00304380  ldr        r0, [r4]
00304382  ldr        r1, [r4, #0x44]
00304384  str        r0, [r1]
00304386  movw       r1, #0x3e01
0030438a  movt       r1, #0x30
0030438e  str        r1, [r4, #0x48]
00304390  ldr.w      ip, [r4, #0x10]
00304394  ldr        r2, [r5, #0x50]
00304396  mul        r1, r2, ip
0030439a  muls       r0, r2, r0
0030439c  movs       r3, #1
0030439e  asrs       r2, r1, #0x1f
003043a0  lsls       r0, r0, #0xb
003043a2  add.w      r1, r1, r2, lsr #29
003043a6  asrs       r0, r0, #3
003043a8  movs       r2, #0x38
003043aa  asrs       r1, r1, #3
003043ac  strd       r1, r0, [r5, #0x18]
003043b0  add.w      r0, r4, #0x70
003043b4  movs       r1, #0
003043b6  str        r0, [r4, #0x30]
003043b8  bl         #0x304562
003043bc  mov        r6, r4
003043be  b          #0x3042ae
003043c0  push       {r4, r5, r7, lr}
003043c2  movs       r1, #0
003043c4  movs       r2, #0x1c
003043c6  movs       r3, #1
003043c8  mov        r4, r0
003043ca  movs       r5, #0
003043cc  bl         #0x304562
003043d0  mov.w      r0, #0x2ac
003043d4  str        r5, [r4, #0xc]
003043d6  str        r0, [r4]
003043d8  pop        {r4, r5, r7, pc}
003043da  nop        
003043dc  push       {r4, r5, r6, r7, lr}
003043de  sub        sp, #4
003043e0  movs       r7, #0
003043e2  cmp        r1, #5
003043e4  bhi.w      #0x304544
003043e8  mov        r5, r0
003043ea  mov        r4, r2
003043ec  tbb        [pc, r1]
003043f0  add        r2, sp, #0xc
003043f2  movs       r7, #0xb
003043f4  adds       r3, #0xaa
003043f6  mov        r0, r4
003043f8  bl         #0x304298
003043fc  cmp        r0, #0
003043fe  beq.w      #0x304540
00304402  str        r0, [r5]
00304404  b          #0x30443a
00304406  ldr        r3, [r5, #0x10]
00304408  ldrd       r0, r7, [r5, #0x44]
0030440c  ldrd       r2, r6, [r4, #0x10]
00304410  ldrd       r1, r2, [r2]
00304414  str        r6, [sp]
00304416  blx        r7
00304418  ldr        r0, [r5, #0x20]
0030441a  str        r0, [r4, #0x18]
0030441c  ldr        r2, [r5, #4]
0030441e  ldr        r1, [r5, #0x10]
00304420  ldrd       r3, r7, [r5, #0x3c]
00304424  add        r1, r7
00304426  add        r0, r3
00304428  strd       r0, r1, [r5, #0x3c]
0030442c  mov.w      r0, #0x3e8
00304430  smull      r0, r1, r1, r0
00304434  bl         #0x3041ee
00304438  str        r0, [r4, #4]
0030443a  movs       r7, #0
0030443c  b          #0x304544
0030443e  mov        r0, r4
00304440  movs       r1, #0
00304442  movs       r2, #0x1c
00304444  movs       r3, #1
00304446  movs       r7, #0
00304448  bl         #0x304562
0030444c  mov.w      r0, #0x2ac
00304450  str        r7, [r4, #0xc]
00304452  str        r0, [r4]
00304454  b          #0x304544
00304456  movw       r0, #0x4952
0030445a  ldr        r6, [r5, #0x30]
0030445c  movw       r1, #0x6d66
00304460  movt       r0, #0x4646
00304464  movt       r1, #0x2074
00304468  str        r0, [r6]
0030446a  ldr        r0, [r5, #0x3c]
0030446c  str        r1, [r6, #0xc]
0030446e  movw       r1, #0x4157
00304472  movt       r1, #0x4556
00304476  add.w      r0, r0, #0x1f8
0030447a  str        r1, [r6, #8]
0030447c  str        r0, [r6, #4]
0030447e  ldr        r0, [r5, #0xc]
00304480  strh       r0, [r6, #0x14]
00304482  ldr        r0, [r5]
00304484  strh       r0, [r6, #0x16]
00304486  ldr        r1, [r5, #4]
00304488  str        r1, [r6, #0x18]
0030448a  muls       r0, r1, r0
0030448c  ldr        r1, [r5, #0x18]
0030448e  muls       r0, r1, r0
00304490  asrs       r0, r0, #3
00304492  str        r0, [r6, #0x1c]
00304494  ldr        r0, [r5, #0x1c]
00304496  strh       r1, [r6, #0x22]
00304498  strh       r0, [r6, #0x20]
0030449a  ldr        r0, [r5, #0x34]
0030449c  cmp        r0, #0x34
0030449e  bne        #0x3044c4
003044a0  movw       r0, #0x6164
003044a4  movw       r1, #0x6166
003044a8  movt       r0, #0x6174
003044ac  movt       r1, #0x7463
003044b0  str        r0, [r6, #0x2c]
003044b2  movs       r0, #0x10
003044b4  str        r0, [r6, #0x10]
003044b6  ldr        r0, [r5, #0x3c]
003044b8  str        r1, [r6, #0x24]
003044ba  mov.w      r1, #0x1cc
003044be  str        r1, [r6, #0x28]
003044c0  str        r0, [r6, #0x30]
003044c2  b          #0x3044fe
003044c4  ldr        r0, [r5, #0x30]
003044c6  movs       r1, #2
003044c8  movw       r2, #0x6164
003044cc  movt       r2, #0x6174
003044d0  strh       r1, [r0, #0x24]
003044d2  movs       r1, #0x14
003044d4  str        r1, [r0, #0x10]
003044d6  ldr        r1, [r5, #0x10]
003044d8  str        r2, [r0, #0x30]
003044da  mov.w      r2, #0x1c8
003044de  str        r2, [r0, #0x2c]
003044e0  movw       r2, #0x6166
003044e4  movt       r2, #0x7463
003044e8  str        r2, [r0, #0x28]
003044ea  strh       r1, [r0, #0x26]
003044ec  ldr        r1, [r5, #0x3c]
003044ee  str        r1, [r0, #0x34]
003044f0  ldr        r0, [r5, #4]
003044f2  ldr        r2, [r5, #0x20]
003044f4  ldr        r1, [r5, #0x10]
003044f6  muls       r0, r2, r0
003044f8  udiv       r0, r0, r1
003044fc  str        r0, [r6, #0x1c]
003044fe  ldr.w      r0, [r5, #0xa8]
00304502  mov.w      r1, #0x200
00304506  mov.w      r2, #0x200
0030450a  movs       r3, #1
0030450c  movs       r7, #0
0030450e  strd       r0, r1, [r4]
00304512  movs       r1, #0
00304514  bl         #0x304562
00304518  ldr        r0, [r5, #0x34]
0030451a  ldr        r4, [r4]
0030451c  mov        r1, r6
0030451e  movs       r3, #0
00304520  sub.w      r2, r0, #8
00304524  mov        r0, r4
00304526  bl         #0x304562
0030452a  ldr        r0, [r5, #0x34]
0030452c  movs       r2, #8
0030452e  movs       r3, #0
00304530  add        r0, r6
00304532  sub.w      r1, r0, #8
00304536  add.w      r0, r4, #0x1f8
0030453a  bl         #0x304562
0030453e  b          #0x304544
00304540  mvn        r7, #6
00304544  mov        r0, r7
00304546  add        sp, #4
00304548  pop        {r4, r5, r6, r7, pc}
0030454a  movs       r0, r0
0030454c  svc        #0xf
0030454e  svc        #0xb
00304550  svc        #0x41
00304552  svc        #0x11
00304554  svc        #6
00304556  svc        #2
00304558  svc        #0x41
0030455a  svc        #0x40
0030455c  svc        #0x40
0030455e  svc        #0x42
00304560  svc        #0x40
00304562  svc        #0x10
00304564  svc        #7
00304566  svc        #9
00304568  svc        #0xa
0030456a  svc        #8
0030456c  svc        #1
0030456e  svc        #0x41
00304570  svc        #0x43
00304572  svc        #0x45
00304574  svc        #0
00304576  adds       r1, #0x32
00304578  ldr        r5, [r6, r0]
0030457a  movs       r0, r0
0030457c  .data      ; ffff
0030457e  .data      ; ffff
00304580  .data      ; ffff
00304582  .data      ; ffff
00304584  .data      ; ffff
00304586  .data      ; ffff
00304588  .data      ; ffff
0030458a  .data      ; ffff
0030458c  movs       r2, r0
0030458e  movs       r0, r0
00304590  movs       r4, r0
00304592  movs       r0, r0
00304594  movs       r6, r0
00304596  movs       r0, r0
00304598  movs       r0, r1
0030459a  movs       r0, r0
0030459c  .data      ; ffff
0030459e  .data      ; ffff
003045a0  .data      ; ffff
003045a2  .data      ; ffff
003045a4  .data      ; ffff
003045a6  .data      ; ffff
003045a8  .data      ; ffff
003045aa  .data      ; ffff
003045ac  movs       r2, r0
003045ae  movs       r0, r0
003045b0  movs       r4, r0
003045b2  movs       r0, r0
003045b4  movs       r6, r0
003045b6  movs       r0, r0
003045b8  movs       r0, r1
003045ba  movs       r0, r0
003045bc  movs       r7, r0
003045be  movs       r0, r0
003045c0  movs       r0, r1
003045c2  movs       r0, r0
003045c4  movs       r1, r1
003045c6  movs       r0, r0
003045c8  movs       r2, r1
003045ca  movs       r0, r0
003045cc  movs       r3, r1
003045ce  movs       r0, r0
003045d0  movs       r4, r1
003045d2  movs       r0, r0
003045d4  movs       r5, r1
003045d6  movs       r0, r0
003045d8  movs       r6, r1
003045da  movs       r0, r0
003045dc  movs       r0, r2
003045de  movs       r0, r0
003045e0  movs       r1, r2
003045e2  movs       r0, r0
003045e4  movs       r3, r2
003045e6  movs       r0, r0
003045e8  movs       r5, r2
003045ea  movs       r0, r0
003045ec  movs       r7, r2
003045ee  movs       r0, r0
003045f0  movs       r1, r3
003045f2  movs       r0, r0
003045f4  movs       r4, r3
003045f6  movs       r0, r0
003045f8  movs       r7, r3
003045fa  movs       r0, r0
003045fc  movs       r2, r4
003045fe  movs       r0, r0
00304600  movs       r5, r4
00304602  movs       r0, r0
00304604  movs       r1, r5
00304606  movs       r0, r0
00304608  movs       r5, r5
0030460a  movs       r0, r0
0030460c  movs       r2, r6
0030460e  movs       r0, r0
00304610  movs       r7, r6
00304612  movs       r0, r0
00304614  movs       r4, r7
00304616  movs       r0, r0
00304618  lsls       r2, r0, #1
0030461a  movs       r0, r0
0030461c  lsls       r1, r1, #1
0030461e  movs       r0, r0
00304620  lsls       r0, r2, #1
00304622  movs       r0, r0
00304624  lsls       r0, r3, #1
00304626  movs       r0, r0
00304628  lsls       r1, r4, #1
0030462a  movs       r0, r0
0030462c  lsls       r3, r5, #1
0030462e  movs       r0, r0
00304630  lsls       r6, r6, #1
00304632  movs       r0, r0
00304634  lsls       r2, r0, #2
00304636  movs       r0, r0
00304638  lsls       r7, r1, #2
0030463a  movs       r0, r0
0030463c  lsls       r5, r3, #2
0030463e  movs       r0, r0
00304640  lsls       r5, r5, #2
00304642  movs       r0, r0
00304644  lsls       r6, r7, #2
00304646  movs       r0, r0
00304648  lsls       r1, r2, #3
0030464a  movs       r0, r0
0030464c  lsls       r6, r4, #3
0030464e  movs       r0, r0
00304650  lsls       r5, r7, #3
00304652  movs       r0, r0
00304654  lsls       r7, r2, #4
00304656  movs       r0, r0
00304658  lsls       r3, r6, #4
0030465a  movs       r0, r0
0030465c  lsls       r1, r2, #5
0030465e  movs       r0, r0
00304660  lsls       r3, r6, #5
00304662  movs       r0, r0
00304664  lsls       r0, r3, #6
00304666  movs       r0, r0
00304668  lsls       r1, r0, #7
0030466a  movs       r0, r0
0030466c  lsls       r6, r5, #7
0030466e  movs       r0, r0
00304670  lsls       r0, r4, #8
00304672  movs       r0, r0
00304674  lsls       r6, r2, #9
00304676  movs       r0, r0
00304678  lsls       r2, r2, #0xa
0030467a  movs       r0, r0
0030467c  lsls       r4, r2, #0xb
0030467e  movs       r0, r0
00304680  lsls       r4, r3, #0xc
00304682  movs       r0, r0
00304684  lsls       r4, r5, #0xd
00304686  movs       r0, r0
00304688  lsls       r3, r0, #0xf
0030468a  movs       r0, r0
0030468c  lsls       r4, r4, #0x10
0030468e  movs       r0, r0
00304690  lsls       r6, r1, #0x12
00304692  movs       r0, r0
00304694  lsls       r2, r0, #0x14
00304696  movs       r0, r0
00304698  lsls       r3, r0, #0x16
0030469a  movs       r0, r0
0030469c  lsls       r0, r2, #0x18
0030469e  movs       r0, r0
003046a0  lsls       r3, r5, #0x1a
003046a2  movs       r0, r0
003046a4  lsls       r6, r2, #0x1d
003046a6  movs       r0, r0
003046a8  lsrs       r2, r2, #0x20
003046aa  movs       r0, r0
003046ac  lsrs       r0, r4, #3
003046ae  movs       r0, r0
003046b0  lsrs       r3, r0, #7
003046b2  movs       r0, r0
003046b4  lsrs       r5, r7, #0xa
003046b6  movs       r0, r0
003046b8  lsrs       r0, r2, #0xf
003046ba  movs       r0, r0
003046bc  lsrs       r7, r7, #0x13
003046be  movs       r0, r0
003046c0  lsrs       r4, r1, #0x19
003046c2  movs       r0, r0
003046c4  lsrs       r2, r7, #0x1e
003046c6  movs       r0, r0
003046c8  asrs       r4, r1, #5
003046ca  movs       r0, r0
003046cc  asrs       r7, r0, #0xc
003046ce  movs       r0, r0
003046d0  asrs       r6, r5, #0x13
003046d2  movs       r0, r0
003046d4  asrs       r6, r0, #0x1c
003046d6  movs       r0, r0
003046d8  adds       r4, r2, r5
003046da  movs       r0, r0
003046dc  subs       r4, r3, r7
003046de  movs       r0, r0
003046e0  subs       r5, r4, #2
003046e2  movs       r0, r0
003046e4  movs       r1, #0xb6
003046e6  movs       r0, r0
003046e8  movs       r5, #0x15
003046ea  movs       r0, r0
003046ec  cmp        r0, #0xca
003046ee  movs       r0, r0
003046f0  cmp        r4, #0xdf
003046f2  movs       r0, r0
003046f4  adds       r1, #0x5b
003046f6  movs       r0, r0
003046f8  adds       r6, #0x4b
003046fa  movs       r0, r0
003046fc  subs       r3, #0xb9
003046fe  movs       r0, r0
00304700  sbcs       r2, r6
00304702  movs       r0, r0
00304704  ldr        r0, [pc, #0x110]
00304706  movs       r0, r0
00304708  ldr        r7, [pc, #0x1f8]
0030470a  movs       r0, r0
0030470c  ldrsb      r1, [r6, r5]
0030470e  movs       r0, r0
00304710  str        r7, [r5]
00304712  movs       r0, r0
00304714  ldr        r6, [r1, #0x1c]
00304716  movs       r0, r0
00304718  strb       r2, [r4, #0x11]
0030471a  movs       r0, r0
0030471c  ldrb       r7, [r7, #0x1f]
0030471e  movs       r0, r0
00304720  .data      ; e0f6
00304722  ldrb       r7, [r7, #0x1f]
00304724  movs       r1, r0
00304726  movs       r0, r0
