; MMM_MP.AL  code seg file=0x1000..0x174c runtime=0x303600..0x303d4c mode=arm32 insns=725 skipped=0
00303600  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00303604  mov        r7, r0
00303606  mov        r6, r1
00303608  mov        r5, r2
0030360a  mov        r4, r7
0030360c  mov.w      r8, #0
00303610  movw       r0, #0x86b
00303614  str        r0, [sp]
00303616  cbnz       r6, #0x303644
00303618  movs       r0, #0
0030361a  bl         #0x303ca2
0030361e  mov        r4, r0
00303620  cbnz       r4, #0x303626
00303622  mov.w      r8, #-1
00303626  ldr        r0, [sp]
00303628  str.w      r0, [r4, #0x224]
0030362c  movs       r3, #0x50
0030362e  movs       r2, #0
00303630  mov        r1, r2
00303632  mov        r0, sp
00303634  bl         #0x303c78
00303638  cbnz       r0, #0x303640
0030363a  ldr        r0, [sp]
0030363c  str.w      r0, [r4, #0x224]
00303640  str        r4, [r7]
00303642  b          #0x303814
00303644  movs       r3, #0x19
00303646  movs       r2, #0
00303648  mov        r1, r2
0030364a  ldr.w      r0, [r4, #0x1ac]
0030364e  bl         #0x303c8e
00303652  cmp        r6, #0x2d
00303654  bhs        #0x303740
00303656  tbb        [pc, r6]
0030365a  ldrsb      r1, [r1, r3]
0030365c  ldm        r1!, {r0, r3, r6, r7}
0030365e  ldm        r1!, {r0, r3, r6, r7}
00303660  ldm        r1!, {r0, r3, r6, r7}
00303662  ldm        r1!, {r0, r3, r6, r7}
00303664  ldm        r1!, {r0, r3, r4, r5, r7}
00303666  push       {r0, r3, r6, r7, lr}
00303668  ldm        r1, {r0, r1, r2, r4, r5, r7}
0030366a  ldrh       r1, [r1, r7]
0030366c  ldr        r4, [r6, #0x54]
0030366e  str        r2, [sp, #0x324]
00303670  add        r0, sp, #0x228
00303672  ldrb       r0, [r4, #0x12]
00303674  ldm        r1!, {r0, r2, r7}
00303676  adds       r7, #0x17
00303678  ldr        r3, [pc, #0x118]
0030367a  ldm        r1!, {r4, r5, r7}
0030367c  ldm        r1!, {r0, r3, r6, r7}
0030367e  ldm        r1!, {r0, r3, r6, r7}
00303680  stm        r2!, {r0, r3, r6, r7}
00303682  ldm        r0, {r0, r3, r6, r7}
00303684  bkpt       #0xbb
00303686  movs       r4, r7
00303688  mov.w      r0, #0x134
0030368c  ldr        r1, [r0, r4]
0030368e  mov.w      r0, #0x10c
00303692  str        r1, [r0, r4]
00303694  mov.w      r0, #0x138
00303698  ldr        r1, [r0, r4]
0030369a  mov.w      r0, #0x110
0030369e  str        r1, [r0, r4]
003036a0  mov.w      r0, #0x13c
003036a4  ldr        r1, [r0, r4]
003036a6  mov.w      r0, #0x114
003036aa  str        r1, [r0, r4]
003036ac  mov.w      r0, #0x164
003036b0  ldr        r1, [r0, r4]
003036b2  mov.w      r0, #0x108
003036b6  str        r1, [r0, r4]
003036b8  movs       r3, #0
003036ba  movs       r2, #0x18
003036bc  add.w      r1, r4, #0x100
003036c0  mov        r0, r5
003036c2  bl         #0x303c8e
003036c6  b          #0x303802
003036c8  mov.w      r0, #0x104
003036cc  ldr        r0, [r0, r4]
003036ce  str        r0, [r5]
003036d0  b          #0x303802
003036d2  movs       r0, #1
003036d4  str.w      r0, [r4, #0x220]
003036d8  ldr        r0, [r5]
003036da  str        r0, [r4, #0x64]
003036dc  ldr        r1, [r5, #8]
003036de  str        r1, [r4, #0x6c]
003036e0  ldr        r1, [r5, #0xc]
003036e2  str        r1, [r4, #0x70]
003036e4  b          #0x303802
003036e6  mov        r1, r5
003036e8  mov        r0, r4
003036ea  bl         #0x303cac
003036ee  b          #0x303802
003036f0  movs       r3, #0
003036f2  movs       r2, #0x10
003036f4  mov        r1, r5
003036f6  add.w      r0, r4, #0x40
003036fa  bl         #0x303c8e
003036fe  movs       r1, #1
00303700  strb.w     r1, [r4, #0x4f]
00303704  b          #0x303802
00303706  movs       r1, #0
00303708  mov        r0, r7
0030370a  bl         #0x303cb6
0030370e  b          #0x303814
00303710  mov        r1, r5
00303712  mov        r0, r4
00303714  bl         #0x303cc0
00303718  mov        r8, r0
0030371a  movs       r3, #6
0030371c  movs       r2, #0
0030371e  mov        r1, r2
00303720  movs       r0, #0x89
00303722  bl         #0x303c78
00303726  movs       r3, #6
00303728  movs       r2, #0
0030372a  mov        r1, r2
0030372c  movs       r0, #0x8f
0030372e  bl         #0x303c78
00303732  b          #0x303802
00303734  mov        r1, r5
00303736  mov        r0, r4
00303738  bl         #0x303cca
0030373c  mov        r8, r0
0030373e  b          #0x303802
00303740  b          #0x3037ec
00303742  mov        r0, r4
00303744  bl         #0x303cd4
00303748  mov        r8, r0
0030374a  movs       r0, #0
0030374c  str.w      r0, [r4, #0x220]
00303750  b          #0x303802
00303752  cbz        r5, #0x30375a
00303754  ldr        r0, [r5]
00303756  str.w      r0, [r4, #0x1dc]
0030375a  mov        r0, r4
0030375c  bl         #0x303cde
00303760  mov        r8, r0
00303762  b          #0x303802
00303764  mov        r0, r4
00303766  bl         #0x303ce8
0030376a  mov        r8, r0
0030376c  b          #0x303802
0030376e  movs       r3, #0
00303770  movs       r2, #0xc
00303772  add.w      r1, r4, #0x14c
00303776  mov        r0, r5
00303778  bl         #0x303c8e
0030377c  b          #0x303802
0030377e  movs       r3, #0
00303780  movs       r2, #0xc
00303782  mov        r1, r5
00303784  add.w      r0, r4, #0x14c
00303788  bl         #0x303c8e
0030378c  mov.w      r0, #0x14c
00303790  ldr        r1, [r0, r4]
00303792  mov.w      r0, #0x134
00303796  str        r1, [r0, r4]
00303798  b          #0x303802
0030379a  movs       r3, #0
0030379c  movs       r2, #0x1c
0030379e  add.w      r1, r4, #0x15c
003037a2  mov        r0, r5
003037a4  bl         #0x303c8e
003037a8  b          #0x303802
003037aa  movs       r3, #0
003037ac  movs       r2, #0x1c
003037ae  mov        r1, r5
003037b0  add.w      r0, r4, #0x15c
003037b4  bl         #0x303c8e
003037b8  b          #0x303802
003037ba  mov        r1, r5
003037bc  mov        r0, r4
003037be  bl         #0x303cf2
003037c2  b          #0x303802
003037c4  str        r5, [r4, #0x2c]
003037c6  b          #0x303802
003037c8  str        r5, [r4, #0x30]
003037ca  b          #0x303802
003037cc  str        r5, [r4, #0x20]
003037ce  b          #0x303802
003037d0  str.w      r5, [r4, #0x1e0]
003037d4  b          #0x303802
003037d6  bl         #0x303cfc
003037da  mov        r8, r0
003037dc  b          #0x303802
003037de  mov        r1, r5
003037e0  mov        r0, r4
003037e2  bl         #0x303d06
003037e6  mov        r8, r0
003037e8  b          #0x303802
003037ea  b          #0x303802
003037ec  mov        r2, r5
003037ee  mov        r1, r6
003037f0  mov        r0, r7
003037f2  bl         #0x303d10
003037f6  mov        r8, r0
003037f8  ldr        r1, [pc, #0x20]
003037fa  mov.w      r0, #0x104
003037fe  str        r1, [r0, r4]
00303800  nop        
00303802  nop        
00303804  movs       r3, #0x1a
00303806  movs       r2, #0
00303808  mov        r1, r2
0030380a  ldr.w      r0, [r4, #0x1ac]
0030380e  bl         #0x303c8e
00303812  nop        
00303814  mov        r0, r8
00303816  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
0030381a  movs       r0, r0
0030381c  movs       r1, r1
0030381e  movs       r1, r0
00303820  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00303824  mov        r4, r0
00303826  mov        r5, r1
00303828  mov        r7, r2
0030382a  mov        r6, r3
0030382c  mov.w      r8, #0
00303830  cmp        r5, #1
00303832  bne        #0x303836
00303834  cbnz       r4, #0x30383e
00303836  mov.w      r0, #-1
0030383a  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
0030383e  movs       r0, #0xd
00303840  str        r0, [sp]
00303842  ldr        r1, [pc, #0x3ec]
00303844  ldr        r3, [r6, #0x10]
00303846  mov        r2, r7
00303848  ldr        r0, [r1, #0x5c]
0030384a  mov        r1, r4
0030384c  bl         #0x303c7e
00303850  mov        r8, r0
00303852  mov        r0, r8
00303854  b          #0x30383a
00303856  push       {r3, r4, r5, r6, r7, lr}
00303858  mov        r4, r0
0030385a  mov        r5, r1
0030385c  mov        r6, r2
0030385e  movs       r7, #0
00303860  movs       r0, #0xb
00303862  str        r0, [sp]
00303864  ldr        r1, [pc, #0x3c8]
00303866  ldr        r3, [r4, #0x10]
00303868  mov        r2, r6
0030386a  ldr        r0, [r1, #0x5c]
0030386c  mov        r1, r5
0030386e  bl         #0x303c7e
00303872  uxtb       r7, r0
00303874  cmp        r7, #1
00303876  bne        #0x30387c
00303878  movs       r0, #0
0030387a  pop        {r3, r4, r5, r6, r7, pc}
0030387c  mov.w      r0, #-1
00303880  b          #0x30387a
00303882  push       {r2, r3, r4, r5, r6, lr}
00303884  mov        r4, r0
00303886  mov        r5, r1
00303888  movs       r6, #0
0030388a  movs       r0, #0
0030388c  str        r0, [sp, #4]
0030388e  cmp        r5, #1
00303890  bne        #0x3038a6
00303892  movs       r0, #9
00303894  str        r0, [sp]
00303896  ldr        r1, [pc, #0x398]
00303898  ldr        r2, [r4, #0x10]
0030389a  movs       r3, #0
0030389c  ldr        r0, [r1, #0x5c]
0030389e  add        r1, sp, #4
003038a0  bl         #0x303c7e
003038a4  b          #0x3038ba
003038a6  movs       r0, #0xc
003038a8  str        r0, [sp]
003038aa  ldr        r1, [pc, #0x384]
003038ac  ldr        r2, [r4, #0x10]
003038ae  movs       r3, #0
003038b0  ldr        r0, [r1, #0x5c]
003038b2  add        r1, sp, #4
003038b4  bl         #0x303c7e
003038b8  uxtb       r6, r0
003038ba  ldr        r0, [sp, #4]
003038bc  pop        {r2, r3, r4, r5, r6, pc}
003038be  push.w     {r4, r5, r6, r7, r8, lr}
003038c2  mov        r4, r0
003038c4  mov        r8, r1
003038c6  mov        r6, r2
003038c8  mov        r5, r3
003038ca  movs       r7, #0
003038cc  movs       r3, #0x11
003038ce  mov        r2, r6
003038d0  mov        r1, r4
003038d2  ldr        r0, [r5, #0x10]
003038d4  bl         #0x303c78
003038d8  mov        r7, r0
003038da  mov        r0, r7
003038dc  pop.w      {r4, r5, r6, r7, r8, pc}
003038e0  push.w     {r4, r5, r6, r7, r8, lr}
003038e4  mov        r4, r0
003038e6  mov        r5, r1
003038e8  mov        r6, r2
003038ea  movs       r7, #0
003038ec  movs       r3, #0xf
003038ee  mov        r2, r5
003038f0  mov        r1, r6
003038f2  ldr        r0, [r4, #0x10]
003038f4  bl         #0x303c78
003038f8  mov        r7, r0
003038fa  cmp        r7, #1
003038fc  bne        #0x303904
003038fe  movs       r0, #0
00303900  pop.w      {r4, r5, r6, r7, r8, pc}
00303904  mov.w      r0, #-1
00303908  b          #0x303900
0030390a  push.w     {r4, r5, r6, r7, r8, lr}
0030390e  mov        r4, r0
00303910  mov        r5, r1
00303912  movs       r6, #0
00303914  cmp        r5, #1
00303916  bne        #0x30394e
00303918  movs       r3, #0x10
0030391a  movs       r2, #0
0030391c  mov        r1, r2
0030391e  ldr        r0, [r4, #0x10]
00303920  bl         #0x303c78
00303924  mov        r7, r0
00303926  movs       r3, #0xf
00303928  movs       r2, #2
0030392a  movs       r1, #0
0030392c  ldr        r0, [r4, #0x10]
0030392e  bl         #0x303c78
00303932  movs       r3, #0x10
00303934  movs       r2, #0
00303936  mov        r1, r2
00303938  ldr        r0, [r4, #0x10]
0030393a  bl         #0x303c78
0030393e  mov        r6, r0
00303940  movs       r3, #0xf
00303942  movs       r2, #0
00303944  mov        r1, r7
00303946  ldr        r0, [r4, #0x10]
00303948  bl         #0x303c78
0030394c  b          #0x30395c
0030394e  movs       r3, #0x10
00303950  movs       r2, #0
00303952  mov        r1, r2
00303954  ldr        r0, [r4, #0x10]
00303956  bl         #0x303c78
0030395a  mov        r6, r0
0030395c  mov        r0, r6
0030395e  pop.w      {r4, r5, r6, r7, r8, pc}
00303962  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
00303966  mov        r4, r0
00303968  movs       r5, #0
0030396a  nop        
0030396c  movs       r3, #0x19
0030396e  movs       r2, #0
00303970  mov        r1, r2
00303972  ldr.w      r0, [r4, #0x1ac]
00303976  bl         #0x303c8e
0030397a  ldr.w      r0, [r4, #0x1cc]
0030397e  cmp        r0, #1
00303980  bne        #0x303984
00303982  b          #0x303b60
00303984  movs       r0, #2
00303986  str        r0, [sp]
00303988  ldr.w      r0, [r4, #0x100]
0030398c  cmp        r0, #3
0030398e  beq        #0x303996
00303990  ldr.w      r0, [r4, #0x1c0]
00303994  cbnz       r0, #0x303998
00303996  b          #0x303afe
00303998  ldr.w      r0, [r4, #0x178]
0030399c  cmp        r0, #0
0030399e  bne        #0x303a9a
003039a0  ldr.w      r0, [r4, #0x17c]
003039a4  cmp        r0, #0
003039a6  bne        #0x30399e
003039a8  mov.w      r0, #0x164
003039ac  ldr        r0, [r0, r4]
003039ae  cmp        r0, #1
003039b0  beq        #0x303a9a
003039b2  ldr.w      r7, [r4, #0x1b4]
003039b6  ldr.w      r0, [r4, #0x1b8]
003039ba  str        r0, [sp]
003039bc  movs       r0, #0
003039be  str.w      r0, [r4, #0x188]
003039c2  b          #0x303a78
003039c4  ldr.w      r0, [r4, #0x218]
003039c8  cbz        r0, #0x3039d0
003039ca  mov        r0, r4
003039cc  bl         #0x303d1a
003039d0  ldr.w      r0, [r4, #0x184]
003039d4  cbz        r0, #0x3039ec
003039d6  ldr.w      r0, [r4, #0x180]
003039da  cmp        r0, #2
003039dc  beq        #0x3039ec
003039de  movs       r5, #1
003039e0  movs       r0, #0
003039e2  str.w      r0, [r4, #0x184]
003039e6  str.w      r0, [r4, #0x180]
003039ea  b          #0x303a86
003039ec  ldrb.w     r0, [r4, #0x4f]
003039f0  cbz        r0, #0x303a00
003039f2  ldr.w      r0, [r4, #0x218]
003039f6  cmp        r0, #1
003039f8  bne        #0x303a00
003039fa  mov        r0, r4
003039fc  bl         #0x303d24
00303a00  add.w      r2, r4, #0x130
00303a04  movs       r1, #4
00303a06  ldr.w      r0, [r4, #0x1c8]
00303a0a  bl         #0x303c9c
00303a0e  mov        r5, r0
00303a10  ldr.w      r0, [r4, #0x214]
00303a14  cbnz       r0, #0x303a5a
00303a16  mov.w      r1, #0x140
00303a1a  ldr        r1, [r1, r4]
00303a1c  ldr        r1, [r1, #0xc]
00303a1e  mov.w      r2, #0x140
00303a22  ldr        r2, [r2, r4]
00303a24  ldr        r2, [r2, #0x10]
00303a26  mul        r0, r1, r2
00303a2a  asrs       r1, r0, #0x1f
00303a2c  add.w      r1, r0, r1, lsr #29
00303a30  asrs       r2, r1, #3
00303a32  mov.w      r1, #0x200
00303a36  str        r2, [r1, r4]
00303a38  mov        r0, r1
00303a3a  ldr        r0, [r0, r4]
00303a3c  cbnz       r0, #0x303a44
00303a3e  lsls       r1, r1, #1
00303a40  asrs       r0, r1, #1
00303a42  str        r1, [r0, r4]
00303a44  movs       r0, #0x84
00303a46  ldr        r1, [r0, r4]
00303a48  movs       r3, #7
00303a4a  add.w      r2, r4, #0x1f4
00303a4e  movs       r0, #0
00303a50  bl         #0x303c7a
00303a54  movs       r0, #1
00303a56  str.w      r0, [r4, #0x214]
00303a5a  cbz        r5, #0x303a5e
00303a5c  b          #0x303a86
00303a5e  mov.w      r0, #0x140
00303a62  ldr        r0, [r0, r4]
00303a64  ldr        r6, [r0, #0xc]
00303a66  mov        r1, r6
00303a68  mov        r0, r4
00303a6a  bl         #0x303d2e
00303a6e  ldr.w      r0, [r4, #0x188]
00303a72  add        r0, r6
00303a74  str.w      r0, [r4, #0x188]
00303a78  ldr.w      r0, [r4, #0x18c]
00303a7c  muls       r0, r7, r0
00303a7e  ldr.w      r1, [r4, #0x188]
00303a82  cmp        r1, r0
00303a84  blt        #0x3039c4
00303a86  nop        
00303a88  mov.w      r0, #0x164
00303a8c  ldr        r0, [r0, r4]
00303a8e  cmp        r0, #2
00303a90  bne        #0x303aae
00303a92  mov.w      r0, #0x134
00303a96  ldr        r1, [r0, r4]
00303a98  b          #0x303a9c
00303a9a  b          #0x303aba
00303a9c  mov.w      r0, #0x174
00303aa0  ldr        r0, [r0, r4]
00303aa2  cmp        r1, r0
00303aa4  blt        #0x303aae
00303aa6  movs       r1, #1
00303aa8  mov.w      r0, #0x164
00303aac  str        r1, [r0, r4]
00303aae  ldr        r0, [pc, #0x184]
00303ab0  ldrb       r0, [r0]
00303ab2  adds       r0, r0, #1
00303ab4  ldr        r1, [pc, #0x17c]
00303ab6  strb       r0, [r1]
00303ab8  b          #0x303ac4
00303aba  mov        r1, sp
00303abc  mov        r0, r4
00303abe  bl         #0x303d38
00303ac2  mov        r5, r0
00303ac4  cbz        r5, #0x303afc
00303ac6  movs       r2, #0
00303ac8  movs       r1, #1
00303aca  ldr.w      r0, [r4, #0x1c8]
00303ace  bl         #0x303c9c
00303ad2  ldr.w      r0, [r4, #0x214]
00303ad6  cmp        r0, #1
00303ad8  bne        #0x303ae0
00303ada  mov        r0, r4
00303adc  bl         #0x303d42
00303ae0  cmp        r5, #1
00303ae2  bne        #0x303aee
00303ae4  movs       r0, #0
00303ae6  str.w      r0, [r4, #0x100]
00303aea  movs       r5, #0
00303aec  b          #0x303af6
00303aee  movs       r0, #3
00303af0  str.w      r0, [r4, #0x100]
00303af4  subs       r5, r0, #4
00303af6  movs       r0, #0
00303af8  str.w      r0, [r4, #0x1c0]
00303afc  nop        
00303afe  movs       r3, #0x1a
00303b00  movs       r2, #0
00303b02  mov        r1, r2
00303b04  ldr.w      r0, [r4, #0x1ac]
00303b08  bl         #0x303c8e
00303b0c  ldr        r0, [sp]
00303b0e  cmp        r0, #1
00303b10  bge        #0x303b16
00303b12  movs       r0, #1
00303b14  str        r0, [sp]
00303b16  ldr        r0, [sp]
00303b18  cbz        r0, #0x303b5c
00303b1a  mov.w      r0, #0x164
00303b1e  ldr        r0, [r0, r4]
00303b20  cbnz       r0, #0x303b30
00303b22  movs       r3, #0x31
00303b24  movs       r2, #0
00303b26  mov        r1, r2
00303b28  ldr        r0, [sp]
00303b2a  bl         #0x303c78
00303b2e  b          #0x303b5c
00303b30  mov.w      r8, #0
00303b34  b          #0x303b54
00303b36  ldr.w      r0, [r4, #0x184]
00303b3a  cbz        r0, #0x303b44
00303b3c  movs       r0, #0
00303b3e  str.w      r0, [r4, #0x180]
00303b42  b          #0x303b5a
00303b44  movs       r3, #0x31
00303b46  movs       r2, #0
00303b48  mov        r1, r2
00303b4a  movs       r0, #1
00303b4c  bl         #0x303c78
00303b50  add.w      r8, r8, #1
00303b54  ldr        r0, [sp]
00303b56  cmp        r8, r0
00303b58  blt        #0x303b36
00303b5a  nop        
00303b5c  movs       r5, #0
00303b5e  b          #0x30396c
00303b60  movs       r0, #0
00303b62  str.w      r0, [r4, #0x1cc]
00303b66  movs       r3, #0x1a
00303b68  movs       r2, #0
00303b6a  mov        r1, r2
00303b6c  ldr.w      r0, [r4, #0x1ac]
00303b70  bl         #0x303c8e
00303b74  movs       r3, #0xc
00303b76  movs       r2, #0
00303b78  mov        r1, r2
00303b7a  mov        r0, r2
00303b7c  bl         #0x303c8e
00303b80  movs       r0, #0
00303b82  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
00303b86  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
00303b8a  mov        r6, r0
00303b8c  mov        r4, r1
00303b8e  mov        r5, r6
00303b90  ldr.w      r0, [r5, #0x218]
00303b94  cbz        r0, #0x303be0
00303b96  mov.w      r0, #0x140
00303b9a  ldr        r0, [r0, r5]
00303b9c  ldrh       r0, [r0, #8]
00303b9e  sxth       r0, r0
00303ba0  strh.w     r0, [sp, #8]
00303ba4  mov.w      r0, #0x140
00303ba8  ldr        r0, [r0, r5]
00303baa  ldr        r0, [r0]
00303bac  str        r0, [sp]
00303bae  mov.w      r0, #0x140
00303bb2  ldr        r0, [r0, r5]
00303bb4  ldr        r0, [r0, #4]
00303bb6  str        r0, [sp, #4]
00303bb8  mov.w      r0, #0x140
00303bbc  ldr        r0, [r0, r5]
00303bbe  ldrh       r0, [r0, #0xc]
00303bc0  sxth       r0, r0
00303bc2  strh.w     r0, [sp, #0xa]
00303bc6  mov.w      r0, #0x140
00303bca  ldr        r0, [r0, r5]
00303bcc  ldrh       r0, [r0, #0x10]
00303bce  sxth       r0, r0
00303bd0  strh.w     r0, [sp, #0xc]
00303bd4  mov        r2, sp
00303bd6  movs       r1, #0xa
00303bd8  ldr.w      r0, [r5, #0x1e4]
00303bdc  bl         #0x303c9e
00303be0  ldr.w      r0, [r5, #0x21c]
00303be4  cmp        r0, #1
00303be6  bne        #0x303c04
00303be8  ldrd       r0, r1, [r4, #0xc]
00303bec  mul        r7, r0, r1
00303bf0  asrs       r1, r7, #0x1f
00303bf2  add.w      r1, r7, r1, lsr #29
00303bf6  asrs       r2, r1, #3
00303bf8  movs       r3, #0xd
00303bfa  movs       r1, #0
00303bfc  ldr        r0, [r4]
00303bfe  bl         #0x303c7a
00303c02  b          #0x303c6e
00303c04  ldr        r0, [r4, #8]
00303c06  cmp        r0, #1
00303c08  bne        #0x303c54
00303c0a  movs       r0, #0x8c
00303c0c  ldr        r0, [r0, r5]
00303c0e  cmp        r0, #2
00303c10  bne        #0x303c38
00303c12  ldrd       r0, r1, [r4, #0xc]
00303c16  mul        r7, r0, r1
00303c1a  asrs       r3, r7, #0x1f
00303c1c  add.w      r3, r7, r3, lsr #29
00303c20  asrs       r2, r3, #3
00303c22  ldr        r1, [r4]
00303c24  mov        r0, r1
00303c26  movs       r3, #0xd
00303c28  bl         #0x303c7a
00303c2c  b          #0x303c6e
00303c2e  movs       r0, r0
00303c30  ldrb       r0, [r3]
00303c32  movs       r3, r2
00303c34  ldrb       r6, [r1]
00303c36  movs       r3, r2
00303c38  ldrd       r0, r1, [r4, #0xc]
00303c3c  mul        r7, r0, r1
00303c40  asrs       r1, r7, #0x1f
00303c42  add.w      r1, r7, r1, lsr #29
00303c46  asrs       r2, r1, #3
00303c48  movs       r3, #0xd
00303c4a  movs       r1, #0
00303c4c  ldr        r0, [r4]
00303c4e  bl         #0x303c7a
00303c52  b          #0x303c6e
00303c54  ldrd       r0, r1, [r4, #0xc]
00303c58  mul        r7, r0, r1
00303c5c  asrs       r3, r7, #0x1f
00303c5e  add.w      r3, r7, r3, lsr #29
00303c62  asrs       r2, r3, #3
00303c64  movs       r3, #0xd
00303c66  ldrd       r0, r1, [r4]
00303c6a  bl         #0x303c7a
00303c6e  movs       r0, #0
00303c70  add        sp, #0x10
00303c72  pop.w      {r4, r5, r6, r7, r8, pc}
00303c76  movs       r0, r0
00303c78  svc        #0xf
00303c7a  svc        #0xb
00303c7c  svc        #0x41
00303c7e  svc        #0x11
00303c80  svc        #6
00303c82  svc        #2
00303c84  svc        #0x41
00303c86  svc        #0x40
00303c88  svc        #0x40
00303c8a  svc        #0x42
00303c8c  svc        #0x40
00303c8e  svc        #0x10
00303c90  svc        #7
00303c92  svc        #9
00303c94  svc        #0xa
00303c96  svc        #8
00303c98  svc        #1
00303c9a  svc        #0x41
00303c9c  svc        #0x43
00303c9e  svc        #0x45
00303ca0  svc        #0
00303ca2  movw       ip, #0x1e01
00303ca6  movt       ip, #0x1a83
00303caa  bx         ip
00303cac  movw       ip, #0x1e01
00303cb0  movt       ip, #0x1a81
00303cb4  bx         ip
00303cb6  movw       ip, #0x1f17
00303cba  movt       ip, #0x1a83
00303cbe  bx         ip
00303cc0  movw       ip, #0x221b
00303cc4  movt       ip, #0x1a8d
00303cc8  bx         ip
00303cca  movw       ip, #0x1e5d
00303cce  movt       ip, #0x1a81
00303cd2  bx         ip
00303cd4  movw       ip, #0x2433
00303cd8  movt       ip, #0x1a81
00303cdc  bx         ip
00303cde  movw       ip, #0x1e81
00303ce2  movt       ip, #0x1a81
00303ce6  bx         ip
00303ce8  movw       ip, #0x237d
00303cec  movt       ip, #0x1a81
00303cf0  bx         ip
00303cf2  movw       ip, #0x20b7
00303cf6  movt       ip, #0x1a89
00303cfa  bx         ip
00303cfc  movw       ip, #0x1fe9
00303d00  movt       ip, #0x1a83
00303d04  bx         ip
00303d06  movw       ip, #0x2023
00303d0a  movt       ip, #0x1a89
00303d0e  bx         ip
00303d10  movw       ip, #0x1ff9
00303d14  movt       ip, #0x1a83
00303d18  bx         ip
00303d1a  movw       ip, #0x1e83
00303d1e  movt       ip, #0x1a8b
00303d22  bx         ip
00303d24  movw       ip, #0x1e01
00303d28  movt       ip, #0x1a87
00303d2c  bx         ip
00303d2e  movw       ip, #0x1eb9
00303d32  movt       ip, #0x1a8b
00303d36  bx         ip
00303d38  movw       ip, #0x1e01
00303d3c  movt       ip, #0x1a89
00303d40  bx         ip
00303d42  movw       ip, #0x1e43
00303d46  movt       ip, #0x1a8b
00303d4a  bx         ip
