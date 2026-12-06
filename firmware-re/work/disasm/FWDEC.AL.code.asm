; FWDEC.AL  code seg file=0x800..0x1f10 runtime=0x303600..0x304d10 mode=arm32 insns=2235 skipped=0
; export=0x304d08 init=0x15800001 exit=0x15800005 data=0x133800..0x133cc0 extra(file off,size)=0x2800,0x0
00303600  svc        #0xf
00303602  svc        #0xb
00303604  svc        #0x41
00303606  svc        #0x11
00303608  svc        #6
0030360a  svc        #2
0030360c  svc        #0x41
0030360e  svc        #0x40
00303610  svc        #0x40
00303612  svc        #0x42
00303614  svc        #0x40
00303616  svc        #0x10
00303618  svc        #7
0030361a  svc        #9
0030361c  svc        #0xa
0030361e  svc        #8
00303620  svc        #1
00303622  svc        #0x41
00303624  svc        #0x43
00303626  svc        #0x45
00303628  svc        #0
0030362a  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
0030362e  mov        r8, r0
00303630  movs       r4, #0
00303632  mov        sb, r3
00303634  mov        r7, r2
00303636  mov        r5, r1
00303638  strb       r4, [r3]
0030363a  adds       r0, r0, #4
0030363c  bl         #0x3037d4
00303640  cmp        r0, #0
00303642  itt        ne
00303644  movne      r0, #0xb
00303646  popne.w    {r3, r4, r5, r6, r7, r8, sb, pc}
0030364a  movs       r6, #1
0030364c  strb.w     r6, [sb]
00303650  mov.w      r2, #0x128
00303654  mov        r1, r8
00303656  mov        r0, r7
00303658  bl         #0x304520
0030365c  movw       r0, #0x38a
00303660  str        r0, [sp]
00303662  addw       r1, r8, #0x38a
00303666  mov        r0, r5
00303668  bl         #0x304cdc
0030366c  ldr        r0, [sp]
0030366e  movs       r2, #0x1e
00303670  adds       r0, r0, #5
00303672  str        r0, [sp]
00303674  ldr        r0, [r5, #8]
00303676  str        r4, [r0]
00303678  str        r4, [r0, #4]
0030367a  str        r4, [r0, #8]
0030367c  str        r4, [r0, #0xc]
0030367e  str        r4, [r0, #0x10]
00303680  str        r4, [r0, #0x14]
00303682  str        r4, [r0, #0x18]
00303684  str        r4, [r0, #0x1c]
00303686  ldr        r0, [r5, #0xc]
00303688  str        r4, [r0]
0030368a  str        r4, [r0, #4]
0030368c  str        r4, [r0, #8]
0030368e  str        r4, [r0, #0xc]
00303690  str        r4, [r0, #0x10]
00303692  str        r4, [r0, #0x14]
00303694  str        r4, [r0, #0x18]
00303696  str        r4, [r0, #0x1c]
00303698  ldr        r0, [sp]
0030369a  add.w      r1, r8, r0
0030369e  ldr        r0, [r5, #8]
003036a0  bl         #0x304520
003036a4  ldr        r0, [sp]
003036a6  movs       r2, #0x1e
003036a8  adds       r0, #0x1e
003036aa  add.w      r1, r8, r0
003036ae  str        r0, [sp]
003036b0  ldr        r0, [r5, #0xc]
003036b2  bl         #0x304520
003036b6  ldr        r0, [sp]
003036b8  add.w      r1, r0, #0x1e
003036bc  add.w      r0, r8, r1
003036c0  str        r1, [sp]
003036c2  ldr        r2, [r0]
003036c4  str        r2, [r5, #0x10]
003036c6  ldr        r2, [r0, #4]
003036c8  str        r2, [r5, #0x14]
003036ca  ldr        r2, [r0, #8]
003036cc  str        r2, [r5, #0x18]
003036ce  ldr        r0, [r0, #0xc]
003036d0  str        r0, [r5, #0x1c]
003036d2  add.w      r0, r1, #0x21
003036d6  str        r0, [sp]
003036d8  add        r0, r8
003036da  movs       r2, #2
003036dc  ldr        r1, [r0]
003036de  str.w      r1, [r5, #0x31]
003036e2  ldr        r1, [r0, #4]
003036e4  str.w      r1, [r5, #0x35]
003036e8  ldr        r1, [r0, #8]
003036ea  str.w      r1, [r5, #0x39]
003036ee  ldr        r1, [r0, #0xc]
003036f0  str.w      r1, [r5, #0x3d]
003036f4  ldr        r1, [r0, #0x10]
003036f6  str.w      r1, [r5, #0x41]
003036fa  ldrb       r0, [r0, #0x14]
003036fc  strb.w     r0, [r5, #0x45]
00303700  mov        r1, sp
00303702  add.w      r0, r7, #0x11e
00303706  str        r6, [sp]
00303708  bl         #0x304536
0030370c  cmp        r0, #0
0030370e  it         ne
00303710  movne      r0, #0x18
00303712  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
00303716  push       {r4, r5, r6, r7}
00303718  movw       r3, #0x6667
0030371c  smulbb     r3, r1, r3
00303720  asr.w      ip, r3, #0x13
00303724  sub.w      r3, ip, r3, asr #31
00303728  ands       r5, r3, #0xff
0030372c  mov.w      r3, #0
00303730  str        r3, [r2]
00303732  str        r3, [r2, #4]
00303734  str        r3, [r2, #8]
00303736  str        r3, [r2, #0xc]
00303738  str        r3, [r2, #0x10]
0030373a  mov        ip, r3
0030373c  beq        #0x303764
0030373e  movs       r3, #0
00303740  add.w      r4, ip, ip, lsl #2
00303744  add.w      r7, r3, r4, lsl #2
00303748  ldrb       r6, [r2, r3]
0030374a  ldrb       r7, [r0, r7]
0030374c  eors       r6, r7
0030374e  strb       r6, [r2, r3]
00303750  adds       r3, r3, #1
00303752  uxtb       r3, r3
00303754  cmp        r3, #0x14
00303756  blo        #0x303744
00303758  add.w      r3, ip, #1
0030375c  and        ip, r3, #0xff
00303760  cmp        ip, r5
00303762  blo        #0x30373e
00303764  rsbs       r3, r5, #0
00303766  add.w      r3, r3, r3, lsl #2
0030376a  add.w      r1, r1, r3, lsl #2
0030376e  ands       r3, r1, #0xff
00303772  mov.w      r1, #0
00303776  it         ne
00303778  addne.w    ip, r5, r5, lsl #2
0030377c  beq        #0x303792
0030377e  add.w      r5, r1, ip, lsl #2
00303782  ldrb       r4, [r2, r1]
00303784  ldrb       r5, [r0, r5]
00303786  eors       r4, r5
00303788  strb       r4, [r2, r1]
0030378a  adds       r1, r1, #1
0030378c  uxtb       r1, r1
0030378e  cmp        r3, r1
00303790  bhi        #0x30377e
00303792  movs       r0, #0
00303794  ldrb       r1, [r2, r0]
00303796  mvns       r1, r1
00303798  strb       r1, [r2, r0]
0030379a  adds       r0, r0, #1
0030379c  uxtb       r0, r0
0030379e  cmp        r0, #0x14
003037a0  blo        #0x303794
003037a2  pop        {r4, r5, r6, r7}
003037a4  bx         lr
003037a6  push       {r4, lr}
003037a8  sub        sp, #0x18
003037aa  movs       r3, #0
003037ac  mov        ip, r2
003037ae  mov        r4, r1
003037b0  str        r3, [sp]
003037b2  str        r3, [sp, #4]
003037b4  str        r3, [sp, #8]
003037b6  str        r3, [sp, #0xc]
003037b8  mov        r2, sp
003037ba  mov        r1, ip
003037bc  str        r3, [sp, #0x10]
003037be  bl         #0x303716
003037c2  movs       r2, #0x14
003037c4  mov        r1, r4
003037c6  mov        r0, sp
003037c8  bl         #0x304536
003037cc  add        sp, #0x18
003037ce  uxtb       r0, r0
003037d0  pop        {r4, pc}
003037d2  movs       r0, r0
003037d4  push       {r4, r5, r6, r7, lr}
003037d6  ldrb.w     r1, [r0, #0x3e6]
003037da  ldr.w      ip, [pc, #0x74]
003037de  and        r1, r1, #0x1f
003037e2  sub        sp, #0x24
003037e4  add.w      r5, ip, r1, lsl #5
003037e8  movs       r1, #0
003037ea  mov        r4, sp
003037ec  adds       r3, r0, r1
003037ee  ldrb       r6, [r5, r1]
003037f0  ldrb.w     r2, [r3, #0x3e8]
003037f4  eors       r2, r6
003037f6  strb       r2, [r4, r1]
003037f8  adds       r1, r1, #1
003037fa  uxtb       r1, r1
003037fc  strb.w     r2, [r3, #0x3e8]
00303800  cmp        r1, #0x14
00303802  blo        #0x3037ec
00303804  movs       r1, #0x14
00303806  adds       r2, r4, r1
00303808  ldrb       r2, [r2, #-0x14]
0030380c  strb       r2, [r4, r1]
0030380e  adds       r1, r1, #1
00303810  uxtb       r1, r1
00303812  cmp        r1, #0x20
00303814  blo        #0x303806
00303816  movs       r3, #0
00303818  lsls       r5, r3, #5
0030381a  movs       r1, #0
0030381c  adds       r2, r5, r1
0030381e  sxth       r2, r2
00303820  ldrb       r6, [r4, r1]
00303822  ldrb.w     r7, [ip, r2]
00303826  adds       r1, r1, #1
00303828  eors       r6, r7
0030382a  ldrb       r7, [r0, r2]
0030382c  uxtb       r1, r1
0030382e  eors       r6, r7
00303830  strb       r6, [r0, r2]
00303832  cmp        r1, #0x20
00303834  blo        #0x30381c
00303836  adds       r1, r3, #1
00303838  uxtb       r3, r1
0030383a  cmp        r3, #0x1f
0030383c  blo        #0x303818
0030383e  add.w      r1, r0, #0x3e8
00303842  movw       r2, #0x3e9
00303846  subs       r0, r0, #1
00303848  bl         #0x3037a6
0030384c  add        sp, #0x24
0030384e  pop        {r4, r5, r6, r7, pc}
00303850  subs       r0, #0
00303852  movs       r3, r2
00303854  push       {r4, r5, r6}
00303856  movs       r3, #0
00303858  strb       r3, [r2, r3]
0030385a  adds       r3, r3, #1
0030385c  sxth       r3, r3
0030385e  cmp.w      r3, #0x100
00303862  blt        #0x303858
00303864  movs       r3, #0
00303866  strb.w     r3, [r2, #0x100]
0030386a  strb.w     r3, [r2, #0x101]
0030386e  mov        r4, r3
00303870  mov        ip, r3
00303872  ldrb       r6, [r0, r4]
00303874  ldrb       r5, [r2, r3]
00303876  adds       r4, r4, #1
00303878  add        r6, r5
0030387a  add        ip, r6
0030387c  and        ip, ip, #0xff
00303880  ldrb.w     r6, [r2, ip]
00303884  strb       r6, [r2, r3]
00303886  strb.w     r5, [r2, ip]
0030388a  sdiv       r5, r4, r1
0030388e  mls        r4, r1, r5, r4
00303892  adds       r3, r3, #1
00303894  sxth       r3, r3
00303896  uxtb       r4, r4
00303898  cmp.w      r3, #0x100
0030389c  blt        #0x303872
0030389e  pop        {r4, r5, r6}
003038a0  bx         lr
003038a2  push       {r4, r5, r6, r7}
003038a4  ldrb.w     r3, [r2, #0x100]
003038a8  ldrb.w     r4, [r2, #0x101]
003038ac  mov.w      ip, #0
003038b0  cmp        r1, #0
003038b2  ble        #0x3038de
003038b4  adds       r3, r3, #1
003038b6  uxtb       r3, r3
003038b8  ldrb       r5, [r2, r3]
003038ba  add        r4, r5
003038bc  uxtb       r4, r4
003038be  ldrb       r7, [r2, r4]
003038c0  strb       r7, [r2, r3]
003038c2  strb       r5, [r2, r4]
003038c4  ldrb       r6, [r2, r3]
003038c6  ldrb.w     r7, [r0, ip]
003038ca  add        r5, r6
003038cc  uxtb       r5, r5
003038ce  ldrb       r5, [r2, r5]
003038d0  eors       r5, r7
003038d2  strb.w     r5, [r0, ip]
003038d6  add.w      ip, ip, #1
003038da  cmp        r1, ip
003038dc  bgt        #0x3038b4
003038de  strb.w     r3, [r2, #0x100]
003038e2  strb.w     r4, [r2, #0x101]
003038e6  pop        {r4, r5, r6, r7}
003038e8  bx         lr
003038ea  push.w     {r4, r5, r6, r7, r8, sb}
003038ee  movs       r4, #0
003038f0  ldr.w      ip, [sp, #0x18]
003038f4  strb.w     r4, [ip, r4]
003038f8  adds       r4, r4, #1
003038fa  sxth       r4, r4
003038fc  cmp.w      r4, #0x100
00303900  blt        #0x3038f4
00303902  movs       r4, #0
00303904  strb.w     r4, [ip, #0x100]
00303908  strb.w     r4, [ip, #0x101]
0030390c  mov        r6, r4
0030390e  mov        r5, r4
00303910  ldrb.w     r8, [r0, r6]
00303914  ldrb.w     r7, [ip, r4]
00303918  adds       r6, r6, #1
0030391a  add        r8, r7
0030391c  add        r5, r8
0030391e  uxtb       r5, r5
00303920  ldrb.w     sb, [ip, r5]
00303924  strb.w     sb, [ip, r4]
00303928  strb.w     r7, [ip, r5]
0030392c  sdiv       r7, r6, r1
00303930  mls        r6, r1, r7, r6
00303934  adds       r4, r4, #1
00303936  sxth       r4, r4
00303938  uxtb       r6, r6
0030393a  cmp.w      r4, #0x100
0030393e  blt        #0x303910
00303940  ldrb.w     r0, [ip, #0x100]
00303944  ldrb.w     r4, [ip, #0x101]
00303948  movs       r1, #0
0030394a  cmp        r3, #0
0030394c  ble        #0x30397e
0030394e  adds       r0, r0, #1
00303950  uxtb       r0, r0
00303952  ldrb.w     r5, [ip, r0]
00303956  add        r4, r5
00303958  uxtb       r4, r4
0030395a  ldrb.w     r7, [ip, r4]
0030395e  strb.w     r7, [ip, r0]
00303962  strb.w     r5, [ip, r4]
00303966  ldrb.w     r6, [ip, r0]
0030396a  ldrb       r7, [r2, r1]
0030396c  add        r5, r6
0030396e  uxtb       r5, r5
00303970  ldrb.w     r5, [ip, r5]
00303974  eors       r5, r7
00303976  strb       r5, [r2, r1]
00303978  adds       r1, r1, #1
0030397a  cmp        r3, r1
0030397c  bgt        #0x30394e
0030397e  strb.w     r0, [ip, #0x100]
00303982  strb.w     r4, [ip, #0x101]
00303986  pop.w      {r4, r5, r6, r7, r8, sb}
0030398a  bx         lr
0030398c  push       {r3, lr}
0030398e  ldr.w      ip, [sp, #8]
00303992  str.w      ip, [sp]
00303996  bl         #0x3038ea
0030399a  pop        {r3, pc}
0030399c  push       {r4, r5, r6, lr}
0030399e  sub        sp, #0x28
003039a0  mov        r5, r3
003039a2  mov        r6, r2
003039a4  mov        r3, r1
003039a6  movs       r2, #0x20
003039a8  add        r1, sp, #8
003039aa  ldr        r4, [sp, #0x38]
003039ac  bl         #0x304552
003039b0  mov        r3, r5
003039b2  mov        r2, r6
003039b4  movs       r1, #0x20
003039b6  add        r0, sp, #8
003039b8  str        r4, [sp]
003039ba  bl         #0x3038ea
003039be  add        sp, #0x28
003039c0  pop        {r4, r5, r6, pc}
003039c2  movs       r0, r0
003039c4  mov        ip, r0
003039c6  movs       r0, #0
003039c8  movs       r2, #0xf
003039ca  cmp        r1, #1
003039cc  it         eq
003039ce  moveq      r2, #7
003039d0  cmp        r2, #0
003039d2  it         lt
003039d4  bxlt       lr
003039d6  ldr.w      r3, [ip, r2, lsl #2]
003039da  cbz        r3, #0x3039f6
003039dc  lsls       r0, r2, #5
003039de  movs       r1, #0x1f
003039e0  movs       r2, #1
003039e2  lsl.w      ip, r2, r1
003039e6  tst.w      r3, ip
003039ea  beq        #0x3039f0
003039ec  add        r0, r1
003039ee  bx         lr
003039f0  subs       r1, r1, #1
003039f2  bpl        #0x3039e2
003039f4  bx         lr
003039f6  subs       r2, r2, #1
003039f8  bpl        #0x3039d6
003039fa  bx         lr
003039fc  push       {r4}
003039fe  movs       r4, #0
00303a00  movs       r2, #7
00303a02  ldr.w      r3, [r0, r2, lsl #2]
00303a06  ldr.w      ip, [r1, r2, lsl #2]
00303a0a  cmp        r3, ip
00303a0c  bls        #0x303a14
00303a0e  mov.w      r4, #1
00303a12  b          #0x303a20
00303a14  bhs        #0x303a1c
00303a16  mov.w      r4, #0xff
00303a1a  b          #0x303a20
00303a1c  subs       r2, r2, #1
00303a1e  bpl        #0x303a02
00303a20  mov        r0, r4
00303a22  pop        {r4}
00303a24  bx         lr
00303a26  movs       r2, #0
00303a28  ldr.w      r3, [r1, r2, lsl #2]
00303a2c  str.w      r3, [r0, r2, lsl #2]
00303a30  adds       r2, r2, #1
00303a32  cmp        r2, #8
00303a34  blt        #0x303a28
00303a36  bx         lr
00303a38  movs       r2, #0
00303a3a  cmp        r1, #0
00303a3c  ite        gt
00303a3e  movgt      r3, #0
00303a40  bxle       lr
00303a42  str.w      r3, [r0, r2, lsl #2]
00303a46  adds       r2, r2, #1
00303a48  cmp        r1, r2
00303a4a  bgt        #0x303a42
00303a4c  bx         lr
00303a4e  push       {r4}
00303a50  movs       r3, #0
00303a52  ldr.w      ip, [r1, r3, lsl #2]
00303a56  ldr.w      r4, [r2, r3, lsl #2]
00303a5a  eor.w      ip, ip, r4
00303a5e  str.w      ip, [r0, r3, lsl #2]
00303a62  adds       r3, r3, #1
00303a64  cmp        r3, #0x10
00303a66  blt        #0x303a52
00303a68  pop        {r4}
00303a6a  bx         lr
00303a6c  movs       r2, #0
00303a6e  ldr.w      r3, [r0, r2, lsl #2]
00303a72  ldr.w      ip, [r1, r2, lsl #2]
00303a76  str.w      ip, [r0, r2, lsl #2]
00303a7a  str.w      r3, [r1, r2, lsl #2]
00303a7e  adds       r2, r2, #1
00303a80  cmp        r2, #8
00303a82  blt        #0x303a6e
00303a84  bx         lr
00303a86  asrs       r2, r1, #0x1f
00303a88  add.w      r3, r1, r2, lsr #27
00303a8c  asrs       r2, r3, #5
00303a8e  push       {r4, r5, r6, r7}
00303a90  bic        r3, r3, #0x1f
00303a94  sub.w      ip, r1, r3
00303a98  movs       r1, #1
00303a9a  lsl.w      r1, r1, ip
00303a9e  subs       r6, r1, #1
00303aa0  movs       r1, #7
00303aa2  adds       r4, r1, r2
00303aa4  ldr.w      r3, [r0, r1, lsl #2]
00303aa8  str.w      r3, [r0, r4, lsl #2]
00303aac  subs       r1, r1, #1
00303aae  bpl        #0x303aa2
00303ab0  movs       r1, #0
00303ab2  cmp        r2, #0
00303ab4  it         gt
00303ab6  movgt      r3, #0
00303ab8  ble        #0x303ac4
00303aba  str.w      r3, [r0, r1, lsl #2]
00303abe  adds       r1, r1, #1
00303ac0  cmp        r2, r1
00303ac2  bgt        #0x303aba
00303ac4  add.w      r4, r2, #8
00303ac8  movs       r2, #0
00303aca  rsb.w      r7, ip, #0x20
00303ace  mov        r1, r2
00303ad0  cmp        r4, #0
00303ad2  itt        le
00303ad4  pople      {r4, r5, r6, r7}
00303ad6  bxle       lr
00303ad8  ldr.w      r3, [r0, r1, lsl #2]
00303adc  lsr.w      r5, r3, r7
00303ae0  lsl.w      r3, r3, ip
00303ae4  orrs       r2, r3
00303ae6  str.w      r2, [r0, r1, lsl #2]
00303aea  ands       r5, r6
00303aec  adds       r1, r1, #1
00303aee  mov        r2, r5
00303af0  cmp        r1, r4
00303af2  blt        #0x303ad8
00303af4  cmp        r2, #0
00303af6  it         ne
00303af8  strne.w    r5, [r0, r4, lsl #2]
00303afc  pop        {r4, r5, r6, r7}
00303afe  bx         lr
00303b00  push       {r4, r5, r6, r7, lr}
00303b02  mov        r4, r0
00303b04  ldr        r2, [pc, #0x3d8]
00303b06  movs       r0, #0
00303b08  mov.w      ip, #0x10
00303b0c  mov        r3, r0
00303b0e  str.w      r3, [r2, r0, lsl #2]
00303b12  adds       r0, r0, #1
00303b14  cmp        r0, ip
00303b16  blt        #0x303b0e
00303b18  mov        r2, r4
00303b1a  mov.w      ip, #8
00303b1e  movs       r0, #0
00303b20  str.w      r3, [r2, r0, lsl #2]
00303b24  adds       r0, r0, #1
00303b26  cmp        r0, ip
00303b28  blt        #0x303b20
00303b2a  movs       r5, #1
00303b2c  ldr        r2, [pc, #0x3b4]
00303b2e  mov.w      ip, #8
00303b32  movs       r0, #0
00303b34  str        r5, [r4]
00303b36  str.w      r3, [r2, r0, lsl #2]
00303b3a  adds       r0, r0, #1
00303b3c  cmp        r0, ip
00303b3e  blt        #0x303b36
00303b40  ldr        r2, [pc, #0x3a4]
00303b42  movs       r0, #0
00303b44  ldr.w      r3, [r1, r0, lsl #2]
00303b48  str.w      r3, [r2, r0, lsl #2]
00303b4c  adds       r0, r0, #1
00303b4e  cmp        r0, #8
00303b50  blt        #0x303b44
00303b52  ldr        r1, [pc, #0x398]
00303b54  ldr        r2, [pc, #0x398]
00303b56  movs       r0, #0
00303b58  ldr.w      r3, [r2, r0, lsl #2]
00303b5c  str.w      r3, [r1, r0, lsl #2]
00303b60  adds       r0, r0, #1
00303b62  cmp        r0, #8
00303b64  blt        #0x303b58
00303b66  movs       r1, #1
00303b68  ldr        r0, [pc, #0x37c]
00303b6a  bl         #0x3039c4
00303b6e  movs       r2, r0
00303b70  it         eq
00303b72  popeq      {r4, r5, r6, r7, pc}
00303b74  ldr.w      ip, [pc, #0x374]
00303b78  movs       r3, #0
00303b7a  movs       r0, #7
00303b7c  ldr.w      r1, [ip, r0, lsl #2]
00303b80  cbz        r1, #0x303b9a
00303b82  lsls       r3, r0, #5
00303b84  movs       r0, #0x1f
00303b86  lsl.w      ip, r5, r0
00303b8a  tst.w      r1, ip
00303b8e  beq        #0x303b94
00303b90  add        r3, r0
00303b92  b          #0x303b9e
00303b94  subs       r0, r0, #1
00303b96  bpl        #0x303b86
00303b98  b          #0x303b9e
00303b9a  subs       r0, r0, #1
00303b9c  bpl        #0x303b7c
00303b9e  subs       r6, r2, r3
00303ba0  bpl        #0x303bdc
00303ba2  ldr        r1, [pc, #0x344]
00303ba4  movs       r2, #0
00303ba6  sub.w      r0, r1, #0x100
00303baa  ldr.w      r3, [r1, r2, lsl #2]
00303bae  ldr.w      ip, [r0, r2, lsl #2]
00303bb2  str.w      ip, [r1, r2, lsl #2]
00303bb6  str.w      r3, [r0, r2, lsl #2]
00303bba  adds       r2, r2, #1
00303bbc  cmp        r2, #8
00303bbe  blt        #0x303baa
00303bc0  ldr        r0, [pc, #0x320]
00303bc2  movs       r2, #0
00303bc4  ldr.w      r1, [r4, r2, lsl #2]
00303bc8  ldr.w      ip, [r0, r2, lsl #2]
00303bcc  str.w      ip, [r4, r2, lsl #2]
00303bd0  str.w      r1, [r0, r2, lsl #2]
00303bd4  adds       r2, r2, #1
00303bd6  cmp        r2, #8
00303bd8  blt        #0x303bc4
00303bda  rsbs       r6, r6, #0
00303bdc  ldr        r1, [pc, #0x300]
00303bde  movs       r2, #0
00303be0  add.w      r0, r1, #0x100
00303be4  ldr.w      r3, [r0, r2, lsl #2]
00303be8  str.w      r3, [r1, r2, lsl #2]
00303bec  adds       r2, r2, #1
00303bee  cmp        r2, #8
00303bf0  blt        #0x303be4
00303bf2  mov        r1, r6
00303bf4  ldr        r0, [pc, #0x2e8]
00303bf6  bl         #0x303a86
00303bfa  ldr        r3, [pc, #0x2ec]
00303bfc  movs       r2, #0
00303bfe  mov        r0, r3
00303c00  sub.w      r1, r0, #0x200
00303c04  ldr.w      ip, [r0, r2, lsl #2]
00303c08  ldr.w      r7, [r1, r2, lsl #2]
00303c0c  eor.w      ip, ip, r7
00303c10  str.w      ip, [r3, r2, lsl #2]
00303c14  adds       r2, r2, #1
00303c16  cmp        r2, #0x10
00303c18  blt        #0x303c04
00303c1a  ldr        r1, [pc, #0x2c4]
00303c1c  movs       r2, #0
00303c1e  add.w      r0, r1, #0x300
00303c22  ldr.w      r3, [r0, r2, lsl #2]
00303c26  str.w      r3, [r1, r2, lsl #2]
00303c2a  adds       r2, r2, #1
00303c2c  cmp        r2, #8
00303c2e  blt        #0x303c22
00303c30  mov        r1, r6
00303c32  ldr        r0, [pc, #0x2ac]
00303c34  bl         #0x303a86
00303c38  mov        r2, r4
00303c3a  ldr        r3, [pc, #0x2a4]
00303c3c  mov        r0, r2
00303c3e  movs       r1, #0
00303c40  ldr.w      ip, [r0, r1, lsl #2]
00303c44  ldr.w      r6, [r3, r1, lsl #2]
00303c48  eor.w      ip, ip, r6
00303c4c  str.w      ip, [r2, r1, lsl #2]
00303c50  adds       r1, r1, #1
00303c52  cmp        r1, #0x10
00303c54  blt        #0x303c40
00303c56  ldr        r3, [pc, #0x290]
00303c58  movs       r2, #0
00303c5a  movs       r0, #7
00303c5c  ldr.w      r1, [r3, r0, lsl #2]
00303c60  cbz        r1, #0x303c78
00303c62  lsls       r2, r0, #5
00303c64  movs       r0, #0x1f
00303c66  lsl.w      r3, r5, r0
00303c6a  tst        r1, r3
00303c6c  beq        #0x303c72
00303c6e  add        r2, r0
00303c70  b          #0x303c7c
00303c72  subs       r0, r0, #1
00303c74  bpl        #0x303c66
00303c76  b          #0x303c7c
00303c78  subs       r0, r0, #1
00303c7a  bpl        #0x303c5c
00303c7c  cmp        r2, #0
00303c7e  bne.w      #0x303b74
00303c82  pop        {r4, r5, r6, r7, pc}
00303c84  push       {r4, r5, lr}
00303c86  movs       r4, #0
00303c88  mov        r5, r0
00303c8a  mov        r1, r4
00303c8c  bl         #0x3039c4
00303c90  asrs       r1, r0, #0x1f
00303c92  add.w      r0, r0, r1, lsr #27
00303c96  movs       r1, #1
00303c98  add.w      r0, r1, r0, asr #5
00303c9c  movs       r1, #0
00303c9e  cmp        r0, #0
00303ca0  it         le
00303ca2  pople      {r4, r5, pc}
00303ca4  ldr.w      r2, [r5, r1, lsl #2]
00303ca8  lsrs       r3, r2, #0x1f
00303caa  orr.w      r2, r4, r2, lsl #1
00303cae  str.w      r2, [r5, r1, lsl #2]
00303cb2  adds       r1, r1, #1
00303cb4  mov        r4, r3
00303cb6  cmp        r1, r0
00303cb8  blt        #0x303ca4
00303cba  cmp        r4, #0
00303cbc  it         ne
00303cbe  strne.w    r3, [r5, r1, lsl #2]
00303cc2  pop        {r4, r5, pc}
00303cc4  push.w     {r4, r5, r6, r7, r8, sb, lr}
00303cc8  mov        r4, r1
00303cca  mov        r6, r2
00303ccc  movs       r1, #0
00303cce  mov        r0, r4
00303cd0  bl         #0x3039c4
00303cd4  mov        r7, r0
00303cd6  movs       r5, #0xe9
00303cd8  mov        r2, r4
00303cda  mov        r1, r6
00303cdc  movs       r0, #7
00303cde  ldr.w      r3, [r2, r0, lsl #2]
00303ce2  ldr.w      ip, [r1, r0, lsl #2]
00303ce6  cmp        r3, ip
00303ce8  bne        #0x303cee
00303cea  subs       r0, r0, #1
00303cec  bpl        #0x303cde
00303cee  subs.w     ip, r7, r5
00303cf2  itte       pl
00303cf4  movpl      r7, #0
00303cf6  movpl.w    r8, #1
00303cfa  popmi.w    {r4, r5, r6, r7, r8, sb, pc}
00303cfe  ldr        r1, [pc, #0x1f4]
00303d00  movs       r2, #0x10
00303d02  movs       r0, #0
00303d04  str.w      r7, [r1, r0, lsl #2]
00303d08  adds       r0, r0, #1
00303d0a  cmp        r0, r2
00303d0c  blt        #0x303d04
00303d0e  ldr        r1, [pc, #0x1e4]
00303d10  mov        r0, r6
00303d12  movs       r3, #0
00303d14  ldr.w      r2, [r0, r3, lsl #2]
00303d18  str.w      r2, [r1, r3, lsl #2]
00303d1c  adds       r3, r3, #1
00303d1e  cmp        r3, #8
00303d20  blt        #0x303d14
00303d22  mov        r1, ip
00303d24  ldr        r0, [pc, #0x1cc]
00303d26  bl         #0x303a86
00303d2a  mov        r1, r4
00303d2c  ldr        r2, [pc, #0x1c4]
00303d2e  mov        r0, r1
00303d30  movs       r3, #0
00303d32  ldr.w      ip, [r0, r3, lsl #2]
00303d36  ldr.w      sb, [r2, r3, lsl #2]
00303d3a  eor.w      ip, ip, sb
00303d3e  str.w      ip, [r1, r3, lsl #2]
00303d42  adds       r3, r3, #1
00303d44  cmp        r3, #0x10
00303d46  blt        #0x303d32
00303d48  movs       r2, #0
00303d4a  movs       r3, #0xf
00303d4c  ldr.w      r1, [r0, r3, lsl #2]
00303d50  cbz        r1, #0x303d68
00303d52  lsls       r2, r3, #5
00303d54  movs       r0, #0x1f
00303d56  lsl.w      r3, r8, r0
00303d5a  tst        r1, r3
00303d5c  beq        #0x303d62
00303d5e  add        r2, r0
00303d60  b          #0x303d6c
00303d62  subs       r0, r0, #1
00303d64  bpl        #0x303d56
00303d66  b          #0x303d6c
00303d68  subs       r3, r3, #1
00303d6a  bpl        #0x303d4c
00303d6c  subs.w     ip, r2, r5
00303d70  bpl        #0x303cfe
00303d72  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00303d76  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00303d7a  mov        r4, r0
00303d7c  movs       r6, #1
00303d7e  movs       r5, #8
00303d80  ldr        r3, [pc, #0x174]
00303d82  movs       r0, #0
00303d84  mov        ip, r0
00303d86  str.w      ip, [r3, r0, lsl #2]
00303d8a  adds       r0, r0, #1
00303d8c  cmp        r0, r5
00303d8e  blt        #0x303d86
00303d90  ldr        r5, [pc, #0x168]
00303d92  movs       r3, #0x10
00303d94  movs       r0, #0
00303d96  str.w      ip, [r5, r0, lsl #2]
00303d9a  adds       r0, r0, #1
00303d9c  cmp        r0, r3
00303d9e  blt        #0x303d96
00303da0  ldr        r3, [pc, #0x154]
00303da2  movs       r0, #0
00303da4  ldr.w      ip, [r1, r0, lsl #2]
00303da8  str.w      ip, [r3, r0, lsl #2]
00303dac  adds       r0, r0, #1
00303dae  cmp        r0, #8
00303db0  blt        #0x303da4
00303db2  ldr        r1, [pc, #0x148]
00303db4  movs       r0, #0
00303db6  ldr.w      r3, [r2, r0, lsl #2]
00303dba  str.w      r3, [r1, r0, lsl #2]
00303dbe  adds       r0, r0, #1
00303dc0  cmp        r0, #8
00303dc2  blt        #0x303db6
00303dc4  ldr        r7, [pc, #0x130]
00303dc6  mov.w      fp, #8
00303dca  movs       r5, #0
00303dcc  add.w      sb, r7, #0x100
00303dd0  mov.w      r8, #1
00303dd4  movs       r0, #0
00303dd6  mov        r2, r0
00303dd8  ldr.w      r1, [r7, r2, lsl #2]
00303ddc  tst        r1, r6
00303dde  itt        ne
00303de0  movne      r1, #0
00303de2  cmpne.w    fp, #0
00303de6  ble        #0x303e00
00303de8  adds       r3, r1, r0
00303dea  ldr.w      sl, [sb, r1, lsl #2]
00303dee  ldr.w      ip, [r4, r3, lsl #2]
00303df2  adds       r1, r1, #1
00303df4  eor.w      ip, ip, sl
00303df8  str.w      ip, [r4, r3, lsl #2]
00303dfc  cmp        fp, r1
00303dfe  bgt        #0x303de8
00303e00  adds       r0, r0, #1
00303e02  adds       r2, r2, #1
00303e04  cmp        r2, #8
00303e06  blt        #0x303dd8
00303e08  cmp        r5, #0x1f
00303e0a  beq        #0x303e80
00303e0c  ldr.w      fp, [pc, #0xec]
00303e10  mov.w      sl, #0
00303e14  mov        r1, sl
00303e16  mov        r0, fp
00303e18  bl         #0x3039c4
00303e1c  asrs       r1, r0, #0x1f
00303e1e  add.w      r0, r0, r1, lsr #27
00303e22  add.w      r2, r8, r0, asr #5
00303e26  movs       r0, #0
00303e28  cmp        r2, #0
00303e2a  ble        #0x303e4c
00303e2c  ldr.w      r1, [fp, r0, lsl #2]
00303e30  lsrs       r3, r1, #0x1f
00303e32  orr.w      r1, sl, r1, lsl #1
00303e36  str.w      r1, [fp, r0, lsl #2]
00303e3a  adds       r0, r0, #1
00303e3c  mov        sl, r3
00303e3e  cmp        r2, r0
00303e40  bgt        #0x303e2c
00303e42  cmp.w      sl, #0
00303e46  it         ne
00303e48  strne.w    r3, [fp, r0, lsl #2]
00303e4c  lsls       r6, r6, #1
00303e4e  ldr        r3, [pc, #0xac]
00303e50  movs       r2, #0
00303e52  movs       r0, #0xf
00303e54  ldr.w      r1, [r3, r0, lsl #2]
00303e58  cbz        r1, #0x303e70
00303e5a  lsls       r2, r0, #5
00303e5c  movs       r0, #0x1f
00303e5e  lsl.w      r3, r8, r0
00303e62  tst        r1, r3
00303e64  beq        #0x303e6a
00303e66  add        r2, r0
00303e68  b          #0x303e74
00303e6a  subs       r0, r0, #1
00303e6c  bpl        #0x303e5e
00303e6e  b          #0x303e74
00303e70  subs       r0, r0, #1
00303e72  bpl        #0x303e54
00303e74  asrs       r0, r2, #0x1f
00303e76  add.w      r0, r2, r0, lsr #27
00303e7a  asrs       r0, r0, #5
00303e7c  add.w      fp, r0, #1
00303e80  adds       r5, r5, #1
00303e82  cmp        r5, #0x20
00303e84  blt        #0x303dd4
00303e86  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00303e8a  push       {r4}
00303e8c  movs       r3, #0
00303e8e  ldr.w      ip, [r1, r3, lsl #2]
00303e92  ldr.w      r4, [r2, r3, lsl #2]
00303e96  eor.w      ip, ip, r4
00303e9a  str.w      ip, [r0, r3, lsl #2]
00303e9e  adds       r3, r3, #1
00303ea0  cmp        r3, #8
00303ea2  blt        #0x303e8e
00303ea4  pop        {r4}
00303ea6  bx         lr
00303ea8  push       {r4, r5}
00303eaa  ldrd       r2, ip, [r1]
00303eae  movs       r3, #0x1d
00303eb0  movs       r1, #0
00303eb2  ldrb       r4, [r0, r1]
00303eb4  ldrb       r5, [r2, r1]
00303eb6  eors       r4, r5
00303eb8  strb       r4, [r0, r1]
00303eba  adds       r1, r1, #1
00303ebc  cmp        r3, r1
00303ebe  bgt        #0x303eb2
00303ec0  mov        r2, r3
00303ec2  cmp        r3, #0x20
00303ec4  itt        ge
00303ec6  popge      {r4, r5}
00303ec8  bxge       lr
00303eca  ldrb       r1, [r0, r2]
00303ecc  subs       r4, r2, r3
00303ece  ldrb.w     r4, [ip, r4]
00303ed2  eors       r1, r4
00303ed4  strb       r1, [r0, r2]
00303ed6  adds       r2, r2, #1
00303ed8  cmp        r2, #0x20
00303eda  blt        #0x303eca
00303edc  pop        {r4, r5}
00303ede  bx         lr
00303ee0  subs       r4, #0xe0
00303ee2  movs       r3, r2
00303ee4  subs       r7, #0xe0
00303ee6  movs       r3, r2
00303ee8  subs       r6, #0xe0
00303eea  movs       r3, r2
00303eec  subs       r5, #0xe0
00303eee  movs       r3, r2
00303ef0  subs       r4, #0x64
00303ef2  movs       r3, r2
00303ef4  lsrs       r0, r4
00303ef6  movs       r3, r2
00303ef8  rors       r0, r4
00303efa  movs       r3, r2
00303efc  cmn        r0, r4
00303efe  movs       r3, r2
00303f00  push.w     {r4, r5, r6, r7, r8, lr}
00303f04  mov        r4, r2
00303f06  mov        r5, r0
00303f08  movs       r3, #8
00303f0a  ldr        r2, [r2]
00303f0c  movs       r0, #0
00303f0e  mov        r6, r0
00303f10  str.w      r6, [r2, r0, lsl #2]
00303f14  adds       r0, r0, #1
00303f16  cmp        r0, r3
00303f18  blt        #0x303f10
00303f1a  movs       r3, #8
00303f1c  ldr        r2, [r4, #4]
00303f1e  movs       r0, #0
00303f20  str.w      r6, [r2, r0, lsl #2]
00303f24  adds       r0, r0, #1
00303f26  cmp        r0, r3
00303f28  blt        #0x303f20
00303f2a  ldr        r2, [pc, #0x3f8]
00303f2c  movs       r3, #0x10
00303f2e  movs       r0, #0
00303f30  str.w      r6, [r2, r0, lsl #2]
00303f34  adds       r0, r0, #1
00303f36  cmp        r0, r3
00303f38  blt        #0x303f30
00303f3a  ldr        r2, [pc, #0x3ec]
00303f3c  movs       r3, #0x10
00303f3e  movs       r0, #0
00303f40  str.w      r6, [r2, r0, lsl #2]
00303f44  adds       r0, r0, #1
00303f46  cmp        r0, r3
00303f48  blt        #0x303f40
00303f4a  ldr.w      ip, [pc, #0x3e0]
00303f4e  ldr        r0, [r5, #4]
00303f50  ldr        r2, [r1, #4]
00303f52  movs       r3, #0
00303f54  ldr.w      r7, [r0, r3, lsl #2]
00303f58  ldr.w      r8, [r2, r3, lsl #2]
00303f5c  eor.w      r7, r7, r8
00303f60  str.w      r7, [ip, r3, lsl #2]
00303f64  adds       r3, r3, #1
00303f66  cmp        r3, #8
00303f68  blt        #0x303f54
00303f6a  ldr        r2, [pc, #0x3c4]
00303f6c  ldr        r3, [r5]
00303f6e  ldr        r1, [r1]
00303f70  movs       r0, #0
00303f72  ldr.w      ip, [r3, r0, lsl #2]
00303f76  ldr.w      r7, [r1, r0, lsl #2]
00303f7a  eor.w      ip, ip, r7
00303f7e  str.w      ip, [r2, r0, lsl #2]
00303f82  adds       r0, r0, #1
00303f84  cmp        r0, #8
00303f86  blt        #0x303f72
00303f88  ldr        r1, [pc, #0x3a4]
00303f8a  add.w      r0, r1, #0x100
00303f8e  bl         #0x303b00
00303f92  ldr        r2, [pc, #0x3a0]
00303f94  movs       r1, #0x10
00303f96  movs       r0, #0
00303f98  str.w      r6, [r2, r0, lsl #2]
00303f9c  adds       r0, r0, #1
00303f9e  cmp        r0, r1
00303fa0  blt        #0x303f98
00303fa2  ldr        r2, [pc, #0x388]
00303fa4  add.w      r1, r2, #0x200
00303fa8  sub.w      r0, r1, #0x400
00303fac  bl         #0x303d76
00303fb0  ldr        r1, [pc, #0x380]
00303fb2  ldr        r2, [pc, #0x384]
00303fb4  mov        r0, r1
00303fb6  bl         #0x303cc4
00303fba  ldr        r3, [pc, #0x370]
00303fbc  movs       r1, #0
00303fbe  sub.w      r2, r3, #0x200
00303fc2  sub.w      r0, r2, #0x720
00303fc6  ldr.w      ip, [r2, r1, lsl #2]
00303fca  ldr.w      r7, [r0, r1, lsl #2]
00303fce  eor.w      ip, ip, r7
00303fd2  str.w      ip, [r3, r1, lsl #2]
00303fd6  adds       r1, r1, #1
00303fd8  cmp        r1, #8
00303fda  blt        #0x303fc6
00303fdc  ldr        r1, [pc, #0x344]
00303fde  movs       r2, #0x10
00303fe0  movs       r0, #0
00303fe2  str.w      r6, [r1, r0, lsl #2]
00303fe6  adds       r0, r0, #1
00303fe8  cmp        r0, r2
00303fea  blt        #0x303fe2
00303fec  ldr        r2, [pc, #0x344]
00303fee  mov        r1, r2
00303ff0  add.w      r0, r1, #0x100
00303ff4  bl         #0x303d76
00303ff8  ldr        r1, [pc, #0x328]
00303ffa  ldr        r2, [pc, #0x33c]
00303ffc  mov        r0, r1
00303ffe  bl         #0x303cc4
00304002  ldr        r0, [pc, #0x324]
00304004  movs       r1, #0
00304006  sub.w      r2, r0, #0x200
0030400a  sub.w      r3, r0, #0x300
0030400e  ldr.w      ip, [r2, r1, lsl #2]
00304012  ldr.w      r7, [r3, r1, lsl #2]
00304016  eor.w      ip, ip, r7
0030401a  str.w      ip, [r0, r1, lsl #2]
0030401e  adds       r1, r1, #1
00304020  cmp        r1, #8
00304022  blt        #0x30400e
00304024  ldr        r3, [pc, #0x300]
00304026  ldr        r2, [r4]
00304028  sub.w      r0, r3, #0x100
0030402c  movs       r1, #0
0030402e  ldr.w      ip, [r3, r1, lsl #2]
00304032  ldr.w      r7, [r0, r1, lsl #2]
00304036  eor.w      ip, ip, r7
0030403a  str.w      ip, [r2, r1, lsl #2]
0030403e  adds       r1, r1, #1
00304040  cmp        r1, #8
00304042  blt        #0x30402e
00304044  ldr        r0, [pc, #0x2e4]
00304046  ldr        r3, [r5]
00304048  ldr        r2, [r4]
0030404a  movs       r1, #0
0030404c  ldr.w      ip, [r3, r1, lsl #2]
00304050  ldr.w      r7, [r2, r1, lsl #2]
00304054  eor.w      ip, ip, r7
00304058  str.w      ip, [r0, r1, lsl #2]
0030405c  adds       r1, r1, #1
0030405e  cmp        r1, #8
00304060  blt        #0x30404c
00304062  ldr        r2, [pc, #0x2cc]
00304064  ldr        r1, [r4]
00304066  ldr        r3, [r5, #4]
00304068  movs       r0, #0
0030406a  ldr.w      ip, [r1, r0, lsl #2]
0030406e  ldr.w      r5, [r3, r0, lsl #2]
00304072  eor.w      ip, ip, r5
00304076  str.w      ip, [r2, r0, lsl #2]
0030407a  adds       r0, r0, #1
0030407c  cmp        r0, #8
0030407e  blt        #0x30406a
00304080  ldr        r2, [pc, #0x2a4]
00304082  movs       r1, #0x10
00304084  movs       r0, #0
00304086  str.w      r6, [r2, r0, lsl #2]
0030408a  adds       r0, r0, #1
0030408c  cmp        r0, r1
0030408e  blt        #0x304086
00304090  ldr        r2, [pc, #0x2a0]
00304092  add.w      r1, r2, #0x200
00304096  add.w      r0, r1, #0x200
0030409a  bl         #0x303d76
0030409e  ldr        r1, [pc, #0x288]
003040a0  ldr        r2, [pc, #0x294]
003040a2  mov        r0, r1
003040a4  bl         #0x303cc4
003040a8  ldr        r3, [pc, #0x27c]
003040aa  ldr        r2, [r4, #4]
003040ac  sub.w      r1, r3, #0x100
003040b0  movs       r0, #0
003040b2  ldr.w      ip, [r3, r0, lsl #2]
003040b6  ldr.w      r4, [r1, r0, lsl #2]
003040ba  eor.w      ip, ip, r4
003040be  str.w      ip, [r2, r0, lsl #2]
003040c2  adds       r0, r0, #1
003040c4  cmp        r0, #8
003040c6  blt        #0x3040b2
003040c8  pop.w      {r4, r5, r6, r7, r8, pc}
003040cc  push       {r4, r5, r6, r7, lr}
003040ce  mov        r4, r1
003040d0  mov        r5, r0
003040d2  movs       r2, #8
003040d4  ldr        r1, [r1]
003040d6  movs       r0, #0
003040d8  mov        r6, r0
003040da  str.w      r6, [r1, r0, lsl #2]
003040de  adds       r0, r0, #1
003040e0  cmp        r0, r2
003040e2  blt        #0x3040da
003040e4  movs       r2, #8
003040e6  ldr        r1, [r4, #4]
003040e8  movs       r0, #0
003040ea  str.w      r6, [r1, r0, lsl #2]
003040ee  adds       r0, r0, #1
003040f0  cmp        r0, r2
003040f2  blt        #0x3040ea
003040f4  ldr        r1, [pc, #0x244]
003040f6  movs       r2, #0x10
003040f8  movs       r0, #0
003040fa  str.w      r6, [r1, r0, lsl #2]
003040fe  adds       r0, r0, #1
00304100  cmp        r0, r2
00304102  blt        #0x3040fa
00304104  ldr        r1, [pc, #0x238]
00304106  movs       r2, #0x10
00304108  movs       r0, #0
0030410a  str.w      r6, [r1, r0, lsl #2]
0030410e  adds       r0, r0, #1
00304110  cmp        r0, r2
00304112  blt        #0x30410a
00304114  ldr        r1, [pc, #0x22c]
00304116  movs       r2, #0x10
00304118  movs       r0, #0
0030411a  str.w      r6, [r1, r0, lsl #2]
0030411e  adds       r0, r0, #1
00304120  cmp        r0, r2
00304122  blt        #0x30411a
00304124  ldr        r0, [pc, #0x21c]
00304126  ldr        r1, [r5]
00304128  bl         #0x303b00
0030412c  ldr        r0, [pc, #0x218]
0030412e  movs       r2, #0x10
00304130  movs       r1, #0
00304132  str.w      r6, [r0, r1, lsl #2]
00304136  adds       r1, r1, #1
00304138  cmp        r1, r2
0030413a  blt        #0x304132
0030413c  ldr        r1, [pc, #0x204]
0030413e  ldr        r2, [r5, #4]
00304140  add.w      r0, r1, #0x100
00304144  bl         #0x303d76
00304148  ldr        r1, [pc, #0x1fc]
0030414a  ldr        r2, [pc, #0x1ec]
0030414c  mov        r0, r1
0030414e  bl         #0x303cc4
00304152  ldr        r3, [pc, #0x1f8]
00304154  ldr        r0, [r5]
00304156  add.w      r2, r3, #0x300
0030415a  movs       r1, #0
0030415c  ldr.w      ip, [r0, r1, lsl #2]
00304160  ldr.w      r7, [r2, r1, lsl #2]
00304164  eor.w      ip, ip, r7
00304168  str.w      ip, [r3, r1, lsl #2]
0030416c  adds       r1, r1, #1
0030416e  cmp        r1, #8
00304170  blt        #0x30415c
00304172  ldr        r3, [pc, #0x1d0]
00304174  movs       r1, #0
00304176  sub.w      r0, r3, #0x200
0030417a  sub.w      r2, r0, #0xc20
0030417e  ldr.w      ip, [r0, r1, lsl #2]
00304182  ldr.w      r7, [r2, r1, lsl #2]
00304186  eor.w      ip, ip, r7
0030418a  str.w      ip, [r3, r1, lsl #2]
0030418e  adds       r1, r1, #1
00304190  cmp        r1, #8
00304192  blt        #0x30417e
00304194  ldr        r1, [pc, #0x1a4]
00304196  movs       r2, #0x10
00304198  movs       r0, #0
0030419a  str.w      r6, [r1, r0, lsl #2]
0030419e  adds       r0, r0, #1
003041a0  cmp        r0, r2
003041a2  blt        #0x30419a
003041a4  ldr        r2, [pc, #0x1a4]
003041a6  mov        r1, r2
003041a8  add.w      r0, r1, #0x100
003041ac  bl         #0x303d76
003041b0  ldr        r1, [pc, #0x188]
003041b2  ldr        r2, [pc, #0x184]
003041b4  mov        r0, r1
003041b6  bl         #0x303cc4
003041ba  ldr        r2, [pc, #0x188]
003041bc  ldr        r0, [r4]
003041be  sub.w      r3, r2, #0x100
003041c2  movs       r1, #0
003041c4  ldr.w      ip, [r2, r1, lsl #2]
003041c8  ldr.w      r7, [r3, r1, lsl #2]
003041cc  eor.w      ip, ip, r7
003041d0  str.w      ip, [r0, r1, lsl #2]
003041d4  adds       r1, r1, #1
003041d6  cmp        r1, #8
003041d8  blt        #0x3041c4
003041da  ldr        r1, [pc, #0x16c]
003041dc  movs       r2, #0x10
003041de  movs       r0, #0
003041e0  str.w      r6, [r1, r0, lsl #2]
003041e4  adds       r0, r0, #1
003041e6  cmp        r0, r2
003041e8  blt        #0x3041e0
003041ea  ldr        r2, [pc, #0x158]
003041ec  ldr        r3, [pc, #0x160]
003041ee  sub.w      r0, r2, #0x200
003041f2  movs       r1, #0
003041f4  ldr.w      ip, [r0, r1, lsl #2]
003041f8  ldr.w      r7, [r3, r1, lsl #2]
003041fc  eor.w      ip, ip, r7
00304200  str.w      ip, [r2, r1, lsl #2]
00304204  adds       r1, r1, #1
00304206  cmp        r1, #8
00304208  blt        #0x3041f4
0030420a  ldr        r1, [pc, #0x138]
0030420c  ldr        r2, [r4]
0030420e  add.w      r0, r1, #0x100
00304212  bl         #0x303d76
00304216  ldr        r1, [pc, #0x130]
00304218  ldr        r2, [pc, #0x11c]
0030421a  mov        r0, r1
0030421c  bl         #0x303cc4
00304220  ldr        r1, [pc, #0x11c]
00304222  movs       r2, #0x10
00304224  movs       r0, #0
00304226  str.w      r6, [r1, r0, lsl #2]
0030422a  adds       r0, r0, #1
0030422c  cmp        r0, r2
0030422e  blt        #0x304226
00304230  ldr        r1, [r5]
00304232  ldr        r0, [pc, #0x10c]
00304234  mov        r2, r1
00304236  bl         #0x303d76
0030423a  ldr        r1, [pc, #0x104]
0030423c  ldr        r2, [pc, #0xf8]
0030423e  mov        r0, r1
00304240  bl         #0x303cc4
00304244  ldr        r1, [pc, #0x100]
00304246  ldr        r3, [r4, #4]
00304248  add.w      r2, r1, #0x100
0030424c  movs       r0, #0
0030424e  ldr.w      ip, [r1, r0, lsl #2]
00304252  ldr.w      r4, [r2, r0, lsl #2]
00304256  eor.w      ip, ip, r4
0030425a  str.w      ip, [r3, r0, lsl #2]
0030425e  adds       r0, r0, #1
00304260  cmp        r0, #8
00304262  blt        #0x30424e
00304264  pop        {r4, r5, r6, r7, pc}
00304266  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0030426a  sub        sp, #8
0030426c  mov        r8, r0
0030426e  ldr        r0, [pc, #0xe4]
00304270  str        r0, [sp]
00304272  adds       r0, #0x80
00304274  str        r0, [sp, #4]
00304276  mov        r4, r2
00304278  movs       r3, #8
0030427a  mov        sl, r1
0030427c  ldr        r2, [r2]
0030427e  movs       r0, #0
00304280  mov        r1, r0
00304282  str.w      r1, [r2, r0, lsl #2]
00304286  adds       r0, r0, #1
00304288  cmp        r0, r3
0030428a  blt        #0x304282
0030428c  movs       r2, #8
0030428e  ldr        r3, [r4, #4]
00304290  movs       r0, #0
00304292  str.w      r1, [r3, r0, lsl #2]
00304296  adds       r0, r0, #1
00304298  cmp        r0, r2
0030429a  blt        #0x304292
0030429c  movs       r3, #8
0030429e  ldr        r2, [sp]
003042a0  movs       r0, #0
003042a2  str.w      r1, [r2, r0, lsl #2]
003042a6  adds       r0, r0, #1
003042a8  cmp        r0, r3
003042aa  blt        #0x3042a2
003042ac  movs       r3, #8
003042ae  ldr        r2, [sp, #4]
003042b0  movs       r0, #0
003042b2  str.w      r1, [r2, r0, lsl #2]
003042b6  adds       r0, r0, #1
003042b8  cmp        r0, r3
003042ba  blt        #0x3042b2
003042bc  movs       r1, #1
003042be  mov        r0, r8
003042c0  bl         #0x3039c4
003042c4  asrs       r1, r0, #0x1f
003042c6  add.w      r2, r0, r1, lsr #27
003042ca  asrs       r1, r2, #5
003042cc  bic        r2, r2, #0x1f
003042d0  subs       r3, r0, r2
003042d2  ldr.w      r7, [r8, r1, lsl #2]
003042d6  subs       r6, r1, #1
003042d8  ldr        r2, [sp]
003042da  ldr.w      r1, [sl]
003042de  movs       r0, #0
003042e0  ldr.w      ip, [r1, r0, lsl #2]
003042e4  str.w      ip, [r2, r0, lsl #2]
003042e8  adds       r0, r0, #1
003042ea  cmp        r0, #8
003042ec  blt        #0x3042e0
003042ee  ldr        r2, [sp, #4]
003042f0  ldr.w      r1, [sl, #4]
003042f4  movs       r0, #0
003042f6  ldr.w      ip, [r1, r0, lsl #2]
003042fa  str.w      ip, [r2, r0, lsl #2]
003042fe  adds       r0, r0, #1
00304300  cmp        r0, #8
00304302  blt        #0x3042f6
00304304  subs       r5, r3, #1
00304306  mov.w      sb, #1
0030430a  bmi        #0x3043b0
0030430c  mov        r1, r4
0030430e  mov        r0, sp
00304310  bl         #0x3040cc
00304314  ldr        r2, [sp]
00304316  ldr        r1, [r4]
00304318  movs       r0, #0
0030431a  ldr.w      r3, [r1, r0, lsl #2]
0030431e  str.w      r3, [r2, r0, lsl #2]
00304322  b          #0x304358
00304324  add        r8, ip
00304326  movs       r3, r2
00304328  blx        ip
0030432a  movs       r3, r2
0030432c  cmp        r8, ip
0030432e  movs       r3, r2
00304330  mov        r8, ip
00304332  movs       r3, r2
00304334  mvns       r0, r4
00304336  movs       r3, r2
00304338  subs       r4, #0x64
0030433a  movs       r3, r2
0030433c  ldr        r1, [pc, #0x380]
0030433e  movs       r3, r2
00304340  ldr        r4, [pc, #0x380]
00304342  movs       r3, r2
00304344  ldr        r2, [pc, #0x380]
00304346  movs       r3, r2
00304348  ldr        r3, [pc, #0x380]
0030434a  movs       r3, r2
0030434c  ldr        r0, [pc, #0x380]
0030434e  movs       r3, r2
00304350  subs       r4, #0
00304352  movs       r3, r2
00304354  ldr        r5, [pc, #0x380]
00304356  movs       r3, r2
00304358  adds       r0, r0, #1
0030435a  cmp        r0, #8
0030435c  blt        #0x30431a
0030435e  ldr        r1, [sp, #4]
00304360  ldr        r2, [r4, #4]
00304362  movs       r0, #0
00304364  ldr.w      r3, [r2, r0, lsl #2]
00304368  str.w      r3, [r1, r0, lsl #2]
0030436c  adds       r0, r0, #1
0030436e  cmp        r0, #8
00304370  blt        #0x304364
00304372  lsl.w      r0, sb, r5
00304376  tst        r0, r7
00304378  beq        #0x3043ac
0030437a  mov        r2, r4
0030437c  mov        r1, sl
0030437e  mov        r0, sp
00304380  bl         #0x303f00
00304384  ldr        r2, [sp]
00304386  ldr        r1, [r4]
00304388  movs       r0, #0
0030438a  ldr.w      r3, [r1, r0, lsl #2]
0030438e  str.w      r3, [r2, r0, lsl #2]
00304392  adds       r0, r0, #1
00304394  cmp        r0, #8
00304396  blt        #0x30438a
00304398  ldr        r2, [sp, #4]
0030439a  ldr        r1, [r4, #4]
0030439c  movs       r0, #0
0030439e  ldr.w      r3, [r1, r0, lsl #2]
003043a2  str.w      r3, [r2, r0, lsl #2]
003043a6  adds       r0, r0, #1
003043a8  cmp        r0, #8
003043aa  blt        #0x30439e
003043ac  subs       r5, r5, #1
003043ae  bpl        #0x30430c
003043b0  cmp        r6, #0
003043b2  blt        #0x30442c
003043b4  ldr.w      r7, [r8, r6, lsl #2]
003043b8  movs       r5, #0x1f
003043ba  mov        r1, r4
003043bc  mov        r0, sp
003043be  bl         #0x3040cc
003043c2  ldr        r2, [sp]
003043c4  ldr        r1, [r4]
003043c6  movs       r0, #0
003043c8  ldr.w      r3, [r1, r0, lsl #2]
003043cc  str.w      r3, [r2, r0, lsl #2]
003043d0  adds       r0, r0, #1
003043d2  cmp        r0, #8
003043d4  blt        #0x3043c8
003043d6  ldr        r2, [sp, #4]
003043d8  ldr        r1, [r4, #4]
003043da  movs       r0, #0
003043dc  ldr.w      r3, [r1, r0, lsl #2]
003043e0  str.w      r3, [r2, r0, lsl #2]
003043e4  adds       r0, r0, #1
003043e6  cmp        r0, #8
003043e8  blt        #0x3043dc
003043ea  lsl.w      r0, sb, r5
003043ee  tst        r0, r7
003043f0  beq        #0x304424
003043f2  mov        r2, r4
003043f4  mov        r1, sl
003043f6  mov        r0, sp
003043f8  bl         #0x303f00
003043fc  ldr        r1, [sp]
003043fe  ldr        r2, [r4]
00304400  movs       r0, #0
00304402  ldr.w      r3, [r2, r0, lsl #2]
00304406  str.w      r3, [r1, r0, lsl #2]
0030440a  adds       r0, r0, #1
0030440c  cmp        r0, #8
0030440e  blt        #0x304402
00304410  ldr        r1, [sp, #4]
00304412  ldr        r0, [r4, #4]
00304414  movs       r3, #0
00304416  ldr.w      r2, [r0, r3, lsl #2]
0030441a  str.w      r2, [r1, r3, lsl #2]
0030441e  adds       r3, r3, #1
00304420  cmp        r3, #8
00304422  blt        #0x304416
00304424  subs       r5, r5, #1
00304426  bpl        #0x3043ba
00304428  subs       r6, r6, #1
0030442a  bpl        #0x3043b4
0030442c  ldr        r2, [r4]
0030442e  ldr        r1, [sp]
00304430  movs       r0, #0
00304432  ldr.w      r3, [r1, r0, lsl #2]
00304436  str.w      r3, [r2, r0, lsl #2]
0030443a  adds       r0, r0, #1
0030443c  cmp        r0, #8
0030443e  blt        #0x304432
00304440  ldr        r2, [r4, #4]
00304442  ldr        r1, [sp, #4]
00304444  movs       r0, #0
00304446  ldr.w      r3, [r1, r0, lsl #2]
0030444a  str.w      r3, [r2, r0, lsl #2]
0030444e  adds       r0, r0, #1
00304450  cmp        r0, #8
00304452  blt        #0x304446
00304454  add        sp, #8
00304456  movs       r0, #0
00304458  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0030445c  ldr        r2, [pc, #0xa0]
0030445e  ldr        r3, [r0]
00304460  movs       r1, #0
00304462  ldr.w      ip, [r2, r1, lsl #2]
00304466  str.w      ip, [r3, r1, lsl #2]
0030446a  adds       r1, r1, #1
0030446c  cmp        r1, #8
0030446e  blt        #0x304462
00304470  ldr        r1, [pc, #0x90]
00304472  ldr        r2, [r0, #4]
00304474  movs       r0, #0
00304476  ldr.w      r3, [r1, r0, lsl #2]
0030447a  str.w      r3, [r2, r0, lsl #2]
0030447e  adds       r0, r0, #1
00304480  cmp        r0, #8
00304482  blt        #0x304476
00304484  movs       r0, #0
00304486  bx         lr
00304488  push       {r4, r5, r6, lr}
0030448a  sub        sp, #8
0030448c  mov        r4, r0
0030448e  ldr        r0, [pc, #0x78]
00304490  str        r0, [sp]
00304492  adds       r0, #0x80
00304494  str        r0, [sp, #4]
00304496  movs       r5, #8
00304498  movs       r0, #0
0030449a  ldr.w      ip, [sp]
0030449e  mov        r6, r2
003044a0  mov        r3, r0
003044a2  str.w      r3, [ip, r0, lsl #2]
003044a6  adds       r0, r0, #1
003044a8  cmp        r0, r5
003044aa  blt        #0x3044a2
003044ac  movs       r5, #8
003044ae  ldr.w      ip, [sp, #4]
003044b2  movs       r0, #0
003044b4  str.w      r3, [ip, r0, lsl #2]
003044b8  adds       r0, r0, #1
003044ba  cmp        r0, r5
003044bc  blt        #0x3044b4
003044be  mov        r2, sp
003044c0  mov        r0, r6
003044c2  bl         #0x304266
003044c6  movs       r3, r0
003044c8  bne        #0x3044f8
003044ca  ldrd       r0, ip, [sp]
003044ce  movs       r2, #0x1d
003044d0  movs       r1, #0
003044d2  ldrb       r5, [r4, r1]
003044d4  ldrb       r6, [r0, r1]
003044d6  eors       r5, r6
003044d8  strb       r5, [r4, r1]
003044da  adds       r1, r1, #1
003044dc  cmp        r2, r1
003044de  bgt        #0x3044d2
003044e0  mov        r0, r2
003044e2  cmp        r2, #0x20
003044e4  bge        #0x3044f8
003044e6  subs       r5, r0, r2
003044e8  ldrb       r1, [r4, r0]
003044ea  ldrb.w     r5, [ip, r5]
003044ee  eors       r1, r5
003044f0  strb       r1, [r4, r0]
003044f2  adds       r0, r0, #1
003044f4  cmp        r0, #0x20
003044f6  blt        #0x3044e6
003044f8  add        sp, #8
003044fa  mov        r0, r3
003044fc  pop        {r4, r5, r6, pc}
003044fe  movs       r0, r0
00304500  subs       r4, #0x24
00304502  movs       r3, r2
00304504  subs       r4, #0x44
00304506  movs       r3, r2
00304508  ldr        r6, [pc, #0x380]
0030450a  movs       r3, r2
0030450c  mov        r3, r0
0030450e  cmp        r2, #0
00304510  ite        ne
00304512  uxtbne     r1, r1
00304514  bxeq       lr
00304516  strb       r1, [r3], #1
0030451a  subs       r2, r2, #1
0030451c  bne        #0x304516
0030451e  bx         lr
00304520  mov        r3, r0
00304522  cmp        r2, #0
00304524  it         eq
00304526  bxeq       lr
00304528  ldrb       ip, [r1], #1
0030452c  strb       ip, [r3], #1
00304530  subs       r2, r2, #1
00304532  bne        #0x304528
00304534  bx         lr
00304536  movs       r3, #0
00304538  cbz        r2, #0x30454e
0030453a  ldrb       r3, [r0]
0030453c  ldrb.w     ip, [r1]
00304540  subs.w     r3, r3, ip
00304544  bne        #0x30454e
00304546  adds       r0, r0, #1
00304548  adds       r1, r1, #1
0030454a  subs       r2, r2, #1
0030454c  bne        #0x30453a
0030454e  mov        r0, r3
00304550  bx         lr
00304552  push       {r4, r5, r6, lr}
00304554  mov        r4, r1
00304556  mov        r1, r0
00304558  mov        r5, r3
0030455a  mov        r0, r4
0030455c  bl         #0x304520
00304560  ubfx       r1, r5, #4, #4
00304564  and        r0, r5, #0xf
00304568  adds       r1, #0x10
0030456a  ldrb       r2, [r4, r0]
0030456c  ldrb       r3, [r4, r1]
0030456e  strb       r3, [r4, r0]
00304570  strb       r2, [r4, r1]
00304572  pop        {r4, r5, r6, pc}
00304574  push       {r4, r5}
00304576  ldr        r4, [pc, #0xc4]
00304578  movs       r3, #0
0030457a  ldrb.w     ip, [r0, r3]
0030457e  ldrb       r5, [r4, r3]
00304580  eor.w      ip, ip, r5
00304584  strb.w     ip, [r2, r3]
00304588  ldrb       r5, [r1, r3]
0030458a  eor.w      ip, ip, r5
0030458e  strb.w     ip, [r0, r3]
00304592  adds       r3, r3, #1
00304594  cmp        r3, #0x10
00304596  blt        #0x30457a
00304598  movs       r3, #0x10
0030459a  ldrb.w     ip, [r0, r3]
0030459e  ldrb       r5, [r4, r3]
003045a0  eor.w      ip, ip, r5
003045a4  adds       r5, r1, r3
003045a6  strb.w     ip, [r2, r3]
003045aa  ldrb       r5, [r5, #-0x10]
003045ae  eor.w      ip, ip, r5
003045b2  strb.w     ip, [r0, r3]
003045b6  adds       r3, r3, #1
003045b8  cmp        r3, #0x14
003045ba  blt        #0x30459a
003045bc  pop        {r4, r5}
003045be  bx         lr
003045c0  push.w     {r4, r5, r6, r7, r8, lr}
003045c4  mov        r6, r2
003045c6  sub        sp, #0x18
003045c8  movs       r2, #0
003045ca  mov        r5, r3
003045cc  ldr        r7, [pc, #0x6c]
003045ce  str        r2, [sp, #4]
003045d0  str        r2, [sp, #8]
003045d2  str        r2, [sp, #0xc]
003045d4  str        r2, [sp, #0x10]
003045d6  adds       r3, r0, r6
003045d8  add        r4, sp, #4
003045da  str        r2, [sp, #0x14]
003045dc  ldrb.w     ip, [r3, r2]
003045e0  ldrb.w     r8, [r7, r2]
003045e4  eor.w      ip, ip, r8
003045e8  strb.w     ip, [r4, r2]
003045ec  ldrb.w     r8, [r1, r2]
003045f0  eor.w      ip, ip, r8
003045f4  strb.w     ip, [r3, r2]
003045f8  adds       r2, r2, #1
003045fa  cmp        r2, #0x10
003045fc  blt        #0x3045dc
003045fe  movs       r2, #0x10
00304600  ldrb.w     ip, [r3, r2]
00304604  ldrb.w     r8, [r7, r2]
00304608  eor.w      ip, ip, r8
0030460c  add.w      r8, r1, r2
00304610  strb.w     ip, [r4, r2]
00304614  ldrb       r8, [r8, #-0x10]
00304618  eor.w      ip, ip, r8
0030461c  strb.w     ip, [r3, r2]
00304620  adds       r2, r2, #1
00304622  cmp        r2, #0x14
00304624  blt        #0x304600
00304626  mov        r2, r0
00304628  mov        r3, r6
0030462a  movs       r1, #0x14
0030462c  mov        r0, r4
0030462e  str        r5, [sp]
00304630  bl         #0x30398c
00304634  add        sp, #0x18
00304636  pop.w      {r4, r5, r6, r7, r8, pc}
0030463a  movs       r0, r0
0030463c  subs       r4, #0x84
0030463e  movs       r3, r2
00304640  push       {r3, r4, r5, r6, r7, lr}
00304642  mov        r4, r0
00304644  mov        r5, r3
00304646  ldr        r0, [sp, #0x18]
00304648  mov        r6, r2
0030464a  mov        r3, r1
0030464c  movw       r2, #0x1e9
00304650  adds       r1, r0, #4
00304652  strh.w     r2, [sp]
00304656  adds       r0, r4, #3
00304658  bl         #0x3045c0
0030465c  movs       r7, #1
0030465e  strh.w     r7, [sp]
00304662  movs       r2, #2
00304664  mov        r1, sp
00304666  adds       r0, r4, #3
00304668  bl         #0x304536
0030466c  cmp        r0, #0
0030466e  itt        ne
00304670  movne      r0, #0x18
00304672  popne      {r3, r4, r5, r6, r7, pc}
00304674  mov.w      r2, #0x1ec
00304678  strh.w     r2, [sp]
0030467c  add.w      r1, r4, #0x1ec
00304680  mov        r0, r4
00304682  bl         #0x3037a6
00304686  cmp        r0, #0
00304688  itt        ne
0030468a  movne      r0, #2
0030468c  popne      {r3, r4, r5, r6, r7, pc}
0030468e  strb       r7, [r6]
00304690  ldrh.w     r0, [r4, #0xd]
00304694  movs       r2, #0x20
00304696  uxth       r0, r0
00304698  adds       r0, #0x10
0030469a  strh.w     r0, [sp]
0030469e  movs       r1, #0
003046a0  ldr        r0, [r5, #0x18]
003046a2  bl         #0x30450c
003046a6  ldrsh.w    r0, [sp]
003046aa  movs       r2, #0x1e
003046ac  adds       r1, r4, r0
003046ae  ldr        r0, [r5, #0x18]
003046b0  bl         #0x304520
003046b4  movs       r0, #0
003046b6  pop        {r3, r4, r5, r6, r7, pc}
003046b8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
003046bc  sub.w      sp, sp, #0x2a4
003046c0  mov.w      fp, #0
003046c4  ldr.w      r8, [sp, #0x2d8]
003046c8  ldrd       r6, sb, [sp, #0x2d0]
003046cc  add.w      r0, r8, #0x600
003046d0  str        r0, [sp, #0x210]
003046d2  adds       r0, #0x80
003046d4  str        r0, [sp, #0x214]
003046d6  adds       r0, #0x80
003046d8  str        r0, [sp, #0x268]
003046da  adds       r0, #0x80
003046dc  strb.w     fp, [sp, #4]
003046e0  str        r0, [sp, #0x64]
003046e2  strb.w     fp, [sp, #0x284]
003046e6  adds       r0, #0x80
003046e8  str        r0, [sp, #0x68]
003046ea  adds       r0, #0x80
003046ec  str        r0, [sp, #0x298]
003046ee  adds       r0, #0x80
003046f0  mov        r7, r2
003046f2  mov        r5, r1
003046f4  str        r0, [sp, #0x29c]
003046f6  mov        sl, r3
003046f8  add.w      r4, r8, #0x200
003046fc  mov.w      r2, #0x200
00304700  movs       r1, #0
00304702  mov        r0, r8
00304704  bl         #0x30450c
00304708  mov.w      r2, #0x200
0030470c  movs       r1, #0
0030470e  mov        r0, r4
00304710  bl         #0x30450c
00304714  movs       r2, #0x10
00304716  ldr        r1, [pc, #0x3f8]
00304718  mov        r0, r5
0030471a  bl         #0x304536
0030471e  tst.w      r0, #0xff
00304722  ittt       ne
00304724  movne      r0, #3
00304726  addne.w    sp, sp, #0x2a4
0030472a  popne.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030472e  ldrb.w     r0, [r5, #0x1ee]
00304732  mov.w      r2, #0x400
00304736  and        r0, r0, #0xf
0030473a  strb       r0, [r7]
0030473c  ldrb.w     r0, [r5, #0x1fe]
00304740  and        r0, r0, #0xf
00304744  strb.w     r0, [sl]
00304748  ldrb       r0, [r7]
0030474a  add.w      r0, r5, r0, lsl #9
0030474e  add.w      r1, r0, #0x400
00304752  mov        r0, r4
00304754  bl         #0x304520
00304758  add        r3, sp, #4
0030475a  add        r2, sp, #0xe0
0030475c  add        r1, sp, #0x208
0030475e  mov        r0, r4
00304760  bl         #0x30362a
00304764  movs       r4, r0
00304766  bne.w      #0x304a02
0030476a  ldrb       r0, [r7]
0030476c  ldrb.w     r1, [sl]
00304770  mov.w      r2, #0x200
00304774  add        r0, r1
00304776  add.w      r0, r5, r0, lsl #9
0030477a  add.w      r1, r0, #0xa00
0030477e  mov        r0, r8
00304780  bl         #0x304520
00304784  add        r7, sp, #0xe0
00304786  add        r3, sp, #0x250
00304788  add        r2, sp, #0x284
0030478a  mov        r1, sb
0030478c  mov        r0, r8
0030478e  str        r7, [sp]
00304790  bl         #0x304640
00304794  movs       r4, r0
00304796  bne.w      #0x304a02
0030479a  movs       r2, #0x5b
0030479c  movs       r1, #0
0030479e  add        r0, sp, #8
003047a0  bl         #0x30450c
003047a4  movs       r2, #0x2a
003047a6  mov        r1, r5
003047a8  add        r0, sp, #8
003047aa  bl         #0x304520
003047ae  movs       r2, #0x10
003047b0  ldr        r1, [pc, #0x35c]
003047b2  add        r0, sp, #8
003047b4  bl         #0x304536
003047b8  tst.w      r0, #0xff
003047bc  beq        #0x3047c4
003047be  movs       r4, #3
003047c0  b.w        #0x304a02
003047c4  ldrb.w     r0, [sp, #0x20]
003047c8  cmp        r0, #0x7e
003047ca  it         ne
003047cc  movne      r4, #8
003047ce  bne.w      #0x304a02
003047d2  ldr        r0, [sp, #0x1c]
003047d4  cmp.w      r0, #0x200
003047d8  itt        eq
003047da  ldrbeq.w   r0, [sp, #0x21]
003047de  cmpeq      r0, #0xe1
003047e0  bne        #0x3047be
003047e2  mov.w      r2, #0x10
003047e6  ldr        r1, [pc, #0x32c]
003047e8  add.w      sl, sp, #8
003047ec  add.w      r0, sp, #0x22
003047f0  bl         #0x304536
003047f4  tst.w      r0, #0xff
003047f8  bne        #0x3047be
003047fa  add.w      r1, r5, #0x2a
003047fe  mov.w      r2, #0x31
00304802  add.w      r0, sl, #0x2a
00304806  bl         #0x304520
0030480a  ldrb.w     r0, [sp, #0x42]
0030480e  cmp        r0, #3
00304810  beq        #0x304818
00304812  movs       r4, #5
00304814  b.w        #0x304a02
00304818  ldr        r0, [sp, #0x64]
0030481a  add.w      r1, r5, #0x5b
0030481e  movs       r2, #0x1e
00304820  str.w      fp, [r0]
00304824  str.w      fp, [r0, #4]
00304828  str.w      fp, [r0, #8]
0030482c  str.w      fp, [r0, #0xc]
00304830  str.w      fp, [r0, #0x10]
00304834  str.w      fp, [r0, #0x14]
00304838  str.w      fp, [r0, #0x18]
0030483c  str.w      fp, [r0, #0x1c]
00304840  ldr        r0, [sp, #0x68]
00304842  str.w      fp, [r0]
00304846  str.w      fp, [r0, #4]
0030484a  str.w      fp, [r0, #8]
0030484e  str.w      fp, [r0, #0xc]
00304852  str.w      fp, [r0, #0x10]
00304856  str.w      fp, [r0, #0x14]
0030485a  str.w      fp, [r0, #0x18]
0030485e  str.w      fp, [r0, #0x1c]
00304862  ldr        r0, [sp, #0x64]
00304864  bl         #0x304520
00304868  add.w      r1, r5, #0x79
0030486c  movs       r2, #0x1e
0030486e  ldr        r0, [sp, #0x68]
00304870  bl         #0x304520
00304874  ldrb.w     r1, [sp, #0x20c]
00304878  add        r0, sp, #0x298
0030487a  bl         #0x30445c
0030487e  movs       r4, r0
00304880  bne        #0x30497e
00304882  add.w      r1, sl, #0x5c
00304886  add.w      r0, sl, #0x3b
0030488a  ldr        r2, [sp, #0x268]
0030488c  bl         #0x304488
00304890  movs       r4, r0
00304892  bne        #0x30497e
00304894  movs       r2, #0x20
00304896  add.w      r1, sl, #0x3b
0030489a  ldr        r0, [sp, #0x2cc]
0030489c  bl         #0x304520
003048a0  movs       r1, #0
003048a2  movw       r3, #0x169
003048a6  add.w      r2, r5, #0x97
003048aa  str.w      sb, [sp]
003048ae  ldr        r0, [sp, #0x2cc]
003048b0  bl         #0x30399c
003048b4  ldrh.w     r0, [r5, #0x97]
003048b8  strh.w     r0, [sp, #0x6c]
003048bc  ldr        r0, [sp, #0x6c]
003048be  sxth       r0, r0
003048c0  add.w      r1, r0, #0x99
003048c4  sxth       r1, r1
003048c6  cmp        r0, #0xfb
003048c8  bne.w      #0x3047be
003048cc  add        r1, r5
003048ce  movs       r2, #0x6c
003048d0  add.w      r0, sl, #0x6c
003048d4  bl         #0x304520
003048d8  ldrb.w     r0, [sp, #0x74]
003048dc  cmp        r0, #2
003048de  it         ne
003048e0  movne      r4, #4
003048e2  bne        #0x30497e
003048e4  movs       r2, #4
003048e6  ldr        r1, [pc, #0x230]
003048e8  add.w      r0, sl, #0x6d
003048ec  bl         #0x304536
003048f0  tst.w      r0, #0xff
003048f4  bne.w      #0x3047be
003048f8  movs       r2, #4
003048fa  ldr        r1, [pc, #0x220]
003048fc  add.w      r0, sl, #0x71
00304900  bl         #0x304536
00304904  tst.w      r0, #0xff
00304908  bne.w      #0x3047be
0030490c  ldrb.w     r0, [sp, #0x9d]
00304910  cmp        r0, #0xbe
00304912  bne.w      #0x304812
00304916  mov.w      r2, #0x200
0030491a  movs       r1, #0
0030491c  mov        r0, r6
0030491e  bl         #0x30450c
00304922  ldr.w      r0, [sp, #0x9e]
00304926  str.w      r0, [r8, #0x1dc]
0030492a  ldr.w      r0, [sp, #0xa2]
0030492e  str.w      r0, [r8, #0x1e0]
00304932  ldr.w      r0, [sp, #0xa6]
00304936  str.w      r0, [r8, #0x1e4]
0030493a  ldr.w      r0, [sp, #0xaa]
0030493e  str.w      r0, [r8, #0x1e8]
00304942  add.w      r2, r6, #0x1ec
00304946  mov.w      r1, #0x1ec
0030494a  mov        r0, r8
0030494c  bl         #0x303716
00304950  ldrb.w     r4, [r6, #0x1f4]
00304954  mov        r1, r8
00304956  mov        r2, r4
00304958  mov        r0, r6
0030495a  bl         #0x304520
0030495e  adds       r0, r6, r4
00304960  ldr.w      r1, [sp, #0x9e]
00304964  str        r1, [r0], #4
00304968  ldr.w      r1, [sp, #0xa2]
0030496c  str        r1, [r0], #4
00304970  ldr.w      r1, [sp, #0xa6]
00304974  str        r1, [r0], #8
00304978  ldr.w      r1, [sp, #0xaa]
0030497c  b          #0x304980
0030497e  b          #0x304a02
00304980  str        r1, [r0, #-0x4]
00304984  rsb.w      r2, r4, #0x1dc
00304988  add.w      r1, r8, r4
0030498c  bl         #0x304520
00304990  mov.w      r3, #0x1ec
00304994  mov        r2, r6
00304996  movs       r1, #0x10
00304998  add.w      r0, r6, #0x1ec
0030499c  str.w      sb, [sp]
003049a0  bl         #0x3038ea
003049a4  mov.w      r2, #0x1c2
003049a8  add.w      r0, r5, #0x2a
003049ac  add.w      r1, sl, #0xc4
003049b0  bl         #0x3037a6
003049b4  cmp        r0, #0
003049b6  it         ne
003049b8  movne      r4, #2
003049ba  bne        #0x304a02
003049bc  movs       r2, #0x10
003049be  add.w      r1, sl, #0x75
003049c2  adds       r0, r7, #4
003049c4  bl         #0x304536
003049c8  ands       r4, r0, #0xff
003049cc  it         ne
003049ce  movne      r4, #1
003049d0  bne        #0x304a02
003049d2  str.w      fp, [sp, #0x28c]
003049d6  str.w      fp, [sp, #0x288]
003049da  str.w      fp, [sp, #0x290]
003049de  movs       r2, #0x10
003049e0  add        r1, sp, #0x288
003049e2  str.w      fp, [sp, #0x294]
003049e6  ldr        r0, [sp, #0x2c8]
003049e8  bl         #0x304536
003049ec  cbz        r0, #0x304a02
003049ee  movs       r2, #0x10
003049f0  add.w      r1, sl, #0x85
003049f4  ldr        r0, [sp, #0x2c8]
003049f6  bl         #0x304536
003049fa  ands       r4, r0, #0xff
003049fe  it         ne
00304a00  movne      r4, #0xa
00304a02  mov        r0, r4
00304a04  add.w      sp, sp, #0x2a4
00304a08  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304a0c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304a10  sub        sp, #0x2c
00304a12  ldr        r5, [r0]
00304a14  ldr        r1, [r0, #8]
00304a16  str        r1, [sp, #0x24]
00304a18  ldrd       r4, r2, [r0, #0x10]
00304a1c  adds       r7, r0, #4
00304a1e  ldr.w      r8, [r0, #0xc]
00304a22  ldr        r0, [r0, #4]
00304a24  cmp.w      r0, #0x4800
00304a28  itt        eq
00304a2a  subeq.w    r0, r2, #0x4000
00304a2e  subseq.w   r0, r0, #0xdb0
00304a32  bne        #0x304a86
00304a34  movs       r1, #0
00304a36  mov        r0, r4
00304a38  bl         #0x30450c
00304a3c  movw       r2, #0x4230
00304a40  add        r2, r4
00304a42  str        r2, [sp, #0x20]
00304a44  add.w      r0, r4, #0x30
00304a48  movw       r2, #0x4430
00304a4c  add        r2, r4
00304a4e  str        r0, [sp, #8]
00304a50  strd       r8, r2, [sp, #0xc]
00304a54  add.w      r1, r4, #0x20
00304a58  strd       r1, r4, [sp]
00304a5c  mov        sl, r4
00304a5e  add.w      sb, r4, #0x230
00304a62  add        r3, sp, #0x18
00304a64  add        r2, sp, #0x14
00304a66  mov        r1, r5
00304a68  ldr        r0, [sp, #0x24]
00304a6a  bl         #0x3046b8
00304a6e  cmp        r0, #0
00304a70  itt        ne
00304a72  addne      sp, #0x2c
00304a74  popne.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304a78  str        r5, [sp]
00304a7a  ldr        r0, [r7]
00304a7c  sub.w      r6, r0, #0x800
00304a80  cmp.w      r6, #0x4000
00304a84  beq        #0x304a8e
00304a86  add        sp, #0x2c
00304a88  movs       r0, #0x30
00304a8a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304a8e  mov        r2, r6
00304a90  movs       r1, #0
00304a92  mov        r0, sb
00304a94  add.w      r5, r5, #0x200
00304a98  bl         #0x30450c
00304a9c  ldrb.w     r0, [sp, #0x14]
00304aa0  mov        r1, r5
00304aa2  lsls       r0, r0, #9
00304aa4  add.w      r4, r0, #0x200
00304aa8  mov        r2, r4
00304aaa  mov        r0, sb
00304aac  bl         #0x304520
00304ab0  adds       r0, r5, r4
00304ab2  add.w      r5, r0, #0x400
00304ab6  ldrb.w     r0, [sp, #0x18]
00304aba  add.w      fp, sb, r4
00304abe  lsls       r0, r0, #9
00304ac0  add.w      r4, r0, #0x200
00304ac4  mov        r2, r4
00304ac6  mov        r1, r5
00304ac8  mov        r0, fp
00304aca  bl         #0x304520
00304ace  ldrb.w     r2, [sp, #0x14]
00304ad2  ldrb.w     r3, [sp, #0x18]
00304ad6  adds       r0, r5, r4
00304ad8  add        r2, r3
00304ada  rsbs       r2, r2, #0
00304adc  add.w      r1, r0, #0x200
00304ae0  add.w      r2, r6, r2, lsl #9
00304ae4  add.w      r0, fp, r4
00304ae8  sub.w      r2, r2, #0x400
00304aec  bl         #0x304520
00304af0  ldr        r0, [sp, #0x24]
00304af2  asrs       r0, r0, #0x19
00304af4  rsb.w      r0, r0, #0x10
00304af8  strh.w     r0, [sp, #0x1c]
00304afc  cmp        r0, #1
00304afe  itt        lt
00304b00  movlt      r0, #1
00304b02  strhlt.w   r0, [sp, #0x1c]
00304b06  mov        r5, sb
00304b08  mov        r4, r6
00304b0a  ldrsh.w    r2, [sp, #0x1c]
00304b0e  b          #0x304b20
00304b10  subs       r4, #0xb0
00304b12  movs       r3, r2
00304b14  subs       r4, #0xa0
00304b16  movs       r3, r2
00304b18  subs       r4, #0x98
00304b1a  movs       r3, r2
00304b1c  subs       r4, #0x9c
00304b1e  movs       r3, r2
00304b20  mov        r1, sl
00304b22  mov        r0, r5
00304b24  bl         #0x304c08
00304b28  sub.w      r4, r4, #0x200
00304b2c  add.w      r5, r5, #0x200
00304b30  cmp.w      r4, #0x200
00304b34  bge        #0x304b0a
00304b36  cbz        r4, #0x304b58
00304b38  mov        r2, r4
00304b3a  mov        r1, r5
00304b3c  ldr        r0, [sp, #0x20]
00304b3e  bl         #0x304520
00304b42  ldrsh.w    r2, [sp, #0x1c]
00304b46  mov        r1, sl
00304b48  ldr        r0, [sp, #0x20]
00304b4a  bl         #0x304c08
00304b4e  mov        r2, r4
00304b50  mov        r0, r5
00304b52  ldr        r1, [sp, #0x20]
00304b54  bl         #0x304520
00304b58  mov        r2, r6
00304b5a  mov        r1, sb
00304b5c  ldr        r0, [sp]
00304b5e  bl         #0x304520
00304b62  ldrh.w     r0, [sp, #0x1c]
00304b66  strh.w     r0, [r8, #0x104]
00304b6a  movs       r2, #0x20
00304b6c  mov        r1, sl
00304b6e  add.w      r0, r8, #0x108
00304b72  bl         #0x304520
00304b76  str        r6, [r7]
00304b78  add        sp, #0x2c
00304b7a  movs       r0, #0
00304b7c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304b80  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00304b84  ldr        r7, [pc, #0x7c]
00304b86  mov        r4, r2
00304b88  mov        r8, r1
00304b8a  mov        r5, r0
00304b8c  add.w      r6, r7, #0x20
00304b90  movs       r2, #0x20
00304b92  movs       r1, #0
00304b94  mov        r0, r7
00304b96  bl         #0x30450c
00304b9a  mov.w      r2, #0x200
00304b9e  movs       r1, #0
00304ba0  mov        r0, r6
00304ba2  bl         #0x30450c
00304ba6  ldrh.w     r0, [r4, #0x104]
00304baa  strh.w     r0, [sp]
00304bae  movs       r2, #0x20
00304bb0  add.w      r1, r4, #0x108
00304bb4  mov        r0, r7
00304bb6  bl         #0x304520
00304bba  mov        r4, r8
00304bbc  cmp.w      r4, #0x200
00304bc0  bge        #0x304bee
00304bc2  cmp        r4, #0
00304bc4  it         eq
00304bc6  popeq.w    {r3, r4, r5, r6, r7, r8, sb, pc}
00304bca  mov        r2, r4
00304bcc  mov        r1, r5
00304bce  mov        r0, r6
00304bd0  bl         #0x304520
00304bd4  ldrsh.w    r2, [sp]
00304bd8  mov        r1, r7
00304bda  mov        r0, r6
00304bdc  bl         #0x304c08
00304be0  mov        r2, r4
00304be2  mov        r1, r6
00304be4  mov        r0, r5
00304be6  pop.w      {r3, r4, r5, r6, r7, r8, sb, lr}
00304bea  b.w        #0x304520
00304bee  ldrsh.w    r2, [sp]
00304bf2  mov        r1, r7
00304bf4  mov        r0, r5
00304bf6  bl         #0x304c08
00304bfa  sub.w      r4, r4, #0x200
00304bfe  add.w      r5, r5, #0x200
00304c02  b          #0x304bbc
00304c04  ldr        r7, [pc, #0x380]
00304c06  movs       r3, r2
00304c08  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00304c0c  ldr.w      r8, [pc, #0xc8]
00304c10  ldr.w      sb, [r1, #4]
00304c14  ldr.w      sl, [r1, #0x1c]
00304c18  ldr.w      ip, [r8, #4]
00304c1c  ldrd       r3, r4, [r8, #8]
00304c20  eor.w      ip, ip, sb
00304c24  ldr.w      sb, [r1, #8]
00304c28  ldrd       r5, r6, [r8, #0x10]
00304c2c  eor.w      r3, r3, sb
00304c30  ldr.w      sb, [r1, #0xc]
00304c34  ldr.w      r7, [r8, #0x18]
00304c38  eor.w      r4, r4, sb
00304c3c  ldr.w      sb, [r1, #0x10]
00304c40  ldr.w      r8, [r8, #0x1c]
00304c44  eor.w      r5, r5, sb
00304c48  ldr.w      sb, [r1, #0x14]
00304c4c  eor.w      r8, r8, sl
00304c50  eor.w      sb, r6, sb
00304c54  ldr        r6, [r1, #0x18]
00304c56  eors       r7, r6
00304c58  movs       r6, #0
00304c5a  cmp        r2, #0
00304c5c  it         le
00304c5e  pople.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304c62  lsls       r1, r6, #3
00304c64  sxth       r1, r1
00304c66  ldr.w      fp, [r0, r1, lsl #2]
00304c6a  eor.w      fp, fp, ip
00304c6e  str.w      fp, [r0, r1, lsl #2]
00304c72  add.w      r1, r0, r1, lsl #2
00304c76  eor.w      fp, ip, r5
00304c7a  ldr.w      ip, [r1, #4]
00304c7e  eor.w      ip, ip, r3
00304c82  str.w      ip, [r1, #4]
00304c86  mov        ip, r3
00304c88  ldr        r3, [r1, #8]
00304c8a  eors       r3, r4
00304c8c  str        r3, [r1, #8]
00304c8e  mov        r3, r4
00304c90  ldr        r4, [r1, #0xc]
00304c92  eors       r4, r5
00304c94  str        r4, [r1, #0xc]
00304c96  mov        r4, r5
00304c98  ldr        r5, [r1, #0x10]
00304c9a  eor.w      r5, r5, sb
00304c9e  str        r5, [r1, #0x10]
00304ca0  mov        r5, sb
00304ca2  ldr.w      sb, [r1, #0x14]
00304ca6  eor.w      sb, sb, r7
00304caa  str.w      sb, [r1, #0x14]
00304cae  mov        sb, r7
00304cb0  ldr        r7, [r1, #0x18]
00304cb2  eor.w      r7, r7, r8
00304cb6  str        r7, [r1, #0x18]
00304cb8  ldr.w      lr, [r1, #0x1c]
00304cbc  mov        r7, r8
00304cbe  eor.w      fp, lr, fp
00304cc2  str.w      fp, [r1, #0x1c]
00304cc6  adds       r1, r6, #1
00304cc8  sxth       r6, r1
00304cca  eor.w      r8, lr, sl
00304cce  cmp        r2, r6
00304cd0  bgt        #0x304c62
00304cd2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00304cd6  movs       r0, r0
00304cd8  ldr        r4, [pc, #0x3a0]
00304cda  movs       r0, r6
00304cdc  ldr        r2, [r1]
00304cde  str        r2, [r0]
00304ce0  ldrb       r3, [r1, #4]
00304ce2  strb       r3, [r0, #4]
00304ce4  bx         lr
00304ce6  movs       r0, r0
00304ce8  ldr        r2, [r4, #0x68]
00304cea  tst        r4, r2
00304cec  ldrh       r5, [r0, #0x34]
00304cee  ldrh       r4, [r5, #8]
00304cf0  ldr        r7, [r4, #0x50]
00304cf2  ldr        r7, [sp, #0x27c]
00304cf4  stcl       p4, c5, [r3, #0x17c]
00304cf8  stm        r0!, {r1, r3, r6, r7}
00304cfa  lsrs       r5, r4, #7
00304cfc  ldrb       r1, [r4, #0x19]
00304cfe  cmp        r5, #0xfa
00304d00  movs       r2, #0xe6
00304d02  ldr        r6, [pc, #0x14c]
00304d04  strh       r1, [r7, #0x2c]
00304d06  cbz        r1, #0x304d2e
00304d08  ldr        r2, [pc, #0x34]
00304d0a  movs       r0, r6
00304d0c  ldr        r3, [pc, #0x204]
00304d0e  movs       r0, r6
