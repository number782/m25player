; UDISK.AP  code seg file=0x2800..0x6b00 runtime=0x108800..0x10cb00 mode=arm32 insns=7606 skipped=10
00108800  push       {r1, r2, r3, r4, r5, lr}
00108802  mov        r5, r0
00108804  movs       r3, #0x10
00108806  movs       r2, #0
00108808  mov        r1, r2
0010880a  mov        r0, r2
0010880c  bl         #0x10b61e
00108810  sxtb       r4, r0
00108812  adds       r0, r4, #1
00108814  cbnz       r0, #0x10881c
00108816  mov.w      r0, #-1
0010881a  pop        {r1, r2, r3, r4, r5, pc}
0010881c  ldr        r0, [pc, #0x48]
0010881e  str        r0, [sp]
00108820  str        r5, [sp, #4]
00108822  ldr        r0, [pc, #0x48]
00108824  ldr        r0, [r0]
00108826  str        r0, [sp, #8]
00108828  movs       r3, #0x33
0010882a  movs       r2, #0
0010882c  mov        r1, r2
0010882e  mov        r0, r2
00108830  bl         #0x10b608
00108834  movs       r3, #0xd
00108836  mov        r2, r4
00108838  ldr        r0, [pc, #0x34]
0010883a  ldrb       r1, [r0]
0010883c  mov        r0, sp
0010883e  bl         #0x10b61e
00108842  cmp        r0, #0
00108844  bge        #0x108864
00108846  movs       r3, #0x11
00108848  movs       r2, #0
0010884a  mov        r1, r2
0010884c  mov        r0, r4
0010884e  bl         #0x10b61e
00108852  movs       r3, #0x34
00108854  movs       r2, #0
00108856  mov        r1, r2
00108858  mov        r0, r2
0010885a  bl         #0x10b608
0010885e  mov.w      r0, #-1
00108862  b          #0x10881a
00108864  movs       r0, #0
00108866  b          #0x10881a
00108868  ldrh       r5, [r6, #2]
0010886a  movs       r0, r2
0010886c  ldm        r3!, {r4}
0010886e  movs       r0, r2
00108870  ldm        r3!, {r2, r4}
00108872  movs       r0, r2
00108874  push       {r4, r5, r6, lr}
00108876  mov        r4, r0
00108878  movs       r1, #0
0010887a  mov        r0, r4
0010887c  bl         #0x108894
00108880  sxtb       r5, r0
00108882  movs       r3, #0xe
00108884  movs       r2, #0
00108886  mov        r1, r2
00108888  mov        r0, r5
0010888a  bl         #0x10b61e
0010888e  movs       r0, #0
00108890  pop        {r4, r5, r6, pc}
00108892  movs       r0, r0
00108894  push.w     {r4, r5, r6, r7, r8, lr}
00108898  mov        r4, r0
0010889a  mov        r7, r1
0010889c  movs       r3, #0x3e
0010889e  movs       r2, #0
001088a0  mov        r1, r2
001088a2  movs       r0, #0xe
001088a4  bl         #0x10b608
001088a8  mov        r6, r0
001088aa  movs       r1, #1
001088ac  movs       r0, #0x13
001088ae  bl         #0x10ca34
001088b2  movs       r1, #6
001088b4  ldr        r0, [pc, #0x84]
001088b6  bl         #0x10ca3e
001088ba  movs       r0, #0
001088bc  bl         #0x10ca48
001088c0  movs       r3, #0
001088c2  mov        r2, r3
001088c4  mov        r1, r3
001088c6  adr        r0, #0x78
001088c8  bl         #0x10b610
001088cc  movs       r3, #0
001088ce  mov        r2, r3
001088d0  movs       r1, #1
001088d2  adr        r0, #0x78
001088d4  bl         #0x10b610
001088d8  movs       r0, #0
001088da  ldr        r1, [pc, #0x7c]
001088dc  strb       r0, [r1]
001088de  movs       r3, #1
001088e0  mov.w      r2, #0x37c
001088e4  movs       r1, #5
001088e6  bl         #0x10b622
001088ea  movs       r3, #0
001088ec  mov        r2, r3
001088ee  mov        r1, r3
001088f0  mov        r0, r3
001088f2  bl         #0x10b622
001088f6  ldr        r1, [pc, #0x64]
001088f8  strb       r0, [r1]
001088fa  mov        r0, r4
001088fc  bl         #0x108960
00108900  mov        r5, r0
00108902  movs       r3, #0x19
00108904  movs       r2, #0
00108906  mov        r1, r2
00108908  movs       r0, #1
0010890a  bl         #0x10b610
0010890e  movs       r3, #1
00108910  movs       r2, #0
00108912  mov        r1, r2
00108914  mov        r0, r2
00108916  bl         #0x10b610
0010891a  movs       r3, #1
0010891c  movs       r2, #0
0010891e  mov        r1, r2
00108920  mov        r0, r3
00108922  bl         #0x10b610
00108926  bl         #0x10ca52
0010892a  movs       r3, #0x3e
0010892c  movs       r2, #0
0010892e  mov        r1, r2
00108930  mov        r0, r6
00108932  bl         #0x10b608
00108936  mov        r0, r5
00108938  pop.w      {r4, r5, r6, r7, r8, pc}
0010893c  bne        #0x108868
0010893e  movs       r0, r2
00108940  str        r5, [r6, #0x44]
00108942  strb       r1, [r5, #0xd]
00108944  cmp        r6, #0x6b
00108946  strb       r3, [r6, #0x11]
00108948  lsls       r1, r7, #1
0010894a  movs       r0, r0
0010894c  ldr        r3, [r4, #0x74]
0010894e  ldr        r5, [r5, #0x54]
00108950  ldr        r7, [r5, #0x64]
00108952  strb       r6, [r5, #0xc]
00108954  ldrb       r4, [r6, #5]
00108956  movs       r0, r0
00108958  ldm        r5, {r5}
0010895a  movs       r0, r2
0010895c  ldm        r3, {r0, r3}
0010895e  movs       r0, r2
00108960  push       {r4, r5, r6, lr}
00108962  mov        r5, r0
00108964  nop        
00108966  movs       r3, #0xb
00108968  movs       r2, #0
0010896a  mov        r1, r2
0010896c  adr        r0, #0x15c
0010896e  bl         #0x10b61e
00108972  movs       r0, #0
00108974  ldr        r1, [pc, #0x160]
00108976  strb       r0, [r1]
00108978  ldr        r1, [pc, #0x160]
0010897a  strb       r0, [r1]
0010897c  ldr        r1, [pc, #0x160]
0010897e  strh       r0, [r1]
00108980  movs       r0, #0xff
00108982  ldr        r1, [pc, #0x160]
00108984  strb       r0, [r1]
00108986  ldr        r1, [pc, #0x160]
00108988  strb       r0, [r1]
0010898a  movs       r0, #0
0010898c  ldr        r1, [pc, #0x15c]
0010898e  strb       r0, [r1]
00108990  movs       r0, #0xff
00108992  ldr        r1, [pc, #0x15c]
00108994  strb       r0, [r1]
00108996  movs       r0, #0
00108998  ldr        r1, [pc, #0x158]
0010899a  strb       r0, [r1]
0010899c  bl         #0x108ce0
001089a0  bl         #0x109008
001089a4  movs       r4, #0
001089a6  b          #0x1089ac
001089a8  adds       r0, r4, #1
001089aa  uxtb       r4, r0
001089ac  cmp        r4, #0x7f
001089ae  blt        #0x1089a8
001089b0  b          #0x108a7e
001089b2  ldr        r0, [pc, #0x144]
001089b4  ldr        r0, [r0, #0x1c]
001089b6  orr        r0, r0, #1
001089ba  ldr        r1, [pc, #0x13c]
001089bc  str        r0, [r1, #0x1c]
001089be  bl         #0x108d94
001089c2  ldr        r0, [pc, #0x138]
001089c4  ldrb       r0, [r0]
001089c6  cmp        r0, #1
001089c8  bne        #0x1089d4
001089ca  bl         #0x10939c
001089ce  movs       r0, #0
001089d0  ldr        r1, [pc, #0x128]
001089d2  strb       r0, [r1]
001089d4  ldr        r0, [pc, #0x128]
001089d6  ldrb       r0, [r0]
001089d8  cmp        r0, #1
001089da  bne        #0x1089de
001089dc  b          #0x108a80
001089de  ldr        r0, [pc, #0xf8]
001089e0  ldrb       r0, [r0]
001089e2  cbz        r0, #0x1089e6
001089e4  b          #0x108a80
001089e6  bl         #0x109164
001089ea  bl         #0x109144
001089ee  ldr        r1, [pc, #0x114]
001089f0  strb       r0, [r1]
001089f2  mov        r0, r1
001089f4  ldrb       r0, [r0]
001089f6  cmp        r0, #0x30
001089f8  beq        #0x108a12
001089fa  mov        r0, r1
001089fc  ldrb       r0, [r0]
001089fe  cmp        r0, #0x40
00108a00  beq        #0x108a12
00108a02  mov        r0, r1
00108a04  ldrb       r0, [r0]
00108a06  cmp        r0, #0x70
00108a08  beq        #0x108a12
00108a0a  mov        r0, r1
00108a0c  ldrb       r0, [r0]
00108a0e  cmp        r0, #0x51
00108a10  bne        #0x108a14
00108a12  b          #0x108a80
00108a14  bl         #0x108b0c
00108a18  ldr        r0, [pc, #0xec]
00108a1a  ldrb       r0, [r0]
00108a1c  cmp        r0, #1
00108a1e  bne        #0x108a26
00108a20  ldr        r0, [pc, #0xe0]
00108a22  ldrb       r0, [r0]
00108a24  cbz        r0, #0x108a2e
00108a26  ldr        r0, [pc, #0xdc]
00108a28  ldrb       r0, [r0]
00108a2a  cmp        r0, #0x90
00108a2c  bne        #0x108a30
00108a2e  b          #0x108a80
00108a30  movs       r0, #0
00108a32  ldr        r1, [pc, #0xd4]
00108a34  strb       r0, [r1]
00108a36  movs       r3, #0x31
00108a38  movs       r2, #0
00108a3a  mov        r1, r2
00108a3c  movs       r0, #2
00108a3e  bl         #0x10b608
00108a42  ldr        r0, [pc, #0xc0]
00108a44  ldrb       r0, [r0]
00108a46  cmp        r0, #0x80
00108a48  bne        #0x108a56
00108a4a  ldr        r0, [pc, #0x90]
00108a4c  ldrb       r0, [r0]
00108a4e  cbnz       r0, #0x108a56
00108a50  movs       r0, #1
00108a52  ldr        r1, [pc, #0x84]
00108a54  strb       r0, [r1]
00108a56  ldr        r0, [pc, #0x84]
00108a58  ldrb       r0, [r0]
00108a5a  cbnz       r0, #0x108a78
00108a5c  ldr        r0, [pc, #0x80]
00108a5e  ldrh       r0, [r0]
00108a60  adds       r0, r0, #1
00108a62  ldr        r1, [pc, #0x7c]
00108a64  strh       r0, [r1]
00108a66  mov        r0, r1
00108a68  ldrh       r0, [r0]
00108a6a  cmp.w      r0, #0x12c
00108a6e  ble        #0x108a7e
00108a70  movs       r0, #1
00108a72  ldr        r1, [pc, #0x64]
00108a74  strb       r0, [r1]
00108a76  b          #0x108a7e
00108a78  movs       r0, #0
00108a7a  ldr        r1, [pc, #0x64]
00108a7c  strh       r0, [r1]
00108a7e  b          #0x1089b2
00108a80  nop        
00108a82  ldr        r0, [pc, #0x60]
00108a84  ldrsb.w    r0, [r0]
00108a88  adds       r0, r0, #1
00108a8a  cbz        r0, #0x108a9c
00108a8c  ldr        r0, [pc, #0x54]
00108a8e  ldrsb.w    r0, [r0]
00108a92  bl         #0x10ca5c
00108a96  movs       r0, #0xff
00108a98  ldr        r1, [pc, #0x48]
00108a9a  strb       r0, [r1]
00108a9c  ldr        r0, [pc, #0x48]
00108a9e  ldrsb.w    r0, [r0]
00108aa2  adds       r0, r0, #1
00108aa4  cbz        r0, #0x108ab6
00108aa6  ldr        r0, [pc, #0x40]
00108aa8  ldrsb.w    r0, [r0]
00108aac  bl         #0x10ca5c
00108ab0  movs       r0, #0xff
00108ab2  ldr        r1, [pc, #0x34]
00108ab4  strb       r0, [r1]
00108ab6  mov        r0, r5
00108ab8  bl         #0x108eb8
00108abc  mov        r6, r0
00108abe  ldr        r0, [pc, #0x18]
00108ac0  ldrb       r0, [r0]
00108ac2  cbz        r0, #0x108ac6
00108ac4  b          #0x108966
00108ac6  mov        r0, r6
00108ac8  pop        {r4, r5, r6, pc}
00108aca  movs       r0, r0
00108acc  str        r5, [r6, #0x44]
00108ace  strb       r1, [r5, #0xd]
00108ad0  cmp        r6, #0x6b
00108ad2  strb       r3, [r6, #0x11]
00108ad4  strb       r1, [r4, #9]
00108ad6  lsls       r4, r6, #1
00108ad8  ldm        r3!, {r0, r2, r4}
00108ada  movs       r0, r2
00108adc  ldm        r3!, {r1, r2, r4}
00108ade  movs       r0, r2
00108ae0  ldm        r3, {r3, r4}
00108ae2  movs       r0, r2
00108ae4  ldm        r3, {r0, r1, r3}
00108ae6  movs       r0, r2
00108ae8  ldm        r3, {r2, r3}
00108aea  movs       r0, r2
00108aec  ldm        r3, {r0, r2, r3}
00108aee  movs       r0, r2
00108af0  ldm        r3, {r3}
00108af2  movs       r0, r2
00108af4  ldm        r3, {r1, r3}
00108af6  movs       r0, r2
00108af8  movs       r0, r0
00108afa  stm        r0!, {r0, r1}
00108afc  ldm        r3!, {r0, r2}
00108afe  movs       r0, r2
00108b00  ldm        r3!, {r1, r2}
00108b02  movs       r0, r2
00108b04  ldm        r3!, {r0, r1, r2}
00108b06  movs       r0, r2
00108b08  ldm        r3!, {r2}
00108b0a  movs       r0, r2
00108b0c  push       {r4, lr}
00108b0e  sub        sp, #0x18
00108b10  movs       r0, #0
00108b12  strb.w     r0, [sp, #6]
00108b16  movs       r0, #0x7e
00108b18  strb.w     r0, [sp, #0xa]
00108b1c  movs       r0, #0
00108b1e  str        r0, [sp, #0xc]
00108b20  movw       r0, #0xffff
00108b24  strh.w     r0, [sp, #8]
00108b28  ldr        r0, [pc, #0x188]
00108b2a  ldrb       r0, [r0]
00108b2c  ldr        r1, [pc, #0x188]
00108b2e  ldrb       r1, [r1]
00108b30  cmp        r0, r1
00108b32  beq        #0x108bbe
00108b34  ldr        r0, [pc, #0x180]
00108b36  ldrb       r0, [r0]
00108b38  cbnz       r0, #0x108b42
00108b3a  movs       r0, #0
00108b3c  ldr        r1, [pc, #0x17c]
00108b3e  strb       r0, [r1]
00108b40  b          #0x108bbe
00108b42  ldr        r0, [pc, #0x174]
00108b44  ldrb       r0, [r0]
00108b46  cmp        r0, #0x10
00108b48  beq        #0x108b5a
00108b4a  ldr        r0, [pc, #0x16c]
00108b4c  ldrb       r0, [r0]
00108b4e  cmp        r0, #0x20
00108b50  beq        #0x108b5a
00108b52  ldr        r0, [pc, #0x164]
00108b54  ldrb       r0, [r0]
00108b56  cmp        r0, #0x60
00108b58  bne        #0x108bbe
00108b5a  ldr        r0, [pc, #0x158]
00108b5c  ldrb       r0, [r0]
00108b5e  cbnz       r0, #0x108bbe
00108b60  movs       r0, #1
00108b62  ldr        r1, [pc, #0x15c]
00108b64  strb       r0, [r1]
00108b66  ldr        r0, [pc, #0x15c]
00108b68  ldrsb.w    r0, [r0]
00108b6c  adds       r0, r0, #1
00108b6e  cbz        r0, #0x108b80
00108b70  ldr        r0, [pc, #0x150]
00108b72  ldrsb.w    r0, [r0]
00108b76  bl         #0x10ca5c
00108b7a  movs       r0, #0xff
00108b7c  ldr        r1, [pc, #0x144]
00108b7e  strb       r0, [r1]
00108b80  ldr        r0, [pc, #0x144]
00108b82  ldrsb.w    r0, [r0]
00108b86  adds       r0, r0, #1
00108b88  cbnz       r0, #0x108ba0
00108b8a  ldr        r2, [pc, #0x140]
00108b8c  mov.w      r1, #0x3e8
00108b90  movs       r0, #0
00108b92  bl         #0x10ca66
00108b96  ldr        r1, [pc, #0x130]
00108b98  strb       r0, [r1]
00108b9a  movs       r0, #0
00108b9c  ldr        r1, [pc, #0x130]
00108b9e  strb       r0, [r1]
00108ba0  mov.w      r0, #0x2000
00108ba4  strh.w     r0, [sp, #4]
00108ba8  movs       r0, #2
00108baa  strh.w     r0, [sp, #8]
00108bae  movs       r3, #3
00108bb0  movs       r2, #1
00108bb2  add        r1, sp, #8
00108bb4  add        r0, sp, #4
00108bb6  bl         #0x10b610
00108bba  bl         #0x10b59c
00108bbe  ldr        r0, [pc, #0xf8]
00108bc0  ldrb       r0, [r0]
00108bc2  cmp        r0, #0
00108bc4  bne        #0x108ca0
00108bc6  ldr        r0, [pc, #0x100]
00108bc8  ldrsb.w    r0, [r0]
00108bcc  adds       r0, r0, #1
00108bce  cbz        r0, #0x108be0
00108bd0  ldr        r0, [pc, #0xf4]
00108bd2  ldrsb.w    r0, [r0]
00108bd6  bl         #0x10ca5c
00108bda  movs       r0, #0xff
00108bdc  ldr        r1, [pc, #0xe8]
00108bde  strb       r0, [r1]
00108be0  ldr        r0, [pc, #0xd0]
00108be2  ldrb       r0, [r0]
00108be4  cbz        r0, #0x108c16
00108be6  movs       r4, #0
00108be8  b          #0x108c12
00108bea  ldr        r0, [pc, #0xe8]
00108bec  ldrh.w     r0, [r0, r4, lsl #1]
00108bf0  strh.w     r0, [sp, #4]
00108bf4  movw       r0, #0xffff
00108bf8  strh.w     r0, [sp, #0x14]
00108bfc  movs       r0, #0
00108bfe  strb.w     r0, [sp, #0x16]
00108c02  movs       r3, #2
00108c04  movs       r2, #0
00108c06  add        r1, sp, #0x14
00108c08  add        r0, sp, #4
00108c0a  bl         #0x10b610
00108c0e  adds       r0, r4, #1
00108c10  uxtb       r4, r0
00108c12  cmp        r4, #5
00108c14  blt        #0x108bea
00108c16  mov.w      r0, #0x2000
00108c1a  strh.w     r0, [sp, #4]
00108c1e  movs       r3, #0
00108c20  mov        r2, r3
00108c22  mov        r1, r3
00108c24  mov        r0, r3
00108c26  bl         #0x10b622
00108c2a  ldr        r1, [pc, #0xac]
00108c2c  strb       r0, [r1]
00108c2e  ldr        r0, [pc, #0x8c]
00108c30  ldrb       r0, [r0]
00108c32  ldrb       r1, [r1]
00108c34  cmp        r0, r1
00108c36  beq        #0x108ca0
00108c38  ldr        r0, [pc, #0x9c]
00108c3a  ldrb       r0, [r0]
00108c3c  cmp        r0, #1
00108c3e  bne        #0x108c68
00108c40  movs       r0, #0
00108c42  strh.w     r0, [sp, #8]
00108c46  ldr        r0, [pc, #0x7c]
00108c48  ldrsb.w    r0, [r0]
00108c4c  adds       r0, r0, #1
00108c4e  cbnz       r0, #0x108c94
00108c50  ldr        r2, [pc, #0x88]
00108c52  mov.w      r1, #0x1f4
00108c56  movs       r0, #0
00108c58  bl         #0x10ca66
00108c5c  ldr        r1, [pc, #0x64]
00108c5e  strb       r0, [r1]
00108c60  movs       r0, #0
00108c62  ldr        r1, [pc, #0x6c]
00108c64  strb       r0, [r1]
00108c66  b          #0x108c94
00108c68  ldr        r0, [pc, #0x6c]
00108c6a  ldrb       r0, [r0]
00108c6c  cmp        r0, #2
00108c6e  bne        #0x108c94
00108c70  movs       r0, #1
00108c72  strh.w     r0, [sp, #8]
00108c76  ldr        r0, [pc, #0x4c]
00108c78  ldrsb.w    r0, [r0]
00108c7c  adds       r0, r0, #1
00108c7e  cbz        r0, #0x108c90
00108c80  ldr        r0, [pc, #0x40]
00108c82  ldrsb.w    r0, [r0]
00108c86  bl         #0x10ca5c
00108c8a  movs       r0, #0xff
00108c8c  ldr        r1, [pc, #0x34]
00108c8e  strb       r0, [r1]
00108c90  bl         #0x10b59c
00108c94  movs       r3, #3
00108c96  movs       r2, #1
00108c98  add        r1, sp, #8
00108c9a  add        r0, sp, #4
00108c9c  bl         #0x10b610
00108ca0  ldr        r0, [pc, #0x34]
00108ca2  ldrb       r0, [r0]
00108ca4  ldr        r1, [pc, #0x14]
00108ca6  strb       r0, [r1]
00108ca8  ldr        r0, [pc, #0xc]
00108caa  ldrb       r0, [r0]
00108cac  ldr        r1, [pc, #4]
00108cae  strb       r0, [r1]
00108cb0  add        sp, #0x18
00108cb2  pop        {r4, pc}
00108cb4  ldm        r3, {r3}
00108cb6  movs       r0, r2
00108cb8  ldm        r3!, {r0, r1, r2}
00108cba  movs       r0, r2
00108cbc  ldm        r3, {r1, r3}
00108cbe  movs       r0, r2
00108cc0  ldm        r3!, {r1, r2, r4}
00108cc2  movs       r0, r2
00108cc4  ldm        r3, {r2, r3}
00108cc6  movs       r0, r2
00108cc8  ldm        r3, {r0, r1, r3}
00108cca  movs       r0, r2
00108ccc  str        r6, [sp, #0x294]
00108cce  movs       r0, r2
00108cd0  ldm        r3, {r0, r2, r3}
00108cd2  movs       r0, r2
00108cd4  ldm        r2!, {r3, r6, r7}
00108cd6  movs       r0, r2
00108cd8  ldm        r3, {r0, r3}
00108cda  movs       r0, r2
00108cdc  str        r6, [sp, #4]
00108cde  movs       r0, r2
00108ce0  push       {r2, r3, r4, lr}
00108ce2  movs       r0, #0
00108ce4  str        r0, [sp]
00108ce6  str        r0, [sp, #4]
00108ce8  bl         #0x10b554
00108cec  mov        r4, r0
00108cee  cbz        r4, #0x108cfa
00108cf0  movs       r2, #6
00108cf2  mov        r1, r4
00108cf4  movs       r0, #0x39
00108cf6  bl         #0x10ca70
00108cfa  movs       r0, #1
00108cfc  bl         #0x10b554
00108d00  mov        r4, r0
00108d02  cbz        r4, #0x108d0e
00108d04  movs       r2, #6
00108d06  mov        r1, r4
00108d08  movs       r0, #0x3a
00108d0a  bl         #0x10ca70
00108d0e  movs       r0, #2
00108d10  bl         #0x10b554
00108d14  mov        r4, r0
00108d16  cbz        r4, #0x108d22
00108d18  movs       r2, #8
00108d1a  mov        r1, r4
00108d1c  movs       r0, #0x3c
00108d1e  bl         #0x10ca70
00108d22  movs       r0, #3
00108d24  bl         #0x10b554
00108d28  mov        r4, r0
00108d2a  cbz        r4, #0x108d36
00108d2c  movs       r2, #0x10
00108d2e  mov        r1, r4
00108d30  movs       r0, #0x3d
00108d32  bl         #0x10ca70
00108d36  movs       r0, #4
00108d38  bl         #0x10b554
00108d3c  mov        r4, r0
00108d3e  cbz        r4, #0x108d4a
00108d40  movs       r2, #0x34
00108d42  mov        r1, r4
00108d44  movs       r0, #0x3f
00108d46  bl         #0x10ca70
00108d4a  movs       r0, #5
00108d4c  bl         #0x10b554
00108d50  mov        r4, r0
00108d52  cbz        r4, #0x108d5e
00108d54  movs       r2, #0x34
00108d56  mov        r1, r4
00108d58  movs       r0, #0x40
00108d5a  bl         #0x10ca70
00108d5e  movs       r2, #3
00108d60  mov        r1, sp
00108d62  movs       r0, #0x41
00108d64  bl         #0x10ca70
00108d68  ldrb.w     r0, [sp]
00108d6c  cmp        r0, #0x59
00108d6e  beq        #0x108d78
00108d70  ldrb.w     r0, [sp]
00108d74  cmp        r0, #0x79
00108d76  bne        #0x108d8e
00108d78  ldrb.w     r0, [sp, #1]
00108d7c  cmp        r0, #0x45
00108d7e  beq        #0x108d88
00108d80  ldrb.w     r0, [sp, #1]
00108d84  cmp        r0, #0x65
00108d86  bne        #0x108d8e
00108d88  movs       r0, #1
00108d8a  ldr        r1, [pc, #4]
00108d8c  strb       r0, [r1]
00108d8e  pop        {r2, r3, r4, pc}
00108d90  ldm        r3, {r3, r6, r7}
00108d92  movs       r0, r2
00108d94  push       {r4, lr}
00108d96  sub        sp, #0x20
00108d98  ldr        r0, [pc, #0xf0]
00108d9a  ldrb       r0, [r0]
00108d9c  cmp        r0, #1
00108d9e  bne        #0x108da4
00108da0  add        sp, #0x20
00108da2  pop        {r4, pc}
00108da4  add        r0, sp, #0x18
00108da6  bl         #0x109458
00108daa  mov        r4, r0
00108dac  cmp        r4, #1
00108dae  bne        #0x108e2a
00108db0  ldr        r2, [pc, #0xdc]
00108db2  add        r1, sp, #0x14
00108db4  add        r0, sp, #0x18
00108db6  bl         #0x10ca7a
00108dba  cmp        r0, #1
00108dbc  bne        #0x108e2a
00108dbe  ldrh.w     r0, [sp, #0x14]
00108dc2  movw       r1, #0x2d01
00108dc6  cmp        r0, r1
00108dc8  bne        #0x108dd8
00108dca  ldr        r0, [pc, #0xc8]
00108dcc  ldrb       r0, [r0]
00108dce  cbnz       r0, #0x108dd8
00108dd0  movs       r0, #1
00108dd2  ldr        r1, [pc, #0xb8]
00108dd4  strb       r0, [r1]
00108dd6  b          #0x108da0
00108dd8  ldrh.w     r0, [sp, #0x14]
00108ddc  movw       r1, #0x2d03
00108de0  cmp        r0, r1
00108de2  bne        #0x108e02
00108de4  bl         #0x10ca84
00108de8  ldr        r0, [pc, #0xa8]
00108dea  ldrb       r0, [r0]
00108dec  cbnz       r0, #0x108e2a
00108dee  movs       r3, #0xb
00108df0  movs       r2, #0
00108df2  mov        r1, r2
00108df4  adr        r0, #0xa0
00108df6  bl         #0x10b61e
00108dfa  movs       r0, #1
00108dfc  ldr        r1, [pc, #0xa4]
00108dfe  strb       r0, [r1]
00108e00  b          #0x108e2a
00108e02  ldrh.w     r0, [sp, #0x14]
00108e06  cmp        r0, #0x22
00108e08  beq        #0x108e12
00108e0a  ldrh.w     r0, [sp, #0x14]
00108e0e  cmp        r0, #0x23
00108e10  bne        #0x108e2a
00108e12  nop        
00108e14  ldr        r0, [pc, #0x90]
00108e16  ldrb       r0, [r0, #4]
00108e18  cmp        r0, #1
00108e1a  bne        #0x108e24
00108e1c  movs       r0, #0
00108e1e  bl         #0x10b548
00108e22  b          #0x108e2a
00108e24  movs       r0, #1
00108e26  bl         #0x10b548
00108e2a  add        r0, sp, #4
00108e2c  bl         #0x109418
00108e30  mov        r4, r0
00108e32  cmp        r4, #1
00108e34  bne        #0x108e88
00108e36  ldr        r0, [sp, #4]
00108e38  cmp        r0, #0xb1
00108e3a  bne        #0x108e4a
00108e3c  movs       r0, #1
00108e3e  ldr        r1, [pc, #0x6c]
00108e40  strb       r0, [r1]
00108e42  movs       r0, #0xff
00108e44  ldr        r1, [pc, #0x68]
00108e46  strb       r0, [r1]
00108e48  b          #0x108e88
00108e4a  ldr        r0, [sp, #4]
00108e4c  cmp        r0, #0xb0
00108e4e  bne        #0x108e60
00108e50  ldr        r0, [pc, #0x5c]
00108e52  ldrb       r0, [r0]
00108e54  cmp        r0, #1
00108e56  beq        #0x108e88
00108e58  movs       r0, #0
00108e5a  ldr        r1, [pc, #0x54]
00108e5c  strb       r0, [r1]
00108e5e  b          #0x108e88
00108e60  ldr        r0, [sp, #4]
00108e62  cmp        r0, #0x91
00108e64  bne        #0x108e6e
00108e66  movs       r0, #1
00108e68  ldr        r1, [pc, #0x48]
00108e6a  strb       r0, [r1]
00108e6c  b          #0x108e88
00108e6e  ldr        r0, [sp, #4]
00108e70  cmp        r0, #0xf0
00108e72  bne        #0x108e7c
00108e74  movs       r0, #1
00108e76  bl         #0x10b53c
00108e7a  b          #0x108e88
00108e7c  ldr        r0, [sp, #4]
00108e7e  cmp        r0, #0xf1
00108e80  bne        #0x108e88
00108e82  movs       r0, #0
00108e84  bl         #0x10b53c
00108e88  nop        
00108e8a  b          #0x108da0
00108e8c  ldm        r3!, {r2}
00108e8e  movs       r0, r2
00108e90  ldm        r2, {r1, r2, r4, r5, r7}
00108e92  movs       r0, r2
00108e94  ldm        r3!, {r0, r1, r2}
00108e96  movs       r0, r2
00108e98  str        r5, [r6, #0x44]
00108e9a  strb       r1, [r5, #0xd]
00108e9c  cmp        r6, #0x6b
00108e9e  ldrb       r5, [r4, #1]
00108ea0  strb       r1, [r5, #0x11]
00108ea2  movs       r0, r0
00108ea4  ldm        r3!, {r0, r2, r4}
00108ea6  movs       r0, r2
00108ea8  cmp        r7, #0xbc
00108eaa  movs       r0, r4
00108eac  ldm        r3!, {r0, r2}
00108eae  movs       r0, r2
00108eb0  ldm        r5, {r5}
00108eb2  movs       r0, r2
00108eb4  ldm        r3!, {r1, r2}
00108eb6  movs       r0, r2
00108eb8  push       {r2, r3, r4, r5, r6, lr}
00108eba  mov        r5, r0
00108ebc  movs       r4, #0
00108ebe  bl         #0x10b46c
00108ec2  movs       r3, #0x12
00108ec4  movs       r2, #4
00108ec6  mov.w      r1, #0xa40000
00108eca  ldr        r0, [pc, #0x10c]
00108ecc  bl         #0x10b608
00108ed0  movw       r0, #0x201
00108ed4  str        r0, [sp]
00108ed6  ldr        r0, [pc, #0x104]
00108ed8  ldrb       r0, [r0]
00108eda  cbnz       r0, #0x108ee6
00108edc  ldr        r0, [pc, #0x100]
00108ede  ldrb       r0, [r0]
00108ee0  cmp        r0, #1
00108ee2  bne        #0x108ef2
00108ee4  b          #0x108ef4
00108ee6  ldr        r0, [pc, #0xf4]
00108ee8  ldrb       r0, [r0]
00108eea  cmp        r0, #0x70
00108eec  bne        #0x108ef0
00108eee  b          #0x108ef4
00108ef0  b          #0x108ef4
00108ef2  nop        
00108ef4  ldr        r0, [pc, #0xe0]
00108ef6  ldrb       r0, [r0]
00108ef8  and        r0, r0, #1
00108efc  cbnz       r0, #0x108f08
00108efe  ldr        r0, [pc, #0xd8]
00108f00  ldr        r0, [r0]
00108f02  and        r0, r0, #0x10000
00108f06  cbz        r0, #0x108f4e
00108f08  movw       r4, #0x861c
00108f0c  movs       r0, #0x11
00108f0e  strb.w     r0, [sp, #4]
00108f12  movs       r1, #0xf
00108f14  strb.w     r1, [sp, #5]
00108f18  ldr        r0, [pc, #0xbc]
00108f1a  ldrb       r0, [r0]
00108f1c  and        r0, r0, #1
00108f20  cbz        r0, #0x108f2e
00108f22  ldrb.w     r0, [sp, #5]
00108f26  orr        r1, r0, #0x80
00108f2a  strb.w     r1, [sp, #5]
00108f2e  ldr        r0, [pc, #0xa8]
00108f30  ldr        r0, [r0]
00108f32  and        r0, r0, #0x10000
00108f36  cbz        r0, #0x108f5a
00108f38  ldrb.w     r0, [sp, #5]
00108f3c  orr        r1, r0, #0x40
00108f40  strb.w     r1, [sp, #5]
00108f44  movs       r0, #0
00108f46  ldr        r1, [pc, #0x9c]
00108f48  strb       r0, [r1, #0x10]
00108f4a  nop        
00108f4c  b          #0x108f5a
00108f4e  movs       r0, #0x12
00108f50  strb.w     r0, [sp, #4]
00108f54  movs       r1, #1
00108f56  strb.w     r1, [sp, #5]
00108f5a  mov        r1, sp
00108f5c  movs       r0, #0xf
00108f5e  bl         #0x10ca8e
00108f62  movs       r3, #9
00108f64  movs       r2, #0
00108f66  mov        r1, r2
00108f68  mov        r0, r2
00108f6a  bl         #0x10b608
00108f6e  ldr        r0, [pc, #0x6c]
00108f70  ldrb       r0, [r0]
00108f72  cmp        r0, #0x51
00108f74  bne        #0x108fd2
00108f76  movs       r3, #0x3e
00108f78  movs       r2, #0
00108f7a  mov        r1, r2
00108f7c  movs       r0, #4
00108f7e  bl         #0x10b608
00108f82  movs       r3, #0x13
00108f84  movs       r2, #0
00108f86  mov        r1, r2
00108f88  movw       r0, #0xffff
00108f8c  bl         #0x10b610
00108f90  movs       r3, #0x14
00108f92  movs       r2, #0
00108f94  mov        r1, r2
00108f96  mov        r0, r2
00108f98  bl         #0x10b610
00108f9c  movs       r3, #0x12
00108f9e  movs       r2, #0
00108fa0  mov        r1, r2
00108fa2  mov        r0, r2
00108fa4  bl         #0x10b610
00108fa8  movs       r3, #0xb
00108faa  movs       r2, #0
00108fac  mov        r1, r2
00108fae  adr        r0, #0x38
00108fb0  bl         #0x10b61e
00108fb4  ldr        r0, [pc, #0x3c]
00108fb6  mov.w      r1, #0x130000
00108fba  str        r0, [r1]
00108fbc  movs       r0, #0x5f
00108fbe  ldr        r1, [pc, #0x38]
00108fc0  str        r0, [r1, #0x1c]
00108fc2  movs       r3, #0xb
00108fc4  movs       r2, #0
00108fc6  mov        r1, r2
00108fc8  adr        r0, #0x30
00108fca  bl         #0x10b61e
00108fce  nop        
00108fd0  b          #0x108fd0
00108fd2  mov        r0, r4
00108fd4  pop        {r2, r3, r4, r5, r6, pc}
00108fd6  movs       r0, r0
00108fd8  .data      ; 00cb
00108fda  movs       r0, r2
00108fdc  ldm        r3!, {r0, r1, r2}
00108fde  movs       r0, r2
00108fe0  ldm        r3!, {r2}
00108fe2  movs       r0, r2
00108fe4  cmp        r7, #0xbc
00108fe6  movs       r0, r4
00108fe8  str        r1, [r4, #0x44]
00108fea  strb       r6, [r4, #0x15]
00108fec  ldr        r0, [r4, #0x10]
00108fee  lsrs       r6, r5, #9
00108ff0  movs       r0, r0
00108ff2  movs       r0, r0
00108ff4  add        r5, sp, #0x3c0
00108ff6  add        r5, sp, #0x3c0
00108ff8  movs       r0, r0
00108ffa  stm        r0!, {r0, r1}
00108ffc  str        r1, [r4, #0x44]
00108ffe  strb       r6, [r4, #0x15]
00109000  ldr        r0, [r4, #0x70]
00109002  strb       r5, [r6, #0x11]
00109004  movs       r2, r1
00109006  movs       r0, r0
00109008  push       {r4, lr}
0010900a  sub        sp, #0x60
0010900c  movs       r4, #0
0010900e  bl         #0x109486
00109012  movs       r0, #0
00109014  strb.w     r0, [sp, #0x4e]
00109018  mov.w      r0, #0x1000
0010901c  strh.w     r0, [sp, #0x4c]
00109020  movs       r3, #2
00109022  movs       r2, #0
00109024  mov        r1, r2
00109026  add        r0, sp, #0x4c
00109028  bl         #0x10b610
0010902c  movw       r0, #0x1001
00109030  strh.w     r0, [sp, #0x4c]
00109034  movs       r3, #2
00109036  movs       r2, #0
00109038  mov        r1, r2
0010903a  add        r0, sp, #0x4c
0010903c  bl         #0x10b610
00109040  movw       r0, #0x1002
00109044  strh.w     r0, [sp, #0x4c]
00109048  movw       r0, #0xffff
0010904c  strh.w     r0, [sp, #0x5c]
00109050  movs       r0, #0
00109052  strb.w     r0, [sp, #0x5e]
00109056  movs       r3, #2
00109058  movs       r2, #0
0010905a  add        r1, sp, #0x5c
0010905c  add        r0, sp, #0x4c
0010905e  bl         #0x10b610
00109062  nop        
00109064  b          #0x10908e
00109066  ldr        r0, [pc, #0xc0]
00109068  ldrh.w     r0, [r0, r4, lsl #1]
0010906c  strh.w     r0, [sp, #0x4c]
00109070  movw       r0, #0xffff
00109074  strh.w     r0, [sp, #0x5c]
00109078  movs       r0, #0
0010907a  strb.w     r0, [sp, #0x5e]
0010907e  movs       r3, #2
00109080  movs       r2, #0
00109082  add        r1, sp, #0x5c
00109084  add        r0, sp, #0x4c
00109086  bl         #0x10b610
0010908a  adds       r0, r4, #1
0010908c  uxtb       r4, r0
0010908e  cmp        r4, #5
00109090  blt        #0x109066
00109092  ldr        r0, [pc, #0x98]
00109094  ldrsb.w    r0, [r0]
00109098  adds       r0, r0, #1
0010909a  cbnz       r0, #0x1090ac
0010909c  ldr        r2, [pc, #0x90]
0010909e  mov.w      r1, #0x3e8
001090a2  movs       r0, #0
001090a4  bl         #0x10ca66
001090a8  ldr        r1, [pc, #0x80]
001090aa  strb       r0, [r1]
001090ac  mov.w      r0, #0x2000
001090b0  strh.w     r0, [sp, #0x4c]
001090b4  movs       r0, #0x7e
001090b6  strb.w     r0, [sp, #0x52]
001090ba  movs       r0, #2
001090bc  strh.w     r0, [sp, #0x50]
001090c0  movs       r0, #0
001090c2  str        r0, [sp, #0x54]
001090c4  movs       r3, #3
001090c6  movs       r2, #1
001090c8  add        r1, sp, #0x50
001090ca  add        r0, sp, #0x4c
001090cc  bl         #0x10b610
001090d0  bl         #0x10b59c
001090d4  bl         #0x1094b0
001090d8  bl         #0x109488
001090dc  movs       r3, #0x19
001090de  movs       r2, #0
001090e0  mov        r1, r2
001090e2  mov        r0, r2
001090e4  bl         #0x10b610
001090e8  movs       r3, #8
001090ea  adr        r2, #0x48
001090ec  movs       r1, #0
001090ee  mov        r0, r1
001090f0  bl         #0x10b608
001090f4  cmp.w      r0, #-1
001090f8  bne        #0x1090fe
001090fa  nop        
001090fc  b          #0x1090fc
001090fe  movs       r0, #0
00109100  bl         #0x109408
00109104  movs       r3, #0x12
00109106  movs       r2, #0x46
00109108  movs       r1, #0
0010910a  add        r0, sp, #4
0010910c  bl         #0x10b608
00109110  ldrb.w     r0, [sp, #0x12]
00109114  ldr        r1, [pc, #0x28]
00109116  strb       r0, [r1]
00109118  movs       r1, #1
0010911a  movs       r0, #0
0010911c  bl         #0x1097a0
00109120  bl         #0x109774
00109124  add        sp, #0x60
00109126  pop        {r4, pc}
00109128  ldm        r2!, {r3, r6, r7}
0010912a  movs       r0, r2
0010912c  ldm        r3, {r0, r1, r3}
0010912e  movs       r0, r2
00109130  str        r6, [sp, #0x294]
00109132  movs       r0, r2
00109134  str        r6, [r5, #0x14]
00109136  str        r6, [r5, #0x44]
00109138  str        r6, [r5, #0x40]
0010913a  strb       r2, [r6, #0x19]
0010913c  movs       r0, r0
0010913e  movs       r0, r0
00109140  ldm        r3, {r3, r4, r7}
00109142  movs       r0, r2
00109144  ldr        r1, [pc, #0x10]
00109146  ldrb       r1, [r1]
00109148  cmp        r1, #0xff
0010914a  bne        #0x109152
0010914c  ldr        r1, [pc, #0xc]
0010914e  ldrb       r0, [r1]
00109150  b          #0x109156
00109152  ldr        r1, [pc, #0xc]
00109154  ldrb       r0, [r1]
00109156  bx         lr
00109158  ldm        r3, {r0, r2, r3, r5, r6, r7}
0010915a  movs       r0, r2
0010915c  ldm        r4!, {r0}
0010915e  movs       r0, r2
00109160  ldm        r3, {r2, r3, r4, r5, r7}
00109162  movs       r0, r2
00109164  push       {r4, r5, r6, lr}
00109166  movs       r3, #0x2d
00109168  movs       r2, #0
0010916a  mov        r1, r2
0010916c  mov        r0, r2
0010916e  bl         #0x10b608
00109172  mov        r5, r0
00109174  movs       r0, #1
00109176  ldr        r1, [pc, #0x1c0]
00109178  strb       r0, [r1]
0010917a  movs       r3, #0x2e
0010917c  movs       r2, #0
0010917e  mov        r1, r2
00109180  mov        r0, r5
00109182  bl         #0x10b608
00109186  ldr        r0, [pc, #0x1b4]
00109188  ldrb       r0, [r0]
0010918a  cbz        r0, #0x1091ac
0010918c  movs       r3, #1
0010918e  movs       r2, #0x35
00109190  mov        r1, r2
00109192  ldr        r0, [pc, #0x1ac]
00109194  bl         #0x10b344
00109198  ldr        r0, [pc, #0x1a8]
0010919a  ldr        r0, [r0]
0010919c  orr        r0, r0, #2
001091a0  ldr        r1, [pc, #0x1a4]
001091a2  str.w      r0, [r1, #0x120]
001091a6  movs       r0, #2
001091a8  ldr        r1, [pc, #0x190]
001091aa  strb       r0, [r1]
001091ac  ldr        r0, [pc, #0x18c]
001091ae  ldrb       r0, [r0]
001091b0  cmp        r0, #2
001091b2  bne        #0x1091c2
001091b4  ldr        r0, [pc, #0x194]
001091b6  ldr        r0, [r0, #0x1c]
001091b8  orr        r0, r0, #1
001091bc  ldr        r1, [pc, #0x18c]
001091be  str        r0, [r1, #0x1c]
001091c0  pop        {r4, r5, r6, pc}
001091c2  movs       r4, #0
001091c4  b          #0x1091f0
001091c6  ldr        r0, [pc, #0x188]
001091c8  ldrb       r0, [r0, r4]
001091ca  cmp        r0, #1
001091cc  bne        #0x1091e0
001091ce  mov        r0, r4
001091d0  bl         #0x10b304
001091d4  movs       r0, #1
001091d6  ldr        r1, [pc, #0x17c]
001091d8  strb       r0, [r1, r4]
001091da  movs       r0, #0
001091dc  ldr        r1, [pc, #0x170]
001091de  strb       r0, [r1, r4]
001091e0  ldr        r0, [pc, #0x174]
001091e2  ldrb       r0, [r0]
001091e4  cbz        r0, #0x1091ee
001091e6  cmp        r4, #0
001091e8  bge        #0x1091ee
001091ea  adds       r4, r4, #1
001091ec  b          #0x1091f0
001091ee  b          #0x1091f2
001091f0  b          #0x1091c6
001091f2  nop        
001091f4  ldr        r0, [pc, #0x164]
001091f6  ldrb       r0, [r0]
001091f8  cmp        r0, #0
001091fa  bne        #0x10927e
001091fc  ldr        r0, [pc, #0x160]
001091fe  ldrb       r0, [r0]
00109200  cmp        r0, #0
00109202  bne        #0x109284
00109204  ldr        r0, [pc, #0x15c]
00109206  ldrb       r0, [r0]
00109208  cmp        r0, #0
0010920a  bne        #0x109284
0010920c  movs       r2, #2
0010920e  ldr        r1, [pc, #0x158]
00109210  ldr        r0, [pc, #0x158]
00109212  bl         #0x10b2d4
00109216  cbz        r0, #0x109274
00109218  ldr        r0, [pc, #0x154]
0010921a  ldrb       r0, [r0]
0010921c  cmp        r0, #4
0010921e  bge        #0x109276
00109220  ldr        r0, [pc, #0x14c]
00109222  ldrb       r0, [r0]
00109224  adds       r0, r0, #1
00109226  ldr        r1, [pc, #0x148]
00109228  strb       r0, [r1]
0010922a  ldr        r0, [pc, #0x118]
0010922c  subs       r0, #0xc
0010922e  ldr        r0, [r0]
00109230  and        r0, r0, #1
00109234  cbz        r0, #0x10924e
00109236  ldr        r0, [pc, #0x10c]
00109238  subs       r0, #0xc
0010923a  ldr        r0, [r0]
0010923c  bic        r0, r0, #1
00109240  ldr        r1, [pc, #0x104]
00109242  str.w      r0, [r1, #0x114]
00109246  movs       r0, #0
00109248  ldr        r1, [pc, #0x11c]
0010924a  strb       r0, [r1]
0010924c  b          #0x109264
0010924e  ldr        r0, [pc, #0xf4]
00109250  subs       r0, #0xc
00109252  ldr        r0, [r0]
00109254  orr        r0, r0, #1
00109258  ldr        r1, [pc, #0xec]
0010925a  str.w      r0, [r1, #0x114]
0010925e  movs       r0, #1
00109260  ldr        r1, [pc, #0x104]
00109262  strb       r0, [r1]
00109264  ldr        r0, [pc, #0xdc]
00109266  subs       r0, #0xc
00109268  ldr        r1, [r0]
0010926a  movs       r3, #0xb
0010926c  movs       r2, #2
0010926e  adr        r0, #0x104
00109270  bl         #0x10b61e
00109274  b          #0x109284
00109276  movs       r0, #0x70
00109278  ldr        r1, [pc, #0x108]
0010927a  strb       r0, [r1]
0010927c  b          #0x1091c0
0010927e  bl         #0x109404
00109282  b          #0x1091c0
00109284  bl         #0x10989c
00109288  ldr        r0, [pc, #0xfc]
0010928a  ldrb       r0, [r0]
0010928c  cbz        r0, #0x10929a
0010928e  movs       r0, #0x40
00109290  ldr        r1, [pc, #0xf0]
00109292  strb       r0, [r1]
00109294  ldr        r1, [pc, #0xf4]
00109296  strb       r0, [r1]
00109298  b          #0x1091c0
0010929a  ldr        r0, [pc, #0xc8]
0010929c  ldrb       r0, [r0]
0010929e  cmp        r0, #1
001092a0  bne        #0x1092b4
001092a2  ldr        r0, [pc, #0xc0]
001092a4  ldrb       r0, [r0]
001092a6  adds       r0, r0, #1
001092a8  ldr        r1, [pc, #0xb8]
001092aa  strb       r0, [r1]
001092ac  movs       r0, #0x80
001092ae  ldr        r1, [pc, #0xd4]
001092b0  strb       r0, [r1]
001092b2  b          #0x1091c0
001092b4  ldr        r0, [pc, #0xd8]
001092b6  ldrb       r0, [r0]
001092b8  cbz        r0, #0x1092cc
001092ba  movs       r0, #0
001092bc  ldr        r1, [pc, #0xd0]
001092be  strb       r0, [r1]
001092c0  movs       r0, #0x51
001092c2  ldr        r1, [pc, #0xc0]
001092c4  strb       r0, [r1]
001092c6  ldr        r1, [pc, #0xc4]
001092c8  strb       r0, [r1]
001092ca  b          #0x1091c0
001092cc  ldr        r0, [pc, #0xc4]
001092ce  ldrb       r0, [r0]
001092d0  cbz        r0, #0x1092da
001092d2  movs       r0, #0x30
001092d4  ldr        r1, [pc, #0xac]
001092d6  strb       r0, [r1]
001092d8  b          #0x1091c0
001092da  ldr        r0, [pc, #0xbc]
001092dc  ldrb       r0, [r0]
001092de  cbz        r0, #0x1092ee
001092e0  movs       r0, #0
001092e2  ldr        r1, [pc, #0xb4]
001092e4  strb       r0, [r1]
001092e6  movs       r0, #0x60
001092e8  ldr        r1, [pc, #0x98]
001092ea  strb       r0, [r1]
001092ec  b          #0x1091c0
001092ee  ldr        r0, [pc, #0x94]
001092f0  ldrb       r0, [r0]
001092f2  cmp        r0, #0x20
001092f4  beq        #0x109316
001092f6  bgt        #0x109300
001092f8  cbz        r0, #0x10930a
001092fa  cmp        r0, #0x10
001092fc  bne        #0x10932a
001092fe  b          #0x109310
00109300  cmp        r0, #0x60
00109302  beq        #0x10931c
00109304  cmp        r0, #0x80
00109306  bne        #0x10932a
00109308  b          #0x109322
0010930a  bl         #0x109524
0010930e  b          #0x109332
00109310  bl         #0x109564
00109314  b          #0x109332
00109316  bl         #0x1095a0
0010931a  b          #0x109332
0010931c  bl         #0x1094d8
00109320  b          #0x109332
00109322  movs       r0, #0x90
00109324  ldr        r1, [pc, #0x5c]
00109326  strb       r0, [r1]
00109328  b          #0x109332
0010932a  movs       r0, #0x40
0010932c  ldr        r1, [pc, #0x54]
0010932e  strb       r0, [r1]
00109330  nop        
00109332  nop        
00109334  nop        
00109336  b          #0x1091c0
00109338  ldm        r3, {r3, r5, r6, r7}
0010933a  movs       r0, r2
0010933c  ldm        r3, {r1, r2, r3, r5, r6, r7}
0010933e  movs       r0, r2
00109340  ldm        r7!, {r1, r2, r3, r4, r6}
00109342  movs       r0, r2
00109344  lsls       r0, r4, #4
00109346  stm        r0!, {r2, r4}
00109348  movs       r0, r0
0010934a  stm        r0!, {r2, r4}
0010934c  movs       r0, r0
0010934e  stm        r0!, {r0, r1}
00109350  ldm        r5, {r3, r5}
00109352  movs       r0, r2
00109354  ldm        r5, {r5}
00109356  movs       r0, r2
00109358  ldm        r3!, {r1, r6, r7}
0010935a  movs       r0, r2
0010935c  ldm        r3, {r0, r2, r3, r5, r6, r7}
0010935e  movs       r0, r2
00109360  ldm        r3!, {r0, r1, r2, r4, r6, r7}
00109362  movs       r0, r2
00109364  ldm        r3!, {r0, r2, r4, r6, r7}
00109366  movs       r0, r2
00109368  ldm        r3, {r3, r4, r6, r7}
0010936a  movs       r0, r2
0010936c  ldm        r3, {r1, r3, r4, r6, r7}
0010936e  movs       r0, r2
00109370  ldm        r3, {r0, r3, r4, r6, r7}
00109372  movs       r0, r2
00109374  ldr        r6, [r5, #0x74]
00109376  str        r0, [r4, #0x30]
00109378  ldr        r7, [r5, #0x64]
0010937a  strb       r4, [r5, #8]
0010937c  strb       r5, [r4, #0x11]
0010937e  ldrb       r2, [r6, #5]
00109380  movs       r0, r0
00109382  movs       r0, r0
00109384  ldm        r3, {r2, r3, r4, r5, r7}
00109386  movs       r0, r2
00109388  ldm        r3!, {r0, r1, r4, r5, r6, r7}
0010938a  movs       r0, r2
0010938c  ldm        r4!, {r0}
0010938e  movs       r0, r2
00109390  ldm        r3, {r3, r4, r5, r6, r7}
00109392  movs       r0, r2
00109394  ldm        r3!, {r0, r4, r6, r7}
00109396  movs       r0, r2
00109398  ldm        r3, {r2, r3, r6, r7}
0010939a  movs       r0, r2
0010939c  push       {r4, lr}
0010939e  mov        r4, r0
001093a0  ldr        r0, [pc, #0x48]
001093a2  ldrb       r0, [r0]
001093a4  cbnz       r0, #0x1093a8
001093a6  pop        {r4, pc}
001093a8  ldr        r0, [pc, #0x44]
001093aa  ldrb       r0, [r0]
001093ac  cbnz       r0, #0x1093c2
001093ae  movs       r0, #0
001093b0  ldr        r1, [pc, #0x40]
001093b2  strb       r0, [r1]
001093b4  ldr        r0, [pc, #0x40]
001093b6  ldr        r0, [r0]
001093b8  orr        r0, r0, #1
001093bc  ldr        r1, [pc, #0x3c]
001093be  str.w      r0, [r1, #0x114]
001093c2  movs       r0, #0
001093c4  ldr        r1, [pc, #0x38]
001093c6  strb       r0, [r1, r4]
001093c8  movs       r3, #7
001093ca  movs       r2, #0
001093cc  mov        r1, r2
001093ce  mov        r0, r4
001093d0  bl         #0x10b628
001093d4  ldr        r0, [pc, #0x18]
001093d6  ldrb       r0, [r0]
001093d8  cbnz       r0, #0x1093e8
001093da  ldr        r0, [pc, #0x1c]
001093dc  ldr        r0, [r0]
001093de  bic        r0, r0, #1
001093e2  ldr        r1, [pc, #0x18]
001093e4  str.w      r0, [r1, #0x114]
001093e8  nop        
001093ea  b          #0x1093a6
001093ec  ldm        r3!, {r0, r1, r2, r4, r6, r7}
001093ee  movs       r0, r2
001093f0  ldm        r3, {r0, r3, r5, r6, r7}
001093f2  movs       r0, r2
001093f4  ldm        r3!, {r1, r2, r4, r6, r7}
001093f6  movs       r0, r2
001093f8  lsls       r4, r2, #4
001093fa  stm        r0!, {r2, r4}
001093fc  movs       r0, r0
001093fe  stm        r0!, {r2, r4}
00109400  ldm        r3!, {r2, r6, r7}
00109402  movs       r0, r2
00109404  bx         lr
00109406  movs       r0, r0
00109408  cmp        r0, #4
0010940a  bge        #0x109410
0010940c  ldr        r1, [pc, #4]
0010940e  strb       r0, [r1]
00109410  bx         lr
00109412  movs       r0, r0
00109414  ldm        r3, {r0, r1, r2, r3, r6, r7}
00109416  movs       r0, r2
00109418  push       {r3, r4, r5, lr}
0010941a  mov        r4, r0
0010941c  bl         #0x109a54
00109420  ldr        r0, [pc, #0x30]
00109422  ldr        r0, [r0]
00109424  ldrb       r0, [r0, #2]
00109426  cmp        r0, #1
00109428  bne        #0x109432
0010942a  mov        r0, sp
0010942c  bl         #0x109a2c
00109430  nop        
00109432  ldr        r1, [pc, #0x20]
00109434  ldr        r1, [r1]
00109436  ldrb       r0, [r1, #3]
00109438  movs       r3, #0x19
0010943a  movs       r2, #0
0010943c  mov        r1, r4
0010943e  bl         #0x10b608
00109442  cbnz       r0, #0x10944e
00109444  mov        r0, r4
00109446  bl         #0x10ca98
0010944a  movs       r0, #1
0010944c  pop        {r3, r4, r5, pc}
0010944e  movs       r0, #0
00109450  b          #0x10944c
00109452  movs       r0, r0
00109454  ldm        r3!, {r5}
00109456  movs       r0, r2
00109458  push       {r3, r4, r5, lr}
0010945a  mov        r4, r0
0010945c  movs       r3, #0x19
0010945e  movs       r2, #0
00109460  mov        r1, sp
00109462  movs       r0, #4
00109464  bl         #0x10b608
00109468  cbnz       r0, #0x109482
0010946a  ldr        r0, [sp]
0010946c  strb       r0, [r4]
0010946e  ldr        r0, [sp]
00109470  lsrs       r0, r0, #8
00109472  strb       r0, [r4, #2]
00109474  ldr        r0, [sp]
00109476  lsrs       r1, r0, #0x10
00109478  strh       r1, [r4, #4]
0010947a  mov        r0, r4
0010947c  bl         #0x10caa2
00109480  pop        {r3, r4, r5, pc}
00109482  movs       r0, #0
00109484  b          #0x109480
00109486  bx         lr
00109488  push       {r3, r4, r5, lr}
0010948a  movs       r4, #0
0010948c  b          #0x1094a6
0010948e  add.w      r2, r4, r4, lsl #6
00109492  ldr        r3, [pc, #0x18]
00109494  add.w      r1, r3, r2, lsl #3
00109498  mov        r0, r4
0010949a  movs       r3, #0x20
0010949c  mov        r2, sp
0010949e  bl         #0x10b610
001094a2  adds       r0, r4, #1
001094a4  uxtb       r4, r0
001094a6  cmp        r4, #5
001094a8  blt        #0x10948e
001094aa  pop        {r3, r4, r5, pc}
001094ac  lsrs       r0, r0, #0xd
001094ae  movs       r3, r2
001094b0  push       {r3, r4, r5, lr}
001094b2  movs       r4, #0
001094b4  b          #0x1094d2
001094b6  add.w      r2, r4, r4, lsl #3
001094ba  mov.w      r3, #0x130000
001094be  add.w      r1, r3, r2, lsl #5
001094c2  add.w      r0, r4, #9
001094c6  movs       r3, #0x20
001094c8  mov        r2, sp
001094ca  bl         #0x10b610
001094ce  adds       r0, r4, #1
001094d0  uxtb       r4, r0
001094d2  cmp        r4, #0xa
001094d4  blt        #0x1094b6
001094d6  pop        {r3, r4, r5, pc}
001094d8  push       {r4, lr}
001094da  movs       r0, #0
001094dc  ldr        r1, [pc, #0x24]
001094de  strb       r0, [r1]
001094e0  ldr        r1, [pc, #0x24]
001094e2  strb       r0, [r1]
001094e4  ldr        r1, [pc, #0x24]
001094e6  strb       r0, [r1]
001094e8  ldr        r1, [pc, #0x24]
001094ea  strb       r0, [r1]
001094ec  ldr        r1, [pc, #0x24]
001094ee  strb       r0, [r1]
001094f0  ldr        r1, [pc, #0x24]
001094f2  strb       r0, [r1]
001094f4  ldr        r1, [pc, #0x24]
001094f6  strb       r0, [r1]
001094f8  ldr        r1, [pc, #0x24]
001094fa  strb       r0, [r1]
001094fc  bl         #0x10b46c
00109500  pop        {r4, pc}
00109502  movs       r0, r0
00109504  ldm        r3!, {r1, r2, r4, r6, r7}
00109506  movs       r0, r2
00109508  ldm        r3!, {r0, r1, r2, r4, r6, r7}
0010950a  movs       r0, r2
0010950c  ldm        r3, {r3, r4, r6, r7}
0010950e  movs       r0, r2
00109510  ldm        r3, {r0, r3, r4, r6, r7}
00109512  movs       r0, r2
00109514  ldm        r3, {r1, r3, r4, r6, r7}
00109516  movs       r0, r2
00109518  ldm        r3!, {r0, r2, r4, r5, r6, r7}
0010951a  movs       r0, r2
0010951c  ldm        r3, {r2, r3, r4, r5, r7}
0010951e  movs       r0, r2
00109520  ldm        r5, {r2, r3, r5}
00109522  movs       r0, r2
00109524  push       {r4, lr}
00109526  ldr        r0, [pc, #0x30]
00109528  ldrb       r0, [r0]
0010952a  cbz        r0, #0x109532
0010952c  ldr        r0, [pc, #0x2c]
0010952e  ldrb       r0, [r0]
00109530  cbnz       r0, #0x109538
00109532  bl         #0x10b2b4
00109536  b          #0x109556
00109538  ldr        r0, [pc, #0x20]
0010953a  ldrb       r0, [r0]
0010953c  cmp        r0, #1
0010953e  bne        #0x109548
00109540  movs       r0, #0x10
00109542  ldr        r1, [pc, #0x1c]
00109544  strb       r0, [r1]
00109546  b          #0x109556
00109548  ldr        r0, [pc, #0x10]
0010954a  ldrb       r0, [r0]
0010954c  cmp        r0, #2
0010954e  bne        #0x109556
00109550  movs       r0, #0x20
00109552  ldr        r1, [pc, #0xc]
00109554  strb       r0, [r1]
00109556  pop        {r4, pc}
00109558  ldm        r3, {r2, r3, r5, r6, r7}
0010955a  movs       r0, r2
0010955c  ldm        r3, {r0, r1, r3, r4, r5, r6, r7}
0010955e  movs       r0, r2
00109560  ldm        r3, {r2, r3, r4, r5, r7}
00109562  movs       r0, r2
00109564  push       {r4, lr}
00109566  ldr        r0, [pc, #0x28]
00109568  ldrb       r0, [r0]
0010956a  cmp        r0, #1
0010956c  bne        #0x109586
0010956e  movs       r2, #2
00109570  ldr        r1, [pc, #0x20]
00109572  ldr        r0, [pc, #0x24]
00109574  bl         #0x10b2d4
00109578  cbnz       r0, #0x109580
0010957a  bl         #0x10b2b4
0010957e  b          #0x10958c
00109580  bl         #0x10b284
00109584  b          #0x10958c
00109586  movs       r0, #0x20
00109588  ldr        r1, [pc, #0x10]
0010958a  strb       r0, [r1]
0010958c  pop        {r4, pc}
0010958e  movs       r0, r0
00109590  ldm        r3, {r0, r1, r3, r4, r5, r6, r7}
00109592  movs       r0, r2
00109594  ldm        r3!, {r0, r2, r4, r5, r6, r7}
00109596  movs       r0, r2
00109598  ldm        r3!, {r1, r2, r4, r5, r6, r7}
0010959a  movs       r0, r2
0010959c  ldm        r3, {r2, r3, r4, r5, r7}
0010959e  movs       r0, r2
001095a0  push       {r4, lr}
001095a2  ldr        r0, [pc, #0x40]
001095a4  ldrb       r0, [r0]
001095a6  cmp        r0, #2
001095a8  bne        #0x1095da
001095aa  movs       r2, #6
001095ac  ldr        r1, [pc, #0x38]
001095ae  ldr        r0, [pc, #0x3c]
001095b0  bl         #0x10b2d4
001095b4  cbnz       r0, #0x1095d4
001095b6  ldr        r0, [pc, #0x38]
001095b8  ldrb       r0, [r0]
001095ba  cbz        r0, #0x1095c8
001095bc  movs       r2, #2
001095be  ldr        r1, [pc, #0x34]
001095c0  ldr        r0, [pc, #0x34]
001095c2  bl         #0x10b2d4
001095c6  cbnz       r0, #0x1095ce
001095c8  bl         #0x10b2b4
001095cc  b          #0x1095e0
001095ce  bl         #0x10b284
001095d2  b          #0x1095e0
001095d4  bl         #0x10b284
001095d8  b          #0x1095e0
001095da  movs       r0, #0x10
001095dc  ldr        r1, [pc, #0x1c]
001095de  strb       r0, [r1]
001095e0  pop        {r4, pc}
001095e2  movs       r0, r0
001095e4  ldm        r3, {r0, r1, r3, r4, r5, r6, r7}
001095e6  movs       r0, r2
001095e8  ldm        r3, {r0, r2, r3, r4, r5, r6, r7}
001095ea  movs       r0, r2
001095ec  ldm        r3!, {r0, r1, r2, r4, r5, r6, r7}
001095ee  movs       r0, r2
001095f0  ldm        r3, {r0, r2, r3, r6, r7}
001095f2  movs       r0, r2
001095f4  ldm        r3!, {r0, r2, r4, r5, r6, r7}
001095f6  movs       r0, r2
001095f8  ldm        r3!, {r1, r2, r4, r5, r6, r7}
001095fa  movs       r0, r2
001095fc  ldm        r3, {r2, r3, r4, r5, r7}
001095fe  movs       r0, r2
00109600  push       {r2, r3, r4, lr}
00109602  ldr        r0, [pc, #0x94]
00109604  ldrb       r0, [r0]
00109606  adds       r0, r0, #1
00109608  ldr        r1, [pc, #0x8c]
0010960a  strb       r0, [r1]
0010960c  mov        r0, r1
0010960e  ldrb       r0, [r0]
00109610  cmp        r0, #5
00109612  bne        #0x109618
00109614  movs       r0, #0
00109616  strb       r0, [r1]
00109618  movs       r3, #2
0010961a  movs       r2, #0
0010961c  mov        r1, r2
0010961e  mov        r0, r2
00109620  bl         #0x10b620
00109624  movs       r0, #0x6c
00109626  strh.w     r0, [sp]
0010962a  movs       r0, #1
0010962c  strh.w     r0, [sp, #2]
00109630  movs       r0, #0x14
00109632  strh.w     r0, [sp, #4]
00109636  movs       r0, #0xd
00109638  strh.w     r0, [sp, #6]
0010963c  movs       r3, #0
0010963e  mov        r2, r3
00109640  mov        r1, r3
00109642  mov        r0, sp
00109644  bl         #0x10b620
00109648  ldrh.w     r0, [sp, #4]
0010964c  ldrh.w     r1, [sp, #6]
00109650  muls       r0, r1, r0
00109652  movw       r1, #0xffff
00109656  and.w      r4, r1, r0, lsl #1
0010965a  ldr        r0, [pc, #0x3c]
0010965c  ldrb       r0, [r0]
0010965e  add.w      r0, r0, r0, lsl #6
00109662  ldr        r2, [pc, #0x38]
00109664  add.w      r1, r2, r0, lsl #3
00109668  movs       r3, #0
0010966a  mov        r2, r4
0010966c  ldr        r0, [pc, #0x30]
0010966e  bl         #0x10b61e
00109672  ldrh.w     r2, [sp, #4]
00109676  ldrh.w     r3, [sp, #6]
0010967a  mul        r0, r2, r3
0010967e  mov        r1, r2
00109680  movs       r3, #0xa
00109682  movs       r2, #0
00109684  bl         #0x10b620
00109688  movs       r3, #0xb
0010968a  movs       r2, #0
0010968c  mov        r1, r2
0010968e  mov        r0, r2
00109690  bl         #0x10b620
00109694  pop        {r2, r3, r4, pc}
00109696  movs       r0, r0
00109698  ldm        r3, {r0, r2, r3}
0010969a  movs       r0, r2
0010969c  lsrs       r0, r0, #0xd
0010969e  movs       r3, r2
001096a0  str        r0, [r0, #0x70]
001096a2  movs       r0, r6
001096a4  push       {r2, r3, r4, r5, r6, lr}
001096a6  ldr        r0, [pc, #0xc4]
001096a8  ldrb       r0, [r0]
001096aa  adds       r0, r0, #1
001096ac  ldr        r1, [pc, #0xbc]
001096ae  strb       r0, [r1]
001096b0  mov        r0, r1
001096b2  ldrb       r0, [r0]
001096b4  cmp        r0, #5
001096b6  bne        #0x1096bc
001096b8  movs       r0, #0
001096ba  strb       r0, [r1]
001096bc  movs       r3, #2
001096be  movs       r2, #0
001096c0  mov        r1, r2
001096c2  mov        r0, r2
001096c4  bl         #0x10b620
001096c8  movs       r4, #0
001096ca  b          #0x109766
001096cc  ldr        r0, [pc, #0x9c]
001096ce  ldrb       r0, [r0]
001096d0  cmp        r4, r0
001096d2  bne        #0x1096de
001096d4  rsb.w      r0, r4, #4
001096d8  lsls       r0, r0, #0x19
001096da  lsrs       r6, r0, #0x18
001096dc  b          #0x1096e8
001096de  rsb.w      r0, r4, #4
001096e2  lsls       r0, r0, #1
001096e4  adds       r0, r0, #1
001096e6  uxtb       r6, r0
001096e8  movs       r0, #0x34
001096ea  strh.w     r0, [sp]
001096ee  rsb.w      r0, r4, #4
001096f2  add.w      r0, r0, r0, lsl #1
001096f6  movs       r1, #0x60
001096f8  add.w      r0, r1, r0, lsl #2
001096fc  uxth       r0, r0
001096fe  strh.w     r0, [sp, #2]
00109702  movs       r0, #0xc
00109704  strh.w     r0, [sp, #4]
00109708  strh.w     r0, [sp, #6]
0010970c  movs       r3, #0
0010970e  mov        r2, r3
00109710  mov        r1, r3
00109712  mov        r0, sp
00109714  bl         #0x10b620
00109718  ldrh.w     r0, [sp, #4]
0010971c  ldrh.w     r1, [sp, #6]
00109720  muls       r0, r1, r0
00109722  movw       r1, #0xffff
00109726  and.w      r5, r1, r0, lsl #1
0010972a  add.w      r0, r6, r6, lsl #3
0010972e  mov.w      r2, #0x130000
00109732  add.w      r1, r2, r0, lsl #5
00109736  movs       r3, #0
00109738  mov        r2, r5
0010973a  ldr        r0, [pc, #0x34]
0010973c  bl         #0x10b61e
00109740  ldrh.w     r2, [sp, #4]
00109744  ldrh.w     r3, [sp, #6]
00109748  mul        r0, r2, r3
0010974c  mov        r1, r2
0010974e  movs       r3, #0xa
00109750  movs       r2, #0
00109752  bl         #0x10b620
00109756  movs       r3, #0xb
00109758  movs       r2, #0
0010975a  mov        r1, r2
0010975c  mov        r0, r2
0010975e  bl         #0x10b620
00109762  adds       r0, r4, #1
00109764  uxtb       r4, r0
00109766  cmp        r4, #5
00109768  blt        #0x1096cc
0010976a  pop        {r2, r3, r4, r5, r6, pc}
0010976c  ldm        r3, {r0, r2, r3}
0010976e  movs       r0, r2
00109770  str        r0, [r0, #0x70]
00109772  movs       r0, r6
00109774  push       {r4, lr}
00109776  movs       r3, #0x21
00109778  movs       r2, #0
0010977a  movs       r1, #0x64
0010977c  ldr        r0, [pc, #0x18]
0010977e  bl         #0x10b608
00109782  ldr        r1, [pc, #0x18]
00109784  str        r0, [r1]
00109786  mov        r0, r1
00109788  ldr        r0, [r0]
0010978a  adds       r0, r0, #1
0010978c  cbnz       r0, #0x109790
0010978e  pop        {r4, pc}
00109790  bl         #0x109b0c
00109794  nop        
00109796  b          #0x10978e
00109798  ldr        r0, [sp, #0x2f4]
0010979a  movs       r0, r2
0010979c  ldm        r5, {r4, r5}
0010979e  movs       r0, r2
001097a0  push       {r4, r5, r6, lr}
001097a2  mov        r5, r0
001097a4  mov        r4, r1
001097a6  and        r0, r4, #3
001097aa  cbnz       r0, #0x1097b2
001097ac  movs       r0, #0
001097ae  ldr        r1, [pc, #0xc0]
001097b0  strb       r0, [r1, #0x10]
001097b2  bl         #0x1098cc
001097b6  ldr        r0, [pc, #0xbc]
001097b8  ldr        r0, [r0, #0x1c]
001097ba  orr        r0, r0, #1
001097be  ldr        r1, [pc, #0xb4]
001097c0  str        r0, [r1, #0x1c]
001097c2  movs       r0, #0
001097c4  ldr        r1, [pc, #0xb0]
001097c6  strb       r0, [r1]
001097c8  ldr        r1, [pc, #0xb0]
001097ca  strb       r0, [r1]
001097cc  ldr        r1, [pc, #0xb0]
001097ce  str        r0, [r1]
001097d0  movs       r3, #6
001097d2  movs       r2, #0
001097d4  mov        r1, r2
001097d6  movs       r0, #1
001097d8  bl         #0x10b630
001097dc  ldr        r1, [pc, #0xa4]
001097de  strb       r0, [r1]
001097e0  mov        r0, r1
001097e2  ldrb       r0, [r0]
001097e4  cmp        r0, #3
001097e6  beq        #0x1097ec
001097e8  bl         #0x109920
001097ec  movs       r3, #6
001097ee  movs       r2, #0
001097f0  mov        r1, r2
001097f2  mov        r0, r2
001097f4  bl         #0x10b630
001097f8  ldr        r1, [pc, #0x8c]
001097fa  strb       r0, [r1]
001097fc  ldr        r0, [pc, #0x84]
001097fe  ldrb       r0, [r0]
00109800  cmp        r0, #1
00109802  bne        #0x10980e
00109804  mov        r0, r1
00109806  ldrb       r0, [r0]
00109808  ldr        r1, [pc, #0x80]
0010980a  strb       r0, [r1]
0010980c  b          #0x109814
0010980e  movs       r0, #0x20
00109810  ldr        r1, [pc, #0x78]
00109812  strb       r0, [r1]
00109814  movs       r0, #0
00109816  bl         #0x10b304
0010981a  ldr        r0, [pc, #0x74]
0010981c  ldrb       r0, [r0]
0010981e  cbz        r0, #0x109828
00109820  movs       r0, #1
00109822  ldr        r1, [pc, #0x70]
00109824  strb       r0, [r1]
00109826  b          #0x10982e
00109828  movs       r0, #0xff
0010982a  ldr        r1, [pc, #0x68]
0010982c  strb       r0, [r1]
0010982e  ldr        r0, [pc, #0x68]
00109830  ldrb       r0, [r0]
00109832  cbz        r0, #0x10984e
00109834  movs       r0, #1
00109836  bl         #0x10b304
0010983a  ldr        r0, [pc, #0x54]
0010983c  ldrb       r0, [r0, #1]
0010983e  cbz        r0, #0x109848
00109840  movs       r0, #1
00109842  ldr        r1, [pc, #0x50]
00109844  strb       r0, [r1, #1]
00109846  b          #0x10984e
00109848  movs       r0, #0xff
0010984a  ldr        r1, [pc, #0x48]
0010984c  strb       r0, [r1, #1]
0010984e  ldr        r0, [pc, #0x34]
00109850  ldrb       r0, [r0]
00109852  cmp        r0, #3
00109854  beq        #0x10985a
00109856  bl         #0x109ca0
0010985a  bl         #0x109e7c
0010985e  bl         #0x109e80
00109862  ldr        r0, [pc, #0x10]
00109864  ldr        r0, [r0, #0x1c]
00109866  orr        r0, r0, #1
0010986a  ldr        r1, [pc, #8]
0010986c  str        r0, [r1, #0x1c]
0010986e  pop        {r4, r5, r6, pc}
00109870  ldm        r6, {r3, r4, r5, r6}
00109872  movs       r0, r2
00109874  movs       r0, r0
00109876  stm        r0!, {r0, r1}
00109878  ldm        r3, {r2, r3, r4, r5, r7}
0010987a  movs       r0, r2
0010987c  ldm        r3, {r1, r3, r5, r6, r7}
0010987e  movs       r0, r2
00109880  ldm        r5, {r2, r4, r5}
00109882  movs       r0, r2
00109884  ldm        r3, {r0, r2, r3, r4, r5, r7}
00109886  movs       r0, r2
00109888  ldm        r3, {r1, r2, r3, r4, r5, r7}
0010988a  movs       r0, r2
0010988c  ldm        r3!, {r0, r6, r7}
0010988e  movs       r0, r2
00109890  ldm        r3!, {r2, r6, r7}
00109892  movs       r0, r2
00109894  ldm        r5, {r5}
00109896  movs       r0, r2
00109898  ldm        r3!, {r1, r6, r7}
0010989a  movs       r0, r2
0010989c  push       {r4, lr}
0010989e  movs       r3, #0x4f
001098a0  movs       r2, #0
001098a2  mov        r1, r2
001098a4  mov        r0, r2
001098a6  bl         #0x10b608
001098aa  cbnz       r0, #0x1098b0
001098ac  movs       r0, #1
001098ae  b          #0x1098b2
001098b0  movs       r0, #0
001098b2  ldr        r1, [pc, #4]
001098b4  strb       r0, [r1]
001098b6  pop        {r4, pc}
001098b8  ldm        r3!, {r0, r1, r4, r5, r6, r7}
001098ba  movs       r0, r2
001098bc  ldr        r0, [pc, #8]
001098be  ldrb       r0, [r0]
001098c0  adds       r0, r0, #1
001098c2  ldr        r1, [pc, #4]
001098c4  strb       r0, [r1]
001098c6  bx         lr
001098c8  ldm        r5, {r2, r3, r5}
001098ca  movs       r0, r2
001098cc  push       {r3, r4, r5, lr}
001098ce  mov        r0, sp
001098d0  bl         #0x109f04
001098d4  mov        r4, r0
001098d6  cmp        r4, #1
001098d8  beq        #0x1098fc
001098da  movs       r3, #0xb
001098dc  movs       r2, #0
001098de  mov        r1, r2
001098e0  adr        r0, #0x28
001098e2  bl         #0x10b61e
001098e6  ldr        r0, [pc, #0x30]
001098e8  ldr        r0, [r0, #0x1c]
001098ea  bic        r0, r0, #0xe
001098ee  adds       r0, r0, #6
001098f0  orr        r0, r0, #0x11
001098f4  ldr        r1, [pc, #0x20]
001098f6  str        r0, [r1, #0x1c]
001098f8  nop        
001098fa  b          #0x1098fa
001098fc  movs       r3, #0
001098fe  movs       r2, #2
00109900  mov        r1, sp
00109902  ldr        r0, [pc, #0x18]
00109904  bl         #0x10b61e
00109908  pop        {r3, r4, r5, pc}
0010990a  movs       r0, r0
0010990c  str        r1, [r4, #0x34]
0010990e  strb       r4, [r6, #0xd]
00109910  strh       r7, [r3, r5]
00109912  ldrsh      r6, [r1, r5]
00109914  strb       r5, [r4, #9]
00109916  lsls       r2, r6, #1
00109918  movs       r0, r0
0010991a  stm        r0!, {r0, r1}
0010991c  ldm        r7!, {r1, r2, r3}
0010991e  movs       r0, r2
00109920  push       {r4, lr}
00109922  movs       r3, #0x3b
00109924  movs       r2, #0
00109926  mov        r1, r2
00109928  ldr        r0, [pc, #0xdc]
0010992a  bl         #0x10b608
0010992e  ldr        r0, [pc, #0xd8]
00109930  ldr        r0, [r0]
00109932  ldr        r1, [pc, #0xd4]
00109934  ldr        r1, [r1, #4]
00109936  add        r0, r1
00109938  ldr        r1, [pc, #0xd0]
0010993a  str        r0, [r1]
0010993c  movs       r0, #0
0010993e  ldr        r1, [pc, #0xd0]
00109940  str        r0, [r1]
00109942  ldr        r0, [pc, #0xc4]
00109944  ldr        r0, [r0, #0xc]
00109946  cbz        r0, #0x109956
00109948  ldr        r0, [pc, #0xc8]
0010994a  ldrb       r0, [r0]
0010994c  cmp        r0, #1
0010994e  bne        #0x109956
00109950  ldr        r1, [pc, #0xc4]
00109952  str        r0, [r1]
00109954  b          #0x10995c
00109956  movs       r0, #0
00109958  ldr        r1, [pc, #0xbc]
0010995a  str        r0, [r1]
0010995c  movs       r3, #3
0010995e  movs       r2, #0
00109960  mov        r1, r2
00109962  mov        r0, r2
00109964  bl         #0x10b630
00109968  ldr        r1, [pc, #0xb0]
0010996a  str        r0, [r1]
0010996c  ldr        r0, [pc, #0x98]
0010996e  ldr        r0, [r0]
00109970  ldr        r1, [r1]
00109972  subs       r0, r1, r0
00109974  ldr        r1, [pc, #0xa4]
00109976  str        r0, [r1]
00109978  ldr        r0, [pc, #0x8c]
0010997a  ldr        r0, [r0, #0xc]
0010997c  ldr        r1, [r1]
0010997e  subs       r0, r1, r0
00109980  ldr        r1, [pc, #0x98]
00109982  str        r0, [r1]
00109984  ldr        r0, [pc, #0x80]
00109986  ldr        r0, [r0, #4]
00109988  ldr        r1, [r1]
0010998a  subs       r0, r1, r0
0010998c  ldr        r1, [pc, #0x8c]
0010998e  str        r0, [r1]
00109990  ldr        r0, [pc, #0x74]
00109992  ldr        r0, [r0, #8]
00109994  ldr        r1, [r1]
00109996  subs       r0, r1, r0
00109998  ldr        r1, [pc, #0x80]
0010999a  str        r0, [r1]
0010999c  ldr        r0, [pc, #0x68]
0010999e  ldr        r0, [r0, #0x10]
001099a0  ldr        r1, [r1]
001099a2  subs       r0, r1, r0
001099a4  ldr        r1, [pc, #0x74]
001099a6  str        r0, [r1]
001099a8  ldr        r0, [pc, #0x5c]
001099aa  ldr        r0, [r0, #0x14]
001099ac  ldr        r1, [r1]
001099ae  subs       r0, r1, r0
001099b0  ldr        r1, [pc, #0x68]
001099b2  str        r0, [r1]
001099b4  ldr        r0, [pc, #0x54]
001099b6  ldr        r0, [r0]
001099b8  ldr        r1, [r1]
001099ba  add        r0, r1
001099bc  ldr        r1, [pc, #0x48]
001099be  ldr        r1, [r1, #8]
001099c0  add        r0, r1
001099c2  ldr        r1, [pc, #0x5c]
001099c4  str        r0, [r1]
001099c6  ldr        r0, [pc, #0x5c]
001099c8  ldrb       r0, [r0]
001099ca  cmp        r0, #1
001099cc  bne        #0x1099de
001099ce  ldr        r1, [pc, #0x38]
001099d0  ldr        r1, [r1, #0xc]
001099d2  lsrs       r0, r1, #1
001099d4  bl         #0x10b25e
001099d8  ldr        r1, [pc, #0x4c]
001099da  str        r0, [r1]
001099dc  b          #0x1099f2
001099de  ldr        r0, [pc, #0x44]
001099e0  ldrb       r0, [r0]
001099e2  cmp        r0, #2
001099e4  bne        #0x1099f2
001099e6  ldr        r1, [pc, #0x20]
001099e8  ldr        r0, [r1, #0xc]
001099ea  bl         #0x10b25e
001099ee  ldr        r1, [pc, #0x38]
001099f0  str        r0, [r1]
001099f2  ldr        r0, [pc, #0x28]
001099f4  ldr        r0, [r0]
001099f6  bl         #0x10a050
001099fa  ldr        r0, [pc, #0x20]
001099fc  ldr        r0, [r0]
001099fe  subs       r0, #0x28
00109a00  ldr        r1, [pc, #0x18]
00109a02  str        r0, [r1]
00109a04  pop        {r4, pc}
00109a06  movs       r0, r0
00109a08  blo        #0x109ae4
00109a0a  movs       r0, r2
00109a0c  ldm        r3, {r2, r3, r4, r7}
00109a0e  movs       r0, r2
00109a10  ldm        r3!, {r2, r5, r7}
00109a12  movs       r0, r2
00109a14  ldm        r3, {r3, r4, r7}
00109a16  movs       r0, r2
00109a18  ldm        r3!, {r2, r4, r7}
00109a1a  movs       r0, r2
00109a1c  ldm        r3!, {r4, r7}
00109a1e  movs       r0, r2
00109a20  ldm        r3!, {r5, r7}
00109a22  movs       r0, r2
00109a24  ldm        r3, {r0, r2, r3, r4, r5, r7}
00109a26  movs       r0, r2
00109a28  ldm        r4!, {r2, r3, r7}
00109a2a  movs       r0, r2
00109a2c  push       {r2, r3, r4, lr}
00109a2e  mov        r4, r0
00109a30  movs       r0, #0
00109a32  strh       r0, [r4]
00109a34  movs       r3, #0x19
00109a36  movs       r2, #0
00109a38  mov        r1, r4
00109a3a  movs       r0, #3
00109a3c  bl         #0x10b608
00109a40  cbnz       r0, #0x109a4e
00109a42  ldrh       r0, [r4]
00109a44  str        r0, [sp]
00109a46  mov        r0, sp
00109a48  bl         #0x10caac
00109a4c  pop        {r2, r3, r4, pc}
00109a4e  movs       r0, #0
00109a50  b          #0x109a4c
00109a52  movs       r0, r0
00109a54  push       {r4, r5, r6, lr}
00109a56  movs       r6, #0
00109a58  b          #0x109af0
00109a5a  ldr        r0, [pc, #0xa0]
00109a5c  ldr        r0, [r0]
00109a5e  add.w      r4, r0, r6, lsl #4
00109a62  ldrb       r0, [r4, #1]
00109a64  cmp        r0, #1
00109a66  beq        #0x109a70
00109a68  ldr        r0, [pc, #0x94]
00109a6a  ldrb       r0, [r0, #8]
00109a6c  cmp        r0, #2
00109a6e  beq        #0x109aec
00109a70  ldrb       r0, [r4, #5]
00109a72  ldr        r1, [pc, #0x90]
00109a74  ldrb       r1, [r1]
00109a76  cmp        r0, r1
00109a78  beq        #0x109a80
00109a7a  ldrb       r0, [r4, #5]
00109a7c  cmp        r0, #0xff
00109a7e  bne        #0x109aec
00109a80  movs       r3, #0x1c
00109a82  movs       r2, #0
00109a84  mov        r1, r2
00109a86  mov        r0, r2
00109a88  bl         #0x10b608
00109a8c  mov        r5, r0
00109a8e  ldr        r0, [r4, #8]
00109a90  cmp        r0, r5
00109a92  bhi        #0x109ad0
00109a94  ldrb       r0, [r4]
00109a96  cbnz       r0, #0x109ad0
00109a98  ldr        r0, [r4, #0xc]
00109a9a  cbz        r0, #0x109ad0
00109a9c  ldrh       r0, [r4, #2]
00109a9e  ldr        r1, [r4, #8]
00109aa0  subs       r1, r5, r1
00109aa2  cmp        r0, r1
00109aa4  bls        #0x109ab0
00109aa6  ldrh       r1, [r4, #2]
00109aa8  ldr        r0, [r4, #8]
00109aaa  add        r0, r1
00109aac  str        r0, [r4, #8]
00109aae  b          #0x109ac2
00109ab0  movs       r3, #0x1c
00109ab2  movs       r2, #0
00109ab4  mov        r1, r2
00109ab6  mov        r0, r2
00109ab8  bl         #0x10b608
00109abc  ldrh       r1, [r4, #2]
00109abe  add        r0, r1
00109ac0  str        r0, [r4, #8]
00109ac2  ldrb       r0, [r4, #4]
00109ac4  cmp        r0, #1
00109ac6  bne        #0x109acc
00109ac8  movs       r0, #2
00109aca  strb       r0, [r4]
00109acc  ldr        r0, [r4, #0xc]
00109ace  blx        r0
00109ad0  ldrh       r1, [r4, #2]
00109ad2  ldr        r0, [r4, #8]
00109ad4  subs       r0, r0, r1
00109ad6  cmp        r0, r5
00109ad8  blo        #0x109aec
00109ada  movs       r3, #0x1c
00109adc  movs       r2, #0
00109ade  mov        r1, r2
00109ae0  mov        r0, r2
00109ae2  bl         #0x10b608
00109ae6  ldrh       r1, [r4, #2]
00109ae8  add        r0, r1
00109aea  str        r0, [r4, #8]
00109aec  adds       r0, r6, #1
00109aee  sxtb       r6, r0
00109af0  ldr        r0, [pc, #0x14]
00109af2  ldrb       r0, [r0]
00109af4  cmp        r6, r0
00109af6  blt        #0x109a5a
00109af8  pop        {r4, r5, r6, pc}
00109afa  movs       r0, r0
00109afc  ldm        r3!, {r2, r5}
00109afe  movs       r0, r2
00109b00  cmp        r7, #0xbc
00109b02  movs       r0, r4
00109b04  ldm        r3, {r0, r3, r5}
00109b06  movs       r0, r2
00109b08  ldm        r3, {r3, r5}
00109b0a  movs       r0, r2
00109b0c  push       {r4, lr}
00109b0e  ldr        r0, [pc, #0x16c]
00109b10  ldr        r0, [r0]
00109b12  bic        r0, r0, #0x1f
00109b16  orr        r0, r0, #0x18
00109b1a  ldr        r1, [pc, #0x160]
00109b1c  str        r0, [r1]
00109b1e  ldr        r0, [pc, #0x160]
00109b20  ldr        r0, [r0, #8]
00109b22  movw       r1, #0x8001
00109b26  orrs       r0, r1
00109b28  ldr        r1, [pc, #0x154]
00109b2a  str        r0, [r1, #8]
00109b2c  movs       r3, #0x14
00109b2e  movs       r2, #0
00109b30  ldr        r1, [pc, #0x150]
00109b32  movs       r0, #0x1c
00109b34  bl         #0x10b608
00109b38  mov.w      r0, #-0x40000000
00109b3c  ldr        r0, [r0]
00109b3e  bic        r0, r0, #0x10000
00109b42  mov.w      r1, #-0x40000000
00109b46  str        r0, [r1]
00109b48  movs       r3, #0x1e
00109b4a  movs       r2, #0
00109b4c  mov        r1, r2
00109b4e  movs       r0, #5
00109b50  bl         #0x10b608
00109b54  mov.w      r0, #-0x40000000
00109b58  ldr        r0, [r0]
00109b5a  orr        r0, r0, #0x10000
00109b5e  mov.w      r1, #-0x40000000
00109b62  str        r0, [r1]
00109b64  movs       r3, #0x1e
00109b66  movs       r2, #0
00109b68  mov        r1, r2
00109b6a  movs       r0, #5
00109b6c  bl         #0x10b608
00109b70  mov.w      r0, #-0x40000000
00109b74  ldr        r0, [r0]
00109b76  bic        r0, r0, #0x8000
00109b7a  mov.w      r1, #-0x40000000
00109b7e  str        r0, [r1]
00109b80  movs       r3, #0x1e
00109b82  movs       r2, #0
00109b84  mov        r1, r2
00109b86  movs       r0, #5
00109b88  bl         #0x10b608
00109b8c  mov.w      r0, #-0x40000000
00109b90  ldr        r0, [r0]
00109b92  orr        r0, r0, #0x8000
00109b96  mov.w      r1, #-0x40000000
00109b9a  str        r0, [r1]
00109b9c  movs       r3, #0x1e
00109b9e  movs       r2, #0
00109ba0  mov        r1, r2
00109ba2  movs       r0, #0xa
00109ba4  bl         #0x10b608
00109ba8  ldr        r0, [pc, #0xdc]
00109baa  ldr        r0, [r0, #4]
00109bac  orr        r0, r0, #0x7f
00109bb0  ldr        r1, [pc, #0xd4]
00109bb2  str        r0, [r1, #4]
00109bb4  movs       r0, #7
00109bb6  ldr        r1, [pc, #0xd4]
00109bb8  str        r0, [r1]
00109bba  ldr        r0, [pc, #0xd4]
00109bbc  ldr.w      r0, [r0, #0x100]
00109bc0  orr        r0, r0, #0x20
00109bc4  ldr        r1, [pc, #0xc8]
00109bc6  str.w      r0, [r1, #0x100]
00109bca  mov        r0, r1
00109bcc  ldr.w      r0, [r0, #0x108]
00109bd0  orr        r0, r0, #1
00109bd4  str.w      r0, [r1, #0x108]
00109bd8  mov        r0, r1
00109bda  ldr.w      r0, [r0, #0x100]
00109bde  orr        r0, r0, #0x10
00109be2  ldr        r1, [pc, #0xa8]
00109be4  subs       r1, #0x24
00109be6  str        r0, [r1]
00109be8  nop        
00109bea  ldr        r0, [pc, #0xa0]
00109bec  subs       r0, #0x24
00109bee  ldr        r0, [r0]
00109bf0  and        r0, r0, #0x10
00109bf4  cmp        r0, #0
00109bf6  bne        #0x109bea
00109bf8  movs       r0, #0x20
00109bfa  ldr        r1, [pc, #0x90]
00109bfc  adds       r1, #0x20
00109bfe  str        r0, [r1]
00109c00  movw       r0, #0x1ff
00109c04  ldr        r1, [pc, #0x88]
00109c06  str.w      r0, [r1, #0x14c]
00109c0a  movs       r0, #0
00109c0c  ldr        r1, [pc, #0x7c]
00109c0e  adds       r1, #0xc
00109c10  str        r0, [r1]
00109c12  movs       r0, #0x3e
00109c14  adds       r1, r1, #4
00109c16  str        r0, [r1]
00109c18  ldr        r0, [pc, #0x78]
00109c1a  adds       r1, r1, #4
00109c1c  str        r0, [r1]
00109c1e  mov.w      r0, #0x7f8
00109c22  adds       r1, r1, #4
00109c24  str        r0, [r1]
00109c26  mov.w      r0, #0x1f001f
00109c2a  ldr        r1, [pc, #0x6c]
00109c2c  str        r0, [r1]
00109c2e  adds       r1, r1, #4
00109c30  str        r0, [r1]
00109c32  movs       r0, #0
00109c34  ldr        r1, [pc, #0x60]
00109c36  adds       r1, #0xc
00109c38  str        r0, [r1]
00109c3a  movs       r0, #1
00109c3c  adds       r1, r1, #4
00109c3e  str        r0, [r1]
00109c40  ldr        r1, [pc, #0x4c]
00109c42  str        r0, [r1, #0x3c]
00109c44  ldr        r0, [pc, #0x44]
00109c46  adds       r0, #0xa4
00109c48  ldr        r0, [r0]
00109c4a  ldr        r1, [pc, #0x50]
00109c4c  ands       r0, r1
00109c4e  ldr        r1, [pc, #0x3c]
00109c50  adds       r1, #0xa4
00109c52  str        r0, [r1]
00109c54  movs       r0, #1
00109c56  ldr        r1, [pc, #0x38]
00109c58  str.w      r0, [r1, #0x330]
00109c5c  mov        r0, r1
00109c5e  ldr.w      r0, [r0, #0x100]
00109c62  orr        r0, r0, #4
00109c66  str.w      r0, [r1, #0x100]
00109c6a  mov        r0, r1
00109c6c  ldr.w      r0, [r0, #0x114]
00109c70  bic        r0, r0, #1
00109c74  ldr        r1, [pc, #0x14]
00109c76  subs       r1, #0x10
00109c78  str        r0, [r1]
00109c7a  pop        {r4, pc}
00109c7c  movs       r0, r0
00109c7e  stm        r0!, {r0}
00109c80  asrs       r0, r0, #0x20
00109c82  .data      ; 00c0
00109c84  adr        r0, #0x264
00109c86  movs       r0, r2
00109c88  movs       r0, r0
00109c8a  stm        r0!, {r2}
00109c8c  lsls       r4, r4, #4
00109c8e  stm        r0!, {r2, r4}
00109c90  movs       r0, r0
00109c92  stm        r0!, {r2, r4}
00109c94  lsls       r7, r7, #3
00109c96  movs       r7, r1
00109c98  lsls       r0, r5, #0xc
00109c9a  stm        r0!, {r2, r4}
00109c9c  .data      ; feff
00109c9e  subs       r7, #0xff
00109ca0  push       {r4, lr}
00109ca2  movs       r0, #0
00109ca4  ldr        r1, [pc, #0x188]
00109ca6  strb       r0, [r1]
00109ca8  movs       r0, #1
00109caa  ldr        r1, [pc, #0x188]
00109cac  strb       r0, [r1]
00109cae  movs       r0, #0
00109cb0  ldr        r1, [pc, #0x184]
00109cb2  strb       r0, [r1]
00109cb4  ldr        r1, [pc, #0x184]
00109cb6  strb       r0, [r1]
00109cb8  ldr        r1, [pc, #0x184]
00109cba  strb       r0, [r1]
00109cbc  ldr        r0, [pc, #0x184]
00109cbe  ldrb       r0, [r0]
00109cc0  cmp        r0, #2
00109cc2  bne        #0x109cf4
00109cc4  lsls       r0, r0, #0x10
00109cc6  ldr        r1, [pc, #0x180]
00109cc8  str        r0, [r1, #4]
00109cca  ldr        r1, [pc, #0x180]
00109ccc  str        r0, [r1, #4]
00109cce  ldr        r1, [pc, #0x180]
00109cd0  str        r0, [r1, #4]
00109cd2  ldr        r1, [pc, #0x180]
00109cd4  str        r0, [r1, #4]
00109cd6  movs       r0, #2
00109cd8  ldr        r1, [pc, #0x17c]
00109cda  strh       r0, [r1, #0xa]
00109cdc  lsls       r0, r0, #0x10
00109cde  str        r0, [r1, #0x10]
00109ce0  movs       r0, #2
00109ce2  ldr        r1, [pc, #0x178]
00109ce4  strh       r0, [r1, #0xa]
00109ce6  lsls       r0, r0, #0x10
00109ce8  str        r0, [r1, #0x10]
00109cea  movs       r0, #2
00109cec  ldr        r1, [pc, #0x170]
00109cee  strh       r0, [r1, #0xa]
00109cf0  lsls       r0, r0, #0x10
00109cf2  str        r0, [r1, #0x10]
00109cf4  movs       r3, #0x12
00109cf6  movs       r2, #0x34
00109cf8  ldr        r1, [pc, #0x168]
00109cfa  ldr        r0, [pc, #0x16c]
00109cfc  bl         #0x10b608
00109d00  ldr        r0, [pc, #0x164]
00109d02  ldr        r0, [r0, #0x18]
00109d04  ldr        r1, [pc, #0x164]
00109d06  cmp        r0, r1
00109d08  bne        #0x109de4
00109d0a  movs       r0, #2
00109d0c  ldr        r1, [pc, #0x124]
00109d0e  strb       r0, [r1]
00109d10  movs       r0, #1
00109d12  ldr        r1, [pc, #0x11c]
00109d14  strb       r0, [r1]
00109d16  ldr        r0, [pc, #0x12c]
00109d18  ldrb       r0, [r0]
00109d1a  cmp        r0, #1
00109d1c  bne        #0x109d3e
00109d1e  ldr        r0, [pc, #0x148]
00109d20  ldr        r0, [r0, #8]
00109d22  ldr        r1, [pc, #0x14c]
00109d24  ldr        r1, [r1]
00109d26  add.w      r0, r1, r0, lsl #1
00109d2a  ldr        r1, [pc, #0x148]
00109d2c  str        r0, [r1]
00109d2e  ldr        r0, [pc, #0x138]
00109d30  ldr        r0, [r0, #0xc]
00109d32  ldr        r1, [r1]
00109d34  add.w      r0, r1, r0, lsl #1
00109d38  ldr        r1, [pc, #0x13c]
00109d3a  str        r0, [r1]
00109d3c  b          #0x109d60
00109d3e  ldr        r0, [pc, #0x104]
00109d40  ldrb       r0, [r0]
00109d42  cmp        r0, #2
00109d44  bne        #0x109d60
00109d46  ldr        r0, [pc, #0x120]
00109d48  ldr        r0, [r0, #8]
00109d4a  ldr        r1, [pc, #0x124]
00109d4c  ldr        r1, [r1]
00109d4e  add        r0, r1
00109d50  ldr        r1, [pc, #0x120]
00109d52  str        r0, [r1]
00109d54  ldr        r0, [pc, #0x110]
00109d56  ldr        r0, [r0, #0xc]
00109d58  ldr        r1, [r1]
00109d5a  add        r0, r1
00109d5c  ldr        r1, [pc, #0x118]
00109d5e  str        r0, [r1]
00109d60  ldr        r0, [pc, #0x104]
00109d62  ldr        r0, [r0, #8]
00109d64  cbz        r0, #0x109d88
00109d66  ldr        r1, [pc, #0x100]
00109d68  ldr        r1, [r1, #8]
00109d6a  subs       r0, r1, #1
00109d6c  bl         #0x10b25e
00109d70  ldr        r1, [pc, #0xd8]
00109d72  str        r0, [r1]
00109d74  ldr        r1, [pc, #0xf0]
00109d76  ldr        r0, [r1, #8]
00109d78  bl         #0x10b25e
00109d7c  ldr        r1, [pc, #0xd8]
00109d7e  str        r0, [r1, #4]
00109d80  mov        r0, r1
00109d82  ldr        r0, [r0, #4]
00109d84  str        r0, [r1, #0xc]
00109d86  b          #0x109d94
00109d88  movs       r0, #0
00109d8a  ldr        r1, [pc, #0xc0]
00109d8c  str        r0, [r1]
00109d8e  ldr        r1, [pc, #0xc8]
00109d90  str        r0, [r1, #4]
00109d92  str        r0, [r1, #0xc]
00109d94  ldr        r0, [pc, #0xd0]
00109d96  ldr        r0, [r0, #0xc]
00109d98  cbz        r0, #0x109dba
00109d9a  ldr        r1, [pc, #0xcc]
00109d9c  ldr        r1, [r1, #0xc]
00109d9e  subs       r0, r1, #1
00109da0  bl         #0x10b25e
00109da4  ldr        r1, [pc, #0xa8]
00109da6  str        r0, [r1]
00109da8  ldr        r1, [pc, #0xbc]
00109daa  ldr        r0, [r1, #0xc]
00109dac  bl         #0x10b25e
00109db0  ldr        r1, [pc, #0xa8]
00109db2  str        r0, [r1, #4]
00109db4  mov        r0, r1
00109db6  ldr        r0, [r0, #4]
00109db8  str        r0, [r1, #0xc]
00109dba  ldr        r0, [pc, #0xac]
00109dbc  ldr        r0, [r0, #0x10]
00109dbe  cmp        r0, #0
00109dc0  beq        #0x109e2c
00109dc2  ldr        r1, [pc, #0xa4]
00109dc4  ldr        r1, [r1, #0x10]
00109dc6  subs       r0, r1, #1
00109dc8  bl         #0x10b25e
00109dcc  ldr        r1, [pc, #0x84]
00109dce  str        r0, [r1]
00109dd0  ldr        r1, [pc, #0x94]
00109dd2  ldr        r0, [r1, #0x10]
00109dd4  bl         #0x10b25e
00109dd8  ldr        r1, [pc, #0x84]
00109dda  str        r0, [r1, #4]
00109ddc  mov        r0, r1
00109dde  ldr        r0, [r0, #4]
00109de0  str        r0, [r1, #0xc]
00109de2  b          #0x109e2c
00109de4  ldr        r1, [pc, #0x70]
00109de6  ldr        r0, [r1, #4]
00109de8  bl         #0x10b25e
00109dec  adds       r0, r0, #1
00109dee  ldr        r1, [pc, #0x78]
00109df0  str        r0, [r1, #8]
00109df2  movs       r0, #0
00109df4  str        r0, [r1, #0xc]
00109df6  str        r0, [r1, #0x10]
00109df8  ldr        r0, [pc, #0x48]
00109dfa  ldrb       r0, [r0]
00109dfc  cmp        r0, #1
00109dfe  bne        #0x109e06
00109e00  lsls       r0, r0, #0xa
00109e02  str        r0, [r1, #0x14]
00109e04  b          #0x109e14
00109e06  ldr        r0, [pc, #0x3c]
00109e08  ldrb       r0, [r0]
00109e0a  cmp        r0, #2
00109e0c  bne        #0x109e14
00109e0e  lsls       r0, r0, #8
00109e10  ldr        r1, [pc, #0x54]
00109e12  str        r0, [r1, #0x14]
00109e14  movs       r4, #0
00109e16  b          #0x109e28
00109e18  movs       r1, #0
00109e1a  ldr        r0, [pc, #0x4c]
00109e1c  adds       r0, #0x1c
00109e1e  strb       r1, [r0, r4]
00109e20  adds       r0, #0xc
00109e22  strb       r1, [r0, r4]
00109e24  adds       r0, r4, #1
00109e26  uxtb       r4, r0
00109e28  cmp        r4, #0xc
00109e2a  blt        #0x109e18
00109e2c  pop        {r4, pc}
00109e2e  movs       r0, r0
00109e30  ldm        r3, {r0, r3, r6, r7}
00109e32  movs       r0, r2
00109e34  ldm        r3, {r1, r3, r6, r7}
00109e36  movs       r0, r2
00109e38  ldm        r3, {r0, r1, r3, r6, r7}
00109e3a  movs       r0, r2
00109e3c  ldm        r3!, {r0, r4, r5, r6, r7}
00109e3e  movs       r0, r2
00109e40  ldm        r3, {r2, r3, r6, r7}
00109e42  movs       r0, r2
00109e44  ldm        r3, {r0, r2, r3, r4, r5, r7}
00109e46  movs       r0, r2
00109e48  ldm        r4!, {r2, r3, r7}
00109e4a  movs       r0, r2
00109e4c  ldm        r4, {r2, r4, r7}
00109e4e  movs       r0, r2
00109e50  ldm        r4, {r2, r3, r4, r7}
00109e52  movs       r0, r2
00109e54  ldm        r4!, {r2, r5, r7}
00109e56  movs       r0, r2
00109e58  ldm        r4, {r2, r3, r4, r5, r7}
00109e5a  movs       r0, r2
00109e5c  ldm        r4, {r4, r6, r7}
00109e5e  movs       r0, r2
00109e60  ldm        r4!, {r2, r5, r6, r7}
00109e62  movs       r0, r2
00109e64  lsls       r0, r0, #8
00109e66  lsls       r4, r4, #2
00109e68  blo        #0x109e9c
00109e6a  movs       r0, r2
00109e6c  ldrsb      r0, [r7, r1]
00109e6e  asrs       r4, r6, #8
00109e70  ldm        r3, {r2, r3, r4, r7}
00109e72  movs       r0, r2
00109e74  ldm        r3, {r3, r5, r7}
00109e76  movs       r0, r2
00109e78  ldm        r3, {r2, r3, r5, r7}
00109e7a  movs       r0, r2
00109e7c  bx         lr
00109e7e  movs       r0, r0
00109e80  movs       r0, #0
00109e82  ldr        r1, [pc, #0x64]
00109e84  strb       r0, [r1]
00109e86  ldr        r0, [pc, #0x64]
00109e88  ldr        r0, [r0]
00109e8a  cmp        r0, #1
00109e8c  bne        #0x109e96
00109e8e  mov        r0, r1
00109e90  ldrb       r0, [r0]
00109e92  adds       r0, r0, #1
00109e94  strb       r0, [r1]
00109e96  ldr        r0, [pc, #0x58]
00109e98  ldrb       r0, [r0]
00109e9a  cbnz       r0, #0x109ed4
00109e9c  ldr        r0, [pc, #0x54]
00109e9e  ldrb       r0, [r0]
00109ea0  cmp        r0, #1
00109ea2  bne        #0x109eb0
00109ea4  ldr        r0, [pc, #0x40]
00109ea6  ldrb       r0, [r0]
00109ea8  adds       r0, r0, #1
00109eaa  ldr        r1, [pc, #0x3c]
00109eac  strb       r0, [r1]
00109eae  b          #0x109ec2
00109eb0  ldr        r0, [pc, #0x44]
00109eb2  ldrb       r0, [r0]
00109eb4  cmp        r0, #1
00109eb6  bne        #0x109ec2
00109eb8  ldr        r0, [pc, #0x2c]
00109eba  ldrb       r0, [r0]
00109ebc  adds       r0, r0, #1
00109ebe  ldr        r1, [pc, #0x28]
00109ec0  strb       r0, [r1]
00109ec2  ldr        r0, [pc, #0x38]
00109ec4  ldrb       r0, [r0]
00109ec6  cmp        r0, #1
00109ec8  bne        #0x109ed4
00109eca  ldr        r0, [pc, #0x1c]
00109ecc  ldrb       r0, [r0]
00109ece  adds       r0, r0, #1
00109ed0  ldr        r1, [pc, #0x14]
00109ed2  strb       r0, [r1]
00109ed4  ldr        r0, [pc, #0x28]
00109ed6  ldrb       r0, [r0]
00109ed8  cbz        r0, #0x109ee4
00109eda  ldr        r0, [pc, #0xc]
00109edc  ldrb       r0, [r0]
00109ede  adds       r0, r0, #1
00109ee0  ldr        r1, [pc, #4]
00109ee2  strb       r0, [r1]
00109ee4  bx         lr
00109ee6  movs       r0, r0
00109ee8  ldm        r3, {r0, r2, r3, r4, r6, r7}
00109eea  movs       r0, r2
00109eec  ldm        r3!, {r2, r4, r7}
00109eee  movs       r0, r2
00109ef0  ldm        r3, {r0, r1, r2, r3, r6, r7}
00109ef2  movs       r0, r2
00109ef4  ldm        r3, {r3, r6, r7}
00109ef6  movs       r0, r2
00109ef8  ldm        r3!, {r2, r6, r7}
00109efa  movs       r0, r2
00109efc  ldm        r3, {r0, r3, r6, r7}
00109efe  movs       r0, r2
00109f00  ldm        r3!, {r1, r6, r7}
00109f02  movs       r0, r2
00109f04  push       {r0, r1, r2, r3, r4, r5, r6, lr}
00109f06  mov        r6, r0
00109f08  adr        r1, #0x80
00109f0a  ldm        r1, {r0, r1}
00109f0c  strd       r0, r1, [sp]
00109f10  movs       r3, #0xd
00109f12  movs       r2, #0
00109f14  mov        r1, r2
00109f16  mov        r0, sp
00109f18  bl         #0x10b608
00109f1c  mov        r5, r0
00109f1e  cbnz       r5, #0x109f26
00109f20  movs       r0, #0
00109f22  add        sp, #0x10
00109f24  pop        {r4, r5, r6, pc}
00109f26  movs       r3, #0x11
00109f28  movs       r2, #6
00109f2a  add        r1, sp, #8
00109f2c  mov        r0, r5
00109f2e  bl         #0x10b608
00109f32  adds       r0, r0, #1
00109f34  cbnz       r0, #0x109f46
00109f36  movs       r3, #0xe
00109f38  movs       r2, #0
00109f3a  mov        r1, r2
00109f3c  mov        r0, r5
00109f3e  bl         #0x10b608
00109f42  movs       r0, #0
00109f44  b          #0x109f22
00109f46  movs       r3, #0xe
00109f48  movs       r2, #0
00109f4a  mov        r1, r2
00109f4c  mov        r0, r5
00109f4e  bl         #0x10b608
00109f52  movs       r4, #0
00109f54  b          #0x109f64
00109f56  add        r0, sp, #8
00109f58  ldrb       r0, [r0, r4]
00109f5a  eor        r0, r0, #0x13
00109f5e  add        r1, sp, #8
00109f60  strb       r0, [r1, r4]
00109f62  adds       r4, r4, #1
00109f64  cmp        r4, #6
00109f66  blo        #0x109f56
00109f68  movs       r3, #2
00109f6a  movs       r2, #4
00109f6c  adr        r1, #0x24
00109f6e  add        r0, sp, #8
00109f70  bl         #0x10b61e
00109f74  cbz        r0, #0x109f7a
00109f76  movs       r0, #0
00109f78  b          #0x109f22
00109f7a  movs       r3, #0
00109f7c  movs       r2, #2
00109f7e  add        r1, sp, #0xc
00109f80  mov        r0, r6
00109f82  bl         #0x10b61e
00109f86  movs       r0, #1
00109f88  b          #0x109f22
00109f8a  movs       r0, r0
00109f8c  ldr        r5, [r6, #0x34]
00109f8e  str        r6, [r5, #0x20]
00109f90  ldr        r1, [r5, #0x64]
00109f92  movs       r0, r0
00109f94  str        r1, [r4, #0x34]
00109f96  strb       r4, [r6, #0xd]
00109f98  movs       r0, r0
00109f9a  movs       r0, r0
00109f9c  push       {r4, r5, r6, lr}
00109f9e  mov        r5, r0
00109fa0  ldr        r0, [pc, #0x80]
00109fa2  ldrb       r0, [r0]
00109fa4  cmp        r0, #0
00109fa6  beq        #0x10a01e
00109fa8  ldr        r0, [pc, #0x7c]
00109faa  ldrb       r0, [r0, r5]
00109fac  cmp        r0, #0
00109fae  bne        #0x10a01e
00109fb0  cmp        r5, #1
00109fb2  beq        #0x109fc4
00109fb4  movs       r3, #7
00109fb6  movs       r2, #0
00109fb8  mov        r1, r2
00109fba  movs       r0, #1
00109fbc  bl         #0x10b608
00109fc0  cmp        r0, #0
00109fc2  bne        #0x10a01e
00109fc4  movs       r3, #0xa
00109fc6  movs       r2, #0
00109fc8  mov        r1, r2
00109fca  movs       r0, #1
00109fcc  bl         #0x10b608
00109fd0  and        r0, r0, #0xf
00109fd4  cbnz       r0, #0x109ff2
00109fd6  movs       r3, #0xb
00109fd8  movs       r2, #2
00109fda  mov        r1, r5
00109fdc  adr        r0, #0x4c
00109fde  bl         #0x10b61e
00109fe2  movs       r3, #8
00109fe4  adr        r2, #0x4c
00109fe6  mov        r1, r5
00109fe8  movs       r0, #1
00109fea  bl         #0x10b608
00109fee  mov        r4, r0
00109ff0  b          #0x10a00c
00109ff2  movs       r3, #0xb
00109ff4  movs       r2, #2
00109ff6  mov        r1, r5
00109ff8  adr        r0, #0x44
00109ffa  bl         #0x10b61e
00109ffe  movs       r3, #6
0010a000  movs       r2, #0
0010a002  mov        r1, r2
0010a004  mov        r0, r5
0010a006  bl         #0x10b628
0010a00a  mov        r4, r0
0010a00c  movs       r3, #0xb
0010a00e  movs       r2, #2
0010a010  mov        r1, r4
0010a012  adr        r0, #0x34
0010a014  bl         #0x10b61e
0010a018  cbnz       r4, #0x10a01e
0010a01a  movs       r0, #1
0010a01c  pop        {r4, r5, r6, pc}
0010a01e  movs       r0, #0
0010a020  b          #0x10a01c
0010a022  movs       r0, r0
0010a024  ldm        r3, {r3, r6, r7}
0010a026  movs       r0, r2
0010a028  ldm        r5, {r5}
0010a02a  movs       r0, r2
0010a02c  ldr        r1, [r5, #0x64]
0010a02e  strb       r3, [r6, #0x11]
0010a030  ldr        r1, [r4, #0x44]
0010a032  lsls       r4, r5, #1
0010a034  str        r3, [r4, #0x14]
0010a036  str        r2, [r6, #0x44]
0010a038  cmp        r6, #0x73
0010a03a  strb       r4, [r4, #9]
0010a03c  lsls       r6, r6, #1
0010a03e  movs       r0, r0
0010a040  str        r3, [r6, #0x54]
0010a042  str        r4, [r5, #0x54]
0010a044  strb       r3, [r4, #0x11]
0010a046  movs       r0, r0
0010a048  str        r2, [r6, #0x54]
0010a04a  subs       r2, #0x74
0010a04c  movs       r0, r0
0010a04e  movs       r0, r0
0010a050  push       {r4, r5, lr}
0010a052  mov        r4, r0
0010a054  movs       r5, #0
0010a056  ldr        r0, [pc, #0x30]
0010a058  ldrb       r0, [r0]
0010a05a  cmp        r0, #1
0010a05c  bne        #0x10a06a
0010a05e  subs       r1, r4, #1
0010a060  lsrs       r0, r1, #1
0010a062  bl         #0x10b25e
0010a066  mov        r5, r0
0010a068  b          #0x10a07a
0010a06a  ldr        r0, [pc, #0x1c]
0010a06c  ldrb       r0, [r0]
0010a06e  cmp        r0, #2
0010a070  bne        #0x10a07a
0010a072  subs       r0, r4, #1
0010a074  bl         #0x10b25e
0010a078  mov        r5, r0
0010a07a  ldr        r0, [pc, #0x10]
0010a07c  str        r5, [r0]
0010a07e  ldr        r0, [pc, #0x10]
0010a080  str        r5, [r0, #4]
0010a082  str        r5, [r0, #0xc]
0010a084  pop        {r4, r5, pc}
0010a086  movs       r0, r0
0010a088  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010a08a  movs       r0, r2
0010a08c  ldm        r4, {r2, r4, r7}
0010a08e  movs       r0, r2
0010a090  ldm        r4, {r2, r3, r4, r5, r7}
0010a092  movs       r0, r2
0010a094  bx         lr
0010a096  movs       r0, r0
0010a098  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0010a09c  bl         #0x10b24c
0010a0a0  mov        sb, r0
0010a0a2  ldr        r0, [pc, #0xf0]
0010a0a4  ldr        r6, [r0]
0010a0a6  ldr        r0, [pc, #0xf0]
0010a0a8  ldr.w      r7, [r0, #0x130]
0010a0ac  bic.w      r8, r6, r7
0010a0b0  and        r0, r8, #4
0010a0b4  cmp        r0, #0
0010a0b6  beq        #0x10a148
0010a0b8  ldr        r0, [pc, #0xd8]
0010a0ba  adds       r0, #0xc
0010a0bc  ldr        r6, [r0]
0010a0be  ldr        r0, [pc, #0xd8]
0010a0c0  ldr.w      r7, [r0, #0x13c]
0010a0c4  bic.w      r4, r6, r7
0010a0c8  and        r0, r4, #1
0010a0cc  cbz        r0, #0x10a110
0010a0ce  movs       r0, #0
0010a0d0  ldr        r1, [pc, #0xc8]
0010a0d2  str        r0, [r1]
0010a0d4  mov.w      r0, #0x10001
0010a0d8  ldr        r1, [pc, #0xbc]
0010a0da  str.w      r0, [r1, #0x328]
0010a0de  movs       r5, #0
0010a0e0  b          #0x10a0fc
0010a0e2  movs       r0, #0
0010a0e4  ldr        r2, [pc, #0xb0]
0010a0e6  add.w      r1, r2, r5, lsl #3
0010a0ea  str.w      r0, [r1, #0x308]
0010a0ee  mov.w      r0, #0x20002
0010a0f2  lsls       r0, r5
0010a0f4  ldr        r1, [pc, #0xa4]
0010a0f6  adds       r1, #0x28
0010a0f8  str        r0, [r1]
0010a0fa  adds       r5, r5, #1
0010a0fc  cmp        r5, #4
0010a0fe  blo        #0x10a0e2
0010a100  movs       r3, #0xb
0010a102  movs       r2, #0
0010a104  mov        r1, r2
0010a106  adr        r0, #0x98
0010a108  bl         #0x10b61e
0010a10c  bl         #0x10b680
0010a110  and        r0, r4, #2
0010a114  cbz        r0, #0x10a12e
0010a116  movs       r0, #2
0010a118  ldr        r1, [pc, #0x78]
0010a11a  adds       r1, #0xc
0010a11c  str        r0, [r1]
0010a11e  movs       r3, #0xb
0010a120  movs       r2, #0
0010a122  mov        r1, r2
0010a124  adr        r0, #0x80
0010a126  bl         #0x10b61e
0010a12a  bl         #0x10b634
0010a12e  and        r0, r4, #4
0010a132  cbz        r0, #0x10a148
0010a134  movs       r0, #4
0010a136  ldr        r1, [pc, #0x5c]
0010a138  adds       r1, #0xc
0010a13a  str        r0, [r1]
0010a13c  movs       r3, #0xb
0010a13e  movs       r2, #0
0010a140  mov        r1, r2
0010a142  adr        r0, #0x70
0010a144  bl         #0x10b61e
0010a148  and        r0, r8, #1
0010a14c  cbz        r0, #0x10a168
0010a14e  ldr        r0, [pc, #0x44]
0010a150  adds       r0, r0, #4
0010a152  ldr        r6, [r0]
0010a154  ldr        r0, [pc, #0x40]
0010a156  ldr.w      r7, [r0, #0x134]
0010a15a  bic.w      r4, r6, r7
0010a15e  and        r0, r4, #1
0010a162  cbz        r0, #0x10a168
0010a164  bl         #0x10a4d4
0010a168  and        r0, r8, #2
0010a16c  cbz        r0, #0x10a188
0010a16e  ldr        r0, [pc, #0x24]
0010a170  adds       r0, #8
0010a172  ldr        r6, [r0]
0010a174  ldr        r0, [pc, #0x20]
0010a176  ldr.w      r7, [r0, #0x138]
0010a17a  bic.w      r4, r6, r7
0010a17e  and        r0, r4, #0x20
0010a182  cbz        r0, #0x10a188
0010a184  bl         #0x10a1bc
0010a188  mov        r0, sb
0010a18a  bl         #0x10b258
0010a18e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0010a192  movs       r0, r0
0010a194  lsls       r0, r0, #5
0010a196  stm        r0!, {r2, r4}
0010a198  movs       r0, r0
0010a19a  stm        r0!, {r2, r4}
0010a19c  lsls       r0, r0, #0xc
0010a19e  stm        r0!, {r2, r4}
0010a1a0  str        r2, [r6, #0x54]
0010a1a2  str        r3, [r6, #0x54]
0010a1a4  lsrs       r4, r6, #9
0010a1a6  movs       r0, r0
0010a1a8  strb       r3, [r6, #0x15]
0010a1aa  strb       r3, [r6, #1]
0010a1ac  ldr        r5, [r4, #0x64]
0010a1ae  lsrs       r4, r4, #9
0010a1b0  movs       r0, r0
0010a1b2  movs       r0, r0
0010a1b4  str        r2, [r6, #0x54]
0010a1b6  strb       r3, [r6, #0x15]
0010a1b8  str        r5, [r5, #0x54]
0010a1ba  movs       r2, r1
0010a1bc  push       {r4, r5, r6, lr}
0010a1be  ldr        r0, [pc, #0x2b0]
0010a1c0  ldr        r0, [r0]
0010a1c2  uxtb       r6, r0
0010a1c4  cmp        r6, #0x1f
0010a1c6  beq        #0x10a1da
0010a1c8  movs       r3, #0xb
0010a1ca  movs       r2, #2
0010a1cc  mov        r1, r6
0010a1ce  adr        r0, #0x2a4
0010a1d0  bl         #0x10b61e
0010a1d4  bl         #0x10b20c
0010a1d8  pop        {r4, r5, r6, pc}
0010a1da  movs       r3, #0
0010a1dc  movs       r2, #0x1f
0010a1de  movs       r1, #2
0010a1e0  ldr        r0, [pc, #0x29c]
0010a1e2  bl         #0x10afa8
0010a1e6  cbz        r0, #0x10a1fa
0010a1e8  movs       r3, #0xb
0010a1ea  movs       r2, #0
0010a1ec  mov        r1, r2
0010a1ee  adr        r0, #0x294
0010a1f0  bl         #0x10b61e
0010a1f4  bl         #0x10b20c
0010a1f8  b          #0x10a1d8
0010a1fa  ldr        r0, [pc, #0x290]
0010a1fc  ldrb       r0, [r0]
0010a1fe  cmp        r0, #2
0010a200  beq        #0x10a20c
0010a202  ldr        r0, [pc, #0x288]
0010a204  ldrb       r0, [r0]
0010a206  adds       r0, r0, #1
0010a208  ldr        r1, [pc, #0x280]
0010a20a  strb       r0, [r1]
0010a20c  ldr        r0, [pc, #0x270]
0010a20e  ldr        r0, [r0]
0010a210  ldr        r1, [pc, #0x27c]
0010a212  cmp        r0, r1
0010a214  bne        #0x10a314
0010a216  ldr        r0, [pc, #0x268]
0010a218  ldr        r0, [r0, #4]
0010a21a  ldr        r1, [pc, #0x278]
0010a21c  str        r0, [r1, #4]
0010a21e  ldr        r0, [pc, #0x278]
0010a220  ldr        r0, [r0]
0010a222  cbnz       r0, #0x10a22e
0010a224  ldr        r0, [pc, #0x258]
0010a226  ldrb       r0, [r0, #0xd]
0010a228  adds       r0, r0, #1
0010a22a  ldr        r1, [pc, #0x254]
0010a22c  strb       r0, [r1, #0xd]
0010a22e  ldr        r0, [pc, #0x26c]
0010a230  ldrb       r0, [r0]
0010a232  cmp        r0, #2
0010a234  bne        #0x10a240
0010a236  ldr        r0, [pc, #0x248]
0010a238  ldrb       r0, [r0, #0xd]
0010a23a  adds       r0, r0, #1
0010a23c  ldr        r1, [pc, #0x240]
0010a23e  strb       r0, [r1, #0xd]
0010a240  ldr        r0, [pc, #0x258]
0010a242  ldrb       r0, [r0]
0010a244  cmp        r0, #3
0010a246  bne        #0x10a252
0010a248  ldr        r0, [pc, #0x234]
0010a24a  ldrb       r0, [r0, #0xd]
0010a24c  adds       r0, r0, #2
0010a24e  ldr        r1, [pc, #0x230]
0010a250  strb       r0, [r1, #0xd]
0010a252  ldr        r0, [pc, #0x22c]
0010a254  ldrb       r0, [r0, #0xd]
0010a256  cmp        r0, #2
0010a258  bne        #0x10a260
0010a25a  ldr        r0, [pc, #0x244]
0010a25c  ldrb       r0, [r0]
0010a25e  cbz        r0, #0x10a268
0010a260  ldr        r0, [pc, #0x21c]
0010a262  ldrb       r0, [r0, #0xd]
0010a264  cmp        r0, #3
0010a266  blt        #0x10a2e2
0010a268  ldr        r1, [pc, #0x214]
0010a26a  ldrb       r0, [r1, #0xd]
0010a26c  bl         #0x10b820
0010a270  ldr        r1, [pc, #0x230]
0010a272  strb       r0, [r1]
0010a274  ldr        r0, [pc, #0x230]
0010a276  ldrb       r1, [r1]
0010a278  ldrb       r0, [r0, r1]
0010a27a  cbz        r0, #0x10a2e0
0010a27c  movs       r3, #6
0010a27e  movs       r2, #0
0010a280  mov        r1, r2
0010a282  ldr        r0, [pc, #0x220]
0010a284  ldrb       r0, [r0]
0010a286  bl         #0x10b628
0010a28a  movs       r3, #3
0010a28c  movs       r2, #0
0010a28e  mov        r1, r2
0010a290  mov        r0, r2
0010a292  bl         #0x10b628
0010a296  mov        r5, r0
0010a298  ldr        r0, [pc, #0x208]
0010a29a  ldrb       r0, [r0]
0010a29c  cbnz       r0, #0x10a2bc
0010a29e  mov        r0, r5
0010a2a0  bl         #0x10b25e
0010a2a4  mov        r4, r0
0010a2a6  ldr        r0, [pc, #0x204]
0010a2a8  str        r4, [r0, #4]
0010a2aa  str        r4, [r0, #0xc]
0010a2ac  subs       r5, r5, #1
0010a2ae  mov        r0, r5
0010a2b0  bl         #0x10b25e
0010a2b4  mov        r4, r0
0010a2b6  ldr        r0, [pc, #0x1f8]
0010a2b8  str        r4, [r0]
0010a2ba  b          #0x10a2e0
0010a2bc  ldr        r0, [pc, #0x1e4]
0010a2be  ldrb       r0, [r0]
0010a2c0  cmp        r0, #1
0010a2c2  bne        #0x10a2e0
0010a2c4  mov        r0, r5
0010a2c6  bl         #0x10b25e
0010a2ca  mov        r4, r0
0010a2cc  ldr        r0, [pc, #0x1e4]
0010a2ce  str        r4, [r0, #4]
0010a2d0  str        r4, [r0, #0xc]
0010a2d2  subs       r5, r5, #1
0010a2d4  mov        r0, r5
0010a2d6  bl         #0x10b25e
0010a2da  mov        r4, r0
0010a2dc  ldr        r0, [pc, #0x1d8]
0010a2de  str        r4, [r0]
0010a2e0  nop        
0010a2e2  ldr        r0, [pc, #0x19c]
0010a2e4  ldrb       r0, [r0, #0xf]
0010a2e6  cbnz       r0, #0x10a2ee
0010a2e8  bl         #0x10be60
0010a2ec  b          #0x10a1d8
0010a2ee  movs       r0, #1
0010a2f0  ldr        r1, [pc, #0x1c8]
0010a2f2  strb       r0, [r1]
0010a2f4  movs       r0, #0
0010a2f6  ldr        r1, [pc, #0x1c8]
0010a2f8  strb       r0, [r1]
0010a2fa  ldr        r0, [pc, #0x184]
0010a2fc  ldrb       r0, [r0, #0xf]
0010a2fe  cmp        r0, #0x2a
0010a300  beq        #0x10a396
0010a302  bgt        #0x10a34e
0010a304  cmp        r0, #0x1a
0010a306  beq        #0x10a3b6
0010a308  bgt        #0x10a330
0010a30a  cmp        r0, #0x10
0010a30c  beq        #0x10a3f2
0010a30e  bgt        #0x10a322
0010a310  cmp        r0, #3
0010a312  b          #0x10a316
0010a314  b          #0x10a462
0010a316  beq        #0x10a3c2
0010a318  cmp        r0, #5
0010a31a  beq        #0x10a40e
0010a31c  cmp        r0, #9
0010a31e  bne        #0x10a3f6
0010a320  b          #0x10a416
0010a322  cmp        r0, #0x12
0010a324  beq        #0x10a3ae
0010a326  cmp        r0, #0x16
0010a328  beq        #0x10a426
0010a32a  cmp        r0, #0x18
0010a32c  bne        #0x10a31e
0010a32e  b          #0x10a42e
0010a330  cmp        r0, #0x23
0010a332  beq        #0x10a3a8
0010a334  bgt        #0x10a344
0010a336  cmp        r0, #0x1b
0010a338  beq        #0x10a3ce
0010a33a  cmp        r0, #0x1e
0010a33c  beq        #0x10a39c
0010a33e  cmp        r0, #0x20
0010a340  bne        #0x10a3f6
0010a342  b          #0x10a438
0010a344  cmp        r0, #0x25
0010a346  beq        #0x10a3a2
0010a348  cmp        r0, #0x28
0010a34a  bne        #0x10a446
0010a34c  b          #0x10a390
0010a34e  cmp        r0, #0xb0
0010a350  beq        #0x10a440
0010a352  bgt        #0x10a372
0010a354  cmp        r0, #0x51
0010a356  beq        #0x10a3e0
0010a358  bgt        #0x10a368
0010a35a  cmp        r0, #0x2f
0010a35c  beq        #0x10a3c8
0010a35e  cmp        r0, #0x43
0010a360  beq        #0x10a3d4
0010a362  cmp        r0, #0x45
0010a364  bne        #0x10a446
0010a366  b          #0x10a3e6
0010a368  cmp        r0, #0x55
0010a36a  beq        #0x10a3bc
0010a36c  cmp        r0, #0x5a
0010a36e  bne        #0x10a446
0010a370  b          #0x10a3b4
0010a372  cmp        r0, #0xcc
0010a374  beq        #0x10a404
0010a376  bgt        #0x10a386
0010a378  cmp        r0, #0xbd
0010a37a  beq        #0x10a3da
0010a37c  cmp        r0, #0xca
0010a37e  beq        #0x10a40c
0010a380  cmp        r0, #0xcb
0010a382  bne        #0x10a446
0010a384  b          #0x10a3fe
0010a386  cmp        r0, #0xce
0010a388  beq        #0x10a3ec
0010a38a  cmp        r0, #0xdd
0010a38c  bne        #0x10a446
0010a38e  b          #0x10a3f8
0010a390  bl         #0x10ae78
0010a394  b          #0x10a460
0010a396  bl         #0x10ac88
0010a39a  b          #0x10a460
0010a39c  bl         #0x10b9c0
0010a3a0  b          #0x10a460
0010a3a2  bl         #0x10b9e8
0010a3a6  b          #0x10a460
0010a3a8  bl         #0x10ba7c
0010a3ac  b          #0x10a460
0010a3ae  bl         #0x10b878
0010a3b2  b          #0x10a460
0010a3b4  nop        
0010a3b6  bl         #0x10b8fc
0010a3ba  b          #0x10a460
0010a3bc  bl         #0x10b8f0
0010a3c0  b          #0x10a460
0010a3c2  bl         #0x10bb30
0010a3c6  b          #0x10a460
0010a3c8  bl         #0x10bf60
0010a3cc  b          #0x10a460
0010a3ce  bl         #0x10be38
0010a3d2  b          #0x10a460
0010a3d4  bl         #0x10baf8
0010a3d8  b          #0x10a460
0010a3da  bl         #0x10b8b8
0010a3de  b          #0x10a460
0010a3e0  bl         #0x10ba44
0010a3e4  b          #0x10a460
0010a3e6  bl         #0x10b9b4
0010a3ea  b          #0x10a460
0010a3ec  bl         #0x10b7f0
0010a3f0  b          #0x10a460
0010a3f2  b          #0x10a41e
0010a3f4  b          #0x10a40e
0010a3f6  b          #0x10a446
0010a3f8  bl         #0x10b73c
0010a3fc  b          #0x10a460
0010a3fe  bl         #0x10b7c4
0010a402  b          #0x10a460
0010a404  bl         #0x10b794
0010a408  b          #0x10a460
0010a40a  b          #0x10a426
0010a40c  b          #0x10a460
0010a40e  movs       r0, #1
0010a410  ldr        r1, [pc, #0xac]
0010a412  strb       r0, [r1]
0010a414  b          #0x10a460
0010a416  movs       r0, #1
0010a418  ldr        r1, [pc, #0xa4]
0010a41a  strb       r0, [r1]
0010a41c  b          #0x10a460
0010a41e  movs       r0, #1
0010a420  ldr        r1, [pc, #0x9c]
0010a422  strb       r0, [r1]
0010a424  b          #0x10a460
0010a426  movs       r0, #1
0010a428  ldr        r1, [pc, #0x94]
0010a42a  strb       r0, [r1]
0010a42c  b          #0x10a460
0010a42e  movs       r0, #1
0010a430  ldr        r1, [pc, #0x8c]
0010a432  strb       r0, [r1]
0010a434  b          #0x10a460
0010a436  b          #0x10a440
0010a438  movs       r0, #1
0010a43a  ldr        r1, [pc, #0x84]
0010a43c  strb       r0, [r1]
0010a43e  b          #0x10a460
0010a440  bl         #0x10bc5c
0010a444  b          #0x10a460
0010a446  movs       r0, #1
0010a448  ldr        r1, [pc, #0x74]
0010a44a  strb       r0, [r1]
0010a44c  bl         #0x10b20c
0010a450  ldr        r0, [pc, #0x2c]
0010a452  ldrb       r1, [r0, #0xf]
0010a454  movs       r3, #0xb
0010a456  movs       r2, #2
0010a458  adr        r0, #0x68
0010a45a  bl         #0x10b61e
0010a45e  nop        
0010a460  b          #0x10a46c
0010a462  movs       r0, #1
0010a464  ldr        r1, [pc, #0x58]
0010a466  strb       r0, [r1]
0010a468  bl         #0x10b20c
0010a46c  nop        
0010a46e  b          #0x10a1d8
0010a470  lsls       r0, r7, #6
0010a472  stm        r0!, {r2, r4}
0010a474  str        r3, [r4, #0x24]
0010a476  movs       r0, #0x77
0010a478  str        r4, [r5, #0x54]
0010a47a  movs       r0, #0x6e
0010a47c  strb       r5, [r4, #9]
0010a47e  lsls       r2, r6, #1
0010a480  blo        #0x10a51c
0010a482  movs       r0, r2
0010a484  str        r3, [r4, #0x24]
0010a486  movs       r0, #0x77
0010a488  strb       r5, [r4, #9]
0010a48a  lsls       r2, r6, #1
0010a48c  ldm        r3, {r0, r1, r3, r5, r6, r7}
0010a48e  movs       r0, r2
0010a490  strh       r5, [r2, r5]
0010a492  muls       r2, r0, r2
0010a494  ldm        r4!, {r2}
0010a496  movs       r0, r2
0010a498  ldm        r3!, {r2, r4, r7}
0010a49a  movs       r0, r2
0010a49c  ldm        r3, {r0, r1, r2, r3, r6, r7}
0010a49e  movs       r0, r2
0010a4a0  ldm        r3, {r0, r3, r6, r7}
0010a4a2  movs       r0, r2
0010a4a4  ldm        r3!, {r0, r1, r6, r7}
0010a4a6  movs       r0, r2
0010a4a8  ldm        r3!, {r2, r6, r7}
0010a4aa  movs       r0, r2
0010a4ac  ldm        r4, {r3, r4, r5, r6, r7}
0010a4ae  movs       r0, r2
0010a4b0  ldm        r4!, {r2, r3, r5, r7}
0010a4b2  movs       r0, r2
0010a4b4  ldm        r5!, {r2, r3}
0010a4b6  movs       r0, r2
0010a4b8  ldm        r4, {r2, r4, r5, r7}
0010a4ba  movs       r0, r2
0010a4bc  ldm        r3, {r2, r3, r5, r6, r7}
0010a4be  movs       r0, r2
0010a4c0  ldm        r3, {r0, r2, r3, r5, r6, r7}
0010a4c2  movs       r0, r2
0010a4c4  ldr        r6, [r1, #0x74]
0010a4c6  strh       r4, [r6, r5]
0010a4c8  strb       r5, [r6, #1]
0010a4ca  ldr        r0, [r6, #0x74]
0010a4cc  strb       r2, [r6, #0x11]
0010a4ce  ldr        r3, [r0, #0x54]
0010a4d0  lsls       r4, r4, #1
0010a4d2  movs       r0, r0
0010a4d4  push       {r4, lr}
0010a4d6  movs       r3, #0
0010a4d8  movs       r2, #8
0010a4da  mov        r1, r3
0010a4dc  ldr        r0, [pc, #0x36c]
0010a4de  bl         #0x10b344
0010a4e2  ldr        r0, [pc, #0x368]
0010a4e4  ldrb       r0, [r0]
0010a4e6  cmp        r0, #0x80
0010a4e8  beq        #0x10a5ce
0010a4ea  bgt        #0x10a4fc
0010a4ec  cbz        r0, #0x10a50a
0010a4ee  cmp        r0, #1
0010a4f0  beq        #0x10a5b4
0010a4f2  cmp        r0, #2
0010a4f4  beq        #0x10a5e0
0010a4f6  cmp        r0, #0x21
0010a4f8  bne        #0x10a5d2
0010a4fa  b          #0x10a82a
0010a4fc  cmp        r0, #0x81
0010a4fe  beq        #0x10a5d4
0010a500  cmp        r0, #0x82
0010a502  beq        #0x10a5d6
0010a504  cmp        r0, #0xa1
0010a506  bne        #0x10a4f8
0010a508  b          #0x10a832
0010a50a  ldr        r0, [pc, #0x340]
0010a50c  ldrb       r0, [r0, #1]
0010a50e  cmp        r0, #5
0010a510  bne        #0x10a520
0010a512  ldr        r0, [pc, #0x338]
0010a514  ldrh       r0, [r0, #2]
0010a516  ldr        r1, [pc, #0x338]
0010a518  str        r0, [r1]
0010a51a  bl         #0x10ac84
0010a51e  b          #0x10a5b2
0010a520  ldr        r0, [pc, #0x328]
0010a522  ldrb       r0, [r0, #1]
0010a524  cmp        r0, #9
0010a526  bne        #0x10a578
0010a528  ldr        r0, [pc, #0x328]
0010a52a  ldrb       r0, [r0]
0010a52c  adds       r0, r0, #1
0010a52e  ldr        r1, [pc, #0x324]
0010a530  strb       r0, [r1]
0010a532  ldr        r0, [pc, #0x31c]
0010a534  subs       r0, r0, #4
0010a536  ldr        r0, [r0]
0010a538  and        r0, r0, #0x40
0010a53c  cbnz       r0, #0x10a54c
0010a53e  movs       r3, #0xb
0010a540  movs       r2, #0
0010a542  mov        r1, r2
0010a544  adr        r0, #0x310
0010a546  bl         #0x10b61e
0010a54a  b          #0x10a558
0010a54c  movs       r3, #0xb
0010a54e  movs       r2, #0
0010a550  mov        r1, r2
0010a552  adr        r0, #0x310
0010a554  bl         #0x10b61e
0010a558  ldr        r0, [pc, #0x2f0]
0010a55a  ldrh       r0, [r0, #2]
0010a55c  cmp        r0, #2
0010a55e  ble        #0x10a566
0010a560  movs       r0, #0
0010a562  bl         #0x10ac24
0010a566  ldr        r0, [pc, #0x2e4]
0010a568  ldrb       r0, [r0, #2]
0010a56a  ldr        r1, [pc, #0x304]
0010a56c  strb       r0, [r1]
0010a56e  bl         #0x10bba4
0010a572  bl         #0x10ac84
0010a576  b          #0x10a5b2
0010a578  ldr        r0, [pc, #0x2d0]
0010a57a  ldrb       r0, [r0, #1]
0010a57c  cmp        r0, #3
0010a57e  bne        #0x10a5ac
0010a580  ldr        r0, [pc, #0x2c8]
0010a582  ldrh       r0, [r0, #2]
0010a584  cmp        r0, #2
0010a586  bne        #0x10a5a4
0010a588  bl         #0x10ac84
0010a58c  ldr        r0, [pc, #0x2c0]
0010a58e  adds       r0, #0x10
0010a590  ldr        r0, [r0]
0010a592  orr        r0, r0, #0x10
0010a596  ldr        r1, [pc, #0x2dc]
0010a598  str.w      r0, [r1, #0x114]
0010a59c  movs       r0, #1
0010a59e  ldr        r1, [pc, #0x2d8]
0010a5a0  strb       r0, [r1]
0010a5a2  b          #0x10a5b2
0010a5a4  movs       r0, #0
0010a5a6  bl         #0x10ac24
0010a5aa  b          #0x10a5b2
0010a5ac  movs       r0, #0
0010a5ae  bl         #0x10ac24
0010a5b2  b          #0x10a842
0010a5b4  ldr        r0, [pc, #0x294]
0010a5b6  ldrb       r0, [r0, #1]
0010a5b8  cmp        r0, #3
0010a5ba  bne        #0x10a5d8
0010a5bc  ldr        r0, [pc, #0x28c]
0010a5be  ldrh       r0, [r0, #2]
0010a5c0  cbnz       r0, #0x10a5d8
0010a5c2  ldr        r0, [pc, #0x288]
0010a5c4  ldrh       r0, [r0, #4]
0010a5c6  cbnz       r0, #0x10a5d8
0010a5c8  bl         #0x10ac84
0010a5cc  b          #0x10a5de
0010a5ce  b          #0x10a690
0010a5d0  b          #0x10a5e0
0010a5d2  b          #0x10a83a
0010a5d4  b          #0x10a7a0
0010a5d6  b          #0x10a7e4
0010a5d8  movs       r0, #0
0010a5da  bl         #0x10ac24
0010a5de  b          #0x10a842
0010a5e0  movs       r3, #0xb
0010a5e2  movs       r2, #0
0010a5e4  mov        r1, r2
0010a5e6  adr        r0, #0x294
0010a5e8  bl         #0x10b61e
0010a5ec  ldr        r0, [pc, #0x25c]
0010a5ee  ldrb       r0, [r0, #1]
0010a5f0  cmp        r0, #3
0010a5f2  bne        #0x10a612
0010a5f4  ldr        r0, [pc, #0x254]
0010a5f6  ldrh       r0, [r0, #2]
0010a5f8  cbnz       r0, #0x10a612
0010a5fa  ldr        r0, [pc, #0x250]
0010a5fc  ldrh       r0, [r0, #4]
0010a5fe  cmp        r0, #0x81
0010a600  bne        #0x10a612
0010a602  movs       r0, #1
0010a604  ldr        r1, [pc, #0x27c]
0010a606  strh       r0, [r1]
0010a608  bl         #0x10ac24
0010a60c  bl         #0x10ac84
0010a610  b          #0x10a638
0010a612  ldr        r0, [pc, #0x238]
0010a614  ldrb       r0, [r0, #1]
0010a616  cmp        r0, #3
0010a618  bne        #0x10a638
0010a61a  ldr        r0, [pc, #0x230]
0010a61c  ldrh       r0, [r0, #2]
0010a61e  cbnz       r0, #0x10a638
0010a620  ldr        r0, [pc, #0x228]
0010a622  ldrh       r0, [r0, #4]
0010a624  cmp        r0, #2
0010a626  bne        #0x10a638
0010a628  movs       r0, #1
0010a62a  ldr        r1, [pc, #0x25c]
0010a62c  strh       r0, [r1]
0010a62e  movs       r0, #4
0010a630  bl         #0x10ac24
0010a634  bl         #0x10ac84
0010a638  ldr        r0, [pc, #0x210]
0010a63a  ldrb       r0, [r0, #1]
0010a63c  cmp        r0, #1
0010a63e  bne        #0x10a660
0010a640  ldr        r0, [pc, #0x208]
0010a642  ldrh       r0, [r0, #2]
0010a644  cbnz       r0, #0x10a660
0010a646  ldr        r0, [pc, #0x204]
0010a648  ldrh       r0, [r0, #4]
0010a64a  cmp        r0, #0x81
0010a64c  bne        #0x10a660
0010a64e  movs       r0, #0
0010a650  ldr        r1, [pc, #0x230]
0010a652  strh       r0, [r1]
0010a654  movs       r0, #1
0010a656  bl         #0x10abc4
0010a65a  bl         #0x10ac84
0010a65e  b          #0x10a68e
0010a660  ldr        r0, [pc, #0x1e8]
0010a662  ldrb       r0, [r0, #1]
0010a664  cmp        r0, #1
0010a666  bne        #0x10a688
0010a668  ldr        r0, [pc, #0x1e0]
0010a66a  ldrh       r0, [r0, #2]
0010a66c  cbnz       r0, #0x10a688
0010a66e  ldr        r0, [pc, #0x1dc]
0010a670  ldrh       r0, [r0, #4]
0010a672  cmp        r0, #2
0010a674  bne        #0x10a688
0010a676  movs       r0, #0
0010a678  ldr        r1, [pc, #0x20c]
0010a67a  strh       r0, [r1]
0010a67c  movs       r0, #4
0010a67e  bl         #0x10abc4
0010a682  bl         #0x10ac84
0010a686  b          #0x10a68e
0010a688  movs       r0, #0
0010a68a  bl         #0x10ac24
0010a68e  b          #0x10a842
0010a690  bl         #0x10bcc8
0010a694  ldr        r0, [pc, #0x1b4]
0010a696  ldrb       r0, [r0, #1]
0010a698  cmp        r0, #0
0010a69a  beq        #0x10a784
0010a69c  cmp        r0, #6
0010a69e  beq        #0x10a6a6
0010a6a0  cmp        r0, #8
0010a6a2  bne        #0x10a794
0010a6a4  b          #0x10a770
0010a6a6  ldr        r0, [pc, #0x1a4]
0010a6a8  ldrh       r0, [r0, #2]
0010a6aa  asrs       r0, r0, #8
0010a6ac  cmp        r0, #8
0010a6ae  bhs        #0x10a764
0010a6b0  tbb        [pc, r0]
0010a6b4  lsls       r0, r3, #0x11
0010a6b6  adds       r4, r1, r0
0010a6b8  ldr        r0, [r3, r1]
0010a6ba  ldr        r4, [pc, #0x110]
0010a6bc  ldr        r0, [pc, #0x18c]
0010a6be  ldrb       r2, [r0, #6]
0010a6c0  ldr        r0, [pc, #0x1c8]
0010a6c2  ldrb       r1, [r0]
0010a6c4  movs       r3, #1
0010a6c6  bl         #0x10b344
0010a6ca  b          #0x10a76c
0010a6cc  movs       r1, #0
0010a6ce  ldr        r0, [pc, #0x1c0]
0010a6d0  bl         #0x10ab20
0010a6d4  ldr        r0, [pc, #0x174]
0010a6d6  ldrb       r2, [r0, #6]
0010a6d8  movs       r3, #1
0010a6da  movs       r1, #0x20
0010a6dc  ldr        r0, [pc, #0x1b0]
0010a6de  bl         #0x10b344
0010a6e2  b          #0x10a76c
0010a6e4  ldr        r0, [pc, #0x164]
0010a6e6  ldrb       r4, [r0, #2]
0010a6e8  cbnz       r4, #0x10a6f8
0010a6ea  ldrb       r2, [r0, #6]
0010a6ec  ldr        r0, [pc, #0x1a4]
0010a6ee  ldrb       r1, [r0]
0010a6f0  movs       r3, #1
0010a6f2  bl         #0x10b344
0010a6f6  b          #0x10a73a
0010a6f8  cmp        r4, #1
0010a6fa  bne        #0x10a70c
0010a6fc  ldr        r0, [pc, #0x14c]
0010a6fe  ldrb       r2, [r0, #6]
0010a700  ldr        r0, [pc, #0x194]
0010a702  ldrb       r1, [r0]
0010a704  movs       r3, #1
0010a706  bl         #0x10b344
0010a70a  b          #0x10a73a
0010a70c  cmp        r4, #2
0010a70e  bne        #0x10a720
0010a710  ldr        r0, [pc, #0x138]
0010a712  ldrb       r2, [r0, #6]
0010a714  ldr        r0, [pc, #0x184]
0010a716  ldrb       r1, [r0]
0010a718  movs       r3, #1
0010a71a  bl         #0x10b344
0010a71e  b          #0x10a73a
0010a720  cmp        r4, #3
0010a722  bne        #0x10a734
0010a724  ldr        r0, [pc, #0x124]
0010a726  ldrb       r2, [r0, #6]
0010a728  ldr        r0, [pc, #0x174]
0010a72a  ldrb       r1, [r0]
0010a72c  movs       r3, #1
0010a72e  bl         #0x10b344
0010a732  b          #0x10a73a
0010a734  movs       r0, #0
0010a736  bl         #0x10ac24
0010a73a  b          #0x10a76c
0010a73c  ldr        r0, [pc, #0x10c]
0010a73e  ldrb       r2, [r0, #6]
0010a740  movs       r3, #1
0010a742  movs       r1, #0xa
0010a744  ldr        r0, [pc, #0x15c]
0010a746  bl         #0x10b344
0010a74a  b          #0x10a76c
0010a74c  movs       r1, #1
0010a74e  ldr        r0, [pc, #0x140]
0010a750  bl         #0x10ab20
0010a754  ldr        r0, [pc, #0xf4]
0010a756  ldrb       r2, [r0, #6]
0010a758  movs       r3, #1
0010a75a  movs       r1, #0x20
0010a75c  ldr        r0, [pc, #0x148]
0010a75e  bl         #0x10b344
0010a762  b          #0x10a76c
0010a764  movs       r0, #0
0010a766  bl         #0x10ac24
0010a76a  nop        
0010a76c  nop        
0010a76e  b          #0x10a79c
0010a770  ldr        r0, [pc, #0xd8]
0010a772  ldrb       r2, [r0, #6]
0010a774  movs       r3, #1
0010a776  mov        r1, r3
0010a778  ldr        r0, [pc, #0xf4]
0010a77a  bl         #0x10b344
0010a77e  b          #0x10a79c
0010a780  b          #0x10a784
0010a782  b          #0x10a794
0010a784  ldr        r0, [pc, #0xc4]
0010a786  ldrb       r2, [r0, #6]
0010a788  movs       r3, #1
0010a78a  movs       r1, #2
0010a78c  ldr        r0, [pc, #0x11c]
0010a78e  bl         #0x10b344
0010a792  b          #0x10a79c
0010a794  movs       r0, #0
0010a796  bl         #0x10ac24
0010a79a  nop        
0010a79c  nop        
0010a79e  b          #0x10a842
0010a7a0  ldr        r0, [pc, #0xa8]
0010a7a2  ldrh       r0, [r0, #4]
0010a7a4  cbnz       r0, #0x10a7dc
0010a7a6  ldr        r0, [pc, #0xa4]
0010a7a8  ldrb       r0, [r0, #1]
0010a7aa  cbnz       r0, #0x10a7bc
0010a7ac  ldr        r0, [pc, #0x9c]
0010a7ae  ldrb       r2, [r0, #6]
0010a7b0  movs       r3, #1
0010a7b2  movs       r1, #2
0010a7b4  ldr        r0, [pc, #0xf8]
0010a7b6  bl         #0x10b344
0010a7ba  b          #0x10a7e2
0010a7bc  ldr        r0, [pc, #0x8c]
0010a7be  ldrb       r0, [r0, #1]
0010a7c0  cmp        r0, #0xa
0010a7c2  bne        #0x10a7d4
0010a7c4  ldr        r0, [pc, #0x84]
0010a7c6  ldrb       r2, [r0, #6]
0010a7c8  movs       r3, #1
0010a7ca  mov        r1, r3
0010a7cc  ldr        r0, [pc, #0xe4]
0010a7ce  bl         #0x10b344
0010a7d2  b          #0x10a7e2
0010a7d4  movs       r0, #0
0010a7d6  bl         #0x10ac24
0010a7da  b          #0x10a7e2
0010a7dc  movs       r0, #0
0010a7de  bl         #0x10ac24
0010a7e2  b          #0x10a842
0010a7e4  ldr        r0, [pc, #0x64]
0010a7e6  ldrb       r0, [r0, #1]
0010a7e8  cbnz       r0, #0x10a822
0010a7ea  ldr        r0, [pc, #0x60]
0010a7ec  ldrh       r0, [r0, #4]
0010a7ee  cmp        r0, #0x81
0010a7f0  bne        #0x10a802
0010a7f2  ldr        r0, [pc, #0x58]
0010a7f4  ldrb       r2, [r0, #6]
0010a7f6  movs       r3, #1
0010a7f8  movs       r1, #2
0010a7fa  ldr        r0, [pc, #0x88]
0010a7fc  bl         #0x10b344
0010a800  b          #0x10a828
0010a802  ldr        r0, [pc, #0x48]
0010a804  ldrh       r0, [r0, #4]
0010a806  cmp        r0, #2
0010a808  bne        #0x10a81a
0010a80a  ldr        r0, [pc, #0x40]
0010a80c  ldrb       r2, [r0, #6]
0010a80e  movs       r3, #1
0010a810  movs       r1, #2
0010a812  ldr        r0, [pc, #0x74]
0010a814  bl         #0x10b344
0010a818  b          #0x10a828
0010a81a  movs       r0, #0
0010a81c  bl         #0x10ac24
0010a820  b          #0x10a828
0010a822  movs       r0, #0
0010a824  bl         #0x10ac24
0010a828  b          #0x10a842
0010a82a  ldr        r0, [pc, #0x20]
0010a82c  bl         #0x10b7f8
0010a830  b          #0x10a842
0010a832  ldr        r0, [pc, #0x18]
0010a834  bl         #0x10b844
0010a838  b          #0x10a842
0010a83a  movs       r0, #0
0010a83c  bl         #0x10ac24
0010a840  nop        
0010a842  nop        
0010a844  bl         #0x10bf6c
0010a848  pop        {r4, pc}
0010a84a  movs       r0, r0
0010a84c  ldm        r7, {r2, r5, r7}
0010a84e  movs       r0, r2
0010a850  lsls       r4, r0, #4
0010a852  stm        r0!, {r2, r4}
0010a854  ldm        r3!, {r1, r2, r4, r6, r7}
0010a856  movs       r0, r2
0010a858  strb       r6, [r4, #0x15]
0010a85a  ldr        r4, [r5, #0x44]
0010a85c  strb       r0, [r4, #0xc]
0010a85e  str        r0, [r6, #0x54]
0010a860  str        r5, [r4, #0x44]
0010a862  movs       r2, r1
0010a864  ldr        r0, [r5, #0x14]
0010a866  ldr        r7, [r4, #4]
0010a868  strb       r0, [r4, #0xc]
0010a86a  str        r0, [r6, #0x54]
0010a86c  str        r5, [r4, #0x44]
0010a86e  movs       r2, r1
0010a870  ldm        r3, {r0, r1, r3, r4, r6, r7}
0010a872  movs       r0, r2
0010a874  movs       r0, r0
0010a876  stm        r0!, {r2, r4}
0010a878  ldm        r3, {r1, r2, r3, r5, r6, r7}
0010a87a  movs       r0, r2
0010a87c  str        r3, [r6, #0x54]
0010a87e  movs       r0, #0x74
0010a880  strb       r5, [r4, #1]
0010a882  movs       r2, r1
0010a884  ldm        r3!, {r1, r5, r6, r7}
0010a886  movs       r0, r2
0010a888  ldm        r3!, {r2, r5, r6, r7}
0010a88a  movs       r0, r2
0010a88c  ldm        r6, {r3, r4, r5, r6}
0010a88e  movs       r0, r2
0010a890  blo        #0x10a79c
0010a892  movs       r0, r2
0010a894  ldm        r6, {r2, r4, r6, r7}
0010a896  movs       r0, r2
0010a898  ldm        r6, {r3, r4, r6, r7}
0010a89a  movs       r0, r2
0010a89c  ldm        r6, {r1, r3, r5, r6, r7}
0010a89e  movs       r0, r2
0010a8a0  ldm        r7!, {r2, r3}
0010a8a2  movs       r0, r2
0010a8a4  ldm        r6!, {r1, r3, r5, r7}
0010a8a6  movs       r0, r2
0010a8a8  ldm        r6!, {r2, r4, r5, r7}
0010a8aa  movs       r0, r2
0010a8ac  ldm        r3, {r1, r2, r3, r4, r6, r7}
0010a8ae  movs       r0, r2
0010a8b0  ldm        r3!, {r5, r6, r7}
0010a8b2  movs       r0, r2
0010a8b4  ldm        r3, {r2, r3, r4, r6, r7}
0010a8b6  movs       r0, r2
0010a8b8  push       {r4, r5, lr}
0010a8ba  mov        r2, r0
0010a8bc  movs       r4, #0
0010a8be  movs       r5, #0
0010a8c0  mov        r3, r2
0010a8c2  and        r0, r3, #3
0010a8c6  cbnz       r0, #0x10a8cc
0010a8c8  ldr        r0, [r3]
0010a8ca  pop        {r4, r5, pc}
0010a8cc  movs       r1, #0
0010a8ce  b          #0x10a8e0
0010a8d0  ldrb       r0, [r3, r1]
0010a8d2  lsls       r0, r5
0010a8d4  orrs       r4, r0
0010a8d6  add.w      r0, r5, #8
0010a8da  uxtb       r5, r0
0010a8dc  adds       r0, r1, #1
0010a8de  uxtb       r1, r0
0010a8e0  cmp        r1, #4
0010a8e2  blt        #0x10a8d0
0010a8e4  mov        r0, r4
0010a8e6  b          #0x10a8ca
0010a8e8  push       {r4, lr}
0010a8ea  ldr        r4, [pc, #0x24]
0010a8ec  b          #0x10a908
0010a8ee  movs       r3, #0xb
0010a8f0  movs       r2, #2
0010a8f2  mov        r1, r4
0010a8f4  adr        r0, #0x1c
0010a8f6  bl         #0x10b61e
0010a8fa  ldr        r1, [r4]
0010a8fc  movs       r3, #0xb
0010a8fe  movs       r2, #2
0010a900  adr        r0, #0x18
0010a902  bl         #0x10b61e
0010a906  adds       r4, r4, #4
0010a908  ldr        r0, [pc, #0x18]
0010a90a  cmp        r4, r0
0010a90c  bls        #0x10a8ee
0010a90e  pop        {r4, pc}
0010a910  movs       r0, r0
0010a912  stm        r0!, {r2, r4}
0010a914  str        r2, [r6, #0x54]
0010a916  subs       r2, #0x67
0010a918  movs       r0, r0
0010a91a  movs       r0, r0
0010a91c  str        r6, [r6, #0x14]
0010a91e  subs       r2, #0x6c
0010a920  movs       r0, r0
0010a922  movs       r0, r0
0010a924  lsls       r4, r7, #0xc
0010a926  stm        r0!, {r2, r4}
0010a928  push       {r4, lr}
0010a92a  mov        r2, r0
0010a92c  movs       r0, #0
0010a92e  b          #0x10a966
0010a930  ldrb       r4, [r2]
0010a932  cmp        r4, #0x61
0010a934  blt        #0x10a944
0010a936  ldrb       r4, [r2]
0010a938  cmp        r4, #0x66
0010a93a  bgt        #0x10a944
0010a93c  ldrb       r4, [r2]
0010a93e  sub.w      r3, r4, #0x57
0010a942  b          #0x10a95e
0010a944  ldrb       r4, [r2]
0010a946  cmp        r4, #0x41
0010a948  blt        #0x10a958
0010a94a  ldrb       r4, [r2]
0010a94c  cmp        r4, #0x46
0010a94e  bgt        #0x10a958
0010a950  ldrb       r4, [r2]
0010a952  sub.w      r3, r4, #0x37
0010a956  b          #0x10a95e
0010a958  ldrb       r4, [r2]
0010a95a  sub.w      r3, r4, #0x30
0010a95e  add.w      r0, r3, r0, lsl #4
0010a962  adds       r2, r2, #1
0010a964  subs       r1, r1, #1
0010a966  cmp        r1, #0
0010a968  bne        #0x10a930
0010a96a  pop        {r4, pc}
0010a96c  push       {r4, lr}
0010a96e  mov        r2, r0
0010a970  subs       r4, r1, #1
0010a972  adds       r3, r4, r2
0010a974  add.w      r4, r2, r4, lsl #1
0010a978  adds       r0, r4, #1
0010a97a  b          #0x10a98e
0010a97c  movs       r4, #0
0010a97e  strb       r4, [r0]
0010a980  subs       r0, r0, #1
0010a982  ldrb       r4, [r3]
0010a984  strb       r4, [r0]
0010a986  subs       r3, r3, #1
0010a988  subs       r0, r0, #1
0010a98a  subs       r4, r1, #1
0010a98c  uxtb       r1, r4
0010a98e  cmp        r1, #0
0010a990  bne        #0x10a97c
0010a992  pop        {r4, pc}
0010a994  push       {r4, lr}
0010a996  mov        r2, r0
0010a998  movs       r0, #0
0010a99a  movs       r3, #0
0010a99c  b          #0x10a9ae
0010a99e  ldrb       r4, [r2]
0010a9a0  cbnz       r4, #0x10a9a4
0010a9a2  b          #0x10a9b2
0010a9a4  adds       r4, r0, #1
0010a9a6  uxtb       r0, r4
0010a9a8  adds       r2, r2, #1
0010a9aa  adds       r4, r3, #1
0010a9ac  uxtb       r3, r4
0010a9ae  cmp        r3, r1
0010a9b0  blt        #0x10a99e
0010a9b2  nop        
0010a9b4  pop        {r4, pc}
0010a9b6  movs       r0, r0
0010a9b8  push       {r4, r5, r6, lr}
0010a9ba  movs       r5, #0
0010a9bc  ldr        r0, [pc, #0x9c]
0010a9be  ldrb       r0, [r0, #0xd]
0010a9c0  cbnz       r0, #0x10a9de
0010a9c2  ldr        r0, [pc, #0x9c]
0010a9c4  ldr        r4, [r0]
0010a9c6  ldr        r0, [pc, #0x9c]
0010a9c8  ldrb       r0, [r0]
0010a9ca  cmp        r0, #0
0010a9cc  bne        #0x10aa48
0010a9ce  movs       r0, #0x80
0010a9d0  ldr        r1, [pc, #0x90]
0010a9d2  strb       r0, [r1]
0010a9d4  movs       r0, #1
0010a9d6  ldr        r1, [pc, #0x90]
0010a9d8  strb       r0, [r1, #0xc]
0010a9da  movs       r5, #3
0010a9dc  b          #0x10aa48
0010a9de  ldr        r0, [pc, #0x7c]
0010a9e0  ldrb       r0, [r0, #0xd]
0010a9e2  cmp        r0, #1
0010a9e4  bne        #0x10a9ec
0010a9e6  ldr        r0, [pc, #0x84]
0010a9e8  ldr        r4, [r0]
0010a9ea  b          #0x10aa48
0010a9ec  ldr        r0, [pc, #0x6c]
0010a9ee  ldrb       r0, [r0, #0xd]
0010a9f0  cmp        r0, #2
0010a9f2  bne        #0x10aa0e
0010a9f4  ldr        r0, [pc, #0x78]
0010a9f6  ldrb       r0, [r0]
0010a9f8  cmp        r0, #1
0010a9fa  bne        #0x10aa0e
0010a9fc  ldr        r0, [pc, #0x74]
0010a9fe  ldrb       r0, [r0]
0010aa00  cbnz       r0, #0x10aa08
0010aa02  ldr        r0, [pc, #0x74]
0010aa04  ldr        r4, [r0]
0010aa06  b          #0x10aa48
0010aa08  ldr        r0, [pc, #0x70]
0010aa0a  ldr        r4, [r0]
0010aa0c  b          #0x10aa48
0010aa0e  ldr        r0, [pc, #0x4c]
0010aa10  ldrb       r0, [r0, #0xd]
0010aa12  cmp        r0, #2
0010aa14  bne        #0x10aa1c
0010aa16  ldr        r0, [pc, #0x58]
0010aa18  ldrb       r0, [r0]
0010aa1a  cbz        r0, #0x10aa24
0010aa1c  ldr        r0, [pc, #0x3c]
0010aa1e  ldrb       r0, [r0, #0xd]
0010aa20  cmp        r0, #3
0010aa22  blt        #0x10aa48
0010aa24  ldr        r0, [pc, #0x58]
0010aa26  ldrb       r0, [r0]
0010aa28  cbnz       r0, #0x10aa30
0010aa2a  ldr        r0, [pc, #0x58]
0010aa2c  ldr        r4, [r0]
0010aa2e  b          #0x10aa34
0010aa30  ldr        r0, [pc, #0x54]
0010aa32  ldr        r4, [r0]
0010aa34  ldr        r0, [pc, #0x54]
0010aa36  ldrb       r0, [r0]
0010aa38  cmp        r0, #0xff
0010aa3a  beq        #0x10aa48
0010aa3c  ldr        r0, [pc, #0x50]
0010aa3e  ldr        r1, [pc, #0x40]
0010aa40  ldrb       r1, [r1]
0010aa42  ldrb       r0, [r0, r1]
0010aa44  cbnz       r0, #0x10aa48
0010aa46  movs       r5, #4
0010aa48  ldr        r0, [pc, #0x10]
0010aa4a  ldr        r1, [r0, #8]
0010aa4c  mov        r0, r4
0010aa4e  bl         #0x10aaac
0010aa52  mov        r0, r5
0010aa54  bl         #0x10aad4
0010aa58  pop        {r4, r5, r6, pc}
0010aa5a  movs       r0, r0
0010aa5c  blo        #0x10aaf8
0010aa5e  movs       r0, r2
0010aa60  ldm        r5!, {r2, r3, r6}
0010aa62  movs       r0, r2
0010aa64  ldm        r3!, {r1, r4, r5, r6, r7}
0010aa66  movs       r0, r2
0010aa68  ldm        r4!, {r2}
0010aa6a  movs       r0, r2
0010aa6c  ldm        r5, {r3, r4, r5}
0010aa6e  movs       r0, r2
0010aa70  ldm        r3, {r0, r3, r6, r7}
0010aa72  movs       r0, r2
0010aa74  ldm        r3, {r0, r1, r3, r6, r7}
0010aa76  movs       r0, r2
0010aa78  ldm        r5!, {r6}
0010aa7a  movs       r0, r2
0010aa7c  ldm        r5, {r2, r3, r4, r5}
0010aa7e  movs       r0, r2
0010aa80  ldm        r3!, {r0, r1, r6, r7}
0010aa82  movs       r0, r2
0010aa84  ldm        r5!, {r2, r6}
0010aa86  movs       r0, r2
0010aa88  ldm        r5!, {r3, r6}
0010aa8a  movs       r0, r2
0010aa8c  ldm        r3, {r0, r1, r2, r3, r5, r6, r7}
0010aa8e  movs       r0, r2
0010aa90  ldm        r3!, {r2, r6, r7}
0010aa92  movs       r0, r2
0010aa94  push       {r4, lr}
0010aa96  movs       r3, #0
0010aa98  b          #0x10aaa4
0010aa9a  ldrb       r4, [r1]
0010aa9c  strb       r4, [r0]
0010aa9e  adds       r0, r0, #1
0010aaa0  adds       r1, r1, #1
0010aaa2  adds       r3, r3, #1
0010aaa4  cmp        r3, r2
0010aaa6  blo        #0x10aa9a
0010aaa8  pop        {r4, pc}
0010aaaa  movs       r0, r0
0010aaac  push       {r4, r5, r6, lr}
0010aaae  mov        r5, r0
0010aab0  mov        r4, r1
0010aab2  movs       r3, #1
0010aab4  mov        r2, r4
0010aab6  movs       r1, #0
0010aab8  mov        r0, r5
0010aaba  bl         #0x10afa8
0010aabe  mov        r6, r0
0010aac0  cbz        r6, #0x10aace
0010aac2  movs       r3, #0xb
0010aac4  movs       r2, #2
0010aac6  movs       r1, #0xd6
0010aac8  ldr        r0, [pc, #4]
0010aaca  bl         #0x10b61e
0010aace  pop        {r4, r5, r6, pc}
0010aad0  ldm        r2, {r2, r3, r4, r6, r7}
0010aad2  movs       r0, r2
0010aad4  push       {r4, r5, r6, lr}
0010aad6  mov        r4, r0
0010aad8  cbz        r4, #0x10aaea
0010aada  ldr        r0, [pc, #0x34]
0010aadc  strb       r4, [r0]
0010aade  movs       r0, #1
0010aae0  ldr        r1, [pc, #0x30]
0010aae2  strb       r0, [r1, #0xc]
0010aae4  ldr        r0, [pc, #0x30]
0010aae6  ldr        r0, [r0, #8]
0010aae8  str        r0, [r1, #8]
0010aaea  movs       r3, #1
0010aaec  movs       r2, #0xd
0010aaee  movs       r1, #0
0010aaf0  ldr        r0, [pc, #0x20]
0010aaf2  bl         #0x10afa8
0010aaf6  mov        r5, r0
0010aaf8  cbz        r5, #0x10ab06
0010aafa  movs       r3, #0xb
0010aafc  movs       r2, #2
0010aafe  movs       r1, #0xef
0010ab00  ldr        r0, [pc, #0x18]
0010ab02  bl         #0x10b61e
0010ab06  movs       r0, #0
0010ab08  ldr        r1, [pc, #8]
0010ab0a  strb       r0, [r1, #0xc]
0010ab0c  str        r0, [r1, #8]
0010ab0e  pop        {r4, r5, r6, pc}
0010ab10  ldm        r3, {r1, r2, r3, r6, r7}
0010ab12  movs       r0, r2
0010ab14  ldm        r4!, {r2}
0010ab16  movs       r0, r2
0010ab18  blo        #0x10abb4
0010ab1a  movs       r0, r2
0010ab1c  ldm        r2, {r0, r2, r4, r5, r6, r7}
0010ab1e  movs       r0, r2
0010ab20  push.w     {r4, r5, r6, r7, r8, sb, lr}
0010ab24  mov        r5, r0
0010ab26  mov        sb, r1
0010ab28  movs       r4, #0
0010ab2a  cmp.w      sb, #0
0010ab2e  bne        #0x10ab68
0010ab30  movs       r6, #9
0010ab32  adds       r0, r5, r4
0010ab34  mov        r2, r6
0010ab36  ldr        r1, [pc, #0x6c]
0010ab38  bl         #0x10aa94
0010ab3c  mov        r4, r6
0010ab3e  movs       r7, #9
0010ab40  adds       r0, r5, r4
0010ab42  mov        r2, r7
0010ab44  ldr        r1, [pc, #0x60]
0010ab46  bl         #0x10aa94
0010ab4a  add        r4, r7
0010ab4c  mov.w      r8, #7
0010ab50  adds       r0, r5, r4
0010ab52  mov        r2, r8
0010ab54  ldr        r1, [pc, #0x54]
0010ab56  bl         #0x10aa94
0010ab5a  add        r4, r8
0010ab5c  adds       r0, r5, r4
0010ab5e  mov        r2, r8
0010ab60  ldr        r1, [pc, #0x4c]
0010ab62  bl         #0x10aa94
0010ab66  b          #0x10ab9e
0010ab68  movs       r6, #9
0010ab6a  adds       r0, r5, r4
0010ab6c  mov        r2, r6
0010ab6e  ldr        r1, [pc, #0x44]
0010ab70  bl         #0x10aa94
0010ab74  mov        r4, r6
0010ab76  movs       r7, #9
0010ab78  adds       r0, r5, r4
0010ab7a  mov        r2, r7
0010ab7c  ldr        r1, [pc, #0x38]
0010ab7e  bl         #0x10aa94
0010ab82  add        r4, r7
0010ab84  mov.w      r8, #7
0010ab88  adds       r0, r5, r4
0010ab8a  mov        r2, r8
0010ab8c  ldr        r1, [pc, #0x2c]
0010ab8e  bl         #0x10aa94
0010ab92  add        r4, r8
0010ab94  adds       r0, r5, r4
0010ab96  mov        r2, r8
0010ab98  ldr        r1, [pc, #0x24]
0010ab9a  bl         #0x10aa94
0010ab9e  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0010aba2  movs       r0, r0
0010aba4  ldm        r6!, {r1, r3, r7}
0010aba6  movs       r0, r2
0010aba8  ldm        r6!, {r0, r1, r4, r7}
0010abaa  movs       r0, r2
0010abac  ldm        r6!, {r2, r3, r4, r7}
0010abae  movs       r0, r2
0010abb0  ldm        r6!, {r0, r1, r5, r7}
0010abb2  movs       r0, r2
0010abb4  ldm        r6!, {r2, r4, r5, r7}
0010abb6  movs       r0, r2
0010abb8  ldm        r6!, {r0, r2, r3, r4, r5, r7}
0010abba  movs       r0, r2
0010abbc  ldm        r6, {r1, r2, r6, r7}
0010abbe  movs       r0, r2
0010abc0  ldm        r6, {r0, r2, r3, r6, r7}
0010abc2  movs       r0, r2
0010abc4  cmp        r0, #5
0010abc6  bhs        #0x10ac16
0010abc8  tbb        [pc, r0]
0010abcc  asrs       r3, r0, #0x10
0010abce  movs       r4, #4
0010abd0  movs       r5, r0
0010abd2  b          #0x10ac16
0010abd4  b          #0x10ac16
0010abd6  ldr        r1, [pc, #0x44]
0010abd8  ldr        r1, [r1]
0010abda  bic        r1, r1, #0x800
0010abde  ldr        r2, [pc, #0x40]
0010abe0  str.w      r1, [r2, #0x184]
0010abe4  mov        r1, r2
0010abe6  ldr.w      r1, [r1, #0x184]
0010abea  bic        r1, r1, #0x1000
0010abee  str.w      r1, [r2, #0x184]
0010abf2  b          #0x10ac16
0010abf4  ldr        r1, [pc, #0x24]
0010abf6  subs       r1, #0x24
0010abf8  ldr        r1, [r1]
0010abfa  bic        r1, r1, #0x800
0010abfe  ldr        r2, [pc, #0x20]
0010ac00  str.w      r1, [r2, #0x160]
0010ac04  mov        r1, r2
0010ac06  ldr.w      r1, [r1, #0x160]
0010ac0a  bic        r1, r1, #0x1000
0010ac0e  str.w      r1, [r2, #0x160]
0010ac12  b          #0x10ac16
0010ac14  nop        
0010ac16  nop        
0010ac18  bx         lr
0010ac1a  movs       r0, r0
0010ac1c  lsls       r4, r0, #6
0010ac1e  stm        r0!, {r2, r4}
0010ac20  movs       r0, r0
0010ac22  stm        r0!, {r2, r4}
0010ac24  cmp        r0, #5
0010ac26  bhs        #0x10ac76
0010ac28  tbb        [pc, r0]
0010ac2c  asrs       r3, r0, #0x10
0010ac2e  movs       r4, #4
0010ac30  movs       r5, r0
0010ac32  b          #0x10ac78
0010ac34  b          #0x10ac78
0010ac36  ldr        r1, [pc, #0x44]
0010ac38  ldr        r1, [r1]
0010ac3a  orr        r1, r1, #0x800
0010ac3e  ldr        r2, [pc, #0x40]
0010ac40  str.w      r1, [r2, #0x184]
0010ac44  mov        r1, r2
0010ac46  ldr.w      r1, [r1, #0x184]
0010ac4a  orr        r1, r1, #0x1000
0010ac4e  str.w      r1, [r2, #0x184]
0010ac52  b          #0x10ac78
0010ac54  ldr        r1, [pc, #0x24]
0010ac56  subs       r1, #0x24
0010ac58  ldr        r1, [r1]
0010ac5a  orr        r1, r1, #0x800
0010ac5e  ldr        r2, [pc, #0x20]
0010ac60  str.w      r1, [r2, #0x160]
0010ac64  mov        r1, r2
0010ac66  ldr.w      r1, [r1, #0x160]
0010ac6a  orr        r1, r1, #0x1000
0010ac6e  str.w      r1, [r2, #0x160]
0010ac72  b          #0x10ac78
0010ac74  b          #0x10ac78
0010ac76  nop        
0010ac78  nop        
0010ac7a  bx         lr
0010ac7c  lsls       r4, r0, #6
0010ac7e  stm        r0!, {r2, r4}
0010ac80  movs       r0, r0
0010ac82  stm        r0!, {r2, r4}
0010ac84  bx         lr
0010ac86  movs       r0, r0
0010ac88  push.w     {r4, r5, r6, r7, r8, lr}
0010ac8c  movs       r7, #0
0010ac8e  movs       r0, #0
0010ac90  ldr        r1, [pc, #0x1a0]
0010ac92  strb       r0, [r1]
0010ac94  movs       r0, #2
0010ac96  ldr        r1, [pc, #0x1a0]
0010ac98  strb       r0, [r1]
0010ac9a  ldr        r0, [pc, #0x1a0]
0010ac9c  ldrb       r0, [r0]
0010ac9e  cmp        r0, #1
0010aca0  bne        #0x10acc8
0010aca2  ldr        r0, [pc, #0x19c]
0010aca4  ldr        r0, [r0]
0010aca6  and        r0, r0, #0x10000
0010acaa  cbnz       r0, #0x10acec
0010acac  ldr        r0, [pc, #0x190]
0010acae  ldr        r0, [r0]
0010acb0  orr        r0, r0, #0x10000
0010acb4  ldr        r1, [pc, #0x188]
0010acb6  str        r0, [r1]
0010acb8  movs       r3, #0x13
0010acba  movs       r2, #0
0010acbc  mov.w      r1, #0xa40000
0010acc0  ldr        r0, [pc, #0x17c]
0010acc2  bl         #0x10b608
0010acc6  b          #0x10acec
0010acc8  ldr        r0, [pc, #0x174]
0010acca  ldrh       r0, [r0]
0010accc  uxth       r0, r0
0010acce  cbnz       r0, #0x10acec
0010acd0  ldr        r0, [pc, #0x16c]
0010acd2  ldr        r0, [r0]
0010acd4  movw       r1, #0x101
0010acd8  orrs       r0, r1
0010acda  ldr        r1, [pc, #0x164]
0010acdc  str        r0, [r1]
0010acde  movs       r3, #0x13
0010ace0  movs       r2, #0
0010ace2  mov.w      r1, #0xa40000
0010ace6  ldr        r0, [pc, #0x158]
0010ace8  bl         #0x10b608
0010acec  movs       r0, #2
0010acee  ldr        r1, [pc, #0x148]
0010acf0  strb       r0, [r1]
0010acf2  movs       r0, #0
0010acf4  ldr        r1, [pc, #0x14c]
0010acf6  strb       r0, [r1]
0010acf8  bl         #0x10bf84
0010acfc  ldr        r0, [pc, #0x148]
0010acfe  ldr        r5, [r0]
0010ad00  ldr        r0, [pc, #0x138]
0010ad02  ldrb       r0, [r0]
0010ad04  cmp        r0, #1
0010ad06  bne        #0x10ad22
0010ad08  ldr        r0, [pc, #0x140]
0010ad0a  ldr        r1, [pc, #0x144]
0010ad0c  ldrb       r1, [r1]
0010ad0e  ldrb       r0, [r0, r1]
0010ad10  cmp        r0, #1
0010ad12  bne        #0x10ad22
0010ad14  movs       r3, #2
0010ad16  movs       r2, #0
0010ad18  mov        r1, r2
0010ad1a  mov        r0, r2
0010ad1c  bl         #0x10b628
0010ad20  b          #0x10ad36
0010ad22  ldr        r0, [pc, #0x130]
0010ad24  ldrb       r0, [r0]
0010ad26  cmp        r0, #2
0010ad28  bne        #0x10ad36
0010ad2a  movs       r3, #6
0010ad2c  movs       r2, #0
0010ad2e  mov        r1, r2
0010ad30  mov        r0, r3
0010ad32  bl         #0x10b630
0010ad36  b          #0x10ad74
0010ad38  ldr        r0, [pc, #0x11c]
0010ad3a  ldrh       r0, [r0]
0010ad3c  cmp        r0, #0x80
0010ad3e  blt        #0x10ad44
0010ad40  movs       r6, #0x80
0010ad42  b          #0x10ad48
0010ad44  ldr        r0, [pc, #0x110]
0010ad46  ldrh       r6, [r0]
0010ad48  mov        r1, r6
0010ad4a  mov.w      r0, #0x120000
0010ad4e  bl         #0x10c28c
0010ad52  mov        r4, r0
0010ad54  cmp        r4, #1
0010ad56  bne        #0x10ad5c
0010ad58  uxtb       r7, r4
0010ad5a  b          #0x10ad7c
0010ad5c  ldr        r0, [pc, #0xf8]
0010ad5e  ldrh       r0, [r0]
0010ad60  subs       r0, r0, r6
0010ad62  ldr        r1, [pc, #0xf4]
0010ad64  strh       r0, [r1]
0010ad66  mov        r2, r5
0010ad68  mov        r1, r6
0010ad6a  mov.w      r0, #0x120000
0010ad6e  bl         #0x10c458
0010ad72  add        r5, r6
0010ad74  ldr        r0, [pc, #0xe0]
0010ad76  ldrh       r0, [r0]
0010ad78  cmp        r0, #0
0010ad7a  bne        #0x10ad38
0010ad7c  nop        
0010ad7e  ldr        r0, [pc, #0xbc]
0010ad80  ldrb       r0, [r0]
0010ad82  cmp        r0, #1
0010ad84  bne        #0x10ada0
0010ad86  ldr        r0, [pc, #0xc4]
0010ad88  ldr        r1, [pc, #0xc4]
0010ad8a  ldrb       r1, [r1]
0010ad8c  ldrb       r0, [r0, r1]
0010ad8e  cmp        r0, #1
0010ad90  bne        #0x10ada0
0010ad92  movs       r3, #5
0010ad94  movs       r2, #0
0010ad96  mov        r1, r2
0010ad98  mov        r0, r2
0010ad9a  bl         #0x10b628
0010ad9e  b          #0x10adb4
0010ada0  ldr        r0, [pc, #0xb0]
0010ada2  ldrb       r0, [r0]
0010ada4  cmp        r0, #2
0010ada6  bne        #0x10adb4
0010ada8  movs       r3, #6
0010adaa  movs       r2, #0
0010adac  mov        r1, r2
0010adae  movs       r0, #7
0010adb0  bl         #0x10b630
0010adb4  ldr        r0, [pc, #0xa4]
0010adb6  ldrb       r0, [r0]
0010adb8  cmp        r0, #0xff
0010adba  beq        #0x10ae2a
0010adbc  ldr        r0, [pc, #0xa0]
0010adbe  ldrb       r0, [r0, #0xd]
0010adc0  cbnz       r0, #0x10adcc
0010adc2  ldr        r0, [pc, #0xa0]
0010adc4  ldrb       r0, [r0]
0010adc6  cbnz       r0, #0x10adcc
0010adc8  movs       r7, #2
0010adca  b          #0x10ae2a
0010adcc  ldr        r0, [pc, #0x90]
0010adce  ldrb       r0, [r0, #0xd]
0010add0  cmp        r0, #2
0010add2  bne        #0x10addc
0010add4  ldr        r0, [pc, #0x90]
0010add6  ldrb       r0, [r0]
0010add8  cmp        r0, #1
0010adda  beq        #0x10adf2
0010addc  ldr        r0, [pc, #0x80]
0010adde  ldrb       r0, [r0, #0xd]
0010ade0  cmp        r0, #1
0010ade2  beq        #0x10adf2
0010ade4  ldr        r0, [pc, #0x78]
0010ade6  ldrb       r0, [r0, #0xd]
0010ade8  cbnz       r0, #0x10adfe
0010adea  ldr        r0, [pc, #0x78]
0010adec  ldrb       r0, [r0]
0010adee  cmp        r0, #1
0010adf0  bne        #0x10adfe
0010adf2  ldr        r0, [pc, #0x78]
0010adf4  ldrb       r0, [r0]
0010adf6  cmp        r0, #1
0010adf8  bne        #0x10ae2a
0010adfa  movs       r7, #2
0010adfc  b          #0x10ae2a
0010adfe  ldr        r0, [pc, #0x60]
0010ae00  ldrb       r0, [r0, #0xd]
0010ae02  cmp        r0, #2
0010ae04  bne        #0x10ae0c
0010ae06  ldr        r0, [pc, #0x60]
0010ae08  ldrb       r0, [r0]
0010ae0a  cbz        r0, #0x10ae14
0010ae0c  ldr        r0, [pc, #0x50]
0010ae0e  ldrb       r0, [r0, #0xd]
0010ae10  cmp        r0, #3
0010ae12  blt        #0x10ae2a
0010ae14  ldr        r0, [pc, #0x58]
0010ae16  ldrb       r0, [r0]
0010ae18  cbz        r0, #0x10ae1e
0010ae1a  movs       r7, #2
0010ae1c  b          #0x10ae2a
0010ae1e  ldr        r0, [pc, #0x54]
0010ae20  ldr        r1, [pc, #0x2c]
0010ae22  ldrb       r1, [r1]
0010ae24  ldrb       r0, [r0, r1]
0010ae26  cbz        r0, #0x10ae2a
0010ae28  movs       r7, #4
0010ae2a  mov        r0, r7
0010ae2c  bl         #0x10aad4
0010ae30  pop.w      {r4, r5, r6, r7, r8, pc}
0010ae34  ldm        r3!, {r0, r2, r4, r5, r6, r7}
0010ae36  movs       r0, r2
0010ae38  ldm        r3, {r0, r1, r3, r4, r5, r6, r7}
0010ae3a  movs       r0, r2
0010ae3c  ldm        r3, {r0, r3, r4, r5, r6, r7}
0010ae3e  movs       r0, r2
0010ae40  ldm        r3, {r3, r4, r5, r7}
0010ae42  movs       r0, r2
0010ae44  ldm        r3, {r0, r2, r3, r4, r5, r6, r7}
0010ae46  movs       r0, r2
0010ae48  ldm        r3!, {r4, r5, r7}
0010ae4a  movs       r0, r2
0010ae4c  ldm        r3!, {r2, r6, r7}
0010ae4e  movs       r0, r2
0010ae50  ldm        r3!, {r0, r1, r6, r7}
0010ae52  movs       r0, r2
0010ae54  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010ae56  movs       r0, r2
0010ae58  ldm        r3!, {r2, r4, r5, r7}
0010ae5a  movs       r0, r2
0010ae5c  ldm        r3, {r0, r1, r2, r3, r5, r6, r7}
0010ae5e  movs       r0, r2
0010ae60  blo        #0x10aefc
0010ae62  movs       r0, r2
0010ae64  ldm        r3, {r1, r2, r3, r4, r5, r6, r7}
0010ae66  movs       r0, r2
0010ae68  ldm        r3, {r0, r3, r6, r7}
0010ae6a  movs       r0, r2
0010ae6c  ldm        r3!, {r2, r4, r6, r7}
0010ae6e  movs       r0, r2
0010ae70  ldm        r3, {r0, r1, r2, r3, r4, r5, r6, r7}
0010ae72  movs       r0, r2
0010ae74  ldm        r3!, {r1, r2, r6, r7}
0010ae76  movs       r0, r2
0010ae78  push       {r4, r5, r6, lr}
0010ae7a  movs       r6, #0
0010ae7c  movs       r0, #0
0010ae7e  ldr        r1, [pc, #0xf8]
0010ae80  strb       r0, [r1]
0010ae82  movs       r0, #1
0010ae84  ldr        r1, [pc, #0xf4]
0010ae86  strb       r0, [r1]
0010ae88  bl         #0x10bf84
0010ae8c  ldr        r0, [pc, #0xf0]
0010ae8e  ldr        r5, [r0]
0010ae90  ldr        r0, [pc, #0xf0]
0010ae92  ldrb       r0, [r0]
0010ae94  cmp        r0, #1
0010ae96  bne        #0x10aeb2
0010ae98  ldr        r0, [pc, #0xec]
0010ae9a  ldr        r1, [pc, #0xf0]
0010ae9c  ldrb       r1, [r1]
0010ae9e  ldrb       r0, [r0, r1]
0010aea0  cmp        r0, #1
0010aea2  bne        #0x10aeb2
0010aea4  movs       r3, #2
0010aea6  movs       r2, #0
0010aea8  mov        r1, r2
0010aeaa  mov        r0, r2
0010aeac  bl         #0x10b628
0010aeb0  b          #0x10aec6
0010aeb2  ldr        r0, [pc, #0xdc]
0010aeb4  ldrb       r0, [r0]
0010aeb6  cmp        r0, #2
0010aeb8  bne        #0x10aec6
0010aeba  movs       r3, #6
0010aebc  movs       r2, #0
0010aebe  mov        r1, r2
0010aec0  mov        r0, r3
0010aec2  bl         #0x10b630
0010aec6  b          #0x10aefe
0010aec8  ldr        r0, [pc, #0xc8]
0010aeca  ldrh       r0, [r0]
0010aecc  cmp        r0, #0x80
0010aece  blt        #0x10aed4
0010aed0  movs       r4, #0x80
0010aed2  b          #0x10aed8
0010aed4  ldr        r0, [pc, #0xbc]
0010aed6  ldrh       r4, [r0]
0010aed8  mov        r2, r5
0010aeda  mov        r1, r4
0010aedc  mov.w      r0, #0x120000
0010aee0  bl         #0x10c50c
0010aee4  lsls       r2, r4, #9
0010aee6  movs       r3, #1
0010aee8  movs       r1, #0
0010aeea  mov.w      r0, #0x120000
0010aeee  bl         #0x10afa8
0010aef2  add        r5, r4
0010aef4  ldr        r0, [pc, #0x9c]
0010aef6  ldrh       r0, [r0]
0010aef8  subs       r0, r0, r4
0010aefa  ldr        r1, [pc, #0x98]
0010aefc  strh       r0, [r1]
0010aefe  ldr        r0, [pc, #0x94]
0010af00  ldrh       r0, [r0]
0010af02  cmp        r0, #0
0010af04  bne        #0x10aec8
0010af06  ldr        r0, [pc, #0x7c]
0010af08  ldrb       r0, [r0]
0010af0a  cmp        r0, #1
0010af0c  bne        #0x10af28
0010af0e  ldr        r0, [pc, #0x78]
0010af10  ldr        r1, [pc, #0x78]
0010af12  ldrb       r1, [r1]
0010af14  ldrb       r0, [r0, r1]
0010af16  cmp        r0, #1
0010af18  bne        #0x10af28
0010af1a  movs       r3, #5
0010af1c  movs       r2, #0
0010af1e  mov        r1, r2
0010af20  mov        r0, r2
0010af22  bl         #0x10b628
0010af26  b          #0x10af3c
0010af28  ldr        r0, [pc, #0x64]
0010af2a  ldrb       r0, [r0]
0010af2c  cmp        r0, #2
0010af2e  bne        #0x10af3c
0010af30  movs       r3, #6
0010af32  movs       r2, #0
0010af34  mov        r1, r2
0010af36  movs       r0, #7
0010af38  bl         #0x10b630
0010af3c  ldr        r0, [pc, #0x58]
0010af3e  ldrb       r0, [r0]
0010af40  cmp        r0, #0xff
0010af42  beq        #0x10af70
0010af44  ldr        r0, [pc, #0x54]
0010af46  ldrb       r0, [r0, #0xd]
0010af48  cmp        r0, #2
0010af4a  bne        #0x10af52
0010af4c  ldr        r0, [pc, #0x50]
0010af4e  ldrb       r0, [r0]
0010af50  cbz        r0, #0x10af5a
0010af52  ldr        r0, [pc, #0x48]
0010af54  ldrb       r0, [r0, #0xd]
0010af56  cmp        r0, #3
0010af58  blt        #0x10af70
0010af5a  ldr        r0, [pc, #0x2c]
0010af5c  ldr        r1, [pc, #0x2c]
0010af5e  ldrb       r1, [r1]
0010af60  ldrb       r0, [r0, r1]
0010af62  cbz        r0, #0x10af6e
0010af64  ldr        r0, [pc, #0x3c]
0010af66  ldr        r1, [pc, #0x24]
0010af68  ldrb       r1, [r1]
0010af6a  ldrb       r0, [r0, r1]
0010af6c  cbz        r0, #0x10af70
0010af6e  movs       r6, #4
0010af70  mov        r0, r6
0010af72  bl         #0x10aad4
0010af76  pop        {r4, r5, r6, pc}
0010af78  ldm        r3!, {r0, r2, r4, r5, r6, r7}
0010af7a  movs       r0, r2
0010af7c  ldm        r3, {r0, r1, r3, r4, r5, r6, r7}
0010af7e  movs       r0, r2
0010af80  ldm        r3!, {r4, r5, r7}
0010af82  movs       r0, r2
0010af84  ldm        r3, {r0, r3, r4, r5, r6, r7}
0010af86  movs       r0, r2
0010af88  ldm        r3!, {r2, r6, r7}
0010af8a  movs       r0, r2
0010af8c  ldm        r3!, {r0, r1, r6, r7}
0010af8e  movs       r0, r2
0010af90  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010af92  movs       r0, r2
0010af94  ldm        r3!, {r2, r4, r5, r7}
0010af96  movs       r0, r2
0010af98  ldm        r3, {r0, r1, r2, r3, r5, r6, r7}
0010af9a  movs       r0, r2
0010af9c  blo        #0x10b038
0010af9e  movs       r0, r2
0010afa0  ldm        r3, {r0, r3, r6, r7}
0010afa2  movs       r0, r2
0010afa4  ldm        r3!, {r1, r2, r6, r7}
0010afa6  movs       r0, r2
0010afa8  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010afac  mov        r6, r0
0010afae  mov        r4, r1
0010afb0  mov        r7, r2
0010afb2  mov        r8, r3
0010afb4  mov.w      sb, #1
0010afb8  movs       r0, #0
0010afba  str        r0, [sp]
0010afbc  mov        fp, r0
0010afbe  and        r0, r6, #3
0010afc2  cbz        r0, #0x10afd8
0010afc4  movs       r3, #0xb
0010afc6  movs       r2, #2
0010afc8  mov        r1, r6
0010afca  adr        r0, #0x1b4
0010afcc  bl         #0x10b61e
0010afd0  mov        fp, sb
0010afd2  mov        sl, r6
0010afd4  mov.w      r6, #0x120000
0010afd8  cmp.w      fp, #0
0010afdc  beq        #0x10aff4
0010afde  cmp.w      r8, #1
0010afe2  bne        #0x10aff4
0010afe4  movs       r5, #0
0010afe6  b          #0x10aff0
0010afe8  ldrb.w     r0, [sl, r5]
0010afec  strb       r0, [r6, r5]
0010afee  adds       r5, r5, #1
0010aff0  cmp        r5, r7
0010aff2  blo        #0x10afe8
0010aff4  ubfx       r0, r7, #0, #0x11
0010aff8  movs       r1, #0
0010affa  orr.w      r0, r1, r0, lsl #8
0010affe  orr.w      r0, r0, r8, lsl #1
0010b002  ldr        r2, [pc, #0x188]
0010b004  add.w      r1, r2, r4, lsl #3
0010b008  str.w      r0, [r1, #0x308]
0010b00c  mov        r1, r2
0010b00e  add.w      r0, r1, r4, lsl #3
0010b012  str.w      r6, [r0, #0x30c]
0010b016  movs       r0, #1
0010b018  ldr        r1, [pc, #0x174]
0010b01a  str        r0, [r1]
0010b01c  mov        r1, r2
0010b01e  add.w      r0, r1, r4, lsl #3
0010b022  ldr.w      r0, [r0, #0x308]
0010b026  orr        r0, r0, #1
0010b02a  add.w      r1, r2, r4, lsl #3
0010b02e  str.w      r0, [r1, #0x308]
0010b032  b          #0x10b148
0010b034  ldr        r0, [pc, #0x15c]
0010b036  ldr        r0, [r0, #0x1c]
0010b038  orr        r0, r0, #1
0010b03c  ldr        r1, [pc, #0x154]
0010b03e  str        r0, [r1, #0x1c]
0010b040  ldr        r0, [pc, #0x154]
0010b042  ldr        r0, [r0]
0010b044  and        r0, r0, #7
0010b048  cbz        r0, #0x10b05c
0010b04a  movs       r3, #0xb
0010b04c  movs       r2, #2
0010b04e  mov        r1, r5
0010b050  adr        r0, #0x148
0010b052  bl         #0x10b61e
0010b056  movs       r0, #5
0010b058  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010b05c  ldr        r0, [pc, #0x130]
0010b05e  subs       r0, #8
0010b060  ldr        r0, [r0]
0010b062  adds       r1, r4, #1
0010b064  movs       r2, #1
0010b066  lsls       r2, r1
0010b068  ands       r0, r2
0010b06a  cbz        r0, #0x10b09a
0010b06c  adds       r0, r4, #1
0010b06e  movs       r1, #1
0010b070  lsls       r1, r0
0010b072  ldr        r0, [pc, #0x11c]
0010b074  subs       r0, #8
0010b076  str        r1, [r0]
0010b078  cmp.w      fp, #0
0010b07c  beq        #0x10b094
0010b07e  cmp.w      r8, #0
0010b082  bne        #0x10b094
0010b084  movs       r5, #0
0010b086  b          #0x10b090
0010b088  ldrb       r0, [r6, r5]
0010b08a  strb.w     r0, [sl, r5]
0010b08e  adds       r5, r5, #1
0010b090  cmp        r5, r7
0010b092  blo        #0x10b088
0010b094  mov.w      sb, #0
0010b098  b          #0x10b14a
0010b09a  ldr        r0, [pc, #0xf4]
0010b09c  subs       r0, #8
0010b09e  ldr        r0, [r0]
0010b0a0  add.w      r1, r4, #0x11
0010b0a4  movs       r2, #1
0010b0a6  lsls       r2, r1
0010b0a8  ands       r0, r2
0010b0aa  cbz        r0, #0x10b100
0010b0ac  ldr        r0, [pc, #0xe0]
0010b0ae  subs       r0, #8
0010b0b0  ldr        r1, [r0]
0010b0b2  movs       r3, #0xb
0010b0b4  movs       r2, #2
0010b0b6  adr        r0, #0xec
0010b0b8  bl         #0x10b61e
0010b0bc  ldr        r2, [pc, #0xcc]
0010b0be  add.w      r0, r2, r4, lsl #3
0010b0c2  ldr.w      r1, [r0, #0x308]
0010b0c6  movs       r3, #0xb
0010b0c8  movs       r2, #2
0010b0ca  adr        r0, #0xe4
0010b0cc  bl         #0x10b61e
0010b0d0  ldr        r2, [pc, #0xb8]
0010b0d2  add.w      r0, r2, r4, lsl #3
0010b0d6  ldr.w      r1, [r0, #0x30c]
0010b0da  movs       r3, #0xb
0010b0dc  movs       r2, #2
0010b0de  adr        r0, #0xd8
0010b0e0  bl         #0x10b61e
0010b0e4  movs       r0, #0
0010b0e6  ldr        r1, [pc, #0xa4]
0010b0e8  str.w      r0, [r1, #0x330]
0010b0ec  add.w      r0, r4, #0x11
0010b0f0  movs       r1, #1
0010b0f2  lsls       r1, r0
0010b0f4  ldr        r0, [pc, #0x98]
0010b0f6  subs       r0, #8
0010b0f8  str        r1, [r0]
0010b0fa  mov.w      sb, #1
0010b0fe  b          #0x10b14a
0010b100  ldr        r0, [sp]
0010b102  adds       r1, r0, #1
0010b104  ubfx       r0, r0, #0, #0x16
0010b108  str        r1, [sp]
0010b10a  ldr        r1, [pc, #0xbc]
0010b10c  cmp        r0, r1
0010b10e  bne        #0x10b148
0010b110  movs       r3, #0xb
0010b112  movs       r2, #2
0010b114  adr        r0, #0xb4
0010b116  ldr        r1, [sp]
0010b118  bl         #0x10b61e
0010b11c  ldr        r2, [pc, #0x6c]
0010b11e  add.w      r0, r2, r4, lsl #3
0010b122  ldr.w      r1, [r0, #0x308]
0010b126  movs       r3, #0xb
0010b128  movs       r2, #2
0010b12a  adr        r0, #0xac
0010b12c  bl         #0x10b61e
0010b130  ldr        r2, [pc, #0x58]
0010b132  add.w      r0, r2, r4, lsl #3
0010b136  ldr.w      r1, [r0, #0x30c]
0010b13a  movs       r3, #0xb
0010b13c  movs       r2, #2
0010b13e  adr        r0, #0xa4
0010b140  bl         #0x10b61e
0010b144  bl         #0x10a8e8
0010b148  b          #0x10b034
0010b14a  nop        
0010b14c  cmp.w      sb, #0
0010b150  beq        #0x10b17a
0010b152  add.w      r1, sb, r4, lsl #4
0010b156  movs       r3, #0xb
0010b158  movs       r2, #2
0010b15a  adr        r0, #0x94
0010b15c  bl         #0x10b61e
0010b160  movs       r3, #0xb
0010b162  movs       r2, #2
0010b164  mov        r1, r7
0010b166  adr        r0, #0x90
0010b168  bl         #0x10b61e
0010b16c  ldr        r0, [pc, #0x90]
0010b16e  ldrb       r1, [r0, #0xf]
0010b170  movs       r3, #0xb
0010b172  movs       r2, #2
0010b174  adr        r0, #0x8c
0010b176  bl         #0x10b61e
0010b17a  mov        r0, sb
0010b17c  b          #0x10b058
0010b17e  movs       r0, r0
0010b180  ldr        r4, [r4, #0x74]
0010b182  strb       r6, [r5, #0x11]
0010b184  str        r0, [r4, #0x10]
0010b186  ldr        r4, [r5, #0x14]
0010b188  ldr        r7, [r4, #0x64]
0010b18a  movs       r2, r7
0010b18c  movs       r0, r0
0010b18e  stm        r0!, {r2, r4}
0010b190  lsls       r0, r6, #0xc
0010b192  stm        r0!, {r2, r4}
0010b194  movs       r0, r0
0010b196  stm        r0!, {r0, r1}
0010b198  lsls       r4, r1, #5
0010b19a  stm        r0!, {r2, r4}
0010b19c  ldr        r2, [r4, #0x34]
0010b19e  strb       r7, [r3, #0x11]
0010b1a0  strb       r7, [r3, #9]
0010b1a2  movs       r2, r7
0010b1a4  ldr        r4, [r4, #0x54]
0010b1a6  movs       r0, #0x61
0010b1a8  strb       r5, [r4, #9]
0010b1aa  subs       r2, #0x72
0010b1ac  movs       r0, r0
0010b1ae  movs       r0, r0
0010b1b0  str        r2, [r6, #0x54]
0010b1b2  movs       r0, #0x6d
0010b1b4  strb       r5, [r4, #9]
0010b1b6  lsls       r2, r6, #1
0010b1b8  strb       r4, [r6, #9]
0010b1ba  ldr        r1, [r4, #0x64]
0010b1bc  str        r3, [r6, #0x24]
0010b1be  str        r5, [r6, #0x64]
0010b1c0  str        r0, [r4, #0x50]
0010b1c2  strb       r2, [r6, #9]
0010b1c4  movs       r0, r0
0010b1c6  movs       r0, r0
0010b1c8  vshr.u32   d16, d31, #1
0010b1cc  ldr        r4, [r6, #0x14]
0010b1ce  str        r5, [r5, #0x54]
0010b1d0  strb       r7, [r5, #0x15]
0010b1d2  subs       r2, #0x74
0010b1d4  movs       r0, r0
0010b1d6  movs       r0, r0
0010b1d8  str        r2, [r6, #0x54]
0010b1da  movs       r0, #0x6d
0010b1dc  ldr        r3, [r4, #0x74]
0010b1de  ldr        r5, [r6, #0x64]
0010b1e0  lsls       r4, r6, #1
0010b1e2  movs       r0, r0
0010b1e4  strb       r4, [r6, #9]
0010b1e6  ldr        r1, [r4, #0x64]
0010b1e8  str        r3, [r6, #0x24]
0010b1ea  str        r5, [r6, #0x64]
0010b1ec  movs       r0, r0
0010b1ee  movs       r0, r0
0010b1f0  ldr        r2, [r4, #0x34]
0010b1f2  str        r0, [r4, #0x50]
0010b1f4  strb       r2, [r6, #9]
0010b1f6  movs       r2, r7
0010b1f8  ldr        r2, [r4, #0x34]
0010b1fa  ldr        r0, [r4, #0x40]
0010b1fc  ldr        r5, [r4, #0x64]
0010b1fe  movs       r2, r7
0010b200  blo        #0x10b29c
0010b202  movs       r0, r2
0010b204  ldr        r2, [r4, #0x34]
0010b206  str        r0, [r4, #0x30]
0010b208  str        r5, [r5, #0x44]
0010b20a  movs       r2, r7
0010b20c  push       {r4, lr}
0010b20e  ldr        r0, [pc, #0x24]
0010b210  movs       r3, #0xb
0010b212  movs       r2, #2
0010b214  ldr        r1, [r0, #8]
0010b216  adr        r0, #0x20
0010b218  bl         #0x10b61e
0010b21c  ldr        r0, [pc, #0x14]
0010b21e  ldr        r1, [r0, #8]
0010b220  ldr        r0, [pc, #0x20]
0010b222  bl         #0x10aaac
0010b226  movs       r0, #1
0010b228  ldr        r1, [pc, #0x1c]
0010b22a  strb       r0, [r1, #0xc]
0010b22c  movs       r0, #0
0010b22e  bl         #0x10aad4
0010b232  pop        {r4, pc}
0010b234  blo        #0x10b2d0
0010b236  movs       r0, r2
0010b238  str        r2, [r6, #0x54]
0010b23a  movs       r0, #0x71
0010b23c  str        r4, [r5, #0x54]
0010b23e  subs       r2, #0x6e
0010b240  movs       r0, r0
0010b242  movs       r0, r0
0010b244  ldm        r6!, {r2, r3, r4, r5}
0010b246  movs       r0, r2
0010b248  ldm        r4!, {r2}
0010b24a  movs       r0, r2
0010b24c  .data      ; eff3
0010b24e  strh       r1, [r2]
0010b250  movs       r1, #0x20
0010b252  .data      ; 81f3
0010b254  ldrh       r1, [r2]
0010b256  bx         lr
0010b258  .data      ; 80f3
0010b25a  ldrh       r1, [r2]
0010b25c  bx         lr
0010b25e  push       {r4, r5, lr}
0010b260  mov        r1, r0
0010b262  mov.w      r0, #-0x1000000
0010b266  and.w      r2, r0, r1, lsl #24
0010b26a  lsrs       r0, r0, #8
0010b26c  and.w      r3, r0, r1, lsl #8
0010b270  lsrs       r5, r1, #0x18
0010b272  asrs       r0, r0, #8
0010b274  and.w      r4, r0, r1, lsr #8
0010b278  orr.w      r0, r2, r3
0010b27c  orrs       r0, r5
0010b27e  orrs       r0, r4
0010b280  pop        {r4, r5, pc}
0010b282  movs       r0, r0
0010b284  push       {r4, lr}
0010b286  movs       r3, #2
0010b288  movs       r2, #0
0010b28a  mov        r1, r2
0010b28c  mov        r0, r3
0010b28e  bl         #0x10b630
0010b292  bl         #0x10a094
0010b296  movs       r0, #0
0010b298  ldr        r1, [pc, #0xc]
0010b29a  strb       r0, [r1]
0010b29c  ldr        r1, [pc, #0xc]
0010b29e  strb       r0, [r1]
0010b2a0  ldr        r1, [pc, #0xc]
0010b2a2  strb       r0, [r1]
0010b2a4  pop        {r4, pc}
0010b2a6  movs       r0, r0
0010b2a8  ldm        r3, {r2, r3, r4, r5, r7}
0010b2aa  movs       r0, r2
0010b2ac  ldm        r3, {r2, r3, r5, r6, r7}
0010b2ae  movs       r0, r2
0010b2b0  ldm        r3, {r2, r3, r4, r5, r6, r7}
0010b2b2  movs       r0, r2
0010b2b4  push       {r4, lr}
0010b2b6  movs       r3, #0x2d
0010b2b8  movs       r2, #0
0010b2ba  mov        r1, r2
0010b2bc  mov        r0, r2
0010b2be  bl         #0x10b608
0010b2c2  mov        r4, r0
0010b2c4  movs       r3, #0x2e
0010b2c6  movs       r2, #0
0010b2c8  mov        r1, r2
0010b2ca  mov        r0, r4
0010b2cc  bl         #0x10b608
0010b2d0  pop        {r4, pc}
0010b2d2  movs       r0, r0
0010b2d4  push       {r4, r5, lr}
0010b2d6  mov        r3, r0
0010b2d8  movs       r0, #0
0010b2da  ldr        r5, [pc, #0x24]
0010b2dc  ldrb       r4, [r5]
0010b2de  ldrb       r5, [r3]
0010b2e0  cmp        r5, r4
0010b2e2  bne        #0x10b2e6
0010b2e4  b          #0x10b2fe
0010b2e6  strb       r4, [r3]
0010b2e8  ldrb       r5, [r1]
0010b2ea  cmp        r5, r2
0010b2ec  bge        #0x10b2f8
0010b2ee  ldrb       r5, [r1]
0010b2f0  adds       r5, r5, #1
0010b2f2  strb       r5, [r1]
0010b2f4  movs       r0, #0
0010b2f6  b          #0x10b2fe
0010b2f8  movs       r5, #0
0010b2fa  strb       r5, [r1]
0010b2fc  movs       r0, #1
0010b2fe  pop        {r4, r5, pc}
0010b300  ldm        r5, {r2, r3, r5}
0010b302  movs       r0, r2
0010b304  push       {r4, r5, r6, lr}
0010b306  mov        r4, r0
0010b308  mov        r0, r4
0010b30a  bl         #0x109f9c
0010b30e  mov        r5, r0
0010b310  cbz        r5, #0x10b32e
0010b312  movs       r0, #1
0010b314  ldr        r1, [pc, #0x20]
0010b316  strb       r0, [r1, r4]
0010b318  movs       r0, #0
0010b31a  ldr        r1, [pc, #0x20]
0010b31c  strb       r0, [r1, r4]
0010b31e  ldr        r0, [pc, #0x20]
0010b320  ldrb       r0, [r0, r4]
0010b322  cmp        r0, #1
0010b324  bne        #0x10b334
0010b326  movs       r0, #2
0010b328  ldr        r1, [pc, #0x14]
0010b32a  strb       r0, [r1, r4]
0010b32c  b          #0x10b334
0010b32e  movs       r0, #0
0010b330  ldr        r1, [pc, #4]
0010b332  strb       r0, [r1, r4]
0010b334  pop        {r4, r5, r6, pc}
0010b336  movs       r0, r0
0010b338  ldm        r3!, {r2, r6, r7}
0010b33a  movs       r0, r2
0010b33c  ldm        r3!, {r1, r2, r6, r7}
0010b33e  movs       r0, r2
0010b340  ldm        r3, {r0, r1, r2, r3, r4, r5, r7}
0010b342  movs       r0, r2
0010b344  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0010b348  mov        sl, r0
0010b34a  mov        r7, r1
0010b34c  mov        r6, r2
0010b34e  mov        r8, r3
0010b350  movs       r0, #1
0010b352  str        r0, [sp, #4]
0010b354  movs       r0, #0x32
0010b356  str        r0, [sp]
0010b358  mov.w      fp, #0x124000
0010b35c  cmp.w      r8, #0
0010b360  bne        #0x10b366
0010b362  mov        r5, r6
0010b364  b          #0x10b388
0010b366  cbnz       r6, #0x10b36c
0010b368  mov        r5, r7
0010b36a  b          #0x10b376
0010b36c  cmp        r6, r7
0010b36e  ble        #0x10b374
0010b370  mov        r5, r7
0010b372  b          #0x10b376
0010b374  mov        r5, r6
0010b376  movs       r4, #0
0010b378  b          #0x10b384
0010b37a  ldrb.w     r0, [sl, r4]
0010b37e  strb.w     r0, [fp, r4]
0010b382  adds       r4, r4, #1
0010b384  cmp        r4, r5
0010b386  blo        #0x10b37a
0010b388  movs       r0, #0
0010b38a  orr.w      r0, r0, r5, lsl #8
0010b38e  orr.w      r0, r0, r8, lsl #1
0010b392  ldr        r1, [pc, #0xc0]
0010b394  str        r0, [r1]
0010b396  ldr        r0, [pc, #0xc0]
0010b398  str.w      fp, [r0, #0x304]
0010b39c  movs       r0, #1
0010b39e  ldr        r1, [pc, #0xb8]
0010b3a0  str.w      r0, [r1, #0x330]
0010b3a4  mov        r0, r1
0010b3a6  ldr.w      r0, [r0, #0x300]
0010b3aa  orr        r0, r0, #1
0010b3ae  str.w      r0, [r1, #0x300]
0010b3b2  ldr        r0, [pc, #0xa8]
0010b3b4  str        r0, [sp]
0010b3b6  mov.w      sb, #0
0010b3ba  b          #0x10b424
0010b3bc  ldr        r0, [pc, #0x94]
0010b3be  adds       r0, #0x28
0010b3c0  ldr        r0, [r0]
0010b3c2  and        r0, r0, #1
0010b3c6  cbz        r0, #0x10b3ee
0010b3c8  movs       r0, #1
0010b3ca  ldr        r1, [pc, #0x88]
0010b3cc  adds       r1, #0x28
0010b3ce  str        r0, [r1]
0010b3d0  movs       r0, #0
0010b3d2  str        r0, [sp, #4]
0010b3d4  cmp.w      r8, #0
0010b3d8  bne        #0x10b3ec
0010b3da  movs       r4, #0
0010b3dc  b          #0x10b3e8
0010b3de  ldrb.w     r0, [fp, r4]
0010b3e2  strb.w     r0, [sl, r4]
0010b3e6  adds       r4, r4, #1
0010b3e8  cmp        r4, r5
0010b3ea  blo        #0x10b3de
0010b3ec  b          #0x10b42a
0010b3ee  ldr        r0, [pc, #0x64]
0010b3f0  adds       r0, #0x28
0010b3f2  ldr        r0, [r0]
0010b3f4  and        r0, r0, #0x10000
0010b3f8  cbz        r0, #0x10b408
0010b3fa  movs       r0, #0
0010b3fc  ldr        r1, [pc, #0x54]
0010b3fe  adds       r1, #0x30
0010b400  str        r0, [r1]
0010b402  movs       r0, #1
0010b404  str        r0, [sp, #4]
0010b406  b          #0x10b42a
0010b408  ldr        r0, [pc, #0x54]
0010b40a  ldr        r0, [r0]
0010b40c  and        r0, r0, #1
0010b410  cbz        r0, #0x10b420
0010b412  movs       r0, #0
0010b414  ldr        r1, [pc, #0x3c]
0010b416  adds       r1, #0x30
0010b418  str        r0, [r1]
0010b41a  movs       r0, #2
0010b41c  str        r0, [sp, #4]
0010b41e  b          #0x10b42a
0010b420  add.w      sb, sb, #1
0010b424  ldr        r0, [sp]
0010b426  cmp        sb, r0
0010b428  blo        #0x10b3bc
0010b42a  nop        
0010b42c  ldr        r0, [sp]
0010b42e  cmp        sb, r0
0010b430  bne        #0x10b43e
0010b432  movs       r0, #0
0010b434  ldr        r1, [pc, #0x1c]
0010b436  adds       r1, #0x30
0010b438  str        r0, [r1]
0010b43a  movs       r0, #3
0010b43c  str        r0, [sp, #4]
0010b43e  ldr        r0, [sp, #4]
0010b440  cbz        r0, #0x10b44e
0010b442  movs       r3, #0xb
0010b444  movs       r2, #2
0010b446  adr        r0, #0x1c
0010b448  ldr        r1, [sp, #4]
0010b44a  bl         #0x10b61e
0010b44e  ldr        r0, [sp, #4]
0010b450  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0010b454  lsls       r0, r0, #0xc
0010b456  stm        r0!, {r2, r4}
0010b458  movs       r0, r0
0010b45a  stm        r0!, {r2, r4}
0010b45c  movs       r7, #0xc0
0010b45e  movs       r1, r1
0010b460  lsls       r4, r1, #5
0010b462  stm        r0!, {r2, r4}
0010b464  ldrb       r3, [r4, #1]
0010b466  str        r0, [r4, #0x50]
0010b468  strb       r2, [r6, #9]
0010b46a  movs       r2, r7
0010b46c  push       {r4, lr}
0010b46e  ldr        r0, [pc, #0xbc]
0010b470  ldr        r0, [r0]
0010b472  orr        r0, r0, #8
0010b476  ldr        r1, [pc, #0xb8]
0010b478  str.w      r0, [r1, #0x100]
0010b47c  movs       r3, #0x1e
0010b47e  movs       r2, #0
0010b480  mov        r1, r2
0010b482  movs       r0, #5
0010b484  bl         #0x10b608
0010b488  movs       r3, #0x15
0010b48a  movs       r2, #0
0010b48c  mov        r1, r2
0010b48e  movs       r0, #0x1c
0010b490  bl         #0x10b608
0010b494  mov.w      r0, #-0x40000000
0010b498  ldr        r0, [r0]
0010b49a  bic        r0, r0, #0x8000
0010b49e  mov.w      r1, #-0x40000000
0010b4a2  str        r0, [r1]
0010b4a4  movs       r3, #0x1e
0010b4a6  movs       r2, #0
0010b4a8  mov        r1, r2
0010b4aa  movs       r0, #5
0010b4ac  bl         #0x10b608
0010b4b0  mov.w      r0, #-0x40000000
0010b4b4  ldr        r0, [r0]
0010b4b6  bic        r0, r0, #0x10000
0010b4ba  mov.w      r1, #-0x40000000
0010b4be  str        r0, [r1]
0010b4c0  movs       r3, #0x1e
0010b4c2  movs       r2, #0
0010b4c4  mov        r1, r2
0010b4c6  movs       r0, #5
0010b4c8  bl         #0x10b608
0010b4cc  ldr        r0, [pc, #0x64]
0010b4ce  ldr        r0, [r0, #8]
0010b4d0  bic        r0, r0, #0x8000
0010b4d4  ldr        r1, [pc, #0x5c]
0010b4d6  str        r0, [r1, #8]
0010b4d8  movs       r3, #0x22
0010b4da  movs       r2, #0
0010b4dc  mov        r1, r2
0010b4de  ldr        r0, [pc, #0x58]
0010b4e0  ldr        r0, [r0]
0010b4e2  bl         #0x10b608
0010b4e6  movs       r3, #2
0010b4e8  movs       r2, #0
0010b4ea  mov        r1, r2
0010b4ec  mov        r0, r2
0010b4ee  bl         #0x10b630
0010b4f2  movs       r3, #0xa
0010b4f4  movs       r2, #0
0010b4f6  mov        r1, r2
0010b4f8  movs       r0, #1
0010b4fa  bl         #0x10b608
0010b4fe  and        r0, r0, #0xf
0010b502  cbz        r0, #0x10b51c
0010b504  movs       r3, #7
0010b506  movs       r2, #0
0010b508  mov        r1, r2
0010b50a  mov        r0, r2
0010b50c  bl         #0x10b628
0010b510  movs       r3, #7
0010b512  movs       r2, #0
0010b514  mov        r1, r2
0010b516  movs       r0, #1
0010b518  bl         #0x10b628
0010b51c  movs       r3, #9
0010b51e  movs       r2, #0
0010b520  mov        r1, r2
0010b522  movs       r0, #1
0010b524  bl         #0x10b608
0010b528  pop        {r4, pc}
0010b52a  movs       r0, r0
0010b52c  lsls       r0, r0, #4
0010b52e  stm        r0!, {r2, r4}
0010b530  movs       r0, r0
0010b532  stm        r0!, {r2, r4}
0010b534  asrs       r0, r0, #0x20
0010b536  .data      ; 00c0
0010b538  ldm        r5, {r4, r5}
0010b53a  movs       r0, r2
0010b53c  ldr        r1, [pc, #4]
0010b53e  strb       r0, [r1, #0xc]
0010b540  bx         lr
0010b542  movs       r0, r0
0010b544  cmp        r7, #0xbc
0010b546  movs       r0, r4
0010b548  ldr        r1, [pc, #4]
0010b54a  strb       r0, [r1, #4]
0010b54c  bx         lr
0010b54e  movs       r0, r0
0010b550  cmp        r7, #0xbc
0010b552  movs       r0, r4
0010b554  mov        r1, r0
0010b556  movs       r0, #0
0010b558  cmp        r1, #6
0010b55a  bhs        #0x10b57e
0010b55c  tbb        [pc, r1]
0010b560  lsls       r3, r0, #0x14
0010b562  lsrs       r7, r0, #4
0010b564  lsrs       r3, r1, #0x14
0010b566  ldr        r0, [pc, #0x1c]
0010b568  b          #0x10b580
0010b56a  ldr        r0, [pc, #0x1c]
0010b56c  b          #0x10b580
0010b56e  ldr        r0, [pc, #0x1c]
0010b570  b          #0x10b580
0010b572  ldr        r0, [pc, #0x1c]
0010b574  b          #0x10b580
0010b576  ldr        r0, [pc, #0x1c]
0010b578  b          #0x10b580
0010b57a  ldr        r0, [pc, #0x1c]
0010b57c  b          #0x10b580
0010b57e  nop        
0010b580  nop        
0010b582  bx         lr
0010b584  ldm        r7, {r1, r2, r4, r7}
0010b586  movs       r0, r2
0010b588  ldm        r7, {r2, r3, r4, r7}
0010b58a  movs       r0, r2
0010b58c  ldm        r6, {r1, r3, r4, r6, r7}
0010b58e  movs       r0, r2
0010b590  ldm        r6, {r2, r3, r5, r6, r7}
0010b592  movs       r0, r2
0010b594  ldm        r4, {r2, r3, r4}
0010b596  movs       r0, r2
0010b598  ldm        r4, {r3, r4, r6}
0010b59a  movs       r0, r2
0010b59c  push       {r2, r3, r4, r5, r6, lr}
0010b59e  movs       r4, #0
0010b5a0  ldr        r0, [pc, #0x58]
0010b5a2  ldr        r0, [r0, #0x3c]
0010b5a4  ubfx       r5, r0, #0, #0xa
0010b5a8  ldr        r0, [pc, #0x54]
0010b5aa  ldrb       r0, [r0]
0010b5ac  cmp        r0, #3
0010b5ae  bne        #0x10b5b2
0010b5b0  b          #0x10b5d2
0010b5b2  movs       r4, #0
0010b5b4  b          #0x10b5c6
0010b5b6  ldr        r0, [pc, #0x4c]
0010b5b8  ldrh.w     r0, [r0, r4, lsl #1]
0010b5bc  cmp        r0, r5
0010b5be  blt        #0x10b5c2
0010b5c0  b          #0x10b5ca
0010b5c2  adds       r0, r4, #1
0010b5c4  uxtb       r4, r0
0010b5c6  cmp        r4, #5
0010b5c8  blt        #0x10b5b6
0010b5ca  nop        
0010b5cc  cmp        r4, #4
0010b5ce  blt        #0x10b5d2
0010b5d0  movs       r4, #4
0010b5d2  movs       r0, #0
0010b5d4  strb.w     r0, [sp, #6]
0010b5d8  movw       r0, #0x1008
0010b5dc  strh.w     r0, [sp, #4]
0010b5e0  movw       r0, #0xffff
0010b5e4  strh.w     r0, [sp]
0010b5e8  strb.w     r4, [sp, #2]
0010b5ec  movs       r3, #2
0010b5ee  movs       r2, #0
0010b5f0  mov        r1, sp
0010b5f2  add        r0, sp, #4
0010b5f4  bl         #0x10b610
0010b5f8  pop        {r2, r3, r4, r5, r6, pc}
0010b5fa  movs       r0, r0
0010b5fc  movs       r0, r0
0010b5fe  stm        r0!, {r0}
0010b600  ldm        r3, {r0, r3}
0010b602  movs       r0, r2
0010b604  ldm        r2!, {r1, r4, r6, r7}
0010b606  movs       r0, r2
0010b608  svc        #0xf
0010b60a  svc        #0xb
0010b60c  svc        #0x41
0010b60e  svc        #0x11
0010b610  svc        #6
0010b612  svc        #2
0010b614  svc        #0x41
0010b616  svc        #0x40
0010b618  svc        #0x40
0010b61a  svc        #0x42
0010b61c  svc        #0x40
0010b61e  svc        #0x10
0010b620  svc        #7
0010b622  svc        #9
0010b624  svc        #0xa
0010b626  svc        #8
0010b628  svc        #1
0010b62a  svc        #0x41
0010b62c  svc        #0x43
0010b62e  svc        #0x45
0010b630  svc        #0
0010b632  movs       r0, r0
0010b634  push       {r4, lr}
0010b636  ldr        r0, [pc, #0x34]
0010b638  ldrb       r0, [r0]
0010b63a  cbz        r0, #0x10b662
0010b63c  ldr        r0, [pc, #0x30]
0010b63e  ldrb       r0, [r0]
0010b640  cbz        r0, #0x10b64a
0010b642  movs       r0, #1
0010b644  ldr        r1, [pc, #0x2c]
0010b646  strb       r0, [r1]
0010b648  b          #0x10b662
0010b64a  movs       r0, #0
0010b64c  ldr        r1, [pc, #0x1c]
0010b64e  strb       r0, [r1]
0010b650  movs       r0, #1
0010b652  ldr        r1, [pc, #0x24]
0010b654  strb       r0, [r1]
0010b656  movs       r3, #2
0010b658  movs       r2, #0
0010b65a  mov        r1, r2
0010b65c  mov        r0, r2
0010b65e  bl         #0x10b630
0010b662  movs       r0, #0
0010b664  ldr        r1, [pc, #0x14]
0010b666  strb       r0, [r1]
0010b668  pop        {r4, pc}
0010b66a  movs       r0, r0
0010b66c  ldm        r3!, {r1, r2, r4, r6, r7}
0010b66e  movs       r0, r2
0010b670  ldm        r3!, {r2, r4, r5, r6, r7}
0010b672  movs       r0, r2
0010b674  ldm        r3!, {r1, r4, r6, r7}
0010b676  movs       r0, r2
0010b678  ldm        r3!, {r0, r2, r4, r6, r7}
0010b67a  movs       r0, r2
0010b67c  ldm        r3!, {r0, r1, r2, r4, r6, r7}
0010b67e  movs       r0, r2
0010b680  movs       r1, #0
0010b682  ldr        r2, [pc, #0x90]
0010b684  str        r1, [r2]
0010b686  ldr        r1, [pc, #0x90]
0010b688  ldr.w      r1, [r1, #0x108]
0010b68c  orr        r1, r1, #1
0010b690  adds       r2, r2, #4
0010b692  str        r1, [r2]
0010b694  movs       r1, #1
0010b696  ldr        r2, [pc, #0x80]
0010b698  str.w      r1, [r2, #0x14c]
0010b69c  movs       r0, #0
0010b69e  b          #0x10b6b0
0010b6a0  mov.w      r1, #0x1000
0010b6a4  ldr        r3, [pc, #0x70]
0010b6a6  add.w      r2, r3, r0, lsl #2
0010b6aa  str.w      r1, [r2, #0x160]
0010b6ae  adds       r0, r0, #1
0010b6b0  cmp        r0, #0x10
0010b6b2  blo        #0x10b6a0
0010b6b4  movs       r0, #0
0010b6b6  b          #0x10b6c6
0010b6b8  movs       r1, #0
0010b6ba  ldr        r3, [pc, #0x5c]
0010b6bc  add.w      r2, r3, r0, lsl #2
0010b6c0  str.w      r1, [r2, #0x160]
0010b6c4  adds       r0, r0, #1
0010b6c6  cmp        r0, #0x10
0010b6c8  blo        #0x10b6b8
0010b6ca  mov.w      r1, #0x33333333
0010b6ce  ldr        r2, [pc, #0x44]
0010b6d0  adds       r2, #0x9c
0010b6d2  str        r1, [r2]
0010b6d4  ldr        r2, [pc, #0x40]
0010b6d6  str.w      r1, [r2, #0x1a4]
0010b6da  mov.w      r1, #0xf0f0f0f
0010b6de  ldr        r2, [pc, #0x34]
0010b6e0  adds       r2, #0xa4
0010b6e2  str        r1, [r2]
0010b6e4  movs       r1, #0
0010b6e6  adds       r2, r2, #4
0010b6e8  str        r1, [r2]
0010b6ea  ldr        r2, [pc, #0x30]
0010b6ec  strb       r1, [r2]
0010b6ee  ldr        r1, [pc, #0x30]
0010b6f0  ldrb       r1, [r1]
0010b6f2  adds       r1, r1, #1
0010b6f4  ldr        r2, [pc, #0x28]
0010b6f6  strb       r1, [r2]
0010b6f8  movs       r1, #0
0010b6fa  ldr        r2, [pc, #0x28]
0010b6fc  strb       r1, [r2]
0010b6fe  ldr        r2, [pc, #0x28]
0010b700  strb       r1, [r2]
0010b702  ldr        r2, [pc, #0x28]
0010b704  strh       r1, [r2]
0010b706  ldr        r2, [pc, #0x28]
0010b708  strh       r1, [r2]
0010b70a  ldr        r2, [pc, #0x28]
0010b70c  strh       r1, [r2]
0010b70e  ldr        r2, [pc, #0x28]
0010b710  strh       r1, [r2]
0010b712  bx         lr
0010b714  lsls       r4, r0, #4
0010b716  stm        r0!, {r2, r4}
0010b718  movs       r0, r0
0010b71a  stm        r0!, {r2, r4}
0010b71c  ldm        r3, {r2, r3, r4, r5, r7}
0010b71e  movs       r0, r2
0010b720  ldm        r3!, {r0, r1, r2, r4, r6, r7}
0010b722  movs       r0, r2
0010b724  ldm        r3, {r0, r1, r3, r4, r6, r7}
0010b726  movs       r0, r2
0010b728  ldm        r3, {r2, r3, r4, r6, r7}
0010b72a  movs       r0, r2
0010b72c  ldm        r3, {r1, r2, r3, r4, r6, r7}
0010b72e  movs       r0, r2
0010b730  ldm        r3!, {r5, r6, r7}
0010b732  movs       r0, r2
0010b734  ldm        r3!, {r1, r5, r6, r7}
0010b736  movs       r0, r2
0010b738  ldm        r3!, {r2, r5, r6, r7}
0010b73a  movs       r0, r2
0010b73c  push       {r3, r4, r5, lr}
0010b73e  movs       r3, #0xc
0010b740  movs       r2, #1
0010b742  mov.w      r1, #0x120000
0010b746  movs       r0, #0
0010b748  bl         #0x10b630
0010b74c  movs       r4, #0
0010b74e  b          #0x10b75c
0010b750  ldr        r0, [pc, #0x3c]
0010b752  ldrb       r0, [r0, r4]
0010b754  strb.w     r0, [sp, r4]
0010b758  adds       r0, r4, #1
0010b75a  uxtb       r4, r0
0010b75c  cmp        r4, #4
0010b75e  blt        #0x10b750
0010b760  movs       r3, #0xc
0010b762  movs       r2, #4
0010b764  mov.w      r1, #0x120000
0010b768  ldr        r0, [sp]
0010b76a  bl         #0x10b630
0010b76e  movs       r0, #1
0010b770  bl         #0x10c5e8
0010b774  mov.w      r2, #0x800
0010b778  mov.w      r1, #0x120000
0010b77c  movs       r0, #1
0010b77e  bl         #0x10c22c
0010b782  movs       r0, #1
0010b784  bl         #0x10c5e8
0010b788  movs       r0, #0
0010b78a  bl         #0x10aad4
0010b78e  pop        {r3, r4, r5, pc}
0010b790  lsls       r2, r7, #7
0010b792  movs       r2, r2
0010b794  push       {r4, lr}
0010b796  ldr        r0, [pc, #0x20]
0010b798  ldr        r0, [r0, #8]
0010b79a  cmp        r0, #0xb
0010b79c  bne        #0x10b7a2
0010b79e  ldr        r4, [pc, #0x1c]
0010b7a0  b          #0x10b7a4
0010b7a2  ldr        r4, [pc, #0x1c]
0010b7a4  ldr        r0, [pc, #0x10]
0010b7a6  ldr        r1, [r0, #8]
0010b7a8  mov        r0, r4
0010b7aa  bl         #0x10aaac
0010b7ae  movs       r0, #0
0010b7b0  bl         #0x10aad4
0010b7b4  pop        {r4, pc}
0010b7b6  movs       r0, r0
0010b7b8  blo        #0x10b854
0010b7ba  movs       r0, r2
0010b7bc  ldm        r6, {r2, r3, r5, r6}
0010b7be  movs       r0, r2
0010b7c0  ldm        r6, {r3, r4, r6}
0010b7c2  movs       r0, r2
0010b7c4  push       {r4, lr}
0010b7c6  movs       r0, #0xff
0010b7c8  ldr        r1, [pc, #0x18]
0010b7ca  strb       r0, [r1]
0010b7cc  movs       r0, #1
0010b7ce  ldr        r1, [pc, #0x18]
0010b7d0  strb       r0, [r1]
0010b7d2  ldr        r0, [pc, #0x18]
0010b7d4  ldr        r1, [r0, #8]
0010b7d6  ldr        r0, [pc, #0xc]
0010b7d8  bl         #0x10aaac
0010b7dc  movs       r0, #0
0010b7de  bl         #0x10aad4
0010b7e2  pop        {r4, pc}
0010b7e4  ldm        r3!, {r0, r1, r4, r6, r7}
0010b7e6  movs       r0, r2
0010b7e8  ldm        r3, {r3, r4, r5, r6, r7}
0010b7ea  movs       r0, r2
0010b7ec  blo        #0x10b888
0010b7ee  movs       r0, r2
0010b7f0  push       {r4, lr}
0010b7f2  bl         #0x10ae78
0010b7f6  pop        {r4, pc}
0010b7f8  push       {r4, lr}
0010b7fa  mov        r4, r0
0010b7fc  ldrb       r0, [r4, #1]
0010b7fe  cmp        r0, #0xff
0010b800  bne        #0x10b818
0010b802  ldrh       r0, [r4, #2]
0010b804  cbnz       r0, #0x10b818
0010b806  ldrh       r0, [r4, #4]
0010b808  cbnz       r0, #0x10b818
0010b80a  ldrh       r0, [r4, #6]
0010b80c  cbnz       r0, #0x10b818
0010b80e  bl         #0x10c414
0010b812  bl         #0x10ac84
0010b816  b          #0x10b81e
0010b818  movs       r0, #0
0010b81a  bl         #0x10ac24
0010b81e  pop        {r4, pc}
0010b820  mov        r1, r0
0010b822  ldr        r0, [pc, #0x18]
0010b824  ldrb       r0, [r0]
0010b826  cbnz       r0, #0x10b82c
0010b828  movs       r0, #0
0010b82a  bx         lr
0010b82c  ldr        r0, [pc, #0x10]
0010b82e  ldrb       r0, [r0]
0010b830  cmp        r0, #3
0010b832  bne        #0x10b838
0010b834  subs       r0, r1, #3
0010b836  b          #0x10b82a
0010b838  subs       r0, r1, #2
0010b83a  b          #0x10b82a
0010b83c  ldm        r3!, {r1, r6, r7}
0010b83e  movs       r0, r2
0010b840  ldm        r3, {r0, r1, r2, r3, r6, r7}
0010b842  movs       r0, r2
0010b844  push       {r4, lr}
0010b846  mov        r4, r0
0010b848  ldrb       r0, [r4, #1]
0010b84a  cmp        r0, #0xfe
0010b84c  bne        #0x10b86a
0010b84e  ldrh       r0, [r4, #2]
0010b850  cbnz       r0, #0x10b86a
0010b852  ldrh       r0, [r4, #4]
0010b854  cbnz       r0, #0x10b86a
0010b856  ldrh       r0, [r4, #6]
0010b858  cmp        r0, #1
0010b85a  bne        #0x10b86a
0010b85c  ldrb       r2, [r4, #6]
0010b85e  movs       r3, #1
0010b860  mov        r1, r3
0010b862  ldr        r0, [pc, #0x10]
0010b864  bl         #0x10b344
0010b868  b          #0x10b870
0010b86a  movs       r0, #0
0010b86c  bl         #0x10ac24
0010b870  pop        {r4, pc}
0010b872  movs       r0, r0
0010b874  ldm        r3, {r0, r2, r3, r4, r6, r7}
0010b876  movs       r0, r2
0010b878  push       {r4, lr}
0010b87a  ldr        r0, [pc, #0x28]
0010b87c  ldrb       r0, [r0]
0010b87e  cmp        r0, #1
0010b880  bne        #0x10b886
0010b882  ldr        r1, [pc, #0x24]
0010b884  strb       r0, [r1]
0010b886  ldr        r0, [pc, #0x24]
0010b888  ldrb       r0, [r0, #0xd]
0010b88a  cbnz       r0, #0x10b890
0010b88c  ldr        r4, [pc, #0x20]
0010b88e  b          #0x10b892
0010b890  ldr        r4, [pc, #0x20]
0010b892  ldr        r0, [pc, #0x18]
0010b894  ldr        r1, [r0, #8]
0010b896  mov        r0, r4
0010b898  bl         #0x10aaac
0010b89c  movs       r0, #0
0010b89e  bl         #0x10aad4
0010b8a2  pop        {r4, pc}
0010b8a4  ldm        r3, {r0, r1, r3, r5, r6, r7}
0010b8a6  movs       r0, r2
0010b8a8  ldm        r3, {r0, r3, r5, r6, r7}
0010b8aa  movs       r0, r2
0010b8ac  blo        #0x10b948
0010b8ae  movs       r0, r2
0010b8b0  ldm        r4, {r4, r6}
0010b8b2  movs       r0, r2
0010b8b4  ldm        r4, {r2, r4}
0010b8b6  movs       r0, r2
0010b8b8  push       {r4, lr}
0010b8ba  ldr        r0, [pc, #0x28]
0010b8bc  ldr        r0, [r0, #8]
0010b8be  cmp        r0, #0xd
0010b8c0  bls        #0x10b8d2
0010b8c2  ldr        r0, [pc, #0x20]
0010b8c4  ldr        r0, [r0, #8]
0010b8c6  subs       r0, #0xd
0010b8c8  ldr        r1, [pc, #0x1c]
0010b8ca  str        r0, [r1, #8]
0010b8cc  movs       r0, #0xd
0010b8ce  ldr        r1, [pc, #0x14]
0010b8d0  str        r0, [r1, #8]
0010b8d2  ldr        r0, [pc, #0x10]
0010b8d4  ldr        r1, [r0, #8]
0010b8d6  ldr        r0, [pc, #0x14]
0010b8d8  bl         #0x10aaac
0010b8dc  movs       r0, #0
0010b8de  bl         #0x10aad4
0010b8e2  pop        {r4, pc}
0010b8e4  blo        #0x10b980
0010b8e6  movs       r0, r2
0010b8e8  ldm        r4!, {r2}
0010b8ea  movs       r0, r2
0010b8ec  ldm        r6!, {r2, r3, r5}
0010b8ee  movs       r0, r2
0010b8f0  push       {r4, lr}
0010b8f2  movs       r0, #0
0010b8f4  bl         #0x10aad4
0010b8f8  pop        {r4, pc}
0010b8fa  movs       r0, r0
0010b8fc  push       {r4, r5, r6, lr}
0010b8fe  movs       r5, #0
0010b900  movs       r6, #0
0010b902  ldr        r0, [pc, #0x90]
0010b904  ldrb       r0, [r0, #0xd]
0010b906  cbnz       r0, #0x10b90e
0010b908  movs       r6, #1
0010b90a  ldr        r4, [pc, #0x8c]
0010b90c  b          #0x10b956
0010b90e  ldr        r0, [pc, #0x84]
0010b910  ldrb       r0, [r0, #0xd]
0010b912  cmp        r0, #1
0010b914  bne        #0x10b920
0010b916  ldr        r0, [pc, #0x84]
0010b918  ldrb       r0, [r0]
0010b91a  cbz        r0, #0x10b956
0010b91c  movs       r5, #1
0010b91e  b          #0x10b956
0010b920  ldr        r0, [pc, #0x70]
0010b922  ldrb       r0, [r0, #0xd]
0010b924  cmp        r0, #2
0010b926  bne        #0x10b938
0010b928  ldr        r0, [pc, #0x74]
0010b92a  ldrb       r0, [r0]
0010b92c  cbz        r0, #0x10b938
0010b92e  ldr        r0, [pc, #0x74]
0010b930  ldrb       r0, [r0]
0010b932  cbnz       r0, #0x10b956
0010b934  movs       r5, #1
0010b936  b          #0x10b956
0010b938  ldr        r0, [pc, #0x58]
0010b93a  ldrb       r0, [r0, #0xd]
0010b93c  cmp        r0, #3
0010b93e  bge        #0x10b94e
0010b940  ldr        r0, [pc, #0x50]
0010b942  ldrb       r0, [r0, #0xd]
0010b944  cmp        r0, #2
0010b946  bne        #0x10b956
0010b948  ldr        r0, [pc, #0x54]
0010b94a  ldrb       r0, [r0]
0010b94c  cbnz       r0, #0x10b956
0010b94e  ldr        r0, [pc, #0x58]
0010b950  ldrb       r0, [r0]
0010b952  cbz        r0, #0x10b956
0010b954  movs       r5, #1
0010b956  cbnz       r6, #0x10b980
0010b958  cmp        r5, #1
0010b95a  bne        #0x10b968
0010b95c  movs       r0, #0x80
0010b95e  ldr        r1, [pc, #0x4c]
0010b960  strb       r0, [r1, #3]
0010b962  ldr        r1, [pc, #0x4c]
0010b964  strb       r0, [r1, #3]
0010b966  b          #0x10b972
0010b968  movs       r0, #0
0010b96a  ldr        r1, [pc, #0x40]
0010b96c  strb       r0, [r1, #3]
0010b96e  ldr        r1, [pc, #0x40]
0010b970  strb       r0, [r1, #3]
0010b972  ldr        r0, [pc, #0x20]
0010b974  ldrb       r0, [r0, #0x11]
0010b976  cmp        r0, #0x3f
0010b978  bne        #0x10b97e
0010b97a  ldr        r4, [pc, #0x34]
0010b97c  b          #0x10b980
0010b97e  ldr        r4, [pc, #0x2c]
0010b980  ldr        r0, [pc, #0x10]
0010b982  ldr        r1, [r0, #8]
0010b984  mov        r0, r4
0010b986  bl         #0x10aaac
0010b98a  movs       r0, #0
0010b98c  bl         #0x10aad4
0010b990  pop        {r4, r5, r6, pc}
0010b992  movs       r0, r0
0010b994  blo        #0x10ba30
0010b996  movs       r0, r2
0010b998  ldm        r6!, {r2, r5}
0010b99a  movs       r0, r2
0010b99c  ldm        r3!, {r2, r4, r6, r7}
0010b99e  movs       r0, r2
0010b9a0  ldm        r3, {r0, r3, r6, r7}
0010b9a2  movs       r0, r2
0010b9a4  ldm        r3, {r0, r1, r3, r6, r7}
0010b9a6  movs       r0, r2
0010b9a8  ldm        r3, {r0, r1, r2, r3, r4, r5, r6, r7}
0010b9aa  movs       r0, r2
0010b9ac  ldm        r5!, {r4, r6}
0010b9ae  movs       r0, r2
0010b9b0  ldm        r5, {r5, r6}
0010b9b2  movs       r0, r2
0010b9b4  push       {r4, lr}
0010b9b6  movs       r0, #5
0010b9b8  bl         #0x10aad4
0010b9bc  pop        {r4, pc}
0010b9be  movs       r0, r0
0010b9c0  push       {r4, lr}
0010b9c2  ldr        r0, [pc, #0x1c]
0010b9c4  ldrb       r0, [r0, #0x13]
0010b9c6  cbnz       r0, #0x10b9d0
0010b9c8  movs       r0, #1
0010b9ca  ldr        r1, [pc, #0x18]
0010b9cc  strb       r0, [r1]
0010b9ce  b          #0x10b9d6
0010b9d0  movs       r0, #0
0010b9d2  ldr        r1, [pc, #0x10]
0010b9d4  strb       r0, [r1]
0010b9d6  movs       r0, #0
0010b9d8  bl         #0x10aad4
0010b9dc  pop        {r4, pc}
0010b9de  movs       r0, r0
0010b9e0  blo        #0x10ba7c
0010b9e2  movs       r0, r2
0010b9e4  ldm        r3, {r0, r2, r3, r6, r7}
0010b9e6  movs       r0, r2
0010b9e8  push       {r4, lr}
0010b9ea  ldr        r0, [pc, #0x28]
0010b9ec  ldr        r1, [pc, #0x28]
0010b9ee  str        r0, [r1]
0010b9f0  ldr        r0, [pc, #0x28]
0010b9f2  ldr        r1, [pc, #0x2c]
0010b9f4  str        r0, [r1]
0010b9f6  ldr        r0, [pc, #0x2c]
0010b9f8  ldr        r1, [pc, #0x2c]
0010b9fa  str        r0, [r1]
0010b9fc  ldr        r0, [pc, #0x2c]
0010b9fe  ldr        r1, [pc, #0x30]
0010ba00  str        r0, [r1]
0010ba02  ldr        r0, [pc, #0x30]
0010ba04  ldr        r1, [pc, #0x30]
0010ba06  str        r0, [r1]
0010ba08  ldr        r0, [pc, #0x30]
0010ba0a  ldr        r1, [pc, #0x34]
0010ba0c  str        r0, [r1]
0010ba0e  bl         #0x10a9b8
0010ba12  pop        {r4, pc}
0010ba14  ldm        r4, {r2, r4, r7}
0010ba16  movs       r0, r2
0010ba18  ldm        r5, {r3, r4, r5}
0010ba1a  movs       r0, r2
0010ba1c  ldm        r4, {r2, r3, r4, r7}
0010ba1e  movs       r0, r2
0010ba20  ldm        r5, {r2, r3, r4, r5}
0010ba22  movs       r0, r2
0010ba24  ldm        r4!, {r2, r5, r7}
0010ba26  movs       r0, r2
0010ba28  ldm        r5!, {r6}
0010ba2a  movs       r0, r2
0010ba2c  ldm        r4!, {r2, r3, r5, r7}
0010ba2e  movs       r0, r2
0010ba30  ldm        r5!, {r2, r6}
0010ba32  movs       r0, r2
0010ba34  ldm        r4, {r2, r4, r5, r7}
0010ba36  movs       r0, r2
0010ba38  ldm        r5!, {r3, r6}
0010ba3a  movs       r0, r2
0010ba3c  ldm        r4!, {r2, r3, r7}
0010ba3e  movs       r0, r2
0010ba40  ldm        r5!, {r2, r3, r6}
0010ba42  movs       r0, r2
0010ba44  push       {r4, lr}
0010ba46  ldr        r0, [pc, #0x28]
0010ba48  ldr        r0, [r0, #8]
0010ba4a  cmp        r0, #0x1c
0010ba4c  bls        #0x10ba5e
0010ba4e  ldr        r0, [pc, #0x20]
0010ba50  ldr        r0, [r0, #8]
0010ba52  subs       r0, #0x1c
0010ba54  ldr        r1, [pc, #0x1c]
0010ba56  str        r0, [r1, #8]
0010ba58  movs       r0, #0x1c
0010ba5a  ldr        r1, [pc, #0x14]
0010ba5c  str        r0, [r1, #8]
0010ba5e  ldr        r0, [pc, #0x10]
0010ba60  ldr        r1, [r0, #8]
0010ba62  ldr        r0, [pc, #0x14]
0010ba64  bl         #0x10aaac
0010ba68  movs       r0, #0
0010ba6a  bl         #0x10aad4
0010ba6e  pop        {r4, pc}
0010ba70  blo        #0x10bb0c
0010ba72  movs       r0, r2
0010ba74  ldm        r4!, {r2}
0010ba76  movs       r0, r2
0010ba78  ldm        r6!, {r2, r3, r4, r5}
0010ba7a  movs       r0, r2
0010ba7c  push       {r4, lr}
0010ba7e  ldr        r0, [pc, #0x40]
0010ba80  ldr        r1, [pc, #0x40]
0010ba82  str        r0, [r1]
0010ba84  ldr        r0, [pc, #0x40]
0010ba86  ldr        r1, [pc, #0x44]
0010ba88  str        r0, [r1]
0010ba8a  ldr        r0, [pc, #0x44]
0010ba8c  ldr        r1, [pc, #0x44]
0010ba8e  str        r0, [r1]
0010ba90  ldr        r0, [pc, #0x44]
0010ba92  ldr        r1, [pc, #0x48]
0010ba94  str        r0, [r1]
0010ba96  ldr        r0, [pc, #0x48]
0010ba98  ldr        r1, [pc, #0x48]
0010ba9a  str        r0, [r1]
0010ba9c  ldr        r0, [pc, #0x48]
0010ba9e  ldr        r1, [pc, #0x4c]
0010baa0  str        r0, [r1]
0010baa2  ldr        r0, [pc, #0x4c]
0010baa4  ldr        r0, [r0, #8]
0010baa6  cmp        r0, #0x14
0010baa8  bls        #0x10baba
0010baaa  ldr        r0, [pc, #0x44]
0010baac  ldr        r0, [r0, #8]
0010baae  subs       r0, #0x14
0010bab0  ldr        r1, [pc, #0x40]
0010bab2  str        r0, [r1, #8]
0010bab4  movs       r0, #0x14
0010bab6  ldr        r1, [pc, #0x38]
0010bab8  str        r0, [r1, #8]
0010baba  bl         #0x10a9b8
0010babe  pop        {r4, pc}
0010bac0  ldm        r4, {r2, r3, r4, r5, r7}
0010bac2  movs       r0, r2
0010bac4  ldm        r5, {r3, r4, r5}
0010bac6  movs       r0, r2
0010bac8  ldm        r4, {r4, r6, r7}
0010baca  movs       r0, r2
0010bacc  ldm        r5, {r2, r3, r4, r5}
0010bace  movs       r0, r2
0010bad0  ldm        r4!, {r2, r5, r6, r7}
0010bad2  movs       r0, r2
0010bad4  ldm        r5!, {r6}
0010bad6  movs       r0, r2
0010bad8  ldm        r4, {r3, r4, r5, r6, r7}
0010bada  movs       r0, r2
0010badc  ldm        r5!, {r2, r6}
0010bade  movs       r0, r2
0010bae0  ldm        r5!, {r2, r3}
0010bae2  movs       r0, r2
0010bae4  ldm        r5!, {r3, r6}
0010bae6  movs       r0, r2
0010bae8  ldm        r4!, {r2, r3, r7}
0010baea  movs       r0, r2
0010baec  ldm        r5!, {r2, r3, r6}
0010baee  movs       r0, r2
0010baf0  blo        #0x10bb8c
0010baf2  movs       r0, r2
0010baf4  ldm        r4!, {r2}
0010baf6  movs       r0, r2
0010baf8  push       {r4, lr}
0010bafa  ldr        r0, [pc, #0x28]
0010bafc  ldr        r0, [r0, #8]
0010bafe  cmp        r0, #0x18
0010bb00  bls        #0x10bb12
0010bb02  ldr        r0, [pc, #0x20]
0010bb04  ldr        r0, [r0, #8]
0010bb06  subs       r0, #0x18
0010bb08  ldr        r1, [pc, #0x1c]
0010bb0a  str        r0, [r1, #8]
0010bb0c  movs       r0, #0x18
0010bb0e  ldr        r1, [pc, #0x14]
0010bb10  str        r0, [r1, #8]
0010bb12  ldr        r0, [pc, #0x10]
0010bb14  ldr        r1, [r0, #8]
0010bb16  ldr        r0, [pc, #0x14]
0010bb18  bl         #0x10aaac
0010bb1c  movs       r0, #0
0010bb1e  bl         #0x10aad4
0010bb22  pop        {r4, pc}
0010bb24  blo        #0x10bbc0
0010bb26  movs       r0, r2
0010bb28  ldm        r4!, {r2}
0010bb2a  movs       r0, r2
0010bb2c  ldm        r6!, {r2, r3}
0010bb2e  movs       r0, r2
0010bb30  push       {r4, lr}
0010bb32  movs       r0, #0
0010bb34  ldr        r1, [pc, #0x48]
0010bb36  strb       r0, [r1]
0010bb38  ldr        r0, [pc, #0x48]
0010bb3a  ldrb       r0, [r0]
0010bb3c  cmp        r0, #6
0010bb3e  bhs        #0x10bb62
0010bb40  tbb        [pc, r0]
0010bb44  lsls       r3, r0, #0x14
0010bb46  lsrs       r7, r0, #4
0010bb48  lsrs       r3, r1, #0x14
0010bb4a  ldr        r4, [pc, #0x3c]
0010bb4c  b          #0x10bb66
0010bb4e  ldr        r4, [pc, #0x3c]
0010bb50  b          #0x10bb66
0010bb52  ldr        r4, [pc, #0x3c]
0010bb54  b          #0x10bb66
0010bb56  ldr        r4, [pc, #0x3c]
0010bb58  b          #0x10bb66
0010bb5a  ldr        r4, [pc, #0x3c]
0010bb5c  b          #0x10bb66
0010bb5e  ldr        r4, [pc, #0x3c]
0010bb60  b          #0x10bb66
0010bb62  ldr        r4, [pc, #0x24]
0010bb64  nop        
0010bb66  nop        
0010bb68  ldr        r0, [pc, #0x34]
0010bb6a  ldr        r1, [r0, #8]
0010bb6c  mov        r0, r4
0010bb6e  bl         #0x10aaac
0010bb72  movs       r0, #0
0010bb74  bl         #0x10aad4
0010bb78  movs       r0, #0
0010bb7a  ldr        r1, [pc, #8]
0010bb7c  strb       r0, [r1]
0010bb7e  pop        {r4, pc}
0010bb80  ldm        r3, {r2, r3, r5, r6, r7}
0010bb82  movs       r0, r2
0010bb84  ldm        r3, {r1, r2, r3, r6, r7}
0010bb86  movs       r0, r2
0010bb88  ldm        r5!, {r2, r4, r7}
0010bb8a  movs       r0, r2
0010bb8c  ldm        r5, {r3, r5, r7}
0010bb8e  movs       r0, r2
0010bb90  ldm        r5, {r2, r3, r4, r5, r7}
0010bb92  movs       r0, r2
0010bb94  ldm        r5!, {r4, r6, r7}
0010bb96  movs       r0, r2
0010bb98  ldm        r5, {r2, r5, r6, r7}
0010bb9a  movs       r0, r2
0010bb9c  ldm        r5, {r3, r4, r5, r6, r7}
0010bb9e  movs       r0, r2
0010bba0  blo        #0x10bc3c
0010bba2  movs       r0, r2
0010bba4  ldr        r0, [pc, #0xa0]
0010bba6  ldr        r0, [r0]
0010bba8  and        r0, r0, #0x40
0010bbac  cbz        r0, #0x10bbb8
0010bbae  mov.w      r0, #0x200
0010bbb2  ldr        r1, [pc, #0x98]
0010bbb4  strh       r0, [r1]
0010bbb6  b          #0x10bbbe
0010bbb8  movs       r0, #0x40
0010bbba  ldr        r1, [pc, #0x90]
0010bbbc  strh       r0, [r1]
0010bbbe  ldr        r0, [pc, #0x8c]
0010bbc0  ldrh       r0, [r0]
0010bbc2  ldr        r1, [pc, #0x84]
0010bbc4  adds       r1, #0x60
0010bbc6  str        r0, [r1]
0010bbc8  ldr        r0, [pc, #0x80]
0010bbca  ldrh       r0, [r0]
0010bbcc  ldr        r1, [pc, #0x80]
0010bbce  str.w      r0, [r1, #0x184]
0010bbd2  ldr        r0, [pc, #0x74]
0010bbd4  adds       r0, #0xa0
0010bbd6  ldr        r0, [r0]
0010bbd8  movw       r1, #0x3003
0010bbdc  bics       r0, r1
0010bbde  ldr        r1, [pc, #0x70]
0010bbe0  str.w      r0, [r1, #0x1a0]
0010bbe4  mov        r0, r1
0010bbe6  ldr.w      r0, [r0, #0x1a0]
0010bbea  orr        r0, r0, #0x2000
0010bbee  str.w      r0, [r1, #0x1a0]
0010bbf2  mov        r0, r1
0010bbf4  ldr.w      r0, [r0, #0x1a8]
0010bbf8  and        r0, r0, #0xff00ff00
0010bbfc  str.w      r0, [r1, #0x1a8]
0010bc00  ldr        r0, [pc, #0x44]
0010bc02  adds       r0, #0xa8
0010bc04  ldr        r0, [r0]
0010bc06  ldr        r1, [pc, #0x4c]
0010bc08  orrs       r0, r1
0010bc0a  ldr        r1, [pc, #0x3c]
0010bc0c  adds       r1, #0xa8
0010bc0e  str        r0, [r1]
0010bc10  ldr        r0, [pc, #0x44]
0010bc12  ldr        r1, [pc, #0x3c]
0010bc14  str.w      r0, [r1, #0x1ac]
0010bc18  mov        r0, r1
0010bc1a  ldr.w      r0, [r0, #0x138]
0010bc1e  bic        r0, r0, #0x20
0010bc22  str.w      r0, [r1, #0x138]
0010bc26  mov        r0, r1
0010bc28  ldr.w      r0, [r0, #0x138]
0010bc2c  orr        r0, r0, #0x10000
0010bc30  str.w      r0, [r1, #0x138]
0010bc34  mov        r0, r1
0010bc36  ldr.w      r0, [r0, #0x104]
0010bc3a  orr        r0, r0, #0x80
0010bc3e  ldr        r1, [pc, #8]
0010bc40  adds       r1, r1, #4
0010bc42  str        r0, [r1]
0010bc44  bx         lr
0010bc46  movs       r0, r0
0010bc48  lsls       r0, r0, #4
0010bc4a  stm        r0!, {r2, r4}
0010bc4c  ldm        r3!, {r1, r2, r5, r6, r7}
0010bc4e  movs       r0, r2
0010bc50  movs       r0, r0
0010bc52  stm        r0!, {r2, r4}
0010bc54  movs       r1, r2
0010bc56  movs       r2, r0
0010bc58  lsls       r6, r4, #0x18
0010bc5a  movs       r2, r4
0010bc5c  push       {r2, r3, r4, lr}
0010bc5e  mov.w      r4, #0x120000
0010bc62  movs       r3, #0
0010bc64  movs       r2, #7
0010bc66  movs       r1, #2
0010bc68  mov        r0, r4
0010bc6a  bl         #0x10afa8
0010bc6e  ldrh       r0, [r4]
0010bc70  strh.w     r0, [sp]
0010bc74  ldrb       r0, [r4, #2]
0010bc76  strb.w     r0, [sp, #2]
0010bc7a  ldrb       r0, [r4, #3]
0010bc7c  strb.w     r0, [sp, #3]
0010bc80  ldrb       r0, [r4, #4]
0010bc82  strb.w     r0, [sp, #4]
0010bc86  ldrb       r0, [r4, #5]
0010bc88  strb.w     r0, [sp, #5]
0010bc8c  ldrb       r0, [r4, #6]
0010bc8e  strb.w     r0, [sp, #6]
0010bc92  movs       r3, #0x23
0010bc94  movs       r2, #0
0010bc96  mov        r1, r2
0010bc98  add        r0, sp, #4
0010bc9a  bl         #0x10b608
0010bc9e  movs       r3, #0x25
0010bca0  movs       r2, #0
0010bca2  mov        r1, r2
0010bca4  mov        r0, sp
0010bca6  bl         #0x10b608
0010bcaa  ldr        r0, [pc, #0x18]
0010bcac  ldr        r0, [r0]
0010bcae  cbz        r0, #0x10bcba
0010bcb0  mov        r1, sp
0010bcb2  add        r0, sp, #4
0010bcb4  ldr        r2, [pc, #0xc]
0010bcb6  ldr        r2, [r2]
0010bcb8  blx        r2
0010bcba  movs       r0, #0
0010bcbc  bl         #0x10aad4
0010bcc0  pop        {r2, r3, r4, pc}
0010bcc2  movs       r0, r0
0010bcc4  ldm        r5, {r2, r4, r5}
0010bcc6  movs       r0, r2
0010bcc8  push       {r3, r4, r5, lr}
0010bcca  ldr        r0, [pc, #0x134]
0010bccc  ldr        r0, [r0]
0010bcce  and        r5, r0, #0x40
0010bcd2  cbnz       r5, #0x10bcea
0010bcd4  movs       r0, #0x40
0010bcd6  ldr        r1, [pc, #0x12c]
0010bcd8  strh       r0, [r1, #4]
0010bcda  ldr        r1, [pc, #0x12c]
0010bcdc  strh       r0, [r1, #4]
0010bcde  lsls       r0, r0, #3
0010bce0  ldr        r1, [pc, #0x128]
0010bce2  strh       r0, [r1, #4]
0010bce4  ldr        r1, [pc, #0x128]
0010bce6  strh       r0, [r1, #4]
0010bce8  b          #0x10bd00
0010bcea  mov.w      r0, #0x200
0010bcee  ldr        r1, [pc, #0x114]
0010bcf0  strh       r0, [r1, #4]
0010bcf2  ldr        r1, [pc, #0x114]
0010bcf4  strh       r0, [r1, #4]
0010bcf6  movs       r0, #0x40
0010bcf8  ldr        r1, [pc, #0x110]
0010bcfa  strh       r0, [r1, #4]
0010bcfc  ldr        r1, [pc, #0x110]
0010bcfe  strh       r0, [r1, #4]
0010bd00  ldr        r0, [pc, #0x110]
0010bd02  ldrb       r0, [r0]
0010bd04  cmp        r0, #0
0010bd06  bne        #0x10bdfc
0010bd08  movs       r0, #1
0010bd0a  ldr        r1, [pc, #0x108]
0010bd0c  strb       r0, [r1]
0010bd0e  ldr        r0, [pc, #0x108]
0010bd10  ldrb       r0, [r0]
0010bd12  cbnz       r0, #0x10bd3c
0010bd14  movs       r3, #0x1b
0010bd16  movs       r2, #1
0010bd18  movs       r1, #0x4f
0010bd1a  mov        r0, sp
0010bd1c  bl         #0x10b608
0010bd20  ldrb.w     r0, [sp]
0010bd24  cmp        r0, #2
0010bd26  beq        #0x10bd30
0010bd28  ldrb.w     r0, [sp]
0010bd2c  cmp        r0, #1
0010bd2e  bne        #0x10bd3c
0010bd30  movs       r3, #0x1b
0010bd32  movs       r2, #0x10
0010bd34  movs       r1, #0x50
0010bd36  ldr        r0, [pc, #0xe4]
0010bd38  bl         #0x10b608
0010bd3c  movs       r1, #0x28
0010bd3e  ldr        r0, [pc, #0xdc]
0010bd40  subs       r0, r0, #2
0010bd42  bl         #0x10a994
0010bd46  mov        r4, r0
0010bd48  cbz        r4, #0x10bd66
0010bd4a  movs       r0, #2
0010bd4c  add.w      r0, r0, r4, lsl #1
0010bd50  ldr        r1, [pc, #0xc8]
0010bd52  subs       r1, r1, #4
0010bd54  strb       r0, [r1]
0010bd56  movs       r0, #3
0010bd58  strb       r0, [r1, #1]
0010bd5a  mov        r1, r4
0010bd5c  ldr        r0, [pc, #0xbc]
0010bd5e  subs       r0, r0, #2
0010bd60  bl         #0x10a96c
0010bd64  b          #0x10bd6c
0010bd66  movs       r0, #0
0010bd68  ldr        r1, [pc, #0xb4]
0010bd6a  strb       r0, [r1, #0x10]
0010bd6c  ldr        r0, [pc, #0xb4]
0010bd6e  ldr        r0, [r0, #0x1c]
0010bd70  orr        r0, r0, #1
0010bd74  ldr        r1, [pc, #0xac]
0010bd76  str        r0, [r1, #0x1c]
0010bd78  ldr        r0, [pc, #0xac]
0010bd7a  ldrb       r0, [r0, #2]
0010bd7c  cbz        r0, #0x10bd8c
0010bd7e  movs       r1, #4
0010bd80  ldr        r0, [pc, #0xa4]
0010bd82  adds       r0, r0, #2
0010bd84  bl         #0x10a928
0010bd88  ldr        r1, [pc, #0x94]
0010bd8a  strh       r0, [r1, #8]
0010bd8c  ldr        r0, [pc, #0x9c]
0010bd8e  ldrb       r0, [r0, #2]
0010bd90  cbz        r0, #0x10bda0
0010bd92  movs       r1, #4
0010bd94  ldr        r0, [pc, #0x94]
0010bd96  adds       r0, r0, #2
0010bd98  bl         #0x10a928
0010bd9c  ldr        r1, [pc, #0x80]
0010bd9e  strh       r0, [r1, #0xa]
0010bda0  ldr        r0, [pc, #0x80]
0010bda2  ldr        r0, [r0, #0x1c]
0010bda4  orr        r0, r0, #1
0010bda8  ldr        r1, [pc, #0x78]
0010bdaa  str        r0, [r1, #0x1c]
0010bdac  movs       r1, #8
0010bdae  ldr        r0, [pc, #0x80]
0010bdb0  bl         #0x10a994
0010bdb4  mov        r4, r0
0010bdb6  movs       r0, #2
0010bdb8  add.w      r0, r0, r4, lsl #1
0010bdbc  ldr        r1, [pc, #0x70]
0010bdbe  subs       r1, r1, #2
0010bdc0  strb       r0, [r1]
0010bdc2  movs       r0, #3
0010bdc4  strb       r0, [r1, #1]
0010bdc6  mov        r1, r4
0010bdc8  ldr        r0, [pc, #0x64]
0010bdca  bl         #0x10a96c
0010bdce  ldr        r0, [pc, #0x54]
0010bdd0  ldr        r0, [r0, #0x1c]
0010bdd2  orr        r0, r0, #1
0010bdd6  ldr        r1, [pc, #0x4c]
0010bdd8  str        r0, [r1, #0x1c]
0010bdda  movs       r1, #0x10
0010bddc  ldr        r0, [pc, #0x54]
0010bdde  bl         #0x10a994
0010bde2  mov        r4, r0
0010bde4  movs       r0, #2
0010bde6  add.w      r0, r0, r4, lsl #1
0010bdea  ldr        r1, [pc, #0x48]
0010bdec  subs       r1, r1, #2
0010bdee  strb       r0, [r1]
0010bdf0  movs       r0, #3
0010bdf2  strb       r0, [r1, #1]
0010bdf4  mov        r1, r4
0010bdf6  ldr        r0, [pc, #0x3c]
0010bdf8  bl         #0x10a96c
0010bdfc  pop        {r3, r4, r5, pc}
0010bdfe  movs       r0, r0
0010be00  lsls       r0, r0, #4
0010be02  stm        r0!, {r2, r4}
0010be04  ldm        r6!, {r2, r3, r4, r7}
0010be06  movs       r0, r2
0010be08  ldm        r6!, {r0, r1, r5, r7}
0010be0a  movs       r0, r2
0010be0c  ldm        r6, {r1, r2, r6, r7}
0010be0e  movs       r0, r2
0010be10  ldm        r6, {r0, r2, r3, r6, r7}
0010be12  movs       r0, r2
0010be14  ldm        r7, {r1, r5, r7}
0010be16  movs       r0, r2
0010be18  .data      ; 00cc
0010be1a  movs       r0, r2
0010be1c  ldm        r7!, {r4}
0010be1e  movs       r0, r2
0010be20  ldm        r6, {r3, r4, r5, r6}
0010be22  movs       r0, r2
0010be24  movs       r0, r0
0010be26  stm        r0!, {r0, r1}
0010be28  ldm        r7, {r1, r2, r4, r7}
0010be2a  movs       r0, r2
0010be2c  ldm        r7, {r2, r3, r4, r7}
0010be2e  movs       r0, r2
0010be30  ldm        r6, {r1, r3, r4, r6, r7}
0010be32  movs       r0, r2
0010be34  ldm        r6, {r2, r3, r5, r6, r7}
0010be36  movs       r0, r2
0010be38  push       {r4, lr}
0010be3a  ldr        r0, [pc, #0x18]
0010be3c  ldrb       r0, [r0, #0x13]
0010be3e  cmp        r0, #2
0010be40  bne        #0x10be4c
0010be42  movs       r0, #1
0010be44  ldr        r1, [pc, #0x10]
0010be46  strb       r0, [r1]
0010be48  ldr        r1, [pc, #0x10]
0010be4a  strb       r0, [r1]
0010be4c  movs       r0, #0
0010be4e  bl         #0x10aad4
0010be52  pop        {r4, pc}
0010be54  blo        #0x10bef0
0010be56  movs       r0, r2
0010be58  ldm        r3!, {r0, r4, r6, r7}
0010be5a  movs       r0, r2
0010be5c  ldm        r3!, {r1, r4, r6, r7}
0010be5e  movs       r0, r2
0010be60  push       {r4, lr}
0010be62  movs       r4, #0
0010be64  ldr        r0, [pc, #0xc8]
0010be66  ldrb       r0, [r0]
0010be68  cmp        r0, #0xff
0010be6a  beq        #0x10bf28
0010be6c  ldr        r0, [pc, #0xc4]
0010be6e  ldrb       r0, [r0, #0xd]
0010be70  cbnz       r0, #0x10be84
0010be72  ldr        r0, [pc, #0xc4]
0010be74  ldrb       r0, [r0]
0010be76  cmp        r0, #0
0010be78  bne        #0x10bf28
0010be7a  movs       r0, #0x80
0010be7c  ldr        r1, [pc, #0xb8]
0010be7e  strb       r0, [r1]
0010be80  movs       r4, #4
0010be82  b          #0x10bf28
0010be84  ldr        r0, [pc, #0xac]
0010be86  ldrb       r0, [r0, #0xd]
0010be88  cmp        r0, #2
0010be8a  bne        #0x10beac
0010be8c  ldr        r0, [pc, #0xac]
0010be8e  ldrb       r0, [r0]
0010be90  cmp        r0, #1
0010be92  bne        #0x10beac
0010be94  ldr        r0, [pc, #0xa8]
0010be96  ldrb       r0, [r0]
0010be98  cmp        r0, #3
0010be9a  bne        #0x10bf28
0010be9c  movs       r0, #0
0010be9e  ldr        r1, [pc, #0xa0]
0010bea0  strb       r0, [r1]
0010bea2  movs       r0, #1
0010bea4  ldr        r1, [pc, #0x9c]
0010bea6  strb       r0, [r1]
0010bea8  movs       r4, #3
0010beaa  b          #0x10bf28
0010beac  ldr        r0, [pc, #0x84]
0010beae  ldrb       r0, [r0, #0xd]
0010beb0  cmp        r0, #2
0010beb2  bne        #0x10beba
0010beb4  ldr        r0, [pc, #0x84]
0010beb6  ldrb       r0, [r0]
0010beb8  cbz        r0, #0x10bec2
0010beba  ldr        r0, [pc, #0x78]
0010bebc  ldrb       r0, [r0, #0xd]
0010bebe  cmp        r0, #3
0010bec0  blt        #0x10bf28
0010bec2  ldr        r0, [pc, #0x84]
0010bec4  ldr        r1, [pc, #0x84]
0010bec6  ldrb       r1, [r1]
0010bec8  ldrb       r0, [r0, r1]
0010beca  cbz        r0, #0x10bed6
0010becc  ldr        r0, [pc, #0x80]
0010bece  ldr        r1, [pc, #0x7c]
0010bed0  ldrb       r1, [r1]
0010bed2  ldrb       r0, [r0, r1]
0010bed4  cbz        r0, #0x10beea
0010bed6  ldr        r0, [pc, #0x7c]
0010bed8  ldr        r1, [pc, #0x70]
0010beda  ldrb       r1, [r1]
0010bedc  ldrb       r0, [r0, r1]
0010bede  cbnz       r0, #0x10beea
0010bee0  movs       r0, #1
0010bee2  ldr        r1, [pc, #0x74]
0010bee4  ldr        r2, [pc, #0x64]
0010bee6  ldrb       r2, [r2]
0010bee8  strb       r0, [r1, r2]
0010beea  ldr        r0, [pc, #0x70]
0010beec  ldr        r1, [pc, #0x5c]
0010beee  ldrb       r1, [r1]
0010bef0  ldrb       r0, [r0, r1]
0010bef2  cmp        r0, #2
0010bef4  bne        #0x10bf04
0010bef6  movs       r4, #3
0010bef8  movs       r1, #0
0010befa  ldr        r0, [pc, #0x60]
0010befc  ldr        r2, [pc, #0x4c]
0010befe  ldrb       r2, [r2]
0010bf00  strb       r1, [r0, r2]
0010bf02  b          #0x10bf28
0010bf04  ldr        r0, [pc, #0x40]
0010bf06  ldr        r1, [pc, #0x44]
0010bf08  ldrb       r1, [r1]
0010bf0a  ldrb       r0, [r0, r1]
0010bf0c  cbnz       r0, #0x10bf26
0010bf0e  movs       r4, #4
0010bf10  ldr        r0, [pc, #0x48]
0010bf12  ldr        r1, [pc, #0x38]
0010bf14  ldrb       r1, [r1]
0010bf16  ldrb       r0, [r0, r1]
0010bf18  cbnz       r0, #0x10bf28
0010bf1a  movs       r1, #1
0010bf1c  ldr        r0, [pc, #0x3c]
0010bf1e  ldr        r2, [pc, #0x2c]
0010bf20  ldrb       r2, [r2]
0010bf22  strb       r1, [r0, r2]
0010bf24  b          #0x10bf28
0010bf26  movs       r4, #0
0010bf28  mov        r0, r4
0010bf2a  bl         #0x10aad4
0010bf2e  pop        {r4, pc}
0010bf30  ldm        r3, {r0, r1, r2, r3, r5, r6, r7}
0010bf32  movs       r0, r2
0010bf34  blo        #0x10bfd0
0010bf36  movs       r0, r2
0010bf38  ldm        r3!, {r4, r5, r6, r7}
0010bf3a  movs       r0, r2
0010bf3c  ldm        r3, {r0, r3, r6, r7}
0010bf3e  movs       r0, r2
0010bf40  ldm        r3!, {r0, r4, r5, r6, r7}
0010bf42  movs       r0, r2
0010bf44  ldm        r3, {r0, r1, r3, r6, r7}
0010bf46  movs       r0, r2
0010bf48  ldm        r3!, {r2, r6, r7}
0010bf4a  movs       r0, r2
0010bf4c  ldm        r3!, {r0, r1, r6, r7}
0010bf4e  movs       r0, r2
0010bf50  ldm        r3!, {r1, r2, r6, r7}
0010bf52  movs       r0, r2
0010bf54  ldm        r5, {r5}
0010bf56  movs       r0, r2
0010bf58  ldm        r5, {r3, r5}
0010bf5a  movs       r0, r2
0010bf5c  ldm        r3, {r0, r1, r2, r3, r4, r5, r7}
0010bf5e  movs       r0, r2
0010bf60  push       {r4, lr}
0010bf62  movs       r0, #0
0010bf64  bl         #0x10aad4
0010bf68  pop        {r4, pc}
0010bf6a  movs       r0, r0
0010bf6c  ldr        r0, [pc, #0xc]
0010bf6e  ldr        r0, [r0]
0010bf70  orr        r0, r0, #1
0010bf74  ldr        r1, [pc, #8]
0010bf76  str.w      r0, [r1, #0x120]
0010bf7a  bx         lr
0010bf7c  lsls       r0, r4, #4
0010bf7e  stm        r0!, {r2, r4}
0010bf80  movs       r0, r0
0010bf82  stm        r0!, {r2, r4}
0010bf84  push       {r4, r5, r6, lr}
0010bf86  movs       r0, #0
0010bf88  ldr        r1, [pc, #0x264]
0010bf8a  strb       r0, [r1]
0010bf8c  ldr        r1, [pc, #0x264]
0010bf8e  strb       r0, [r1]
0010bf90  ldr        r0, [pc, #0x264]
0010bf92  ldrb       r0, [r0]
0010bf94  cmp        r0, #1
0010bf96  bne        #0x10c084
0010bf98  movs       r0, #0
0010bf9a  ldr        r1, [pc, #0x25c]
0010bf9c  strb       r0, [r1]
0010bf9e  ldr        r0, [pc, #0x25c]
0010bfa0  bl         #0x10a8b8
0010bfa4  ldr        r1, [pc, #0x258]
0010bfa6  str        r0, [r1]
0010bfa8  ldr        r0, [pc, #0x250]
0010bfaa  adds       r0, r0, #4
0010bfac  bl         #0x10a8b8
0010bfb0  ldr        r1, [pc, #0x250]
0010bfb2  strh       r0, [r1]
0010bfb4  ldr        r0, [pc, #0x250]
0010bfb6  ldrb       r0, [r0]
0010bfb8  cmp        r0, #1
0010bfba  bne        #0x10c026
0010bfbc  mov        r0, r1
0010bfbe  ldrh       r0, [r0]
0010bfc0  movw       r1, #0xffff
0010bfc4  and.w      r0, r1, r0, lsl #1
0010bfc8  ldr        r1, [pc, #0x238]
0010bfca  strh       r0, [r1]
0010bfcc  ldr        r0, [pc, #0x22c]
0010bfce  subs       r0, #0x13
0010bfd0  ldrb       r0, [r0, #0x12]
0010bfd2  cbnz       r0, #0x10bfe6
0010bfd4  ldr        r0, [pc, #0x234]
0010bfd6  ldr        r0, [r0]
0010bfd8  ldr        r1, [pc, #0x224]
0010bfda  ldr        r1, [r1]
0010bfdc  add.w      r0, r0, r1, lsl #1
0010bfe0  ldr        r1, [pc, #0x21c]
0010bfe2  str        r0, [r1]
0010bfe4  b          #0x10c080
0010bfe6  ldr        r0, [pc, #0x214]
0010bfe8  subs       r0, #0x13
0010bfea  ldrb       r0, [r0, #0x12]
0010bfec  cmp        r0, #1
0010bfee  bne        #0x10c008
0010bff0  ldr        r0, [pc, #0x21c]
0010bff2  ldr        r0, [r0, #8]
0010bff4  ldr        r1, [pc, #0x208]
0010bff6  ldr        r1, [r1]
0010bff8  add        r0, r1
0010bffa  ldr        r1, [pc, #0x210]
0010bffc  ldr        r1, [r1]
0010bffe  add.w      r0, r1, r0, lsl #1
0010c002  ldr        r1, [pc, #0x1fc]
0010c004  str        r0, [r1]
0010c006  b          #0x10c080
0010c008  ldr        r0, [pc, #0x204]
0010c00a  ldr        r0, [r0, #8]
0010c00c  ldr        r1, [pc, #0x1f0]
0010c00e  ldr        r1, [r1]
0010c010  add        r0, r1
0010c012  ldr        r1, [pc, #0x1fc]
0010c014  ldr        r1, [r1, #0xc]
0010c016  add        r0, r1
0010c018  ldr        r1, [pc, #0x1f0]
0010c01a  ldr        r1, [r1]
0010c01c  add.w      r0, r1, r0, lsl #1
0010c020  ldr        r1, [pc, #0x1dc]
0010c022  str        r0, [r1]
0010c024  b          #0x10c080
0010c026  ldr        r0, [pc, #0x1e0]
0010c028  ldrb       r0, [r0]
0010c02a  cmp        r0, #2
0010c02c  bne        #0x10c080
0010c02e  ldr        r0, [pc, #0x1cc]
0010c030  subs       r0, #0x13
0010c032  ldrb       r0, [r0, #0x12]
0010c034  cbnz       r0, #0x10c046
0010c036  ldr        r0, [pc, #0x1d4]
0010c038  ldr        r0, [r0]
0010c03a  ldr        r1, [pc, #0x1c4]
0010c03c  ldr        r1, [r1]
0010c03e  add        r0, r1
0010c040  ldr        r1, [pc, #0x1bc]
0010c042  str        r0, [r1]
0010c044  b          #0x10c080
0010c046  ldr        r0, [pc, #0x1b4]
0010c048  subs       r0, #0x13
0010c04a  ldrb       r0, [r0, #0x12]
0010c04c  cmp        r0, #1
0010c04e  bne        #0x10c066
0010c050  ldr        r0, [pc, #0x1b8]
0010c052  ldr        r0, [r0]
0010c054  ldr        r1, [pc, #0x1a8]
0010c056  ldr        r1, [r1]
0010c058  add        r0, r1
0010c05a  ldr        r1, [pc, #0x1b4]
0010c05c  ldr        r1, [r1, #8]
0010c05e  add        r0, r1
0010c060  ldr        r1, [pc, #0x19c]
0010c062  str        r0, [r1]
0010c064  b          #0x10c080
0010c066  ldr        r0, [pc, #0x1a4]
0010c068  ldr        r0, [r0]
0010c06a  ldr        r1, [pc, #0x194]
0010c06c  ldr        r1, [r1]
0010c06e  add        r0, r1
0010c070  ldr        r1, [pc, #0x19c]
0010c072  ldr        r1, [r1, #8]
0010c074  add        r0, r1
0010c076  ldr        r1, [pc, #0x198]
0010c078  ldr        r1, [r1, #0xc]
0010c07a  add        r0, r1
0010c07c  ldr        r1, [pc, #0x180]
0010c07e  str        r0, [r1]
0010c080  pop        {r4, r5, r6, pc}
0010c082  b          #0x10c084
0010c084  ldr        r0, [pc, #0x18c]
0010c086  ldrb       r0, [r0]
0010c088  cbz        r0, #0x10c0a6
0010c08a  ldr        r0, [pc, #0x170]
0010c08c  subs       r0, #0x13
0010c08e  ldr.w      r0, [r0, #0x11]
0010c092  ldr        r1, [pc, #0x16c]
0010c094  str        r0, [r1]
0010c096  ldr        r0, [pc, #0x164]
0010c098  subs       r0, #0x13
0010c09a  ldrh       r0, [r0, #0x16]
0010c09c  ldr        r1, [pc, #0x164]
0010c09e  strh       r0, [r1]
0010c0a0  bl         #0x10c6d0
0010c0a4  b          #0x10c0d2
0010c0a6  ldr        r0, [pc, #0x154]
0010c0a8  subs       r0, r0, #2
0010c0aa  bl         #0x10a8b8
0010c0ae  mov        r5, r0
0010c0b0  mov        r0, r5
0010c0b2  bl         #0x10b25e
0010c0b6  ldr        r1, [pc, #0x148]
0010c0b8  str        r0, [r1]
0010c0ba  ldr        r0, [pc, #0x140]
0010c0bc  adds       r0, r0, #3
0010c0be  bl         #0x10a8b8
0010c0c2  mov        r4, r0
0010c0c4  mov        r0, r4
0010c0c6  bl         #0x10b25e
0010c0ca  mov        r4, r0
0010c0cc  lsrs       r0, r4, #0x10
0010c0ce  ldr        r1, [pc, #0x134]
0010c0d0  strh       r0, [r1]
0010c0d2  ldr        r0, [pc, #0x12c]
0010c0d4  ldr        r0, [r0]
0010c0d6  cmp        r0, #1
0010c0d8  bne        #0x10c0de
0010c0da  ldr        r1, [pc, #0x118]
0010c0dc  strb       r0, [r1]
0010c0de  ldr        r0, [pc, #0x11c]
0010c0e0  subs       r0, #0x13
0010c0e2  ldrb       r0, [r0, #0xd]
0010c0e4  cbnz       r0, #0x10c12e
0010c0e6  movs       r0, #0
0010c0e8  ldr        r1, [pc, #0x108]
0010c0ea  strb       r0, [r1]
0010c0ec  ldr        r0, [pc, #0x118]
0010c0ee  ldrb       r0, [r0]
0010c0f0  cmp        r0, #1
0010c0f2  bne        #0x10c116
0010c0f4  ldr        r0, [pc, #0x108]
0010c0f6  ldr        r0, [r0]
0010c0f8  ldr        r1, [pc, #0x11c]
0010c0fa  ldr        r1, [r1]
0010c0fc  add.w      r0, r1, r0, lsl #1
0010c100  ldr        r1, [pc, #0xfc]
0010c102  str        r0, [r1]
0010c104  ldr        r0, [pc, #0xfc]
0010c106  ldrh       r0, [r0]
0010c108  movw       r1, #0xffff
0010c10c  and.w      r0, r1, r0, lsl #1
0010c110  ldr        r1, [pc, #0xf0]
0010c112  strh       r0, [r1]
0010c114  b          #0x10c1ec
0010c116  ldr        r0, [pc, #0xf0]
0010c118  ldrb       r0, [r0]
0010c11a  cmp        r0, #2
0010c11c  bne        #0x10c1ec
0010c11e  ldr        r0, [pc, #0xe0]
0010c120  ldr        r0, [r0]
0010c122  ldr        r1, [pc, #0xf4]
0010c124  ldr        r1, [r1]
0010c126  add        r0, r1
0010c128  ldr        r1, [pc, #0xd4]
0010c12a  str        r0, [r1]
0010c12c  b          #0x10c1ec
0010c12e  ldr        r0, [pc, #0xcc]
0010c130  subs       r0, #0x13
0010c132  ldrb       r0, [r0, #0xd]
0010c134  cmp        r0, #1
0010c136  bne        #0x10c188
0010c138  ldr        r0, [pc, #0xe0]
0010c13a  ldrb       r0, [r0]
0010c13c  cbz        r0, #0x10c152
0010c13e  ldr        r0, [pc, #0xd0]
0010c140  ldr        r0, [r0, #8]
0010c142  ldr        r1, [pc, #0xbc]
0010c144  ldr        r1, [r1]
0010c146  cmp        r0, r1
0010c148  bhs        #0x10c152
0010c14a  ldr        r0, [pc, #0xc4]
0010c14c  ldr        r0, [r0, #8]
0010c14e  ldr        r1, [pc, #0xb0]
0010c150  str        r0, [r1]
0010c152  ldr        r0, [pc, #0xb4]
0010c154  ldrb       r0, [r0]
0010c156  cmp        r0, #1
0010c158  bne        #0x10c174
0010c15a  ldr        r0, [pc, #0xa8]
0010c15c  ldrh       r0, [r0]
0010c15e  movw       r1, #0xffff
0010c162  and.w      r0, r1, r0, lsl #1
0010c166  ldr        r1, [pc, #0x9c]
0010c168  strh       r0, [r1]
0010c16a  ldr        r0, [pc, #0x94]
0010c16c  ldr        r0, [r0]
0010c16e  lsls       r0, r0, #1
0010c170  ldr        r1, [pc, #0x8c]
0010c172  str        r0, [r1]
0010c174  bl         #0x10c734
0010c178  ldr        r0, [pc, #0x84]
0010c17a  ldr        r0, [r0]
0010c17c  ldr        r1, [pc, #0x8c]
0010c17e  ldr        r1, [r1]
0010c180  add        r0, r1
0010c182  ldr        r1, [pc, #0x7c]
0010c184  str        r0, [r1]
0010c186  b          #0x10c1ec
0010c188  ldr        r0, [pc, #0x70]
0010c18a  subs       r0, #0x13
0010c18c  ldrb       r0, [r0, #0xd]
0010c18e  cmp        r0, #2
0010c190  bne        #0x10c1e0
0010c192  ldr        r0, [pc, #0x88]
0010c194  ldrb       r0, [r0]
0010c196  cbz        r0, #0x10c1e0
0010c198  ldr        r0, [pc, #0x6c]
0010c19a  ldrb       r0, [r0]
0010c19c  cmp        r0, #1
0010c19e  bne        #0x10c1ba
0010c1a0  ldr        r0, [pc, #0x60]
0010c1a2  ldrh       r0, [r0]
0010c1a4  movw       r1, #0xffff
0010c1a8  and.w      r0, r1, r0, lsl #1
0010c1ac  ldr        r1, [pc, #0x54]
0010c1ae  strh       r0, [r1]
0010c1b0  ldr        r0, [pc, #0x4c]
0010c1b2  ldr        r0, [r0]
0010c1b4  lsls       r0, r0, #1
0010c1b6  ldr        r1, [pc, #0x48]
0010c1b8  str        r0, [r1]
0010c1ba  ldr        r0, [pc, #0x64]
0010c1bc  ldrb       r0, [r0]
0010c1be  cbz        r0, #0x10c1d0
0010c1c0  ldr        r0, [pc, #0x3c]
0010c1c2  ldr        r0, [r0]
0010c1c4  ldr        r1, [pc, #0x5c]
0010c1c6  ldr        r1, [r1]
0010c1c8  add        r0, r1
0010c1ca  ldr        r1, [pc, #0x34]
0010c1cc  str        r0, [r1]
0010c1ce  b          #0x10c1ec
0010c1d0  ldr        r0, [pc, #0x2c]
0010c1d2  ldr        r0, [r0]
0010c1d4  ldr        r1, [pc, #0x50]
0010c1d6  ldr        r1, [r1]
0010c1d8  add        r0, r1
0010c1da  ldr        r1, [pc, #0x24]
0010c1dc  str        r0, [r1]
0010c1de  b          #0x10c1ec
0010c1e0  movs       r0, #1
0010c1e2  ldr        r1, [pc, #0xc]
0010c1e4  strb       r0, [r1]
0010c1e6  movs       r0, #0
0010c1e8  ldr        r1, [pc, #8]
0010c1ea  strb       r0, [r1]
0010c1ec  nop        
0010c1ee  b          #0x10c080
0010c1f0  ldm        r3, {r0, r3, r4, r5, r6, r7}
0010c1f2  movs       r0, r2
0010c1f4  ldm        r3, {r1, r3, r4, r5, r6, r7}
0010c1f6  movs       r0, r2
0010c1f8  ldm        r3, {r0, r3, r4, r7}
0010c1fa  movs       r0, r2
0010c1fc  blo        #0x10c2be
0010c1fe  movs       r0, r2
0010c200  ldm        r3!, {r4, r5, r7}
0010c202  movs       r0, r2
0010c204  ldm        r3!, {r2, r4, r5, r7}
0010c206  movs       r0, r2
0010c208  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010c20a  movs       r0, r2
0010c20c  ldm        r3, {r2, r3, r4, r7}
0010c20e  movs       r0, r2
0010c210  blo        #0x10c244
0010c212  movs       r0, r2
0010c214  ldm        r3, {r0, r2, r3, r5, r6, r7}
0010c216  movs       r0, r2
0010c218  ldm        r3!, {r5, r7}
0010c21a  movs       r0, r2
0010c21c  ldm        r3, {r0, r3, r6, r7}
0010c21e  movs       r0, r2
0010c220  ldm        r3, {r0, r1, r3, r6, r7}
0010c222  movs       r0, r2
0010c224  ldm        r3, {r3, r5, r7}
0010c226  movs       r0, r2
0010c228  ldm        r3, {r2, r3, r5, r7}
0010c22a  movs       r0, r2
0010c22c  push       {r4, r5, r6, r7, lr}
0010c22e  mov        r3, r0
0010c230  mov        r4, r1
0010c232  cmp        r3, #1
0010c234  bne        #0x10c23c
0010c236  movs       r0, #0
0010c238  movs       r1, #1
0010c23a  b          #0x10c244
0010c23c  cmp        r3, #4
0010c23e  bne        #0x10c244
0010c240  movs       r0, #2
0010c242  movs       r1, #0
0010c244  ubfx       r5, r2, #0, #0x11
0010c248  movs       r6, #0
0010c24a  orr.w      r5, r6, r5, lsl #8
0010c24e  orr.w      r5, r5, r1, lsl #1
0010c252  ldr        r7, [pc, #0x30]
0010c254  add.w      r6, r7, r0, lsl #3
0010c258  str.w      r5, [r6, #0x308]
0010c25c  mov        r6, r7
0010c25e  add.w      r5, r6, r0, lsl #3
0010c262  str.w      r4, [r5, #0x30c]
0010c266  movs       r5, #1
0010c268  ldr        r6, [pc, #0x1c]
0010c26a  str        r5, [r6]
0010c26c  mov        r6, r7
0010c26e  add.w      r5, r6, r0, lsl #3
0010c272  ldr.w      r5, [r5, #0x308]
0010c276  orr        r5, r5, #1
0010c27a  add.w      r6, r7, r0, lsl #3
0010c27e  str.w      r5, [r6, #0x308]
0010c282  pop        {r4, r5, r6, r7, pc}
0010c284  movs       r0, r0
0010c286  stm        r0!, {r2, r4}
0010c288  lsls       r0, r6, #0xc
0010c28a  stm        r0!, {r2, r4}
0010c28c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0010c290  mov        sl, r1
0010c292  ldr        r0, [pc, #0x134]
0010c294  ldrh       r4, [r0, #4]
0010c296  lsl.w      r0, sl, #9
0010c29a  udiv       fp, r0, r4
0010c29e  cmp        r4, #0x40
0010c2a0  beq        #0x10c2ba
0010c2a2  cmp.w      r4, #0x200
0010c2a6  beq        #0x10c2ba
0010c2a8  movs       r3, #0xb
0010c2aa  movs       r2, #2
0010c2ac  mov        r1, r4
0010c2ae  adr        r0, #0x11c
0010c2b0  bl         #0x10b61e
0010c2b4  movs       r0, #2
0010c2b6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0010c2ba  movs       r5, #0
0010c2bc  b          #0x10c3be
0010c2be  movs       r6, #1
0010c2c0  b          #0x10c3b2
0010c2c2  ldr        r0, [pc, #0x114]
0010c2c4  ldr        r7, [r0]
0010c2c6  and        r0, r7, #0x10
0010c2ca  cbz        r0, #0x10c32c
0010c2cc  ldr        r0, [pc, #0x10c]
0010c2ce  ldr.w      sb, [r0, #0x1b8]
0010c2d2  cmp        sb, r4
0010c2d4  bne        #0x10c2ea
0010c2d6  mul        r1, r5, r4
0010c2da  add.w      r0, r1, #0x120000
0010c2de  movs       r3, #0
0010c2e0  mov        r2, r4
0010c2e2  movs       r1, #2
0010c2e4  bl         #0x10afa8
0010c2e8  b          #0x10c3ba
0010c2ea  movs       r3, #0xb
0010c2ec  movs       r2, #2
0010c2ee  mov        r1, sb
0010c2f0  adr        r0, #0xec
0010c2f2  bl         #0x10b61e
0010c2f6  movs       r3, #0xb
0010c2f8  movs       r2, #2
0010c2fa  mov        r1, r7
0010c2fc  adr        r0, #0xe4
0010c2fe  bl         #0x10b61e
0010c302  movs       r3, #0xb
0010c304  movs       r2, #2
0010c306  mov        r1, r5
0010c308  adr        r0, #0xe0
0010c30a  bl         #0x10b61e
0010c30e  bl         #0x10a8e8
0010c312  movs       r0, #4
0010c314  bl         #0x10ac24
0010c318  ldr        r0, [pc, #0xbc]
0010c31a  adds       r0, #0x70
0010c31c  ldr        r0, [r0]
0010c31e  orr        r0, r0, #0x1000
0010c322  ldr        r1, [pc, #0xb8]
0010c324  str.w      r0, [r1, #0x1b8]
0010c328  movs       r0, #1
0010c32a  b          #0x10c2b6
0010c32c  b          #0x10c32e
0010c32e  ldr        r0, [pc, #0xac]
0010c330  ldr.w      r8, [r0, #0x14c]
0010c334  and        r0, r8, #7
0010c338  cbz        r0, #0x10c372
0010c33a  movs       r3, #0xb
0010c33c  movs       r2, #2
0010c33e  mov        r1, r8
0010c340  adr        r0, #0xb0
0010c342  bl         #0x10b61e
0010c346  movs       r3, #0xb
0010c348  movs       r2, #2
0010c34a  mov        r1, r5
0010c34c  adr        r0, #0x9c
0010c34e  bl         #0x10b61e
0010c352  movs       r3, #0xb
0010c354  movs       r2, #2
0010c356  mov        r1, sl
0010c358  adr        r0, #0xa0
0010c35a  bl         #0x10b61e
0010c35e  movs       r3, #0xb
0010c360  movs       r2, #2
0010c362  mov        r1, r6
0010c364  adr        r0, #0x9c
0010c366  bl         #0x10b61e
0010c36a  bl         #0x10a8e8
0010c36e  movs       r0, #1
0010c370  b          #0x10c2b6
0010c372  ubfx       r0, r6, #0, #0x14
0010c376  ldr        r1, [pc, #0x94]
0010c378  cmp        r0, r1
0010c37a  bne        #0x10c3b2
0010c37c  movs       r3, #0xb
0010c37e  movs       r2, #2
0010c380  mov        r1, r6
0010c382  adr        r0, #0x8c
0010c384  bl         #0x10b61e
0010c388  movs       r3, #0xb
0010c38a  movs       r2, #2
0010c38c  mov        r1, r5
0010c38e  adr        r0, #0x5c
0010c390  bl         #0x10b61e
0010c394  bl         #0x10a8e8
0010c398  movs       r0, #4
0010c39a  bl         #0x10ac24
0010c39e  ldr        r0, [pc, #0x38]
0010c3a0  adds       r0, #0x70
0010c3a2  ldr        r0, [r0]
0010c3a4  orr        r0, r0, #0x1000
0010c3a8  ldr        r1, [pc, #0x30]
0010c3aa  str.w      r0, [r1, #0x1b8]
0010c3ae  movs       r0, #1
0010c3b0  b          #0x10c2b6
0010c3b2  subs       r0, r6, #0
0010c3b4  add.w      r6, r6, #1
0010c3b8  bne        #0x10c2c2
0010c3ba  nop        
0010c3bc  adds       r5, r5, #1
0010c3be  cmp        r5, fp
0010c3c0  blo.w      #0x10c2be
0010c3c4  movs       r0, #0
0010c3c6  b          #0x10c2b6
0010c3c8  ldm        r6!, {r2, r3, r4, r7}
0010c3ca  movs       r0, r2
0010c3cc  ldr        r0, [r6, #0x34]
0010c3ce  ldrsh      r4, [r6, r5]
0010c3d0  ldr        r3, [r6, #0x14]
0010c3d2  str        r2, [r7, #0x54]
0010c3d4  movs       r2, r7
0010c3d6  movs       r0, r0
0010c3d8  lsls       r0, r1, #5
0010c3da  stm        r0!, {r2, r4}
0010c3dc  movs       r0, r0
0010c3de  stm        r0!, {r2, r4}
0010c3e0  str        r2, [r4, #0x34]
0010c3e2  movs       r2, r7
0010c3e4  strb       r1, [r5, #0xd]
0010c3e6  adds       r1, #0x67
0010c3e8  movs       r2, r7
0010c3ea  movs       r0, r0
0010c3ec  str        r3, [r6, #0x54]
0010c3ee  subs       r2, #0x63
0010c3f0  movs       r0, r0
0010c3f2  movs       r0, r0
0010c3f4  strb       r3, [r6, #0x15]
0010c3f6  strb       r3, [r6, #1]
0010c3f8  subs       r2, #0x20
0010c3fa  movs       r0, r0
0010c3fc  str        r3, [r6, #0x54]
0010c3fe  strb       r3, [r4, #0xd]
0010c400  movs       r2, r7
0010c402  movs       r0, r0
0010c404  ldr        r3, [r4, #0x74]
0010c406  ldr        r5, [r6, #0x64]
0010c408  subs       r2, #0x74
0010c40a  movs       r0, r0
0010c40c  .data      ; ffff
0010c40e  movs       r7, r1
0010c410  ldr        r4, [r6, #0x74]
0010c412  movs       r2, r7
0010c414  ldr        r0, [pc, #0x38]
0010c416  ldr        r0, [r0]
0010c418  orr        r0, r0, #0x1000
0010c41c  ldr        r1, [pc, #0x34]
0010c41e  str.w      r0, [r1, #0x160]
0010c422  mov        r0, r1
0010c424  ldr.w      r0, [r0, #0x160]
0010c428  bic        r0, r0, #0x1000
0010c42c  str.w      r0, [r1, #0x160]
0010c430  mov        r0, r1
0010c432  ldr.w      r0, [r0, #0x184]
0010c436  orr        r0, r0, #0x1000
0010c43a  str.w      r0, [r1, #0x184]
0010c43e  mov        r0, r1
0010c440  ldr.w      r0, [r0, #0x184]
0010c444  bic        r0, r0, #0x800
0010c448  str.w      r0, [r1, #0x184]
0010c44c  bx         lr
0010c44e  movs       r0, r0
0010c450  lsls       r0, r4, #5
0010c452  stm        r0!, {r2, r4}
0010c454  movs       r0, r0
0010c456  stm        r0!, {r2, r4}
0010c458  push.w     {r4, r5, r6, r7, r8, lr}
0010c45c  mov        r5, r0
0010c45e  mov        r6, r1
0010c460  mov        r7, r2
0010c462  ldr        r0, [pc, #0x88]
0010c464  str        r7, [r0]
0010c466  strh       r6, [r0, #4]
0010c468  str        r5, [r0, #8]
0010c46a  ldr        r0, [pc, #0x84]
0010c46c  ldrb       r0, [r0]
0010c46e  cmp        r0, #1
0010c470  bne        #0x10c4ba
0010c472  ldr        r0, [pc, #0x80]
0010c474  ldr        r1, [pc, #0x80]
0010c476  ldrb       r1, [r1]
0010c478  ldrb       r0, [r0, r1]
0010c47a  cmp        r0, #1
0010c47c  bne        #0x10c4ae
0010c47e  ldr        r0, [pc, #0x7c]
0010c480  ldrb       r0, [r0]
0010c482  cbnz       r0, #0x10c4ae
0010c484  ldr        r3, [pc, #0x64]
0010c486  ldrh       r2, [r3, #4]
0010c488  ldr        r1, [r3, #8]
0010c48a  ldr        r0, [r3]
0010c48c  movs       r3, #1
0010c48e  bl         #0x10b628
0010c492  mov        r4, r0
0010c494  cbz        r4, #0x10c4a2
0010c496  movs       r1, #1
0010c498  ldr        r0, [pc, #0x64]
0010c49a  ldr        r2, [pc, #0x5c]
0010c49c  ldrb       r2, [r2]
0010c49e  strb       r1, [r0, r2]
0010c4a0  b          #0x10c4e8
0010c4a2  movs       r1, #0
0010c4a4  ldr        r0, [pc, #0x58]
0010c4a6  ldr        r2, [pc, #0x50]
0010c4a8  ldrb       r2, [r2]
0010c4aa  strb       r1, [r0, r2]
0010c4ac  b          #0x10c4e8
0010c4ae  movs       r1, #1
0010c4b0  ldr        r0, [pc, #0x4c]
0010c4b2  ldr        r2, [pc, #0x44]
0010c4b4  ldrb       r2, [r2]
0010c4b6  strb       r1, [r0, r2]
0010c4b8  b          #0x10c4e8
0010c4ba  ldr        r0, [pc, #0x48]
0010c4bc  ldrb       r0, [r0]
0010c4be  cmp        r0, #2
0010c4c0  bne        #0x10c4d2
0010c4c2  ldr        r3, [pc, #0x28]
0010c4c4  ldrh       r2, [r3, #4]
0010c4c6  ldr        r1, [r3, #8]
0010c4c8  ldr        r0, [r3]
0010c4ca  movs       r3, #8
0010c4cc  bl         #0x10b630
0010c4d0  b          #0x10c4e8
0010c4d2  ldr        r0, [pc, #0x34]
0010c4d4  ldrb       r0, [r0]
0010c4d6  cmp        r0, #1
0010c4d8  beq        #0x10c4e8
0010c4da  ldr        r3, [pc, #0x10]
0010c4dc  ldrh       r2, [r3, #4]
0010c4de  ldr        r1, [r3, #8]
0010c4e0  ldr        r0, [r3]
0010c4e2  movs       r3, #1
0010c4e4  bl         #0x10b630
0010c4e8  pop.w      {r4, r5, r6, r7, r8, pc}
0010c4ec  blo        #0x10c448
0010c4ee  movs       r0, r2
0010c4f0  ldm        r3, {r0, r3, r4, r5, r6, r7}
0010c4f2  movs       r0, r2
0010c4f4  ldm        r3!, {r2, r6, r7}
0010c4f6  movs       r0, r2
0010c4f8  ldm        r3!, {r0, r1, r6, r7}
0010c4fa  movs       r0, r2
0010c4fc  ldm        r3, {r0, r1, r2, r3, r4, r5, r6, r7}
0010c4fe  movs       r0, r2
0010c500  ldm        r3!, {r1, r2, r6, r7}
0010c502  movs       r0, r2
0010c504  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010c506  movs       r0, r2
0010c508  ldm        r3!, {r2, r4, r6, r7}
0010c50a  movs       r0, r2
0010c50c  push.w     {r4, r5, r6, r7, r8, lr}
0010c510  mov        r5, r0
0010c512  mov        r6, r1
0010c514  mov        r7, r2
0010c516  ldr        r0, [pc, #0xa0]
0010c518  str        r7, [r0]
0010c51a  strh       r6, [r0, #4]
0010c51c  str        r5, [r0, #8]
0010c51e  ldr        r0, [pc, #0x9c]
0010c520  ldrb       r0, [r0]
0010c522  cmp        r0, #1
0010c524  bne        #0x10c58c
0010c526  ldr        r0, [pc, #0x98]
0010c528  ldr        r1, [pc, #0x98]
0010c52a  ldrb       r1, [r1]
0010c52c  ldrb       r0, [r0, r1]
0010c52e  cmp        r0, #1
0010c530  bne        #0x10c580
0010c532  ldr        r3, [pc, #0x84]
0010c534  ldrh       r2, [r3, #4]
0010c536  ldr        r1, [r3, #8]
0010c538  ldr        r0, [r3]
0010c53a  movs       r3, #0
0010c53c  bl         #0x10b628
0010c540  mov        r4, r0
0010c542  cbz        r4, #0x10c574
0010c544  movs       r0, #1
0010c546  ldr        r1, [pc, #0x80]
0010c548  ldr        r2, [pc, #0x78]
0010c54a  ldrb       r2, [r2]
0010c54c  strb       r0, [r1, r2]
0010c54e  movs       r0, #0
0010c550  ldr        r1, [pc, #0x6c]
0010c552  ldr        r2, [pc, #0x70]
0010c554  ldrb       r2, [r2]
0010c556  strb       r0, [r1, r2]
0010c558  movs       r3, #0xb
0010c55a  movs       r2, #2
0010c55c  mov        r1, r4
0010c55e  adr        r0, #0x6c
0010c560  bl         #0x10b61e
0010c564  ldr        r0, [pc, #0x50]
0010c566  movs       r3, #0xb
0010c568  movs       r2, #2
0010c56a  ldr        r1, [r0]
0010c56c  adr        r0, #0x68
0010c56e  bl         #0x10b61e
0010c572  b          #0x10c5b2
0010c574  movs       r0, #0
0010c576  ldr        r1, [pc, #0x50]
0010c578  ldr        r2, [pc, #0x48]
0010c57a  ldrb       r2, [r2]
0010c57c  strb       r0, [r1, r2]
0010c57e  b          #0x10c5b2
0010c580  movs       r0, #1
0010c582  ldr        r1, [pc, #0x44]
0010c584  ldr        r2, [pc, #0x3c]
0010c586  ldrb       r2, [r2]
0010c588  strb       r0, [r1, r2]
0010c58a  b          #0x10c5b2
0010c58c  ldr        r0, [pc, #0x54]
0010c58e  ldrb       r0, [r0]
0010c590  cmp        r0, #2
0010c592  bne        #0x10c5a4
0010c594  ldr        r3, [pc, #0x20]
0010c596  ldrh       r2, [r3, #4]
0010c598  ldr        r1, [r3, #8]
0010c59a  ldr        r0, [r3]
0010c59c  movs       r3, #7
0010c59e  bl         #0x10b630
0010c5a2  b          #0x10c5b2
0010c5a4  ldr        r3, [pc, #0x10]
0010c5a6  ldrh       r2, [r3, #4]
0010c5a8  ldr        r1, [r3, #8]
0010c5aa  ldr        r0, [r3]
0010c5ac  movs       r3, #0
0010c5ae  bl         #0x10b630
0010c5b2  pop.w      {r4, r5, r6, r7, r8, pc}
0010c5b6  movs       r0, r0
0010c5b8  blo        #0x10c514
0010c5ba  movs       r0, r2
0010c5bc  ldm        r3, {r0, r3, r4, r5, r6, r7}
0010c5be  movs       r0, r2
0010c5c0  ldm        r3!, {r2, r6, r7}
0010c5c2  movs       r0, r2
0010c5c4  ldm        r3!, {r0, r1, r6, r7}
0010c5c6  movs       r0, r2
0010c5c8  ldm        r3!, {r1, r2, r6, r7}
0010c5ca  movs       r0, r2
0010c5cc  str        r3, [r4, #0x14]
0010c5ce  str        r2, [r6, #0x44]
0010c5d0  str        r0, [r4, #0x50]
0010c5d2  strb       r2, [r6, #9]
0010c5d4  movs       r2, r7
0010c5d6  movs       r0, r0
0010c5d8  str        r3, [r4, #0x14]
0010c5da  str        r2, [r6, #0x44]
0010c5dc  str        r0, [r4, #0x10]
0010c5de  str        r4, [r4, #0x44]
0010c5e0  subs       r2, #0x72
0010c5e2  movs       r0, r0
0010c5e4  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010c5e6  movs       r0, r2
0010c5e8  push.w     {r4, r5, r6, r7, r8, lr}
0010c5ec  mov        r6, r0
0010c5ee  movs       r7, #0
0010c5f0  ldr.w      r8, [pc, #0xb8]
0010c5f4  cmp        r6, #1
0010c5f6  bne        #0x10c5fc
0010c5f8  movs       r4, #0
0010c5fa  b          #0x10c602
0010c5fc  cmp        r6, #4
0010c5fe  bne        #0x10c602
0010c600  movs       r4, #2
0010c602  movs       r5, #0
0010c604  b          #0x10c678
0010c606  bl         #0x10c6cc
0010c60a  ldr        r0, [pc, #0xa4]
0010c60c  ldr        r0, [r0]
0010c60e  and        r0, r0, #1
0010c612  cbz        r0, #0x10c62c
0010c614  movs       r0, #0
0010c616  ldr        r1, [pc, #0x9c]
0010c618  str        r0, [r1]
0010c61a  add.w      r0, r4, #0x11
0010c61e  movs       r1, #1
0010c620  lsls       r1, r0
0010c622  ldr        r0, [pc, #0x94]
0010c624  str.w      r1, [r0, #0x328]
0010c628  movs       r7, #1
0010c62a  b          #0x10c67c
0010c62c  ldr        r0, [pc, #0x84]
0010c62e  subs       r0, #8
0010c630  ldr        r0, [r0]
0010c632  adds       r1, r4, #1
0010c634  movs       r2, #1
0010c636  lsls       r2, r1
0010c638  ands       r0, r2
0010c63a  cbz        r0, #0x10c64c
0010c63c  adds       r0, r4, #1
0010c63e  movs       r1, #1
0010c640  lsls       r1, r0
0010c642  ldr        r0, [pc, #0x70]
0010c644  subs       r0, #8
0010c646  str        r1, [r0]
0010c648  movs       r7, #0
0010c64a  b          #0x10c67c
0010c64c  ldr        r0, [pc, #0x64]
0010c64e  subs       r0, #8
0010c650  ldr        r0, [r0]
0010c652  add.w      r1, r4, #0x11
0010c656  movs       r2, #1
0010c658  lsls       r2, r1
0010c65a  ands       r0, r2
0010c65c  cbz        r0, #0x10c676
0010c65e  movs       r0, #0
0010c660  ldr        r1, [pc, #0x50]
0010c662  str        r0, [r1]
0010c664  add.w      r0, r4, #0x11
0010c668  movs       r1, #1
0010c66a  lsls       r1, r0
0010c66c  ldr        r0, [pc, #0x48]
0010c66e  str.w      r1, [r0, #0x328]
0010c672  movs       r7, #2
0010c674  b          #0x10c67c
0010c676  adds       r5, r5, #1
0010c678  cmp        r5, r8
0010c67a  blo        #0x10c606
0010c67c  nop        
0010c67e  cmp        r5, r8
0010c680  bne        #0x10c698
0010c682  movs       r0, #0
0010c684  ldr        r1, [pc, #0x2c]
0010c686  str        r0, [r1]
0010c688  add.w      r0, r4, #0x11
0010c68c  movs       r1, #1
0010c68e  lsls       r1, r0
0010c690  ldr        r0, [pc, #0x24]
0010c692  str.w      r1, [r0, #0x328]
0010c696  movs       r7, #3
0010c698  cbz        r7, #0x10c6a8
0010c69a  add.w      r1, r7, r4, lsl #4
0010c69e  movs       r3, #0xb
0010c6a0  movs       r2, #2
0010c6a2  adr        r0, #0x18
0010c6a4  bl         #0x10b61e
0010c6a8  pop.w      {r4, r5, r6, r7, r8, pc}
0010c6ac  movs       r7, #0xc0
0010c6ae  movs       r1, r1
0010c6b0  lsls       r4, r1, #5
0010c6b2  stm        r0!, {r2, r4}
0010c6b4  lsls       r0, r6, #0xc
0010c6b6  stm        r0!, {r2, r4}
0010c6b8  movs       r0, r0
0010c6ba  stm        r0!, {r2, r4}
0010c6bc  str        r7, [r6, #0x14]
0010c6be  strb       r1, [r5, #0x11]
0010c6c0  strb       r7, [r3, #1]
0010c6c2  str        r2, [r6, #0x54]
0010c6c4  str        r6, [r6, #0x44]
0010c6c6  str        r5, [r5, #0x14]
0010c6c8  movs       r2, r7
0010c6ca  movs       r0, r0
0010c6cc  bx         lr
0010c6ce  movs       r0, r0
0010c6d0  ldr        r0, [pc, #0x4c]
0010c6d2  ldrb       r0, [r0, #0x10]
0010c6d4  and        r0, r0, #0x80
0010c6d8  cbz        r0, #0x10c716
0010c6da  ldr        r0, [pc, #0x48]
0010c6dc  ldrh       r0, [r0]
0010c6de  cmp        r0, #0x20
0010c6e0  ble        #0x10c6ea
0010c6e2  movs       r0, #1
0010c6e4  ldr        r1, [pc, #0x40]
0010c6e6  strb       r0, [r1]
0010c6e8  b          #0x10c71c
0010c6ea  ldr        r0, [pc, #0x40]
0010c6ec  ldr        r0, [r0]
0010c6ee  cbnz       r0, #0x10c6f8
0010c6f0  movs       r0, #0
0010c6f2  ldr        r1, [pc, #0x34]
0010c6f4  strb       r0, [r1]
0010c6f6  b          #0x10c71c
0010c6f8  ldr        r0, [pc, #0x30]
0010c6fa  ldr        r0, [r0]
0010c6fc  ldr        r1, [pc, #0x30]
0010c6fe  ldr        r1, [r1]
0010c700  cmp.w      r0, r1, lsr #1
0010c704  bhs        #0x10c70e
0010c706  movs       r0, #0
0010c708  ldr        r1, [pc, #0x1c]
0010c70a  strb       r0, [r1]
0010c70c  b          #0x10c71c
0010c70e  movs       r0, #1
0010c710  ldr        r1, [pc, #0x14]
0010c712  strb       r0, [r1]
0010c714  b          #0x10c71c
0010c716  movs       r0, #0
0010c718  ldr        r1, [pc, #0xc]
0010c71a  strb       r0, [r1]
0010c71c  bx         lr
0010c71e  movs       r0, r0
0010c720  blo        #0x10c7bc
0010c722  movs       r0, r2
0010c724  ldm        r3!, {r2, r4, r5, r7}
0010c726  movs       r0, r2
0010c728  ldm        r3, {r1, r3, r5, r6, r7}
0010c72a  movs       r0, r2
0010c72c  ldm        r3!, {r4, r5, r7}
0010c72e  movs       r0, r2
0010c730  ldm        r5, {r2, r5}
0010c732  movs       r0, r2
0010c734  ldr        r0, [pc, #0x20]
0010c736  ldr        r0, [r0]
0010c738  ldr        r1, [pc, #0x20]
0010c73a  ldrh       r1, [r1]
0010c73c  add        r0, r1
0010c73e  ldr        r1, [pc, #0x20]
0010c740  ldr        r1, [r1]
0010c742  cmp        r0, r1
0010c744  bls        #0x10c74e
0010c746  movs       r0, #1
0010c748  ldr        r1, [pc, #0x18]
0010c74a  strb       r0, [r1]
0010c74c  b          #0x10c754
0010c74e  movs       r0, #0
0010c750  ldr        r1, [pc, #0x10]
0010c752  strb       r0, [r1]
0010c754  bx         lr
0010c756  movs       r0, r0
0010c758  ldm        r3!, {r4, r5, r7}
0010c75a  movs       r0, r2
0010c75c  ldm        r3!, {r2, r4, r5, r7}
0010c75e  movs       r0, r2
0010c760  ldm        r3!, {r4, r7}
0010c762  movs       r0, r2
0010c764  ldm        r3, {r1, r3, r5, r6, r7}
0010c766  movs       r0, r2
0010c768  bx         lr
0010c76a  mov        r1, r0
0010c76c  movs       r0, #0
0010c76e  bx         lr
0010c770  ldr        r1, [pc, #4]
0010c772  str        r0, [r1]
0010c774  bx         lr
0010c776  movs       r0, r0
0010c778  ldm        r5, {r2, r4, r5}
0010c77a  movs       r0, r2
0010c77c  movs       r0, #1
0010c77e  ldr        r1, [pc, #4]
0010c780  strb       r0, [r1]
0010c782  bx         lr
0010c784  ldm        r3!, {r1, r6, r7}
0010c786  movs       r0, r2
0010c788  cmp        r0, #0x43
0010c78a  bne        #0x10c79e
0010c78c  cbz        r1, #0x10c796
0010c78e  movs       r2, #1
0010c790  ldr        r3, [pc, #0x20]
0010c792  strb       r2, [r3]
0010c794  b          #0x10c7b2
0010c796  movs       r2, #0
0010c798  ldr        r3, [pc, #0x18]
0010c79a  strb       r2, [r3]
0010c79c  b          #0x10c7b2
0010c79e  cmp        r0, #0x48
0010c7a0  bne        #0x10c7b2
0010c7a2  cbz        r1, #0x10c7ac
0010c7a4  movs       r2, #1
0010c7a6  ldr        r3, [pc, #0x10]
0010c7a8  strb       r2, [r3]
0010c7aa  b          #0x10c7b2
0010c7ac  movs       r2, #0
0010c7ae  ldr        r3, [pc, #8]
0010c7b0  strb       r2, [r3]
0010c7b2  bx         lr
0010c7b4  ldm        r3!, {r2, r4, r6, r7}
0010c7b6  movs       r0, r2
0010c7b8  ldm        r3, {r0, r1, r2, r3, r4, r5, r6, r7}
0010c7ba  movs       r0, r2
0010c7bc  bx         lr
0010c7be  bx         lr
0010c7c0  push       {r4, r5, r6, lr}
0010c7c2  mov.w      r6, #0x120000
0010c7c6  ldr        r0, [pc, #0x198]
0010c7c8  ldrb       r0, [r0, #0x10]
0010c7ca  cmp        r0, #0xe0
0010c7cc  beq        #0x10c7da
0010c7ce  movs       r0, #0x80
0010c7d0  ldr        r1, [pc, #0x190]
0010c7d2  strb       r0, [r1]
0010c7d4  bl         #0x10ac88
0010c7d8  b          #0x10c95e
0010c7da  ldr        r0, [pc, #0x184]
0010c7dc  ldrb       r0, [r0, #0x11]
0010c7de  cmp        r0, #7
0010c7e0  bhs        #0x10c8c8
0010c7e2  tbb        [pc, r0]
0010c7e6  lsrs       r4, r0, #0x14
0010c7e8  movs       r0, #0x17
0010c7ea  ldrb       r2, [r7, #0x10]
0010c7ec  lsls       r1, r5, #2
0010c7ee  ldr        r0, [pc, #0x170]
0010c7f0  ldr        r1, [r0, #8]
0010c7f2  ldr        r0, [pc, #0x174]
0010c7f4  bl         #0x10aaac
0010c7f8  movs       r0, #0
0010c7fa  bl         #0x10aad4
0010c7fe  b          #0x10c95c
0010c800  movs       r3, #0
0010c802  movs       r2, #0xc
0010c804  movs       r1, #2
0010c806  ldr        r0, [pc, #0x164]
0010c808  bl         #0x10afa8
0010c80c  movs       r0, #0
0010c80e  bl         #0x10aad4
0010c812  b          #0x10c95c
0010c814  ldr        r0, [pc, #0x148]
0010c816  ldr        r1, [r0, #8]
0010c818  ldr        r0, [pc, #0x150]
0010c81a  bl         #0x10aaac
0010c81e  movs       r0, #0
0010c820  bl         #0x10aad4
0010c824  b          #0x10c95c
0010c826  movs       r3, #0
0010c828  movs       r2, #0xc
0010c82a  movs       r1, #2
0010c82c  mov        r0, r6
0010c82e  bl         #0x10afa8
0010c832  ldr        r0, [pc, #0x12c]
0010c834  ldrb       r0, [r0, #0x12]
0010c836  cbnz       r0, #0x10c83e
0010c838  ldr        r5, [pc, #0x130]
0010c83a  adds       r5, #0x14
0010c83c  b          #0x10c842
0010c83e  ldr        r5, [pc, #0x12c]
0010c840  adds       r5, #0x20
0010c842  movs       r4, #0
0010c844  b          #0x10c84e
0010c846  ldrb       r0, [r6, r4]
0010c848  strb       r0, [r5, r4]
0010c84a  adds       r0, r4, #1
0010c84c  uxtb       r4, r0
0010c84e  cmp        r4, #0xc
0010c850  blt        #0x10c846
0010c852  movs       r0, #0
0010c854  bl         #0x10aad4
0010c858  b          #0x10c95c
0010c85a  movs       r3, #0
0010c85c  movs       r2, #0xc
0010c85e  movs       r1, #2
0010c860  mov        r0, r6
0010c862  bl         #0x10afa8
0010c866  ldr        r0, [pc, #0xf8]
0010c868  ldrb       r0, [r0, #0x12]
0010c86a  cbnz       r0, #0x10c872
0010c86c  ldr        r5, [pc, #0xfc]
0010c86e  adds       r5, #0x14
0010c870  b          #0x10c876
0010c872  ldr        r5, [pc, #0xf8]
0010c874  adds       r5, #0x20
0010c876  movs       r4, #0
0010c878  b          #0x10c888
0010c87a  ldrb       r0, [r5, r4]
0010c87c  ldrb       r1, [r6, r4]
0010c87e  cmp        r0, r1
0010c880  beq        #0x10c884
0010c882  b          #0x10c88c
0010c884  adds       r0, r4, #1
0010c886  uxtb       r4, r0
0010c888  cmp        r4, #0xc
0010c88a  blt        #0x10c87a
0010c88c  nop        
0010c88e  cmp        r4, #0xc
0010c890  beq        #0x10c8b4
0010c892  ldr        r0, [pc, #0xcc]
0010c894  ldrb       r0, [r0, #0x12]
0010c896  cbnz       r0, #0x10c8a6
0010c898  movs       r0, #0
0010c89a  ldr        r1, [pc, #0xd4]
0010c89c  strb       r0, [r1]
0010c89e  movs       r0, #4
0010c8a0  bl         #0x10aad4
0010c8a4  b          #0x10c8dc
0010c8a6  movs       r0, #0
0010c8a8  ldr        r1, [pc, #0xc4]
0010c8aa  strb       r0, [r1]
0010c8ac  movs       r0, #3
0010c8ae  bl         #0x10aad4
0010c8b2  b          #0x10c8dc
0010c8b4  ldr        r0, [pc, #0xa8]
0010c8b6  ldrb       r0, [r0, #0x12]
0010c8b8  cbnz       r0, #0x10c8ca
0010c8ba  ldr        r0, [pc, #0xb4]
0010c8bc  ldrb       r0, [r0]
0010c8be  orr        r0, r0, #1
0010c8c2  ldr        r1, [pc, #0xac]
0010c8c4  strb       r0, [r1]
0010c8c6  b          #0x10c8d6
0010c8c8  b          #0x10c954
0010c8ca  ldr        r0, [pc, #0xa4]
0010c8cc  ldrb       r0, [r0]
0010c8ce  orr        r0, r0, #2
0010c8d2  ldr        r1, [pc, #0x9c]
0010c8d4  strb       r0, [r1]
0010c8d6  movs       r0, #0
0010c8d8  bl         #0x10aad4
0010c8dc  b          #0x10c95c
0010c8de  ldr        r0, [pc, #0x8c]
0010c8e0  subs       r0, #8
0010c8e2  ldr        r0, [r0, #0xc]
0010c8e4  cbnz       r0, #0x10c8f0
0010c8e6  movs       r0, #0
0010c8e8  ldr        r1, [pc, #0x80]
0010c8ea  subs       r1, #8
0010c8ec  str        r0, [r1, #0x18]
0010c8ee  b          #0x10c91c
0010c8f0  ldr        r0, [pc, #0x80]
0010c8f2  ldr        r1, [pc, #0x78]
0010c8f4  subs       r1, #8
0010c8f6  str        r0, [r1, #0x18]
0010c8f8  mov        r0, r1
0010c8fa  ldr        r0, [r0, #8]
0010c8fc  ldr        r1, [pc, #0x78]
0010c8fe  ldr        r1, [r1]
0010c900  add.w      r0, r1, r0, lsl #1
0010c904  ldr        r1, [pc, #0x64]
0010c906  subs       r1, #8
0010c908  str        r0, [r1]
0010c90a  mov        r0, r1
0010c90c  ldr        r0, [r0, #0xc]
0010c90e  ldr        r1, [pc, #0x6c]
0010c910  ldr        r1, [r1]
0010c912  add.w      r0, r1, r0, lsl #1
0010c916  ldr        r1, [pc, #0x54]
0010c918  subs       r1, #8
0010c91a  str        r0, [r1, #4]
0010c91c  movs       r3, #0x13
0010c91e  movs       r2, #0
0010c920  ldr        r1, [pc, #0x5c]
0010c922  ldr        r0, [pc, #0x48]
0010c924  subs       r0, #8
0010c926  bl         #0x10b608
0010c92a  movs       r0, #1
0010c92c  ldr        r1, [pc, #0x54]
0010c92e  strb       r0, [r1]
0010c930  movs       r0, #0
0010c932  bl         #0x10aad4
0010c936  b          #0x10c95c
0010c938  movs       r0, #1
0010c93a  ldr        r1, [pc, #0x4c]
0010c93c  strb       r0, [r1]
0010c93e  ldr        r0, [pc, #0x20]
0010c940  ldrb       r0, [r0, #0x12]
0010c942  and        r0, r0, #0xf0
0010c946  cbnz       r0, #0x10c94e
0010c948  bl         #0x10ac88
0010c94c  b          #0x10c952
0010c94e  bl         #0x10ae78
0010c952  b          #0x10c95c
0010c954  movs       r0, #0xff
0010c956  bl         #0x10aad4
0010c95a  nop        
0010c95c  nop        
0010c95e  pop        {r4, r5, r6, pc}
0010c960  blo        #0x10c9fc
0010c962  movs       r0, r2
0010c964  ldm        r3, {r1, r2, r3, r4, r5, r6, r7}
0010c966  movs       r0, r2
0010c968  ldm        r3, {r1, r3, r6, r7}
0010c96a  movs       r0, r2
0010c96c  blo        #0x10c9b0
0010c96e  movs       r0, r2
0010c970  ldm        r3!, {r0, r4, r5, r6, r7}
0010c972  movs       r0, r2
0010c974  ldrsb      r0, [r7, r1]
0010c976  asrs       r4, r6, #8
0010c978  ldm        r3, {r2, r3, r4, r7}
0010c97a  movs       r0, r2
0010c97c  ldm        r3, {r3, r5, r7}
0010c97e  movs       r0, r2
0010c980  lsls       r0, r0, #8
0010c982  lsls       r4, r4, #2
0010c984  ldm        r3, {r2, r3, r6, r7}
0010c986  movs       r0, r2
0010c988  ldm        r3, {r0, r3, r4, r7}
0010c98a  movs       r0, r2
0010c98c  bx         lr
0010c98e  bx         lr
0010c990  movs       r0, #0
0010c992  bx         lr
0010c994  bx         lr
0010c996  bx         lr
0010c998  bx         lr
0010c99a  bx         lr
0010c99c  push       {r4, lr}
0010c99e  mov        r4, r0
0010c9a0  ldr        r0, [pc, #0x24]
0010c9a2  ldrb       r0, [r0]
0010c9a4  cmp        r0, #2
0010c9a6  beq        #0x10c9c6
0010c9a8  ldr        r0, [pc, #0x20]
0010c9aa  str        r4, [r0]
0010c9ac  movs       r0, #1
0010c9ae  ldr        r1, [pc, #0x1c]
0010c9b0  strh       r0, [r1, #4]
0010c9b2  mov.w      r0, #0x35800
0010c9b6  str        r0, [r1, #8]
0010c9b8  mov        r3, r1
0010c9ba  ldrh       r2, [r3, #4]
0010c9bc  ldr        r1, [r3, #8]
0010c9be  ldr        r0, [r3]
0010c9c0  movs       r3, #0
0010c9c2  bl         #0x10b630
0010c9c6  pop        {r4, pc}
0010c9c8  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010c9ca  movs       r0, r2
0010c9cc  blo        #0x10c928
0010c9ce  movs       r0, r2
0010c9d0  push       {r4, lr}
0010c9d2  mov        r4, r0
0010c9d4  ldr        r0, [pc, #0x24]
0010c9d6  ldrb       r0, [r0]
0010c9d8  cmp        r0, #2
0010c9da  beq        #0x10c9fa
0010c9dc  ldr        r0, [pc, #0x20]
0010c9de  str        r4, [r0]
0010c9e0  movs       r0, #1
0010c9e2  ldr        r1, [pc, #0x1c]
0010c9e4  strh       r0, [r1, #4]
0010c9e6  mov.w      r0, #0x35800
0010c9ea  str        r0, [r1, #8]
0010c9ec  mov        r3, r1
0010c9ee  ldrh       r2, [r3, #4]
0010c9f0  ldr        r1, [r3, #8]
0010c9f2  ldr        r0, [r3]
0010c9f4  movs       r3, #1
0010c9f6  bl         #0x10b630
0010c9fa  pop        {r4, pc}
0010c9fc  ldm        r3, {r0, r2, r3, r4, r5, r7}
0010c9fe  movs       r0, r2
0010ca00  blo        #0x10c95c
0010ca02  movs       r0, r2
0010ca04  push       {r4, r5, r6, lr}
0010ca06  mov        r5, r0
0010ca08  mov        r4, r1
0010ca0a  cmp        r4, #0x20
0010ca0c  ble        #0x10ca12
0010ca0e  movs       r0, #0
0010ca10  pop        {r4, r5, r6, pc}
0010ca12  movs       r3, #0
0010ca14  mov        r2, r4
0010ca16  mov        r1, r5
0010ca18  ldr        r0, [pc, #0x10]
0010ca1a  bl         #0x10b61e
0010ca1e  adds       r0, r4, #2
0010ca20  uxtb       r4, r0
0010ca22  movs       r0, #1
0010ca24  ldr        r1, [pc, #8]
0010ca26  strb       r0, [r1]
0010ca28  nop        
0010ca2a  b          #0x10ca10
0010ca2c  ldm        r7!, {r4}
0010ca2e  movs       r0, r2
0010ca30  .data      ; 00cc
0010ca32  movs       r0, r2
0010ca34  movw       ip, #0x1a01
0010ca38  movt       ip, #0x18a0
0010ca3c  bx         ip
0010ca3e  movw       ip, #0x1a01
0010ca42  movt       ip, #0x18a2
0010ca46  bx         ip
0010ca48  movw       ip, #0x1a01
0010ca4c  movt       ip, #0x18a4
0010ca50  bx         ip
0010ca52  movw       ip, #0x1ab1
0010ca56  movt       ip, #0x18a0
0010ca5a  bx         ip
0010ca5c  movw       ip, #0x1a49
0010ca60  movt       ip, #0x18a2
0010ca64  bx         ip
0010ca66  movw       ip, #0x1a75
0010ca6a  movt       ip, #0x18a2
0010ca6e  bx         ip
0010ca70  movw       ip, #0x1a01
0010ca74  movt       ip, #0x18a8
0010ca78  bx         ip
0010ca7a  movw       ip, #0x1a01
0010ca7e  movt       ip, #0x18aa
0010ca82  bx         ip
0010ca84  movw       ip, #0x1d59
0010ca88  movt       ip, #0x18ac
0010ca8c  bx         ip
0010ca8e  movw       ip, #0x1bb9
0010ca92  movt       ip, #0x18a4
0010ca96  bx         ip
0010ca98  movw       ip, #0x1a01
0010ca9c  movt       ip, #0x18ac
0010caa0  bx         ip
0010caa2  movw       ip, #0x1ba9
0010caa6  movt       ip, #0x18ac
0010caaa  bx         ip
0010caac  movw       ip, #0x1a3d
0010cab0  movt       ip, #0x18a4
0010cab4  bx         ip
0010cab6  lsls       r1, r0, #2
0010cab8  lsls       r0, r0, #0x10
0010caba  cmp        r5, #1
0010cabc  movs       r5, r0
0010cabe  asrs       r0, r0, #0x20
0010cac0  cmp        r5, #3
0010cac2  movs       r0, r0
0010cac4  movs       r0, r0
0010cac6  movs       r0, r0
0010cac8  asrs       r7, r0, #0x20
0010caca  asrs       r6, r0, #0x20
0010cacc  asrs       r5, r0, #0x20
0010cace  asrs       r4, r0, #0x20
0010cad0  asrs       r3, r0, #0x20
0010cad2  lsls       r2, r0, #0xb
0010cad4  lsls       r5, r5, #0xb
0010cad6  lsls       r0, r0, #0xc
0010cad8  lsls       r4, r1, #0xc
0010cada  lsls       r5, r6, #0xc
0010cadc  str        r3, [r6, #0x54]
0010cade  str        r6, [r5, #0x44]
0010cae0  strb       r7, [r3, #9]
0010cae2  strb       r5, [r4, #5]
0010cae4  str        r5, [r6, #0x54]
0010cae6  strb       r3, [r6, #0x11]
0010cae8  ldr        r7, [r3, #0x44]
0010caea  ldr        r5, [r4, #0x64]
0010caec  strb       r7, [r4, #0x11]
0010caee  ldrsh      r0, [r5, r5]
0010caf0  str        r4, [r4, #0x14]
0010caf2  str        r4, [r6, #0x14]
0010caf4  str        r0, [r0, #0x30]
0010caf6  strb       r3, [r6, #0x1d]
0010caf8  strb       r7, [r3, #9]
0010cafa  strb       r5, [r4, #1]
0010cafc  strb       r7, [r5, #9]
0010cafe  lsls       r4, r6, #1
