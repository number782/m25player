; ADMP3.AL  code seg file=0x1000..0x1f50 runtime=0x303e00..0x304d50 mode=arm32 insns=1502 skipped=0
00303e00  push       {r4, r5, r6, lr}
00303e02  mov        r4, r0
00303e04  movs       r0, #0
00303e06  add.w      r5, r1, #0x1c
00303e0a  mov        r6, r1
00303e0c  movs       r1, #0xb
00303e0e  strd       r0, r0, [r4, #0x1c]
00303e12  mov        r0, r5
00303e14  bl         #0x304d00
00303e18  mov        r0, r5
00303e1a  movs       r1, #1
00303e1c  bl         #0x304d0a
00303e20  cbnz       r0, #0x303e2a
00303e22  ldr        r0, [r4, #0x1c]
00303e24  orr        r0, r0, #0x4000
00303e28  str        r0, [r4, #0x1c]
00303e2a  mov        r0, r5
00303e2c  movs       r1, #1
00303e2e  bl         #0x304d0a
00303e32  ldr        r1, [r4, #0x1c]
00303e34  cbz        r0, #0x303e40
00303e36  lsls       r0, r1, #0x11
00303e38  bpl        #0x303e46
00303e3a  movw       r0, #0x101
00303e3e  b          #0x303eb8
00303e40  orr        r0, r1, #0x1000
00303e44  str        r0, [r4, #0x1c]
00303e46  mov        r0, r5
00303e48  movs       r1, #2
00303e4a  bl         #0x304d0a
00303e4e  rsb.w      r1, r0, #4
00303e52  cmp        r0, #0
00303e54  str        r1, [r4]
00303e56  beq        #0x303e7c
00303e58  mov        r0, r5
00303e5a  movs       r1, #1
00303e5c  bl         #0x304d0a
00303e60  cbnz       r0, #0x303e6a
00303e62  ldr        r0, [r4, #0x1c]
00303e64  orr        r0, r0, #0x10
00303e68  str        r0, [r4, #0x1c]
00303e6a  mov        r0, r5
00303e6c  movs       r1, #4
00303e6e  bl         #0x304d0a
00303e72  cmp        r0, #0xf
00303e74  bne        #0x303e82
00303e76  movw       r0, #0x103
00303e7a  b          #0x303eb8
00303e7c  mov.w      r0, #0x102
00303e80  b          #0x303eb8
00303e82  ldr        r2, [r4, #0x1c]
00303e84  ldr        r1, [r4]
00303e86  movs       r3, #3
00303e88  lsls       r2, r2, #0x13
00303e8a  add.w      r3, r3, r1, lsr #1
00303e8e  movw       r2, #0x3e48
00303e92  it         pl
00303e94  subpl      r3, r1, #1
00303e96  rsb        r1, r3, r3, lsl #4
00303e9a  movt       r2, #0x13
00303e9e  add.w      r1, r2, r1, lsl #2
00303ea2  ldr.w      r0, [r1, r0, lsl #2]
00303ea6  movs       r1, #2
00303ea8  str        r0, [r4, #0x10]
00303eaa  mov        r0, r5
00303eac  bl         #0x304d0a
00303eb0  cmp        r0, #3
00303eb2  bne        #0x303ec0
00303eb4  mov.w      r0, #0x104
00303eb8  str        r0, [r6, #0x3c]
00303eba  mov.w      r0, #-1
00303ebe  pop        {r4, r5, r6, pc}
00303ec0  adr        r1, #0x98
00303ec2  ldr.w      r0, [r1, r0, lsl #2]
00303ec6  str        r0, [r4, #0x14]
00303ec8  ldr        r1, [r4, #0x1c]
00303eca  lsls       r2, r1, #0x13
00303ecc  itttt      mi
00303ece  lsrmi      r2, r0, #1
00303ed0  strmi      r2, [r4, #0x14]
00303ed2  lslsmi.w   r1, r1, #0x11
00303ed6  lsrmi      r0, r0, #2
00303ed8  it         mi
00303eda  strmi      r0, [r4, #0x14]
00303edc  mov        r0, r5
00303ede  movs       r1, #1
00303ee0  bl         #0x304d0a
00303ee4  cbz        r0, #0x303eee
00303ee6  ldr        r0, [r4, #0x1c]
00303ee8  orr        r0, r0, #0x80
00303eec  str        r0, [r4, #0x1c]
00303eee  mov        r0, r5
00303ef0  movs       r1, #1
00303ef2  bl         #0x304d0a
00303ef6  cbz        r0, #0x303f00
00303ef8  ldr        r0, [r4, #0x20]
00303efa  orr        r0, r0, #0x100
00303efe  str        r0, [r4, #0x20]
00303f00  mov        r0, r5
00303f02  movs       r1, #2
00303f04  bl         #0x304d0a
00303f08  rsb.w      r0, r0, #3
00303f0c  movs       r1, #2
00303f0e  str        r0, [r4, #4]
00303f10  mov        r0, r5
00303f12  bl         #0x304d0a
00303f16  str        r0, [r4, #8]
00303f18  mov        r0, r5
00303f1a  movs       r1, #1
00303f1c  bl         #0x304d0a
00303f20  cbz        r0, #0x303f2a
00303f22  ldr        r0, [r4, #0x1c]
00303f24  orr        r0, r0, #0x20
00303f28  str        r0, [r4, #0x1c]
00303f2a  mov        r0, r5
00303f2c  movs       r1, #1
00303f2e  bl         #0x304d0a
00303f32  cbz        r0, #0x303f3c
00303f34  ldr        r0, [r4, #0x1c]
00303f36  orr        r0, r0, #0x40
00303f3a  str        r0, [r4, #0x1c]
00303f3c  mov        r0, r5
00303f3e  movs       r1, #2
00303f40  bl         #0x304d0a
00303f44  str        r0, [r4, #0xc]
00303f46  ldrb       r0, [r4, #0x1c]
00303f48  lsls       r0, r0, #0x1b
00303f4a  bpl        #0x303f56
00303f4c  mov        r0, r5
00303f4e  movs       r1, #0x10
00303f50  bl         #0x304d0a
00303f54  strh       r0, [r4, #0x1a]
00303f56  movs       r0, #0
00303f58  pop        {r4, r5, r6, pc}
00303f5a  nop        
00303f5c  add        r4, sp, #0x110
00303f5e  movs       r0, r0
00303f60  cbnz       r0, #0x303fc4
00303f62  movs       r0, r0
00303f64  ldrb       r0, [r0, #0x14]
00303f66  movs       r0, r0
00303f68  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303f6c  sub        sp, #0x7c
00303f6e  mov        r5, r1
00303f70  mov        r4, r0
00303f72  ldr        r1, [r1]
00303f74  ldr        r0, [r5, #0x1c]
00303f76  mov        r6, r4
00303f78  cmp        r1, #3
00303f7a  ubfx       fp, r0, #7, #1
00303f7e  ldr        r7, [r6, #0x1c]!
00303f82  ldr.w      r8, [r6, #4]
00303f86  bne        #0x303f96
00303f88  mov.w      sb, #0x48
00303f8c  lsls       r0, r0, #0x13
00303f8e  it         pl
00303f90  movpl.w    sb, #0x90
00303f94  b          #0x303f9a
00303f96  mov.w      sb, #0x90
00303f9a  mov        r0, r4
00303f9c  bl         #0x304d14
00303fa0  cbz        r0, #0x303fa8
00303fa2  strd       r7, r8, [r6]
00303fa6  b          #0x304060
00303fa8  strd       r7, r8, [sp, #4]
00303fac  eor        r0, fp, #1
00303fb0  mov.w      sl, #0
00303fb4  add.w      r8, sp, #0x3c
00303fb8  add        r7, sp, #0x10
00303fba  str        r0, [sp, #0xc]
00303fbc  mov        r0, r8
00303fbe  mov        r1, r4
00303fc0  movs       r2, #0x40
00303fc2  movs       r3, #0
00303fc4  bl         #0x304c5a
00303fc8  mov        r0, r7
00303fca  mov        r1, r5
00303fcc  movs       r2, #0x2c
00303fce  movs       r3, #0
00303fd0  bl         #0x304c5a
00303fd4  mov        r0, r7
00303fd6  mov        r1, r8
00303fd8  bl         #0x303e00
00303fdc  cbnz       r0, #0x304034
00303fde  ldr        r0, [r5]
00303fe0  ldr        r1, [sp, #0x10]
00303fe2  cmp        r1, r0
00303fe4  bne        #0x304034
00303fe6  ldr        r0, [r5, #0x14]
00303fe8  ldr        r1, [sp, #0x24]
00303fea  cmp        r1, r0
00303fec  bne        #0x304034
00303fee  mov        r0, r6
00303ff0  bl         #0x304d1e
00303ff4  ldr        r1, [r5]
00303ff6  ldr        r3, [sp, #0xc]
00303ff8  movs       r2, #4
00303ffa  ldr.w      ip, [r5, #0x14]
00303ffe  cmp        r1, #1
00304000  it         eq
00304002  subeq.w    r3, r2, fp, lsl #2
00304006  ldr        r2, [r4, #0x14]
00304008  cmp        r1, #1
0030400a  mov        r1, sb
0030400c  sub.w      r0, r0, r2
00304010  it         eq
00304012  moveq      r1, #0x30
00304014  add        r0, r3
00304016  mul        r0, ip, r0
0030401a  udiv       r0, r0, r1
0030401e  movw       r1, #0x4dd3
00304022  movt       r1, #0x1062
00304026  cmp.w      r0, #0x1f40
0030402a  umull      r1, r2, r0, r1
0030402e  lsr.w      sl, r2, #6
00304032  bhs        #0x304046
00304034  mov        r0, r6
00304036  movs       r1, #8
00304038  bl         #0x304d00
0030403c  mov        r0, r4
0030403e  bl         #0x304d14
00304042  cmp        r0, #0
00304044  beq        #0x303fbc
00304046  ldr        r0, [sp, #4]
00304048  cmp.w      sl, #8
0030404c  str        r0, [r6]
0030404e  ldr        r0, [sp, #8]
00304050  str        r0, [r6, #4]
00304052  blo        #0x304060
00304054  cmp.w      sl, #0x280
00304058  bls        #0x304070
0030405a  ldr        r0, [r5]
0030405c  cmp        r0, #3
0030405e  bne        #0x304070
00304060  movw       r0, #0x101
00304064  str        r0, [r4, #0x3c]
00304066  mov.w      r0, #-1
0030406a  add        sp, #0x7c
0030406c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304070  mov.w      r0, #0x3e8
00304074  mul        r0, sl, r0
00304078  str        r0, [r4, #0x10]
0030407a  movs       r0, #0
0030407c  b          #0x30406a
0030407e  push.w     {r4, r5, r6, r7, r8, lr}
00304082  mov        r4, r1
00304084  ldr        r1, [r1, #0x18]
00304086  cbz        r1, #0x3040a8
00304088  ldrd       r7, r2, [r4, #4]
0030408c  mov        r5, r0
0030408e  ldr        r0, [r4, #0xc]
00304090  cbz        r2, #0x3040b8
00304092  cbnz       r0, #0x304096
00304094  ldr        r1, [r4, #0x14]
00304096  subs       r0, r7, r1
00304098  cmp        r2, r0
0030409a  bls        #0x3040ae
0030409c  movs       r1, #1
0030409e  subs       r0, r2, r0
003040a0  str        r1, [r4, #0x3c]
003040a2  str        r7, [r4, #0x18]
003040a4  str        r0, [r4, #8]
003040a6  b          #0x3041b8
003040a8  movs       r0, #2
003040aa  str        r0, [r4, #0x3c]
003040ac  b          #0x3041b8
003040ae  movs       r0, #1
003040b0  movs       r3, #0
003040b2  add        r1, r2
003040b4  strd       r3, r0, [r4, #8]
003040b8  movw       r8, #0xc401
003040bc  add.w      r6, r4, #0x1c
003040c0  movt       r8, #9
003040c4  b          #0x304158
003040c6  nop        
003040c8  ldr        r1, [r5, #0x10]
003040ca  cbz        r1, #0x3040d0
003040cc  ldr        r0, [r5, #0x1c]
003040ce  b          #0x3040fa
003040d0  ldr        r1, [r4, #0x10]
003040d2  cbz        r1, #0x3040e2
003040d4  ldr        r0, [r4, #0xc]
003040d6  cbz        r0, #0x3040e2
003040d8  cmp        r1, r8
003040da  blo        #0x3040f0
003040dc  ldr        r0, [r5]
003040de  cmp        r0, #3
003040e0  bne        #0x3040f0
003040e2  mov        r0, r4
003040e4  mov        r1, r5
003040e6  bl         #0x303f68
003040ea  adds       r0, #1
003040ec  beq        #0x3041b8
003040ee  ldr        r1, [r4, #0x10]
003040f0  str        r1, [r5, #0x10]
003040f2  ldr        r0, [r5, #0x1c]
003040f4  orr        r0, r0, #0x400
003040f8  str        r0, [r5, #0x1c]
003040fa  ubfx       r2, r0, #7, #1
003040fe  ldr        r3, [r5]
00304100  cmp        r3, #3
00304102  beq        #0x30411c
00304104  cmp        r3, #1
00304106  bne        #0x304128
00304108  add.w      r1, r1, r1, lsl #1
0030410c  ldr        r3, [r5, #0x14]
0030410e  lsls       r1, r1, #2
00304110  udiv       r1, r1, r3
00304114  add        r1, r2
00304116  lsls       r2, r1, #2
00304118  b          #0x304134
0030411a  nop        
0030411c  lsls       r3, r0, #0x13
0030411e  mov.w      r3, #0x48
00304122  it         pl
00304124  movpl      r3, #0x90
00304126  b          #0x30412a
00304128  movs       r3, #0x90
0030412a  muls       r1, r3, r1
0030412c  ldr        r3, [r5, #0x14]
0030412e  udiv       r1, r1, r3
00304132  add        r2, r1
00304134  ldr        r1, [r4, #0x14]
00304136  subs       r3, r7, r1
00304138  cmp        r2, r3
0030413a  bhi        #0x3041a4
0030413c  add        r2, r1
0030413e  str        r2, [r4, #0x18]
00304140  ldr        r3, [r4, #0xc]
00304142  cmp        r3, #0
00304144  bne        #0x3041d6
00304146  ldrb       r3, [r2]
00304148  cmp        r3, #0xff
0030414a  bne        #0x304152
0030414c  ldrb       r2, [r2, #1]
0030414e  cmp        r2, #0xdf
00304150  bhi        #0x3041d2
00304152  adds       r1, #1
00304154  movs       r0, #0
00304156  str        r1, [r4, #0x18]
00304158  cbz        r0, #0x304170
0030415a  subs       r0, r7, r1
0030415c  cmp.w      r0, #-1
00304160  ble        #0x3041a4
00304162  ldrb       r0, [r1]
00304164  cmp        r0, #0xff
00304166  bne        #0x3041ac
00304168  ldrb       r0, [r1, #1]
0030416a  cmp        r0, #0xdf
0030416c  bhi        #0x304188
0030416e  b          #0x3041ac
00304170  mov        r0, r6
00304172  bl         #0x304d28
00304176  mov        r0, r4
00304178  bl         #0x304d14
0030417c  adds       r0, #1
0030417e  beq        #0x3041c4
00304180  mov        r0, r6
00304182  bl         #0x304d1e
00304186  mov        r1, r0
00304188  adds       r0, r1, #1
0030418a  strd       r1, r0, [r4, #0x14]
0030418e  mov        r0, r6
00304190  bl         #0x304d28
00304194  mov        r0, r5
00304196  mov        r1, r4
00304198  bl         #0x303e00
0030419c  adds       r0, #1
0030419e  bne.w      #0x3040c8
003041a2  b          #0x3041b8
003041a4  movs       r0, #1
003041a6  str        r0, [r4, #0x3c]
003041a8  str        r1, [r4, #0x18]
003041aa  b          #0x3041b8
003041ac  movw       r0, #0x101
003041b0  str        r0, [r4, #0x3c]
003041b2  adds       r0, r1, #1
003041b4  strd       r1, r0, [r4, #0x14]
003041b8  movs       r0, #0
003041ba  str        r0, [r4, #0xc]
003041bc  mov.w      r0, #-1
003041c0  pop.w      {r4, r5, r6, r7, r8, pc}
003041c4  ldr        r0, [r4, #0x18]
003041c6  subs       r0, r7, r0
003041c8  cmp        r0, #0
003041ca  blt        #0x3041ce
003041cc  str        r7, [r4, #0x18]
003041ce  movs       r0, #1
003041d0  b          #0x3040aa
003041d2  movs       r1, #1
003041d4  str        r1, [r4, #0xc]
003041d6  orr        r0, r0, #8
003041da  str        r0, [r5, #0x1c]
003041dc  movs       r0, #0
003041de  pop.w      {r4, r5, r6, r7, r8, pc}
003041e2  nop        
003041e4  push       {r4, r5, r6, lr}
003041e6  sub        sp, #8
003041e8  mov        r6, r0
003041ea  ldr        r0, [r2, #0x38]
003041ec  mov        r4, r2
003041ee  mov        r5, r1
003041f0  str        r0, [r1, #0x2c]
003041f2  ldr        r0, [r1, #0x1c]
003041f4  lsls       r1, r0, #0x1c
003041f6  bmi        #0x304206
003041f8  mov        r0, r5
003041fa  mov        r1, r4
003041fc  bl         #0x30407e
00304200  adds       r0, #1
00304202  beq        #0x304256
00304204  ldr        r0, [r5, #0x1c]
00304206  bic        r0, r0, #8
0030420a  adr        r1, #0x58
0030420c  mov        r2, r5
0030420e  str        r0, [r5, #0x1c]
00304210  ldr        r0, [r5]
00304212  add.w      r0, r1, r0, lsl #2
00304216  mov        r1, r4
00304218  ldr        r3, [r0, #-0x4]
0030421c  mov        r0, r6
0030421e  blx        r3
00304220  adds       r0, #1
00304222  beq        #0x30424c
00304224  ldr        r0, [r5]
00304226  cmp        r0, #3
00304228  beq        #0x304248
0030422a  mov        r5, sp
0030422c  ldr        r1, [r4, #0x18]
0030422e  mov        r0, r5
00304230  bl         #0x304d28
00304234  ldr        r0, [r4, #0x1c]!
00304238  ldr        r1, [r4, #4]
0030423a  strd       r0, r1, [r4, #8]
0030423e  mov        r0, r4
00304240  mov        r1, r5
00304242  bl         #0x304d32
00304246  str        r0, [r4, #0x10]
00304248  movs       r0, #0
0030424a  b          #0x30425e
0030424c  ldrb.w     r0, [r4, #0x3d]
00304250  cbnz       r0, #0x304256
00304252  ldr        r0, [r4, #0x14]
00304254  str        r0, [r4, #0x18]
00304256  movs       r0, #0
00304258  str        r0, [r4, #0x2c]
0030425a  mov.w      r0, #-1
0030425e  add        sp, #8
00304260  pop        {r4, r5, r6, pc}
00304262  nop        
00304264  adr        r0, #0x1e4
00304266  subs       r0, r0, r4
00304268  adr        r3, #0x74
0030426a  subs       r0, r0, r4
0030426c  ldm        r1, {r0, r1, r3, r6, r7}
0030426e  subs       r0, r0, r4
00304270  movs       r1, #0
00304272  strb       r1, [r0, #4]
00304274  movw       r1, #0x3132
00304278  movt       r1, #0x5835
0030427c  str        r1, [r0]
0030427e  bx         lr
00304280  push       {r4, r5, r7, lr}
00304282  sub        sp, #8
00304284  ldrd       r5, r4, [r0]
00304288  mov        r0, sp
0030428a  movs       r1, #0
0030428c  movs       r2, #0
0030428e  movs       r3, #0x43
00304290  bl         #0x304c44
00304294  add        r0, sp, #4
00304296  movs       r1, #0
00304298  movs       r2, #0
0030429a  movs       r3, #0x51
0030429c  bl         #0x304c44
003042a0  ldr        r1, [sp, #4]
003042a2  cmp        r1, #5
003042a4  bhi.w      #0x30432e
003042a8  tbb        [pc, r1]
003042ac  lsrs       r3, r0, #0x18
003042ae  asrs       r6, r2
003042b0  movs       r5, #0x41
003042b2  cmp        r5, #5
003042b4  bhi        #0x30432a
003042b6  movs       r0, #0
003042b8  tbb        [pc, r5]
003042bc  movs       r5, #0x39
003042be  adds       r7, #0x39
003042c0  lsls       r1, r7, #0xc
003042c2  subs.w     r0, r4, #0x10
003042c6  b          #0x3042ee
003042c8  cmp        r5, #5
003042ca  bhi        #0x30432a
003042cc  movs       r0, #0
003042ce  tbb        [pc, r5]
003042d2  subs       r6, r5, r0
003042d4  cmp        r4, #0x2c
003042d6  movs       r0, #0x2e
003042d8  cmp        r5, #5
003042da  bhi        #0x30432a
003042dc  movs       r0, #0
003042de  tbb        [pc, r5]
003042e2  asrs       r6, r4, #8
003042e4  movs       r4, #0x26
003042e6  lsls       r6, r4, #0xc
003042e8  orr        r0, r4, #1
003042ec  subs       r0, #9
003042ee  it         ne
003042f0  movne.w    r0, #-1
003042f4  b          #0x30432e
003042f6  cmp        r5, #5
003042f8  bhi        #0x30432a
003042fa  movs       r0, #0
003042fc  tbb        [pc, r5]
00304300  lsls       r7, r2, #0xc
00304302  asrs       r5, r2, #0x14
00304304  lsrs       r7, r2, #4
00304306  movs       r0, #0
00304308  cmp        r4, #1
0030430a  it         hi
0030430c  movhi.w    r0, #-1
00304310  b          #0x30432e
00304312  cmp        r4, #0x10
00304314  bhi        #0x30432a
00304316  movs       r0, #1
00304318  movw       r1, #0x300
0030431c  lsls       r0, r4
0030431e  movt       r1, #1
00304322  tst        r0, r1
00304324  beq        #0x30432a
00304326  movs       r0, #0
00304328  b          #0x30432e
0030432a  mov.w      r0, #-1
0030432e  add        sp, #8
00304330  pop        {r4, r5, r7, pc}
00304332  push.w     {r4, r5, r6, r7, r8, lr}
00304336  movw       r7, #0x5104
0030433a  ubfx       r4, r0, #0xa, #2
0030433e  ubfx       r6, r0, #0x13, #2
00304342  movt       r7, #0x13
00304346  eor        ip, r6, #3
0030434a  cmp        r6, #0
0030434c  ldrh.w     r7, [r7, r4, lsl #1]
00304350  it         eq
00304352  moveq.w    ip, #2
00304356  cmp        r1, #0
00304358  lsr.w      lr, r7, ip
0030435c  beq        #0x30436a
0030435e  cmp.w      lr, #0
00304362  beq        #0x3043b8
00304364  ldr        r5, [r1, #0xc]
00304366  cmp        lr, r5
00304368  bne        #0x3043b8
0030436a  ubfx       r5, r0, #0x11, #2
0030436e  cbz        r5, #0x3043b8
00304370  clz        r6, ip
00304374  movw       r8, #0x510a
00304378  rsb.w      r5, r5, #4
0030437c  movs       r7, #0x5a
0030437e  cmp        r2, #0
00304380  lsr.w      r6, r6, #5
00304384  movt       r8, #0x13
00304388  smlabb     r6, r6, r7, r8
0030438c  sub.w      r8, r5, #1
00304390  rsb        r7, r8, r8, lsl #4
00304394  add.w      r6, r6, r7, lsl #1
00304398  ubfx       r7, r0, #0xc, #4
0030439c  ldrh.w     r6, [r6, r7, lsl #1]
003043a0  beq        #0x3043aa
003043a2  cbz        r3, #0x3043aa
003043a4  str        r6, [r2]
003043a6  str.w      lr, [r3]
003043aa  cbz        r1, #0x3043f4
003043ac  cmp        r5, #1
003043ae  str        r6, [r1, #0x48]
003043b0  bne        #0x3043be
003043b2  mov.w      r2, #0x180
003043b6  b          #0x3043d6
003043b8  movs       r0, #0
003043ba  pop.w      {r4, r5, r6, r7, r8, pc}
003043be  mov.w      r2, #0x480
003043c2  cmp.w      ip, #0
003043c6  mov.w      r3, #0x480
003043ca  it         ne
003043cc  movne.w    r2, #0x240
003043d0  cmp        r5, #3
003043d2  it         ne
003043d4  movne      r2, r3
003043d6  str        r2, [r1, #0x18]
003043d8  add.w      r2, ip, ip, lsl #1
003043dc  add.w      r3, r8, r8, lsl #3
003043e0  add        r2, r4
003043e2  movw       r4, #0x51c0
003043e6  movt       r4, #0x13
003043ea  add.w      r3, r4, r3, lsl #2
003043ee  ldr.w      r2, [r3, r2, lsl #2]
003043f2  str        r2, [r1, #0x50]
003043f4  ubfx       r0, r0, #9, #1
003043f8  cmp        r5, #2
003043fa  beq        #0x304422
003043fc  cmp        r5, #3
003043fe  bne        #0x304436
00304400  movw       r1, #0x3280
00304404  cmp.w      ip, #0
00304408  it         ne
0030440a  movne.w    ip, #1
0030440e  movt       r1, #2
00304412  muls       r1, r6, r1
00304414  udiv       r1, r1, lr
00304418  lsr.w      r1, r1, ip
0030441c  add        r0, r1
0030441e  pop.w      {r4, r5, r6, r7, r8, pc}
00304422  movw       r1, #0x3280
00304426  movt       r1, #2
0030442a  muls       r1, r6, r1
0030442c  udiv       r1, r1, lr
00304430  add        r0, r1
00304432  pop.w      {r4, r5, r6, r7, r8, pc}
00304436  movw       r1, #0x2ee0
0030443a  muls       r1, r6, r1
0030443c  udiv       r1, r1, lr
00304440  add        r0, r1
00304442  lsls       r0, r0, #2
00304444  pop.w      {r4, r5, r6, r7, r8, pc}
00304448  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030444c  sub        sp, #4
0030444e  mov        r4, r0
00304450  ldr        r2, [r0, #0x20]
00304452  ldr        r0, [r0, #0x2c]
00304454  ldr        r1, [r4, #0x3c]
00304456  ldr.w      sb, [r4, #0x4c]
0030445a  cmp        r0, #0
0030445c  add.w      fp, r2, r1
00304460  beq        #0x30446a
00304462  movs       r6, #1
00304464  mov.w      r8, #0
00304468  b          #0x304520
0030446a  ldr        r0, [r4, #0x1c]
0030446c  movs       r6, #1
0030446e  mov.w      r8, #0
00304472  cmp        r0, #1
00304474  blt        #0x30447c
00304476  adds       r0, #5
00304478  cmp        r2, r0
0030447a  bge        #0x304520
0030447c  cmp        r2, #0
0030447e  blt.w      #0x304626
00304482  ldrd       r1, r0, [r4, #0x24]
00304486  subs       r3, r1, r0
00304488  and        r5, r3, #3
0030448c  movs       r3, #0
0030448e  add        r0, r5
00304490  bl         #0x304c5a
00304494  ldr        r0, [r4, #0x28]
00304496  ldr        r1, [r4, #0x6c]
00304498  add        r0, r5
0030449a  cmp        r1, #0
0030449c  str        r0, [r4, #0x24]
0030449e  beq        #0x3044ac
003044a0  ldrd       r0, r1, [r4, #0x1c]
003044a4  adds       r0, #0x48
003044a6  cmp        r1, r0
003044a8  bge        #0x304520
003044aa  b          #0x304626
003044ac  ldr        r2, [r4, #0x2c]
003044ae  ldr        r1, [r4, #0x20]
003044b0  mov.w      r5, #0x400
003044b4  cmp        r2, #0
003044b6  it         eq
003044b8  moveq.w    r5, #0x600
003044bc  cmp        r1, r5
003044be  bge        #0x304520
003044c0  ldr.w      r7, [sb]
003044c4  add        r0, r1
003044c6  movs       r1, #1
003044c8  mov.w      r2, #0x200
003044cc  mov        r3, sb
003044ce  blx        r7
003044d0  cmp        r0, #1
003044d2  blt        #0x30450a
003044d4  mov        r6, r0
003044d6  nop        
003044d8  cmp.w      r6, #0x200
003044dc  beq        #0x3044e6
003044de  ldr        r0, [r4, #0x2c]
003044e0  cmp        r0, #0
003044e2  beq.w      #0x30462e
003044e6  ldr        r0, [r4, #0x20]
003044e8  add        fp, r6
003044ea  add        r0, r6
003044ec  cmp        r0, r5
003044ee  str        r0, [r4, #0x20]
003044f0  bge        #0x304520
003044f2  ldr        r1, [r4, #0x24]
003044f4  ldr.w      r7, [sb]
003044f8  mov.w      r2, #0x200
003044fc  mov        r3, sb
003044fe  add        r0, r1
00304500  movs       r1, #1
00304502  blx        r7
00304504  mov        r6, r0
00304506  cmp        r0, #1
00304508  bge        #0x3044d8
0030450a  ldr        r1, [r4, #0x1c]
0030450c  movs       r0, #1
0030450e  cmp        r1, #0
00304510  beq.w      #0x304628
00304514  ldr        r2, [r4, #0x20]
00304516  adds       r1, #0x48
00304518  cmp        r2, r1
0030451a  blt.w      #0x304628
0030451e  movs       r6, #0
00304520  ldr        r5, [r4, #0x24]
00304522  movs       r7, #0
00304524  ldrb       r0, [r5]
00304526  cmp        r0, #0xff
00304528  bne        #0x3045d6
0030452a  ldrb       r1, [r5, #1]
0030452c  lsls       r1, r1, #0x10
0030452e  orr.w      r0, r1, r0, lsl #24
00304532  cmn.w      r0, #0x200000
00304536  blo        #0x3045d6
00304538  ldrb       r1, [r5, #2]
0030453a  ldrb       r2, [r5, #3]
0030453c  orr.w      sl, r0, r1, lsl #8
00304540  add.w      r0, sl, r2
00304544  adds       r1, r0, #1
00304546  beq        #0x3045d6
00304548  mov        r1, r4
0030454a  movs       r2, #0
0030454c  movs       r3, #0
0030454e  movs       r7, #0
00304550  bl         #0x304332
00304554  subs       r1, r0, #5
00304556  movw       r2, #0x5fa
0030455a  cmp        r1, r2
0030455c  bhi        #0x3045d6
0030455e  ldr        r2, [r4, #0x20]
00304560  add.w      r1, r0, #8
00304564  cmp        r1, r2
00304566  ble        #0x30459a
00304568  cmp        r6, #1
0030456a  blt        #0x304626
0030456c  ldr        r1, [r4, #0x2c]
0030456e  cmp        r1, #0
00304570  bne.w      #0x30447c
00304574  ldr        r1, [r4, #0x6c]
00304576  cmp        r1, #0
00304578  beq.w      #0x30447c
0030457c  ldr        r1, [r4, #0x24]
0030457e  ldrb       r2, [r5]
00304580  strb       r2, [r1, r0]
00304582  ldr        r1, [r4, #0x24]
00304584  ldrb       r2, [r5, #1]
00304586  add        r1, r0
00304588  strb       r2, [r1, #1]
0030458a  ldr        r1, [r4, #0x24]
0030458c  ldrb       r2, [r5, #2]
0030458e  add        r1, r0
00304590  strb       r2, [r1, #2]
00304592  ldr        r1, [r4, #0x24]
00304594  ldrb       r2, [r5, #3]
00304596  add        r1, r0
00304598  strb       r2, [r1, #3]
0030459a  ldr        r1, [r4, #0x24]
0030459c  adds       r5, r1, r0
0030459e  ldrb       r1, [r1, r0]
003045a0  cmp        r1, #0x54
003045a2  beq        #0x3045c8
003045a4  cmp        r1, #0xff
003045a6  bne        #0x3045d4
003045a8  ldrb       r1, [r5, #1]
003045aa  ldrb       r2, [r5, #2]
003045ac  lsls       r1, r1, #0x10
003045ae  orr.w      r1, r1, r2, lsl #8
003045b2  movw       r2, #0xc00
003045b6  orr        r1, r1, #0xff000000
003045ba  movt       r2, #0xfffe
003045be  eor.w      r1, r1, sl
003045c2  tst        r1, r2
003045c4  bne        #0x3045d4
003045c6  b          #0x30463c
003045c8  ldrb       r1, [r5, #1]
003045ca  cmp        r1, #0x41
003045cc  bne        #0x3045d4
003045ce  ldrb       r1, [r5, #2]
003045d0  cmp        r1, #0x47
003045d2  beq        #0x30463c
003045d4  mov        r7, r0
003045d6  ldr        r0, [r4, #0x20]
003045d8  adds       r1, r7, #5
003045da  cmp        r1, r0
003045dc  ble        #0x3045e2
003045de  adds       r1, r7, #1
003045e0  b          #0x304604
003045e2  adds       r2, r5, #4
003045e4  ldrb       r3, [r2, #-0x3]
003045e8  cmp        r3, #0xff
003045ea  bne        #0x3045fa
003045ec  ldrb       r3, [r2, #-0x1]
003045f0  cmp        r3, #0xff
003045f2  beq        #0x3045fa
003045f4  ldrb       r3, [r2]
003045f6  cmp        r3, #0xff
003045f8  bne        #0x304602
003045fa  adds       r1, #1
003045fc  adds       r2, #1
003045fe  cmp        r1, r0
00304600  ble        #0x3045e4
00304602  subs       r1, #4
00304604  subs       r2, r0, r1
00304606  str        r2, [r4, #0x20]
00304608  cmp.w      r2, #-1
0030460c  ldr        r0, [r4, #0x24]
0030460e  add        r0, r1
00304610  str        r0, [r4, #0x24]
00304612  bgt        #0x30461c
00304614  ldr        r0, [r4, #0x28]
00304616  movs       r2, #0
00304618  strd       r2, r0, [r4, #0x20]
0030461c  add        r8, r1
0030461e  cmp.w      r8, #0x4b000
00304622  ble.w      #0x30447c
00304626  movs       r0, #1
00304628  add        sp, #4
0030462a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030462e  movs       r0, #1
00304630  add        fp, r6
00304632  str        r0, [r4, #0x6c]
00304634  ldr        r0, [r4, #0x20]
00304636  add        r0, r6
00304638  str        r0, [r4, #0x20]
0030463a  b          #0x304520
0030463c  str        r0, [r4, #0x1c]
0030463e  ldr        r0, [r4, #0x20]
00304640  sub.w      r0, fp, r0
00304644  str        r0, [r4, #0x3c]
00304646  movs       r0, #0
00304648  b          #0x304628
0030464a  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030464e  sub        sp, #4
00304650  mov        r5, r0
00304652  ldr        r0, [r0]
00304654  ldr.w      sl, [r1, #0x10]
00304658  mov        r8, r1
0030465a  ldr.w      r6, [r5, #0xd4c]
0030465e  cmp        r0, #1
00304660  blt        #0x304668
00304662  ldr        r1, [r5, #0x3c]
00304664  cmp        r1, r0
00304666  bge        #0x3046f8
00304668  movs       r0, #0
0030466a  movs       r2, #0x10
0030466c  str        r0, [r6, #0x3c]
0030466e  ldr.w      r1, [r6, #0x88]
00304672  str.w      r1, [sl]
00304676  ldr        r1, [r5, #0x10]
00304678  strd       r1, r0, [sl, #8]
0030467c  strd       r2, r0, [sl, #0x10]
00304680  mov        r0, r5
00304682  bl         #0x304448
00304686  mov        r7, r0
00304688  cmp        r0, #0
0030468a  bne.w      #0x30480c
0030468e  add.w      r0, r6, #0x78
00304692  add.w      fp, r6, #0x40
00304696  add.w      r4, r5, #0x58
0030469a  mov.w      sb, #1
0030469e  str        r0, [sp]
003046a0  str.w      sb, [r5, #0x60]
003046a4  ldr        r0, [r5, #0x50]
003046a6  ldrd       r1, r2, [r4]
003046aa  adds       r0, r0, r1
003046ac  adc        r1, r2, #0
003046b0  strd       r0, r1, [r4]
003046b4  lsrs       r0, r0, #0xc
003046b6  orr.w      r0, r0, r1, lsl #20
003046ba  str        r0, [r5, #0x38]
003046bc  ldr        r2, [r5, #0x1c]
003046be  cmp.w      r2, #0x600
003046c2  bgt        #0x3046fc
003046c4  ldr        r1, [r5, #0x24]
003046c6  mov        r0, r6
003046c8  bl         #0x304d3c
003046cc  mov        r0, r5
003046ce  mov        r1, fp
003046d0  mov        r2, r6
003046d2  bl         #0x3041e4
003046d6  cmp.w      r0, #-1
003046da  bgt        #0x304702
003046dc  add.w      r2, r5, #0x1c
003046e0  ldm        r2, {r0, r1, r2}
003046e2  subs       r1, r1, r0
003046e4  add        r0, r2
003046e6  strd       r1, r0, [r5, #0x20]
003046ea  mov        r0, r5
003046ec  bl         #0x304448
003046f0  cmp        r0, #0
003046f2  beq        #0x3046a0
003046f4  mov        r7, r0
003046f6  b          #0x30480c
003046f8  movs       r7, #1
003046fa  b          #0x30480c
003046fc  mvn        r7, #1
00304700  b          #0x30480c
00304702  ldr        r1, [sp]
00304704  mov        r7, r0
00304706  mov        r0, r5
00304708  mov        r2, fp
0030470a  bl         #0x304d46
0030470e  ldrh.w     r1, [r6, #0x86]
00304712  str.w      r1, [sl, #0xc]
00304716  ldrh.w     r0, [r6, #0x84]
0030471a  cmp        r0, #1
0030471c  bne        #0x304764
0030471e  cmp        r1, #0
00304720  beq        #0x3047da
00304722  movw       ip, #0x800
00304726  movw       lr, #0x8000
0030472a  ldr.w      r0, [r6, #0x88]
0030472e  ldr.w      r1, [sl]
00304732  movs       r2, #0
00304734  movt       ip, #0xfc00
00304738  movt       lr, #0xffff
0030473c  ldr.w      r3, [r0, r2, lsl #2]
00304740  cmp.w      r3, #0x4000000
00304744  blt        #0x30474c
00304746  movw       r4, #0x7fff
0030474a  b          #0x304754
0030474c  mov        r4, lr
0030474e  cmp        r3, ip
00304750  it         ge
00304752  asrge      r4, r3, #0xb
00304754  strh.w     r4, [r1, r2, lsl #1]
00304758  adds       r2, #1
0030475a  ldrh.w     r3, [r6, #0x86]
0030475e  cmp        r2, r3
00304760  blo        #0x30473c
00304762  b          #0x3047da
00304764  ldr.w      r0, [r6, #0x88]
00304768  cmp        r1, #0
0030476a  add.w      fp, r0, #0x1200
0030476e  str.w      fp, [sl, #4]
00304772  beq        #0x3047da
00304774  movw       ip, #0x800
00304778  movw       lr, #0x8000
0030477c  ldr.w      r1, [r6, #0x88]
00304780  ldr.w      r2, [sl]
00304784  movs       r3, #0
00304786  mov.w      sb, #0x1200
0030478a  movt       ip, #0xfc00
0030478e  movt       lr, #0xffff
00304792  nop        
00304794  ldr.w      r0, [r1, r3, lsl #2]
00304798  cmp.w      r0, #0x4000000
0030479c  blt        #0x3047a4
0030479e  movw       r4, #0x7fff
003047a2  b          #0x3047ac
003047a4  mov        r4, lr
003047a6  cmp        r0, ip
003047a8  it         ge
003047aa  asrge      r4, r0, #0xb
003047ac  strh.w     r4, [r2, r3, lsl #1]
003047b0  add.w      r0, r1, r3, lsl #2
003047b4  ldr.w      r0, [r0, sb]
003047b8  cmp.w      r0, #0x4000000
003047bc  blt        #0x3047c4
003047be  movw       r4, #0x7fff
003047c2  b          #0x3047cc
003047c4  mov        r4, lr
003047c6  cmp        r0, ip
003047c8  it         ge
003047ca  asrge      r4, r0, #0xb
003047cc  strh.w     r4, [fp, r3, lsl #1]
003047d0  adds       r3, #1
003047d2  ldrh.w     r0, [r6, #0x86]
003047d6  cmp        r3, r0
003047d8  blo        #0x304794
003047da  add.w      r2, r5, #0x1c
003047de  ldm        r2, {r0, r1, r2}
003047e0  ldr        r3, [r5, #0x3c]
003047e2  subs       r1, r1, r0
003047e4  add        r2, r0
003047e6  strd       r1, r2, [r5, #0x20]
003047ea  adds       r1, r3, r0
003047ec  str        r1, [r5, #0x3c]
003047ee  str.w      r0, [r8, #0x18]
003047f2  ldr        r0, [r5, #0x34]
003047f4  str.w      r0, [r8]
003047f8  ldr        r0, [r5, #0x38]
003047fa  str.w      r1, [r8, #0x14]
003047fe  str.w      r0, [r8, #4]
00304802  ldr        r2, [r5, #0x48]
00304804  strd       r0, r1, [r8, #0x1c]
00304808  str.w      r2, [r8, #8]
0030480c  mov        r0, r7
0030480e  add        sp, #4
00304810  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304814  push       {r4, r5, r6, lr}
00304816  mov        r4, r0
00304818  addw       r0, r0, #0xd44
0030481c  movs       r1, #0
0030481e  movs       r2, #0xc
00304820  movs       r3, #1
00304822  movs       r6, #0
00304824  bl         #0x304c5a
00304828  addw       r0, r4, #0xd3c
0030482c  movs       r1, #0
0030482e  movs       r2, #8
00304830  movs       r3, #1
00304832  bl         #0x304c5a
00304836  add.w      r5, r4, #0xd50
0030483a  movs       r1, #0
0030483c  movs       r2, #0x8c
0030483e  movs       r3, #1
00304840  mov        r0, r5
00304842  bl         #0x304c5a
00304846  mov.w      r0, #-1
0030484a  str.w      r0, [r4, #0xd44]
0030484e  str.w      r6, [r4, #0xd48]
00304852  str.w      r5, [r4, #0xd4c]
00304856  pop        {r4, r5, r6, pc}
00304858  push       {r4, r5, r6, r7, lr}
0030485a  sub        sp, #0xc
0030485c  mov        r7, r0
0030485e  ldr        r6, [r0, #0x40]
00304860  movs       r4, #0
00304862  mov        r0, sp
00304864  strd       r4, r4, [sp]
00304868  bl         #0x304280
0030486c  cbz        r0, #0x304874
0030486e  mov        r0, r4
00304870  add        sp, #0xc
00304872  pop        {r4, r5, r6, r7, pc}
00304874  ldr        r0, [r7, #0x4c]
00304876  cmp        r0, #0
00304878  beq.w      #0x304992
0030487c  ldr        r2, [r7, #0x58]
0030487e  movs       r1, #0
00304880  movs       r3, #1
00304882  movs       r4, #0
00304884  bl         #0x304c5a
00304888  ldr        r5, [r7, #0x4c]
0030488a  cmp        r5, #0
0030488c  beq        #0x30486e
0030488e  mov        r0, r5
00304890  movs       r1, #0
00304892  mov.w      r2, #0xde0
00304896  movs       r3, #1
00304898  bl         #0x304c5a
0030489c  ldr        r0, [r7, #0x4c]
0030489e  movw       r1, #0x77e0
003048a2  movs       r2, #0
003048a4  add        r1, r0
003048a6  add.w      r0, r0, #0xde0
003048aa  str        r1, [r5, #0x28]
003048ac  str.w      r0, [r5, #0xd20]
003048b0  movw       r1, #0xabcd
003048b4  ldr        r0, [r7, #4]
003048b6  str        r4, [r5, #0x2c]
003048b8  str        r0, [r5, #0x64]
003048ba  ldr        r0, [r7, #0x48]
003048bc  subs       r0, r0, r1
003048be  clz        r0, r0
003048c2  lsrs       r0, r0, #5
003048c4  str        r0, [r5, #0x2c]
003048c6  ldr        r0, [r7, #0x14]
003048c8  str        r0, [r5, #0x10]
003048ca  ldr        r0, [r7, #0x18]
003048cc  str        r0, [r5, #0x44]
003048ce  ldr        r0, [r7, #0x1c]
003048d0  str        r0, [r5, #0x18]
003048d2  ldr        r0, [r7, #8]
003048d4  str        r0, [r5, #0x48]
003048d6  ldr        r0, [r7, #0xc]
003048d8  str        r0, [r5, #8]
003048da  ldr        r0, [r7, #0x10]
003048dc  str        r0, [r5, #0xc]
003048de  ldr        r0, [r7, #0x2c]
003048e0  str        r0, [r5, #4]
003048e2  ldr        r1, [r7, #0x28]
003048e4  str        r1, [r5]
003048e6  ldr        r1, [r7, #0x40]
003048e8  str        r0, [r5, #0x3c]
003048ea  str        r1, [r5, #0x4c]
003048ec  movw       r1, #0x1ff
003048f0  ldr        r3, [r6, #8]
003048f2  bic.w      r1, r0, r1
003048f6  mov        r0, r6
003048f8  blx        r3
003048fa  ldr        r7, [r6]
003048fc  ldr        r0, [r5, #0x28]
003048fe  movs       r1, #1
00304900  mov.w      r2, #0x200
00304904  mov        r3, r6
00304906  blx        r7
00304908  ldr        r2, [r5, #0x3c]
0030490a  ldr        r1, [r5, #0x28]
0030490c  mov        r3, r6
0030490e  bfc        r2, #9, #0x17
00304912  subs       r0, r0, r2
00304914  add        r2, r1
00304916  strd       r0, r2, [r5, #0x20]
0030491a  add.w      r0, r1, #0x200
0030491e  movs       r1, #1
00304920  mov.w      r2, #0x200
00304924  ldr        r7, [r6]
00304926  blx        r7
00304928  ldr        r1, [r5, #0x20]
0030492a  add        r0, r1
0030492c  str        r0, [r5, #0x20]
0030492e  mov        r0, r5
00304930  bl         #0x304814
00304934  ldr.w      r0, [r5, #0xd20]
00304938  mov.w      r2, #0x6a00
0030493c  movs       r3, #1
0030493e  str.w      r0, [r5, #0xd24]
00304942  ldr        r1, [r5, #0x10]
00304944  cmp        r1, #1
00304946  it         eq
00304948  moveq.w    r2, #0x3500
0030494c  ldr.w      r6, [r5, #0xd4c]
00304950  movs       r1, #0
00304952  bl         #0x304c5a
00304956  ldr.w      r0, [r5, #0xd24]
0030495a  str        r0, [r6, #0x70]
0030495c  ldr        r1, [r5, #0x10]
0030495e  add.w      r2, r1, r1, lsl #3
00304962  add.w      r0, r0, r2, lsl #9
00304966  str.w      r0, [r5, #0xd28]
0030496a  str        r0, [r6, #0x78]
0030496c  add.w      r0, r0, r1, lsl #11
00304970  add.w      r1, r0, r2, lsl #9
00304974  str.w      r0, [r5, #0xd2c]
00304978  str.w      r0, [r6, #0x88]
0030497c  sub.w      r2, r1, #0x900
00304980  str.w      r2, [r5, #0xd38]
00304984  str.w      r0, [r5, #0xd34]
00304988  str.w      r1, [r5, #0xd30]
0030498c  str        r4, [r5, #0x60]
0030498e  mov        r4, r5
00304990  b          #0x30486e
00304992  movs       r4, #0
00304994  b          #0x30486e
00304996  bx         lr
00304998  push       {r4, r5, r7, lr}
0030499a  movs       r1, #0
0030499c  movs       r2, #0x1c
0030499e  movs       r3, #1
003049a0  mov        r4, r0
003049a2  movs       r5, #0
003049a4  bl         #0x304c5a
003049a8  movw       r0, #0x7fe0
003049ac  str        r5, [r4, #0xc]
003049ae  str        r0, [r4]
003049b0  pop        {r4, r5, r7, pc}
003049b2  nop        
003049b4  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003049b8  sub        sp, #4
003049ba  movs       r7, #0
003049bc  cmp        r1, #0xa
003049be  bhi.w      #0x304aa8
003049c2  mov        r4, r0
003049c4  mov        r6, r2
003049c6  tbb        [pc, r1]
003049ca  ldr        r6, [r0, #0x70]
003049cc  lsrs       r7, r5, #0x15
003049ce  asrs       r0, r2, #0x18
003049d0  ldrb       r7, [r5, r5]
003049d2  ldr        r7, [r5, #0x74]
003049d4  lsls       r1, r5, #1
003049d6  mov        r0, r6
003049d8  bl         #0x304858
003049dc  cmp        r0, #0
003049de  beq        #0x304aa4
003049e0  str        r0, [r4]
003049e2  b          #0x304a80
003049e4  movs       r7, #0
003049e6  str        r7, [r4, #0x60]
003049e8  b          #0x304aa8
003049ea  mov        r0, r4
003049ec  mov        r1, r6
003049ee  add        sp, #4
003049f0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003049f4  b          #0x30464a
003049f6  ldr        r0, [r4, #0x60]
003049f8  ldr.w      r8, [r4, #0x4c]
003049fc  cbz        r0, #0x304a02
003049fe  movs       r0, #0
00304a00  str        r0, [r4, #0x60]
00304a02  ldr        r5, [r6, #0x20]
00304a04  cmp        r5, #0
00304a06  beq        #0x304ab0
00304a08  ldr        r0, [r4, #4]
00304a0a  cmp        r5, r0
00304a0c  iteee      hs
00304a0e  ldrhs      r1, [r6, #0x1c]
00304a10  movlo      r1, #0
00304a12  strdlo     r1, r0, [r6, #0x1c]
00304a16  movlo      r5, r0
00304a18  asrs       r3, r1, #0x1f
00304a1a  strd       r1, r5, [r4, #0x38]
00304a1e  str        r5, [r6, #0x14]
00304a20  str        r1, [r6, #4]
00304a22  lsls       r2, r1, #0xc
00304a24  lsls       r3, r3, #0xc
00304a26  cmp        r5, r0
00304a28  orr.w      r1, r3, r1, lsr #20
00304a2c  strd       r2, r1, [r4, #0x58]
00304a30  ble        #0x304a80
00304a32  movw       r0, #0x1ff
00304a36  ldr.w      r3, [r8, #8]
00304a3a  movs       r2, #0
00304a3c  movs       r7, #0
00304a3e  bic.w      r1, r5, r0
00304a42  mov        r0, r8
00304a44  blx        r3
00304a46  ldr.w      r6, [r8]
00304a4a  ldr        r0, [r4, #0x28]
00304a4c  movs       r1, #1
00304a4e  mov.w      r2, #0x200
00304a52  mov        r3, r8
00304a54  blx        r6
00304a56  ldr        r2, [r4, #0x3c]
00304a58  ldr        r1, [r4, #0x28]
00304a5a  mov        r3, r8
00304a5c  bfc        r2, #9, #0x17
00304a60  subs       r0, r0, r2
00304a62  add        r2, r1
00304a64  strd       r0, r2, [r4, #0x20]
00304a68  add.w      r0, r1, #0x200
00304a6c  movs       r1, #1
00304a6e  mov.w      r2, #0x200
00304a72  ldr.w      r6, [r8]
00304a76  blx        r6
00304a78  ldr        r1, [r4, #0x20]
00304a7a  add        r0, r1
00304a7c  str        r0, [r4, #0x20]
00304a7e  b          #0x304aa8
00304a80  movs       r7, #0
00304a82  b          #0x304aa8
00304a84  mov        r0, r6
00304a86  movs       r1, #0
00304a88  movs       r2, #0x1c
00304a8a  movs       r3, #1
00304a8c  movs       r7, #0
00304a8e  bl         #0x304c5a
00304a92  movw       r0, #0x7fe0
00304a96  str        r7, [r6, #0xc]
00304a98  str        r0, [r6]
00304a9a  b          #0x304aa8
00304a9c  ldr.w      r0, [r4, #0xd4c]
00304aa0  ldr        r7, [r0, #0x3c]
00304aa2  b          #0x304aa8
00304aa4  mvn        r7, #2
00304aa8  mov        r0, r7
00304aaa  add        sp, #4
00304aac  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304ab0  ldr        r0, [r6, #0x1c]
00304ab2  cmp        r0, #0
00304ab4  beq        #0x304b40
00304ab6  ldr        r1, [r4, #0x38]
00304ab8  cmp        r1, r0
00304aba  bge        #0x304b44
00304abc  ldr        r0, [r4, #0x3c]
00304abe  movw       r1, #0x1ff
00304ac2  ldr.w      r3, [r8, #8]
00304ac6  movs       r2, #0
00304ac8  bic.w      r1, r0, r1
00304acc  mov        r0, r8
00304ace  blx        r3
00304ad0  ldr.w      r7, [r8]
00304ad4  ldr        r0, [r4, #0x28]
00304ad6  movs       r1, #1
00304ad8  mov.w      r2, #0x200
00304adc  mov        r3, r8
00304ade  blx        r7
00304ae0  ldrd       r1, r5, [r4, #0x38]
00304ae4  ldr        r2, [r4, #0x28]
00304ae6  mov        r3, r5
00304ae8  bfc        r3, #9, #0x17
00304aec  subs       r0, r0, r3
00304aee  add        r2, r3
00304af0  strd       r0, r2, [r4, #0x20]
00304af4  ldr        r0, [r6, #0x1c]
00304af6  cmp        r1, r0
00304af8  bge.w      #0x304c32
00304afc  add.w      sb, r4, #0x58
00304b00  mov        r0, r4
00304b02  bl         #0x304448
00304b06  cmp        r0, #0
00304b08  bne.w      #0x304c2c
00304b0c  ldr        r0, [r4, #0x50]
00304b0e  ldrd       r1, r2, [sb]
00304b12  add.w      r3, r4, #0x1c
00304b16  adds       r0, r0, r1
00304b18  adc        r1, r2, #0
00304b1c  strd       r0, r1, [sb]
00304b20  lsrs       r0, r0, #0xc
00304b22  orr.w      r1, r0, r1, lsl #20
00304b26  str        r1, [r4, #0x38]
00304b28  ldm        r3, {r0, r2, r3}
00304b2a  ldr        r7, [r4, #0x3c]
00304b2c  subs       r2, r2, r0
00304b2e  add        r3, r0
00304b30  adds       r5, r7, r0
00304b32  strd       r2, r3, [r4, #0x20]
00304b36  str        r5, [r4, #0x3c]
00304b38  ldr        r0, [r6, #0x1c]
00304b3a  cmp        r0, r1
00304b3c  bgt        #0x304b00
00304b3e  b          #0x304c32
00304b40  movs       r5, #0
00304b42  b          #0x304a08
00304b44  cmp.w      r0, #-1
00304b48  bgt        #0x304b72
00304b4a  ldr        r7, [r4, #0x64]
00304b4c  ldr        r2, [r4]
00304b4e  ldr        r3, [r4, #0x48]
00304b50  mvn        r5, #0x7c
00304b54  sub.w      r1, r7, #0x3e8
00304b58  mla        r2, r3, r5, r2
00304b5c  add        r0, r7
00304b5e  asrs       r3, r1, #0x1f
00304b60  strd       r1, r2, [r4, #0x38]
00304b64  lsls       r2, r1, #0xc
00304b66  lsls       r3, r3, #0xc
00304b68  orr.w      r3, r3, r1, lsr #20
00304b6c  strd       r2, r3, [r4, #0x58]
00304b70  str        r0, [r6, #0x1c]
00304b72  cmp        r1, r0
00304b74  ble        #0x304c30
00304b76  ldr.w      fp, [r4, #0x3c]
00304b7a  add.w      sb, r4, #0x58
00304b7e  add.w      r1, r1, #0x3e8
00304b82  ldr        r2, [r4, #0x48]
00304b84  subs       r1, r1, r0
00304b86  ldr        r0, [r4, #4]
00304b88  muls       r1, r2, r1
00304b8a  asrs       r2, r1, #0x1f
00304b8c  add.w      r1, r1, r2, lsr #29
00304b90  sub.w      r1, fp, r1, asr #3
00304b94  cmp        r1, r0
00304b96  str        r1, [r4, #0x3c]
00304b98  ble        #0x304c38
00304b9a  movw       r0, #0x1ff
00304b9e  ldr.w      r3, [r8, #8]
00304ba2  movs       r2, #0
00304ba4  mov.w      sl, #0
00304ba8  bics       r1, r0
00304baa  mov        r0, r8
00304bac  blx        r3
00304bae  ldr.w      r7, [r8]
00304bb2  ldr        r0, [r4, #0x28]
00304bb4  movs       r1, #1
00304bb6  mov.w      r2, #0x200
00304bba  mov        r3, r8
00304bbc  blx        r7
00304bbe  ldr        r2, [r4, #0x3c]
00304bc0  ldr        r1, [r4, #0x28]
00304bc2  movs       r5, #0
00304bc4  cmp        fp, r2
00304bc6  bfc        r2, #9, #0x17
00304bca  sub.w      r0, r0, r2
00304bce  add        r1, r2
00304bd0  strd       r0, r1, [r4, #0x20]
00304bd4  ble        #0x304c08
00304bd6  movs       r5, #0
00304bd8  mov.w      sl, #0
00304bdc  mov        r0, r4
00304bde  bl         #0x304448
00304be2  cbnz       r0, #0x304c2c
00304be4  add.w      r2, r4, #0x1c
00304be8  cmp        r5, #0
00304bea  ldm        r2, {r0, r1, r2}
00304bec  ldr        r3, [r4, #0x3c]
00304bee  sub.w      r1, r1, r0
00304bf2  add        r2, r0
00304bf4  add        r0, r3
00304bf6  strd       r1, r2, [r4, #0x20]
00304bfa  str        r0, [r4, #0x3c]
00304bfc  it         eq
00304bfe  moveq      r5, r3
00304c00  ldr        r1, [r4, #0x50]
00304c02  cmp        fp, r0
00304c04  add        sl, r1
00304c06  bgt        #0x304bdc
00304c08  ldrd       r0, r1, [sb]
00304c0c  mov        fp, r5
00304c0e  subs.w     r0, r0, sl
00304c12  sbc.w      r1, r1, sl, asr #31
00304c16  strd       r0, r1, [sb]
00304c1a  lsrs       r0, r0, #0xc
00304c1c  orr.w      r1, r0, r1, lsl #20
00304c20  strd       r1, r5, [r4, #0x38]
00304c24  ldr        r0, [r6, #0x1c]
00304c26  cmp        r0, r1
00304c28  blt        #0x304b7e
00304c2a  b          #0x304c32
00304c2c  mov        r7, r0
00304c2e  b          #0x304aa8
00304c30  ldr        r5, [r4, #0x3c]
00304c32  strd       r1, r5, [r6, #0x1c]
00304c36  b          #0x304a08
00304c38  movs       r1, #0
00304c3a  movs       r7, #1
00304c3c  strd       r1, r0, [r4, #0x38]
00304c40  b          #0x304aa8
00304c42  movs       r0, r0
00304c44  svc        #0xf
00304c46  svc        #0xb
00304c48  svc        #0x41
00304c4a  svc        #0x11
00304c4c  svc        #6
00304c4e  svc        #2
00304c50  svc        #0x41
00304c52  svc        #0x40
00304c54  svc        #0x40
00304c56  svc        #0x42
00304c58  svc        #0x40
00304c5a  svc        #0x10
00304c5c  svc        #7
00304c5e  svc        #9
00304c60  svc        #0xa
00304c62  svc        #8
00304c64  svc        #1
00304c66  svc        #0x41
00304c68  svc        #0x43
00304c6a  svc        #0x45
00304c6c  svc        #0
00304c6e  mov.w      r2, #0
00304c72  cmp        r1, #4
00304c74  blo.w      #0x304c9c
00304c78  ands       ip, r0, #3
00304c7c  beq.w      #0x304cb6
00304c80  rsb.w      ip, ip, #4
00304c84  cmp.w      ip, #2
00304c88  it         ne
00304c8a  strbne     r2, [r0], #1
00304c8e  it         ge
00304c90  strhge     r2, [r0], #2
00304c94  sub.w      r1, r1, ip
00304c98  b.w        #0x304cb6
00304c9c  lsls.w     ip, r1, #0x1f
00304ca0  itt        hs
00304ca2  strbhs     r2, [r0], #1
00304ca6  strbhs     r2, [r0], #1
00304caa  it         mi
00304cac  strbmi     r2, [r0], #1
00304cb0  bx         lr
00304cb2  mov.w      r2, #0
00304cb6  push       {lr}
00304cb8  mov        r3, r2
00304cba  mov        ip, r2
00304cbc  mov        lr, r2
00304cbe  subs       r1, #0x20
00304cc0  ittt       hs
00304cc2  stmhs.w    r0!, {r2, r3, ip, lr}
00304cc6  stmhs.w    r0!, {r2, r3, ip, lr}
00304cca  subshs.w   r1, r1, #0x20
00304cce  bhs.w      #0x304cc0
00304cd2  lsls       r1, r1, #0x1c
00304cd4  it         hs
00304cd6  stmhs.w    r0!, {r2, r3, ip, lr}
00304cda  it         mi
00304cdc  stmmi      r0!, {r2, r3}
00304cde  ldr        lr, [sp], #4
00304ce2  lsls       r1, r1, #2
00304ce4  it         hs
00304ce6  strhs      r2, [r0], #4
00304cea  it         eq
00304cec  bxeq       lr
00304cee  it         mi
00304cf0  strhmi     r2, [r0], #2
00304cf4  tst.w      r1, #0x40000000
00304cf8  it         ne
00304cfa  strbne     r2, [r0], #1
00304cfe  bx         lr
00304d00  movw       ip, #0xcc2d
00304d04  movt       ip, #0x1b00
00304d08  bx         ip
00304d0a  movw       ip, #0xcc59
00304d0e  movt       ip, #0x1b00
00304d12  bx         ip
00304d14  movw       ip, #0xccf5
00304d18  movt       ip, #0x1b00
00304d1c  bx         ip
00304d1e  movw       ip, #0xcc21
00304d22  movt       ip, #0x1b00
00304d26  bx         ip
00304d28  movw       ip, #0xcc01
00304d2c  movt       ip, #0x1b00
00304d30  bx         ip
00304d32  movw       ip, #0xcc0b
00304d36  movt       ip, #0x1b00
00304d3a  bx         ip
00304d3c  movw       ip, #0xccd9
00304d40  movt       ip, #0x1b00
00304d44  bx         ip
00304d46  movw       ip, #0xda63
00304d4a  movt       ip, #0x1b00
00304d4e  bx         ip
