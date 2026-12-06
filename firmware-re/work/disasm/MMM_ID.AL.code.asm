; MMM_ID.AL  code seg file=0x1000..0x1358 runtime=0x110e00..0x111158 mode=arm32 insns=372 skipped=0
00110e00  push       {r3, r4, r5, lr}
00110e02  mov        r2, r1
00110e04  movs       r1, #0xb
00110e06  ldr        r4, [pc, #0x2f8]
00110e08  str        r1, [sp]
00110e0a  mov        r1, r0
00110e0c  ldr        r3, [r4]
00110e0e  ldr        r0, [r4, #0xc]
00110e10  bl         #0x111132
00110e14  uxtb       r0, r0
00110e16  pop        {r3, r4, r5, pc}
00110e18  push       {r4, lr}
00110e1a  orr.w      r4, r2, r0
00110e1e  movs       r3, #0
00110e20  orrs       r4, r1
00110e22  lsls       r4, r4, #0x1e
00110e24  bne        #0x110e46
00110e26  asrs       r4, r2, #0x1f
00110e28  add.w      r2, r2, r4, lsr #30
00110e2c  b          #0x110e38
00110e2e  ldr.w      r4, [r1, r3, lsl #2]
00110e32  str.w      r4, [r0, r3, lsl #2]
00110e36  adds       r3, r3, #1
00110e38  cmp.w      r3, r2, asr #2
00110e3c  blt        #0x110e2e
00110e3e  pop        {r4, pc}
00110e40  ldrb       r4, [r1, r3]
00110e42  strb       r4, [r0, r3]
00110e44  adds       r3, r3, #1
00110e46  cmp        r3, r2
00110e48  blt        #0x110e40
00110e4a  pop        {r4, pc}
00110e4c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00110e50  mov        r8, r1
00110e52  ldr        r1, [pc, #0x2ac]
00110e54  mov        r0, r2
00110e56  movs       r5, #0
00110e58  ldr        r1, [r1]
00110e5a  cbz        r1, #0x110e94
00110e5c  cmp        r0, #0
00110e5e  beq        #0x110e90
00110e60  ldr        r6, [pc, #0x2a0]
00110e62  mov        r4, r2
00110e64  mov.w      r7, #0x200
00110e68  mov.w      sb, #1
00110e6c  ldr        r2, [r6, #8]
00110e6e  cmp        r2, r4
00110e70  blo        #0x110e9a
00110e72  ldrd       r0, r1, [r6]
00110e76  add        r1, r0
00110e78  add.w      r0, r8, r5
00110e7c  mov        r2, r4
00110e7e  bl         #0x110e18
00110e82  ldr        r0, [r6, #4]
00110e84  add        r0, r4
00110e86  str        r0, [r6, #4]
00110e88  ldr        r0, [r6, #8]
00110e8a  subs       r0, r0, r4
00110e8c  str        r0, [r6, #8]
00110e8e  adds       r0, r5, r4
00110e90  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00110e94  mov.w      r0, #-1
00110e98  b          #0x110e90
00110e9a  ldr        r0, [r6, #0xc]
00110e9c  cbz        r0, #0x110ea2
00110e9e  mov        r4, r2
00110ea0  b          #0x110e6c
00110ea2  ldrd       r0, r1, [r6]
00110ea6  add        r1, r0
00110ea8  mov        r0, r8
00110eaa  bl         #0x110e18
00110eae  ldr        r0, [r6, #8]
00110eb0  subs       r4, r4, r0
00110eb2  add        r5, r0
00110eb4  movs       r0, #0
00110eb6  str        r0, [r6, #4]
00110eb8  str        r0, [r6, #8]
00110eba  str        r0, [r6, #0xc]
00110ebc  b          #0x110ee4
00110ebe  bl         #0x1110cc
00110ec2  str        r0, [r6, #8]
00110ec4  cmp        r0, r7
00110ec6  beq        #0x110ed0
00110ec8  movs       r4, #0
00110eca  str.w      sb, [r6, #0xc]
00110ece  b          #0x110e6c
00110ed0  add.w      r0, r8, r5
00110ed4  mov        r2, r7
00110ed6  ldr        r1, [r6]
00110ed8  bl         #0x110e18
00110edc  sub.w      r4, r4, #0x200
00110ee0  add.w      r5, r5, #0x200
00110ee4  ldr        r0, [r6]
00110ee6  cmp        r4, r7
00110ee8  mov        r1, r7
00110eea  bhi        #0x110ebe
00110eec  bl         #0x1110cc
00110ef0  str        r0, [r6, #8]
00110ef2  cmp        r0, r7
00110ef4  bhs        #0x110e6c
00110ef6  str.w      sb, [r6, #0xc]
00110efa  b          #0x110e6c
00110efc  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00110f00  ldr        r0, [pc, #0x1fc]
00110f02  mov        r8, r1
00110f04  mov.w      sl, #0
00110f08  ldr        r0, [r0]
00110f0a  mov.w      r4, #-1
00110f0e  cbz        r0, #0x110f66
00110f10  ldr        r5, [pc, #0x1f0]
00110f12  movs       r6, #0
00110f14  mov.w      sb, #1
00110f18  mov.w      r7, #0x200
00110f1c  cbz        r2, #0x110f28
00110f1e  cmp        r2, #1
00110f20  beq        #0x110f58
00110f22  cmp        r2, #2
00110f24  bne        #0x110f44
00110f26  b          #0x110f48
00110f28  lsrs       r0, r1, #9
00110f2a  ubfx       r4, r8, #0, #9
00110f2e  lsls       r0, r0, #9
00110f30  b          #0x110f72
00110f32  mov        r0, r7
00110f34  b          #0x110f3a
00110f36  strd       r0, sb, [r5, #8]
00110f3a  cmp        r0, r4
00110f3c  blo        #0x110f90
00110f3e  subs       r0, r0, r4
00110f40  strd       r4, r0, [r5, #4]
00110f44  mov        r0, sl
00110f46  b          #0x110e90
00110f48  movs       r1, #2
00110f4a  movs       r0, #0
00110f4c  bl         #0x110e00
00110f50  bl         #0x1110e4
00110f54  add        r0, r8
00110f56  b          #0x110f6a
00110f58  bl         #0x1110e4
00110f5c  ldr        r1, [r5, #8]
00110f5e  subs       r0, r0, r1
00110f60  adds.w     r0, r0, r8
00110f64  bpl        #0x110f6a
00110f66  mov        r0, r4
00110f68  b          #0x110e90
00110f6a  ubfx       r4, r0, #0, #9
00110f6e  bfc        r0, #0, #9
00110f72  movs       r1, #0
00110f74  bl         #0x110e00
00110f78  str        r6, [r5, #4]
00110f7a  str        r6, [r5, #8]
00110f7c  mov        sl, r0
00110f7e  str        r6, [r5, #0xc]
00110f80  mov        r1, r7
00110f82  ldr        r0, [r5]
00110f84  bl         #0x1110cc
00110f88  str        r7, [r5, #8]
00110f8a  cmp        r0, r7
00110f8c  bne        #0x110f36
00110f8e  b          #0x110f32
00110f90  mov        r4, r0
00110f92  b          #0x110f3e
00110f94  push       {r2, r3, r4, lr}
00110f96  movs       r0, #0
00110f98  str        r0, [sp, #4]
00110f9a  ldr        r0, [pc, #0x164]
00110f9c  ldr        r2, [r0]
00110f9e  cbz        r2, #0x110fbe
00110fa0  movs       r1, #0xc
00110fa2  str        r1, [sp]
00110fa4  movs       r3, #0
00110fa6  add        r1, sp, #4
00110fa8  ldr        r0, [r0, #0xc]
00110faa  bl         #0x111132
00110fae  ldr        r0, [sp, #4]
00110fb0  cmp        r0, #0
00110fb2  ble        #0x110fbc
00110fb4  ldr        r1, [pc, #0x14c]
00110fb6  ldr        r1, [r1, #8]
00110fb8  subs       r0, r0, r1
00110fba  str        r0, [sp, #4]
00110fbc  pop        {r2, r3, r4, pc}
00110fbe  mov.w      r0, #-1
00110fc2  pop        {r2, r3, r4, pc}
00110fc4  ldr        r0, [pc, #0x13c]
00110fc6  ldr        r0, [r0, #4]
00110fc8  bx         lr
00110fca  push       {r3, r4, r5, lr}
00110fcc  movs       r4, r0
00110fce  beq        #0x110ff6
00110fd0  ldr        r5, [pc, #0x12c]
00110fd2  mov        r0, r2
00110fd4  movs       r3, #0
00110fd6  str        r2, [r5, #0xc]
00110fd8  movs       r2, #5
00110fda  str        r2, [sp]
00110fdc  mov        r2, r3
00110fde  bl         #0x111132
00110fe2  ldr        r1, [pc, #0x120]
00110fe4  str        r0, [r5]
00110fe6  ldr        r2, [pc, #0x120]
00110fe8  str        r0, [r4, #8]
00110fea  str        r2, [r1]
00110fec  movs       r2, #0
00110fee  str        r2, [r1, #4]
00110ff0  str        r2, [r1, #8]
00110ff2  str        r2, [r1, #0xc]
00110ff4  pop        {r3, r4, r5, pc}
00110ff6  movs       r0, #0
00110ff8  pop        {r3, r4, r5, pc}
00110ffa  bx         lr
00110ffc  push       {r3, r4, r5, r6, r7, lr}
00110ffe  ldr        r1, [pc, #0x104]
00111000  mov        r6, r0
00111002  movs       r4, #0
00111004  ldr        r0, [r1]
00111006  cbz        r0, #0x111010
00111008  str        r4, [r1]
0011100a  str        r4, [r1, #4]
0011100c  str        r4, [r1, #8]
0011100e  str        r4, [r1, #0xc]
00111010  ldr        r0, [r6, #8]
00111012  cmp        r0, #0
00111014  beq        #0x11102e
00111016  ldr        r5, [pc, #0xe8]
00111018  movs       r0, #7
0011101a  str        r0, [sp]
0011101c  movs       r3, #0
0011101e  mov        r2, r3
00111020  ldr        r1, [r5]
00111022  ldr        r0, [r5, #0xc]
00111024  bl         #0x111132
00111028  str        r4, [r6, #8]
0011102a  movs       r0, #0
0011102c  str        r4, [r5]
0011102e  pop        {r3, r4, r5, r6, r7, pc}
00111030  ldr        r1, [pc, #0xd8]
00111032  str        r1, [r0]
00111034  ldr        r1, [pc, #0xd8]
00111036  str        r1, [r0, #4]
00111038  movs       r1, #0
0011103a  str        r1, [r0, #8]
0011103c  bx         lr
0011103e  ldr        r1, [pc, #0xd4]
00111040  str        r1, [r0]
00111042  ldr        r1, [pc, #0xd4]
00111044  str        r1, [r0, #4]
00111046  ldr        r1, [pc, #0xd4]
00111048  str        r1, [r0, #8]
0011104a  ldr        r1, [pc, #0xd4]
0011104c  str        r1, [r0, #0xc]
0011104e  ldr        r1, [pc, #0xd4]
00111050  str        r1, [r0, #0x10]
00111052  bx         lr
00111054  ldr        r1, [pc, #0xa8]
00111056  movs       r0, #0
00111058  str        r0, [r1, #4]
0011105a  bx         lr
0011105c  ldr        r3, [pc, #0xa0]
0011105e  ldr        r1, [r3, #4]
00111060  adds       r2, r1, r0
00111062  cmp.w      r2, #0x280
00111066  ble        #0x11106c
00111068  movs       r0, #0
0011106a  bx         lr
0011106c  ldr        r0, [pc, #0xb8]
0011106e  str        r2, [r3, #4]
00111070  add        r0, r1
00111072  bx         lr
00111074  ldr        r0, [pc, #0x88]
00111076  ldr        r0, [r0, #8]
00111078  bx         lr
0011107a  ldr        r1, [pc, #0x84]
0011107c  movs       r0, #1
0011107e  str        r0, [r1, #8]
00111080  bx         lr
00111082  ldr        r1, [pc, #0x7c]
00111084  movs       r0, #0
00111086  str        r0, [r1, #8]
00111088  bx         lr
0011108a  movs       r3, #0xc
0011108c  movs       r2, #0
0011108e  mov        r1, r2
00111090  b.w        #0x111144
00111094  push       {r4, lr}
00111096  movs       r3, #0xa
00111098  movs       r2, #0
0011109a  bl         #0x111144
0011109e  movs       r2, #0
001110a0  movs       r3, #0xb
001110a2  pop.w      {r4, lr}
001110a6  mov        r1, r2
001110a8  movs       r0, #2
001110aa  b.w        #0x111144
001110ae  movs       r3, #9
001110b0  movs       r2, #0
001110b2  mov        r1, r2
001110b4  mov        r0, r2
001110b6  b.w        #0x111144
001110ba  movs       r3, #0
001110bc  mov        r2, r3
001110be  mov        r1, r3
001110c0  b.w        #0x111144
001110c4  movs       r3, #7
001110c6  movs       r2, #0
001110c8  b.w        #0x111144
001110cc  push       {r3, r4, r5, lr}
001110ce  movs       r2, #0xd
001110d0  ldr        r4, [pc, #0x2c]
001110d2  str        r2, [sp]
001110d4  mov        r1, r0
001110d6  mov.w      r2, #0x200
001110da  ldr        r3, [r4]
001110dc  ldr        r0, [r4, #0xc]
001110de  bl         #0x111132
001110e2  pop        {r3, r4, r5, pc}
001110e4  push       {r2, r3, r4, lr}
001110e6  movs       r0, #0
001110e8  str        r0, [sp, #4]
001110ea  movs       r0, #0xc
001110ec  str        r0, [sp]
001110ee  ldr        r0, [pc, #0x10]
001110f0  movs       r3, #0
001110f2  add        r1, sp, #4
001110f4  ldr        r2, [r0]
001110f6  ldr        r0, [r0, #0xc]
001110f8  bl         #0x111132
001110fc  ldr        r0, [sp, #4]
001110fe  pop        {r2, r3, r4, pc}
00111100  asrs       r0, r0, #0xc
00111102  movs       r1, r2
00111104  asrs       r4, r6, #0xd
00111106  movs       r1, r2
00111108  strb.w     r0, [r0, r5, lsl #1]
0011110c  lsrs       r3, r1, #0x1f
0011110e  movs       r1, r2
00111110  lsrs       r5, r7, #0x1f
00111112  movs       r1, r2
00111114  lsrs       r5, r1, #0x19
00111116  movs       r1, r2
00111118  lsrs       r5, r7, #0x1b
0011111a  movs       r1, r2
0011111c  lsrs       r5, r2, #0x1e
0011111e  movs       r1, r2
00111120  lsrs       r5, r0, #0x1f
00111122  movs       r1, r2
00111124  asrs       r5, r1, #3
00111126  movs       r1, r2
00111128  asrs       r0, r0, #0xe
0011112a  movs       r1, r2
0011112c  svc        #0xf
0011112e  svc        #0xb
00111130  svc        #0x41
00111132  svc        #0x11
00111134  svc        #6
00111136  svc        #2
00111138  svc        #0x41
0011113a  svc        #0x40
0011113c  svc        #0x40
0011113e  svc        #0x42
00111140  svc        #0x40
00111142  svc        #0x10
00111144  svc        #7
00111146  svc        #9
00111148  svc        #0xa
0011114a  svc        #8
0011114c  svc        #1
0011114e  svc        #0x41
00111150  svc        #0x43
00111152  svc        #0x45
00111154  svc        #0
00111156  movs       r0, r0
