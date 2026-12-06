; KEY.DRV  code seg file=0x800..0xe78 runtime=0x112600..0x112c78 mode=arm32 insns=734 skipped=0
; export=0x2030bc init=0xc800421 exit=0xc820401 data=0x203080..0x2030d4 extra(file off,size)=0x1800,0x2000
00112600  ldr        r1, [pc, #0x28]
00112602  strb       r0, [r1]
00112604  bx         lr
00112606  ldr        r2, [pc, #0x28]
00112608  ldr        r2, [r2, #0x3c]
0011260a  ubfx       r0, r2, #0, #0xa
0011260e  ldr        r2, [pc, #0x24]
00112610  ldrsb.w    r1, [r2]
00112614  and        r2, r1, #0x10
00112618  cbnz       r2, #0x112622
0011261a  and        r2, r1, #0xf
0011261e  add        r0, r2
00112620  b          #0x112628
00112622  and        r2, r1, #0xf
00112626  subs       r0, r0, r2
00112628  bx         lr
0011262a  movs       r0, r0
0011262c  adds       r0, #0x84
0011262e  movs       r0, r4
00112630  movs       r0, r0
00112632  stm        r0!, {r0}
00112634  ldrb       r0, [r0, #0x1e]
00112636  movs       r0, r4
00112638  push       {r3, r4, r5, lr}
0011263a  mov        r4, r0
0011263c  movs       r5, #0
0011263e  cbz        r4, #0x112674
00112640  ldr        r0, [pc, #0x3f4]
00112642  ldrb       r0, [r0]
00112644  adds       r0, r0, #1
00112646  ldr        r1, [pc, #0x3f0]
00112648  strb       r0, [r1]
0011264a  movs       r0, #0
0011264c  ldr        r1, [pc, #0x3ec]
0011264e  strb       r0, [r1]
00112650  ldr        r0, [pc, #0x3e4]
00112652  ldrb       r0, [r0]
00112654  cmp        r0, #0xa
00112656  ble        #0x1126a4
00112658  movs       r0, #0
0011265a  ldr        r1, [pc, #0x3dc]
0011265c  strb       r0, [r1]
0011265e  ldr        r0, [pc, #0x3e0]
00112660  ldrb       r0, [r0]
00112662  cmp        r0, #1
00112664  beq        #0x1126a4
00112666  movs       r0, #1
00112668  ldr        r1, [pc, #0x3d4]
0011266a  strb       r0, [r1]
0011266c  movs       r5, #1
0011266e  movs       r0, #0xf0
00112670  str        r0, [sp]
00112672  b          #0x1126a4
00112674  ldr        r0, [pc, #0x3c4]
00112676  ldrb       r0, [r0]
00112678  adds       r0, r0, #1
0011267a  ldr        r1, [pc, #0x3c0]
0011267c  strb       r0, [r1]
0011267e  movs       r0, #0
00112680  ldr        r1, [pc, #0x3b4]
00112682  strb       r0, [r1]
00112684  ldr        r0, [pc, #0x3b4]
00112686  ldrb       r0, [r0]
00112688  cmp        r0, #0xa
0011268a  ble        #0x1126a4
0011268c  movs       r0, #0
0011268e  ldr        r1, [pc, #0x3ac]
00112690  strb       r0, [r1]
00112692  ldr        r0, [pc, #0x3ac]
00112694  ldrb       r0, [r0]
00112696  cbz        r0, #0x1126a4
00112698  movs       r0, #0
0011269a  ldr        r1, [pc, #0x3a4]
0011269c  strb       r0, [r1]
0011269e  movs       r5, #1
001126a0  movs       r0, #0xf1
001126a2  str        r0, [sp]
001126a4  cmp        r5, #1
001126a6  bne        #0x1126b4
001126a8  movs       r3, #0x18
001126aa  movs       r2, #0
001126ac  mov        r1, sp
001126ae  movs       r0, #3
001126b0  bl         #0x112c44
001126b4  pop        {r3, r4, r5, pc}
001126b6  push       {r3, r4, r5, lr}
001126b8  mov        r4, r0
001126ba  ldrb       r0, [r4]
001126bc  str        r0, [sp]
001126be  ldrb       r0, [r4]
001126c0  cbnz       r0, #0x1126d8
001126c2  ldrb       r0, [r4, #2]
001126c4  ldr        r1, [sp]
001126c6  orr.w      r0, r1, r0, lsl #8
001126ca  str        r0, [sp]
001126cc  ldrh       r0, [r4, #4]
001126ce  ldr        r1, [sp]
001126d0  orr.w      r0, r1, r0, lsl #16
001126d4  str        r0, [sp]
001126d6  b          #0x1126fc
001126d8  ldrb       r0, [r4]
001126da  cmp        r0, #1
001126dc  bne        #0x1126fc
001126de  ldrh       r0, [r4, #2]
001126e0  ldr        r1, [sp]
001126e2  orr.w      r0, r1, r0, lsl #8
001126e6  str        r0, [sp]
001126e8  ldrh       r0, [r4, #4]
001126ea  ldr        r1, [sp]
001126ec  orr.w      r0, r1, r0, lsl #18
001126f0  str        r0, [sp]
001126f2  ldrb       r0, [r4, #6]
001126f4  ldr        r1, [sp]
001126f6  orr.w      r0, r1, r0, lsl #28
001126fa  str        r0, [sp]
001126fc  movs       r3, #0x18
001126fe  movs       r2, #0
00112700  mov        r1, sp
00112702  movs       r0, #4
00112704  bl         #0x112c44
00112708  cbnz       r0, #0x11270e
0011270a  movs       r0, #1
0011270c  pop        {r3, r4, r5, pc}
0011270e  movs       r0, #0
00112710  b          #0x11270c
00112712  push       {r1, r2, r3, r4, r5, lr}
00112714  mov        r4, r0
00112716  movs       r0, #0
00112718  strb.w     r0, [sp, #4]
0011271c  ldr        r0, [pc, #0x324]
0011271e  ldr        r0, [r0]
00112720  cmp        r4, r0
00112722  bne        #0x11276c
00112724  ldr        r0, [pc, #0x320]
00112726  ldr        r0, [r0]
00112728  adds       r0, r0, #1
0011272a  ldr        r1, [pc, #0x31c]
0011272c  str        r0, [r1]
0011272e  mov        r0, r1
00112730  ldr        r0, [r0]
00112732  cmp        r0, #5
00112734  bne        #0x112748
00112736  ldr        r0, [pc, #0x30c]
00112738  ldrb       r0, [r0]
0011273a  strb.w     r0, [sp, #6]
0011273e  mov.w      r1, #0x1000
00112742  strh.w     r1, [sp, #8]
00112746  b          #0x112764
00112748  ldr        r0, [pc, #0x2fc]
0011274a  ldr        r0, [r0]
0011274c  cmp        r0, #5
0011274e  bls        #0x112762
00112750  ldr        r0, [pc, #0x2f0]
00112752  ldrb       r0, [r0]
00112754  strb.w     r0, [sp, #6]
00112758  mov.w      r1, #0x800
0011275c  strh.w     r1, [sp, #8]
00112760  b          #0x112764
00112762  pop        {r1, r2, r3, r4, r5, pc}
00112764  add        r0, sp, #4
00112766  bl         #0x1126b6
0011276a  b          #0x112762
0011276c  cmp        r4, #0x30
0011276e  bne        #0x1127a4
00112770  ldr        r0, [pc, #0x2d4]
00112772  ldr        r0, [r0]
00112774  cmp        r0, #0xd
00112776  blo        #0x112786
00112778  movs       r3, #0x19
0011277a  movs       r2, #0
0011277c  mov        r1, sp
0011277e  movs       r0, #4
00112780  bl         #0x112c44
00112784  nop        
00112786  movs       r0, #0
00112788  ldr        r1, [pc, #0x2bc]
0011278a  str        r0, [r1]
0011278c  ldr        r0, [pc, #0x2b4]
0011278e  ldrb       r0, [r0]
00112790  strb.w     r0, [sp, #6]
00112794  mov.w      r1, #0x400
00112798  strh.w     r1, [sp, #8]
0011279c  movs       r0, #0
0011279e  ldr        r1, [pc, #0x2a4]
001127a0  str        r0, [r1]
001127a2  b          #0x1127be
001127a4  ldr        r0, [pc, #0x29c]
001127a6  str        r4, [r0]
001127a8  uxtb       r0, r4
001127aa  strb.w     r0, [sp, #6]
001127ae  mov.w      r1, #0x2000
001127b2  strh.w     r1, [sp, #8]
001127b6  movs       r0, #1
001127b8  ldr        r1, [pc, #0x28c]
001127ba  str        r0, [r1]
001127bc  nop        
001127be  nop        
001127c0  add        r0, sp, #4
001127c2  bl         #0x1126b6
001127c6  nop        
001127c8  b          #0x112762
001127ca  push       {r4, lr}
001127cc  bl         #0x112606
001127d0  mov        r4, r0
001127d2  ldr        r0, [pc, #0x278]
001127d4  ldrh       r0, [r0]
001127d6  cmp        r4, r0
001127d8  blo        #0x11284c
001127da  movs       r0, #0
001127dc  ldr        r1, [pc, #0x270]
001127de  strb       r0, [r1]
001127e0  ldr        r0, [pc, #0x270]
001127e2  ldrb       r0, [r0]
001127e4  cmp        r0, #5
001127e6  bge        #0x1127f4
001127e8  ldr        r0, [pc, #0x268]
001127ea  ldrb       r0, [r0]
001127ec  adds       r0, r0, #1
001127ee  ldr        r1, [pc, #0x264]
001127f0  strb       r0, [r1]
001127f2  pop        {r4, pc}
001127f4  ldr        r0, [pc, #0x260]
001127f6  ldrb       r0, [r0]
001127f8  cbnz       r0, #0x112806
001127fa  movs       r0, #1
001127fc  ldr        r1, [pc, #0x258]
001127fe  strb       r0, [r1]
00112800  movs       r0, #0
00112802  bl         #0x112600
00112806  ldr        r0, [pc, #0x254]
00112808  ldrb       r0, [r0]
0011280a  cbnz       r0, #0x112822
0011280c  movw       r0, #0x3ab
00112810  cmp        r4, r0
00112812  blo        #0x112872
00112814  movs       r0, #0
00112816  ldr        r1, [pc, #0x248]
00112818  strb       r0, [r1]
0011281a  movs       r0, #1
0011281c  bl         #0x112c6e
00112820  b          #0x112872
00112822  movw       r0, #0x395
00112826  cmp        r4, r0
00112828  bhi        #0x112872
0011282a  movs       r0, #0
0011282c  ldr        r1, [pc, #0x234]
0011282e  strb       r0, [r1]
00112830  ldr        r0, [pc, #0x22c]
00112832  ldrb       r0, [r0]
00112834  cmp        r0, #5
00112836  bge        #0x112844
00112838  ldr        r0, [pc, #0x224]
0011283a  ldrb       r0, [r0]
0011283c  adds       r0, r0, #1
0011283e  ldr        r1, [pc, #0x220]
00112840  strb       r0, [r1]
00112842  b          #0x1127f2
00112844  movs       r0, #0
00112846  bl         #0x112c6e
0011284a  b          #0x112872
0011284c  movs       r0, #0
0011284e  ldr        r1, [pc, #0x204]
00112850  strb       r0, [r1]
00112852  ldr        r0, [pc, #0x1fc]
00112854  ldrb       r0, [r0]
00112856  cmp        r0, #5
00112858  bge        #0x112866
0011285a  ldr        r0, [pc, #0x1f4]
0011285c  ldrb       r0, [r0]
0011285e  adds       r0, r0, #1
00112860  ldr        r1, [pc, #0x1ec]
00112862  strb       r0, [r1]
00112864  b          #0x1127f2
00112866  ldr        r0, [pc, #0x1f4]
00112868  ldrb       r0, [r0]
0011286a  cbz        r0, #0x112872
0011286c  movs       r0, #0
0011286e  bl         #0x112c6e
00112872  nop        
00112874  b          #0x1127f2
00112876  push       {r2, r3, r4, r5, r6, lr}
00112878  mov        r4, r0
0011287a  movs       r0, #0
0011287c  strb.w     r0, [sp]
00112880  movs       r3, #0xb
00112882  movs       r2, #2
00112884  mov        r1, r4
00112886  adr        r0, #0x1e0
00112888  bl         #0x112c5a
0011288c  movs       r0, #0xf
0011288e  strb.w     r0, [sp, #2]
00112892  cbz        r4, #0x11289a
00112894  mov.w      r1, #0x2000
00112898  b          #0x11289e
0011289a  mov.w      r1, #0x400
0011289e  strh.w     r1, [sp, #4]
001128a2  mov        r0, sp
001128a4  bl         #0x1126b6
001128a8  mov        r5, r0
001128aa  movs       r3, #0xb
001128ac  movs       r2, #2
001128ae  mov        r1, r5
001128b0  adr        r0, #0x1c0
001128b2  bl         #0x112c5a
001128b6  pop        {r2, r3, r4, r5, r6, pc}
001128b8  mov        r1, r0
001128ba  and        r1, r1, #0x1f
001128be  ldr        r2, [pc, #0x1bc]
001128c0  ldr        r0, [r2]
001128c2  movs       r2, #1
001128c4  lsls       r2, r1
001128c6  ands       r2, r0
001128c8  cbz        r2, #0x1128ce
001128ca  movs       r2, #1
001128cc  b          #0x1128d0
001128ce  movs       r2, #0
001128d0  mov        r0, r2
001128d2  bx         lr
001128d4  mov        r2, r0
001128d6  and        r1, r1, #0x1f
001128da  ldr        r3, [pc, #0x1a0]
001128dc  subs       r3, #0x30
001128de  ldr        r0, [r3]
001128e0  cbnz       r2, #0x1128ea
001128e2  movs       r3, #1
001128e4  lsls       r3, r1
001128e6  bics       r0, r3
001128e8  b          #0x1128f0
001128ea  movs       r3, #1
001128ec  lsls       r3, r1
001128ee  orrs       r0, r3
001128f0  ldr        r3, [pc, #0x188]
001128f2  subs       r3, #0x30
001128f4  str        r0, [r3]
001128f6  bx         lr
001128f8  mov        r2, r0
001128fa  movs       r0, #0
001128fc  ldr        r3, [pc, #0x180]
001128fe  ldr.w      r0, [r3, r1, lsl #2]
00112902  cbz        r2, #0x11290e
00112904  orr        r0, r0, #0x40
00112908  bic        r0, r0, #0x80
0011290c  b          #0x112916
0011290e  orr        r0, r0, #0x80
00112912  bic        r0, r0, #0x40
00112916  ldr        r3, [pc, #0x168]
00112918  str.w      r0, [r3, r1, lsl #2]
0011291c  bx         lr
0011291e  push       {r4, r5, r6, lr}
00112920  movs       r4, #0
00112922  movs       r1, #0x38
00112924  movs       r0, #0
00112926  bl         #0x1128f8
0011292a  movs       r5, #0
0011292c  b          #0x112968
0011292e  asrs       r4, r4, #1
00112930  movs       r1, #0x37
00112932  movs       r0, #0
00112934  bl         #0x1128d4
00112938  movs       r3, #0x1e
0011293a  movs       r2, #0
0011293c  mov        r1, r2
0011293e  movs       r0, #6
00112940  bl         #0x112c44
00112944  movs       r1, #0x37
00112946  movs       r0, #1
00112948  bl         #0x1128d4
0011294c  movs       r0, #0x38
0011294e  bl         #0x1128b8
00112952  cbz        r0, #0x112958
00112954  orr        r4, r4, #0x80
00112958  movs       r3, #0x1e
0011295a  movs       r2, #0
0011295c  mov        r1, r2
0011295e  movs       r0, #6
00112960  bl         #0x112c44
00112964  adds       r0, r5, #1
00112966  uxtb       r5, r0
00112968  cmp        r5, #8
0011296a  blt        #0x11292e
0011296c  mov        r0, r4
0011296e  pop        {r4, r5, r6, pc}
00112970  push       {r4, r5, r6, lr}
00112972  mov        r4, r0
00112974  movs       r1, #0x38
00112976  movs       r0, #1
00112978  bl         #0x1128f8
0011297c  movs       r5, #0
0011297e  b          #0x1129c6
00112980  movs       r1, #0x37
00112982  movs       r0, #0
00112984  bl         #0x1128d4
00112988  and        r0, r4, #1
0011298c  cbz        r0, #0x112998
0011298e  movs       r1, #0x38
00112990  movs       r0, #1
00112992  bl         #0x1128d4
00112996  b          #0x1129a0
00112998  movs       r1, #0x38
0011299a  movs       r0, #0
0011299c  bl         #0x1128d4
001129a0  movs       r3, #0x1e
001129a2  movs       r2, #0
001129a4  mov        r1, r2
001129a6  movs       r0, #6
001129a8  bl         #0x112c44
001129ac  movs       r1, #0x37
001129ae  movs       r0, #1
001129b0  bl         #0x1128d4
001129b4  movs       r3, #0x1e
001129b6  movs       r2, #0
001129b8  mov        r1, r2
001129ba  movs       r0, #6
001129bc  bl         #0x112c44
001129c0  asrs       r4, r4, #1
001129c2  adds       r0, r5, #1
001129c4  uxtb       r5, r0
001129c6  cmp        r5, #8
001129c8  blt        #0x112980
001129ca  pop        {r4, r5, r6, pc}
001129cc  push       {r3, r4, r5, r6, r7, lr}
001129ce  mov        r4, r0
001129d0  movs       r5, #0
001129d2  cbz        r4, #0x1129d8
001129d4  movs       r6, #0xa6
001129d6  b          #0x1129da
001129d8  movs       r6, #0x59
001129da  mov        r0, r6
001129dc  bl         #0x112970
001129e0  cbnz       r4, #0x1129e6
001129e2  movs       r0, #0
001129e4  pop        {r3, r4, r5, r6, r7, pc}
001129e6  bl         #0x11291e
001129ea  strb.w     r0, [sp]
001129ee  bl         #0x11291e
001129f2  strb.w     r0, [sp, #1]
001129f6  bl         #0x11291e
001129fa  strb.w     r0, [sp, #2]
001129fe  ldrb.w     r0, [sp]
00112a02  ldrb.w     r1, [sp, #1]
00112a06  add        r0, r1
00112a08  adds       r0, #0xaa
00112a0a  add        r0, r5
00112a0c  uxth       r5, r0
00112a0e  uxtb       r5, r5
00112a10  ldrb.w     r0, [sp, #2]
00112a14  cmp        r0, r5
00112a16  bne        #0x112ab2
00112a18  ldrb.w     r0, [sp]
00112a1c  cmp        r0, #2
00112a1e  bne        #0x112ab2
00112a20  ldrb.w     r0, [sp, #1]
00112a24  cmp        r0, #8
00112a26  beq        #0x112a9e
00112a28  bgt        #0x112a84
00112a2a  cmp        r0, #1
00112a2c  beq        #0x112a92
00112a2e  cmp        r0, #2
00112a30  beq        #0x112a96
00112a32  cmp        r0, #4
00112a34  bne        #0x112aae
00112a36  b          #0x112a9a
00112a38  adds       r0, #0xb9
00112a3a  movs       r0, r4
00112a3c  adds       r0, #0xba
00112a3e  movs       r0, r4
00112a40  adds       r0, #0xb2
00112a42  movs       r0, r4
00112a44  adds       r0, #0xa8
00112a46  movs       r0, r4
00112a48  adds       r0, #0xa4
00112a4a  movs       r0, r4
00112a4c  adds       r0, #0x86
00112a4e  movs       r0, r4
00112a50  adds       r0, #0x91
00112a52  movs       r0, r4
00112a54  adds       r0, #0x8a
00112a56  movs       r0, r4
00112a58  adds       r0, #0x89
00112a5a  movs       r0, r4
00112a5c  adds       r0, #0x90
00112a5e  movs       r0, r4
00112a60  adds       r0, #0x93
00112a62  movs       r0, r4
00112a64  adds       r0, #0x92
00112a66  movs       r0, r4
00112a68  str        r2, [r6, #0x54]
00112a6a  ldrsh      r3, [r4, r5]
00112a6c  ldr        r4, [r4, #0x74]
00112a6e  ldr        r7, [r6, #0x64]
00112a70  movs       r5, r7
00112a72  movs       r0, r0
00112a74  ldr        r2, [r4, #0x74]
00112a76  subs       r5, #0x6b
00112a78  movs       r0, r0
00112a7a  movs       r0, r0
00112a7c  lsls       r4, r6, #8
00112a7e  stm        r0!, {r2, r3, r4}
00112a80  movs       r4, r0
00112a82  stm        r0!, {r2, r3, r4}
00112a84  cmp        r0, #0x10
00112a86  beq        #0x112aa2
00112a88  cmp        r0, #0x20
00112a8a  beq        #0x112aa6
00112a8c  cmp        r0, #0x40
00112a8e  bne        #0x112aae
00112a90  b          #0x112aaa
00112a92  movs       r0, #3
00112a94  b          #0x1129e4
00112a96  movs       r0, #4
00112a98  b          #0x1129e4
00112a9a  movs       r0, #9
00112a9c  b          #0x1129e4
00112a9e  movs       r0, #5
00112aa0  b          #0x1129e4
00112aa2  movs       r0, #7
00112aa4  b          #0x1129e4
00112aa6  movs       r0, #0xa
00112aa8  b          #0x1129e4
00112aaa  movs       r0, #6
00112aac  b          #0x1129e4
00112aae  movs       r0, #0
00112ab0  b          #0x1129e4
00112ab2  movs       r0, #0
00112ab4  b          #0x1129e4
00112ab6  push       {r4, r5, r6, lr}
00112ab8  movs       r4, #0
00112aba  ldr        r0, [pc, #0x164]
00112abc  ldr        r0, [r0, #0x50]
00112abe  ubfx       r5, r0, #0, #0xa
00112ac2  cmp        r5, #0x60
00112ac4  bhs        #0x112ae6
00112ac6  ldr        r0, [pc, #0x15c]
00112ac8  ldrb       r0, [r0]
00112aca  cmp        r0, #0x66
00112acc  bne        #0x112ad4
00112ace  movs       r0, #1
00112ad0  ldr        r1, [pc, #0x150]
00112ad2  strb       r0, [r1]
00112ad4  ldr        r0, [pc, #0x14c]
00112ad6  ldrb       r0, [r0]
00112ad8  cbnz       r0, #0x112b06
00112ada  movs       r0, #1
00112adc  ldr        r1, [pc, #0x144]
00112ade  strb       r0, [r1]
00112ae0  bl         #0x112876
00112ae4  pop        {r4, r5, r6, pc}
00112ae6  ldr        r0, [pc, #0x13c]
00112ae8  ldrb       r0, [r0]
00112aea  cmp        r0, #0x66
00112aec  bne        #0x112af4
00112aee  movs       r0, #0
00112af0  ldr        r1, [pc, #0x130]
00112af2  strb       r0, [r1]
00112af4  ldr        r0, [pc, #0x12c]
00112af6  ldrb       r0, [r0]
00112af8  cbz        r0, #0x112b06
00112afa  movs       r0, #0
00112afc  ldr        r1, [pc, #0x124]
00112afe  strb       r0, [r1]
00112b00  bl         #0x112876
00112b04  b          #0x112ae4
00112b06  ldr        r0, [pc, #0x120]
00112b08  ldrb       r0, [r0]
00112b0a  bl         #0x1129cc
00112b0e  mov        r4, r0
00112b10  ldr        r0, [pc, #0x10c]
00112b12  ldr        r0, [r0, #0x2c]
00112b14  and        r0, r0, #2
00112b18  cbz        r0, #0x112b2a
00112b1a  movs       r4, #0x81
00112b1c  movs       r5, #0
00112b1e  ldr        r0, [pc, #0x100]
00112b20  ldr        r0, [r0, #0x2c]
00112b22  orr        r0, r0, #2
00112b26  ldr        r1, [pc, #0xf8]
00112b28  str        r0, [r1, #0x2c]
00112b2a  cbnz       r4, #0x112b48
00112b2c  movs       r6, #0
00112b2e  ldr        r0, [pc, #0xfc]
00112b30  ldr        r0, [r0]
00112b32  and        r0, r0, #0x20000
00112b36  cbnz       r0, #0x112b3c
00112b38  movs       r0, #1
00112b3a  b          #0x112b3e
00112b3c  movs       r0, #0
00112b3e  mov        r6, r0
00112b40  mov        r0, r6
00112b42  bl         #0x112638
00112b46  nop        
00112b48  ldr        r0, [pc, #0xe4]
00112b4a  ldrb       r0, [r0]
00112b4c  cmp        r4, r0
00112b4e  beq        #0x112bd8
00112b50  ldr        r0, [pc, #0xe0]
00112b52  ldrb       r0, [r0]
00112b54  cmp        r4, r0
00112b56  bne        #0x112bc6
00112b58  ldr        r0, [pc, #0xdc]
00112b5a  ldrb       r0, [r0]
00112b5c  adds       r0, r0, #1
00112b5e  ldr        r1, [pc, #0xd8]
00112b60  strb       r0, [r1]
00112b62  mov        r0, r1
00112b64  ldrb       r0, [r0]
00112b66  cmp        r0, #3
00112b68  ble        #0x112b6e
00112b6a  movs       r0, #3
00112b6c  strb       r0, [r1]
00112b6e  ldr        r0, [pc, #0xc8]
00112b70  ldrb       r0, [r0]
00112b72  cmp        r0, #3
00112b74  bne        #0x112c10
00112b76  cbz        r4, #0x112b9e
00112b78  ldr        r0, [pc, #0xc0]
00112b7a  ldrb       r0, [r0]
00112b7c  cmp        r0, #1
00112b7e  bne        #0x112b86
00112b80  movs       r0, #0x30
00112b82  bl         #0x112712
00112b86  ldr        r0, [pc, #0xac]
00112b88  ldrb       r0, [r0]
00112b8a  ldr        r1, [pc, #0xa4]
00112b8c  strb       r0, [r1]
00112b8e  movs       r0, #1
00112b90  ldr        r1, [pc, #0xa8]
00112b92  strb       r0, [r1]
00112b94  ldr        r0, [pc, #0x98]
00112b96  ldrb       r0, [r0]
00112b98  bl         #0x112712
00112b9c  b          #0x112c10
00112b9e  movs       r0, #0
00112ba0  ldr        r1, [pc, #0x9c]
00112ba2  strb       r0, [r1]
00112ba4  ldr        r1, [pc, #0x88]
00112ba6  strb       r0, [r1]
00112ba8  ldr        r1, [pc, #0x88]
00112baa  strb       r0, [r1]
00112bac  ldr        r0, [pc, #0x8c]
00112bae  ldrb       r0, [r0]
00112bb0  cmp        r0, #1
00112bb2  bne        #0x112c10
00112bb4  movs       r0, #0
00112bb6  ldr        r1, [pc, #0x84]
00112bb8  strb       r0, [r1]
00112bba  ldr        r1, [pc, #0x7c]
00112bbc  strb       r0, [r1]
00112bbe  movs       r0, #0x30
00112bc0  bl         #0x112712
00112bc4  b          #0x112c10
00112bc6  ldr        r0, [pc, #0x6c]
00112bc8  strb       r4, [r0]
00112bca  ldr        r0, [pc, #0x70]
00112bcc  ldrb       r0, [r0]
00112bce  cbnz       r0, #0x112c10
00112bd0  movs       r0, #0
00112bd2  ldr        r1, [pc, #0x64]
00112bd4  strb       r0, [r1]
00112bd6  b          #0x112c10
00112bd8  cbz        r4, #0x112bfa
00112bda  ldr        r0, [pc, #0x64]
00112bdc  ldrb       r0, [r0]
00112bde  adds       r0, r0, #1
00112be0  ldr        r1, [pc, #0x5c]
00112be2  strb       r0, [r1]
00112be4  mov        r0, r1
00112be6  ldrb       r0, [r0]
00112be8  cmp        r0, #8
00112bea  bne        #0x112c10
00112bec  movs       r0, #0
00112bee  strb       r0, [r1]
00112bf0  ldr        r0, [pc, #0x3c]
00112bf2  ldrb       r0, [r0]
00112bf4  bl         #0x112712
00112bf8  b          #0x112c10
00112bfa  ldr        r0, [pc, #0x38]
00112bfc  strb       r4, [r0]
00112bfe  movs       r0, #0
00112c00  ldr        r1, [pc, #0x3c]
00112c02  strb       r0, [r1]
00112c04  ldr        r0, [pc, #0x34]
00112c06  ldrb       r0, [r0]
00112c08  cbnz       r0, #0x112c10
00112c0a  movs       r0, #0
00112c0c  ldr        r1, [pc, #0x28]
00112c0e  strb       r0, [r1]
00112c10  nop        
00112c12  b          #0x112ae4
00112c14  push       {r4, lr}
00112c16  bl         #0x1127ca
00112c1a  bl         #0x112ab6
00112c1e  pop        {r4, pc}
00112c20  movs       r0, r0
00112c22  stm        r0!, {r0}
00112c24  adds       r0, #0xb3
00112c26  movs       r0, r4
00112c28  adds       r0, #0xb8
00112c2a  movs       r0, r4
00112c2c  lsls       r0, r6, #8
00112c2e  stm        r0!, {r2, r3, r4}
00112c30  adds       r0, #0x99
00112c32  movs       r0, r4
00112c34  adds       r0, #0x9a
00112c36  movs       r0, r4
00112c38  adds       r0, #0x9b
00112c3a  movs       r0, r4
00112c3c  adds       r0, #0x9d
00112c3e  movs       r0, r4
00112c40  adds       r0, #0x9c
00112c42  movs       r0, r4
00112c44  svc        #0xf
00112c46  svc        #0xb
00112c48  svc        #0x41
00112c4a  svc        #0x11
00112c4c  svc        #6
00112c4e  svc        #2
00112c50  svc        #0x41
00112c52  svc        #0x40
00112c54  svc        #0x40
00112c56  svc        #0x42
00112c58  svc        #0x40
00112c5a  svc        #0x10
00112c5c  svc        #7
00112c5e  svc        #9
00112c60  svc        #0xa
00112c62  svc        #8
00112c64  svc        #1
00112c66  svc        #0x41
00112c68  svc        #0x43
00112c6a  svc        #0x45
00112c6c  svc        #0
00112c6e  movw       ip, #0x27
00112c72  movt       ip, #0x1480
00112c76  bx         ip
