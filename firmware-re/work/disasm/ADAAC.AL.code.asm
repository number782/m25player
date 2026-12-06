; ADAAC.AL  code seg file=0x1000..0x1ff4 runtime=0x303e00..0x304df4 mode=arm32 insns=1495 skipped=0
00303e00  movs       r3, #0
00303e02  strd       r2, r3, [r0]
00303e06  strd       r3, r1, [r0, #8]
00303e0a  str        r3, [r0, #0x10]
00303e0c  bx         lr
00303e0e  push       {r4, r5, r6, r7, lr}
00303e10  mov        r2, r0
00303e12  ldr        r0, [r0, #4]
00303e14  and        r6, r1, #0x1f
00303e18  ldr        r3, [r2, #8]
00303e1a  lsl.w      r5, r0, r6
00303e1e  subs       r1, r3, r6
00303e20  eor        r3, r6, #0x1f
00303e24  lsrs       r0, r3
00303e26  cmp.w      r1, #-1
00303e2a  strd       r5, r1, [r2, #4]
00303e2e  lsr.w      r0, r0, #1
00303e32  it         gt
00303e34  popgt      {r4, r5, r6, r7, pc}
00303e36  ldr        r6, [r2, #0xc]
00303e38  cmp        r6, #0
00303e3a  ble        #0x303e8c
00303e3c  cmp        r6, #4
00303e3e  blt        #0x303e92
00303e40  ldr        r3, [r2]
00303e42  adds       r5, r3, #1
00303e44  add.w      ip, r3, #2
00303e48  str        r5, [r2]
00303e4a  mov        r5, r3
00303e4c  ldrb       r7, [r5], #4
00303e50  lsl.w      lr, r7, #0x18
00303e54  strd       ip, lr, [r2]
00303e58  add.w      lr, r3, #3
00303e5c  ldrb.w     ip, [r3, #1]
00303e60  lsl.w      r4, ip, #0x10
00303e64  orr.w      r7, r4, r7, lsl #24
00303e68  strd       lr, r7, [r2]
00303e6c  mov.w      lr, #0x20
00303e70  ldrb       r4, [r3, #2]
00303e72  str        r5, [r2]
00303e74  orr.w      r7, r7, r4, lsl #8
00303e78  str        r7, [r2, #4]
00303e7a  ldrb       r3, [r3, #3]
00303e7c  str.w      lr, [r2, #8]
00303e80  add.w      ip, r7, r3
00303e84  subs       r3, r6, #4
00303e86  str.w      ip, [r2, #4]
00303e8a  b          #0x303ec8
00303e8c  movs       r0, #1
00303e8e  str        r0, [r2, #0x10]
00303e90  b          #0x303ed0
00303e92  movs       r3, #0
00303e94  mov        r5, r6
00303e96  str        r3, [r2, #4]
00303e98  ldr        r7, [r2]
00303e9a  adds       r4, r7, #1
00303e9c  str        r4, [r2]
00303e9e  subs       r5, #1
00303ea0  ldrb       r7, [r4, #-0x1]
00303ea4  add.w      r4, r4, #1
00303ea8  orr.w      r3, r3, r7
00303eac  lsl.w      r3, r3, #8
00303eb0  str        r3, [r2, #4]
00303eb2  bne        #0x303e9c
00303eb4  movs       r7, #0x18
00303eb6  lsl.w      lr, r6, #3
00303eba  sub.w      r7, r7, r6, lsl #3
00303ebe  lsl.w      ip, r3, r7
00303ec2  movs       r3, #0
00303ec4  strd       ip, lr, [r2, #4]
00303ec8  str        r3, [r2, #0xc]
00303eca  ldr        r3, [r2, #0x10]
00303ecc  cmp        r3, #1
00303ece  bne        #0x303ed4
00303ed0  movs       r0, #0
00303ed2  pop        {r4, r5, r6, r7, pc}
00303ed4  rsbs       r7, r1, #0
00303ed6  add.w      r3, lr, r1
00303eda  adds       r1, #0x20
00303edc  lsr.w      r1, ip, r1
00303ee0  lsl.w      r7, ip, r7
00303ee4  orrs       r0, r1
00303ee6  strd       r7, r3, [r2, #4]
00303eea  pop        {r4, r5, r6, r7, pc}
00303eec  push       {r4, r5, r7, lr}
00303eee  mov        r2, r0
00303ef0  and        r1, r1, #0x1f
00303ef4  ldr        r0, [r0, #4]
00303ef6  ldr        r3, [r2, #8]
00303ef8  eor        r4, r1, #0x1f
00303efc  lsrs       r0, r4
00303efe  sub.w      lr, r1, r3
00303f02  lsrs       r0, r0, #1
00303f04  cmp.w      lr, #1
00303f08  it         lt
00303f0a  poplt      {r4, r5, r7, pc}
00303f0c  mvns       r3, r3
00303f0e  mov        r4, lr
00303f10  add        r1, r3
00303f12  ldr        r3, [r2]
00303f14  bic        ip, r1, #7
00303f18  ldr        r1, [r2, #0xc]
00303f1a  movs       r2, #0
00303f1c  add        r1, r3
00303f1e  nop        
00303f20  lsls       r2, r2, #8
00303f22  cmp        r3, r1
00303f24  sub.w      r4, r4, #8
00303f28  itt        lo
00303f2a  ldrblo     r5, [r3], #1
00303f2e  orrlo      r2, r5
00303f30  cmp        r4, #0
00303f32  bgt        #0x303f20
00303f34  sub.w      r1, ip, lr
00303f38  adds       r1, #8
00303f3a  lsr.w      r1, r2, r1
00303f3e  orrs       r0, r1
00303f40  pop        {r4, r5, r7, pc}
00303f42  push       {r4, r5, r7, lr}
00303f44  ldr        r3, [r0, #8]
00303f46  and        lr, r1, #0x1f
00303f4a  cmp        lr, r3
00303f4c  ble        #0x303fde
00303f4e  ldr.w      ip, [r0, #0xc]
00303f52  sub.w      lr, lr, r3
00303f56  cmp.w      ip, #0
00303f5a  ble        #0x303f9e
00303f5c  cmp.w      ip, #4
00303f60  blt        #0x303fa4
00303f62  ldr        r1, [r0]
00303f64  adds       r2, r1, #1
00303f66  adds       r4, r1, #2
00303f68  str        r2, [r0]
00303f6a  mov        r2, r1
00303f6c  ldrb       r3, [r2], #4
00303f70  lsls       r5, r3, #0x18
00303f72  strd       r4, r5, [r0]
00303f76  adds       r5, r1, #3
00303f78  ldrb       r4, [r1, #1]
00303f7a  lsls       r4, r4, #0x10
00303f7c  orr.w      r3, r4, r3, lsl #24
00303f80  strd       r5, r3, [r0]
00303f84  ldrb       r4, [r1, #2]
00303f86  str        r2, [r0]
00303f88  orr.w      r2, r3, r4, lsl #8
00303f8c  movs       r3, #0x20
00303f8e  str        r2, [r0, #4]
00303f90  ldrb       r1, [r1, #3]
00303f92  str        r3, [r0, #8]
00303f94  add        r1, r2
00303f96  str        r1, [r0, #4]
00303f98  sub.w      r1, ip, #4
00303f9c  b          #0x303fdc
00303f9e  movs       r1, #1
00303fa0  str        r1, [r0, #0x10]
00303fa2  b          #0x303fde
00303fa4  movs       r2, #0
00303fa6  str        r2, [r0, #4]
00303fa8  ldr        r1, [r0]
00303faa  adds       r3, r1, #1
00303fac  mov        r1, ip
00303fae  nop        
00303fb0  str        r3, [r0]
00303fb2  subs       r1, #1
00303fb4  ldrb       r4, [r3, #-0x1]
00303fb8  add.w      r3, r3, #1
00303fbc  orr.w      r2, r2, r4
00303fc0  lsl.w      r2, r2, #8
00303fc4  str        r2, [r0, #4]
00303fc6  bne        #0x303fb0
00303fc8  movs       r1, #0x18
00303fca  lsl.w      r3, ip, #3
00303fce  sub.w      r1, r1, ip, lsl #3
00303fd2  lsl.w      r1, r2, r1
00303fd6  strd       r1, r3, [r0, #4]
00303fda  movs       r1, #0
00303fdc  str        r1, [r0, #0xc]
00303fde  sub.w      r1, r3, lr
00303fe2  str        r1, [r0, #8]
00303fe4  ldr        r1, [r0, #4]
00303fe6  lsl.w      r1, r1, lr
00303fea  str        r1, [r0, #4]
00303fec  pop        {r4, r5, r7, pc}
00303fee  ldr        r3, [r0]
00303ff0  ldr        r0, [r0, #8]
00303ff2  subs       r1, r3, r1
00303ff4  add        r0, r2
00303ff6  rsb        r0, r0, r1, lsl #3
00303ffa  bx         lr
00303ffc  ldr        r1, [r0, #8]
00303ffe  and        r1, r1, #7
00304002  b          #0x303f42
00304004  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304008  sub        sp, #0x48
0030400a  adr        r2, #0x360
0030400c  movs       r7, #1
0030400e  movw       r6, #0x3800
00304012  addw       ip, pc, #0x350
00304016  ldr.w      r2, [r2, r0, lsl #2]
0030401a  movt       r6, #0x13
0030401e  lsl.w      r2, r7, r2
00304022  movw       r7, #0x3894
00304026  movt       r7, #0x13
0030402a  add.w      r2, r1, r2, lsl #2
0030402e  ldr.w      r7, [r7, r0, lsl #2]
00304032  adds       r5, r6, r7
00304034  mov        r7, r5
00304036  ldrb       sl, [r7], #1
0030403a  cmp.w      sl, #0
0030403e  beq        #0x3040de
00304040  add.w      r8, r5, #1
00304044  ldrb.w     fp, [r8]
00304048  lsl.w      r7, sl, #4
0030404c  ldr.w      lr, [r1, r7]
00304050  lsl.w      r4, fp, #4
00304054  add.w      r6, r1, fp, lsl #4
00304058  add.w      fp, r2, fp, lsl #4
0030405c  ldr        r5, [r1, r4]
0030405e  str        r5, [r1, r7]
00304060  add.w      r5, r1, sl, lsl #4
00304064  ldr.w      sb, [r5, #4]
00304068  ldr        r3, [r6, #4]
0030406a  str        r3, [r5, #4]
0030406c  str.w      lr, [r1, r4]
00304070  str.w      sb, [r6, #4]
00304074  add.w      r3, r7, #8
00304078  ldr        r5, [r2, r4]
0030407a  ldr.w      lr, [r1, r3]
0030407e  adds       r6, r1, r3
00304080  str        r5, [r1, r3]
00304082  ldr.w      sb, [r6, #4]
00304086  ldr.w      r5, [fp, #4]
0030408a  str        r5, [r6, #4]
0030408c  str.w      lr, [r2, r4]
00304090  str.w      sb, [fp, #4]
00304094  add.w      r6, r4, #8
00304098  ldr        r4, [r1, r6]
0030409a  ldr.w      lr, [r2, r7]
0030409e  adds       r5, r1, r6
003040a0  str        r4, [r2, r7]
003040a2  add.w      r7, r2, sl, lsl #4
003040a6  ldr.w      sb, [r7, #4]
003040aa  ldr        r4, [r5, #4]
003040ac  str        r4, [r7, #4]
003040ae  str.w      lr, [r1, r6]
003040b2  str.w      sb, [r5, #4]
003040b6  adds       r4, r2, r6
003040b8  ldr        r5, [r2, r6]
003040ba  ldr.w      lr, [r2, r3]
003040be  str        r5, [r2, r3]
003040c0  add        r3, r2
003040c2  ldr        r5, [r3, #4]
003040c4  ldr        r7, [r4, #4]
003040c6  str        r7, [r3, #4]
003040c8  str.w      lr, [r2, r6]
003040cc  str        r5, [r4, #4]
003040ce  add.w      r7, r8, #2
003040d2  ldrb.w     sl, [r8, #1]
003040d6  mov        r8, r7
003040d8  cmp.w      sl, #0
003040dc  bne        #0x304044
003040de  ldr.w      r8, [ip, r0, lsl #2]
003040e2  movs       r3, #0
003040e4  lsls       r6, r3, #4
003040e6  add.w      r3, r2, r3, lsl #4
003040ea  ldr        r4, [r2, r6]
003040ec  add.w      r5, r6, #8
003040f0  ldr.w      ip, [r1, r5]
003040f4  str        r4, [r1, r5]
003040f6  add        r5, r1
003040f8  ldr.w      lr, [r5, #4]
003040fc  ldr        r4, [r3, #4]
003040fe  str        r4, [r5, #4]
00304100  str.w      ip, [r2, r6]
00304104  str.w      lr, [r3, #4]
00304108  ldrb       r3, [r7], #1
0030410c  cmp        r3, #0
0030410e  bne        #0x3040e4
00304110  cmp        r0, #1
00304112  mov.w      r0, #0
00304116  str.w      r8, [sp]
0030411a  bne.w      #0x3042d2
0030411e  cmp.w      r0, r8, asr #3
00304122  beq.w      #0x3042be
00304126  ldr        r0, [sp]
00304128  mov        r2, r1
0030412a  asrs       r0, r0, #3
0030412c  str        r0, [sp, #0x44]
0030412e  ldr        r0, [r2, #0x20]
00304130  ldr        r3, [r2, #0x28]
00304132  ldr.w      lr, [r2, #4]
00304136  ldr.w      sl, [r2, #0xc]
0030413a  str        r0, [sp, #0x34]
0030413c  adds       r7, r3, r0
0030413e  str        r3, [sp, #0x38]
00304140  ldr        r0, [r2, #0x30]
00304142  ldr        r3, [r2, #0x38]
00304144  str        r7, [sp, #0x14]
00304146  str        r0, [sp, #0x2c]
00304148  add        r0, r3
0030414a  str        r3, [sp, #0x30]
0030414c  ldr        r3, [r2, #0x18]
0030414e  adds       r4, r0, r7
00304150  str        r0, [sp, #0x18]
00304152  ldr        r0, [r2, #0x10]
00304154  ldr        r7, [r2, #8]
00304156  str        r0, [sp, #0x3c]
00304158  str        r3, [sp, #0x40]
0030415a  add.w      fp, r3, r0
0030415e  ldr        r3, [r2]
00304160  adds       r5, r7, r3
00304162  str        r3, [sp, #0x24]
00304164  str.w      lr, [sp, #0x20]
00304168  str        r7, [sp, #0x28]
0030416a  str.w      sl, [sp, #0x1c]
0030416e  add        lr, sl
00304170  add.w      r7, fp, r5
00304174  asrs       r6, r7, #1
00304176  sub.w      r6, r6, r4, asr #1
0030417a  asrs       r4, r4, #1
0030417c  add.w      r4, r4, r7, asr #1
00304180  str        r6, [r2, #0x20]
00304182  str        r4, [r2]
00304184  ldr        r3, [r2, #0x24]
00304186  ldr        r0, [r2, #0x2c]
00304188  ldr        r4, [r2, #0x14]
0030418a  ldr.w      sb, [r2, #0x34]
0030418e  ldr.w      r8, [r2, #0x3c]
00304192  str        r3, [sp, #4]
00304194  str        r0, [sp, #8]
00304196  adds       r6, r0, r3
00304198  ldr        r0, [r2, #0x1c]
0030419a  str        r4, [sp, #0xc]
0030419c  add.w      ip, r8, sb
003041a0  add.w      r3, ip, r6
003041a4  add        r4, r0
003041a6  str        r0, [sp, #0x10]
003041a8  add.w      r0, r4, lr
003041ac  asr.w      sl, r0, #1
003041b0  sub.w      r7, sl, r3, asr #1
003041b4  asrs       r3, r3, #1
003041b6  add.w      r0, r3, r0, asr #1
003041ba  sub.w      r3, r5, fp
003041be  str        r7, [r2, #0x24]
003041c0  str        r0, [r2, #4]
003041c2  sub.w      r0, r6, ip
003041c6  asrs       r7, r3, #1
003041c8  movw       ip, #0x799a
003041cc  sub.w      r7, r7, r0, asr #1
003041d0  asrs       r0, r0, #1
003041d2  movt       ip, #0x5a82
003041d6  add.w      r0, r0, r3, asr #1
003041da  str        r7, [r2, #0x30]
003041dc  str        r0, [r2, #0x10]
003041de  ldrd       r3, r0, [sp, #0x14]
003041e2  subs       r0, r3, r0
003041e4  sub.w      r3, lr, r4
003041e8  asrs       r7, r0, #1
003041ea  add.w      r7, r7, r3, asr #1
003041ee  asrs       r3, r3, #1
003041f0  str        r7, [r2, #0x34]
003041f2  sub.w      r0, r3, r0, asr #1
003041f6  sub.w      r7, sb, r8
003041fa  str        r0, [r2, #0x14]
003041fc  str        r7, [sp, #0x18]
003041fe  ldrd       r3, r0, [sp, #0x34]
00304202  subs       r6, r3, r0
00304204  str        r6, [sp, #0x38]
00304206  subs       r4, r6, r7
00304208  ldrd       r3, r0, [sp, #4]
0030420c  sub.w      r8, r3, r0
00304210  ldrd       r3, r0, [sp, #0x2c]
00304214  sub.w      sb, r3, r0
00304218  add.w      r5, sb, r8
0030421c  subs       r0, r4, r5
0030421e  umull      r3, r7, r0, ip
00304222  asrs       r0, r0, #0x1f
00304224  mla        r0, r0, ip, r7
00304228  ldrd       r7, r3, [sp, #0xc]
0030422c  sub.w      sl, r7, r3
00304230  ldrd       r7, r3, [sp, #0x24]
00304234  sub.w      fp, r7, r3
00304238  sub.w      r6, fp, sl
0030423c  add.w      r3, r0, r6, asr #1
00304240  rsb        r0, r0, r6, asr #1
00304244  str        r3, [r2, #0x38]
00304246  str        r0, [r2, #0x18]
00304248  adds       r0, r4, r5
0030424a  umull      r3, r4, r0, ip
0030424e  asrs       r0, r0, #0x1f
00304250  ldrd       r7, r3, [sp, #0x3c]
00304254  mla        r0, r0, ip, r4
00304258  sub.w      lr, r7, r3
0030425c  ldrd       r4, r3, [sp, #0x1c]
00304260  subs       r4, r3, r4
00304262  ldr        r3, [sp, #0x38]
00304264  add.w      r5, lr, r4
00304268  add.w      r6, r0, r5, asr #1
0030426c  rsb        r0, r0, r5, asr #1
00304270  ldr        r5, [sp, #0x18]
00304272  str        r6, [r2, #0x3c]
00304274  str        r0, [r2, #0x1c]
00304276  sub.w      r0, r8, sb
0030427a  adds       r6, r5, r3
0030427c  adds       r5, r6, r0
0030427e  subs       r0, r6, r0
00304280  umull      r7, r3, r5, ip
00304284  asrs       r7, r5, #0x1f
00304286  add.w      r5, sl, fp
0030428a  mla        r7, r7, ip, r3
0030428e  rsb        r3, r7, r5, asr #1
00304292  str        r3, [r2, #0x28]
00304294  add.w      r3, r7, r5, asr #1
00304298  str        r3, [r2, #8]
0030429a  umull      r3, r7, r0, ip
0030429e  asrs       r0, r0, #0x1f
003042a0  mla        r0, r0, ip, r7
003042a4  sub.w      r3, r4, lr
003042a8  add.w      r7, r0, r3, asr #1
003042ac  rsb        r0, r0, r3, asr #1
003042b0  str        r7, [r2, #0x2c]
003042b2  str        r0, [r2, #0xc]
003042b4  ldr        r0, [sp, #0x44]
003042b6  adds       r2, #0x40
003042b8  subs       r0, #1
003042ba  bne.w      #0x30412c
003042be  ldr        r0, [sp]
003042c0  movw       r3, #0x5a8c
003042c4  movt       r3, #0x13
003042c8  asrs       r2, r0, #5
003042ca  mov        r0, r1
003042cc  mov        r1, r2
003042ce  movs       r2, #8
003042d0  b          #0x30435a
003042d2  cmp.w      r0, r8, asr #2
003042d6  beq        #0x304348
003042d8  ldr        r0, [sp]
003042da  mov        r2, r1
003042dc  asrs       r0, r0, #2
003042de  nop        
003042e0  ldr.w      ip, [r2, #0x10]
003042e4  ldr.w      lr, [r2, #0x18]
003042e8  ldrd       sl, r8, [r2]
003042ec  ldrd       fp, sb, [r2, #8]
003042f0  subs       r0, #1
003042f2  add.w      r6, lr, ip
003042f6  add.w      r4, fp, sl
003042fa  add.w      r5, sb, r8
003042fe  sub.w      r7, r4, r6
00304302  add        r4, r6
00304304  str        r7, [r2, #0x10]
00304306  str        r4, [r2]
00304308  ldr        r4, [r2, #0x14]
0030430a  ldr        r6, [r2, #0x1c]
0030430c  add.w      r7, r6, r4
00304310  sub.w      r3, r5, r7
00304314  str        r3, [r2, #0x14]
00304316  add.w      r3, r7, r5
0030431a  sub.w      r7, r8, sb
0030431e  str        r3, [r2, #4]
00304320  sub.w      r3, r4, r6
00304324  sub.w      r4, sl, fp
00304328  sub.w      r5, r4, r3
0030432c  add        r3, r4
0030432e  str        r5, [r2, #0x18]
00304330  str        r3, [r2, #8]
00304332  sub.w      r3, ip, lr
00304336  add.w      r6, r3, r7
0030433a  sub.w      r3, r7, r3
0030433e  str        r6, [r2, #0x1c]
00304340  str        r3, [r2, #0xc]
00304342  add.w      r2, r2, #0x20
00304346  bne        #0x3042e0
00304348  ldr        r0, [sp]
0030434a  movw       r3, #0x52ac
0030434e  movt       r3, #0x13
00304352  asrs       r2, r0, #4
00304354  mov        r0, r1
00304356  mov        r1, r2
00304358  movs       r2, #4
0030435a  add        sp, #0x48
0030435c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304360  b          #0x304374
00304362  nop        
00304364  lsls       r0, r0, #1
00304366  movs       r0, r0
00304368  lsls       r0, r0, #8
0030436a  movs       r0, r0
0030436c  movs       r6, r0
0030436e  movs       r0, r0
00304370  movs       r1, r1
00304372  movs       r0, r0
00304374  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304378  sub        sp, #0x58
0030437a  cmp        r1, #0
0030437c  str        r3, [sp, #8]
0030437e  str        r0, [sp]
00304380  beq.w      #0x304500
00304384  mov        fp, r2
00304386  movs       r3, #0
00304388  cmp        r1, #0
0030438a  beq.w      #0x304500
0030438e  add.w      r0, fp, fp, lsl #1
00304392  ldr.w      sl, [sp]
00304396  lsl.w      ip, fp, #3
0030439a  sub.w      r6, r3, fp, lsl #3
0030439e  str        r1, [sp, #4]
003043a0  lsls       r0, r0, #1
003043a2  str        r0, [sp, #0xc]
003043a4  strd       ip, r6, [sp, #0x14]
003043a8  cmp.w      fp, #0
003043ac  beq.w      #0x3044d6
003043b0  ldr        r5, [sp, #8]
003043b2  mov        r0, fp
003043b4  str        r1, [sp, #0x10]
003043b6  nop        
003043b8  add.w      r7, sl, ip
003043bc  str        r0, [sp, #0x54]
003043be  ldr.w      r0, [sl, fp, lsl #3]
003043c2  ldr        r1, [r7, #4]
003043c4  adds       r2, r1, r0
003043c6  str        r1, [sp, #0x4c]
003043c8  ldr        r1, [r5]
003043ca  str        r2, [sp, #0x44]
003043cc  str        r1, [sp, #0x48]
003043ce  ldrd       lr, r3, [r5, #4]
003043d2  str        r7, [sp, #0x50]
003043d4  ldr        r4, [r5, #0xc]
003043d6  ldr.w      sb, [r5, #0x14]
003043da  add.w      r1, r1, lr, lsl #1
003043de  str        r3, [sp, #0x30]
003043e0  str        r4, [sp, #0x20]
003043e2  smmul      r0, r1, r0
003043e6  smmul      r1, r2, lr
003043ea  subs       r2, r0, r1
003043ec  ldr.w      r1, [r7, fp, lsl #3]
003043f0  add        r7, ip
003043f2  ldr        r0, [r7, #4]
003043f4  ldr.w      r8, [r7, fp, lsl #3]
003043f8  str        r2, [sp, #0x1c]
003043fa  str        r1, [sp, #0x3c]
003043fc  add        r1, r0
003043fe  smmul      r0, r0, r3
00304402  add.w      r3, r7, ip
00304406  smmla      r0, r4, r1, r0
0030440a  str        r1, [sp, #0x28]
0030440c  str        r3, [sp, #0x24]
0030440e  mov        r1, fp
00304410  ldr        r3, [r3, #4]
00304412  ldr.w      fp, [r5, #0x10]
00304416  adds       r5, #0x18
00304418  str        r0, [sp, #0x2c]
0030441a  add.w      ip, r3, r8
0030441e  smmul      r3, r3, fp
00304422  smmla      r3, sb, ip, r3
00304426  str        r3, [sp, #0x38]
00304428  subs       r3, r3, r0
0030442a  str        r3, [sp, #0x40]
0030442c  ldrd       r0, r4, [sl]
00304430  rsb        r6, r2, r0, asr #2
00304434  adds       r2, r3, r6
00304436  str        r6, [sp, #0x34]
00304438  ldr        r6, [sp, #0x18]
0030443a  str.w      r2, [r7, r1, lsl #3]
0030443e  add.w      r2, fp, sb, lsl #1
00304442  mov        fp, r1
00304444  smmul      r7, ip, sb
00304448  mov        sb, r4
0030444a  smmul      r3, r2, r8
0030444e  ldrd       r2, r1, [sp, #0x48]
00304452  sub.w      r8, r3, r7
00304456  smmul      r7, r1, r2
0030445a  ldr        r1, [sp, #0x44]
0030445c  ldr        r2, [sp, #0x28]
0030445e  smmla      r7, lr, r1, r7
00304462  ldr        r1, [sp, #0x20]
00304464  rsb        lr, r7, r4, asr #2
00304468  ldr        r4, [sp, #0x24]
0030446a  smmul      ip, r2, r1
0030446e  ldr        r2, [sp, #0x30]
00304470  add.w      r3, r2, r1, lsl #1
00304474  ldr        r1, [sp, #0x3c]
00304476  ldr        r2, [sp, #0x50]
00304478  smmul      r3, r3, r1
0030447c  sub.w      r3, r3, ip
00304480  sub.w      ip, r3, r8
00304484  add        r8, r3
00304486  add.w      r1, ip, lr
0030448a  str        r1, [r4, #4]
0030448c  ldr        r1, [sp, #0x1c]
0030448e  add.w      r1, r1, r0, asr #2
00304492  ldr        r0, [sp, #0x2c]
00304494  sub.w      r3, r1, r8
00304498  add        r1, r8
0030449a  str.w      r3, [r2, fp, lsl #3]
0030449e  ldr        r2, [sp, #0x38]
003044a0  adds       r3, r2, r0
003044a2  add.w      r2, r7, sb, asr #2
003044a6  adds       r0, r4, r6
003044a8  ldr        r4, [sp, #0x40]
003044aa  subs       r7, r2, r3
003044ac  str        r7, [r0, #4]
003044ae  ldr        r7, [sp, #0x34]
003044b0  add        r0, r6
003044b2  subs       r7, r7, r4
003044b4  str.w      r7, [sl, fp, lsl #3]
003044b8  sub.w      r7, lr, ip
003044bc  ldr.w      ip, [sp, #0x14]
003044c0  str        r7, [r0, #4]
003044c2  adds       r0, r3, r2
003044c4  strd       r1, r0, [sl]
003044c8  add.w      sl, sl, #8
003044cc  ldr        r0, [sp, #0x54]
003044ce  subs       r0, #1
003044d0  bne.w      #0x3043b8
003044d4  ldr        r1, [sp, #0x10]
003044d6  ldr        r0, [sp, #0xc]
003044d8  subs       r1, #1
003044da  add.w      sl, sl, r0, lsl #2
003044de  bne.w      #0x3043a8
003044e2  ldrd       r0, r1, [sp, #8]
003044e6  movs       r3, #0
003044e8  lsl.w      fp, fp, #2
003044ec  add.w      r0, r0, r1, lsl #2
003044f0  ldr        r1, [sp, #4]
003044f2  str        r0, [sp, #8]
003044f4  asrs       r0, r1, #2
003044f6  cmp.w      r3, r1, asr #2
003044fa  mov        r1, r0
003044fc  bne.w      #0x304388
00304500  add        sp, #0x58
00304502  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304506  movs       r0, r0
00304508  movs       r1, #0
0030450a  strb       r1, [r0, #4]
0030450c  movw       r1, #0x3132
00304510  movt       r1, #0x5835
00304514  str        r1, [r0]
00304516  bx         lr
00304518  push       {r4, r5, r7, lr}
0030451a  sub        sp, #8
0030451c  ldrd       r5, r4, [r0]
00304520  mov        r0, sp
00304522  movs       r1, #0
00304524  movs       r2, #0
00304526  movs       r3, #0x43
00304528  bl         #0x30484c
0030452c  add        r0, sp, #4
0030452e  movs       r1, #0
00304530  movs       r2, #0
00304532  movs       r3, #0x51
00304534  bl         #0x30484c
00304538  ldr        r1, [sp, #4]
0030453a  cmp        r1, #5
0030453c  bhi.w      #0x3045c6
00304540  tbb        [pc, r1]
00304544  lsrs       r3, r0, #0x18
00304546  asrs       r6, r2
00304548  movs       r5, #0x41
0030454a  cmp        r5, #5
0030454c  bhi        #0x3045c2
0030454e  movs       r0, #0
00304550  tbb        [pc, r5]
00304554  movs       r5, #0x39
00304556  adds       r7, #0x39
00304558  lsls       r1, r7, #0xc
0030455a  subs.w     r0, r4, #0x10
0030455e  b          #0x304586
00304560  cmp        r5, #5
00304562  bhi        #0x3045c2
00304564  movs       r0, #0
00304566  tbb        [pc, r5]
0030456a  subs       r6, r5, r0
0030456c  cmp        r4, #0x2c
0030456e  movs       r0, #0x2e
00304570  cmp        r5, #5
00304572  bhi        #0x3045c2
00304574  movs       r0, #0
00304576  tbb        [pc, r5]
0030457a  asrs       r6, r4, #8
0030457c  movs       r4, #0x26
0030457e  lsls       r6, r4, #0xc
00304580  orr        r0, r4, #1
00304584  subs       r0, #9
00304586  it         ne
00304588  movne.w    r0, #-1
0030458c  b          #0x3045c6
0030458e  cmp        r5, #5
00304590  bhi        #0x3045c2
00304592  movs       r0, #0
00304594  tbb        [pc, r5]
00304598  lsls       r7, r2, #0xc
0030459a  asrs       r5, r2, #0x14
0030459c  lsrs       r7, r2, #4
0030459e  movs       r0, #0
003045a0  cmp        r4, #1
003045a2  it         hi
003045a4  movhi.w    r0, #-1
003045a8  b          #0x3045c6
003045aa  cmp        r4, #0x10
003045ac  bhi        #0x3045c2
003045ae  movs       r0, #1
003045b0  movw       r1, #0x300
003045b4  lsls       r0, r4
003045b6  movt       r1, #1
003045ba  tst        r0, r1
003045bc  beq        #0x3045c2
003045be  movs       r0, #0
003045c0  b          #0x3045c6
003045c2  mov.w      r0, #-1
003045c6  add        sp, #8
003045c8  pop        {r4, r5, r7, pc}
003045ca  push       {r4, r5, r6, lr}
003045cc  sub        sp, #8
003045ce  ldr        r6, [r1, #0x10]
003045d0  mov        r4, r0
003045d2  bl         #0x304d94
003045d6  cbnz       r0, #0x304630
003045d8  movw       r0, #0x4404
003045dc  add        r2, sp, #4
003045de  ldr        r0, [r4, r0]
003045e0  str        r0, [sp, #4]
003045e2  movw       r0, #0x32c4
003045e6  adds       r1, r4, r0
003045e8  movw       r0, #0x43c0
003045ec  adds       r5, r4, r0
003045ee  mov        r0, r4
003045f0  mov        r3, r5
003045f2  bl         #0x304d9e
003045f6  movw       r1, #0x3328
003045fa  movs       r2, #0
003045fc  ldr        r1, [r4, r1]
003045fe  str        r1, [r6]
00304600  movw       r1, #0x332c
00304604  ldr        r1, [r4, r1]
00304606  str        r1, [r6, #4]
00304608  mov.w      r1, #0x3300
0030460c  ldr        r1, [r4, r1]
0030460e  str        r2, [r6, #0x14]
00304610  movs       r2, #0x10
00304612  str        r2, [r6, #0x10]
00304614  mov.w      r2, #0x400
00304618  strd       r1, r2, [r6, #8]
0030461c  adds       r1, r0, #5
0030461e  bne        #0x304630
00304620  ldr        r0, [r4, #4]
00304622  cmp        r0, #1
00304624  iteee      ne
00304626  mvnne      r0, #4
0030462a  moveq      r0, #0
0030462c  streq      r0, [r6, #0xc]
0030462e  streq      r0, [r5]
00304630  add        sp, #8
00304632  pop        {r4, r5, r6, pc}
00304634  push       {r4, r5, r6, lr}
00304636  sub        sp, #8
00304638  mov        r5, r0
0030463a  ldr        r6, [r0, #0x4c]
0030463c  movs       r0, #4
0030463e  movs       r4, #0
00304640  str        r0, [sp, #4]
00304642  mov        r0, sp
00304644  str        r4, [sp]
00304646  bl         #0x304518
0030464a  cmp        r0, #0
0030464c  bne        #0x30470e
0030464e  mov        r0, r5
00304650  bl         #0x304da8
00304654  movs       r4, #0
00304656  cmp        r0, #0
00304658  blt        #0x30470e
0030465a  movw       r5, #0x43fc
0030465e  movs       r1, #0
00304660  mov.w      r2, #0x5000
00304664  movs       r3, #1
00304666  ldr        r0, [r6, r5]
00304668  bl         #0x304862
0030466c  ldr        r1, [r6, r5]
0030466e  movw       r0, #0x440c
00304672  movw       r5, #0x3338
00304676  str        r1, [r6, r0]
00304678  movw       r0, #0x3328
0030467c  add.w      lr, r1, #0x800
00304680  str        r1, [r6, r0]
00304682  movw       r0, #0x441c
00304686  ldrd       r2, r3, [r6, #0x10]
0030468a  ldr.w      ip, [r6, #0x30]
0030468e  str        r3, [r6, r5]
00304690  movw       r3, #0x333c
00304694  movw       r5, #0x4420
00304698  str        r2, [r6, r3]
0030469a  movw       r3, #0x4414
0030469e  movw       r2, #0x4418
003046a2  str.w      lr, [r6, r3]
003046a6  add.w      r3, r1, #0x4000
003046aa  str        r3, [r6, r5]
003046ac  add.w      r5, r1, #0x3000
003046b0  str        r5, [r6, r0]
003046b2  add.w      r0, r1, #0x2000
003046b6  add.w      r1, r1, #0x1000
003046ba  str        r0, [r6, r2]
003046bc  movw       r2, #0x4410
003046c0  str        r1, [r6, r2]
003046c2  movw       r2, #0x43ac
003046c6  str        r0, [r6, r2]
003046c8  movw       r0, #0x43a8
003046cc  str        r1, [r6, r0]
003046ce  movw       r0, #0x332c
003046d2  movw       r1, #0x32c4
003046d6  str.w      lr, [r6, r0]
003046da  movw       r0, #0x43a4
003046de  str        r3, [r6, r0]
003046e0  movw       r0, #0x43a0
003046e4  str        r5, [r6, r0]
003046e6  movw       r0, #0x3358
003046ea  movw       r5, #0x334c
003046ee  add        r0, r6
003046f0  str        r0, [r6, r1]
003046f2  sub.w      r0, ip, #1
003046f6  str        r0, [r6, r5]
003046f8  adds       r0, r6, r1
003046fa  movw       r1, #0x3334
003046fe  adds       r2, r6, r1
00304700  movs       r1, #0
00304702  bl         #0x304db2
00304706  ldr        r0, [r6, r5]
00304708  cmp        r0, #1
0030470a  it         eq
0030470c  moveq      r4, r6
0030470e  mov        r0, r4
00304710  add        sp, #8
00304712  pop        {r4, r5, r6, pc}
00304714  push.w     {r4, r5, r6, r7, r8, lr}
00304718  mov        r5, r1
0030471a  mov        r4, r0
0030471c  ldr        r0, [r0, #4]
0030471e  adds       r1, #0x1c
00304720  ldr        r2, [r5, #0x20]
00304722  cbz        r2, #0x30474a
00304724  cmp        r0, #1
00304726  beq        #0x30475e
00304728  cbnz       r0, #0x30475a
0030472a  mov        r0, r4
0030472c  bl         #0x304dbc
00304730  ldr        r1, [r4, #0x2c]
00304732  movs       r2, #0
00304734  str        r1, [r5, #4]
00304736  movw       r1, #0x43bc
0030473a  ldr        r1, [r4, r1]
0030473c  str        r1, [r5, #0x14]
0030473e  movw       r1, #0x43c0
00304742  str        r2, [r4, r1]
00304744  str        r2, [r4, #0x5c]
00304746  pop.w      {r4, r5, r6, r7, r8, pc}
0030474a  cmp        r0, #3
0030474c  bne        #0x3047ca
0030474e  ldr        r1, [r5, #0x1c]
00304750  mov        r0, r4
00304752  bl         #0x304dc6
00304756  ldr        r0, [r4, #0x2c]
00304758  str        r0, [r5, #4]
0030475a  movs       r5, #0
0030475c  b          #0x3047f0
0030475e  movw       r8, #0x43bc
00304762  str.w      r2, [r4, r8]
00304766  mov.w      r2, #0xfa000
0030476a  ldr        r0, [r5, #0x1c]
0030476c  str        r0, [r4, #0x2c]
0030476e  ldr        r1, [r4, #0x10]
00304770  smull      r0, r1, r1, r0
00304774  bl         #0x304dd0
00304778  str        r0, [r4, #0x68]
0030477a  movs       r2, #0
0030477c  ldr        r0, [r4, #0x2c]
0030477e  str        r0, [r5, #4]
00304780  movw       r0, #0x1ff
00304784  ldr.w      r7, [r4, r8]
00304788  str        r7, [r5, #0x14]
0030478a  bic.w      r1, r7, r0
0030478e  movs       r5, #0
00304790  ldr        r6, [r4]
00304792  ldr        r3, [r6, #8]
00304794  mov        r0, r6
00304796  blx        r3
00304798  ldr.w      ip, [r6]
0030479c  ldr        r0, [r4, #0x24]
0030479e  movs       r1, #1
003047a0  mov.w      r2, #0x200
003047a4  mov        r3, r6
003047a6  blx        ip
003047a8  cmp        r0, #1
003047aa  blt        #0x3047e8
003047ac  movw       r2, #0x43e4
003047b0  add.w      r1, r4, r8
003047b4  str        r0, [r4, r2]
003047b6  mov        r2, r7
003047b8  bfc        r2, #9, #0x17
003047bc  subs       r0, r0, r2
003047be  str        r0, [r4, #0x28]
003047c0  movw       r0, #0x43c0
003047c4  str        r7, [r1]
003047c6  str        r5, [r4, r0]
003047c8  b          #0x3047f0
003047ca  mov        r0, r4
003047cc  bl         #0x304dbc
003047d0  ldr        r1, [r4, #0x2c]
003047d2  movs       r2, #0
003047d4  str        r1, [r5, #4]
003047d6  movw       r1, #0x43bc
003047da  ldr        r1, [r4, r1]
003047dc  str        r1, [r5, #0x14]
003047de  movw       r1, #0x43c0
003047e2  str        r2, [r4, r1]
003047e4  pop.w      {r4, r5, r6, r7, r8, pc}
003047e8  movw       r0, #0x43c0
003047ec  str        r5, [r4, r0]
003047ee  movs       r5, #1
003047f0  mov        r0, r5
003047f2  pop.w      {r4, r5, r6, r7, r8, pc}
003047f6  nop        
003047f8  push       {r4, lr}
003047fa  mov        r4, r0
003047fc  movs       r0, #0
003047fe  cmp        r1, #7
00304800  it         hi
00304802  pophi      {r4, pc}
00304804  tbb        [pc, r1]
00304808  asrs       r4, r0, #0x18
0030480a  asrs       r6, r2, #0x18
0030480c  asrs       r7, r1, #0x1c
0030480e  adds       r6, r2, #0
00304810  mov        r0, r2
00304812  bl         #0x304634
00304816  movs       r1, #0
00304818  str        r0, [r4]
0030481a  cmp        r0, #0
0030481c  it         eq
0030481e  moveq.w    r1, #-1
00304822  mov        r0, r1
00304824  pop        {r4, pc}
00304826  mov        r0, r4
00304828  mov        r1, r2
0030482a  bl         #0x3045ca
0030482e  cmp        r0, #0
00304830  it         ne
00304832  movne      r0, #1
00304834  pop        {r4, pc}
00304836  mov        r0, r4
00304838  mov        r1, r2
0030483a  pop.w      {r4, lr}
0030483e  b          #0x304714
00304840  mov        r0, r2
00304842  bl         #0x304dda
00304846  movs       r0, #0
00304848  pop        {r4, pc}
0030484a  movs       r0, r0
0030484c  svc        #0xf
0030484e  svc        #0xb
00304850  svc        #0x41
00304852  svc        #0x11
00304854  svc        #6
00304856  svc        #2
00304858  svc        #0x41
0030485a  svc        #0x40
0030485c  svc        #0x40
0030485e  svc        #0x42
00304860  svc        #0x40
00304862  svc        #0x10
00304864  svc        #7
00304866  svc        #9
00304868  svc        #0xa
0030486a  svc        #8
0030486c  svc        #1
0030486e  svc        #0x41
00304870  svc        #0x43
00304872  svc        #0x45
00304874  svc        #0
00304876  mov.w      r2, #0
0030487a  push       {lr}
0030487c  mov        r3, r2
0030487e  mov        ip, r2
00304880  mov        lr, r2
00304882  subs       r1, #0x20
00304884  ittt       hs
00304886  stmhs.w    r0!, {r2, r3, ip, lr}
0030488a  stmhs.w    r0!, {r2, r3, ip, lr}
0030488e  subshs.w   r1, r1, #0x20
00304892  bhs.w      #0x304884
00304896  lsls       r1, r1, #0x1c
00304898  it         hs
0030489a  stmhs.w    r0!, {r2, r3, ip, lr}
0030489e  it         mi
003048a0  stmmi      r0!, {r2, r3}
003048a2  ldr        lr, [sp], #4
003048a6  lsls       r1, r1, #2
003048a8  it         hs
003048aa  strhs      r2, [r0], #4
003048ae  it         eq
003048b0  bxeq       lr
003048b2  it         mi
003048b4  strhmi     r2, [r0], #2
003048b8  tst.w      r1, #0x40000000
003048bc  it         ne
003048be  strbne     r2, [r0], #1
003048c2  bx         lr
003048c4  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003048c8  sub        sp, #0x78
003048ca  cbz        r0, #0x3048e4
003048cc  ldr        r2, [r0]
003048ce  cbz        r2, #0x3048e4
003048d0  mov        r4, r1
003048d2  cmp        r1, #1
003048d4  bne        #0x3048ea
003048d6  ldr.w      r1, [r2, #0x8f0]
003048da  cmp        r1, #1
003048dc  bne        #0x3048ea
003048de  addw       r1, r2, #0x87c
003048e2  b          #0x3048f4
003048e4  mov.w      r0, #-1
003048e8  b          #0x304d2a
003048ea  movs       r1, #0x3a
003048ec  mla        r1, r4, r1, r2
003048f0  addw       r1, r1, #0x87c
003048f4  str        r1, [sp, #0xc]
003048f6  add.w      r1, r2, r4, lsl #2
003048fa  ldr.w      r1, [r1, #0xbd8]
003048fe  cmp        r1, #0
00304900  beq.w      #0x304d28
00304904  ldr        r3, [sp, #0xc]
00304906  movw       r1, #0x1048
0030490a  add        r1, r2
0030490c  ldrb       r3, [r3, #1]
0030490e  str        r1, [sp, #0x14]
00304910  ldr.w      r1, [r2, #0x878]
00304914  cmp        r3, #2
00304916  bne        #0x304934
00304918  movw       r3, #0xbcf8
0030491c  movt       r3, #0
00304920  ldr.w      r1, [r3, r1, lsl #2]
00304924  movw       r3, #0xbc60
00304928  movt       r3, #0
0030492c  add.w      r5, r3, r1, lsl #1
00304930  movs       r1, #0x80
00304932  b          #0x304950
00304934  movw       r3, #0xbc30
00304938  movt       r3, #0
0030493c  ldr.w      r1, [r3, r1, lsl #2]
00304940  movw       r3, #0xb9a4
00304944  movt       r3, #0
00304948  add.w      r5, r3, r1, lsl #1
0030494c  mov.w      r1, #0x400
00304950  str        r1, [sp, #4]
00304952  ldr        r1, [sp, #0x14]
00304954  ldr        r0, [r0, #0x24]
00304956  ldr.w      r7, [r1, r4, lsl #2]
0030495a  cmp        r0, #1
0030495c  bne        #0x30496c
0030495e  ldr.w      r0, [r2, #0x8f0]
00304962  subs       r0, #1
00304964  clz        r0, r0
00304968  lsrs       r0, r0, #5
0030496a  b          #0x30496e
0030496c  movs       r0, #0
0030496e  str        r0, [sp, #0x54]
00304970  ldr        r0, [sp, #0xc]
00304972  ldrb.w     r1, [r0, #0x31]
00304976  cmp        r1, #0
00304978  mov        r0, r1
0030497a  str        r1, [sp, #8]
0030497c  beq.w      #0x304d0e
00304980  rsb        r0, r4, r4, lsl #4
00304984  addw       r1, r2, #0xad4
00304988  movw       ip, #0x660d
0030498c  movw       lr, #0xf35f
00304990  movs       r3, #0
00304992  str        r4, [sp, #0x58]
00304994  str        r5, [sp, #0x50]
00304996  str        r1, [sp, #0x38]
00304998  str        r0, [sp, #0x40]
0030499a  add.w      r1, r1, r0, lsl #3
0030499e  addw       r0, r2, #0x8f4
003049a2  movt       ip, #0x19
003049a6  movt       lr, #0x3c6e
003049aa  str        r0, [sp, #0x3c]
003049ac  addw       r0, r2, #0xb4c
003049b0  str        r0, [sp, #0x2c]
003049b2  addw       r0, r2, #0xbc8
003049b6  str        r0, [sp]
003049b8  movs       r0, #0
003049ba  str        r0, [sp, #0x68]
003049bc  str        r1, [sp, #0x5c]
003049be  ldr        r1, [sp, #0xc]
003049c0  adds       r6, r1, r3
003049c2  ldrb.w     sb, [r1, #3]
003049c6  ldrb       r0, [r6, #0x32]!
003049ca  cmp        r0, #0
003049cc  str        r6, [sp, #0x28]
003049ce  beq.w      #0x304cc8
003049d2  ldrsh.w    r0, [r5, sb, lsl #1]
003049d6  ldr        r1, [sp, #4]
003049d8  str        r3, [sp, #0x10]
003049da  str.w      sb, [sp, #0x34]
003049de  subs       r0, r1, r0
003049e0  mul        r1, r3, sb
003049e4  movs       r3, #0
003049e6  str        r0, [sp, #0x24]
003049e8  and        r0, r1, #7
003049ec  str        r1, [sp, #0x4c]
003049ee  str        r0, [sp, #0x20]
003049f0  ldr        r0, [sp]
003049f2  add.w      r0, r0, r1, lsr #3
003049f6  ldr        r1, [sp, #0x5c]
003049f8  str        r0, [sp, #0x1c]
003049fa  adds       r0, #1
003049fc  str        r0, [sp, #0x18]
003049fe  nop        
00304a00  cmp.w      sb, #0
00304a04  str        r3, [sp, #0x30]
00304a06  beq.w      #0x304cb0
00304a0a  ldr        r0, [sp, #0x1c]
00304a0c  ldr.w      sl, [sp, #0x20]
00304a10  ldrh       r6, [r5]
00304a12  mov.w      fp, #0
00304a16  ldrb       r0, [r0]
00304a18  lsr.w      r0, r0, sl
00304a1c  uxtb       r4, r0
00304a1e  ldr        r0, [sp, #0x18]
00304a20  str        r0, [sp, #0x60]
00304a22  mov        r0, sl
00304a24  add.w      sl, fp, #1
00304a28  strd       r4, r0, [sp, #0x70]
00304a2c  sxth       r0, r6
00304a2e  ldrsh.w    r4, [r5, sl, lsl #1]
00304a32  sub.w      r8, r4, r0
00304a36  ldrb.w     r0, [r1, fp]
00304a3a  cmp        r0, #0xd
00304a3c  bne        #0x304a90
00304a3e  ldr        r0, [sp, #0x58]
00304a40  str        r7, [sp, #0x6c]
00304a42  str        r4, [sp, #0x64]
00304a44  cbz        r0, #0x304a94
00304a46  ldr        r0, [sp, #0x54]
00304a48  cbz        r0, #0x304a68
00304a4a  ldr        r0, [sp, #0x4c]
00304a4c  ldr        r1, [sp, #0x38]
00304a4e  add        r0, fp
00304a50  ldrb       r0, [r1, r0]
00304a52  cmp        r0, #0xd
00304a54  bne        #0x304a68
00304a56  ldr.w      r0, [r2, #0xbc4]
00304a5a  cmp        r0, #2
00304a5c  beq        #0x304aec
00304a5e  cmp        r0, #1
00304a60  bne        #0x304a68
00304a62  ldr        r0, [sp, #0x70]
00304a64  lsls       r0, r0, #0x1f
00304a66  bne        #0x304aec
00304a68  cmp.w      r8, #1
00304a6c  blt.w      #0x304c04
00304a70  mov        r0, r7
00304a72  mov        r4, r8
00304a74  ldr.w      r1, [r2, #0xbe0]
00304a78  subs       r4, #1
00304a7a  mla        r1, r1, ip, lr
00304a7e  str.w      r1, [r2, #0xbe0]
00304a82  asr.w      r1, r1, #0x10
00304a86  str        r1, [r0], #4
00304a8a  bne        #0x304a74
00304a8c  b          #0x304aec
00304a8e  nop        
00304a90  mov        r3, sb
00304a92  b          #0x304c86
00304a94  cmp.w      r8, #1
00304a98  blt        #0x304ab8
00304a9a  mov        r0, r7
00304a9c  mov        r4, r8
00304a9e  nop        
00304aa0  ldr.w      r1, [r2, #0xbe0]
00304aa4  subs       r4, #1
00304aa6  mla        r1, r1, ip, lr
00304aaa  str.w      r1, [r2, #0xbe0]
00304aae  asr.w      r1, r1, #0x10
00304ab2  str        r1, [r0], #4
00304ab6  bne        #0x304aa0
00304ab8  ldr        r0, [sp, #0x54]
00304aba  cbz        r0, #0x304aec
00304abc  ldr        r0, [sp, #0x4c]
00304abe  ldr        r1, [sp, #0x2c]
00304ac0  add        r0, fp
00304ac2  ldrb       r0, [r1, r0]
00304ac4  cmp        r0, #0xd
00304ac6  bne        #0x304aec
00304ac8  cmp.w      r8, #1
00304acc  blt.w      #0x304c04
00304ad0  ldr        r0, [sp, #0x14]
00304ad2  mov        r4, r7
00304ad4  mov        r5, r8
00304ad6  mov        r1, r0
00304ad8  ldr        r0, [r0]
00304ada  ldr        r1, [r1, #4]
00304adc  subs       r0, r7, r0
00304ade  add        r0, r1
00304ae0  ldr        r1, [r4], #4
00304ae4  subs       r5, #1
00304ae6  str        r1, [r0], #4
00304aea  bne        #0x304ae0
00304aec  cmp.w      r8, #1
00304af0  blt.w      #0x304c04
00304af4  ldr        r0, [sp, #0x4c]
00304af6  ldrd       r4, r1, [sp, #0x3c]
00304afa  movs       r7, #0
00304afc  add.w      r1, r4, r1, lsl #4
00304b00  add        r0, fp
00304b02  mov        r4, r8
00304b04  ldrsh.w    r6, [r1, r0, lsl #1]
00304b08  ldr        r0, [sp, #0x6c]
00304b0a  nop        
00304b0c  ldr        r1, [r0], #4
00304b10  subs       r4, #1
00304b12  mul        r1, r1, r1
00304b16  add.w      r7, r7, r1, lsr #8
00304b1a  bne        #0x304b0c
00304b1c  cmp        r7, #0
00304b1e  beq        #0x304c0a
00304b20  movs       r4, #0
00304b22  mov        r0, r7
00304b24  movs       r1, #0x11
00304b26  mov        r3, r6
00304b28  mov.w      sb, #0xc000000
00304b2c  cmp.w      r4, r7, lsr #16
00304b30  it         eq
00304b32  lsleq      r0, r0, #0x10
00304b34  it         ne
00304b36  movne      r1, #1
00304b38  cmp.w      r4, r0, lsr #24
00304b3c  itt        eq
00304b3e  addeq      r1, #8
00304b40  lsleq      r0, r0, #8
00304b42  cmp.w      r4, r0, lsr #28
00304b46  itt        eq
00304b48  addeq      r1, #4
00304b4a  lsleq      r0, r0, #4
00304b4c  cmp.w      r4, r0, lsr #30
00304b50  itt        eq
00304b52  addeq      r1, #2
00304b54  lsleq      r0, r0, #2
00304b56  add.w      r0, r1, r0, asr #31
00304b5a  subs       r0, #2
00304b5c  bic        r0, r0, #1
00304b60  lsl.w      fp, r7, r0
00304b64  str        r0, [sp, #0x44]
00304b66  asr.w      r5, fp, #0x1f
00304b6a  subs.w     r1, r4, fp, lsl #30
00304b6e  lsl.w      r0, r5, #0x1e
00304b72  lsr.w      r1, r1, #0x1e
00304b76  orr.w      r0, r0, fp, lsr #2
00304b7a  sbc.w      r0, r4, r0
00304b7e  orr.w      r0, r1, r0, lsl #2
00304b82  adr        r1, #0x1ac
00304b84  add.w      r0, r0, #0x60000000
00304b88  bic        r7, r0, #3
00304b8c  and        r0, r6, #3
00304b90  ldr.w      r0, [r1, r0, lsl #2]
00304b94  str        r0, [sp, #0x48]
00304b96  movs       r0, #4
00304b98  smmul      r1, r7, r7
00304b9c  subs       r0, #1
00304b9e  umull      r6, r4, r1, fp
00304ba2  mla        r1, r1, r5, r4
00304ba6  sub.w      r1, sb, r1, lsl #2
00304baa  smmul      r1, r1, r7
00304bae  lsl.w      r7, r1, #5
00304bb2  bne        #0x304b98
00304bb4  mvn        r0, #0xc0000000
00304bb8  asrs       r6, r3, #2
00304bba  cmp        r7, r0
00304bbc  it         hs
00304bbe  movhs      r7, r0
00304bc0  ldr        r0, [sp, #0x44]
00304bc2  cmp        r7, #0
00304bc4  add.w      r0, r0, r0, lsr #31
00304bc8  asr.w      r4, r0, #1
00304bcc  beq        #0x304c10
00304bce  movs       r5, #0
00304bd0  mov        r0, r7
00304bd2  movs       r1, #0x11
00304bd4  cmp.w      r5, r7, lsr #16
00304bd8  it         eq
00304bda  lsleq      r0, r0, #0x10
00304bdc  it         ne
00304bde  movne      r1, #1
00304be0  cmp.w      r5, r0, lsr #24
00304be4  itt        eq
00304be6  addeq      r1, #8
00304be8  lsleq      r0, r0, #8
00304bea  cmp.w      r5, r0, lsr #28
00304bee  itt        eq
00304bf0  addeq      r1, #4
00304bf2  lsleq      r0, r0, #4
00304bf4  cmp.w      r5, r0, lsr #30
00304bf8  itt        eq
00304bfa  addeq      r1, #2
00304bfc  lsleq      r0, r0, #2
00304bfe  add.w      r0, r1, r0, asr #31
00304c02  b          #0x304c12
00304c04  movs       r6, #0
00304c06  mov        r3, sb
00304c08  b          #0x304c78
00304c0a  mov        r3, sb
00304c0c  movs       r6, #0
00304c0e  b          #0x304c78
00304c10  movs       r0, #0x20
00304c12  subs       r1, r0, #1
00304c14  ldr        r5, [sp, #0x48]
00304c16  ldr        r3, [sp, #0x34]
00304c18  lsl.w      r1, r7, r1
00304c1c  smmul      r7, r1, r5
00304c20  adds       r1, r6, r4
00304c22  subs       r1, #8
00304c24  subs       r4, r1, r0
00304c26  cmp.w      r4, #-1
00304c2a  ble        #0x304c52
00304c2c  cmp        r4, #0x10
00304c2e  it         ge
00304c30  movge      r4, #0x10
00304c32  ldr        r5, [sp, #0x6c]
00304c34  movs       r6, #0
00304c36  mov        r0, r8
00304c38  ldr        r1, [r5]
00304c3a  lsls       r1, r4
00304c3c  smmul      r1, r1, r7
00304c40  str        r1, [r5], #4
00304c44  cmp        r1, #0
00304c46  bpl        #0x304c4a
00304c48  rsbs       r1, r1, #0
00304c4a  orrs       r6, r1
00304c4c  subs       r0, #1
00304c4e  bne        #0x304c38
00304c50  b          #0x304c78
00304c52  rsbs       r4, r4, #0
00304c54  movs       r6, #0
00304c56  mov        r0, r8
00304c58  cmp        r4, #0x1f
00304c5a  it         ge
00304c5c  movge      r4, #0x1f
00304c5e  ldr        r5, [sp, #0x6c]
00304c60  ldr        r1, [r5]
00304c62  smmul      r1, r1, r7
00304c66  asrs       r1, r4
00304c68  str        r1, [r5], #4
00304c6c  cmp        r1, #0
00304c6e  bpl        #0x304c72
00304c70  rsbs       r1, r1, #0
00304c72  orrs       r6, r1
00304c74  subs       r0, #1
00304c76  bne        #0x304c60
00304c78  ldr        r0, [sp, #0x68]
00304c7a  ldr        r5, [sp, #0x50]
00304c7c  ldr        r7, [sp, #0x6c]
00304c7e  ldr        r1, [sp, #0x5c]
00304c80  ldr        r4, [sp, #0x64]
00304c82  orrs       r0, r6
00304c84  str        r0, [sp, #0x68]
00304c86  ldr        r0, [sp, #0x74]
00304c88  uxth       r6, r4
00304c8a  add.w      r7, r7, r8, lsl #2
00304c8e  adds       r0, #1
00304c90  cmp        r0, #8
00304c92  beq        #0x304c9c
00304c94  ldr        r4, [sp, #0x70]
00304c96  lsrs       r4, r4, #1
00304c98  b          #0x304ca6
00304c9a  nop        
00304c9c  ldr        r0, [sp, #0x60]
00304c9e  ldrb       r4, [r0], #1
00304ca2  str        r0, [sp, #0x60]
00304ca4  movs       r0, #0
00304ca6  mov        sb, r3
00304ca8  cmp        sl, r3
00304caa  mov        fp, sl
00304cac  bne.w      #0x304a24
00304cb0  ldr        r0, [sp, #0x24]
00304cb2  ldr        r3, [sp, #0x30]
00304cb4  add.w      r7, r7, r0, lsl #2
00304cb8  ldr        r0, [sp, #0x28]
00304cba  adds       r3, #1
00304cbc  ldrb       r0, [r0]
00304cbe  cmp        r3, r0
00304cc0  blo.w      #0x304a00
00304cc4  ldr        r3, [sp, #0x10]
00304cc6  b          #0x304cca
00304cc8  ldr        r1, [sp, #0x5c]
00304cca  ldr        r0, [sp, #8]
00304ccc  adds       r3, #1
00304cce  add        r1, sb
00304cd0  cmp        r3, r0
00304cd2  blo.w      #0x3049bc
00304cd6  ldr        r3, [sp, #0x68]
00304cd8  cbz        r3, #0x304d12
00304cda  movs       r0, #0
00304cdc  movs       r1, #0x11
00304cde  cmp.w      r0, r3, lsr #16
00304ce2  it         eq
00304ce4  lsleq      r3, r3, #0x10
00304ce6  it         ne
00304ce8  movne      r1, #1
00304cea  cmp.w      r0, r3, lsr #24
00304cee  itt        eq
00304cf0  addeq      r1, #8
00304cf2  lsleq      r3, r3, #8
00304cf4  cmp.w      r0, r3, lsr #28
00304cf8  itt        eq
00304cfa  addeq      r1, #4
00304cfc  lsleq      r3, r3, #4
00304cfe  cmp.w      r0, r3, lsr #30
00304d02  itt        eq
00304d04  addeq      r1, #2
00304d06  lsleq      r3, r3, #2
00304d08  add.w      r0, r1, r3, asr #31
00304d0c  b          #0x304d14
00304d0e  movs       r0, #0x20
00304d10  b          #0x304d16
00304d12  movs       r0, #0x20
00304d14  ldr        r4, [sp, #0x58]
00304d16  add.w      r1, r2, #0x1040
00304d1a  ldr.w      r2, [r1, r4, lsl #2]
00304d1e  cmp        r2, r0
00304d20  itt        ge
00304d22  subge      r0, #1
00304d24  strge.w    r0, [r1, r4, lsl #2]
00304d28  movs       r0, #0
00304d2a  add        sp, #0x78
00304d2c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304d30  movs       r0, r0
00304d32  ands       r0, r0
00304d34  strh       r4, [sb, #-0x1b]
00304d38  ldrb       r2, [r3, #6]
00304d3a  ldrh       r2, [r0, r2]
00304d3c  ldrb       r5, [r4, #0x19]
00304d3e  ldr        r2, [r4, #0x38]
00304d40  and        r3, r2, #0xff
00304d44  orr.w      r2, r3, r3, lsl #8
00304d48  orr.w      r2, r2, r2, lsl #16
00304d4c  b.w        #0x304d54
00304d50  mov.w      r2, #0
00304d54  cmp        r1, #4
00304d56  blo.w      #0x304d7e
00304d5a  ands       ip, r0, #3
00304d5e  beq.w      #0x30487a
00304d62  rsb.w      ip, ip, #4
00304d66  cmp.w      ip, #2
00304d6a  it         ne
00304d6c  strbne     r2, [r0], #1
00304d70  it         ge
00304d72  strhge     r2, [r0], #2
00304d76  sub.w      r1, r1, ip
00304d7a  b.w        #0x30487a
00304d7e  lsls.w     ip, r1, #0x1f
00304d82  itt        hs
00304d84  strbhs     r2, [r0], #1
00304d88  strbhs     r2, [r0], #1
00304d8c  it         mi
00304d8e  strbmi     r2, [r0], #1
00304d92  bx         lr
00304d94  movw       ip, #0xb7b3
00304d98  movt       ip, #0x1b02
00304d9c  bx         ip
00304d9e  movw       ip, #0xa05f
00304da2  movt       ip, #0x1b02
00304da6  bx         ip
00304da8  movw       ip, #0xb20b
00304dac  movt       ip, #0x1b00
00304db0  bx         ip
00304db2  movw       ip, #0xa029
00304db6  movt       ip, #0x1b02
00304dba  bx         ip
00304dbc  movw       ip, #0xbc65
00304dc0  movt       ip, #0x1b02
00304dc4  bx         ip
00304dc6  movw       ip, #0xb6c5
00304dca  movt       ip, #0x1b02
00304dce  bx         ip
00304dd0  movw       ip, #0xb45d
00304dd4  movt       ip, #0x1b02
00304dd8  bx         ip
00304dda  movw       ip, #0xb1f1
00304dde  movt       ip, #0x1b00
00304de2  bx         ip
00304de4  adds       r1, #0x32
00304de6  ldr        r5, [r6, r0]
00304de8  movs       r0, r0
00304dea  movs       r0, r0
00304dec  tst.w      r4, #0x1fe0000
00304df0  movs       r1, r0
00304df2  movs       r0, r0
