; MMM_MR.AL  code seg file=0x1000..0x17f4 runtime=0x110e00..0x1115f4 mode=arm32 insns=789 skipped=0
00110e00  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00110e04  mov        r5, r0
00110e06  mov        r6, r1
00110e08  mov        r7, r2
00110e0a  mov        r4, r5
00110e0c  mov.w      r8, #0
00110e10  movw       r0, #0x86b
00110e14  str        r0, [sp]
00110e16  cbnz       r6, #0x110e56
00110e18  movs       r0, #0
00110e1a  bl         #0x1115c0
00110e1e  mov        r4, r0
00110e20  cbnz       r4, #0x110e26
00110e22  mov.w      r8, #-1
00110e26  ldr        r0, [sp]
00110e28  str.w      r0, [r4, #0x1c8]
00110e2c  movs       r3, #0x50
00110e2e  movs       r2, #0
00110e30  mov        r1, r2
00110e32  mov        r0, sp
00110e34  bl         #0x111570
00110e38  cbnz       r0, #0x110e52
00110e3a  ldr        r0, [sp]
00110e3c  str.w      r0, [r4, #0x1c8]
00110e40  movw       r1, #0x86b
00110e44  ldr.w      r0, [r4, #0x1c8]
00110e48  cmp        r0, r1
00110e4a  bne        #0x110e52
00110e4c  adds       r0, r0, #4
00110e4e  str.w      r0, [r4, #0x1c8]
00110e52  str        r4, [r5]
00110e54  b          #0x110ed0
00110e56  movs       r3, #0x19
00110e58  movs       r2, #0
00110e5a  mov        r1, r2
00110e5c  ldr.w      r0, [r4, #0x174]
00110e60  bl         #0x111586
00110e64  cmp        r6, #1
00110e66  beq        #0x110e9a
00110e68  cmp        r6, #0xb
00110e6a  bne        #0x110ea4
00110e6c  mov.w      r0, #0x124
00110e70  ldr        r0, [r0, r4]
00110e72  str.w      r0, [r4, #0xb8]
00110e76  mov.w      r0, #0x128
00110e7a  ldr        r1, [r0, r4]
00110e7c  movs       r0, #0xc0
00110e7e  str        r1, [r0, r4]
00110e80  mov.w      r0, #0x12c
00110e84  ldr        r1, [r0, r4]
00110e86  movs       r0, #0xc4
00110e88  str        r1, [r0, r4]
00110e8a  movs       r3, #0
00110e8c  movs       r2, #0x18
00110e8e  add.w      r1, r4, #0xb8
00110e92  mov        r0, r7
00110e94  bl         #0x111586
00110e98  b          #0x110eb2
00110e9a  movs       r1, #0
00110e9c  mov        r0, r5
00110e9e  bl         #0x1115ca
00110ea2  b          #0x110ed0
00110ea4  mov        r2, r7
00110ea6  mov        r1, r6
00110ea8  mov        r0, r5
00110eaa  bl         #0x1115d4
00110eae  mov        r8, r0
00110eb0  nop        
00110eb2  nop        
00110eb4  movs       r0, #0xc8
00110eb6  ldr        r0, [r0, r4]
00110eb8  cbz        r0, #0x110ec0
00110eba  movs       r1, #3
00110ebc  movs       r0, #0xbc
00110ebe  str        r1, [r0, r4]
00110ec0  movs       r3, #0x1a
00110ec2  movs       r2, #0
00110ec4  mov        r1, r2
00110ec6  ldr.w      r0, [r4, #0x174]
00110eca  bl         #0x111586
00110ece  nop        
00110ed0  mov        r0, r8
00110ed2  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
00110ed6  movs       r0, r0
00110ed8  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00110edc  mov        r4, r0
00110ede  mov        r8, r1
00110ee0  mov        r6, r2
00110ee2  mov        r5, r3
00110ee4  movs       r7, #0
00110ee6  movs       r0, #0xe
00110ee8  str        r0, [sp]
00110eea  ldr        r1, [pc, #0x3d8]
00110eec  ldr        r3, [r5, #0x10]
00110eee  mov        r2, r6
00110ef0  ldr        r0, [r1, #0x44]
00110ef2  mov        r1, r4
00110ef4  bl         #0x111576
00110ef8  mov        r7, r0
00110efa  mov        r0, r7
00110efc  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
00110f00  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00110f04  mov        r4, r0
00110f06  mov.w      sb, #0
00110f0a  mov.w      r0, #0x130
00110f0e  ldr        r5, [r0, r4]
00110f10  mov.w      fp, #0
00110f14  mov.w      sl, #0x100
00110f18  mov.w      r8, #0
00110f1c  movs       r7, #0
00110f1e  ldr.w      r0, [r4, #0x1cc]
00110f22  cmp        r0, #1
00110f24  bne        #0x110f28
00110f26  movs       r7, #1
00110f28  ldr.w      r0, [r4, #0x1b8]
00110f2c  add.w      r1, r0, r0, lsr #31
00110f30  asrs       r6, r1, #1
00110f32  movs       r0, #0xb0
00110f34  ldr        r0, [r0, r4]
00110f36  cmp        r0, #0x18
00110f38  blt        #0x110f46
00110f3a  ldr.w      r0, [r4, #0x1b8]
00110f3e  asrs       r1, r0, #0x1f
00110f40  add.w      r1, r0, r1, lsr #30
00110f44  asrs       r6, r1, #2
00110f46  movs       r3, #0x15
00110f48  movs       r2, #0
00110f4a  mov        r1, r2
00110f4c  mov        r0, r2
00110f4e  bl         #0x111572
00110f52  str        r0, [r5]
00110f54  str.w      r0, [r4, #0x1bc]
00110f58  ldr        r0, [r4]
00110f5a  cmp        r0, #2
00110f5c  beq        #0x110f64
00110f5e  ldr        r0, [r4]
00110f60  cmp        r0, #1
00110f62  bne        #0x110f90
00110f64  ldr        r0, [r5, #0x10]
00110f66  cmp        r0, #2
00110f68  bne        #0x110f8a
00110f6a  movw       r1, #0x86b
00110f6e  ldr.w      r0, [r4, #0x1c8]
00110f72  cmp        r0, r1
00110f74  bne        #0x110f7c
00110f76  ldr        r0, [r5]
00110f78  str        r0, [r5, #4]
00110f7a  b          #0x110fa8
00110f7c  ldr        r0, [r5]
00110f7e  ldr.w      r1, [r4, #0x1b8]
00110f82  add        r0, r1
00110f84  str        r0, [r5, #4]
00110f86  movs       r7, #1
00110f88  b          #0x110fa8
00110f8a  ldr        r0, [r5]
00110f8c  str        r0, [r5, #4]
00110f8e  b          #0x110fa8
00110f90  ldr.w      r0, [r4, #0x1cc]
00110f94  cmp        r0, #1
00110f96  bne        #0x110fa4
00110f98  ldr        r0, [r5]
00110f9a  ldr.w      r1, [r4, #0x1b8]
00110f9e  add        r0, r1
00110fa0  str        r0, [r5, #4]
00110fa2  b          #0x110fa8
00110fa4  ldr        r0, [r5]
00110fa6  str        r0, [r5, #4]
00110fa8  ldr        r0, [r4, #0x3c]
00110faa  cmp        r0, #0
00110fac  beq        #0x111042
00110fae  sdiv       r0, r6, sl
00110fb2  mls        r0, sl, r0, r6
00110fb6  cbnz       r0, #0x11102e
00110fb8  ldr.w      r0, [r4, #0x1cc]
00110fbc  cmp        r0, #1
00110fbe  bne        #0x110fd8
00110fc0  movs       r0, #2
00110fc2  strh.w     r0, [sp, #8]
00110fc6  ldr        r0, [r4, #0x60]
00110fc8  cmp.w      r0, #0x3e80
00110fcc  ble        #0x110fe6
00110fce  movs       r0, #1
00110fd0  strh.w     r0, [sp, #8]
00110fd4  movs       r7, #0
00110fd6  b          #0x110fe6
00110fd8  movs       r0, #1
00110fda  strh.w     r0, [sp, #8]
00110fde  cbz        r7, #0x110fe6
00110fe0  movs       r0, #2
00110fe2  strh.w     r0, [sp, #8]
00110fe6  ldr        r0, [r5]
00110fe8  str        r0, [sp]
00110fea  ldr        r0, [r5, #4]
00110fec  str        r0, [sp, #4]
00110fee  sxth       r0, r6
00110ff0  strh.w     r0, [sp, #0xa]
00110ff4  ldrh       r0, [r5, #0x18]
00110ff6  sxth       r0, r0
00110ff8  strh.w     r0, [sp, #0xc]
00110ffc  ldr.w      r0, [r4, #0x310]
00111000  cbz        r0, #0x11100e
00111002  mov        r2, sp
00111004  movs       r1, #4
00111006  ldr.w      r0, [r4, #0x1c0]
0011100a  bl         #0x111596
0011100e  ldr.w      r0, [r4, #0x314]
00111012  cbz        r0, #0x111020
00111014  mov        r2, sp
00111016  movs       r1, #3
00111018  ldr.w      r0, [r4, #0x1c0]
0011101c  bl         #0x111596
00111020  cbz        r7, #0x11102e
00111022  lsls       r2, r6, #1
00111024  movs       r3, #0
00111026  ldrd       r1, r0, [r5]
0011102a  bl         #0x111586
0011102e  ldr        r0, [r5, #0x10]
00111030  cmp        r0, #2
00111032  bne        #0x11103c
00111034  cbnz       r7, #0x1110b4
00111036  ldr        r0, [r5]
00111038  str        r0, [r5, #4]
0011103a  b          #0x1110ce
0011103c  movs       r0, #0
0011103e  str        r0, [r5, #4]
00111040  b          #0x1110ce
00111042  ldr.w      r0, [r4, #0x318]
00111046  cbz        r0, #0x1110b6
00111048  ldr.w      r0, [r4, #0x1cc]
0011104c  cmp        r0, #1
0011104e  bne        #0x111068
00111050  movs       r0, #2
00111052  strh.w     r0, [sp, #8]
00111056  ldr        r0, [r4, #0x60]
00111058  cmp.w      r0, #0x3e80
0011105c  ble        #0x111076
0011105e  movs       r0, #1
00111060  strh.w     r0, [sp, #8]
00111064  movs       r7, #0
00111066  b          #0x111076
00111068  movs       r0, #1
0011106a  strh.w     r0, [sp, #8]
0011106e  cbz        r7, #0x111076
00111070  movs       r0, #2
00111072  strh.w     r0, [sp, #8]
00111076  mov.w      r0, #0x100
0011107a  strh.w     r0, [sp, #0xa]
0011107e  ldrh       r0, [r5, #0x18]
00111080  sxth       r0, r0
00111082  strh.w     r0, [sp, #0xc]
00111086  b          #0x1110aa
00111088  ldr        r0, [r5]
0011108a  add.w      r0, r0, r8, lsl #1
0011108e  str        r0, [sp]
00111090  ldr        r0, [r5, #4]
00111092  add.w      r0, r0, r8, lsl #1
00111096  str        r0, [sp, #4]
00111098  ldrsh.w    r0, [sp, #0xa]
0011109c  add        r8, r0
0011109e  mov        r2, sp
001110a0  movs       r1, #4
001110a2  ldr.w      r0, [r4, #0x1c4]
001110a6  bl         #0x111596
001110aa  cmp        r8, r6
001110ac  bge        #0x1110bc
001110ae  ldr.w      r0, [r4, #0x1c4]
001110b2  b          #0x1110b8
001110b4  b          #0x1110ce
001110b6  b          #0x1110bc
001110b8  cmp        r0, #0
001110ba  bne        #0x111088
001110bc  ldr        r0, [r5, #0x10]
001110be  cmp        r0, #2
001110c0  bne        #0x1110ca
001110c2  cbnz       r7, #0x1110ce
001110c4  ldr        r0, [r5]
001110c6  str        r0, [r5, #4]
001110c8  b          #0x1110ce
001110ca  movs       r0, #0
001110cc  str        r0, [r5, #4]
001110ce  ldr        r0, [r4, #4]
001110d0  cmp        r0, #1
001110d2  bne        #0x1110e2
001110d4  ldr.w      r2, [r4, #0x1b8]
001110d8  movs       r3, #0xd
001110da  ldrd       r0, r1, [r5]
001110de  bl         #0x111572
001110e2  movs       r0, #0xbc
001110e4  ldr        r0, [r0, r4]
001110e6  cmp        r0, #1
001110e8  bne        #0x11110e
001110ea  mov        sb, r0
001110ec  ldrb.w     r0, [r4, #0x1b4]
001110f0  cmp        r0, #3
001110f2  bne        #0x11110e
001110f4  ldr.w      r0, [r4, #0x1bc]
001110f8  cbz        r0, #0x11110e
001110fa  movs       r3, #0x16
001110fc  movs       r2, #0
001110fe  mov        r1, r2
00111100  ldr.w      r0, [r4, #0x1bc]
00111104  bl         #0x111572
00111108  movs       r0, #0
0011110a  str.w      r0, [r4, #0x1bc]
0011110e  mov        r0, sb
00111110  add        sp, #0x10
00111112  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00111116  push.w     {r4, r5, r6, r7, r8, lr}
0011111a  mov        r4, r0
0011111c  mov.w      r0, #0x138
00111120  ldr        r5, [r0, r4]
00111122  ldrb.w     r0, [r4, #0x1b4]
00111126  cmp        r0, #3
00111128  bne        #0x11114e
0011112a  movs       r0, #0
0011112c  str.w      r0, [r4, #0x154]
00111130  asrs       r0, r5, #9
00111132  str.w      r0, [r4, #0x158]
00111136  mov.w      r0, #0x134
0011113a  ldr        r0, [r0, r4]
0011113c  str.w      r0, [r4, #0x14c]
00111140  ldr.w      r0, [r4, #0x158]
00111144  adds       r0, r0, #1
00111146  str.w      r0, [r4, #0x150]
0011114a  pop.w      {r4, r5, r6, r7, r8, pc}
0011114e  mov.w      r0, #0x134
00111152  ldr        r7, [r0, r4]
00111154  ldr.w      r0, [r4, #0x160]
00111158  cbz        r0, #0x111196
0011115a  ldr.w      r0, [r4, #0x160]
0011115e  add        r0, r5
00111160  cmp.w      r0, #0x200
00111164  bge        #0x11116a
00111166  mov        r6, r5
00111168  b          #0x111172
0011116a  ldr.w      r0, [r4, #0x160]
0011116e  rsb.w      r6, r0, #0x200
00111172  add.w      r0, r4, #0x15c
00111176  ldm        r0, {r0, r1}
00111178  add.w      r8, r0, r1
0011117c  movs       r3, #0
0011117e  mov        r2, r6
00111180  mov        r1, r7
00111182  mov        r0, r8
00111184  bl         #0x111586
00111188  add        r7, r6
0011118a  ldr.w      r0, [r4, #0x160]
0011118e  add        r0, r6
00111190  str.w      r0, [r4, #0x160]
00111194  subs       r5, r5, r6
00111196  ldr.w      r0, [r4, #0x160]
0011119a  cmp.w      r0, #0x200
0011119e  bne        #0x1111d6
001111a0  add.w      r4, r4, #0x14c
001111a4  ldr        r1, [r4]
001111a6  ldr        r0, [r4, #0xc]
001111a8  add.w      r8, r1, r0, lsl #9
001111ac  movs       r3, #0
001111ae  mov.w      r2, #0x200
001111b2  mov        r0, r8
001111b4  ldr        r1, [r4, #0x10]
001111b6  bl         #0x111586
001111ba  movs       r0, #0
001111bc  str        r0, [r4, #0x14]
001111be  ldr        r0, [r4, #0xc]
001111c0  adds       r0, r0, #1
001111c2  str        r0, [r4, #0xc]
001111c4  ldr        r1, [r4, #4]
001111c6  ldr        r0, [r4, #0xc]
001111c8  sub.w      r4, r4, #0x14c
001111cc  cmp        r0, r1
001111ce  blt        #0x1111d6
001111d0  movs       r0, #0
001111d2  str.w      r0, [r4, #0x158]
001111d6  b          #0x111232
001111d8  cmp.w      r5, #0x200
001111dc  blt        #0x11121a
001111de  add.w      r4, r4, #0x14c
001111e2  ldr        r1, [r4]
001111e4  ldr        r0, [r4, #0xc]
001111e6  add.w      r8, r1, r0, lsl #9
001111ea  movs       r3, #0
001111ec  mov.w      r2, #0x200
001111f0  mov        r1, r7
001111f2  mov        r0, r8
001111f4  bl         #0x111586
001111f8  add.w      r7, r7, #0x200
001111fc  sub.w      r5, r5, #0x200
00111200  ldr        r0, [r4, #0xc]
00111202  adds       r0, r0, #1
00111204  str        r0, [r4, #0xc]
00111206  ldr        r1, [r4, #4]
00111208  ldr        r0, [r4, #0xc]
0011120a  sub.w      r4, r4, #0x14c
0011120e  cmp        r0, r1
00111210  blt        #0x111232
00111212  movs       r0, #0
00111214  str.w      r0, [r4, #0x158]
00111218  b          #0x111232
0011121a  ldr.w      r8, [r4, #0x15c]
0011121e  movs       r3, #0
00111220  mov        r2, r5
00111222  mov        r1, r7
00111224  mov        r0, r8
00111226  bl         #0x111586
0011122a  add        r7, r5
0011122c  str.w      r5, [r4, #0x160]
00111230  movs       r5, #0
00111232  cmp        r5, #0
00111234  bgt        #0x1111d8
00111236  nop        
00111238  b          #0x11114a
0011123a  push.w     {r4, r5, r6, r7, r8, lr}
0011123e  mov        r4, r0
00111240  add.w      r7, r4, #0x4c
00111244  mov.w      r8, #0
00111248  b          #0x1112b2
0011124a  ldr.w      r1, [r4, #0x14c]
0011124e  ldr.w      r0, [r4, #0x154]
00111252  add.w      r6, r1, r0, lsl #9
00111256  ldr        r0, [pc, #0x70]
00111258  ldr        r0, [r0]
0011125a  cbz        r0, #0x111266
0011125c  movs       r1, #1
0011125e  mov        r0, r6
00111260  ldr        r2, [pc, #0x64]
00111262  ldr        r2, [r2]
00111264  blx        r2
00111266  mov        r3, r7
00111268  mov.w      r2, #0x200
0011126c  movs       r1, #1
0011126e  mov        r0, r6
00111270  ldr.w      ip, [r7, #4]
00111274  blx        ip
00111276  mov        r5, r0
00111278  cbnz       r5, #0x11128c
0011127a  mov.w      r8, #-1
0011127e  movs       r3, #0xb
00111280  movs       r2, #2
00111282  mov        r1, r6
00111284  adr        r0, #0x44
00111286  bl         #0x111586
0011128a  b          #0x1112be
0011128c  ldr.w      r0, [r4, #0x154]
00111290  adds       r0, r0, #1
00111292  str.w      r0, [r4, #0x154]
00111296  ldr.w      r1, [r4, #0x150]
0011129a  ldr.w      r0, [r4, #0x154]
0011129e  cmp        r0, r1
001112a0  blt        #0x1112a8
001112a2  movs       r0, #0
001112a4  str.w      r0, [r4, #0x154]
001112a8  movs       r0, #0xcc
001112aa  ldr        r0, [r0, r4]
001112ac  adds       r0, r0, #1
001112ae  movs       r1, #0xcc
001112b0  str        r0, [r1, r4]
001112b2  add.w      r0, r4, #0x154
001112b6  ldm        r0, {r0, r1}
001112b8  cmp        r0, r1
001112ba  bne        #0x11124a
001112bc  nop        
001112be  mov        r0, r8
001112c0  pop.w      {r4, r5, r6, r7, r8, pc}
001112c4  ldrb       r4, [r2, #1]
001112c6  movs       r3, r2
001112c8  ldrb       r4, [r1, #1]
001112ca  movs       r3, r2
001112cc  strb       r7, [r6, #9]
001112ce  strb       r1, [r5, #0x11]
001112d0  ldrsh      r5, [r4, r5]
001112d2  ldrb       r2, [r4, #5]
001112d4  str        r4, [r6, #0x54]
001112d6  movs       r0, #0x73
001112d8  str        r4, [r5, #0x54]
001112da  movs       r0, #0x6e
001112dc  str        r2, [r7, #0x54]
001112de  ldr        r2, [r6, #0x74]
001112e0  movs       r0, #0x2c
001112e2  ldr        r1, [r5, #0x64]
001112e4  strb       r0, [r6, #0x15]
001112e6  movs       r0, #0x74
001112e8  str        r1, [r4, #0x44]
001112ea  subs       r2, #0x64
001112ec  movs       r0, r0
001112ee  movs       r0, r0
001112f0  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001112f4  mov        r4, r0
001112f6  movs       r7, #0
001112f8  mov.w      r0, #0x130
001112fc  ldr        r5, [r0, r4]
001112fe  movs       r0, #0
00111300  str.w      r0, [r4, #0x1bc]
00111304  nop        
00111306  movs       r3, #0x19
00111308  movs       r2, #0
0011130a  mov        r1, r2
0011130c  ldr.w      r0, [r4, #0x174]
00111310  bl         #0x111586
00111314  ldr.w      r0, [r4, #0x1a4]
00111318  cmp        r0, #1
0011131a  bne        #0x11131e
0011131c  b          #0x111518
0011131e  mov.w      sb, #1
00111322  movs       r0, #0xbc
00111324  ldr        r0, [r0, r4]
00111326  cmp        r0, #3
00111328  beq        #0x111330
0011132a  ldr.w      r0, [r4, #0x18c]
0011132e  cbnz       r0, #0x111332
00111330  b          #0x1114fc
00111332  movs       r7, #0
00111334  ldr.w      r0, [r4, #0x190]
00111338  cbz        r0, #0x11134c
0011133a  movs       r1, #2
0011133c  movs       r0, #0xbc
0011133e  str        r1, [r0, r4]
00111340  movs       r0, #0
00111342  str.w      r0, [r4, #0x190]
00111346  str.w      r0, [r4, #0x18c]
0011134a  b          #0x1114fc
0011134c  ldrb.w     r0, [r4, #0x1b4]
00111350  cmp        r0, #1
00111352  bne        #0x111362
00111354  mov        r0, r4
00111356  bl         #0x1115de
0011135a  mov        r7, r0
0011135c  mov.w      sl, #0x900
00111360  b          #0x11136e
00111362  mov        r0, r4
00111364  bl         #0x110f00
00111368  mov        r7, r0
0011136a  ldr.w      sl, [r4, #0x1b8]
0011136e  cbz        r7, #0x111372
00111370  b          #0x1114fc
00111372  mov.w      r8, #0
00111376  b          #0x1114d2
00111378  mov        r0, r4
0011137a  bl         #0x1115e8
0011137e  ldr.w      r0, [r4, #0xfc]
00111382  cbz        r0, #0x1113bc
00111384  movs       r1, #2
00111386  movs       r0, #0xbc
00111388  str        r1, [r0, r4]
0011138a  movs       r0, #0
0011138c  str.w      r0, [r4, #0x18c]
00111390  movs       r7, #0
00111392  ldrb.w     r0, [r4, #0x1b4]
00111396  cmp        r0, #3
00111398  bne        #0x1113b4
0011139a  ldr.w      r0, [r4, #0x1bc]
0011139e  cbz        r0, #0x1113b4
001113a0  movs       r3, #0x16
001113a2  movs       r2, #0
001113a4  mov        r1, r2
001113a6  ldr.w      r0, [r4, #0x1bc]
001113aa  bl         #0x111572
001113ae  movs       r0, #0
001113b0  str.w      r0, [r4, #0x1bc]
001113b4  movs       r0, #0
001113b6  str.w      r0, [r4, #0x31c]
001113ba  b          #0x1114fc
001113bc  ldr.w      r0, [r4, #0xf8]
001113c0  cbnz       r0, #0x1113ec
001113c2  ldrb.w     r0, [r4, #0x1b4]
001113c6  cmp        r0, #3
001113c8  bne        #0x1113e4
001113ca  ldr.w      r0, [r4, #0x1bc]
001113ce  cbz        r0, #0x1113e4
001113d0  movs       r3, #0x16
001113d2  movs       r2, #0
001113d4  mov        r1, r2
001113d6  ldr.w      r0, [r4, #0x1bc]
001113da  bl         #0x111572
001113de  movs       r0, #0
001113e0  str.w      r0, [r4, #0x1bc]
001113e4  movs       r0, #0
001113e6  str.w      r0, [r4, #0x31c]
001113ea  b          #0x1114fc
001113ec  add.w      r2, r4, #0x120
001113f0  movs       r1, #2
001113f2  ldr.w      r0, [r4, #0x1a0]
001113f6  bl         #0x111592
001113fa  mov        r7, r0
001113fc  ldr        r0, [r5, #0x18]
001113fe  cmp        r0, #0x18
00111400  blt        #0x111410
00111402  ldr        r0, [r5, #0x14]
00111404  lsls       r6, r0, #2
00111406  add        r8, r6
00111408  ldr        r0, [r5]
0011140a  add        r0, r6
0011140c  str        r0, [r5]
0011140e  b          #0x11141c
00111410  ldr        r0, [r5, #0x14]
00111412  lsls       r6, r0, #1
00111414  add        r8, r6
00111416  ldr        r0, [r5]
00111418  add        r0, r6
0011141a  str        r0, [r5]
0011141c  ldrb.w     r0, [r4, #0x1b4]
00111420  cmp        r0, #3
00111422  bne        #0x111442
00111424  cmp        r8, sl
00111426  blt        #0x111442
00111428  ldr.w      r0, [r4, #0x1bc]
0011142c  cbz        r0, #0x111442
0011142e  movs       r3, #0x16
00111430  movs       r2, #0
00111432  mov        r1, r2
00111434  ldr.w      r0, [r4, #0x1bc]
00111438  bl         #0x111572
0011143c  movs       r0, #0
0011143e  str.w      r0, [r4, #0x1bc]
00111442  cbz        r7, #0x11145a
00111444  movs       r3, #0xb
00111446  movs       r2, #2
00111448  mov        r1, r7
0011144a  adr        r0, #0xf8
0011144c  bl         #0x111586
00111450  mvn        r1, #3
00111454  movs       r0, #0xc8
00111456  str        r1, [r0, r4]
00111458  b          #0x11147e
0011145a  mov        r0, r4
0011145c  bl         #0x111116
00111460  mov        r0, r4
00111462  bl         #0x11123a
00111466  mov        r7, r0
00111468  cbz        r7, #0x11147e
0011146a  movs       r3, #0xb
0011146c  movs       r2, #2
0011146e  mov        r1, r7
00111470  adr        r0, #0xe4
00111472  bl         #0x111586
00111476  mvn        r1, #8
0011147a  movs       r0, #0xc8
0011147c  str        r1, [r0, r4]
0011147e  cbz        r7, #0x11148c
00111480  movs       r1, #3
00111482  movs       r0, #0xbc
00111484  str        r1, [r0, r4]
00111486  movs       r0, #0
00111488  str.w      r0, [r4, #0x18c]
0011148c  ldr        r0, [r4]
0011148e  cmp        r0, #2
00111490  beq        #0x111498
00111492  ldr        r0, [r4]
00111494  cmp        r0, #1
00111496  bne        #0x1114be
00111498  ldr        r0, [r5, #0x10]
0011149a  cmp        r0, #2
0011149c  bne        #0x1114b8
0011149e  movw       r1, #0x86b
001114a2  ldr.w      r0, [r4, #0x1c8]
001114a6  cmp        r0, r1
001114a8  bne        #0x1114b0
001114aa  ldr        r0, [r5]
001114ac  str        r0, [r5, #4]
001114ae  b          #0x1114d2
001114b0  ldr        r0, [r5, #4]
001114b2  add        r0, r6
001114b4  str        r0, [r5, #4]
001114b6  b          #0x1114d2
001114b8  movs       r0, #0
001114ba  str        r0, [r5, #4]
001114bc  b          #0x1114d2
001114be  ldr.w      r0, [r4, #0x1cc]
001114c2  cmp        r0, #1
001114c4  bne        #0x1114ce
001114c6  ldr        r0, [r5, #4]
001114c8  add        r0, r6
001114ca  str        r0, [r5, #4]
001114cc  b          #0x1114d2
001114ce  ldr        r0, [r5]
001114d0  str        r0, [r5, #4]
001114d2  cmp        r8, sl
001114d4  blt.w      #0x111378
001114d8  ldrb.w     r0, [r4, #0x1b4]
001114dc  cmp        r0, #3
001114de  bne        #0x1114fa
001114e0  ldr.w      r0, [r4, #0x1bc]
001114e4  cbz        r0, #0x1114fa
001114e6  movs       r3, #0x16
001114e8  movs       r2, #0
001114ea  mov        r1, r2
001114ec  ldr.w      r0, [r4, #0x1bc]
001114f0  bl         #0x111572
001114f4  movs       r0, #0
001114f6  str.w      r0, [r4, #0x1bc]
001114fa  nop        
001114fc  movs       r3, #0x1a
001114fe  movs       r2, #0
00111500  mov        r1, r2
00111502  ldr.w      r0, [r4, #0x174]
00111506  bl         #0x111586
0011150a  movs       r3, #0x31
0011150c  movs       r2, #0
0011150e  mov        r1, r2
00111510  mov        r0, sb
00111512  bl         #0x111570
00111516  b          #0x111306
00111518  movs       r0, #0
0011151a  str.w      r0, [r4, #0x1a4]
0011151e  movs       r3, #0x1a
00111520  movs       r2, #0
00111522  mov        r1, r2
00111524  ldr.w      r0, [r4, #0x174]
00111528  bl         #0x111586
0011152c  movs       r3, #0xc
0011152e  movs       r2, #0
00111530  mov        r1, r2
00111532  mov        r0, r2
00111534  bl         #0x111586
00111538  movs       r0, #0
0011153a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011153e  mov        r1, r0
00111540  movs       r0, #0
00111542  bx         lr
00111544  strb       r6, [r4, #9]
00111546  ldr        r1, [r4, #0x54]
00111548  movs       r0, #0x65
0011154a  ldr        r5, [r4, #0x64]
0011154c  ldr        r3, [r4, #0x74]
0011154e  str        r4, [r4, #0x54]
00111550  strb       r0, [r4, #8]
00111552  strb       r5, [r4, #0x11]
00111554  movs       r2, r7
00111556  movs       r0, r0
00111558  strb       r7, [r6, #9]
0011155a  strb       r1, [r5, #0x11]
0011155c  movs       r0, #0x65
0011155e  ldr        r2, [r4, #0x14]
00111560  strb       r4, [r6, #0xd]
00111562  strb       r4, [r6, #9]
00111564  str        r5, [r4, #0x14]
00111566  movs       r0, #0x6d
00111568  str        r2, [r6, #0x54]
0011156a  subs       r2, #0x74
0011156c  movs       r0, r0
0011156e  movs       r0, r0
00111570  svc        #0xf
00111572  svc        #0xb
00111574  svc        #0x41
00111576  svc        #0x11
00111578  svc        #6
0011157a  svc        #2
0011157c  svc        #0x41
0011157e  svc        #0x40
00111580  svc        #0x40
00111582  svc        #0x42
00111584  svc        #0x40
00111586  svc        #0x10
00111588  svc        #7
0011158a  svc        #9
0011158c  svc        #0xa
0011158e  svc        #8
00111590  svc        #1
00111592  svc        #0x41
00111594  svc        #0x43
00111596  svc        #0x45
00111598  svc        #0
0011159a  subs.w     r3, r2, #0x20
0011159e  bpl        #0x1115b6
001115a0  rsb.w      r3, r2, #0x20
001115a4  lsl.w      r1, r1, r2
001115a8  lsr.w      r3, r0, r3
001115ac  lsl.w      r0, r0, r2
001115b0  orr.w      r1, r1, r3
001115b4  bx         lr
001115b6  lsl.w      r1, r0, r3
001115ba  mov.w      r0, #0
001115be  bx         lr
001115c0  movw       ip, #0x2001
001115c4  movt       ip, #0x1900
001115c8  bx         ip
001115ca  movw       ip, #0x212d
001115ce  movt       ip, #0x1900
001115d2  bx         ip
001115d4  movw       ip, #0x2001
001115d8  movt       ip, #0x1904
001115dc  bx         ip
001115de  movw       ip, #0x2001
001115e2  movt       ip, #0x190e
001115e6  bx         ip
001115e8  movw       ip, #0x21dd
001115ec  movt       ip, #0x1906
001115f0  bx         ip
001115f2  movs       r0, r0
