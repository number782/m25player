; ADOGG.AL  code seg file=0x1000..0x1fa0 runtime=0x303e00..0x304da0 mode=arm32 insns=1466 skipped=0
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
00303e20  bl         #0x304ce0
00303e24  add        r0, sp, #4
00303e26  movs       r1, #0
00303e28  movs       r2, #0
00303e2a  movs       r3, #0x51
00303e2c  bl         #0x304ce0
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
00303ec2  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00303ec6  sub        sp, #0x108
00303ec8  mov        r4, r0
00303eca  movw       r0, #0x674f
00303ece  mov        r6, sp
00303ed0  mov        r5, r1
00303ed2  movs       r1, #0
00303ed4  add.w      r8, sp, #0x100
00303ed8  movt       r0, #0x5367
00303edc  adds       r7, r6, #3
00303ede  strb.w     r1, [sp, #0x104]
00303ee2  str        r0, [sp, #0x100]
00303ee4  str        r1, [r4, #0x54]
00303ee6  nop        
00303ee8  ldr        r0, [r4, #4]
00303eea  ldr        r2, [r5, #0x18]
00303eec  cmp        r2, r0
00303eee  bge        #0x303f98
00303ef0  cbz        r1, #0x303f08
00303ef2  ldrh.w     r0, [sp, #1]
00303ef6  movs       r1, #1
00303ef8  strh.w     r0, [sp]
00303efc  ldrb.w     r0, [sp, #3]
00303f00  strb.w     r0, [sp, #2]
00303f04  mov        r0, r7
00303f06  b          #0x303f0c
00303f08  mov        r0, r6
00303f0a  movs       r1, #4
00303f0c  mov        r2, r5
00303f0e  bl         #0x304d0a
00303f12  adds       r0, #1
00303f14  beq        #0x303f92
00303f16  mov        r0, r6
00303f18  mov        r1, r8
00303f1a  movs       r2, #4
00303f1c  movs       r3, #2
00303f1e  bl         #0x304cf6
00303f22  movs       r1, #1
00303f24  cmp        r0, #0
00303f26  bne        #0x303ee8
00303f28  ldr        r0, [r5, #0x18]
00303f2a  movs       r1, #0x17
00303f2c  mov        r2, r5
00303f2e  subs       r0, #4
00303f30  str        r0, [r4, #0x2c]
00303f32  mov        r0, sp
00303f34  bl         #0x304d0a
00303f38  adds       r0, #1
00303f3a  beq        #0x303f92
00303f3c  ldr        r0, [r4, #0x38]
00303f3e  ldrb.w     r6, [sp, #0x16]
00303f42  ldr.w      r1, [sp, #2]
00303f46  mov        r2, r5
00303f48  strd       r0, r1, [r4, #0x34]
00303f4c  mov        r0, sp
00303f4e  mov        r1, r6
00303f50  bl         #0x304d0a
00303f54  adds       r0, #1
00303f56  beq        #0x303f92
00303f58  movs       r0, #0
00303f5a  movs       r1, #0
00303f5c  cmp        r6, #0
00303f5e  str        r0, [r4, #0x20]
00303f60  add.w      r0, r6, #0x1b
00303f64  str        r0, [r4, #0x30]
00303f66  beq        #0x303f9e
00303f68  mov        r3, sp
00303f6a  movs       r2, #0
00303f6c  ldrb       r7, [r3]
00303f6e  add        r2, r7
00303f70  cmp        r7, #0xff
00303f72  beq        #0x303f84
00303f74  ldr        r7, [r4, #0x1c]
00303f76  strh.w     r2, [r7, r1, lsl #1]
00303f7a  adds       r1, #1
00303f7c  movs       r2, #0
00303f7e  str        r1, [r4, #0x20]
00303f80  ldrb       r7, [r3]
00303f82  b          #0x303f86
00303f84  movs       r7, #0xff
00303f86  add        r0, r7
00303f88  adds       r3, #1
00303f8a  subs       r6, #1
00303f8c  bne        #0x303f6c
00303f8e  str        r0, [r4, #0x30]
00303f90  b          #0x303fa4
00303f92  mov.w      r0, #-1
00303f96  b          #0x303fba
00303f98  mvn        r0, #1
00303f9c  b          #0x303fba
00303f9e  ldrb       r7, [sp, #-0x1]
00303fa2  movs       r2, #0
00303fa4  cmp        r7, #0xff
00303fa6  bne        #0x303fb0
00303fa8  adds       r1, #1
00303faa  str        r2, [r4, #0x44]
00303fac  str        r1, [r4, #0x20]
00303fae  b          #0x303fb4
00303fb0  movs       r0, #0
00303fb2  str        r0, [r4, #0x44]
00303fb4  movs       r0, #0
00303fb6  strd       r0, r1, [r4, #0x20]
00303fba  add        sp, #0x108
00303fbc  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00303fc0  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00303fc4  mov        r4, r0
00303fc6  movw       r0, #0x2208
00303fca  mov        r8, r1
00303fcc  add.w      sb, r4, r0
00303fd0  add.w      sl, r4, #0x2200
00303fd4  addw       r6, r4, #0x59c
00303fd8  b          #0x304040
00303fda  nop        
00303fdc  ldr        r5, [r4, #0x44]
00303fde  cmp        r5, #0
00303fe0  beq        #0x3040a2
00303fe2  ldr        r2, [r4, #0x40]
00303fe4  cmp        r1, #1
00303fe6  bne        #0x304014
00303fe8  adds       r1, r2, r5
00303fea  cmp.w      r1, #0x2100
00303fee  ble        #0x304014
00303ff0  cbnz       r2, #0x304006
00303ff2  mov.w      r1, #0x200
00303ff6  mov        r2, r6
00303ff8  bl         #0x304d0a
00303ffc  adds       r0, #1
00303ffe  beq.w      #0x30410a
00304002  sub.w      r5, r5, #0x200
00304006  ldr.w      r0, [r4, #0x5b4]
0030400a  mov        r1, r6
0030400c  add        r0, r5
0030400e  bl         #0x304d14
00304012  b          #0x304022
00304014  add        r0, r2
00304016  mov        r1, r5
00304018  mov        r2, r6
0030401a  bl         #0x304d0a
0030401e  adds       r0, #1
00304020  beq        #0x30410a
00304022  ldr        r1, [r4, #0x20]
00304024  ldr        r0, [r4, #0x18]
00304026  ldrd       r2, r3, [r4, #0x40]
0030402a  add        r2, r3
0030402c  adds       r1, #1
0030402e  str        r2, [r4, #0x40]
00304030  ldr        r2, [r4, #0x50]
00304032  add        r2, r3
00304034  str        r2, [r4, #0x50]
00304036  str        r1, [r4, #0x20]
00304038  strh.w     r2, [r8, #4]
0030403c  str.w      r0, [r8]
00304040  ldrd       r2, r3, [r4, #0x20]
00304044  cmp        r2, r3
00304046  bge        #0x304070
00304048  ldr        r0, [r4, #0x1c]
0030404a  ldr        r1, [r4, #0x14]
0030404c  ldrh.w     r7, [r0, r2, lsl #1]
00304050  cmp        r1, #2
00304052  bgt        #0x304084
00304054  mov        r0, sb
00304056  bne        #0x304098
00304058  ldr        r0, [r4, #0x40]
0030405a  add        r0, r7
0030405c  cmp.w      r0, #0x2100
00304060  mov        r0, sb
00304062  itt        gt
00304064  mvngt      r0, #0x84
00304068  popgt.w    {r4, r5, r6, r7, r8, sb, sl, pc}
0030406c  b          #0x304098
0030406e  nop        
00304070  mov        r0, r4
00304072  mov        r1, r6
00304074  bl         #0x303ec2
00304078  cmp.w      r0, #-1
0030407c  it         le
0030407e  pople.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00304082  b          #0x304040
00304084  ldr        r0, [r4, #0x40]
00304086  add        r0, r7
00304088  cmp.w      r0, #0xa00
0030408c  mov        r0, sl
0030408e  itt        gt
00304090  mvngt      r0, #0x87
00304094  popgt.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00304098  ldr        r0, [r0]
0030409a  subs       r3, #1
0030409c  cmp        r2, r3
0030409e  str        r0, [r4, #0x18]
003040a0  bge        #0x303fdc
003040a2  ldr        r2, [r4, #0x40]
003040a4  cmp        r1, #1
003040a6  bne        #0x3040d6
003040a8  adds       r1, r2, r7
003040aa  cmp.w      r1, #0x2100
003040ae  ble        #0x3040d6
003040b0  cmp        r2, #0
003040b2  mov        r1, r7
003040b4  bne        #0x3040c8
003040b6  mov.w      r1, #0x200
003040ba  mov        r2, r6
003040bc  bl         #0x304d0a
003040c0  adds       r0, #1
003040c2  beq        #0x30410a
003040c4  sub.w      r1, r7, #0x200
003040c8  ldr.w      r0, [r4, #0x5b4]
003040cc  add        r0, r1
003040ce  mov        r1, r6
003040d0  bl         #0x304d14
003040d4  b          #0x3040e4
003040d6  add        r0, r2
003040d8  mov        r1, r7
003040da  mov        r2, r6
003040dc  bl         #0x304d0a
003040e0  adds       r0, #1
003040e2  beq        #0x30410a
003040e4  movs       r0, #0
003040e6  str        r0, [r4, #0x40]
003040e8  ldr        r2, [r4, #0x20]
003040ea  ldr        r1, [r4, #0x18]
003040ec  adds       r2, #1
003040ee  str        r2, [r4, #0x20]
003040f0  ldrh.w     r2, [r4, #0x50]
003040f4  add        r2, r7
003040f6  strh.w     r2, [r8, #4]
003040fa  str.w      r1, [r8]
003040fe  str        r0, [r4, #0x50]
00304100  ldr        r1, [r4, #0x14]
00304102  adds       r1, #1
00304104  str        r1, [r4, #0x14]
00304106  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0030410a  mov.w      r0, #-1
0030410e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00304112  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304116  sub        sp, #0x14
00304118  mov        sb, r0
0030411a  movs       r0, #0
0030411c  ldr        r7, [r1, #0x10]
0030411e  mov        r8, r1
00304120  add        r1, sp, #0xc
00304122  str        r0, [sp, #8]
00304124  mov        r0, sb
00304126  bl         #0x303fc0
0030412a  cbz        r0, #0x30413c
0030412c  adds       r0, #2
0030412e  ite        ne
00304130  mvnne      r0, #2
00304134  moveq      r0, #1
00304136  str.w      r0, [r8]
0030413a  b          #0x3042cc
0030413c  add.w      r6, sb, #0xe4
00304140  add        r1, sp, #0xc
00304142  mov        r0, r6
00304144  bl         #0x304d1e
00304148  cbz        r0, #0x304154
0030414a  movs       r0, #0
0030414c  strd       r0, r0, [r7]
00304150  str        r0, [r7, #0xc]
00304152  b          #0x3041c6
00304154  add.w      r0, sb, #0xc8
00304158  add        r2, sp, #8
0030415a  mov        r1, r6
0030415c  bl         #0x304d28
00304160  str        r0, [r7, #0xc]
00304162  movs       r3, #0
00304164  cmp        r0, #1
00304166  ldrsb.w    ip, [sb, #0x5c]
0030416a  str.w      ip, [r7, #8]
0030416e  ldr.w      r2, [sb, #0x598]
00304172  strd       r2, r3, [r7, #0x10]
00304176  blt        #0x304184
00304178  ldr        r2, [sp, #8]
0030417a  ldr        r2, [r2]
0030417c  str        r2, [r7]
0030417e  ldr        r2, [sp, #8]
00304180  ldr        r3, [r2, #4]
00304182  b          #0x304186
00304184  str        r3, [r7]
00304186  mov        r2, r7
00304188  cmp        r0, #1
0030418a  str        r3, [r2, #4]!
0030418e  ldr.w      r3, [sb, #0x160]
00304192  str        r3, [r7]
00304194  ldr.w      r3, [sb, #0x164]
00304198  str        r3, [r2]
0030419a  it         ge
0030419c  cmpge.w    ip, #1
003041a0  blt        #0x3041c6
003041a2  ldr        r3, [sp, #8]
003041a4  movs       r2, #0
003041a6  nop        
003041a8  ldr.w      r6, [r7, r2, lsl #2]
003041ac  ldr.w      r5, [r3, r2, lsl #2]
003041b0  mov        r4, r0
003041b2  nop        
003041b4  ldrh       r1, [r5], #2
003041b8  subs       r4, #1
003041ba  strh       r1, [r6], #2
003041be  bne        #0x3041b4
003041c0  adds       r2, #1
003041c2  cmp        r2, ip
003041c4  bne        #0x3041a8
003041c6  ldr.w      r2, [sb, #0x580]
003041ca  ldr.w      r3, [sb, #0x584]
003041ce  ldr.w      r1, [sb, #0x57c]
003041d2  adds       r2, r2, r0
003041d4  adc.w      r0, r3, r0, asr #31
003041d8  mov.w      r3, #0x3e8
003041dc  str.w      r2, [sb, #0x580]
003041e0  umull      ip, r2, r2, r3
003041e4  str.w      r0, [sb, #0x584]
003041e8  mla        lr, r0, r3, r2
003041ec  cmp        r1, lr
003041ee  bhi        #0x3041fe
003041f0  udiv       r2, lr, r1
003041f4  mls        r2, r2, r1, lr
003041f8  sub.w      r2, r2, lr
003041fc  add        lr, r2
003041fe  mov.w      sl, #0
00304202  movs       r6, #1
00304204  cmp        r1, #0
00304206  str.w      r8, [sp, #4]
0030420a  beq        #0x304250
0030420c  subs.w     r2, r1, ip
00304210  mov.w      r4, #0
00304214  mov.w      r7, #0
00304218  sbcs.w     r2, sl, lr
0030421c  bhs        #0x304254
0030421e  movs       r7, #0
00304220  movs       r5, #1
00304222  movs       r6, #1
00304224  mov        r2, r1
00304226  movs       r4, #0
00304228  lsls       r1, r7, #1
0030422a  orr.w      r7, r1, r6, lsr #31
0030422e  lsls       r1, r4, #1
00304230  lsls       r6, r6, #1
00304232  orr.w      r4, r1, r2, lsr #31
00304236  lsls       r1, r2, #1
00304238  rsbs       r2, r5, r2, lsl #1
0030423c  sbcs       r2, r4, #0
00304240  blt        #0x304254
00304242  subs.w     r2, r1, ip
00304246  sbcs.w     r2, r4, lr
0030424a  mov        r2, r1
0030424c  blo        #0x304228
0030424e  b          #0x304254
00304250  movs       r4, #0
00304252  movs       r7, #0
00304254  movs       r5, #0
00304256  nop        
00304258  subs.w     fp, ip, r1
0030425c  mov.w      r3, #0
00304260  sbcs.w     r0, lr, r4
00304264  it         lo
00304266  movlo      r3, #1
00304268  adds.w     r2, sl, r6
0030426c  adc.w      r8, r5, r7
00304270  cmp        r3, #0
00304272  itttt      eq
00304274  moveq      r5, r8
00304276  moveq      sl, r2
00304278  moveq      lr, r0
0030427a  moveq      ip, fp
0030427c  lsrs.w     r4, r4, #1
00304280  rrx        r1, r1
00304284  lsrs.w     r7, r7, #1
00304288  rrx        r6, r6
0030428c  orrs.w     r0, r6, r7
00304290  bne        #0x304258
00304292  ldr        r2, [sp, #4]
00304294  str.w      sl, [sb, #0x58c]
00304298  str.w      sl, [r2, #0x1c]
0030429c  ldr.w      r0, [sb, #0x2c]
003042a0  str        r0, [r2, #0x20]
003042a2  movs       r0, #0
003042a4  ldr.w      r1, [sb, #0x34]
003042a8  str.w      sl, [r2, #4]
003042ac  str        r0, [r2]
003042ae  str        r1, [r2, #0x24]
003042b0  ldr.w      r1, [sb, #0x574]
003042b4  str        r1, [r2, #8]
003042b6  ldr.w      r1, [sb, #0x10]
003042ba  str        r1, [r2, #0x14]
003042bc  ldrh.w     r1, [sp, #0x10]
003042c0  str        r1, [r2, #0x18]
003042c2  ldr.w      r1, [sb, #0x588]
003042c6  adds       r1, #1
003042c8  str.w      r1, [sb, #0x588]
003042cc  add        sp, #0x14
003042ce  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003042d2  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003042d6  sub.w      sp, sp, #0x244
003042da  add.w      fp, sp, #4
003042de  mov        r4, r0
003042e0  ldr.w      sl, [r0, #0x40]
003042e4  movs       r1, #0
003042e6  mov.w      r2, #0x240
003042ea  movs       r3, #1
003042ec  movs       r6, #0
003042ee  mov        r0, fp
003042f0  bl         #0x304cf6
003042f4  movs       r0, #2
003042f6  movs       r1, #0x10
003042f8  str        r6, [r4]
003042fa  strd       r6, r6, [r4, #0x44]
003042fe  strd       r0, r1, [r4, #0x14]
00304302  ldr        r0, [r4, #0x28]
00304304  cmp.w      r0, #0x200
00304308  blo.w      #0x3045f2
0030430c  add.w      r7, fp, #0x200
00304310  mov        r0, r4
00304312  movs       r1, #0xa
00304314  strd       fp, r6, [r4, #0x30]
00304318  mov        r2, r7
0030431a  bl         #0x30470c
0030431e  cmp        r0, #0
00304320  blt.w      #0x3045f2
00304324  movs       r6, #0
00304326  nop        
00304328  ldrb.w     r0, [sp, #0x204]
0030432c  cmp        r0, #0x49
0030432e  bne        #0x30438e
00304330  ldrb.w     r0, [sp, #0x205]
00304334  cmp        r0, #0x44
00304336  bne        #0x30438e
00304338  ldrb.w     r0, [sp, #0x206]
0030433c  cmp        r0, #0x33
0030433e  bne        #0x30438e
00304340  ldrb.w     r0, [sp, #0x20a]
00304344  ldrb.w     r3, [sp, #0x20b]
00304348  ldrb.w     r1, [sp, #0x20c]
0030434c  ldrb.w     r2, [sp, #0x20d]
00304350  orr.w      r5, r3, r0
00304354  orrs       r5, r1
00304356  orrs       r5, r2
00304358  sxtb       r5, r5
0030435a  cmp        r5, #0
0030435c  blt        #0x30438e
0030435e  lsls       r3, r3, #0xe
00304360  orr.w      r0, r3, r0, lsl #21
00304364  orr.w      r0, r0, r1, lsl #7
00304368  orrs       r0, r2
0030436a  adds       r1, r0, r6
0030436c  ldr        r0, [r4, #0x28]
0030436e  add.w      r6, r1, #0xa
00304372  cmp        r0, r6
00304374  blo.w      #0x3045f2
00304378  mov        r0, r4
0030437a  bl         #0x30477e
0030437e  mov        r0, r4
00304380  movs       r1, #0xa
00304382  mov        r2, r7
00304384  bl         #0x30470c
00304388  cmp        r0, #0xa
0030438a  bge        #0x304328
0030438c  b          #0x3045f2
0030438e  addw       r2, fp, #0x20a
00304392  mov        r0, r4
00304394  movs       r1, #2
00304396  str        r6, [r4, #0x2c]
00304398  bl         #0x30470c
0030439c  ldr        r0, [sp, #0x204]
0030439e  movw       r1, #0x6753
003043a2  movt       r1, #0x4f67
003043a6  rev        r0, r0
003043a8  cmp        r0, r1
003043aa  bne.w      #0x3045f2
003043ae  ldr        r7, [r4, #0x40]
003043b0  ldr        r6, [r4, #0x2c]
003043b2  movw       r0, #0x1ff
003043b6  movs       r2, #0
003043b8  ldr        r3, [r7, #8]
003043ba  bic.w      r1, r6, r0
003043be  mov        r0, r7
003043c0  blx        r3
003043c2  ldr        r5, [r7]
003043c4  ldr        r0, [r4, #0x30]
003043c6  movs       r1, #1
003043c8  mov.w      r2, #0x200
003043cc  mov        r3, r7
003043ce  blx        r5
003043d0  cmp        r0, #1
003043d2  ittt       ge
003043d4  bfcge      r6, #9, #0x17
003043d8  subge      r0, r0, r6
003043da  strge      r0, [r4, #0x34]
003043dc  movs       r1, #4
003043de  ldr        r6, [r4, #0x30]
003043e0  mov        r0, r4
003043e2  add.w      r7, r6, #0x200
003043e6  mov        r2, r7
003043e8  bl         #0x30470c
003043ec  mov        r0, r4
003043ee  movs       r1, #0x18
003043f0  bl         #0x30477e
003043f4  mov        r0, r4
003043f6  movs       r1, #7
003043f8  mov        r2, r7
003043fa  bl         #0x30470c
003043fe  ldrb.w     r0, [r6, #0x200]
00304402  cmp        r0, #1
00304404  bne.w      #0x3045f2
00304408  ldrb.w     r0, [r6, #0x201]
0030440c  cmp        r0, #0x76
0030440e  bne.w      #0x3045f2
00304412  ldrb.w     r0, [r6, #0x202]
00304416  cmp        r0, #0x6f
00304418  bne.w      #0x3045f2
0030441c  ldrb.w     r0, [r6, #0x203]
00304420  cmp        r0, #0x72
00304422  bne.w      #0x3045f2
00304426  ldrb.w     r0, [r6, #0x204]
0030442a  cmp        r0, #0x62
0030442c  bne.w      #0x3045f2
00304430  ldrb.w     r0, [r6, #0x205]
00304434  cmp        r0, #0x69
00304436  bne.w      #0x3045f2
0030443a  ldrb.w     r0, [r6, #0x206]
0030443e  cmp        r0, #0x73
00304440  bne.w      #0x3045f2
00304444  mov        r0, r4
00304446  movs       r1, #0x17
00304448  mov        r2, r7
0030444a  bl         #0x30470c
0030444e  ldrb       r0, [r7]
00304450  cmp        r0, #0
00304452  bne.w      #0x3045f2
00304456  ldrb.w     r0, [r6, #0x201]
0030445a  cmp        r0, #0
0030445c  bne.w      #0x3045f2
00304460  ldrb.w     r0, [r6, #0x202]
00304464  cmp        r0, #0
00304466  bne.w      #0x3045f2
0030446a  ldrb.w     r0, [r6, #0x203]
0030446e  cmp        r0, #0
00304470  bne.w      #0x3045f2
00304474  ldrb.w     r1, [r6, #0x204]
00304478  movw       r3, #0x4dd3
0030447c  movt       r3, #0x1062
00304480  str        r1, [r4, #0x14]
00304482  ldr.w      r0, [r6, #0x205]
00304486  str        r0, [r4, #0x10]
00304488  smmul      r0, r0, r3
0030448c  asrs       r2, r0, #6
0030448e  add.w      r0, r2, r0, lsr #31
00304492  str        r0, [r4, #0xc]
00304494  ldr.w      r2, [r6, #0x20d]
00304498  umull      r0, r3, r2, r3
0030449c  lsrs       r0, r3, #6
0030449e  str        r0, [r4, #8]
003044a0  ldrb.w     r0, [r6, #0x216]
003044a4  cmp        r0, #1
003044a6  bne.w      #0x3045f2
003044aa  mov.w      r0, #-1
003044ae  cmp        r1, #0
003044b0  beq.w      #0x3045f6
003044b4  cmp.w      r2, #0x3e8
003044b8  blo.w      #0x3045f6
003044bc  ldrb.w     r2, [r6, #0x215]
003044c0  movs       r3, #1
003044c2  and        r1, r2, #0xf
003044c6  lsl.w      r1, r3, r1
003044ca  cmp        r1, #0x40
003044cc  blt.w      #0x3045f6
003044d0  lsrs       r0, r2, #4
003044d2  lsl.w      r2, r3, r0
003044d6  mov.w      r0, #-1
003044da  cmp        r1, r2
003044dc  it         le
003044de  cmple.w    r2, #0x800
003044e2  bgt.w      #0x3045f6
003044e6  ldr        r0, [r4, #0x28]
003044e8  movs       r1, #0
003044ea  movw       r2, #0x1ff
003044ee  subs.w     r0, r0, #0x8000
003044f2  it         hi
003044f4  bichi.w    r1, r0, r2
003044f8  ldr.w      r3, [sl, #8]
003044fc  movs       r2, #0
003044fe  mov        r0, sl
00304500  blx        r3
00304502  add.w      r7, fp, #8
00304506  ldr.w      r6, [sl]
0030450a  movs       r1, #1
0030450c  mov.w      r2, #0x200
00304510  mov        r3, sl
00304512  mov        r0, r7
00304514  blx        r6
00304516  mov        r8, r0
00304518  cmp        r0, #1
0030451a  blt        #0x3045d4
0030451c  ldr.w      sb, [r4, #0x30]
00304520  mov        r0, r7
00304522  cmp.w      r8, #7
00304526  bgt        #0x30455a
00304528  rsb.w      r1, r8, #0
0030452c  rsb.w      r6, r8, #8
00304530  ldrb       r2, [r0], #1
00304534  strb       r2, [r7, r1]
00304536  adds       r1, #1
00304538  bne        #0x304530
0030453a  ldr.w      r5, [sl]
0030453e  mov        r0, r7
00304540  movs       r1, #1
00304542  mov.w      r2, #0x200
00304546  mov        r3, sl
00304548  blx        r5
0030454a  add.w      r1, fp, r6
0030454e  cmp        r0, #0
00304550  ble        #0x3045fe
00304552  add.w      r2, r0, r8
00304556  mov        r0, r1
00304558  b          #0x30455e
0030455a  mov        r2, r8
0030455c  mov        r1, r0
0030455e  ldrb       r3, [r0], #1
00304562  cmp        r3, #0x4f
00304564  bne        #0x304584
00304566  ldrb       r0, [r1, #1]
00304568  cmp        r0, #0x67
0030456a  bne        #0x30458a
0030456c  ldrb       r0, [r1, #2]
0030456e  cmp        r0, #0x67
00304570  bne        #0x304592
00304572  ldrb       r0, [r1, #3]
00304574  cmp        r0, #0x53
00304576  bne        #0x30459a
00304578  ldrb       r0, [r1, #4]
0030457a  sub.w      r8, r2, #5
0030457e  cbz        r0, #0x3045a2
00304580  adds       r0, r1, #5
00304582  b          #0x3045ce
00304584  sub.w      r8, r2, #1
00304588  b          #0x3045ce
0030458a  sub.w      r8, r2, #2
0030458e  adds       r0, r1, #2
00304590  b          #0x3045ce
00304592  sub.w      r8, r2, #3
00304596  adds       r0, r1, #3
00304598  b          #0x3045ce
0030459a  sub.w      r8, r2, #4
0030459e  adds       r0, r1, #4
003045a0  b          #0x3045ce
003045a2  cmp.w      r8, #9
003045a6  blt        #0x3045c0
003045a8  ldrb       r0, [r1, #6]
003045aa  strb.w     r0, [sb, #0x218]
003045ae  ldrb       r0, [r1, #7]
003045b0  strb.w     r0, [sb, #0x219]
003045b4  ldrb       r0, [r1, #8]
003045b6  strb.w     r0, [sb, #0x21a]
003045ba  ldrb       r0, [r1, #9]
003045bc  strb.w     r0, [sb, #0x21b]
003045c0  adds       r0, r1, #6
003045c2  ldrb       r1, [r1, #5]
003045c4  sub.w      r8, r2, #6
003045c8  lsls       r1, r1, #0x1d
003045ca  bmi.w      #0x3046e6
003045ce  cmp.w      r8, #0
003045d2  bgt        #0x304522
003045d4  ldr.w      r6, [sl]
003045d8  mov        r0, r7
003045da  movs       r1, #1
003045dc  mov.w      r2, #0x200
003045e0  mov        r3, sl
003045e2  blx        r6
003045e4  cmp        r0, #1
003045e6  blt        #0x3045f2
003045e8  rsb.w      r0, r8, #8
003045ec  add.w      r1, fp, r0
003045f0  b          #0x304616
003045f2  mov.w      r0, #-1
003045f6  add.w      sp, sp, #0x244
003045fa  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003045fe  ldrb.w     r0, [sb, #0x218]
00304602  strb       r0, [r1]
00304604  ldrb.w     r0, [sb, #0x219]
00304608  strb       r0, [r1, #1]
0030460a  ldrb.w     r0, [sb, #0x21a]
0030460e  strb       r0, [r1, #2]
00304610  ldrb.w     r0, [sb, #0x21b]
00304614  strb       r0, [r1, #3]
00304616  ldrb       r0, [r1]
00304618  ldrb       r2, [r1, #1]
0030461a  ldrb       r3, [r1, #2]
0030461c  ldrb       r7, [r1, #3]
0030461e  ldrb       r1, [r1, #4]
00304620  ldr.w      fp, [r4, #0x10]
00304624  orr.w      r1, r1, r7, lsl #24
00304628  orr.w      r1, r1, r3, lsl #16
0030462c  orrs       r0, r1
0030462e  mov.w      r1, #0x3e8
00304632  orr.w      r0, r0, r2, lsl #8
00304636  umull      ip, lr, r0, r1
0030463a  cmp        fp, lr
0030463c  bhi        #0x30464c
0030463e  udiv       r0, lr, fp
00304642  mls        r0, r0, fp, lr
00304646  sub.w      r0, r0, lr
0030464a  add        lr, r0
0030464c  mov.w      r8, #0
00304650  movs       r7, #1
00304652  cmp.w      fp, #0
00304656  beq        #0x30469e
00304658  subs.w     r0, fp, ip
0030465c  mov.w      r5, #0
00304660  mov.w      r6, #0
00304664  sbcs.w     r0, r8, lr
00304668  bhs        #0x3046a2
0030466a  movs       r6, #0
0030466c  movs       r0, #1
0030466e  movs       r7, #1
00304670  mov        r2, fp
00304672  movs       r5, #0
00304674  lsls       r1, r6, #1
00304676  lsl.w      fp, r2, #1
0030467a  orr.w      r6, r1, r7, lsr #31
0030467e  lsls       r1, r5, #1
00304680  lsls       r7, r7, #1
00304682  orr.w      r5, r1, r2, lsr #31
00304686  rsbs       r2, r0, r2, lsl #1
0030468a  sbcs       r2, r5, #0
0030468e  blt        #0x3046a2
00304690  subs.w     r2, fp, ip
00304694  sbcs.w     r2, r5, lr
00304698  mov        r2, fp
0030469a  blo        #0x304674
0030469c  b          #0x3046a2
0030469e  movs       r5, #0
003046a0  movs       r6, #0
003046a2  movs       r0, #0
003046a4  subs.w     sb, ip, fp
003046a8  mov.w      r2, #0
003046ac  sbcs.w     sl, lr, r5
003046b0  it         lo
003046b2  movlo      r2, #1
003046b4  adds.w     r3, r8, r7
003046b8  adc.w      r1, r0, r6
003046bc  cmp        r2, #0
003046be  itttt      eq
003046c0  moveq      r0, r1
003046c2  moveq      r8, r3
003046c4  moveq      lr, sl
003046c6  moveq      ip, sb
003046c8  lsrs.w     r5, r5, #1
003046cc  rrx        fp, fp
003046d0  lsrs.w     r6, r6, #1
003046d4  rrx        r7, r7
003046d8  orrs.w     r1, r7, r6
003046dc  bne        #0x3046a4
003046de  movs       r0, #0
003046e0  str.w      r8, [r4, #4]
003046e4  b          #0x3045f6
003046e6  cmp.w      r8, #7
003046ea  bgt        #0x304708
003046ec  cmp.w      r8, #1
003046f0  blt.w      #0x3045d4
003046f4  add.w      r1, fp, #0xe
003046f8  rsbs       r2, r2, #0
003046fa  ldrb       r3, [r0], #1
003046fe  strb       r3, [r1, r2]
00304700  adds       r2, #1
00304702  adds       r3, r2, #6
00304704  bne        #0x3046fa
00304706  b          #0x3045d4
00304708  mov        r1, r0
0030470a  b          #0x304616
0030470c  push.w     {r4, r5, r6, r7, r8, sb, lr}
00304710  sub        sp, #4
00304712  mov        r4, r1
00304714  cmp        r1, #1
00304716  blt        #0x304776
00304718  mov        r6, r0
0030471a  ldr.w      sb, [r0, #0x40]
0030471e  ldr        r0, [r0, #0x30]
00304720  mov        r8, r2
00304722  movs       r5, #0
00304724  ldr        r1, [r6, #0x34]
00304726  subs       r0, r0, r1
00304728  add.w      r0, r0, #0x200
0030472c  cmp        r1, #1
0030472e  blt        #0x304740
00304730  ldrb       r1, [r0, r5]
00304732  strb.w     r1, [r8, r5]
00304736  adds       r5, #1
00304738  ldr        r1, [r6, #0x34]
0030473a  subs       r1, #1
0030473c  b          #0x30476a
0030473e  nop        
00304740  ldr        r0, [r6, #0x30]
00304742  movs       r1, #0
00304744  mov.w      r2, #0x200
00304748  movs       r3, #1
0030474a  bl         #0x304cf6
0030474e  ldr.w      r7, [sb]
00304752  ldr        r0, [r6, #0x30]
00304754  movs       r1, #1
00304756  mov.w      r2, #0x200
0030475a  mov        r3, sb
0030475c  blx        r7
0030475e  cmp        r0, #1
00304760  blt        #0x304772
00304762  ldrd       r2, r1, [r6, #0x30]
00304766  add        r1, r0
00304768  subs       r0, r2, r5
0030476a  str        r1, [r6, #0x34]
0030476c  cmp        r5, r4
0030476e  blt        #0x30472c
00304770  b          #0x304776
00304772  mov.w      r4, #-1
00304776  mov        r0, r4
00304778  add        sp, #4
0030477a  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0030477e  push       {r4, r5, r6, lr}
00304780  mov        r4, r0
00304782  ldr        r0, [r0, #0x34]
00304784  mov        r5, r1
00304786  cmp        r0, r1
00304788  ble        #0x30478e
0030478a  subs       r0, r0, r5
0030478c  b          #0x3047c4
0030478e  subs       r0, r5, r0
00304790  movw       r1, #0x1ff
00304794  ldr        r6, [r4, #0x40]
00304796  bic.w      r1, r0, r1
0030479a  cbz        r1, #0x3047a4
0030479c  ldr        r3, [r6, #8]
0030479e  mov        r0, r6
003047a0  movs       r2, #1
003047a2  blx        r3
003047a4  ldr        r0, [r4, #0x30]
003047a6  ldr.w      ip, [r6]
003047aa  movs       r1, #1
003047ac  mov.w      r2, #0x200
003047b0  mov        r3, r6
003047b2  blx        ip
003047b4  cmp        r0, #1
003047b6  it         lt
003047b8  poplt      {r4, r5, r6, pc}
003047ba  ldr        r1, [r4, #0x34]
003047bc  subs       r1, r5, r1
003047be  bfc        r1, #9, #0x17
003047c2  subs       r0, r0, r1
003047c4  str        r0, [r4, #0x34]
003047c6  pop        {r4, r5, r6, pc}
003047c8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003047cc  sub        sp, #0x14
003047ce  mov        r6, r0
003047d0  movs       r0, #2
003047d2  movs       r7, #0
003047d4  str        r0, [sp, #4]
003047d6  mov        r0, sp
003047d8  str        r7, [sp]
003047da  bl         #0x303e10
003047de  cbz        r0, #0x3047e8
003047e0  mov        r0, r7
003047e2  add        sp, #0x14
003047e4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003047e8  ldr        r4, [r6, #0x4c]
003047ea  movw       r2, #0x1748
003047ee  movs       r1, #0
003047f0  movs       r3, #1
003047f2  movs       r5, #0
003047f4  movt       r2, #1
003047f8  mov        r0, r4
003047fa  bl         #0x304cf6
003047fe  ldr        r0, [r6, #0xc]
00304800  ldr.w      r8, [r6, #0x40]
00304804  cmp        r0, #0
00304806  ble.w      #0x304970
0030480a  movs       r0, #7
0030480c  movs       r1, #0
0030480e  movs       r2, #0
00304810  str        r0, [r6]
00304812  mov        r0, r8
00304814  ldr.w      r3, [r8, #8]
00304818  blx        r3
0030481a  movw       r0, #0x3144
0030481e  mov.w      r1, #0x2240
00304822  movw       fp, #0x2234
00304826  movw       sl, #0x1ffc
0030482a  movw       r8, #0x2204
0030482e  movw       r7, #0x2230
00304832  add        r0, r4
00304834  str        r0, [r4, r1]
00304836  movw       r0, #0x2c44
0030483a  movw       r1, #0x223c
0030483e  add        r0, r4
00304840  str        r0, [r4, r1]
00304842  movw       r0, #0x2244
00304846  movw       r1, #0x2208
0030484a  add.w      sb, r4, r0
0030484e  movw       r0, #0x2238
00304852  str.w      sb, [r4, r0]
00304856  movw       r0, #0x3644
0030485a  add        r0, r4
0030485c  str        r0, [r4, r1]
0030485e  movw       r0, #0x3244
00304862  mov.w      r1, #0x2200
00304866  add        r0, r4
00304868  str.w      r0, [r4, fp]
0030486c  movw       r0, #0x5744
00304870  add        r0, r4
00304872  str.w      r0, [r4, sl]
00304876  movw       r0, #0x4c44
0030487a  add        r0, r4
0030487c  str.w      r0, [r4, r8]
00304880  movw       r0, #0x4244
00304884  add        r0, r4
00304886  str        r0, [r4, r1]
00304888  addw       r0, r4, #0x59c
0030488c  str.w      sb, [r4, r7]
00304890  bl         #0x304d32
00304894  ldr.w      r2, [r4, sl]
00304898  addw       r1, r4, #0x7fc
0030489c  ldr        r0, [r6, #0x40]
0030489e  strd       r2, r1, [r4, #0x148]
003048a2  str.w      r2, [r4, #0x150]
003048a6  ldr.w      r1, [r4, fp]
003048aa  ldr        r2, [r4, r7]
003048ac  str.w      r0, [r4, #0x5a0]
003048b0  strd       r1, r2, [r4, #0x160]
003048b4  ldr        r1, [r6, #0x24]
003048b6  str.w      r1, [r4, #0x568]
003048ba  ldr        r1, [r6, #0x14]
003048bc  str.w      r1, [r4, #0x56c]
003048c0  ldr        r1, [r6, #0x18]
003048c2  str.w      r1, [r4, #0x570]
003048c6  ldr        r1, [r6, #8]
003048c8  str.w      r1, [r4, #0x574]
003048cc  ldr        r1, [r6, #0xc]
003048ce  str.w      r1, [r4, #0x578]
003048d2  ldr        r1, [r6, #0x10]
003048d4  str.w      r1, [r4, #0x57c]
003048d8  ldr        r1, [r6, #4]
003048da  str.w      r1, [r4, #0x590]
003048de  ldr        r1, [r6, #0x7c]
003048e0  str.w      r1, [r4, #0x598]
003048e4  str        r0, [r4]
003048e6  add.w      r1, r4, #0x2000
003048ea  ldr.w      r0, [r4, r8]
003048ee  str        r0, [r4, #0x58]
003048f0  ldr        r0, [r6, #0x28]
003048f2  str        r1, [r4, #0x1c]
003048f4  str        r5, [r4, #0x10]
003048f6  str        r0, [r4, #4]
003048f8  add.w      r0, r4, #0x5c
003048fc  bl         #0x304d3c
00304900  add.w      fp, r4, sl
00304904  add.w      r6, r4, #0xf4
00304908  add.w      r8, r4, #0xe4
0030490c  add.w      sl, sp, #0xc
00304910  movs       r7, #0
00304912  nop        
00304914  mov        r0, r4
00304916  mov        r1, sl
00304918  bl         #0x303fc0
0030491c  cmp        r0, #0
0030491e  bne.w      #0x3047e0
00304922  mov        r0, r4
00304924  mov        r1, sl
00304926  mov        r2, r6
00304928  bl         #0x304d46
0030492c  cmp        r0, #0
0030492e  strd       r7, r7, [r6]
00304932  strd       r7, r7, [r6, #8]
00304936  bne.w      #0x3047e0
0030493a  adds       r5, #1
0030493c  cmp        r5, #2
0030493e  bls        #0x304914
00304940  ldrd       r0, r1, [r4, #0x2c]
00304944  ldr        r2, [r4, #0x60]
00304946  add        r0, r1
00304948  str.w      r2, [r4, #0x57c]
0030494c  str        r0, [r4, #0x28]
0030494e  mov        r0, r4
00304950  bl         #0x304d50
00304954  cbnz       r0, #0x30496c
00304956  add.w      r1, r4, #0xc8
0030495a  mov        r0, r4
0030495c  mov        r2, r8
0030495e  bl         #0x304d5a
00304962  mov        r0, r6
00304964  bl         #0x304d64
00304968  lsls       r0, r0, #0x10
0030496a  beq        #0x3049a4
0030496c  movs       r7, #0
0030496e  b          #0x3047e0
00304970  ldr.w      r3, [r8, #8]
00304974  mov        r0, r8
00304976  movs       r1, #0
00304978  movs       r2, #2
0030497a  movs       r7, #0
0030497c  blx        r3
0030497e  ldr.w      r2, [r8, #0xc]
00304982  mov        r0, r8
00304984  movs       r1, #1
00304986  blx        r2
00304988  str        r0, [r6, #0x28]
0030498a  mov        r0, r8
0030498c  movs       r1, #0
0030498e  movs       r2, #0
00304990  ldr.w      r3, [r8, #8]
00304994  blx        r3
00304996  mov        r0, r6
00304998  bl         #0x3042d2
0030499c  cmp        r0, #0
0030499e  bne.w      #0x3047e0
003049a2  b          #0x30480a
003049a4  ldr.w      r0, [fp]
003049a8  movs       r1, #0
003049aa  movs       r3, #1
003049ac  sub.w      r2, r0, sb
003049b0  mov        r0, sb
003049b2  bl         #0x304cf6
003049b6  mov        r7, r4
003049b8  b          #0x3047e0
003049ba  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003049be  sub        sp, #0x1c
003049c0  mov        r4, r0
003049c2  ldr        r0, [r1, #0x1c]
003049c4  ldr.w      r2, [r4, #0xf0]
003049c8  cmp.w      r0, #-1
003049cc  ldr        r2, [r2]
003049ce  ldr.w      sb, [r2, #8]
003049d2  bgt        #0x3049dc
003049d4  ldr.w      r2, [r4, #0x590]
003049d8  add        r0, r2
003049da  str        r0, [r1, #0x1c]
003049dc  str.w      r0, [r4, #0x58c]
003049e0  str        r0, [r1, #4]
003049e2  mov.w      r2, #0x3e8
003049e6  movs       r3, #0
003049e8  ldr.w      r1, [r4, #0x57c]
003049ec  smull      r0, r1, r1, r0
003049f0  bl         #0x304d6e
003049f4  mov        r5, r0
003049f6  cbnz       r0, #0x304a04
003049f8  ldr        r0, [r4, #0x34]
003049fa  ldr        r1, [r4, #0x54]
003049fc  cmn        r0, r1
003049fe  bne        #0x304a04
00304a00  movs       r7, #0
00304a02  b          #0x304c0c
00304a04  ldr.w      sl, [r4, #8]
00304a08  cmp.w      sl, #1
00304a0c  blt        #0x304a16
00304a0e  cmp        sl, r5
00304a10  bgt        #0x304a16
00304a12  movs       r7, #1
00304a14  b          #0x304c0c
00304a16  ldr.w      r8, [r4, #0x38]
00304a1a  addw       r6, r4, #0x59c
00304a1e  cmp        r8, r5
00304a20  bhs        #0x304a68
00304a22  ldrd       r0, r1, [r4, #0x2c]
00304a26  movs       r7, #0
00304a28  cmp.w      sl, #0
00304a2c  add        r0, r1
00304a2e  str        r0, [sp, #0xc]
00304a30  bne        #0x304a8a
00304a32  str        r7, [r4, #0x38]
00304a34  mov.w      r7, #0x1400
00304a38  ldr        r0, [r4, #4]
00304a3a  mov        r1, r6
00304a3c  subs       r0, r0, r7
00304a3e  bl         #0x304d14
00304a42  nop        
00304a44  mov        r0, r4
00304a46  mov        r1, r6
00304a48  bl         #0x303ec2
00304a4c  adds       r0, #2
00304a4e  bne        #0x304a44
00304a50  ldr.w      sl, [r4, #0x38]
00304a54  cmp.w      sl, #0
00304a58  bne        #0x304a7c
00304a5a  ldr.w      sl, [r4, #8]
00304a5e  lsls       r7, r7, #1
00304a60  cmp.w      sl, #0
00304a64  beq        #0x304a38
00304a66  b          #0x304a86
00304a68  ldr        r0, [r4, #0x28]
00304a6a  mov        sl, r8
00304a6c  movs       r7, #0
00304a6e  mov.w      r8, #0
00304a72  str        r0, [sp, #0xc]
00304a74  ldrd       r0, r1, [r4, #0x2c]
00304a78  add        r0, r1
00304a7a  b          #0x304a8c
00304a7c  ldrd       r0, r1, [r4, #0x2c]
00304a80  add        r0, r1
00304a82  strd       sl, r0, [r4, #8]
00304a86  mvn        r7, #1
00304a8a  ldr        r0, [r4, #0xc]
00304a8c  str        r0, [sp, #4]
00304a8e  cmp        r8, sl
00304a90  str.w      r8, [sp, #8]
00304a94  bge        #0x304b48
00304a96  movs       r0, #0
00304a98  mov.w      r8, #1
00304a9c  str        r0, [sp, #0x10]
00304a9e  ldrd       fp, r0, [sp, #8]
00304aa2  nop        
00304aa4  ldr        r1, [sp, #0x10]
00304aa6  cmp        r1, r8
00304aa8  bne        #0x304ad0
00304aaa  mov        r1, r6
00304aac  bl         #0x304d14
00304ab0  mov        r0, r4
00304ab2  mov        r1, r6
00304ab4  str.w      fp, [r4, #0x38]
00304ab8  bl         #0x303ec2
00304abc  ldr        r1, [r4, #0x38]
00304abe  cmp        r1, r5
00304ac0  bhs        #0x304b40
00304ac2  ldrd       r0, r2, [r4, #0x2c]
00304ac6  cmp        r1, sl
00304ac8  mov        fp, r1
00304aca  add        r0, r2
00304acc  blt        #0x304aa4
00304ace  b          #0x304b48
00304ad0  ldr        r0, [sp, #0xc]
00304ad2  ldr        r1, [sp, #4]
00304ad4  add        r0, r1
00304ad6  mov        r1, r6
00304ad8  add.w      r0, r0, r0, lsr #31
00304adc  asr.w      fp, r0, #1
00304ae0  mov        r0, fp
00304ae2  bl         #0x304d14
00304ae6  mov        r0, r4
00304ae8  mov        r1, r6
00304aea  bl         #0x303ec2
00304aee  ldr        r0, [r4, #0x38]
00304af0  subs.w     r8, r5, r0
00304af4  it         mi
00304af6  rsbmi.w    r8, r8, #0
00304afa  ldr.w      r1, [r4, #0x57c]
00304afe  add.w      r1, r1, r1, lsr #31
00304b02  cmp.w      r8, r1, asr #1
00304b06  blt        #0x304b48
00304b08  cmp        r0, r5
00304b0a  bhs        #0x304b16
00304b0c  ldrd       r1, r2, [r4, #0x2c]
00304b10  add        r1, r2
00304b12  str        r1, [sp, #0xc]
00304b14  b          #0x304b2c
00304b16  cmp        sl, r0
00304b18  bls        #0x304b34
00304b1a  ldr        r1, [sp, #0xc]
00304b1c  cmp        fp, r1
00304b1e  beq        #0x304c14
00304b20  ldrd       r1, r2, [r4, #0x2c]
00304b24  mov        sl, r0
00304b26  ldr        r0, [sp, #8]
00304b28  add        r1, r2
00304b2a  str        r1, [sp, #4]
00304b2c  cmp        r0, sl
00304b2e  str        r0, [sp, #8]
00304b30  blt        #0x304a9e
00304b32  b          #0x304b48
00304b34  ldr        r0, [sp, #8]
00304b36  str.w      r8, [sp, #0x10]
00304b3a  cmp        r0, sl
00304b3c  blt        #0x304a9e
00304b3e  b          #0x304b48
00304b40  movs       r0, #0
00304b42  str        r0, [r4, #0x30]
00304b44  str.w      fp, [r4, #0x38]
00304b48  ldrd       r0, r1, [r4, #0x2c]
00304b4c  add        r0, r1
00304b4e  mov        r1, r6
00304b50  bl         #0x304d14
00304b54  mov        r0, r4
00304b56  mov        r1, r6
00304b58  bl         #0x303ec2
00304b5c  ldr        r0, [r4, #0x44]
00304b5e  cbz        r0, #0x304b6a
00304b60  add        r1, sp, #0x14
00304b62  mov        r0, r4
00304b64  bl         #0x303fc0
00304b68  mov        r7, r0
00304b6a  mov.w      sl, #0
00304b6e  str.w      sl, [r4, #0x54]
00304b72  strb.w     sl, [r4, #0xed]
00304b76  ldr        r0, [r4, #0x34]
00304b78  cmp        r0, r5
00304b7a  bhs        #0x304bf8
00304b7c  add.w      r6, r4, #0xf4
00304b80  movs       r0, #0
00304b82  add.w      r8, sp, #0x14
00304b86  nop        
00304b88  strb.w     r0, [r4, #0xec]
00304b8c  mov        r0, r4
00304b8e  mov        r1, r8
00304b90  bl         #0x303fc0
00304b94  cbnz       r0, #0x304bf0
00304b96  ldrh.w     r2, [sp, #0x18]
00304b9a  ldr        r1, [sp, #0x14]
00304b9c  mov        r0, r6
00304b9e  bl         #0x304d78
00304ba2  mov        r0, r6
00304ba4  movs       r1, #1
00304ba6  bl         #0x304d82
00304baa  cbnz       r0, #0x304bf4
00304bac  ldrsb.w    r0, [sb, #4]
00304bb0  bl         #0x304d8c
00304bb4  sxtb       r1, r0
00304bb6  mov        r0, r6
00304bb8  bl         #0x304d82
00304bbc  lsls       r0, r0, #0x18
00304bbe  add.w      r0, sb, r0, asr #22
00304bc2  ldr        r0, [r0, #0x10]
00304bc4  ldrb       r0, [r0]
00304bc6  strb.w     r0, [r4, #0xed]
00304bca  sxtb       r2, r0
00304bcc  ldrsb.w    r1, [r4, #0xec]
00304bd0  ldrsh.w    r2, [sb, r2, lsl #1]
00304bd4  ldr        r3, [r4, #0x54]
00304bd6  ldrsh.w    r1, [sb, r1, lsl #1]
00304bda  asrs       r2, r2, #2
00304bdc  add.w      r1, r2, r1, asr #2
00304be0  ldr        r2, [r4, #0x34]
00304be2  add        r1, r3
00304be4  str        r1, [r4, #0x54]
00304be6  add        r1, r2
00304be8  cmp        r1, r5
00304bea  blo        #0x304b88
00304bec  movs       r7, #0
00304bee  b          #0x304bf8
00304bf0  mov        r7, r0
00304bf2  b          #0x304bf8
00304bf4  mov.w      r7, #-1
00304bf8  asrs       r0, r5, #0x1f
00304bfa  str.w      sl, [r4, #0x38]
00304bfe  str.w      r5, [r4, #0x580]
00304c02  str.w      r0, [r4, #0x584]
00304c06  ldr        r0, [r4, #0x28]
00304c08  strd       r0, sl, [r4, #0x2c]
00304c0c  mov        r0, r7
00304c0e  add        sp, #0x1c
00304c10  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304c14  ldr        r0, [sp, #8]
00304c16  ldr        r1, [sp, #0xc]
00304c18  str        r0, [r4, #0x38]
00304c1a  movs       r0, #0
00304c1c  strd       r1, r0, [r4, #0x2c]
00304c20  b          #0x304b48
00304c22  push       {r4, r5, r7, lr}
00304c24  movs       r1, #0
00304c26  movs       r2, #0x1c
00304c28  movs       r3, #1
00304c2a  mov        r4, r0
00304c2c  movs       r5, #0
00304c2e  bl         #0x304cf6
00304c32  movw       r0, #0x1748
00304c36  str        r5, [r4, #0xc]
00304c38  movt       r0, #1
00304c3c  str        r0, [r4]
00304c3e  pop        {r4, r5, r7, pc}
00304c40  movw       r1, #0x5a0c
00304c44  movs       r2, #0x13
00304c46  movt       r1, #0x13
00304c4a  b.w        #0x304d96
00304c4e  nop        
00304c50  push       {r4, r5, r6, lr}
00304c52  movs       r4, #0
00304c54  cmp        r1, #9
00304c56  bhi        #0x304cd4
00304c58  mov        r6, r0
00304c5a  mov        r5, r2
00304c5c  tbb        [pc, r1]
00304c60  subs       r2, #5
00304c62  lsrs       r2, r7, #0xc
00304c64  subs       r0, r3, #0
00304c66  movs       r3, #0x3a
00304c68  adds       r1, #0x3a
00304c6a  mov        r0, r5
00304c6c  bl         #0x3047c8
00304c70  cbz        r0, #0x304cd8
00304c72  str        r0, [r6]
00304c74  b          #0x304cd2
00304c76  ldr        r0, [r6, #0x58]
00304c78  movs       r1, #0
00304c7a  mov.w      r2, #0x800
00304c7e  movs       r3, #1
00304c80  movs       r4, #0
00304c82  bl         #0x304cf6
00304c86  movw       r0, #0xffff
00304c8a  strh.w     r0, [r6, #0xd4]
00304c8e  b          #0x304cd4
00304c90  mov        r0, r6
00304c92  mov        r1, r5
00304c94  pop.w      {r4, r5, r6, lr}
00304c98  b.w        #0x304112
00304c9c  mov        r0, r6
00304c9e  mov        r1, r5
00304ca0  bl         #0x3049ba
00304ca4  b          #0x304cd2
00304ca6  mov        r0, r5
00304ca8  movs       r1, #0
00304caa  movs       r2, #0x1c
00304cac  movs       r3, #1
00304cae  movs       r4, #0
00304cb0  bl         #0x304cf6
00304cb4  movw       r0, #0x1748
00304cb8  str        r4, [r5, #0xc]
00304cba  movt       r0, #1
00304cbe  str        r0, [r5]
00304cc0  b          #0x304cd4
00304cc2  movw       r1, #0x5a0c
00304cc6  mov        r0, r5
00304cc8  movs       r2, #0x13
00304cca  movt       r1, #0x13
00304cce  bl         #0x304d96
00304cd2  movs       r4, #0
00304cd4  mov        r0, r4
00304cd6  pop        {r4, r5, r6, pc}
00304cd8  mvn        r4, #2
00304cdc  b          #0x304cd4
00304cde  movs       r0, r0
00304ce0  svc        #0xf
00304ce2  svc        #0xb
00304ce4  svc        #0x41
00304ce6  svc        #0x11
00304ce8  svc        #6
00304cea  svc        #2
00304cec  svc        #0x41
00304cee  svc        #0x40
00304cf0  svc        #0x40
00304cf2  svc        #0x42
00304cf4  svc        #0x40
00304cf6  svc        #0x10
00304cf8  svc        #7
00304cfa  svc        #9
00304cfc  svc        #0xa
00304cfe  svc        #8
00304d00  svc        #1
00304d02  svc        #0x41
00304d04  svc        #0x43
00304d06  svc        #0x45
00304d08  svc        #0
00304d0a  movw       ip, #0xa667
00304d0e  movt       ip, #0x1b00
00304d12  bx         ip
00304d14  movw       ip, #0xa759
00304d18  movt       ip, #0x1b00
00304d1c  bx         ip
00304d1e  movw       ip, #0xdca1
00304d22  movt       ip, #0x1b00
00304d26  bx         ip
00304d28  movw       ip, #0xa20b
00304d2c  movt       ip, #0x1b00
00304d30  bx         ip
00304d32  movw       ip, #0xa4ed
00304d36  movt       ip, #0x1b00
00304d3a  bx         ip
00304d3c  movw       ip, #0xc921
00304d40  movt       ip, #0x1b00
00304d44  bx         ip
00304d46  movw       ip, #0xc873
00304d4a  movt       ip, #0x1b00
00304d4e  bx         ip
00304d50  movw       ip, #0xb529
00304d54  movt       ip, #0x1b00
00304d58  bx         ip
00304d5a  movw       ip, #0xaf65
00304d5e  movt       ip, #0x1b00
00304d62  bx         ip
00304d64  movw       ip, #0xca29
00304d68  movt       ip, #0x1b00
00304d6c  bx         ip
00304d6e  movw       ip, #0xdd1b
00304d72  movt       ip, #0x1b00
00304d76  bx         ip
00304d78  movw       ip, #0xca7d
00304d7c  movt       ip, #0x1b00
00304d80  bx         ip
00304d82  movw       ip, #0xca89
00304d86  movt       ip, #0x1b00
00304d8a  bx         ip
00304d8c  movw       ip, #0xd8c3
00304d90  movt       ip, #0x1b00
00304d94  bx         ip
00304d96  movw       ip, #0xde09
00304d9a  movt       ip, #0x1b00
00304d9e  bx         ip
