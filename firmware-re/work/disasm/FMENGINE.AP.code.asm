; FMENGINE.AP  code seg file=0x2800..0x2cb8 runtime=0x110800..0x110cb8 mode=arm32 insns=499 skipped=0
00110800  push       {r1, r2, r3, r4, r5, lr}
00110802  mov        r5, r0
00110804  movs       r3, #0x10
00110806  movs       r2, #0
00110808  mov        r1, r2
0011080a  mov        r0, r2
0011080c  bl         #0x110a62
00110810  sxtb       r4, r0
00110812  adds       r0, r4, #1
00110814  cbnz       r0, #0x11081c
00110816  mov.w      r0, #-1
0011081a  pop        {r1, r2, r3, r4, r5, pc}
0011081c  ldr        r0, [pc, #0x48]
0011081e  str        r0, [sp]
00110820  str        r5, [sp, #4]
00110822  ldr        r0, [pc, #0x48]
00110824  ldr        r0, [r0]
00110826  str        r0, [sp, #8]
00110828  movs       r3, #0x33
0011082a  movs       r2, #0
0011082c  mov        r1, r2
0011082e  mov        r0, r2
00110830  bl         #0x110a4c
00110834  movs       r3, #0xd
00110836  mov        r2, r4
00110838  ldr        r0, [pc, #0x34]
0011083a  ldrb       r1, [r0]
0011083c  mov        r0, sp
0011083e  bl         #0x110a62
00110842  cmp        r0, #0
00110844  bge        #0x110864
00110846  movs       r3, #0x11
00110848  movs       r2, #0
0011084a  mov        r1, r2
0011084c  mov        r0, r4
0011084e  bl         #0x110a62
00110852  movs       r3, #0x34
00110854  movs       r2, #0
00110856  mov        r1, r2
00110858  mov        r0, r2
0011085a  bl         #0x110a4c
0011085e  mov.w      r0, #-1
00110862  b          #0x11081a
00110864  movs       r0, #0
00110866  b          #0x11081a
00110868  lsrs       r5, r6, #1
0011086a  movs       r1, r2
0011086c  lsrs       r0, r2, #0x20
0011086e  movs       r0, r4
00110870  lsrs       r4, r2, #0x20
00110872  movs       r0, r4
00110874  push       {r4, r5, r6, lr}
00110876  mov        r4, r0
00110878  movs       r1, #0
0011087a  mov        r0, r4
0011087c  bl         #0x110bbc
00110880  sxtb       r5, r0
00110882  movs       r3, #0xe
00110884  movs       r2, #0
00110886  mov        r1, r2
00110888  mov        r0, r5
0011088a  bl         #0x110a62
0011088e  movs       r0, #0
00110890  pop        {r4, r5, r6, pc}
00110892  push       {r0, r1, r2, r3, r4, lr}
00110894  movs       r4, #0
00110896  b          #0x1108c0
00110898  mov        r0, sp
0011089a  bl         #0x110ab8
0011089e  cmp        r0, #1
001108a0  bne        #0x1108b4
001108a2  mov        r0, sp
001108a4  bl         #0x1108cc
001108a8  mov        r4, r0
001108aa  movw       r0, #0x8015
001108ae  cmp        r4, r0
001108b0  bne        #0x1108b4
001108b2  b          #0x1108c2
001108b4  movs       r3, #0x31
001108b6  movs       r2, #0
001108b8  mov        r1, r2
001108ba  movs       r0, #1
001108bc  bl         #0x110a4c
001108c0  b          #0x110898
001108c2  nop        
001108c4  mov        r0, r4
001108c6  add        sp, #0x10
001108c8  pop        {r4, pc}
001108ca  movs       r0, r0
001108cc  push.w     {r4, r5, r6, r7, r8, lr}
001108d0  mov        r4, r0
001108d2  movs       r6, #0
001108d4  movs       r7, #0
001108d6  movs       r5, #0
001108d8  mov        r8, r5
001108da  nop        
001108dc  nop        
001108de  nop        
001108e0  movw       r2, #0x40d
001108e4  ldr        r0, [r4]
001108e6  subs       r1, r0, r2
001108e8  cmp        r0, r2
001108ea  beq        #0x1109bc
001108ec  bgt        #0x110932
001108ee  movw       r2, #0x407
001108f2  sub.w      r1, r0, r2
001108f6  cmp        r0, r2
001108f8  beq        #0x110980
001108fa  bgt        #0x110924
001108fc  movw       r2, #0x403
00110900  sub.w      r1, r0, r2
00110904  cmp        r0, r2
00110906  beq        #0x11095a
00110908  bgt        #0x11091a
0011090a  cmp.w      r0, #0x102
0011090e  beq        #0x110964
00110910  subw       r0, r0, #0x402
00110914  cmp        r0, #0
00110916  bne        #0x1109fe
00110918  b          #0x110946
0011091a  cmp        r1, #1
0011091c  beq        #0x110962
0011091e  cmp        r1, #3
00110920  bne        #0x110916
00110922  b          #0x110976
00110924  cmp        r1, #6
00110926  bhs        #0x1109fe
00110928  tbb        [pc, r1]
0011092c  cmp        r7, #0x88
0011092e  subs       r1, #0x34
00110930  orrs       r6, r7
00110932  cmp        r1, #0xc
00110934  bhs        #0x110926
00110936  tbb        [pc, r1]
0011093a  ldr        r6, [pc, #0x204]
0011093c  ldr        r3, [r2, r1]
0011093e  str        r5, [r3, #0x34]
00110940  ldr        r0, [r5, #0x54]
00110942  strb       r2, [r6, #0x1d]
00110944  lsrs       r4, r7, #0xd
00110946  mov        r0, r4
00110948  bl         #0x110bc6
0011094c  mov        r6, r0
0011094e  b          #0x110a3e
00110950  mov        r0, r4
00110952  bl         #0x110bd0
00110956  mov        r6, r0
00110958  b          #0x110a3e
0011095a  bl         #0x110bda
0011095e  mov        r6, r0
00110960  b          #0x110a3e
00110962  nop        
00110964  ldr        r0, [pc, #0xe0]
00110966  ldrb       r0, [r0]
00110968  cmp        r0, #2
0011096a  beq        #0x110970
0011096c  bl         #0x110bda
00110970  movw       r6, #0x8015
00110974  b          #0x110a3e
00110976  mov        r0, r4
00110978  bl         #0x110be4
0011097c  mov        r6, r0
0011097e  b          #0x110a3e
00110980  mov        r0, r4
00110982  bl         #0x110bee
00110986  mov        r6, r0
00110988  b          #0x110a3e
0011098a  mov        r0, r4
0011098c  bl         #0x110bf8
00110990  mov        r6, r0
00110992  b          #0x110a3e
00110994  mov        r0, r4
00110996  bl         #0x110c02
0011099a  mov        r6, r0
0011099c  b          #0x110a3e
0011099e  mov        r0, r4
001109a0  bl         #0x110c0c
001109a4  mov        r6, r0
001109a6  b          #0x110a3e
001109a8  mov        r0, r4
001109aa  bl         #0x110c16
001109ae  mov        r6, r0
001109b0  b          #0x110a3e
001109b2  mov        r0, r4
001109b4  bl         #0x110c20
001109b8  mov        r6, r0
001109ba  b          #0x110a3e
001109bc  ldr        r0, [r4, #4]
001109be  ldrb       r5, [r0]
001109c0  mov        r0, r5
001109c2  bl         #0x110a76
001109c6  movs       r0, #1
001109c8  ldr        r1, [r4, #0xc]
001109ca  strb       r0, [r1]
001109cc  mov        r0, r4
001109ce  bl         #0x110c2a
001109d2  movs       r6, #0
001109d4  b          #0x110a3e
001109d6  mov        r0, r4
001109d8  bl         #0x110c34
001109dc  mov        r6, r0
001109de  b          #0x110a3e
001109e0  mov        r0, r4
001109e2  bl         #0x110c3e
001109e6  mov        r6, r0
001109e8  b          #0x110a3e
001109ea  mov        r0, r4
001109ec  bl         #0x110c48
001109f0  mov        r6, r0
001109f2  b          #0x110a3e
001109f4  mov        r0, r4
001109f6  bl         #0x110c52
001109fa  mov        r6, r0
001109fc  b          #0x110a3e
001109fe  b          #0x110a3c
00110a00  mov        r0, r4
00110a02  bl         #0x110c5c
00110a06  mov        r6, r0
00110a08  b          #0x110a3e
00110a0a  mov        r0, r4
00110a0c  bl         #0x110c66
00110a10  mov        r6, r0
00110a12  b          #0x110a3e
00110a14  mov        r0, r4
00110a16  bl         #0x110c70
00110a1a  mov        r6, r0
00110a1c  b          #0x110a3e
00110a1e  mov        r0, r4
00110a20  bl         #0x110c7a
00110a24  mov        r6, r0
00110a26  b          #0x110a3e
00110a28  mov        r0, r4
00110a2a  bl         #0x110c84
00110a2e  mov        r6, r0
00110a30  b          #0x110a3e
00110a32  mov        r0, r4
00110a34  bl         #0x110c8e
00110a38  mov        r6, r0
00110a3a  b          #0x110a3e
00110a3c  nop        
00110a3e  nop        
00110a40  mov        r0, r6
00110a42  pop.w      {r4, r5, r6, r7, r8, pc}
00110a46  movs       r0, r0
00110a48  lsrs       r4, r1, #0x20
00110a4a  movs       r0, r4
00110a4c  svc        #0xf
00110a4e  svc        #0xb
00110a50  svc        #0x41
00110a52  svc        #0x11
00110a54  svc        #6
00110a56  svc        #2
00110a58  svc        #0x41
00110a5a  svc        #0x40
00110a5c  svc        #0x40
00110a5e  svc        #0x42
00110a60  svc        #0x40
00110a62  svc        #0x10
00110a64  svc        #7
00110a66  svc        #9
00110a68  svc        #0xa
00110a6a  svc        #8
00110a6c  svc        #1
00110a6e  svc        #0x41
00110a70  svc        #0x43
00110a72  svc        #0x45
00110a74  svc        #0
00110a76  push       {r4, lr}
00110a78  mov        r4, r0
00110a7a  cbz        r4, #0x110a9a
00110a7c  movs       r3, #4
00110a7e  movs       r2, #0
00110a80  mov        r1, r2
00110a82  movs       r0, #7
00110a84  bl         #0x110a4e
00110a88  movs       r1, #1
00110a8a  add.w      r0, r1, r4, lsr #1
00110a8e  movs       r3, #9
00110a90  movs       r2, #0
00110a92  mov        r1, r2
00110a94  bl         #0x110a6a
00110a98  b          #0x110ab2
00110a9a  movs       r3, #4
00110a9c  movs       r2, #0
00110a9e  mov        r1, r2
00110aa0  mov        r0, r2
00110aa2  bl         #0x110a4e
00110aa6  movs       r3, #9
00110aa8  movs       r2, #0
00110aaa  mov        r1, r2
00110aac  mov        r0, r2
00110aae  bl         #0x110a6a
00110ab2  movs       r0, #0
00110ab4  pop        {r4, pc}
00110ab6  movs       r0, r0
00110ab8  push       {r4, lr}
00110aba  mov        r4, r0
00110abc  ldr        r0, [pc, #0x24]
00110abe  ldrb       r0, [r0]
00110ac0  cmp        r0, #0
00110ac2  ble        #0x110ac8
00110ac4  bl         #0x110aec
00110ac8  ldr        r1, [pc, #0x1c]
00110aca  ldr        r1, [r1]
00110acc  ldrb       r0, [r1, #3]
00110ace  movs       r3, #0x19
00110ad0  movs       r2, #0
00110ad2  mov        r1, r4
00110ad4  bl         #0x110a4c
00110ad8  cbnz       r0, #0x110ade
00110ada  movs       r0, #1
00110adc  pop        {r4, pc}
00110ade  movs       r0, #0
00110ae0  b          #0x110adc
00110ae2  movs       r0, r0
00110ae4  lsrs       r4, r4, #0x20
00110ae6  movs       r0, r4
00110ae8  lsrs       r4, r3, #0x20
00110aea  movs       r0, r4
00110aec  push       {r4, r5, r6, lr}
00110aee  movs       r6, #0
00110af0  b          #0x110b88
00110af2  ldr        r0, [pc, #0xa0]
00110af4  ldr        r0, [r0]
00110af6  add.w      r4, r0, r6, lsl #4
00110afa  ldrb       r0, [r4, #1]
00110afc  cmp        r0, #1
00110afe  beq        #0x110b08
00110b00  ldr        r0, [pc, #0x94]
00110b02  ldrb       r0, [r0, #8]
00110b04  cmp        r0, #2
00110b06  beq        #0x110b84
00110b08  ldrb       r0, [r4, #5]
00110b0a  ldr        r1, [pc, #0x90]
00110b0c  ldrb       r1, [r1]
00110b0e  cmp        r0, r1
00110b10  beq        #0x110b18
00110b12  ldrb       r0, [r4, #5]
00110b14  cmp        r0, #0xff
00110b16  bne        #0x110b84
00110b18  movs       r3, #0x1c
00110b1a  movs       r2, #0
00110b1c  mov        r1, r2
00110b1e  mov        r0, r2
00110b20  bl         #0x110a4c
00110b24  mov        r5, r0
00110b26  ldr        r0, [r4, #8]
00110b28  cmp        r0, r5
00110b2a  bhi        #0x110b68
00110b2c  ldrb       r0, [r4]
00110b2e  cbnz       r0, #0x110b68
00110b30  ldr        r0, [r4, #0xc]
00110b32  cbz        r0, #0x110b68
00110b34  ldrh       r0, [r4, #2]
00110b36  ldr        r1, [r4, #8]
00110b38  subs       r1, r5, r1
00110b3a  cmp        r0, r1
00110b3c  bls        #0x110b48
00110b3e  ldrh       r1, [r4, #2]
00110b40  ldr        r0, [r4, #8]
00110b42  add        r0, r1
00110b44  str        r0, [r4, #8]
00110b46  b          #0x110b5a
00110b48  movs       r3, #0x1c
00110b4a  movs       r2, #0
00110b4c  mov        r1, r2
00110b4e  mov        r0, r2
00110b50  bl         #0x110a4c
00110b54  ldrh       r1, [r4, #2]
00110b56  add        r0, r1
00110b58  str        r0, [r4, #8]
00110b5a  ldrb       r0, [r4, #4]
00110b5c  cmp        r0, #1
00110b5e  bne        #0x110b64
00110b60  movs       r0, #2
00110b62  strb       r0, [r4]
00110b64  ldr        r0, [r4, #0xc]
00110b66  blx        r0
00110b68  ldrh       r1, [r4, #2]
00110b6a  ldr        r0, [r4, #8]
00110b6c  subs       r0, r0, r1
00110b6e  cmp        r0, r5
00110b70  blo        #0x110b84
00110b72  movs       r3, #0x1c
00110b74  movs       r2, #0
00110b76  mov        r1, r2
00110b78  mov        r0, r2
00110b7a  bl         #0x110a4c
00110b7e  ldrh       r1, [r4, #2]
00110b80  add        r0, r1
00110b82  str        r0, [r4, #8]
00110b84  adds       r0, r6, #1
00110b86  sxtb       r6, r0
00110b88  ldr        r0, [pc, #0x14]
00110b8a  ldrb       r0, [r0]
00110b8c  cmp        r6, r0
00110b8e  blt        #0x110af2
00110b90  pop        {r4, r5, r6, pc}
00110b92  movs       r0, r0
00110b94  lsrs       r0, r4, #0x20
00110b96  movs       r0, r4
00110b98  cmp        r7, #0xbc
00110b9a  movs       r0, r4
00110b9c  lsrs       r5, r4, #0x20
00110b9e  movs       r0, r4
00110ba0  lsrs       r4, r4, #0x20
00110ba2  movs       r0, r4
00110ba4  mov        r1, r0
00110ba6  rsb.w      r3, r1, #0x1f
00110baa  uxtb       r2, r3
00110bac  ldr        r3, [pc, #8]
00110bae  ldrb       r3, [r3, r2]
00110bb0  and        r0, r3, #0x3f
00110bb4  bx         lr
00110bb6  movs       r0, r0
00110bb8  lsrs       r0, r3, #0x12
00110bba  movs       r1, r2
00110bbc  movw       ip, #0x1601
00110bc0  movt       ip, #0x1a07
00110bc4  bx         ip
00110bc6  movw       ip, #0x1601
00110bca  movt       ip, #0x1a03
00110bce  bx         ip
00110bd0  movw       ip, #0x1681
00110bd4  movt       ip, #0x1a03
00110bd8  bx         ip
00110bda  movw       ip, #0x16e9
00110bde  movt       ip, #0x1a03
00110be2  bx         ip
00110be4  movw       ip, #0x184b
00110be8  movt       ip, #0x1a03
00110bec  bx         ip
00110bee  movw       ip, #0x173d
00110bf2  movt       ip, #0x1a03
00110bf6  bx         ip
00110bf8  movw       ip, #0x1815
00110bfc  movt       ip, #0x1a03
00110c00  bx         ip
00110c02  movw       ip, #0x1911
00110c06  movt       ip, #0x1a03
00110c0a  bx         ip
00110c0c  movw       ip, #0x18cd
00110c10  movt       ip, #0x1a03
00110c14  bx         ip
00110c16  movw       ip, #0x1881
00110c1a  movt       ip, #0x1a03
00110c1e  bx         ip
00110c20  movw       ip, #0x17cd
00110c24  movt       ip, #0x1a03
00110c28  bx         ip
00110c2a  movw       ip, #0x163d
00110c2e  movt       ip, #0x1a55
00110c32  bx         ip
00110c34  movw       ip, #0x174d
00110c38  movt       ip, #0x1a05
00110c3c  bx         ip
00110c3e  movw       ip, #0x17bd
00110c42  movt       ip, #0x1a05
00110c46  bx         ip
00110c48  movw       ip, #0x163d
00110c4c  movt       ip, #0x1a05
00110c50  bx         ip
00110c52  movw       ip, #0x167d
00110c56  movt       ip, #0x1a05
00110c5a  bx         ip
00110c5c  movw       ip, #0x16bd
00110c60  movt       ip, #0x1a05
00110c64  bx         ip
00110c66  movw       ip, #0x1601
00110c6a  movt       ip, #0x1a05
00110c6e  bx         ip
00110c70  movw       ip, #0x1819
00110c74  movt       ip, #0x1a05
00110c78  bx         ip
00110c7a  movw       ip, #0x1725
00110c7e  movt       ip, #0x1a05
00110c82  bx         ip
00110c84  movw       ip, #0x1859
00110c88  movt       ip, #0x1a05
00110c8c  bx         ip
00110c8e  movw       ip, #0x16fd
00110c92  movt       ip, #0x1a05
00110c96  bx         ip
00110c98  cmp        r0, #0x28
00110c9a  movs       r7, #0x27
00110c9c  movs       r6, #0x26
00110c9e  movs       r4, #0x25
00110ca0  movs       r2, #0x23
00110ca2  movs       r0, #0x21
00110ca4  subs       r7, r3, #0
00110ca6  subs       r4, r3, r4
00110ca8  adds       r2, r3, r4
00110caa  asrs       r0, r3, #0x1c
00110cac  asrs       r6, r2, #0x10
00110cae  asrs       r3, r2, #4
00110cb0  lsrs       r0, r2, #0x18
00110cb2  lsrs       r4, r1, #8
00110cb4  lsls       r0, r1, #0x18
00110cb6  movs       r4, r0
