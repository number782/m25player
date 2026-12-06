; MANAGER.AP  code seg file=0x2800..0x2a18 runtime=0x113600..0x113818 mode=arm32 insns=234 skipped=0
00113600  push       {r1, r2, r3, r4, r5, lr}
00113602  mov        r5, r0
00113604  movs       r3, #0x10
00113606  movs       r2, #0
00113608  mov        r1, r2
0011360a  mov        r0, r2
0011360c  bl         #0x113736
00113610  sxtb       r4, r0
00113612  adds       r0, r4, #1
00113614  cbnz       r0, #0x11361c
00113616  mov.w      r0, #-1
0011361a  pop        {r1, r2, r3, r4, r5, pc}
0011361c  ldr        r0, [pc, #0x48]
0011361e  str        r0, [sp]
00113620  str        r5, [sp, #4]
00113622  ldr        r0, [pc, #0x48]
00113624  ldr        r0, [r0]
00113626  str        r0, [sp, #8]
00113628  movs       r3, #0x33
0011362a  movs       r2, #0
0011362c  mov        r1, r2
0011362e  mov        r0, r2
00113630  bl         #0x113720
00113634  movs       r3, #0xd
00113636  mov        r2, r4
00113638  ldr        r0, [pc, #0x34]
0011363a  ldrb       r1, [r0]
0011363c  mov        r0, sp
0011363e  bl         #0x113736
00113642  cmp        r0, #0
00113644  bge        #0x113664
00113646  movs       r3, #0x11
00113648  movs       r2, #0
0011364a  mov        r1, r2
0011364c  mov        r0, r4
0011364e  bl         #0x113736
00113652  movs       r3, #0x34
00113654  movs       r2, #0
00113656  mov        r1, r2
00113658  mov        r0, r2
0011365a  bl         #0x113720
0011365e  mov.w      r0, #-1
00113662  b          #0x11361a
00113664  movs       r0, #0
00113666  b          #0x11361a
00113668  adds       r6, #0x75
0011366a  movs       r1, r2
0011366c  subs       r0, #0x18
0011366e  movs       r1, r2
00113670  subs       r0, #0x1c
00113672  movs       r1, r2
00113674  push       {r4, r5, r6, lr}
00113676  mov        r4, r0
00113678  movs       r1, #0
0011367a  mov        r0, r4
0011367c  bl         #0x1137f8
00113680  sxtb       r5, r0
00113682  movs       r3, #0xe
00113684  movs       r2, #0
00113686  mov        r1, r2
00113688  mov        r0, r5
0011368a  bl         #0x113736
0011368e  movs       r0, #0
00113690  pop        {r4, r5, r6, pc}
00113692  movs       r0, r0
00113694  sub        sp, #0x20
00113696  movs       r5, #0
00113698  b          #0x113716
0011369a  ldr        r0, [pc, #0x7c]
0011369c  ldr        r0, [r0, #0x1c]
0011369e  orr        r0, r0, #1
001136a2  ldr        r1, [pc, #0x74]
001136a4  str        r0, [r1, #0x1c]
001136a6  movs       r3, #0x19
001136a8  movs       r2, #0
001136aa  add        r1, sp, #0x10
001136ac  mov        r0, r2
001136ae  bl         #0x113720
001136b2  cbnz       r0, #0x1136ba
001136b4  add        r0, sp, #0x10
001136b6  bl         #0x113802
001136ba  ldr        r0, [pc, #0x60]
001136bc  ldrb       r0, [r0, #0xc]
001136be  cbnz       r0, #0x113708
001136c0  adds       r0, r5, #1
001136c2  uxtb       r5, r0
001136c4  cmp        r5, #0x3c
001136c6  blt        #0x11370a
001136c8  b          #0x1136e2
001136ca  movs       r3, #0xf
001136cc  movs       r2, #0
001136ce  mov        r1, r2
001136d0  add        r0, sp, #0xc
001136d2  bl         #0x113736
001136d6  mov        r4, r0
001136d8  cmp        r4, #0
001136da  blt        #0x1136e2
001136dc  cmp        r4, #0xf
001136de  beq        #0x1136e2
001136e0  b          #0x1136e4
001136e2  b          #0x1136ca
001136e4  nop        
001136e6  movs       r1, #0x10
001136e8  mov        r0, sp
001136ea  bl         #0x11380c
001136ee  movs       r3, #3
001136f0  movs       r2, #0
001136f2  mov        r1, r2
001136f4  mov        r0, r2
001136f6  bl         #0x113720
001136fa  movs       r3, #0
001136fc  mov        r2, r3
001136fe  mov        r1, r3
00113700  mov        r0, sp
00113702  bl         #0x113720
00113706  b          #0x11370a
00113708  movs       r5, #0
0011370a  movs       r3, #0x31
0011370c  movs       r2, #0
0011370e  mov        r1, r2
00113710  movs       r0, #5
00113712  bl         #0x113720
00113716  b          #0x11369a
00113718  movs       r0, r0
0011371a  stm        r0!, {r0, r1}
0011371c  cmp        r7, #0x8c
0011371e  movs       r0, r4
00113720  svc        #0xf
00113722  svc        #0xb
00113724  svc        #0x41
00113726  svc        #0x11
00113728  svc        #6
0011372a  svc        #2
0011372c  svc        #0x41
0011372e  svc        #0x40
00113730  svc        #0x40
00113732  svc        #0x42
00113734  svc        #0x40
00113736  svc        #0x10
00113738  svc        #7
0011373a  svc        #9
0011373c  svc        #0xa
0011373e  svc        #8
00113740  svc        #1
00113742  svc        #0x41
00113744  svc        #0x43
00113746  svc        #0x45
00113748  svc        #0
0011374a  movs       r0, r0
0011374c  ldr        r0, [pc, #0x28]
0011374e  ldrb       r1, [r0, #0xc]
00113750  ldr        r2, [pc, #0x28]
00113752  strb       r1, [r2]
00113754  mov        r1, r2
00113756  ldrb       r1, [r1]
00113758  cmp        r1, #0xff
0011375a  beq        #0x11376c
0011375c  mov.w      r1, #0x880
00113760  ldrb       r2, [r2]
00113762  ldr        r3, [pc, #0x1c]
00113764  add.w      r2, r3, r2, lsl #2
00113768  str        r1, [r2, #4]
0011376a  b          #0x113774
0011376c  mov.w      r1, #0x880
00113770  ldr        r2, [pc, #0x10]
00113772  str        r1, [r2]
00113774  bx         lr
00113776  movs       r0, r0
00113778  ldrb       r0, [r0, #0x1f]
0011377a  movs       r0, r4
0011377c  subs       r0, #0x1d
0011377e  movs       r1, r2
00113780  movs       r0, r0
00113782  stm        r0!, {r2, r3, r4}
00113784  lsls       r4, r0, #0xc
00113786  stm        r0!, {r2, r3, r4}
00113788  push       {r4, r5, r6, r7, lr}
0011378a  mov        r3, r0
0011378c  mov        r4, r1
0011378e  mov        r5, r2
00113790  mov.w      r1, #-1
00113794  ldr        r0, [pc, #0x50]
00113796  ldrb       r0, [r0]
00113798  cmp        r0, #0xff
0011379a  beq        #0x1137d0
0011379c  ldr        r6, [pc, #0x48]
0011379e  ldrb       r2, [r6]
001137a0  asrs       r6, r2, #0x1f
001137a2  add.w      r6, r2, r6, lsr #27
001137a6  asrs       r6, r6, #5
001137a8  ldr        r7, [pc, #0x40]
001137aa  add.w      r6, r7, r6, lsl #2
001137ae  ldr.w      r6, [r6, #0x230]
001137b2  ldr        r7, [pc, #0x34]
001137b4  ldrb       r0, [r7]
001137b6  asrs       r7, r0, #0x1f
001137b8  add.w      r7, r0, r7, lsr #27
001137bc  asrs       r7, r7, #5
001137be  sub.w      ip, r0, r7, lsl #5
001137c2  movs       r7, #1
001137c4  lsl.w      r7, r7, ip
001137c8  ands       r6, r7
001137ca  cbnz       r6, #0x1137dc
001137cc  movs       r1, #0
001137ce  b          #0x1137dc
001137d0  ldr        r0, [pc, #0x1c]
001137d2  ldr        r0, [r0]
001137d4  and        r0, r0, #0x10000
001137d8  cbnz       r0, #0x1137dc
001137da  movs       r1, #0
001137dc  cbz        r1, #0x1137e4
001137de  movs       r0, #0
001137e0  ldr        r2, [pc, #0x10]
001137e2  strb       r0, [r2]
001137e4  mov        r0, r1
001137e6  pop        {r4, r5, r6, r7, pc}
001137e8  subs       r0, #0x1d
001137ea  movs       r1, r2
001137ec  movs       r0, r0
001137ee  stm        r0!, {r2, r3, r4}
001137f0  lsls       r4, r0, #0xc
001137f2  stm        r0!, {r2, r3, r4}
001137f4  cmp        r6, #0x7d
001137f6  movs       r0, r4
001137f8  movw       ip, #0x7501
001137fc  movt       ip, #0x1e03
00113800  bx         ip
00113802  movw       ip, #0x7501
00113806  movt       ip, #0x1e0d
0011380a  bx         ip
0011380c  movw       ip, #0x7501
00113810  movt       ip, #0x1e0b
00113814  bx         ip
00113816  movs       r0, r0
