; MENGINE.AP  code seg file=0x2800..0x2dc8 runtime=0x110800..0x110dc8 mode=arm32 insns=652 skipped=0
00110800  push       {r1, r2, r3, r4, r5, lr}
00110802  mov        r5, r0
00110804  movs       r3, #0x10
00110806  movs       r2, #0
00110808  mov        r1, r2
0011080a  mov        r0, r2
0011080c  bl         #0x110c36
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
00110830  bl         #0x110c20
00110834  movs       r3, #0xd
00110836  mov        r2, r4
00110838  ldr        r0, [pc, #0x34]
0011083a  ldrb       r1, [r0]
0011083c  mov        r0, sp
0011083e  bl         #0x110c36
00110842  cmp        r0, #0
00110844  bge        #0x110864
00110846  movs       r3, #0x11
00110848  movs       r2, #0
0011084a  mov        r1, r2
0011084c  mov        r0, r4
0011084e  bl         #0x110c36
00110852  movs       r3, #0x34
00110854  movs       r2, #0
00110856  mov        r1, r2
00110858  mov        r0, r2
0011085a  bl         #0x110c20
0011085e  mov.w      r0, #-1
00110862  b          #0x11081a
00110864  movs       r0, #0
00110866  b          #0x11081a
00110868  lsrs       r5, r6, #1
0011086a  movs       r1, r2
0011086c  lsrs       r4, r2, #1
0011086e  movs       r0, r4
00110870  lsrs       r0, r3, #1
00110872  movs       r0, r4
00110874  push       {r4, r5, r6, lr}
00110876  mov        r4, r0
00110878  movs       r1, #0
0011087a  mov        r0, r4
0011087c  bl         #0x110d30
00110880  sxtb       r5, r0
00110882  movs       r3, #0xe
00110884  movs       r2, #0
00110886  mov        r1, r2
00110888  mov        r0, r5
0011088a  bl         #0x110c36
0011088e  movs       r0, #0
00110890  pop        {r4, r5, r6, pc}
00110892  movs       r0, r0
00110894  push       {r4, lr}
00110896  movs       r0, #0
00110898  ldr        r1, [pc, #0x124]
0011089a  strh       r0, [r1]
0011089c  ldr        r0, [pc, #0x124]
0011089e  ldr        r0, [r0]
001108a0  ldr        r0, [r0]
001108a2  mov.w      r1, #0x3e8
001108a6  udiv       r0, r0, r1
001108aa  uxth       r4, r0
001108ac  bl         #0x110a54
001108b0  ldr        r2, [pc, #0x114]
001108b2  movs       r1, #0xfa
001108b4  movs       r0, #1
001108b6  bl         #0x110d3a
001108ba  ldr        r1, [pc, #0x110]
001108bc  strb       r0, [r1]
001108be  b          #0x1109ac
001108c0  ldr        r0, [pc, #0x10c]
001108c2  ldrb       r0, [r0]
001108c4  cmp        r0, #1
001108c6  bne        #0x1108d2
001108c8  movs       r0, #0
001108ca  ldr        r1, [pc, #0x104]
001108cc  strb       r0, [r1]
001108ce  bl         #0x110a70
001108d2  ldr        r0, [pc, #0x100]
001108d4  ldrb       r0, [r0]
001108d6  cmp        r0, #1
001108d8  bne        #0x110918
001108da  movs       r0, #0
001108dc  ldr        r1, [pc, #0xf8]
001108de  strb       r0, [r1]
001108e0  ldr        r1, [pc, #0xf0]
001108e2  strb       r0, [r1]
001108e4  ldr        r0, [pc, #0xdc]
001108e6  ldr        r0, [r0]
001108e8  ldr        r0, [r0]
001108ea  mov.w      r1, #0x3e8
001108ee  udiv       r0, r0, r1
001108f2  cmp        r0, r4
001108f4  beq        #0x110918
001108f6  ldr        r0, [pc, #0xcc]
001108f8  ldr        r0, [r0]
001108fa  ldr        r0, [r0]
001108fc  udiv       r0, r0, r1
00110900  uxth       r2, r0
00110902  mov        r0, r2
00110904  bl         #0x110c4a
00110908  ldr        r0, [pc, #0xb8]
0011090a  ldr        r0, [r0]
0011090c  ldr        r0, [r0]
0011090e  mov.w      r1, #0x3e8
00110912  udiv       r0, r0, r1
00110916  uxth       r4, r0
00110918  ldr        r0, [pc, #0xc0]
0011091a  bl         #0x110a20
0011091e  cmp        r0, #1
00110920  bne        #0x11097e
00110922  ldr        r0, [pc, #0xb8]
00110924  ldr        r0, [r0]
00110926  movw       r2, #0x32d
0011092a  subs       r1, r0, r2
0011092c  cmp        r0, r2
0011092e  beq        #0x110958
00110930  bgt        #0x11093e
00110932  subw       r0, r0, #0x302
00110936  cbz        r0, #0x110950
00110938  cmp        r0, #0x29
0011093a  bne        #0x110970
0011093c  b          #0x110948
0011093e  cmp        r1, #1
00110940  beq        #0x110960
00110942  cmp        r1, #2
00110944  bne        #0x110970
00110946  b          #0x110968
00110948  ldr        r0, [pc, #0x90]
0011094a  bl         #0x110d44
0011094e  b          #0x11097c
00110950  ldr        r0, [pc, #0x88]
00110952  bl         #0x110d4e
00110956  b          #0x11097c
00110958  ldr        r0, [pc, #0x80]
0011095a  bl         #0x110d58
0011095e  b          #0x11097c
00110960  ldr        r0, [pc, #0x78]
00110962  bl         #0x110d62
00110966  b          #0x11097c
00110968  ldr        r0, [pc, #0x70]
0011096a  bl         #0x110d6c
0011096e  b          #0x11097c
00110970  ldr        r0, [pc, #0x68]
00110972  bl         #0x110d76
00110976  ldr        r1, [pc, #0x48]
00110978  strh       r0, [r1]
0011097a  nop        
0011097c  nop        
0011097e  ldr        r0, [pc, #0x40]
00110980  ldrh       r0, [r0]
00110982  movw       r1, #0x8015
00110986  cmp        r0, r1
00110988  bne        #0x11099e
0011098a  ldr        r0, [pc, #0x54]
0011098c  ldrh       r0, [r0]
0011098e  cmp        r0, #1
00110990  bne        #0x110996
00110992  bl         #0x110d80
00110996  movs       r0, #0
00110998  bl         #0x110d8a
0011099c  b          #0x1109ae
0011099e  movs       r3, #0x31
001109a0  movs       r2, #0
001109a2  mov        r1, r2
001109a4  ldr        r0, [pc, #0x3c]
001109a6  ldrb       r0, [r0]
001109a8  bl         #0x110c20
001109ac  b          #0x1108c0
001109ae  nop        
001109b0  ldr        r0, [pc, #0x18]
001109b2  ldrsb.w    r0, [r0]
001109b6  bl         #0x110d94
001109ba  ldr        r0, [pc, #4]
001109bc  ldrh       r0, [r0]
001109be  pop        {r4, pc}
001109c0  lsrs       r0, r7, #0x20
001109c2  movs       r0, r4
001109c4  lsrs       r4, r0, #1
001109c6  movs       r0, r4
001109c8  lsrs       r1, r5, #7
001109ca  movs       r1, r2
001109cc  lsrs       r1, r6, #0x20
001109ce  movs       r0, r4
001109d0  lsrs       r2, r6, #0x20
001109d2  movs       r0, r4
001109d4  lsrs       r3, r6, #0x20
001109d6  movs       r0, r4
001109d8  lsrs       r4, r6, #0x20
001109da  movs       r0, r4
001109dc  lsrs       r4, r7, #9
001109de  movs       r0, r4
001109e0  lsrs       r4, r4, #0x20
001109e2  movs       r0, r4
001109e4  lsrs       r5, r6, #0x20
001109e6  movs       r0, r4
001109e8  ldr        r0, [pc, #0x28]
001109ea  ldrb       r0, [r0]
001109ec  adds       r0, r0, #1
001109ee  ldr        r1, [pc, #0x24]
001109f0  strb       r0, [r1]
001109f2  movs       r0, #1
001109f4  ldr        r1, [pc, #0x20]
001109f6  strb       r0, [r1]
001109f8  ldr        r1, [pc, #0x18]
001109fa  ldrb       r0, [r1]
001109fc  asrs       r1, r0, #0x1f
001109fe  add.w      r1, r0, r1, lsr #30
00110a02  asrs       r1, r1, #2
00110a04  sub.w      r1, r0, r1, lsl #2
00110a08  cbnz       r1, #0x110a10
00110a0a  movs       r0, #1
00110a0c  ldr        r1, [pc, #0xc]
00110a0e  strb       r0, [r1]
00110a10  bx         lr
00110a12  movs       r0, r0
00110a14  lsrs       r4, r6, #0x20
00110a16  movs       r0, r4
00110a18  lsrs       r2, r6, #0x20
00110a1a  movs       r0, r4
00110a1c  lsrs       r3, r6, #0x20
00110a1e  movs       r0, r4
00110a20  push       {r4, lr}
00110a22  mov        r4, r0
00110a24  ldr        r0, [pc, #0x24]
00110a26  ldrb       r0, [r0]
00110a28  cmp        r0, #0
00110a2a  ble        #0x110a30
00110a2c  bl         #0x110c50
00110a30  ldr        r1, [pc, #0x1c]
00110a32  ldr        r1, [r1]
00110a34  ldrb       r0, [r1, #3]
00110a36  movs       r3, #0x19
00110a38  movs       r2, #0
00110a3a  mov        r1, r4
00110a3c  bl         #0x110c20
00110a40  cbnz       r0, #0x110a46
00110a42  movs       r0, #1
00110a44  pop        {r4, pc}
00110a46  movs       r0, #0
00110a48  b          #0x110a44
00110a4a  movs       r0, r0
00110a4c  lsrs       r0, r5, #1
00110a4e  movs       r0, r4
00110a50  lsrs       r0, r4, #1
00110a52  movs       r0, r4
00110a54  push       {r4, lr}
00110a56  movs       r1, #0xfa
00110a58  movs       r0, #0
00110a5a  bl         #0x110d9e
00110a5e  mov        r4, r0
00110a60  movs       r1, #0xfa
00110a62  movs       r0, #1
00110a64  bl         #0x110d9e
00110a68  mov        r4, r0
00110a6a  movs       r0, #0
00110a6c  pop        {r4, pc}
00110a6e  movs       r0, r0
00110a70  push       {r4, lr}
00110a72  sub        sp, #0x18
00110a74  movs       r4, #1
00110a76  mov        r2, sp
00110a78  movs       r1, #0x1c
00110a7a  ldr        r0, [pc, #0x184]
00110a7c  ldr        r0, [r0]
00110a7e  bl         #0x110c32
00110a82  ldr        r0, [pc, #0x180]
00110a84  ldr        r0, [r0]
00110a86  ldrb       r0, [r0]
00110a88  cmp        r0, #1
00110a8a  beq        #0x110a9c
00110a8c  ldr        r0, [pc, #0x174]
00110a8e  ldr        r0, [r0]
00110a90  ldrb       r0, [r0]
00110a92  cbz        r0, #0x110a9c
00110a94  ldr        r1, [pc, #0x170]
00110a96  ldr        r0, [sp, #0xc]
00110a98  ldr        r1, [r1]
00110a9a  str        r0, [r1]
00110a9c  ldr        r0, [sp]
00110a9e  cbz        r0, #0x110b18
00110aa0  cmp        r0, #1
00110aa2  beq        #0x110aaa
00110aa4  cmp        r0, #3
00110aa6  bne        #0x110b88
00110aa8  b          #0x110b9e
00110aaa  ldr        r0, [pc, #0x158]
00110aac  ldr        r0, [r0]
00110aae  ldrb       r0, [r0]
00110ab0  cmp        r0, #3
00110ab2  bne        #0x110acc
00110ab4  ldr        r0, [pc, #0x14c]
00110ab6  ldr        r0, [r0]
00110ab8  ldrb       r0, [r0, #1]
00110aba  cmp        r0, #3
00110abc  bne        #0x110b16
00110abe  ldr        r0, [sp, #8]
00110ac0  cbnz       r0, #0x110b16
00110ac2  movs       r0, #1
00110ac4  ldr        r1, [pc, #0x13c]
00110ac6  ldr        r1, [r1]
00110ac8  strb       r0, [r1, #1]
00110aca  b          #0x110b16
00110acc  ldr        r0, [pc, #0x134]
00110ace  ldr        r0, [r0]
00110ad0  ldrb       r0, [r0]
00110ad2  cmp        r0, #2
00110ad4  bne        #0x110b16
00110ad6  ldr        r0, [pc, #0x134]
00110ad8  ldr        r0, [r0]
00110ada  ldrb       r0, [r0, #4]
00110adc  cmp        r0, #3
00110ade  bne        #0x110afa
00110ae0  ldr        r1, [pc, #0x12c]
00110ae2  ldr        r0, [sp, #0xc]
00110ae4  ldr        r1, [r1]
00110ae6  movw       r2, #0x2af8
00110aea  add        r1, r2
00110aec  cmp        r0, r1
00110aee  blo        #0x110afa
00110af0  movs       r2, #0
00110af2  movs       r1, #4
00110af4  mov        r0, r2
00110af6  bl         #0x110da8
00110afa  ldr        r0, [pc, #0x108]
00110afc  ldr        r0, [r0]
00110afe  ldrb       r0, [r0, #2]
00110b00  cbz        r0, #0x110b16
00110b02  movs       r2, #0
00110b04  movs       r1, #0x20
00110b06  ldr        r0, [pc, #0xf8]
00110b08  ldr        r0, [r0]
00110b0a  bl         #0x110c32
00110b0e  movs       r0, #0
00110b10  ldr        r1, [pc, #0xf0]
00110b12  ldr        r1, [r1]
00110b14  strb       r0, [r1, #2]
00110b16  b          #0x110bd8
00110b18  b          #0x110b1a
00110b1a  ldr        r0, [pc, #0xf0]
00110b1c  ldr        r0, [r0]
00110b1e  ldrb       r0, [r0, #9]
00110b20  cmp        r0, #2
00110b22  bne        #0x110b2c
00110b24  movs       r0, #0
00110b26  bl         #0x110d8a
00110b2a  b          #0x110bd8
00110b2c  ldr        r0, [pc, #0xd4]
00110b2e  ldr        r0, [r0]
00110b30  ldrb       r0, [r0]
00110b32  cmp        r0, #2
00110b34  beq        #0x110b4a
00110b36  ldr        r0, [pc, #0xcc]
00110b38  ldr        r0, [r0]
00110b3a  ldrb       r0, [r0]
00110b3c  cmp        r0, #4
00110b3e  beq        #0x110b4a
00110b40  ldr        r0, [pc, #0xc0]
00110b42  ldr        r0, [r0]
00110b44  ldrb       r0, [r0]
00110b46  cmp        r0, #3
00110b48  bne        #0x110b9c
00110b4a  ldr        r0, [pc, #0xb8]
00110b4c  ldr        r0, [r0]
00110b4e  ldrb       r0, [r0, #2]
00110b50  cbnz       r0, #0x110b5e
00110b52  movs       r2, #0
00110b54  movs       r1, #4
00110b56  mov        r0, r2
00110b58  bl         #0x110da8
00110b5c  b          #0x110b9c
00110b5e  ldr        r0, [pc, #0xa4]
00110b60  ldr        r0, [r0]
00110b62  ldrb       r0, [r0, #2]
00110b64  cmp        r0, #1
00110b66  bne        #0x110b8a
00110b68  ldr        r0, [pc, #0xa8]
00110b6a  ldrh       r0, [r0]
00110b6c  cmp        r0, #1
00110b6e  beq        #0x110b7c
00110b70  movs       r2, #2
00110b72  movs       r1, #4
00110b74  movs       r0, #0
00110b76  bl         #0x110da8
00110b7a  b          #0x110b9c
00110b7c  movs       r1, #1
00110b7e  ldr        r0, [pc, #0x98]
00110b80  ldr        r0, [r0]
00110b82  strb.w     r1, [r0, #0x253]
00110b86  b          #0x110b9c
00110b88  b          #0x110bd6
00110b8a  ldr        r0, [pc, #0x88]
00110b8c  ldrh       r0, [r0]
00110b8e  cmp        r0, #1
00110b90  beq        #0x110b9c
00110b92  movs       r2, #3
00110b94  mov        r1, r2
00110b96  movs       r0, #0
00110b98  bl         #0x110da8
00110b9c  b          #0x110bd8
00110b9e  ldr        r0, [pc, #0x7c]
00110ba0  ldrb       r0, [r0, #2]
00110ba2  cmp        r0, #1
00110ba4  bne        #0x110bae
00110ba6  ldr        r0, [pc, #0x74]
00110ba8  ldrb       r0, [r0, #9]
00110baa  cmp        r0, #1
00110bac  bne        #0x110bb4
00110bae  bl         #0x110db2
00110bb2  b          #0x110bd4
00110bb4  bl         #0x110dbc
00110bb8  movs       r0, #0
00110bba  bl         #0x110d8a
00110bbe  mov        r4, r0
00110bc0  movs       r0, #0
00110bc2  ldr        r1, [pc, #0x40]
00110bc4  ldr        r1, [r1]
00110bc6  strb       r0, [r1]
00110bc8  ldr        r1, [pc, #0x38]
00110bca  ldr        r1, [r1]
00110bcc  strb       r0, [r1, #2]
00110bce  ldr        r1, [pc, #0x34]
00110bd0  ldr        r1, [r1]
00110bd2  strb       r0, [r1, #1]
00110bd4  b          #0x110bd8
00110bd6  nop        
00110bd8  nop        
00110bda  ldr        r0, [pc, #0x28]
00110bdc  ldr        r0, [r0]
00110bde  ldrb       r0, [r0]
00110be0  cbz        r0, #0x110bec
00110be2  ldr        r0, [pc, #0x20]
00110be4  ldr        r0, [r0]
00110be6  ldrb       r0, [r0]
00110be8  cmp        r0, #1
00110bea  bne        #0x110bf4
00110bec  movs       r0, #2
00110bee  ldr        r1, [pc, #0x2c]
00110bf0  strb       r0, [r1, #1]
00110bf2  b          #0x110bfa
00110bf4  movs       r0, #1
00110bf6  ldr        r1, [pc, #0x24]
00110bf8  strb       r0, [r1, #1]
00110bfa  add        sp, #0x18
00110bfc  pop        {r4, pc}
00110bfe  movs       r0, r0
00110c00  lsrs       r4, r0, #0x20
00110c02  movs       r0, r4
00110c04  lsrs       r0, r0, #1
00110c06  movs       r0, r4
00110c08  lsrs       r4, r0, #1
00110c0a  movs       r0, r4
00110c0c  lsrs       r4, r7, #0x20
00110c0e  movs       r0, r4
00110c10  lsrs       r0, r2, #0x20
00110c12  movs       r0, r4
00110c14  lsrs       r4, r4, #0x20
00110c16  movs       r0, r4
00110c18  lsrs       r0, r5, #0x20
00110c1a  movs       r0, r4
00110c1c  cmp        r7, #0xbc
00110c1e  movs       r0, r4
00110c20  svc        #0xf
00110c22  svc        #0xb
00110c24  svc        #0x41
00110c26  svc        #0x11
00110c28  svc        #6
00110c2a  svc        #2
00110c2c  svc        #0x41
00110c2e  svc        #0x40
00110c30  svc        #0x40
00110c32  svc        #0x42
00110c34  svc        #0x40
00110c36  svc        #0x10
00110c38  svc        #7
00110c3a  svc        #9
00110c3c  svc        #0xa
00110c3e  svc        #8
00110c40  svc        #1
00110c42  svc        #0x41
00110c44  svc        #0x43
00110c46  svc        #0x45
00110c48  svc        #0
00110c4a  mov        r1, r0
00110c4c  movs       r0, #0
00110c4e  bx         lr
00110c50  push       {r4, r5, r6, lr}
00110c52  movs       r6, #0
00110c54  b          #0x110cec
00110c56  ldr        r0, [pc, #0xa0]
00110c58  ldr        r0, [r0]
00110c5a  add.w      r4, r0, r6, lsl #4
00110c5e  ldrb       r0, [r4, #1]
00110c60  cmp        r0, #1
00110c62  beq        #0x110c6c
00110c64  ldr        r0, [pc, #0x94]
00110c66  ldrb       r0, [r0, #8]
00110c68  cmp        r0, #2
00110c6a  beq        #0x110ce8
00110c6c  ldrb       r0, [r4, #5]
00110c6e  ldr        r1, [pc, #0x90]
00110c70  ldrb       r1, [r1]
00110c72  cmp        r0, r1
00110c74  beq        #0x110c7c
00110c76  ldrb       r0, [r4, #5]
00110c78  cmp        r0, #0xff
00110c7a  bne        #0x110ce8
00110c7c  movs       r3, #0x1c
00110c7e  movs       r2, #0
00110c80  mov        r1, r2
00110c82  mov        r0, r2
00110c84  bl         #0x110c20
00110c88  mov        r5, r0
00110c8a  ldr        r0, [r4, #8]
00110c8c  cmp        r0, r5
00110c8e  bhi        #0x110ccc
00110c90  ldrb       r0, [r4]
00110c92  cbnz       r0, #0x110ccc
00110c94  ldr        r0, [r4, #0xc]
00110c96  cbz        r0, #0x110ccc
00110c98  ldrh       r0, [r4, #2]
00110c9a  ldr        r1, [r4, #8]
00110c9c  subs       r1, r5, r1
00110c9e  cmp        r0, r1
00110ca0  bls        #0x110cac
00110ca2  ldrh       r1, [r4, #2]
00110ca4  ldr        r0, [r4, #8]
00110ca6  add        r0, r1
00110ca8  str        r0, [r4, #8]
00110caa  b          #0x110cbe
00110cac  movs       r3, #0x1c
00110cae  movs       r2, #0
00110cb0  mov        r1, r2
00110cb2  mov        r0, r2
00110cb4  bl         #0x110c20
00110cb8  ldrh       r1, [r4, #2]
00110cba  add        r0, r1
00110cbc  str        r0, [r4, #8]
00110cbe  ldrb       r0, [r4, #4]
00110cc0  cmp        r0, #1
00110cc2  bne        #0x110cc8
00110cc4  movs       r0, #2
00110cc6  strb       r0, [r4]
00110cc8  ldr        r0, [r4, #0xc]
00110cca  blx        r0
00110ccc  ldrh       r1, [r4, #2]
00110cce  ldr        r0, [r4, #8]
00110cd0  subs       r0, r0, r1
00110cd2  cmp        r0, r5
00110cd4  blo        #0x110ce8
00110cd6  movs       r3, #0x1c
00110cd8  movs       r2, #0
00110cda  mov        r1, r2
00110cdc  mov        r0, r2
00110cde  bl         #0x110c20
00110ce2  ldrh       r1, [r4, #2]
00110ce4  add        r0, r1
00110ce6  str        r0, [r4, #8]
00110ce8  adds       r0, r6, #1
00110cea  sxtb       r6, r0
00110cec  ldr        r0, [pc, #0x14]
00110cee  ldrb       r0, [r0]
00110cf0  cmp        r6, r0
00110cf2  blt        #0x110c56
00110cf4  pop        {r4, r5, r6, pc}
00110cf6  movs       r0, r0
00110cf8  lsrs       r4, r4, #1
00110cfa  movs       r0, r4
00110cfc  cmp        r7, #0xbc
00110cfe  movs       r0, r4
00110d00  lsrs       r1, r5, #1
00110d02  movs       r0, r4
00110d04  lsrs       r0, r5, #1
00110d06  movs       r0, r4
00110d08  push       {r4, r5, r6, lr}
00110d0a  mov        r5, r0
00110d0c  mov        r6, r1
00110d0e  mov        r4, r5
00110d10  cmp        r6, #1
00110d12  bne        #0x110d1c
00110d14  movs       r0, #1
00110d16  ldr        r1, [r4, #0xc]
00110d18  strb       r0, [r1]
00110d1a  b          #0x110d22
00110d1c  movs       r0, #2
00110d1e  ldr        r1, [r4, #0xc]
00110d20  strb       r0, [r1]
00110d22  movs       r3, #0x16
00110d24  movs       r2, #0
00110d26  mov        r1, r2
00110d28  ldr        r0, [r4, #8]
00110d2a  bl         #0x110c36
00110d2e  pop        {r4, r5, r6, pc}
00110d30  movw       ip, #0x1601
00110d34  movt       ip, #0x1a03
00110d38  bx         ip
00110d3a  movw       ip, #0x16f9
00110d3e  movt       ip, #0x1a53
00110d42  bx         ip
00110d44  movw       ip, #0x16c1
00110d48  movt       ip, #0x1a07
00110d4c  bx         ip
00110d4e  movw       ip, #0x1629
00110d52  movt       ip, #0x1a07
00110d56  bx         ip
00110d58  movw       ip, #0x1601
00110d5c  movt       ip, #0x1a07
00110d60  bx         ip
00110d62  movw       ip, #0x16ed
00110d66  movt       ip, #0x1a07
00110d6a  bx         ip
00110d6c  movw       ip, #0x1685
00110d70  movt       ip, #0x1a07
00110d74  bx         ip
00110d76  movw       ip, #0x1601
00110d7a  movt       ip, #0x1a05
00110d7e  bx         ip
00110d80  movw       ip, #0x1629
00110d84  movt       ip, #0x1a0d
00110d88  bx         ip
00110d8a  movw       ip, #0x1995
00110d8e  movt       ip, #0x1a0b
00110d92  bx         ip
00110d94  movw       ip, #0x16cd
00110d98  movt       ip, #0x1a53
00110d9c  bx         ip
00110d9e  movw       ip, #0x16a9
00110da2  movt       ip, #0x1a11
00110da6  bx         ip
00110da8  movw       ip, #0x1b11
00110dac  movt       ip, #0x1a0b
00110db0  bx         ip
00110db2  movw       ip, #0x1601
00110db6  movt       ip, #0x1a09
00110dba  bx         ip
00110dbc  movw       ip, #0x1bad
00110dc0  movt       ip, #0x1a0b
00110dc4  bx         ip
00110dc6  movs       r0, r0
