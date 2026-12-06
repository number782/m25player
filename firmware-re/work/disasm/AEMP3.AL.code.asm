; AEMP3.AL  code seg file=0x1000..0x47d0 runtime=0x133800..0x136fd0 mode=arm32 insns=4964 skipped=5
00133800  svc        #0xf
00133802  svc        #0xb
00133804  svc        #0x41
00133806  svc        #0x11
00133808  svc        #6
0013380a  svc        #2
0013380c  svc        #0x41
0013380e  svc        #0x40
00133810  svc        #0x40
00133812  svc        #0x42
00133814  svc        #0x40
00133816  svc        #0x10
00133818  svc        #7
0013381a  svc        #9
0013381c  svc        #0xa
0013381e  svc        #8
00133820  svc        #1
00133822  svc        #0x41
00133824  svc        #0x43
00133826  svc        #0x45
00133828  svc        #0
0013382a  movs       r0, r0
0013382c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00133830  sub        sp, #0x14
00133832  mov        r4, r0
00133834  ldr.w      r0, [r0, #0x488]
00133838  add.w      r1, r4, r0, lsl #2
0013383c  movs       r0, #0
0013383e  str.w      r0, [r1, #0x1c8]
00133842  ldr.w      r1, [r4, #0x494]
00133846  cmp        r1, #1
00133848  blt        #0x133868
0013384a  add.w      r1, r4, #0x208
0013384e  movs       r2, #0
00133850  ldr.w      r3, [r4, #0x488]
00133854  add.w      r3, r3, r3, lsl #2
00133858  add.w      r3, r1, r3, lsl #3
0013385c  strb       r0, [r3, r2]
0013385e  adds       r2, #1
00133860  ldr.w      r3, [r4, #0x494]
00133864  cmp        r2, r3
00133866  blt        #0x133850
00133868  ldr.w      r0, [r4, #0xc4]
0013386c  cmp.w      r0, #0x3e80
00133870  mov.w      r0, #0xc
00133874  ite        ge
00133876  movwge     r1, #0xfff
0013387a  movwlt     r1, #0xffe
0013387e  str.w      r1, [r4, #0x498]
00133882  str.w      r0, [r4, #0x49c]
00133886  mov        r0, r4
00133888  bl         #0x133f0e
0013388c  ldr.w      r0, [r4, #0xb8]
00133890  movs       r5, #1
00133892  str.w      r0, [r4, #0x498]
00133896  mov        r0, r4
00133898  str.w      r5, [r4, #0x49c]
0013389c  bl         #0x133f0e
001338a0  mov        r0, r4
001338a2  movs       r6, #2
001338a4  str.w      r5, [r4, #0x498]
001338a8  str.w      r6, [r4, #0x49c]
001338ac  bl         #0x133f0e
001338b0  mov        r0, r4
001338b2  str.w      r5, [r4, #0x498]
001338b6  str.w      r5, [r4, #0x49c]
001338ba  bl         #0x133f0e
001338be  ldr        r1, [r4, #0x40]
001338c0  movs       r0, #4
001338c2  str.w      r1, [r4, #0x498]
001338c6  str.w      r0, [r4, #0x49c]
001338ca  mov        r0, r4
001338cc  bl         #0x133f0e
001338d0  ldr        r0, [r4, #0x44]
001338d2  str.w      r0, [r4, #0x498]
001338d6  mov        r0, r4
001338d8  str.w      r6, [r4, #0x49c]
001338dc  bl         #0x133f0e
001338e0  ldr.w      r0, [r4, #0x4fc]
001338e4  str.w      r0, [r4, #0x498]
001338e8  mov        r0, r4
001338ea  str.w      r5, [r4, #0x49c]
001338ee  bl         #0x133f0e
001338f2  movs       r7, #0
001338f4  mov        r0, r4
001338f6  str.w      r7, [r4, #0x498]
001338fa  str.w      r5, [r4, #0x49c]
001338fe  bl         #0x133f0e
00133902  ldr.w      r0, [r4, #0xc8]
00133906  str.w      r0, [r4, #0x498]
0013390a  mov        r0, r4
0013390c  str.w      r6, [r4, #0x49c]
00133910  bl         #0x133f0e
00133914  ldr        r0, [r4, #0x48]
00133916  str.w      r0, [r4, #0x498]
0013391a  mov        r0, r4
0013391c  str.w      r6, [r4, #0x49c]
00133920  bl         #0x133f0e
00133924  mov        r0, r4
00133926  str.w      r7, [r4, #0x498]
0013392a  str.w      r5, [r4, #0x49c]
0013392e  bl         #0x133f0e
00133932  mov        r0, r4
00133934  str.w      r5, [r4, #0x498]
00133938  str.w      r5, [r4, #0x49c]
0013393c  bl         #0x133f0e
00133940  mov        r0, r4
00133942  str.w      r7, [r4, #0x498]
00133946  str.w      r6, [r4, #0x49c]
0013394a  bl         #0x133f0e
0013394e  ldr.w      r0, [r4, #0x4ec]
00133952  str.w      r0, [r4, #0x498]
00133956  ldr.w      r0, [r4, #0xb8]
0013395a  cmp        r0, #1
0013395c  bne.w      #0x133b1a
00133960  movs       r0, #9
00133962  str.w      r0, [r4, #0x49c]
00133966  mov        r0, r4
00133968  bl         #0x133f0e
0013396c  str.w      r7, [r4, #0x498]
00133970  ldr.w      r0, [r4, #0x504]
00133974  cmp        r0, #2
00133976  ite        ne
00133978  movne      r0, #5
0013397a  moveq      r0, #3
0013397c  str.w      r0, [r4, #0x49c]
00133980  mov        r0, r4
00133982  bl         #0x133f0e
00133986  movs       r5, #0
00133988  str.w      r5, [r4, #0x4f4]
0013398c  ldr.w      r0, [r4, #0x504]
00133990  cmp        r0, #1
00133992  blt        #0x1339c4
00133994  movs       r6, #4
00133996  movs       r7, #0xf
00133998  str.w      r5, [r4, #0x498]
0013399c  ldr.w      r0, [r4, #0x500]
001339a0  cmp        r0, #2
001339a2  mov        r0, r4
001339a4  itt        eq
001339a6  streq.w    r7, [r4, #0x498]
001339aa  streq.w    r6, [r4, #0x49c]
001339ae  bl         #0x133f0e
001339b2  ldr.w      r1, [r4, #0x4f4]
001339b6  ldr.w      r0, [r4, #0x504]
001339ba  adds       r1, #1
001339bc  cmp        r1, r0
001339be  str.w      r1, [r4, #0x4f4]
001339c2  blt        #0x133998
001339c4  movs       r1, #0
001339c6  movs       r7, #4
001339c8  movs       r6, #1
001339ca  str        r1, [sp, #0x10]
001339cc  movs       r1, #0
001339ce  nop        
001339d0  cmp        r0, #1
001339d2  str        r1, [sp, #0xc]
001339d4  blt.w      #0x133b08
001339d8  ldr.w      sl, [sp, #0x10]
001339dc  mov.w      sb, #0
001339e0  add.w      r8, r4, sl
001339e4  ldr.w      r0, [r8, #0xd8]
001339e8  str.w      r0, [r4, #0x498]
001339ec  movs       r0, #0xc
001339ee  str.w      r0, [r4, #0x49c]
001339f2  mov        r0, r4
001339f4  bl         #0x133f0e
001339f8  ldr.w      r0, [r8, #0xe8]
001339fc  add.w      r0, r0, r0, lsr #31
00133a00  asrs       r0, r0, #1
00133a02  str.w      r0, [r4, #0x498]
00133a06  movs       r0, #9
00133a08  str.w      r0, [r4, #0x49c]
00133a0c  mov        r0, r4
00133a0e  bl         #0x133f0e
00133a12  ldr.w      r0, [r8, #0x108]
00133a16  str.w      r0, [r4, #0x498]
00133a1a  movs       r0, #8
00133a1c  str.w      r0, [r4, #0x49c]
00133a20  mov        r0, r4
00133a22  bl         #0x133f0e
00133a26  mov        r0, r4
00133a28  str.w      r5, [r4, #0x498]
00133a2c  str.w      r7, [r4, #0x49c]
00133a30  bl         #0x133f0e
00133a34  mov        r0, r4
00133a36  str.w      r5, [r4, #0x498]
00133a3a  str.w      r6, [r4, #0x49c]
00133a3e  bl         #0x133f0e
00133a42  add.w      r0, sl, sl, lsl #1
00133a46  movs       r7, #5
00133a48  add.w      fp, r4, r0
00133a4c  ldr.w      r0, [fp, #0x118]
00133a50  cmp        r0, #0xe
00133a52  itt        eq
00133a54  moveq      r0, #0x10
00133a56  streq.w    r0, [fp, #0x118]
00133a5a  str.w      r0, [r4, #0x498]
00133a5e  str.w      r7, [r4, #0x49c]
00133a62  mov        r0, r4
00133a64  bl         #0x133f0e
00133a68  ldr.w      r0, [fp, #0x11c]
00133a6c  cmp        r0, #0xe
00133a6e  itt        eq
00133a70  moveq      r0, #0x10
00133a72  streq.w    r0, [fp, #0x11c]
00133a76  str.w      r0, [r4, #0x498]
00133a7a  str.w      r7, [r4, #0x49c]
00133a7e  mov        r0, r4
00133a80  bl         #0x133f0e
00133a84  ldr.w      r0, [fp, #0x120]
00133a88  cmp        r0, #0xe
00133a8a  itt        eq
00133a8c  moveq      r0, #0x10
00133a8e  streq.w    r0, [fp, #0x120]
00133a92  str.w      r0, [r4, #0x498]
00133a96  str.w      r7, [r4, #0x49c]
00133a9a  mov        r0, r4
00133a9c  bl         #0x133f0e
00133aa0  ldr.w      r0, [r8, #0x148]
00133aa4  movs       r7, #4
00133aa6  str.w      r0, [r4, #0x498]
00133aaa  mov        r0, r4
00133aac  str.w      r7, [r4, #0x49c]
00133ab0  bl         #0x133f0e
00133ab4  ldr.w      r0, [r8, #0x158]
00133ab8  str.w      r0, [r4, #0x498]
00133abc  movs       r0, #3
00133abe  str.w      r0, [r4, #0x49c]
00133ac2  mov        r0, r4
00133ac4  bl         #0x133f0e
00133ac8  mov        r0, r4
00133aca  str.w      r5, [r4, #0x498]
00133ace  str.w      r6, [r4, #0x49c]
00133ad2  bl         #0x133f0e
00133ad6  mov        r0, r4
00133ad8  str.w      r5, [r4, #0x498]
00133adc  str.w      r6, [r4, #0x49c]
00133ae0  bl         #0x133f0e
00133ae4  ldr.w      r0, [r8, #0x168]
00133ae8  str.w      r0, [r4, #0x498]
00133aec  mov        r0, r4
00133aee  str.w      r6, [r4, #0x49c]
00133af2  bl         #0x133f0e
00133af6  ldr.w      r0, [r4, #0x504]
00133afa  add.w      sb, sb, #1
00133afe  add.w      sl, sl, #4
00133b02  cmp        sb, r0
00133b04  blt.w      #0x1339e0
00133b08  ldr        r1, [sp, #0x10]
00133b0a  adds       r1, #8
00133b0c  str        r1, [sp, #0x10]
00133b0e  ldr        r1, [sp, #0xc]
00133b10  adds       r1, #1
00133b12  cmp        r1, #2
00133b14  bne.w      #0x1339d0
00133b18  b          #0x133c6c
00133b1a  movs       r0, #8
00133b1c  str.w      r0, [r4, #0x49c]
00133b20  mov        r0, r4
00133b22  bl         #0x133f0e
00133b26  ldr.w      r0, [r4, #0x504]
00133b2a  str.w      r7, [r4, #0x498]
00133b2e  str.w      r0, [r4, #0x49c]
00133b32  mov        r0, r4
00133b34  bl         #0x133f0e
00133b38  ldr.w      r0, [r4, #0x504]
00133b3c  cmp        r0, #1
00133b3e  blt.w      #0x133c6c
00133b42  movs       r7, #0
00133b44  movs       r5, #5
00133b46  mov.w      sb, #0
00133b4a  mov.w      fp, #0
00133b4e  nop        
00133b50  add.w      r8, r4, sb
00133b54  ldr.w      r0, [r8, #0xd8]
00133b58  str.w      r0, [r4, #0x498]
00133b5c  movs       r0, #0xc
00133b5e  str.w      r0, [r4, #0x49c]
00133b62  mov        r0, r4
00133b64  bl         #0x133f0e
00133b68  ldr.w      r0, [r8, #0xe8]
00133b6c  movs       r6, #9
00133b6e  add.w      r0, r0, r0, lsr #31
00133b72  asrs       r0, r0, #1
00133b74  str.w      r0, [r4, #0x498]
00133b78  mov        r0, r4
00133b7a  str.w      r6, [r4, #0x49c]
00133b7e  bl         #0x133f0e
00133b82  ldr.w      r0, [r8, #0x108]
00133b86  str.w      r0, [r4, #0x498]
00133b8a  movs       r0, #8
00133b8c  str.w      r0, [r4, #0x49c]
00133b90  mov        r0, r4
00133b92  bl         #0x133f0e
00133b96  mov        r0, r4
00133b98  str.w      r7, [r4, #0x498]
00133b9c  str.w      r6, [r4, #0x49c]
00133ba0  movs       r6, #1
00133ba2  bl         #0x133f0e
00133ba6  mov        r0, r4
00133ba8  str.w      r7, [r4, #0x498]
00133bac  str.w      r6, [r4, #0x49c]
00133bb0  bl         #0x133f0e
00133bb4  add.w      r0, sb, sb, lsl #1
00133bb8  add.w      sl, r4, r0
00133bbc  ldr.w      r0, [sl, #0x118]
00133bc0  cmp        r0, #0xe
00133bc2  itt        eq
00133bc4  moveq      r0, #0x10
00133bc6  streq.w    r0, [sl, #0x118]
00133bca  str.w      r0, [r4, #0x498]
00133bce  str.w      r5, [r4, #0x49c]
00133bd2  mov        r0, r4
00133bd4  bl         #0x133f0e
00133bd8  ldr.w      r0, [sl, #0x11c]
00133bdc  cmp        r0, #0xe
00133bde  itt        eq
00133be0  moveq      r0, #0x10
00133be2  streq.w    r0, [sl, #0x11c]
00133be6  str.w      r0, [r4, #0x498]
00133bea  str.w      r5, [r4, #0x49c]
00133bee  mov        r0, r4
00133bf0  bl         #0x133f0e
00133bf4  ldr.w      r0, [sl, #0x120]
00133bf8  cmp        r0, #0xe
00133bfa  itt        eq
00133bfc  moveq      r0, #0x10
00133bfe  streq.w    r0, [sl, #0x120]
00133c02  str.w      r0, [r4, #0x498]
00133c06  str.w      r5, [r4, #0x49c]
00133c0a  mov        r0, r4
00133c0c  bl         #0x133f0e
00133c10  ldr.w      r0, [r8, #0x148]
00133c14  str.w      r0, [r4, #0x498]
00133c18  movs       r0, #4
00133c1a  str.w      r0, [r4, #0x49c]
00133c1e  mov        r0, r4
00133c20  bl         #0x133f0e
00133c24  ldr.w      r0, [r8, #0x158]
00133c28  str.w      r0, [r4, #0x498]
00133c2c  movs       r0, #3
00133c2e  str.w      r0, [r4, #0x49c]
00133c32  mov        r0, r4
00133c34  bl         #0x133f0e
00133c38  movs       r7, #0
00133c3a  mov        r0, r4
00133c3c  str.w      r7, [r4, #0x498]
00133c40  str.w      r6, [r4, #0x49c]
00133c44  bl         #0x133f0e
00133c48  ldr.w      r0, [r8, #0x168]
00133c4c  str.w      r0, [r4, #0x498]
00133c50  mov        r0, r4
00133c52  str.w      r6, [r4, #0x49c]
00133c56  bl         #0x133f0e
00133c5a  ldr.w      r0, [r4, #0x504]
00133c5e  add.w      fp, fp, #1
00133c62  add.w      sb, sb, #4
00133c66  cmp        fp, r0
00133c68  blt.w      #0x133b50
00133c6c  ldr.w      r0, [r4, #0x488]
00133c70  ldr.w      r1, [r4, #0x4a8]
00133c74  adds       r0, #1
00133c76  and        r0, r0, #0xf
00133c7a  str.w      r0, [r4, #0x488]
00133c7e  add.w      r0, r4, r0, lsl #2
00133c82  str.w      r1, [r0, #0x188]
00133c86  movs       r0, #0
00133c88  str.w      r0, [r4, #0x4f8]
00133c8c  ldr.w      r0, [r4, #0x494]
00133c90  ldr.w      r2, [r4, #0x500]
00133c94  lsls       r0, r0, #3
00133c96  cmp        r2, #1
00133c98  str.w      r0, [r4, #0x4c4]
00133c9c  blt.w      #0x133ea2
00133ca0  movw       r1, #0x5624
00133ca4  movw       r8, #0x490c
00133ca8  ldr.w      r0, [r4, #0x504]
00133cac  add        r1, r4
00133cae  movt       r8, #0x30
00133cb2  str        r1, [sp, #0x10]
00133cb4  add.w      r1, r4, #0x4c
00133cb8  str        r1, [sp, #0xc]
00133cba  add.w      r1, r4, #0xe8
00133cbe  str        r1, [sp, #8]
00133cc0  add.w      r1, r4, #0x118
00133cc4  str        r1, [sp, #4]
00133cc6  movs       r1, #0
00133cc8  ldrd       fp, sl, [sp, #4]
00133ccc  movs       r3, #0
00133cce  cmp        r0, #1
00133cd0  str.w      r3, [r4, #0x4f4]
00133cd4  blt.w      #0x133e96
00133cd8  movs       r2, #0
00133cda  nop        
00133cdc  ldr.w      sb, [sp, #0x10]
00133ce0  movw       r0, #0x197c
00133ce4  add.w      r3, r1, r1, lsl #3
00133ce8  ldr        r6, [sp, #0xc]
00133cea  mla        r0, r2, r0, sb
00133cee  add.w      r0, r0, r3, lsl #8
00133cf2  str.w      r0, [r4, #0x4ac]
00133cf6  add.w      r0, r4, r1, lsl #3
00133cfa  add.w      r0, r0, r2, lsl #2
00133cfe  ldr.w      r3, [r0, #0x148]
00133d02  ldr.w      r0, [r0, #0x158]
00133d06  add        r0, r3
00133d08  add.w      r0, r6, r0, lsl #2
00133d0c  ldr        r5, [r0, #8]
00133d0e  add.w      r0, sl, r1, lsl #3
00133d12  ldr.w      r7, [r0, r2, lsl #2]
00133d16  add.w      r0, r6, r3, lsl #2
00133d1a  ldr        r6, [r0, #4]
00133d1c  add.w      r0, r1, r1, lsl #1
00133d20  add.w      r1, r2, r2, lsl #1
00133d24  add.w      r0, fp, r0, lsl #3
00133d28  ldr.w      r0, [r0, r1, lsl #2]
00133d2c  cmp        r6, r7
00133d2e  it         gt
00133d30  movgt      r6, r7
00133d32  str.w      r0, [r4, #0x4b8]
00133d36  movs       r0, #0
00133d38  str.w      r0, [r4, #0x4bc]
00133d3c  mov        r0, r4
00133d3e  str.w      r6, [r4, #0x4c0]
00133d42  bl         #0x133f84
00133d46  cmp        r5, r7
00133d48  it         gt
00133d4a  movgt      r5, r7
00133d4c  ldr.w      r1, [r4, #0x4f8]
00133d50  ldr.w      r0, [r4, #0x4f4]
00133d54  add.w      r1, r1, r1, lsl #1
00133d58  add.w      r0, r0, r0, lsl #1
00133d5c  add.w      r1, fp, r1, lsl #3
00133d60  add.w      r0, r1, r0, lsl #2
00133d64  ldr        r0, [r0, #4]
00133d66  str.w      r0, [r4, #0x4b8]
00133d6a  mov        r0, r4
00133d6c  str.w      r6, [r4, #0x4bc]
00133d70  str.w      r5, [r4, #0x4c0]
00133d74  bl         #0x133f84
00133d78  ldr.w      r1, [r4, #0x4f8]
00133d7c  ldr.w      r0, [r4, #0x4f4]
00133d80  add.w      r1, r1, r1, lsl #1
00133d84  add.w      r0, r0, r0, lsl #1
00133d88  add.w      r1, fp, r1, lsl #3
00133d8c  add.w      r0, r1, r0, lsl #2
00133d90  add.w      r1, r4, #0x4b8
00133d94  ldr        r0, [r0, #8]
00133d96  stm        r1!, {r0, r5, r7}
00133d98  mov        r0, r4
00133d9a  bl         #0x133f84
00133d9e  ldr.w      r1, [r4, #0x4f8]
00133da2  ldr.w      r2, [r4, #0x4f4]
00133da6  add.w      r0, sl, r1, lsl #3
00133daa  add.w      r7, r1, r1, lsl #3
00133dae  ldr.w      r3, [r0, r2, lsl #2]
00133db2  movw       r0, #0x197c
00133db6  mla        r0, r2, r0, sb
00133dba  add.w      r0, r0, r7, lsl #8
00133dbe  add.w      r7, r4, r1, lsl #3
00133dc2  add.w      r0, r0, r3, lsl #2
00133dc6  add.w      r7, r7, r2, lsl #2
00133dca  str.w      r0, [r4, #0x4ac]
00133dce  ldr.w      r7, [r7, #0xf8]
00133dd2  subs       r3, r7, r3
00133dd4  cmp        r3, #4
00133dd6  blt        #0x133e82
00133dd8  movw       r5, #0x4994
00133ddc  mov.w      r1, #-1
00133de0  add.w      sb, r1, r3, lsr #2
00133de4  movt       r5, #0x30
00133de8  b          #0x133df4
00133dea  nop        
00133dec  ldr.w      r0, [r4, #0x4ac]
00133df0  sub.w      sb, sb, #1
00133df4  ldrd       r1, r3, [r0]
00133df8  lsrs       r2, r1, #0x1f
00133dfa  cmp        r1, #0
00133dfc  it         ne
00133dfe  movne      r1, #1
00133e00  lsls       r1, r1, #3
00133e02  cbz        r3, #0x133e0e
00133e04  lsls       r2, r2, #1
00133e06  orr        r1, r1, #4
00133e0a  orr.w      r2, r2, r3, lsr #31
00133e0e  ldr        r3, [r0, #8]
00133e10  cbz        r3, #0x133e1a
00133e12  lsrs       r3, r3, #0x1f
00133e14  adds       r1, #2
00133e16  orr.w      r2, r3, r2, lsl #1
00133e1a  ldr        r3, [r0, #0xc]
00133e1c  cbz        r3, #0x133e26
00133e1e  lsrs       r3, r3, #0x1f
00133e20  adds       r1, #1
00133e22  orr.w      r2, r3, r2, lsl #1
00133e26  adds       r0, #0x10
00133e28  str.w      r0, [r4, #0x4ac]
00133e2c  ldr.w      r7, [r4, #0x4f8]
00133e30  ldr.w      r3, [r4, #0x4f4]
00133e34  ldr.w      r0, [r4, #0x4c4]
00133e38  add.w      r7, r4, r7, lsl #3
00133e3c  add.w      r3, r7, r3, lsl #2
00133e40  ldr.w      r7, [r3, #0x168]
00133e44  add.w      r7, r5, r7, lsl #2
00133e48  ldr.w      r7, [r7, #0x80]
00133e4c  ldrsh.w    r7, [r7, r1, lsl #1]
00133e50  add        r2, r7
00133e52  str.w      r2, [r4, #0x498]
00133e56  ldr.w      r2, [r3, #0x168]
00133e5a  add.w      r2, r8, r2, lsl #2
00133e5e  ldr.w      r2, [r2, #0x80]
00133e62  ldrsb      r1, [r2, r1]
00133e64  add        r0, r1
00133e66  str.w      r1, [r4, #0x49c]
00133e6a  str.w      r0, [r4, #0x4c4]
00133e6e  mov        r0, r4
00133e70  bl         #0x134116
00133e74  cmp.w      sb, #1
00133e78  bge        #0x133dec
00133e7a  ldr.w      r2, [r4, #0x4f4]
00133e7e  ldr.w      r1, [r4, #0x4f8]
00133e82  adds       r2, #1
00133e84  str.w      r2, [r4, #0x4f4]
00133e88  ldr.w      r0, [r4, #0x504]
00133e8c  cmp        r2, r0
00133e8e  blt.w      #0x133cdc
00133e92  ldr.w      r2, [r4, #0x500]
00133e96  adds       r1, #1
00133e98  cmp        r1, r2
00133e9a  str.w      r1, [r4, #0x4f8]
00133e9e  blt.w      #0x133ccc
00133ea2  ldr.w      r0, [r4, #0x4f0]
00133ea6  cmp        r0, #1
00133ea8  str.w      r0, [r4, #0x4a0]
00133eac  blt        #0x133ee0
00133eae  ldr.w      r0, [r4, #0x490]
00133eb2  movs       r5, #1
00133eb4  str.w      r0, [r4, #0x498]
00133eb8  mov        r0, r4
00133eba  str.w      r5, [r4, #0x49c]
00133ebe  bl         #0x134116
00133ec2  ldr.w      r1, [r4, #0x4a0]
00133ec6  ldr.w      r0, [r4, #0x490]
00133eca  subs       r1, #1
00133ecc  eor        r0, r0, #1
00133ed0  cmp        r1, #0
00133ed2  str.w      r0, [r4, #0x490]
00133ed6  str.w      r1, [r4, #0x4a0]
00133eda  bgt        #0x133eb4
00133edc  ldr.w      r0, [r4, #0x4f0]
00133ee0  ldr.w      r2, [r4, #0x4c4]
00133ee4  ldr.w      r1, [r4, #0x4a8]
00133ee8  ldr.w      r7, [r4, #0x4ec]
00133eec  ldr.w      r3, [r4, #0x4e8]
00133ef0  add        r0, r2
00133ef2  str.w      r0, [r4, #0x4c4]
00133ef6  subs       r0, r1, r0
00133ef8  add.w      r0, r7, r0, asr #3
00133efc  str.w      r0, [r4, #0x4ec]
00133f00  subs.w     r0, r3, r0, lsl #3
00133f04  it         ne
00133f06  movne      r0, #9
00133f08  add        sp, #0x14
00133f0a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00133f0e  push       {r4, lr}
00133f10  ldr.w      ip, [r0, #0x488]
00133f14  ldr.w      r3, [r0, #0x49c]
00133f18  add.w      r2, r0, ip, lsl #2
00133f1c  cmp        r3, #1
00133f1e  ldr.w      lr, [r2, #0x1c8]
00133f22  str.w      lr, [r0, #0x4a4]
00133f26  blt        #0x133f7a
00133f28  and        r1, lr, #7
00133f2c  rsb.w      r2, r1, #8
00133f30  mov        r1, r2
00133f32  cmp        r3, r2
00133f34  it         lt
00133f36  movlt      r1, r3
00133f38  subs       r3, r3, r1
00133f3a  subs       r2, r2, r1
00133f3c  str.w      r3, [r0, #0x49c]
00133f40  ldr.w      r4, [r0, #0x498]
00133f44  asr.w      r3, r4, r3
00133f48  lsl.w      r2, r3, r2
00133f4c  add.w      r3, ip, ip, lsl #2
00133f50  add.w      r3, r0, r3, lsl #3
00133f54  add.w      r3, r3, lr, asr #3
00133f58  ldrb.w     r4, [r3, #0x208]
00133f5c  orrs       r2, r4
00133f5e  strb.w     r2, [r3, #0x208]
00133f62  ldr.w      r3, [r0, #0x49c]
00133f66  ldr.w      r2, [r0, #0x4a4]
00133f6a  ldr.w      ip, [r0, #0x488]
00133f6e  add.w      lr, r2, r1
00133f72  cmp        r3, #0
00133f74  str.w      lr, [r0, #0x4a4]
00133f78  bgt        #0x133f28
00133f7a  add.w      r0, r0, ip, lsl #2
00133f7e  str.w      lr, [r0, #0x1c8]
00133f82  pop        {r4, pc}
00133f84  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00133f88  sub        sp, #4
00133f8a  ldr.w      r7, [r0, #0x4b8]
00133f8e  cmp        r7, #0
00133f90  beq.w      #0x134110
00133f94  mov        r4, r0
00133f96  ldr.w      r6, [r0, #0x4bc]
00133f9a  ldr.w      r0, [r0, #0x4c0]
00133f9e  cmp        r6, r0
00133fa0  bge.w      #0x134110
00133fa4  movw       fp, #0x490c
00133fa8  add.w      sl, r4, #0x4c8
00133fac  movt       fp, #0x30
00133fb0  b          #0x133fb8
00133fb2  nop        
00133fb4  ldr.w      r7, [r4, #0x4b8]
00133fb8  ldr.w      r0, [r4, #0x4ac]
00133fbc  movs       r1, #0x14
00133fbe  ldr.w      r8, [r0, r6, lsl #2]
00133fc2  add.w      r0, r0, r6, lsl #2
00133fc6  str.w      r8, [r4, #0x4b0]
00133fca  ldr.w      sb, [r0, #4]
00133fce  mov        r0, sl
00133fd0  str.w      sb, [r4, #0x4b4]
00133fd4  bl         #0x1369fa
00133fd8  movw       r0, #0x7ed8
00133fdc  cmp.w      r8, #-1
00133fe0  movt       r0, #0
00133fe4  ldr.w      r1, [r0, r7, lsl #2]
00133fe8  str.w      r1, [r4, #0x4dc]
00133fec  str.w      r1, [r4, #0x4e0]
00133ff0  ble        #0x133ff8
00133ff2  movs       r0, #0
00133ff4  b          #0x134006
00133ff6  nop        
00133ff8  movs       r0, #1
00133ffa  rsb.w      r8, r8, #0
00133ffe  str.w      r0, [r4, #0x4d4]
00134002  str.w      r8, [r4, #0x4b0]
00134006  cmp.w      sb, #-1
0013400a  ble        #0x134010
0013400c  movs       r2, #0
0013400e  b          #0x13401e
00134010  movs       r2, #1
00134012  rsb.w      sb, sb, #0
00134016  str.w      r2, [r4, #0x4d8]
0013401a  str.w      sb, [r4, #0x4b4]
0013401e  cmp        r7, #0x10
00134020  str.w      r0, [r4, #0x4e4]
00134024  blt        #0x13404c
00134026  cmp.w      r8, #0xf
0013402a  blt        #0x134050
0013402c  movs       r3, #0xf
0013402e  str.w      r1, [r4, #0x4d0]
00134032  str.w      r3, [r4, #0x4b0]
00134036  mvn        r3, #0x1d
0013403a  add.w      r3, r3, r8, lsl #1
0013403e  mov.w      r8, #0xf
00134042  add        r0, r3
00134044  mov        r3, r1
00134046  str.w      r0, [r4, #0x4e4]
0013404a  b          #0x134052
0013404c  movs       r3, #0
0013404e  b          #0x13407a
00134050  movs       r3, #0
00134052  cmp.w      sb, #0xf
00134056  blt        #0x134074
00134058  add        r3, r1
0013405a  lsls       r0, r1
0013405c  sub.w      r1, sb, #0xf
00134060  movs       r5, #0xf
00134062  mov.w      sb, #0xf
00134066  orrs       r0, r1
00134068  str.w      r5, [r4, #0x4b4]
0013406c  str.w      r3, [r4, #0x4d0]
00134070  str.w      r0, [r4, #0x4e4]
00134074  movs       r1, #0x10
00134076  str.w      r1, [r4, #0x4e0]
0013407a  cmp.w      r8, #0
0013407e  itte       ne
00134080  movne.w    r5, #-1
00134084  strne.w    r5, [r4, #0x4cc]
00134088  moveq      r5, #0
0013408a  cmp.w      sb, #0
0013408e  beq        #0x13409e
00134090  subs       r5, #1
00134092  orr.w      r0, r2, r0, lsl #1
00134096  str.w      r5, [r4, #0x4cc]
0013409a  str.w      r0, [r4, #0x4e4]
0013409e  mla        r0, r8, r1, sb
001340a2  subs       r1, r3, r5
001340a4  str.w      r0, [r4, #0x4b0]
001340a8  str.w      r1, [r4, #0x4d0]
001340ac  movw       r1, #0x4994
001340b0  movt       r1, #0x30
001340b4  ldr.w      r1, [r1, r7, lsl #2]
001340b8  ldrsh.w    r1, [r1, r0, lsl #1]
001340bc  str.w      r1, [r4, #0x4c8]
001340c0  ldr.w      r2, [fp, r7, lsl #2]
001340c4  ldrsb      r0, [r2, r0]
001340c6  str.w      r1, [r4, #0x498]
001340ca  add        r0, r5
001340cc  str.w      r0, [r4, #0x49c]
001340d0  str.w      r0, [r4, #0x4cc]
001340d4  mov        r0, r4
001340d6  bl         #0x134116
001340da  ldr.w      r0, [r4, #0x4d0]
001340de  ldr.w      r1, [r4, #0x4e4]
001340e2  str.w      r1, [r4, #0x498]
001340e6  str.w      r0, [r4, #0x49c]
001340ea  mov        r0, r4
001340ec  bl         #0x134116
001340f0  ldr.w      r1, [r4, #0x4c4]
001340f4  ldr.w      r2, [r4, #0x4cc]
001340f8  ldr.w      r0, [r4, #0x4c0]
001340fc  ldr.w      r3, [r4, #0x4d0]
00134100  adds       r6, #2
00134102  add        r1, r2
00134104  cmp        r6, r0
00134106  add        r1, r3
00134108  str.w      r1, [r4, #0x4c4]
0013410c  blt.w      #0x133fb4
00134110  add        sp, #4
00134112  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00134116  push       {r4, r5, r7, lr}
00134118  ldr.w      r1, [r0, #0x49c]
0013411c  cmp        r1, #1
0013411e  it         lt
00134120  poplt      {r4, r5, r7, pc}
00134122  mov.w      ip, #8
00134126  mov.w      lr, #0
0013412a  nop        
0013412c  ldr.w      r2, [r0, #0x514]
00134130  cmp        r2, #0
00134132  bne        #0x1341de
00134134  str.w      ip, [r0, #0x514]
00134138  ldr.w      r3, [r0, #0x510]
0013413c  ldr.w      r1, [r0, #0x48c]
00134140  ldr.w      r2, [r0, #0x50c]
00134144  adds       r3, #1
00134146  add.w      r4, r0, r1, lsl #2
0013414a  str.w      r3, [r0, #0x510]
0013414e  ldr.w      r4, [r4, #0x188]
00134152  cmp        r2, r4
00134154  blt        #0x1341d0
00134156  subs       r4, r2, r4
00134158  str.w      r4, [r0, #0x50c]
0013415c  ldr.w      r2, [r0, #0x494]
00134160  cmp        r2, #1
00134162  blt        #0x1341b8
00134164  add.w      r1, r1, r1, lsl #2
00134168  adds       r2, r0, r3
0013416a  add.w      r1, r0, r1, lsl #3
0013416e  ldrb.w     r1, [r1, #0x208]
00134172  strb.w     r1, [r2, #0x824]
00134176  ldr.w      r2, [r0, #0x494]
0013417a  cmp        r2, #2
0013417c  blt        #0x1341ac
0013417e  movs       r1, #0
00134180  ldr.w      r2, [r0, #0x48c]
00134184  ldr.w      r3, [r0, #0x510]
00134188  add.w      r2, r2, r2, lsl #2
0013418c  add        r3, r1
0013418e  add.w      r2, r1, r2, lsl #3
00134192  add        r3, r0
00134194  add        r2, r0
00134196  ldrb.w     r2, [r2, #0x209]
0013419a  strb.w     r2, [r3, #0x825]
0013419e  adds       r3, r1, #1
001341a0  adds       r1, #2
001341a2  ldr.w      r2, [r0, #0x494]
001341a6  cmp        r1, r2
001341a8  mov        r1, r3
001341aa  blt        #0x134180
001341ac  ldr.w      r1, [r0, #0x48c]
001341b0  ldr.w      r4, [r0, #0x50c]
001341b4  ldr.w      r3, [r0, #0x510]
001341b8  adds       r1, #1
001341ba  add.w      r4, r4, r2, lsl #3
001341be  add        r3, r2
001341c0  and        r1, r1, #0xf
001341c4  str.w      r4, [r0, #0x50c]
001341c8  str.w      r3, [r0, #0x510]
001341cc  str.w      r1, [r0, #0x48c]
001341d0  adds       r1, r0, r3
001341d2  strb.w     lr, [r1, #0x824]
001341d6  ldr.w      r1, [r0, #0x49c]
001341da  ldr.w      r2, [r0, #0x514]
001341de  mov        r3, r2
001341e0  cmp        r1, r2
001341e2  it         lt
001341e4  movlt      r3, r1
001341e6  subs       r2, r2, r3
001341e8  subs       r1, r1, r3
001341ea  str.w      r2, [r0, #0x514]
001341ee  str.w      r1, [r0, #0x49c]
001341f2  ldr.w      r4, [r0, #0x498]
001341f6  ldr.w      r5, [r0, #0x510]
001341fa  asr.w      r1, r4, r1
001341fe  lsls       r1, r2
00134200  adds       r2, r0, r5
00134202  ldrb.w     r4, [r2, #0x824]
00134206  orrs       r1, r4
00134208  strb.w     r1, [r2, #0x824]
0013420c  ldr.w      r2, [r0, #0x50c]
00134210  ldr.w      r1, [r0, #0x49c]
00134214  add        r2, r3
00134216  cmp        r1, #0
00134218  str.w      r2, [r0, #0x50c]
0013421c  bgt.w      #0x13412c
00134220  pop        {r4, r5, r7, pc}
00134222  movs       r0, r0
00134224  push       {r4, lr}
00134226  mov        r4, r0
00134228  movs       r0, #0
0013422a  str.w      r0, [r4, #0x4fc]
0013422e  ldr.w      r2, [r4, #0x518]
00134232  ldr.w      r0, [r4, #0x494]
00134236  ldr.w      r1, [r4, #0x500]
0013423a  lsls       r2, r2, #3
0013423c  cmp        r1, #2
0013423e  sub.w      r0, r2, r0, lsl #3
00134242  str.w      r2, [r4, #0x4a8]
00134246  str.w      r0, [r4, #0x508]
0013424a  itt        eq
0013424c  asreq      r0, r0, #1
0013424e  streq.w    r0, [r4, #0x508]
00134252  mov        r0, r4
00134254  bl         #0x1350b6
00134258  mov        r0, r4
0013425a  bl         #0x136456
0013425e  mov        r0, r4
00134260  pop.w      {r4, lr}
00134264  b.w        #0x13382c
00134268  push       {r4, r5, r6, r7, lr}
0013426a  sub        sp, #4
0013426c  mov        r4, r0
0013426e  ldr.w      r0, [r0, #0xbc]
00134272  cmp        r0, #2
00134274  bne        #0x1342c2
00134276  ldr.w      r0, [r4, #0x504]
0013427a  cmp        r0, #1
0013427c  bne        #0x1342c2
0013427e  ldr.w      r0, [r4, #0xd0]
00134282  cmp        r0, #1
00134284  blt        #0x1342c2
00134286  movw       r1, #0x6fa0
0013428a  mov.w      ip, #0
0013428e  movw       lr, #0x5624
00134292  movs       r3, #0
00134294  add        r1, r4
00134296  nop        
00134298  ldr        r5, [r4, #0x3c]
0013429a  add        r5, r3
0013429c  ldr.w      r0, [r1, r5, lsl #2]
001342a0  add.w      r5, r4, r5, lsl #2
001342a4  ldr.w      r2, [r5, lr]
001342a8  add        r0, r2
001342aa  asrs       r0, r0, #1
001342ac  str.w      r0, [r5, lr]
001342b0  ldr        r0, [r4, #0x3c]
001342b2  add        r0, r3
001342b4  adds       r3, #1
001342b6  str.w      ip, [r1, r0, lsl #2]
001342ba  ldr.w      r0, [r4, #0xd0]
001342be  cmp        r3, r0
001342c0  blt        #0x134298
001342c2  mov        r0, r4
001342c4  bl         #0x134224
001342c8  movw       r0, #0x1df
001342cc  str        r0, [r4, #0x3c]
001342ce  ldr.w      r0, [r4, #0x504]
001342d2  cmp        r0, #1
001342d4  blt        #0x13430c
001342d6  ldr        r2, [r4, #0x38]
001342d8  movw       r1, #0x5624
001342dc  movw       ip, #0xf884
001342e0  movs       r3, #0
001342e2  movw       lr, #0x197c
001342e6  add        r1, r4
001342e8  movt       ip, #0xffff
001342ec  lsls       r2, r2, #2
001342ee  nop        
001342f0  adds       r4, r1, r2
001342f2  mov        r5, ip
001342f4  adds       r7, r4, r5
001342f6  adds       r6, r1, r5
001342f8  adds       r5, #4
001342fa  ldr.w      r7, [r7, #0x77c]
001342fe  str.w      r7, [r6, #0x77c]
00134302  bne        #0x1342f4
00134304  adds       r3, #1
00134306  add        r1, lr
00134308  cmp        r3, r0
0013430a  blt        #0x1342f0
0013430c  add        sp, #4
0013430e  pop        {r4, r5, r6, r7, pc}
00134310  movw       r2, #0x6a48
00134314  ldr.w      r1, [r0, #0xb8]
00134318  ldr.w      ip, [r0, #0xcc]
0013431c  movs       r3, #0
0013431e  movt       r2, #0x13
00134322  add.w      r1, r2, r1, lsl #6
00134326  nop        
00134328  ldr.w      r2, [r1, r3, lsl #2]
0013432c  cmp        r2, ip
0013432e  bge        #0x13433e
00134330  adds       r3, #1
00134332  cmp        r3, #0xf
00134334  blo        #0x134328
00134336  movs       r2, #0xe
00134338  str        r2, [r0, #0x40]
0013433a  ldr        r2, [r1, #0x38]
0013433c  b          #0x134340
0013433e  str        r3, [r0, #0x40]
00134340  str.w      r2, [r0, #0xcc]
00134344  movs       r0, #0
00134346  bx         lr
00134348  push       {r4, r5, r6, r7, lr}
0013434a  ldr.w      r1, [r0, #0xbc]
0013434e  cmp        r1, #1
00134350  bne        #0x13435a
00134352  movs       r1, #3
00134354  str.w      r1, [r0, #0xc8]
00134358  b          #0x134364
0013435a  ldr.w      ip, [r0, #0xc8]
0013435e  cmp.w      ip, #3
00134362  bne        #0x13436c
00134364  movs       r1, #1
00134366  mov.w      ip, #3
0013436a  b          #0x13436e
0013436c  movs       r1, #2
0013436e  str.w      r1, [r0, #0x504]
00134372  ldr.w      r3, [r0, #0xcc]
00134376  ldr.w      r2, [r0, #0xc0]
0013437a  cmp        r3, #0
0013437c  str.w      r2, [r0, #0xc4]
00134380  beq        #0x134390
00134382  movw       r7, #0x5dc0
00134386  add.w      r1, r0, #0x500
0013438a  cmp        r2, r7
0013438c  bgt        #0x1343a2
0013438e  b          #0x1343c8
00134390  movw       r1, #0x5dc1
00134394  cmp        r2, r1
00134396  blt        #0x1343b4
00134398  movs       r3, #0x80
0013439a  add.w      r1, r0, #0x500
0013439e  str.w      r3, [r0, #0xcc]
001343a2  movs       r7, #2
001343a4  movw       r4, #0xff8
001343a8  mov.w      lr, #1
001343ac  str        r7, [r1]
001343ae  mov.w      r1, #0x480
001343b2  b          #0x1343d8
001343b4  movw       r1, #0x2ee0
001343b8  movs       r3, #0x10
001343ba  cmp        r2, r1
001343bc  it         gt
001343be  movgt      r3, #0x20
001343c0  str.w      r3, [r0, #0xcc]
001343c4  add.w      r1, r0, #0x500
001343c8  movs       r7, #1
001343ca  mov.w      r4, #0x7f8
001343ce  mov.w      lr, #0
001343d2  str        r7, [r1]
001343d4  mov.w      r1, #0x240
001343d8  str.w      r4, [r0, #0x524]
001343dc  str.w      lr, [r0, #0xb8]
001343e0  str        r1, [r0, #0x38]
001343e2  movw       r1, #0x5dbf
001343e6  cmp        r2, r1
001343e8  ble        #0x134406
001343ea  movw       r1, #0xac43
001343ee  cmp        r2, r1
001343f0  bgt        #0x134422
001343f2  movw       r1, #0x5dc0
001343f6  cmp        r2, r1
001343f8  beq        #0x13444c
001343fa  cmp.w      r2, #0x7d00
001343fe  bne        #0x13443e
00134400  movs       r1, #2
00134402  movs       r4, #6
00134404  b          #0x134462
00134406  movw       r1, #0x2b11
0013440a  cmp        r2, r1
0013440c  beq        #0x134438
0013440e  cmp.w      r2, #0x3e80
00134412  beq        #0x134452
00134414  movw       r1, #0x5622
00134418  cmp        r2, r1
0013441a  bne        #0x13443e
0013441c  movs       r1, #0
0013441e  movs       r4, #4
00134420  b          #0x134462
00134422  movw       r1, #0xbb80
00134426  cmp        r2, r1
00134428  beq        #0x134458
0013442a  movw       r1, #0xac44
0013442e  cmp        r2, r1
00134430  bne        #0x13443e
00134432  movs       r1, #0
00134434  movs       r4, #7
00134436  b          #0x134462
00134438  movs       r1, #0
0013443a  movs       r4, #1
0013443c  b          #0x134462
0013443e  movw       r1, #0x2ee0
00134442  cmp        r2, r1
00134444  bne        #0x13445e
00134446  movs       r1, #1
00134448  movs       r4, #2
0013444a  b          #0x134462
0013444c  movs       r1, #1
0013444e  movs       r4, #5
00134450  b          #0x134462
00134452  movs       r1, #2
00134454  movs       r4, #3
00134456  b          #0x134462
00134458  movs       r1, #1
0013445a  movs       r4, #8
0013445c  b          #0x134462
0013445e  movs       r1, #2
00134460  movs       r4, #0
00134462  str        r1, [r0, #0x44]
00134464  movw       r5, #0x6a48
00134468  str.w      r4, [r0, #0xd4]
0013446c  movt       r5, #0x13
00134470  add.w      r6, r5, lr, lsl #6
00134474  movs       r5, #0
00134476  nop        
00134478  ldr.w      r7, [r6, r5, lsl #2]
0013447c  cmp        r7, r3
0013447e  bge        #0x13448a
00134480  adds       r5, #1
00134482  cmp        r5, #0xf
00134484  blo        #0x134478
00134486  movs       r5, #0xe
00134488  ldr        r7, [r6, #0x38]
0013448a  str        r5, [r0, #0x40]
0013448c  movw       r6, #0x6b08
00134490  str.w      r7, [r0, #0xcc]
00134494  cmp.w      ip, #2
00134498  mov.w      r7, #0x2a
0013449c  itte       ls
0013449e  adrls      r3, #0xa4
001344a0  ldrls.w    r3, [r3, ip, lsl #2]
001344a4  movhi      r3, #0
001344a6  movt       r6, #0x13
001344aa  cmp.w      r2, #0x3e80
001344ae  add.w      r2, lr, lr, lsl #1
001344b2  smlabb     r4, r4, r7, r6
001344b6  rsb        r3, r3, r3, lsl #3
001344ba  add.w      r3, r4, r3, lsl #1
001344be  add        r3, r5
001344c0  ldrsb      r3, [r3, #-0x1]
001344c4  str.w      r3, [r0, #0xb4]
001344c8  it         lt
001344ca  addlt      r1, #6
001344cc  movs       r3, #0x5c
001344ce  add        r1, r2
001344d0  movw       r2, #0x6c84
001344d4  movt       r2, #0x13
001344d8  smlabb     r1, r1, r3, r2
001344dc  add.w      r2, r0, #0x4c
001344e0  movs       r3, #0
001344e2  nop        
001344e4  ldr.w      r7, [r1, r3, lsl #2]
001344e8  str.w      r7, [r2, r3, lsl #2]
001344ec  adds       r3, #1
001344ee  cmp        r3, #0x17
001344f0  bne        #0x1344e4
001344f2  sub.w      r1, ip, #1
001344f6  movs       r2, #0x24
001344f8  clz        r1, r1
001344fc  lsrs       r1, r1, #5
001344fe  lsls       r1, r1, #1
00134500  str        r1, [r0, #0x48]
00134502  ldr.w      r1, [r0, #0x504]
00134506  cmp        r1, #1
00134508  mov.w      r1, #0x15
0013450c  it         eq
0013450e  moveq      r2, #0x15
00134510  it         eq
00134512  moveq      r1, #0xd
00134514  ldr.w      r3, [r0, #0xb8]
00134518  ldr.w      r7, [r0, #0xc4]
0013451c  ldr.w      r6, [r0, #0xcc]
00134520  cmp        r3, #1
00134522  it         eq
00134524  moveq      r1, r2
00134526  str.w      r1, [r0, #0x494]
0013452a  movw       r1, #0x1940
0013452e  movt       r1, #1
00134532  mla        r1, r3, r1, r1
00134536  muls       r1, r6, r1
00134538  sdiv       r1, r1, r7
0013453c  str.w      r1, [r0, #0x518]
00134540  pop        {r4, r5, r6, r7, pc}
00134542  nop        
00134544  movs       r2, r0
00134546  movs       r0, r0
00134548  movs       r1, r0
0013454a  movs       r0, r0
0013454c  movs       r2, r0
0013454e  movs       r0, r0
00134550  push       {r4, lr}
00134552  movs       r1, #0
00134554  mov        r4, r0
00134556  movs       r3, #0x20
00134558  movs       r2, #0xb4
0013455a  movw       ip, #0xac44
0013455e  mov.w      lr, #2
00134562  str.w      r1, [r0, #0x48c]
00134566  movs       r0, #4
00134568  strd       r2, r2, [r4, #0xa8]
0013456c  movw       r2, #0x1df
00134570  strd       r0, r3, [r4, #0xb0]
00134574  mov.w      r0, #-1
00134578  str.w      r1, [r4, #0x488]
0013457c  str.w      r1, [r4, #0x4ec]
00134580  str.w      r1, [r4, #0x188]
00134584  strd       lr, ip, [r4, #0xbc]
00134588  strd       r1, r1, [r4, #0xc4]
0013458c  str.w      r1, [r4, #0xcc]
00134590  str        r2, [r4, #0x3c]
00134592  str.w      r1, [r4, #0x50c]
00134596  str.w      r0, [r4, #0x510]
0013459a  str.w      r1, [r4, #0x514]
0013459e  str.w      r1, [r4, #0x4e8]
001345a2  str.w      r1, [r4, #0x490]
001345a6  addw       r0, r4, #0xe24
001345aa  mov.w      r1, #0x3600
001345ae  bl         #0x1369fa
001345b2  movw       r0, #0x5624
001345b6  movw       r1, #0x32f8
001345ba  add        r0, r4
001345bc  bl         #0x1369fa
001345c0  pop        {r4, pc}
001345c2  push.w     {r4, r5, r6, r7, r8, lr}
001345c6  movw       ip, #0x6e2c
001345ca  movw       lr, #0x6e88
001345ce  add.w      r8, r0, #0x54
001345d2  add.w      r2, r0, #0x50
001345d6  movs       r3, #2
001345d8  movt       ip, #0
001345dc  movt       lr, #0
001345e0  mov        r6, r2
001345e2  mov        r5, lr
001345e4  mov        r4, ip
001345e6  nop        
001345e8  ldr        r7, [r6], #4
001345ec  adds       r5, #4
001345ee  adds       r4, #4
001345f0  cmp        r7, r3
001345f2  blt        #0x1345e8
001345f4  ldr        r6, [r5]
001345f6  mov        r7, r6
001345f8  ldr.w      r5, [r2, r7, lsl #2]
001345fc  subs       r7, #1
001345fe  cmp        r5, r3
00134600  bgt        #0x1345f8
00134602  adds       r7, #1
00134604  adds       r5, r0, r3
00134606  cmp        r7, #0
00134608  it         ge
0013460a  movge      r6, r7
0013460c  strb.w     r6, [r5, #0x57e]
00134610  ldr        r4, [r4]
00134612  sxtb       r6, r6
00134614  add.w      r6, r8, r6, lsl #2
00134618  mov        r7, r4
0013461a  nop        
0013461c  ldr.w      r1, [r6, r7, lsl #2]
00134620  subs       r7, #1
00134622  cmp        r1, r3
00134624  bgt        #0x13461c
00134626  adds       r1, r7, #1
00134628  adds       r3, #2
0013462a  cmp        r1, #0
0013462c  it         ge
0013462e  movge      r4, r1
00134630  strb.w     r4, [r5, #0x57f]
00134634  cmp.w      r3, #0x240
00134638  it         hi
0013463a  pophi.w    {r4, r5, r6, r7, r8, pc}
0013463e  b          #0x1345e0
00134640  push       {r4, lr}
00134642  mov        r4, r0
00134644  bl         #0x134550
00134648  ldm.w      r4, {r0, r1, r2, r3}
0013464c  strd       r0, r1, [r4, #0xbc]
00134650  mov        r0, r4
00134652  strd       r3, r2, [r4, #0xc8]
00134656  bl         #0x134348
0013465a  mov        r0, r4
0013465c  bl         #0x1345c2
00134660  ldr        r0, [r4, #0x38]
00134662  pop        {r4, pc}
00134664  push.w     {r4, r5, r6, r7, r8, lr}
00134668  ldr        r4, [sp, #0x18]
0013466a  cmp        r3, #1
0013466c  str.w      r3, [r4, #0xd0]
00134670  itt        lt
00134672  movlt      r0, #0
00134674  poplt.w    {r4, r5, r6, r7, r8, pc}
00134678  mov        r8, r0
0013467a  ldr        r0, [r4, #0x38]
0013467c  mov        r5, r3
0013467e  cmp        r0, r3
00134680  itt        lt
00134682  strlt.w    r0, [r4, #0xd0]
00134686  movlt      r5, r0
00134688  ldr.w      r6, [r4, #0xbc]
0013468c  cmp        r6, #2
0013468e  beq        #0x1346da
00134690  cmp        r6, #1
00134692  bne        #0x134724
00134694  cmp        r5, #1
00134696  blt        #0x134724
00134698  mvns       r2, r3
0013469a  mvns       r0, r0
0013469c  movw       r3, #0x197c
001346a0  movs       r5, #0
001346a2  cmp        r0, r2
001346a4  it         gt
001346a6  movgt      r2, r0
001346a8  mvn        r0, #1
001346ac  subs       r0, r0, r2
001346ae  movw       r2, #0x5624
001346b2  add        r2, r4
001346b4  ldr        r7, [r4, #0x3c]
001346b6  ldrsh.w    r6, [r1, r0, lsl #1]
001346ba  cmp        r0, #0
001346bc  add        r7, r0
001346be  lsl.w      r6, r6, #0xc
001346c2  str.w      r6, [r2, r7, lsl #2]
001346c6  ldr        r7, [r4, #0x3c]
001346c8  add        r7, r0
001346ca  add.w      r7, r2, r7, lsl #2
001346ce  str        r5, [r7, r3]
001346d0  sub.w      r7, r0, #1
001346d4  mov        r0, r7
001346d6  bgt        #0x1346b4
001346d8  b          #0x134724
001346da  cmp        r5, #1
001346dc  blt        #0x134724
001346de  mvns       r0, r0
001346e0  mvns       r3, r3
001346e2  movw       r5, #0x197c
001346e6  cmp        r0, r3
001346e8  it         gt
001346ea  movgt      r3, r0
001346ec  mvn        r0, #1
001346f0  subs       r0, r0, r3
001346f2  movw       r3, #0x5624
001346f6  add        r3, r4
001346f8  ldr        r6, [r4, #0x3c]
001346fa  ldrsh.w    r7, [r2, r0, lsl #1]
001346fe  cmp        r0, #0
00134700  add        r6, r0
00134702  lsl.w      r7, r7, #0xc
00134706  add.w      r6, r3, r6, lsl #2
0013470a  str        r7, [r6, r5]
0013470c  ldr        r7, [r4, #0x3c]
0013470e  ldrsh.w    r6, [r1, r0, lsl #1]
00134712  add        r7, r0
00134714  lsl.w      r6, r6, #0xc
00134718  str.w      r6, [r3, r7, lsl #2]
0013471c  sub.w      r7, r0, #1
00134720  mov        r0, r7
00134722  bgt        #0x1346f8
00134724  ldr        r1, [r4, #0x38]
00134726  ldr.w      r0, [r4, #0xd0]
0013472a  cmp        r0, r1
0013472c  bge        #0x134756
0013472e  movw       r1, #0x5624
00134732  movs       r2, #0
00134734  movw       r3, #0x197c
00134738  add        r1, r4
0013473a  nop        
0013473c  ldr        r7, [r4, #0x3c]
0013473e  add        r7, r0
00134740  str.w      r2, [r1, r7, lsl #2]
00134744  ldr        r7, [r4, #0x3c]
00134746  add        r7, r0
00134748  adds       r0, #1
0013474a  add.w      r7, r1, r7, lsl #2
0013474e  str        r2, [r7, r3]
00134750  ldr        r7, [r4, #0x38]
00134752  cmp        r0, r7
00134754  blt        #0x13473c
00134756  mov        r0, r4
00134758  bl         #0x134268
0013475c  ldr.w      r2, [r4, #0x510]
00134760  adds       r1, r2, #1
00134762  cmp        r2, #0
00134764  blt        #0x134786
00134766  movs       r0, #0
00134768  cmp.w      r2, #0x600
0013476c  it         ge
0013476e  popge.w    {r4, r5, r6, r7, r8, pc}
00134772  addw       r2, r4, #0x824
00134776  str.w      r2, [r8]
0013477a  mov.w      r2, #-1
0013477e  str.w      r2, [r4, #0x510]
00134782  str.w      r0, [r4, #0x514]
00134786  mov        r0, r1
00134788  pop.w      {r4, r5, r6, r7, r8, pc}
0013478c  movs       r1, #0
0013478e  strb       r1, [r0, #4]
00134790  movw       r1, #0x3132
00134794  movt       r1, #0x5835
00134798  str        r1, [r0]
0013479a  bx         lr
0013479c  push       {r4, r5, r7, lr}
0013479e  sub        sp, #8
001347a0  ldrd       r5, r4, [r0]
001347a4  mov        r0, sp
001347a6  movs       r1, #0
001347a8  movs       r2, #0
001347aa  movs       r3, #0x43
001347ac  bl         #0x133800
001347b0  add        r0, sp, #4
001347b2  movs       r1, #0
001347b4  movs       r2, #0
001347b6  movs       r3, #0x51
001347b8  bl         #0x133800
001347bc  ldr        r1, [sp, #4]
001347be  cmp        r1, #5
001347c0  bhi.w      #0x13484a
001347c4  tbb        [pc, r1]
001347c8  lsrs       r3, r0, #0x18
001347ca  asrs       r6, r2
001347cc  movs       r5, #0x41
001347ce  cmp        r5, #5
001347d0  bhi        #0x134846
001347d2  movs       r0, #0
001347d4  tbb        [pc, r5]
001347d8  movs       r5, #0x39
001347da  adds       r7, #0x39
001347dc  lsls       r1, r7, #0xc
001347de  subs.w     r0, r4, #0x10
001347e2  b          #0x13480a
001347e4  cmp        r5, #5
001347e6  bhi        #0x134846
001347e8  movs       r0, #0
001347ea  tbb        [pc, r5]
001347ee  subs       r6, r5, r0
001347f0  cmp        r4, #0x2c
001347f2  movs       r0, #0x2e
001347f4  cmp        r5, #5
001347f6  bhi        #0x134846
001347f8  movs       r0, #0
001347fa  tbb        [pc, r5]
001347fe  asrs       r6, r4, #8
00134800  movs       r4, #0x26
00134802  lsls       r6, r4, #0xc
00134804  orr        r0, r4, #1
00134808  subs       r0, #9
0013480a  it         ne
0013480c  movne.w    r0, #-1
00134810  b          #0x13484a
00134812  cmp        r5, #5
00134814  bhi        #0x134846
00134816  movs       r0, #0
00134818  tbb        [pc, r5]
0013481c  lsls       r7, r2, #0xc
0013481e  asrs       r5, r2, #0x14
00134820  lsrs       r7, r2, #4
00134822  movs       r0, #0
00134824  cmp        r4, #1
00134826  it         hi
00134828  movhi.w    r0, #-1
0013482c  b          #0x13484a
0013482e  cmp        r4, #0x10
00134830  bhi        #0x134846
00134832  movs       r0, #1
00134834  movw       r1, #0x300
00134838  lsls       r0, r4
0013483a  movt       r1, #1
0013483e  tst        r0, r1
00134840  beq        #0x134846
00134842  movs       r0, #0
00134844  b          #0x13484a
00134846  mov.w      r0, #-1
0013484a  add        sp, #8
0013484c  pop        {r4, r5, r7, pc}
0013484e  cmp        r1, r2
00134850  blo        #0x13485e
00134852  udiv       r3, r1, r2
00134856  mls        r3, r3, r2, r1
0013485a  subs       r3, r3, r1
0013485c  add        r1, r3
0013485e  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00134862  mov.w      ip, #0
00134866  movs       r3, #1
00134868  cbz        r2, #0x1348b0
0013486a  subs       r6, r2, r0
0013486c  mov.w      r4, #0
00134870  mov.w      lr, #0
00134874  sbcs.w     r6, ip, r1
00134878  bhs        #0x1348b6
0013487a  mov.w      lr, #0
0013487e  movs       r5, #1
00134880  movs       r3, #1
00134882  mov        r6, r2
00134884  movs       r4, #0
00134886  nop        
00134888  lsl.w      r2, lr, #1
0013488c  orr.w      lr, r2, r3, lsr #31
00134890  lsls       r2, r4, #1
00134892  lsls       r3, r3, #1
00134894  orr.w      r4, r2, r6, lsr #31
00134898  lsls       r2, r6, #1
0013489a  rsbs       r6, r5, r6, lsl #1
0013489e  sbcs       r6, r4, #0
001348a2  blt        #0x1348b6
001348a4  subs       r6, r2, r0
001348a6  sbcs.w     r6, r4, r1
001348aa  mov        r6, r2
001348ac  blo        #0x134888
001348ae  b          #0x1348b6
001348b0  movs       r4, #0
001348b2  mov.w      lr, #0
001348b6  movs       r5, #0
001348b8  subs.w     r8, r0, r2
001348bc  mov.w      r6, #0
001348c0  sbcs.w     sb, r1, r4
001348c4  it         lo
001348c6  movlo      r6, #1
001348c8  adds.w     sl, ip, r3
001348cc  adc.w      r7, r5, lr
001348d0  cmp        r6, #0
001348d2  itttt      eq
001348d4  moveq      r5, r7
001348d6  moveq      ip, sl
001348d8  moveq      r1, sb
001348da  moveq      r0, r8
001348dc  lsrs.w     r4, r4, #1
001348e0  rrx        r2, r2
001348e4  lsrs.w     lr, lr, #1
001348e8  rrx        r3, r3
001348ec  orrs.w     r6, r3, lr
001348f0  bne        #0x1348b8
001348f2  mov        r0, ip
001348f4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001348f8  push       {r4, r5, r6, r7, lr}
001348fa  sub        sp, #0xc
001348fc  mov        r5, r0
001348fe  movs       r0, #1
00134900  movs       r4, #0
00134902  str        r0, [sp]
00134904  mov        r0, sp
00134906  str        r4, [sp, #4]
00134908  bl         #0x13479c
0013490c  cbnz       r0, #0x13498c
0013490e  ldr        r6, [r5, #0x20]
00134910  movs       r4, #0
00134912  cbz        r6, #0x13498c
00134914  mov        r0, r6
00134916  movs       r1, #0
00134918  movw       r2, #0x8920
0013491c  movs       r3, #1
0013491e  bl         #0x133816
00134922  ldr        r0, [r5, #4]
00134924  mov.w      r2, #0x3e8
00134928  mov.w      r7, #0x3e8
0013492c  str        r0, [r6]
0013492e  ldr        r0, [r5]
00134930  str        r0, [r6, #4]
00134932  ldr        r0, [r5, #0xc]
00134934  asrs       r1, r0, #0x1f
00134936  bl         #0x13484e
0013493a  strd       r0, r4, [r6, #8]
0013493e  mov        r0, r6
00134940  bl         #0x134640
00134944  str        r0, [r6, #0x10]
00134946  ldr        r1, [r5, #0x50]
00134948  mul        r2, r1, r0
0013494c  muls       r0, r7, r0
0013494e  asrs       r3, r2, #0x1f
00134950  add.w      r2, r2, r3, lsr #29
00134954  asrs       r2, r2, #3
00134956  str        r2, [r5, #0x18]
00134958  ldr        r2, [r6]
0013495a  muls       r1, r2, r1
0013495c  add.w      r1, r1, r1, lsl #3
00134960  lsls       r1, r1, #7
00134962  asrs       r1, r1, #3
00134964  str        r1, [r5, #0x1c]
00134966  strd       r4, r4, [r6, #0x28]
0013496a  strd       r4, r4, [r6, #0x20]
0013496e  str        r4, [r6, #0x18]
00134970  mov        r4, r6
00134972  ldrd       r1, r2, [r6, #4]
00134976  sdiv       r0, r0, r1
0013497a  str        r0, [r6, #0x14]
0013497c  movw       r0, #0x3280
00134980  movt       r0, #2
00134984  muls       r0, r2, r0
00134986  sdiv       r0, r0, r1
0013498a  str        r0, [r6, #0x1c]
0013498c  mov        r0, r4
0013498e  add        sp, #0xc
00134990  pop        {r4, r5, r6, r7, pc}
00134992  push       {r4, r5, r7, lr}
00134994  movs       r1, #0
00134996  movs       r2, #0x1c
00134998  movs       r3, #1
0013499a  mov        r4, r0
0013499c  movs       r5, #0
0013499e  bl         #0x133816
001349a2  movw       r0, #0x8920
001349a6  str        r5, [r4, #0xc]
001349a8  str        r0, [r4]
001349aa  pop        {r4, r5, r7, pc}
001349ac  push.w     {r4, r5, r6, r7, r8, lr}
001349b0  sub        sp, #8
001349b2  mov        r4, r2
001349b4  mov        r5, r0
001349b6  cbz        r1, #0x1349d8
001349b8  cmp        r1, #2
001349ba  beq        #0x1349ea
001349bc  cmp        r1, #3
001349be  bne        #0x134a4e
001349c0  mov        r0, r4
001349c2  movs       r1, #0
001349c4  movs       r2, #0x1c
001349c6  movs       r3, #1
001349c8  movs       r6, #0
001349ca  bl         #0x133816
001349ce  movw       r0, #0x8920
001349d2  str        r6, [r4, #0xc]
001349d4  str        r0, [r4]
001349d6  b          #0x134a50
001349d8  mov        r0, r4
001349da  bl         #0x1348f8
001349de  cbz        r0, #0x134a58
001349e0  movs       r6, #0
001349e2  strd       r6, r6, [r0, #0x30]
001349e6  str        r0, [r5]
001349e8  b          #0x134a50
001349ea  ldr        r0, [r5, #0x30]
001349ec  ldr        r6, [r4, #0x10]
001349ee  cbz        r0, #0x1349f4
001349f0  ldr        r0, [r6]
001349f2  str        r0, [r6, #4]
001349f4  ldr        r0, [r5, #0x34]
001349f6  cbnz       r0, #0x134a0a
001349f8  movw       r0, #0x4424
001349fc  mov.w      r1, #0x1200
00134a00  add        r0, r5
00134a02  bl         #0x1369fa
00134a06  movs       r0, #1
00134a08  str        r0, [r5, #0x34]
00134a0a  ldr        r3, [r5, #0x10]
00134a0c  ldrd       r1, r2, [r6]
00134a10  add.w      r0, r4, #0x14
00134a14  str        r5, [sp]
00134a16  bl         #0x134664
00134a1a  str        r0, [r4, #0x18]
00134a1c  mov        r8, r0
00134a1e  mov.w      ip, #0x3e8
00134a22  ldr        r1, [r5, #0x10]
00134a24  ldrd       r0, r3, [r5, #0x28]
00134a28  ldr        r2, [r5, #4]
00134a2a  adds       r6, r0, r1
00134a2c  adc.w      r1, r3, r1, asr #31
00134a30  umull      r0, r7, r6, ip
00134a34  strd       r6, r1, [r5, #0x28]
00134a38  mla        r1, r1, ip, r7
00134a3c  bl         #0x13484e
00134a40  str        r0, [r4, #4]
00134a42  ldrd       r0, r1, [r5, #0x20]
00134a46  add        r0, r8
00134a48  adds       r1, #1
00134a4a  strd       r0, r1, [r5, #0x20]
00134a4e  movs       r6, #0
00134a50  mov        r0, r6
00134a52  add        sp, #8
00134a54  pop.w      {r4, r5, r6, r7, r8, pc}
00134a58  mvn        r6, #6
00134a5c  b          #0x134a50
00134a5e  movs       r0, r0
00134a60  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00134a64  sub        sp, #0x90
00134a66  ldr        r2, [r0, #0x70]
00134a68  ldrd       r3, sl, [r0]
00134a6c  ldrd       r8, ip, [r0, #8]
00134a70  movw       lr, #0x5f3f
00134a74  movt       lr, #0x7d8a
00134a78  adds       r1, r3, r2
00134a7a  subs       r2, r2, r3
00134a7c  str        r1, [r0]
00134a7e  str        r1, [sp, #0x4c]
00134a80  smull      r2, r3, r2, lr
00134a84  ldr        r5, [r0, #0x74]
00134a86  lsrs       r2, r2, #0x1e
00134a88  orr.w      r2, r2, r3, lsl #2
00134a8c  add.w      r1, sl, r5
00134a90  str        r2, [sp, #0x84]
00134a92  str        r1, [r0, #4]
00134a94  str        r1, [sp, #0x68]
00134a96  ldr        r4, [r0, #0x68]
00134a98  add.w      r1, r8, r4
00134a9c  str        r1, [r0, #8]
00134a9e  str        r1, [sp, #0x64]
00134aa0  ldr.w      sb, [r0, #0x6c]
00134aa4  add.w      r1, ip, sb
00134aa8  str        r1, [r0, #0xc]
00134aaa  str        r1, [sp, #0x70]
00134aac  ldr        r6, [r0, #0x60]
00134aae  ldr        r1, [r0, #0x10]
00134ab0  adds       r7, r1, r6
00134ab2  subs       r1, r6, r1
00134ab4  str        r7, [r0, #0x10]
00134ab6  str        r2, [r0, #0x70]
00134ab8  sub.w      r2, r5, sl
00134abc  str        r7, [sp, #0x40]
00134abe  movw       r7, #0xaf3c
00134ac2  smull      r2, r3, r2, lr
00134ac6  movt       r7, #0x7641
00134aca  lsrs       r2, r2, #0x1e
00134acc  orr.w      r5, r2, r3, lsl #2
00134ad0  sub.w      r2, r4, r8
00134ad4  smull      r2, r3, r2, r7
00134ad8  str        r5, [r0, #0x74]
00134ada  lsrs       r2, r2, #0x1e
00134adc  orr.w      r2, r2, r3, lsl #2
00134ae0  str        r2, [sp, #0x54]
00134ae2  str        r2, [r0, #0x68]
00134ae4  sub.w      r2, sb, ip
00134ae8  mov        sb, r7
00134aea  smull      r2, r3, r2, r7
00134aee  lsrs       r2, r2, #0x1e
00134af0  orr.w      r2, r2, r3, lsl #2
00134af4  str        r2, [sp, #0x60]
00134af6  str        r2, [r0, #0x6c]
00134af8  movw       r2, #0x98a4
00134afc  movt       r2, #0x6a6d
00134b00  smull      r1, r3, r1, r2
00134b04  lsrs       r1, r1, #0x1e
00134b06  orr.w      r1, r1, r3, lsl #2
00134b0a  str        r1, [r0, #0x60]
00134b0c  str        r1, [sp, #0x78]
00134b0e  ldr        r1, [r0, #0x14]
00134b10  ldr        r3, [r0, #0x64]
00134b12  adds       r7, r1, r3
00134b14  subs       r1, r3, r1
00134b16  smull      r1, r2, r1, r2
00134b1a  str        r7, [r0, #0x14]
00134b1c  str        r7, [sp, #0x34]
00134b1e  lsrs       r1, r1, #0x1e
00134b20  orr.w      fp, r1, r2, lsl #2
00134b24  movw       r1, #0x799a
00134b28  str.w      fp, [r0, #0x64]
00134b2c  movt       r1, #0x5a82
00134b30  ldr        r2, [r0, #0x18]
00134b32  ldr        r3, [r0, #0x58]
00134b34  subs       r1, #1
00134b36  subs       r7, r3, r2
00134b38  add        r2, r3
00134b3a  smull      r7, r6, r7, r1
00134b3e  str        r2, [r0, #0x18]
00134b40  str        r2, [sp, #0x44]
00134b42  lsrs       r7, r7, #0x1e
00134b44  orr.w      r7, r7, r6, lsl #2
00134b48  mov        r6, r5
00134b4a  str        r7, [r0, #0x58]
00134b4c  str        r7, [sp, #0x58]
00134b4e  ldr        r2, [r0, #0x1c]
00134b50  ldr        r3, [r0, #0x5c]
00134b52  subs       r7, r3, r2
00134b54  add        r2, r3
00134b56  smull      r1, r7, r7, r1
00134b5a  str        r2, [r0, #0x1c]
00134b5c  str        r2, [sp, #0x48]
00134b5e  lsrs       r1, r1, #0x1e
00134b60  orr.w      r1, r1, r7, lsl #2
00134b64  movw       r7, #0xc54d
00134b68  str        r1, [r0, #0x5c]
00134b6a  str        r1, [sp, #0x50]
00134b6c  movt       r7, #0x30fb
00134b70  ldr        r1, [r0, #0x20]
00134b72  ldr        r2, [r0, #0x48]
00134b74  ldr.w      r8, [r0, #0x24]
00134b78  str        r1, [sp, #0x5c]
00134b7a  ldr        r1, [r0, #0x28]
00134b7c  str.w      r8, [sp, #0xc]
00134b80  subs       r3, r2, r1
00134b82  add        r1, r2
00134b84  smull      r3, r4, r3, r7
00134b88  lsrs       r3, r3, #0x1e
00134b8a  orr.w      r3, r3, r4, lsl #2
00134b8e  str        r3, [sp, #0x2c]
00134b90  ldrd       sl, r4, [r0, #0x50]
00134b94  str        r1, [r0, #0x28]
00134b96  str        r3, [r0, #0x48]
00134b98  str        r1, [sp, #0x14]
00134b9a  ldr        r1, [r0, #0x2c]
00134b9c  ldr        r2, [r0, #0x4c]
00134b9e  str        r4, [sp, #0x10]
00134ba0  subs       r3, r2, r1
00134ba2  add        r1, r2
00134ba4  smull      r3, ip, r3, r7
00134ba8  str        r1, [r0, #0x2c]
00134baa  str        r1, [sp, #0x1c]
00134bac  lsrs       r3, r3, #0x1e
00134bae  orr.w      r3, r3, ip, lsl #2
00134bb2  movw       ip, #0xb83c
00134bb6  str        r3, [r0, #0x4c]
00134bb8  movt       ip, #0x18f8
00134bbc  str        r3, [sp, #0x30]
00134bbe  ldr        r2, [r0, #0x34]
00134bc0  ldr        r1, [r0, #0x44]
00134bc2  ldr.w      lr, [r0, #0x30]
00134bc6  ldr        r3, [r0, #0x40]
00134bc8  str        r1, [sp, #0x38]
00134bca  subs       r1, r1, r2
00134bcc  str        r2, [sp, #0x28]
00134bce  str.w      lr, [sp, #0x18]
00134bd2  str        r3, [sp, #0x24]
00134bd4  smull      r1, r2, r1, ip
00134bd8  lsrs       r1, r1, #0x1e
00134bda  orr.w      r7, r1, r2, lsl #2
00134bde  subs       r2, r5, r7
00134be0  mov        r5, sb
00134be2  smull      r2, r1, r2, sb
00134be6  ldr.w      sb, [sp, #0x84]
00134bea  lsrs       r2, r2, #0x1e
00134bec  orr.w      r1, r2, r1, lsl #2
00134bf0  str        r1, [sp, #0x8c]
00134bf2  sub.w      r1, r3, lr
00134bf6  smull      r1, r2, r1, ip
00134bfa  lsrs       r1, r1, #0x1e
00134bfc  orr.w      lr, r1, r2, lsl #2
00134c00  sub.w      r2, lr, sb
00134c04  smull      r2, r1, r2, r5
00134c08  ldr        r5, [sp, #0x5c]
00134c0a  lsrs       r2, r2, #0x1e
00134c0c  orr.w      r1, r2, r1, lsl #2
00134c10  str        r1, [sp, #0x80]
00134c12  sub.w      r1, r4, r8
00134c16  movw       r4, #0xece6
00134c1a  movw       r8, #0xc54d
00134c1e  movt       r4, #0x471c
00134c22  movt       r8, #0x30fb
00134c26  smull      r1, r2, r1, r4
00134c2a  lsrs       r1, r1, #0x1e
00134c2c  orr.w      ip, r1, r2, lsl #2
00134c30  sub.w      r2, fp, ip
00134c34  add        fp, ip
00134c36  ldr.w      ip, [sp, #0x68]
00134c3a  smull      r2, r1, r2, r8
00134c3e  str.w      fp, [sp, #0x3c]
00134c42  lsrs       r2, r2, #0x1e
00134c44  orr.w      r1, r2, r1, lsl #2
00134c48  str        r1, [sp, #0x88]
00134c4a  sub.w      r1, sl, r5
00134c4e  smull      r1, r2, r1, r4
00134c52  lsrs       r1, r1, #0x1e
00134c54  orr.w      r3, r1, r2, lsl #2
00134c58  ldr        r1, [sp, #0x78]
00134c5a  subs       r2, r1, r3
00134c5c  smull      r2, r4, r2, r8
00134c60  lsrs       r2, r2, #0x1e
00134c62  orr.w      r2, r2, r4, lsl #2
00134c66  str        r2, [sp, #0x74]
00134c68  adds       r2, r7, r6
00134c6a  movw       r6, #0xaf3c
00134c6e  str        r2, [sp, #0x7c]
00134c70  add.w      r2, lr, sb
00134c74  add.w      sb, r5, sl
00134c78  ldr        r5, [sp, #0x40]
00134c7a  add.w      sl, r3, r1
00134c7e  ldr        r1, [sp, #0x38]
00134c80  movt       r6, #0x7641
00134c84  str        r2, [sp, #0x6c]
00134c86  str.w      sl, [sp, #0x20]
00134c8a  sub.w      r4, r5, sb
00134c8e  smull      r4, r2, r4, r8
00134c92  lsrs       r4, r4, #0x1e
00134c94  orr.w      r2, r4, r2, lsl #2
00134c98  ldr        r4, [sp, #0x4c]
00134c9a  str        r2, [sp, #0x5c]
00134c9c  ldr        r2, [sp, #0x28]
00134c9e  add.w      lr, r2, r1
00134ca2  sub.w      r2, ip, lr
00134ca6  add        ip, lr
00134ca8  smull      r2, r3, r2, r6
00134cac  lsrs       r2, r2, #0x1e
00134cae  orr.w      r1, r2, r3, lsl #2
00134cb2  ldr        r2, [sp, #0x18]
00134cb4  str        r1, [sp, #0x84]
00134cb6  ldr        r1, [sp, #0x24]
00134cb8  add        r2, r1
00134cba  subs       r3, r4, r2
00134cbc  smull      r3, r7, r3, r6
00134cc0  movw       r6, #0xc54d
00134cc4  lsrs       r3, r3, #0x1e
00134cc6  movt       r6, #0x30fb
00134cca  orr.w      r8, r3, r7, lsl #2
00134cce  str.w      r8, [sp, #0x38]
00134cd2  ldrd       r3, r1, [sp, #0xc]
00134cd6  str.w      ip, [sp, #0x68]
00134cda  add        r3, r1
00134cdc  ldr        r1, [sp, #0x34]
00134cde  subs       r7, r1, r3
00134ce0  add        r1, r3
00134ce2  ldr        r3, [sp, #0x74]
00134ce4  smull      r7, r6, r7, r6
00134ce8  str        r1, [sp, #0x18]
00134cea  lsrs       r7, r7, #0x1e
00134cec  str        r3, [r0, #0x60]
00134cee  orr.w      r6, r7, r6, lsl #2
00134cf2  add.w      r7, sb, r5
00134cf6  adds       r5, r2, r4
00134cf8  ldr        r2, [sp, #0x88]
00134cfa  str        r6, [sp, #0x78]
00134cfc  str        r2, [r0, #0x64]
00134cfe  strd       sl, fp, [r0, #0x50]
00134d02  ldr        r2, [sp, #0x5c]
00134d04  strd       r2, r6, [r0, #0x20]
00134d08  str        r7, [sp, #0x24]
00134d0a  strd       r7, r1, [r0, #0x10]
00134d0e  str        r5, [r0]
00134d10  str.w      r8, [r0, #0x30]
00134d14  str        r5, [sp, #0x28]
00134d16  ldr        r1, [sp, #0x84]
00134d18  ldr.w      r8, [sp, #0x64]
00134d1c  ldr        r6, [sp, #0x14]
00134d1e  ldr.w      sl, [sp, #0x44]
00134d22  ldr.w      lr, [sp, #0x60]
00134d26  str        r1, [r0, #0x34]
00134d28  ldr        r1, [sp, #0x80]
00134d2a  str.w      ip, [r0, #4]
00134d2e  movw       ip, #0x799a
00134d32  movt       ip, #0x5a82
00134d36  str        r1, [r0, #0x70]
00134d38  ldr        r1, [sp, #0x8c]
00134d3a  str        r1, [r0, #0x74]
00134d3c  ldr        r1, [sp, #0x6c]
00134d3e  str        r1, [r0, #0x40]
00134d40  ldr        r1, [sp, #0x7c]
00134d42  str        r1, [r0, #0x44]
00134d44  add.w      r1, r6, r8
00134d48  ldr        r2, [r0, #0x38]
00134d4a  str        r2, [sp, #0x40]
00134d4c  ldr        r2, [r0, #0x3c]
00134d4e  str        r2, [sp, #8]
00134d50  ldr        r2, [r0, #0x78]
00134d52  str        r2, [sp]
00134d54  ldr        r2, [r0, #0x7c]
00134d56  str        r2, [sp, #0x34]
00134d58  add        r2, sl
00134d5a  adds       r4, r2, r1
00134d5c  subs       r3, r2, r1
00134d5e  adds       r2, r5, r7
00134d60  ldr        r5, [sp, #0x2c]
00134d62  str        r4, [r0, #0x7c]
00134d64  str        r3, [sp, #0x4c]
00134d66  str        r3, [r0, #8]
00134d68  subs       r3, r4, r2
00134d6a  str        r2, [sp, #0xc]
00134d6c  ldr        r2, [sp, #0x54]
00134d6e  str        r4, [sp, #0x10]
00134d70  str        r3, [r0, #0x7c]
00134d72  subs       r3, r2, r5
00134d74  smull      r3, r4, r3, ip
00134d78  lsrs       r3, r3, #0x1e
00134d7a  orr.w      r3, r3, r4, lsl #2
00134d7e  adds       r4, r5, r2
00134d80  ldr        r5, [sp, #0x70]
00134d82  ldr        r2, [sp, #0x1c]
00134d84  sub.w      fp, r3, r4
00134d88  adds       r3, r2, r5
00134d8a  subs       r1, r3, r1
00134d8c  sub.w      sb, r4, r1
00134d90  ldr        r4, [sp, #0x30]
00134d92  str        r1, [sp, #4]
00134d94  add.w      r7, r4, lr
00134d98  subs       r1, r7, r3
00134d9a  sub.w      r3, r8, r6
00134d9e  smull      r3, r6, r3, ip
00134da2  sub.w      ip, r5, r2
00134da6  sub.w      r8, r1, sb
00134daa  lsrs       r3, r3, #0x1e
00134dac  orr.w      r6, r3, r6, lsl #2
00134db0  movw       r3, #0x799a
00134db4  movt       r3, #0x5a82
00134db8  sub.w      r6, r6, r8
00134dbc  smull      r5, ip, ip, r3
00134dc0  lsrs       r5, r5, #0x1e
00134dc2  orr.w      r5, r5, ip, lsl #2
00134dc6  sub.w      ip, r5, r1
00134dca  sub.w      r1, lr, r4
00134dce  sub.w      r5, ip, r6
00134dd2  sub.w      r2, fp, r5
00134dd6  smull      r1, fp, r1, r3
00134dda  ldr        r3, [sp, #0x34]
00134ddc  lsrs       r1, r1, #0x1e
00134dde  orr.w      r1, r1, fp, lsl #2
00134de2  ldr.w      fp, [sp]
00134de6  subs       r1, r1, r7
00134de8  sub.w      r7, r3, sl
00134dec  sub.w      r1, r1, ip
00134df0  subs       r1, r1, r2
00134df2  adds       r4, r7, r1
00134df4  subs       r1, r7, r1
00134df6  str        r1, [sp, #0x64]
00134df8  ldr        r1, [sp, #0x48]
00134dfa  str        r4, [sp, #0x70]
00134dfc  sub.w      ip, r1, sl
00134e00  sub.w      r7, fp, ip
00134e04  adds       r3, r7, r2
00134e06  subs       r2, r7, r2
00134e08  str        r2, [sp, #0x54]
00134e0a  ldr        r2, [sp, #0x58]
00134e0c  str        r3, [sp, #0x60]
00134e0e  ldr        r3, [sp, #8]
00134e10  sub.w      r2, r2, ip
00134e14  subs       r7, r3, r2
00134e16  subs       r4, r7, r5
00134e18  str        r4, [sp, #0x58]
00134e1a  adds       r4, r7, r5
00134e1c  ldr        r5, [sp, #0x50]
00134e1e  str        r4, [sp, #0x30]
00134e20  subs       r7, r5, r1
00134e22  ldr        r1, [sp, #0x40]
00134e24  subs       r7, r7, r2
00134e26  add        r2, r3
00134e28  subs       r5, r1, r7
00134e2a  add        r7, r1
00134e2c  sub.w      sl, r5, r6
00134e30  add.w      lr, r5, r6
00134e34  add.w      r5, r7, r8
00134e38  sub.w      r7, r7, r8
00134e3c  add.w      r6, r2, sb
00134e40  sub.w      sb, r2, sb
00134e44  str.w      sl, [sp, #0x34]
00134e48  str.w      lr, [sp, #0x2c]
00134e4c  str        r5, [sp, #0x48]
00134e4e  str        r7, [sp, #0x40]
00134e50  ldrd       r8, r1, [sp, #0xc]
00134e54  ldr        r3, [sp, #4]
00134e56  str        r6, [sp, #0x50]
00134e58  str.w      sb, [sp, #0x44]
00134e5c  add        r1, r8
00134e5e  str        r1, [sp, #0x14]
00134e60  add.w      r1, fp, ip
00134e64  movw       ip, #0x799a
00134e68  subs       r2, r1, r3
00134e6a  add        r1, r3
00134e6c  movt       ip, #0x5a82
00134e70  str        r1, [r0, #0x78]
00134e72  str        r2, [sp, #0x1c]
00134e74  str        r2, [r0, #0xc]
00134e76  strd       sb, r7, [r0, #0x48]
00134e7a  strd       r5, r6, [r0, #0x38]
00134e7e  strd       r4, lr, [r0, #0x58]
00134e82  str.w      sl, [r0, #0x28]
00134e86  ldr        r2, [sp, #0x58]
00134e88  ldr.w      fp, [sp, #0x18]
00134e8c  ldr        r4, [sp, #0x20]
00134e8e  ldr.w      sb, [sp, #0x5c]
00134e92  str        r2, [r0, #0x2c]
00134e94  ldr        r2, [sp, #0x54]
00134e96  str        r2, [r0, #0x68]
00134e98  ldr        r2, [sp, #0x64]
00134e9a  str        r2, [r0, #0x6c]
00134e9c  ldr        r2, [sp, #0x70]
00134e9e  str        r2, [r0, #0x18]
00134ea0  ldr        r2, [sp, #0x60]
00134ea2  str        r2, [r0, #0x1c]
00134ea4  ldr        r2, [sp, #0x14]
00134ea6  str        r2, [r0]
00134ea8  ldr        r2, [sp, #0x68]
00134eaa  add.w      lr, r2, fp
00134eae  ldr        r2, [sp, #0x6c]
00134eb0  sub.w      r7, lr, r8
00134eb4  subs       r3, r1, r7
00134eb6  add        r1, r7
00134eb8  adds       r6, r2, r4
00134eba  str        r3, [r0, #0x78]
00134ebc  str        r1, [r0, #4]
00134ebe  subs       r1, r2, r4
00134ec0  ldr        r2, [sp, #0x74]
00134ec2  subs       r7, r6, r7
00134ec4  smull      r1, r3, r1, ip
00134ec8  lsrs       r1, r1, #0x1e
00134eca  orr.w      r1, r1, r3, lsl #2
00134ece  ldr        r3, [sp, #0x80]
00134ed0  str        r7, [sp, #0x80]
00134ed2  subs       r5, r2, r3
00134ed4  sub.w      r8, r5, r6
00134ed8  ldr        r6, [sp, #0x7c]
00134eda  sub.w      r4, r1, r8
00134ede  adds       r1, r3, r2
00134ee0  smull      r1, r3, r1, ip
00134ee4  str        r4, [sp, #4]
00134ee6  ldr.w      ip, [sp, #0x38]
00134eea  lsrs       r1, r1, #0x1e
00134eec  orr.w      r1, r1, r3, lsl #2
00134ef0  ldr        r3, [sp, #0x3c]
00134ef2  add.w      sl, ip, sb
00134ef6  add        r1, r5
00134ef8  ldr        r5, [sp, #0x84]
00134efa  rsbs       r1, r1, #0
00134efc  subs       r1, r1, r4
00134efe  adds       r4, r6, r3
00134f00  subs       r6, r6, r3
00134f02  sub.w      r2, r4, lr
00134f06  str        r1, [sp, #0x10]
00134f08  sub.w      lr, r2, r7
00134f0c  ldr        r7, [sp, #0x78]
00134f0e  str.w      lr, [sp, #0x74]
00134f12  adds       r1, r5, r7
00134f14  sub.w      r7, sl, lr
00134f18  subs       r2, r1, r2
00134f1a  str        r7, [sp, #0x20]
00134f1c  str        r1, [sp, #8]
00134f1e  subs       r7, r2, r7
00134f20  sub.w      r1, r8, r7
00134f24  str        r7, [sp, #0x6c]
00134f26  str        r1, [sp, #0x14]
00134f28  ldrd       r7, r5, [sp, #0x88]
00134f2c  add        r7, r5
00134f2e  movw       r5, #0x799a
00134f32  subs       r4, r7, r4
00134f34  str        r7, [sp, #0xc]
00134f36  movt       r5, #0x5a82
00134f3a  sub.w      r8, r4, r2
00134f3e  ldrd       r7, r2, [sp, #0x24]
00134f42  sub.w      r1, r8, r1
00134f46  subs       r2, r2, r7
00134f48  str        r1, [sp, #0x28]
00134f4a  smull      r2, lr, r2, r5
00134f4e  lsrs       r2, r2, #0x1e
00134f50  orr.w      r2, r2, lr, lsl #2
00134f54  sub.w      lr, r2, r1
00134f58  ldr        r2, [sp, #0x68]
00134f5a  ldr        r1, [sp, #4]
00134f5c  sub.w      fp, r2, fp
00134f60  smull      r7, fp, fp, r5
00134f64  lsrs       r7, r7, #0x1e
00134f66  orr.w      r7, r7, fp, lsl #2
00134f6a  sub.w      r7, r7, r8
00134f6e  sub.w      fp, r7, lr
00134f72  sub.w      r8, r1, fp
00134f76  smull      r6, r1, r6, r5
00134f7a  lsrs       r6, r6, #0x1e
00134f7c  orr.w      r1, r6, r1, lsl #2
00134f80  subs       r2, r1, r4
00134f82  sub.w      r4, sb, ip
00134f86  ldr        r1, [sp, #0x78]
00134f88  mov        sb, r5
00134f8a  subs       r6, r2, r7
00134f8c  smull      r4, r7, r4, r5
00134f90  lsrs       r4, r4, #0x1e
00134f92  orr.w      r4, r4, r7, lsl #2
00134f96  add.w      r3, sl, r4
00134f9a  rsbs       r4, r3, #0
00134f9c  sub.w      r3, r6, r8
00134fa0  sub.w      ip, r4, r3
00134fa4  ldr        r4, [sp, #0x84]
00134fa6  subs       r7, r1, r4
00134fa8  ldr        r4, [sp, #8]
00134faa  smull      r7, r1, r7, r5
00134fae  lsrs       r7, r7, #0x1e
00134fb0  orr.w      r1, r7, r1, lsl #2
00134fb4  add        r1, r4
00134fb6  rsbs       r1, r1, #0
00134fb8  subs       r5, r1, r6
00134fba  ldr        r1, [sp, #0x10]
00134fbc  sub.w      r4, r5, ip
00134fc0  subs       r6, r1, r4
00134fc2  ldrd       r1, r7, [sp, #0x88]
00134fc6  subs       r7, r1, r7
00134fc8  smull      r7, r1, r7, sb
00134fcc  lsrs       r7, r7, #0x1e
00134fce  orr.w      r1, r7, r1, lsl #2
00134fd2  ldr        r7, [sp, #0xc]
00134fd4  add        r1, r7
00134fd6  ldr        r7, [sp, #0x28]
00134fd8  rsbs       r1, r1, #0
00134fda  subs       r1, r1, r2
00134fdc  subs       r1, r1, r5
00134fde  ldr        r5, [sp, #0x4c]
00134fe0  subs       r1, r1, r6
00134fe2  adds       r2, r5, r1
00134fe4  subs       r1, r5, r1
00134fe6  str        r2, [r0, #0x74]
00134fe8  ldr        r2, [sp, #0x1c]
00134fea  str        r1, [r0, #8]
00134fec  adds       r1, r2, r6
00134fee  str        r1, [r0, #0x70]
00134ff0  subs       r1, r2, r6
00134ff2  ldr        r2, [sp, #0x64]
00134ff4  str        r1, [r0, #0xc]
00134ff6  sub.w      r1, r2, lr
00134ffa  str        r1, [r0, #0x6c]
00134ffc  add.w      r1, r2, lr
00135000  ldr        r2, [sp, #0x54]
00135002  str        r1, [r0, #0x10]
00135004  sub.w      r1, r2, fp
00135008  str        r1, [r0, #0x68]
0013500a  add.w      r1, r2, fp
0013500e  ldr        r2, [sp, #0x70]
00135010  str        r1, [r0, #0x14]
00135012  subs       r1, r2, r7
00135014  str        r1, [r0, #0x18]
00135016  adds       r1, r2, r7
00135018  ldr        r2, [sp, #0x60]
0013501a  ldr        r7, [sp, #0x14]
0013501c  str        r1, [r0, #0x64]
0013501e  subs       r1, r2, r7
00135020  str        r1, [r0, #0x1c]
00135022  adds       r1, r2, r7
00135024  ldr        r2, [sp, #0x2c]
00135026  ldr        r7, [sp, #0x20]
00135028  str        r1, [r0, #0x60]
0013502a  subs       r1, r2, r7
0013502c  str        r1, [r0, #0x5c]
0013502e  adds       r1, r2, r7
00135030  ldr        r2, [sp, #0x30]
00135032  ldr        r7, [sp, #0x6c]
00135034  str        r1, [r0, #0x20]
00135036  subs       r1, r2, r7
00135038  str        r1, [r0, #0x58]
0013503a  adds       r1, r2, r7
0013503c  ldr        r2, [sp, #0x34]
0013503e  str        r1, [r0, #0x24]
00135040  adds       r1, r2, r3
00135042  str        r1, [r0, #0x54]
00135044  subs       r1, r2, r3
00135046  ldr        r2, [sp, #0x58]
00135048  ldr        r3, [sp, #0x74]
0013504a  str        r1, [r0, #0x28]
0013504c  add.w      r1, r2, r8
00135050  str        r1, [r0, #0x50]
00135052  sub.w      r1, r2, r8
00135056  ldr        r2, [sp, #0x40]
00135058  str        r1, [r0, #0x2c]
0013505a  sub.w      r1, r2, ip
0013505e  str        r1, [r0, #0x4c]
00135060  add.w      r1, r2, ip
00135064  ldr        r2, [sp, #0x44]
00135066  str        r1, [r0, #0x30]
00135068  subs       r1, r2, r4
0013506a  str        r1, [r0, #0x48]
0013506c  adds       r1, r2, r4
0013506e  ldr        r2, [sp, #0x48]
00135070  str        r1, [r0, #0x34]
00135072  adds       r1, r2, r3
00135074  str        r1, [r0, #0x44]
00135076  subs       r1, r2, r3
00135078  ldr        r2, [sp, #0x50]
0013507a  ldr        r3, [sp, #0x80]
0013507c  str        r1, [r0, #0x38]
0013507e  adds       r1, r2, r3
00135080  str        r1, [r0, #0x40]
00135082  subs       r1, r2, r3
00135084  str        r1, [r0, #0x3c]
00135086  add        sp, #0x90
00135088  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0013508c  smull      r0, r1, r1, r0
00135090  lsrs       r0, r0, #0x1e
00135092  orr.w      r0, r0, r1, lsl #2
00135096  bx         lr
00135098  smull      r0, r1, r1, r0
0013509c  bx         lr
0013509e  smull      r0, r1, r1, r0
001350a2  lsrs       r0, r0, #0x1f
001350a4  orr.w      r0, r0, r1, lsl #1
001350a8  bx         lr
001350aa  smull      r0, r1, r1, r0
001350ae  lsrs       r0, r0, #0x1a
001350b0  orr.w      r0, r0, r1, lsl #6
001350b4  bx         lr
001350b6  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001350ba  sub        sp, #0xc4
001350bc  mov        sb, r0
001350be  ldr.w      r0, [r0, #0x504]
001350c2  cmp        r0, #1
001350c4  blt.w      #0x135a1a
001350c8  movw       r0, #0x16a4
001350cc  movw       r8, #0x6d70
001350d0  movw       sl, #0x5820
001350d4  movw       fp, #0x5800
001350d8  addw       r4, sb, #0xe24
001350dc  movs       r5, #0
001350de  movs       r2, #0
001350e0  movs       r3, #0
001350e2  str.w      sb, [sp, #0xc0]
001350e6  add        r0, sb
001350e8  movt       r8, #0
001350ec  movt       sl, #0
001350f0  movt       fp, #0
001350f4  str        r0, [sp, #0x34]
001350f6  movw       r0, #0x7418
001350fa  add        r0, sb
001350fc  str        r0, [sp, #8]
001350fe  movw       r0, #0x5a9c
00135102  add.w      r6, sb, r0
00135106  ldr.w      r0, [sb, #0x500]
0013510a  nop        
0013510c  cmp        r0, #1
0013510e  blt.w      #0x135a00
00135112  add.w      r0, r3, r3, lsl #3
00135116  str        r3, [sp, #0x14]
00135118  movw       r1, #0x1724
0013511c  str        r5, [sp, #0x44]
0013511e  str        r2, [sp, #0x18]
00135120  add.w      r3, sb, r0, lsl #9
00135124  add        r1, r3
00135126  str        r3, [sp, #0x24]
00135128  str        r1, [sp, #4]
0013512a  addw       r1, r3, #0xe24
0013512e  movs       r3, #0
00135130  str        r1, [sp, #0x28]
00135132  add.w      r1, sb, r0, lsl #8
00135136  movw       r0, #0x4424
0013513a  add        r0, r1
0013513c  str        r1, [sp, #0x20]
0013513e  str        r0, [sp, #0x1c]
00135140  strd       r5, r4, [sp, #0xc]
00135144  strd       r4, r2, [sp, #0x3c]
00135148  ldr        r0, [sp, #0x1c]
0013514a  movw       r1, #0x3224
0013514e  cmp        r3, #0
00135150  ldr        r2, [sp, #0x20]
00135152  mov.w      r5, #0
00135156  it         eq
00135158  addeq      r0, r2, r1
0013515a  rsb.w      r1, r3, #1
0013515e  str        r3, [sp, #0x30]
00135160  str.w      r0, [sb, #0x578]
00135164  add.w      r2, r1, r1, lsl #3
00135168  ldr        r1, [sp, #0x24]
0013516a  str        r2, [sp, #0x2c]
0013516c  add.w      r1, r1, r2, lsl #8
00135170  addw       r1, r1, #0xe24
00135174  str.w      r1, [sb, #0x57c]
00135178  mov        r0, r6
0013517a  bl         #0x135a20
0013517e  ldr.w      r0, [sb, #0x57c]
00135182  bl         #0x134a60
00135186  ldr.w      r1, [sb, #0x57c]
0013518a  add.w      r0, r6, #0x80
0013518e  adds       r1, #0x80
00135190  bl         #0x135a20
00135194  ldr.w      r0, [sb, #0x57c]
00135198  adds       r0, #0x80
0013519a  bl         #0x134a60
0013519e  ldr.w      r0, [sb, #0x57c]
001351a2  movs       r2, #0x21
001351a4  add.w      r1, r0, #0x100
001351a8  str.w      r1, [sb, #0x57c]
001351ac  ldr.w      r3, [r0, r2, lsl #2]
001351b0  rsbs       r3, r3, #0
001351b2  str.w      r3, [r0, r2, lsl #2]
001351b6  adds       r3, r2, #2
001351b8  subs       r2, #0x1e
001351ba  cmp        r2, #0x20
001351bc  mov        r2, r3
001351be  blo        #0x1351ac
001351c0  adds       r5, #1
001351c2  add.w      r6, r6, #0x100
001351c6  cmp        r5, #9
001351c8  bne        #0x135178
001351ca  ldr.w      lr, [sb, #0x578]
001351ce  movs       r5, #0
001351d0  str        r6, [sp, #0x98]
001351d2  mov        r0, lr
001351d4  str.w      lr, [sp, #0x38]
001351d8  ldr.w      r0, [sb, #0xb4]
001351dc  ldr.w      r1, [r8, r5, lsl #2]
001351e0  str        r5, [sp, #0xbc]
001351e2  cmp        r5, r0
001351e4  str        r1, [sp, #0x94]
001351e6  bge.w      #0x135908
001351ea  ldr        r0, [sp, #0x34]
001351ec  ldr        r7, [sp, #0x44]
001351ee  movw       sb, #0x5884
001351f2  movw       sl, #0x5860
001351f6  ldr        r6, [sp, #0x40]
001351f8  movs       r2, #0
001351fa  str.w      lr, [sp, #0x90]
001351fe  movt       sb, #0
00135202  movt       sl, #0
00135206  add.w      ip, r0, r1, lsl #2
0013520a  ldr        r0, [sp, #0x3c]
0013520c  mov        r3, r7
0013520e  add.w      fp, r0, r1, lsl #2
00135212  nop        
00135214  add.w      r4, sb, r2
00135218  ldr.w      r5, [ip, r6]
0013521c  subs       r6, #0x80
0013521e  ldr        r4, [r4, #0x24]
00135220  smull      r5, r0, r5, r4
00135224  lsrs       r5, r5, #0x1f
00135226  orr.w      lr, r5, r0, lsl #1
0013522a  ldr.w      r5, [sb, r2]
0013522e  ldr        r0, [fp], #0x80
00135232  smull      r0, r1, r0, r5
00135236  lsrs       r0, r0, #0x1f
00135238  orr.w      r0, r0, r1, lsl #1
0013523c  ldr.w      r1, [sl, r2]
00135240  sub.w      lr, r0, lr
00135244  smull      r0, r8, lr, r1
00135248  lsrs       r0, r0, #0x1a
0013524a  orr.w      r8, r0, r8, lsl #6
0013524e  add.w      r0, ip, r7, lsl #2
00135252  subs       r7, #0x20
00135254  ldr.w      r0, [r0, #0x900]
00135258  smull      r0, r5, r0, r5
0013525c  lsrs       r0, r0, #0x1f
0013525e  orr.w      r0, r0, r5, lsl #1
00135262  add.w      r5, ip, r3, lsl #2
00135266  adds       r3, #0x20
00135268  ldr.w      r5, [r5, #0x80]
0013526c  smull      r4, r5, r5, r4
00135270  lsrs       r4, r4, #0x1f
00135272  orr.w      r4, r4, r5, lsl #1
00135276  ldr        r5, [sp, #0xc0]
00135278  add        r0, r4
0013527a  rsbs       r0, r0, #0
0013527c  add        r5, r2
0013527e  adds       r2, #4
00135280  sub.w      r4, r0, r8
00135284  smull      r0, r1, r0, r1
00135288  cmp        r2, #0x24
0013528a  lsr.w      r0, r0, #0x1a
0013528e  str.w      r4, [r5, #0x528]
00135292  orr.w      r0, r0, r1, lsl #6
00135296  add        r0, lr
00135298  str.w      r0, [r5, #0x54c]
0013529c  bne        #0x135214
0013529e  ldr        r5, [sp, #0xc0]
001352a0  ldr.w      r0, [r5, #0x548]
001352a4  ldr.w      r7, [r5, #0x528]
001352a8  ldr.w      r4, [r5, #0x530]
001352ac  ldr.w      r3, [r5, #0x540]
001352b0  ldr.w      r1, [r5, #0x534]
001352b4  ldr.w      r2, [r5, #0x53c]
001352b8  ldr.w      r8, [r5, #0x52c]
001352bc  ldr.w      sl, [r5, #0x544]
001352c0  ldr.w      sb, [r5, #0x538]
001352c4  add.w      fp, r7, r0
001352c8  adds       r6, r4, r3
001352ca  str        r0, [sp, #0x8c]
001352cc  str        r7, [sp, #0x9c]
001352ce  adds       r0, r1, r2
001352d0  add.w      ip, sl, r8
001352d4  str        r1, [sp, #0x7c]
001352d6  str        r3, [sp, #0x88]
001352d8  ldr.w      r8, [r5, #0x564]
001352dc  ldr.w      r3, [r5, #0x56c]
001352e0  ldr.w      sl, [sp, #0x90]
001352e4  str        r4, [sp, #0x84]
001352e6  str        r2, [sp, #0x80]
001352e8  ldr.w      r2, [r5, #0x560]
001352ec  ldr.w      r4, [r5, #0x558]
001352f0  add.w      r7, r6, fp
001352f4  str        r0, [sp, #0xb8]
001352f6  str.w      ip, [sp, #0xa4]
001352fa  sub.w      lr, r7, r0
001352fe  ldr.w      r0, [r5, #0x550]
00135302  ldr.w      r7, [r5, #0x568]
00135306  str.w      r8, [sp, #0x74]
0013530a  str        r3, [sp, #0x6c]
0013530c  str        r2, [sp, #0x64]
0013530e  str        r4, [sp, #0x68]
00135310  sub.w      r1, lr, ip
00135314  add        sb, r1
00135316  str        r0, [sp, #0xb4]
00135318  ldr.w      r0, [r5, #0x54c]
0013531c  ldr.w      r1, [r5, #0x554]
00135320  str        r7, [sp, #0x60]
00135322  str.w      sb, [sl, #0x44]
00135326  str        r1, [sp, #0x78]
00135328  sub.w      r1, r8, r1
0013532c  sub.w      sb, r3, r0
00135330  str        r0, [sp, #0x70]
00135332  movw       r0, #0xeba1
00135336  sub.w      r3, sb, r1
0013533a  mov        r8, r1
0013533c  subs       r1, r2, r4
0013533e  movt       r0, #0x6ed9
00135342  str.w      sb, [sp, #0xac]
00135346  subs       r3, r3, r1
00135348  umull      r2, r4, r3, r0
0013534c  asrs       r3, r3, #0x1f
0013534e  mla        r3, r3, r0, r4
00135352  lsrs       r2, r2, #0x1f
00135354  movw       r0, #0x50e9
00135358  orr.w      r2, r2, r3, lsl #1
0013535c  ldr.w      r3, [r5, #0x538]
00135360  movt       r0, #0x2bc7
00135364  sub.w      r3, ip, r3
00135368  add.w      r3, r3, lr, asr #1
0013536c  mov.w      lr, #-1
00135370  subs       r4, r2, r3
00135372  add        r2, r3
00135374  strd       r2, r4, [sl, #0x14]
00135378  umull      r2, r3, sb, r0
0013537c  asr.w      r4, sb, #0x1f
00135380  str        r1, [sp, #0xa0]
00135382  mov        sb, r8
00135384  str.w      r8, [sp, #0x4c]
00135388  str        r6, [sp, #0x54]
0013538a  mla        r3, r4, r0, r3
0013538e  movw       r0, #0x2e32
00135392  lsrs       r2, r2, #0x1f
00135394  str        r4, [sp, #0x5c]
00135396  movt       r0, #0x7e0e
0013539a  orr.w      ip, r2, r3, lsl #1
0013539e  umull      r3, r4, r8, r0
001353a2  mov        r2, r0
001353a4  asr.w      r0, r8, #0x1f
001353a8  mov        r8, r6
001353aa  str        r0, [sp, #0xb0]
001353ac  mla        r4, r0, r2, r4
001353b0  lsrs       r3, r3, #0x1f
001353b2  movw       r0, #0xdd48
001353b6  orr.w      r3, r3, r4, lsl #1
001353ba  movt       r0, #0x5246
001353be  add        ip, r3
001353c0  umull      r3, r4, r1, r0
001353c4  mov        r2, r0
001353c6  asrs       r0, r1, #0x1f
001353c8  asr.w      r1, fp, #0x1f
001353cc  str        r0, [sp, #0xa8]
001353ce  mla        r4, r0, r2, r4
001353d2  lsrs       r3, r3, #0x1f
001353d4  ldr        r0, [sp, #0xb4]
001353d6  str        r1, [sp, #0x58]
001353d8  orr.w      r3, r3, r4, lsl #1
001353dc  sub.w      ip, ip, r3
001353e0  subs       r3, r7, r0
001353e2  movw       r0, #0xeba1
001353e6  movt       r0, #0x6ed9
001353ea  umull      r4, r2, r3, r0
001353ee  asrs       r3, r3, #0x1f
001353f0  mla        r2, r3, r0, r2
001353f4  lsrs       r3, r4, #0x1f
001353f6  orr.w      r0, r3, r2, lsl #1
001353fa  str        r0, [sp, #0x50]
001353fc  sub.w      ip, ip, r0
00135400  movw       r0, #0xd909
00135404  movt       r0, #0x7847
00135408  umull      r2, r3, fp, r0
0013540c  mla        r3, r1, r0, r3
00135410  movw       r0, #0xe582
00135414  lsrs       r2, r2, #0x1f
00135416  movt       r0, #0xe9c5
0013541a  orr.w      r2, r2, r3, lsl #1
0013541e  umull      r3, r7, r6, r0
00135422  mov        r1, r0
00135424  mov.w      r0, #-1
00135428  mla        r7, r6, r0, r7
0013542c  asrs       r0, r6, #0x1f
0013542e  lsrs       r3, r3, #0x1f
00135430  mla        r7, r0, r1, r7
00135434  mov        r6, r0
00135436  movw       r0, #0x4175
0013543a  ldr        r1, [sp, #0xb8]
0013543c  orr.w      r3, r3, r7, lsl #1
00135440  movt       r0, #0x9df2
00135444  add        r2, r3
00135446  umull      r7, r3, r1, r0
0013544a  mov        r4, r0
0013544c  mla        r0, r1, lr, r3
00135450  asrs       r1, r1, #0x1f
00135452  lsrs       r7, r7, #0x1f
00135454  mla        r0, r1, r4, r0
00135458  str        r1, [sp, #0x48]
0013545a  ldr        r1, [sp, #0xa4]
0013545c  orr.w      r0, r7, r0, lsl #1
00135460  subs       r0, r2, r0
00135462  ldr.w      r2, [r5, #0x538]
00135466  add.w      r1, r2, r1, asr #1
0013546a  subs       r0, r0, r1
0013546c  str        r1, [sp, #0xa4]
0013546e  movw       r1, #0x50e9
00135472  sub.w      r7, ip, r0
00135476  add        r0, ip
00135478  movt       r1, #0x2bc7
0013547c  strd       r0, r7, [sl, #0x34]
00135480  umull      r0, r4, sb, r1
00135484  ldr        r2, [sp, #0xb0]
00135486  lsrs       r0, r0, #0x1f
00135488  ldr.w      lr, [sp, #0x5c]
0013548c  ldr        r3, [sp, #0xa8]
0013548e  ldr.w      sb, [sp, #0x50]
00135492  mla        r4, r2, r1, r4
00135496  movw       r1, #0xdd48
0013549a  ldr        r2, [sp, #0xac]
0013549c  movt       r1, #0x5246
001354a0  orr.w      r0, r0, r4, lsl #1
001354a4  umull      r4, r7, r2, r1
001354a8  ldr        r2, [sp, #0xa0]
001354aa  mla        r7, lr, r1, r7
001354ae  lsrs       r4, r4, #0x1f
001354b0  movw       r1, #0x2e32
001354b4  orr.w      r4, r4, r7, lsl #1
001354b8  movt       r1, #0x7e0e
001354bc  subs       r0, r4, r0
001354be  umull      r4, r7, r2, r1
001354c2  mla        r7, r3, r1, r7
001354c6  lsrs       r4, r4, #0x1f
001354c8  movw       r1, #0xe582
001354cc  orr.w      r4, r4, r7, lsl #1
001354d0  movt       r1, #0xe9c5
001354d4  add        r0, r4
001354d6  sub.w      r2, r0, sb
001354da  movw       r0, #0xd909
001354de  movt       r0, #0x7847
001354e2  umull      r4, r7, r8, r0
001354e6  mov.w      r8, #-1
001354ea  mla        r7, r6, r0, r7
001354ee  movw       r0, #0x4175
001354f2  lsrs       r4, r4, #0x1f
001354f4  movt       r0, #0x9df2
001354f8  orr.w      r4, r4, r7, lsl #1
001354fc  umull      r7, ip, fp, r0
00135500  mla        r3, fp, r8, ip
00135504  ldr.w      ip, [sp, #0x58]
00135508  lsrs       r7, r7, #0x1f
0013550a  mla        r3, ip, r0, r3
0013550e  ldr        r0, [sp, #0xb8]
00135510  orr.w      r3, r7, r3, lsl #1
00135514  add        r3, r4
00135516  umull      r7, r4, r0, r1
0013551a  mla        r4, r0, r8, r4
0013551e  ldr.w      r8, [sp, #0x48]
00135522  lsrs       r7, r7, #0x1f
00135524  ldr        r0, [sp, #0xa4]
00135526  mla        r4, r8, r1, r4
0013552a  movw       r1, #0x2e32
0013552e  orr.w      r7, r7, r4, lsl #1
00135532  movt       r1, #0x7e0e
00135536  movw       r4, #0x4175
0013553a  subs       r3, r7, r3
0013553c  movt       r4, #0x9df2
00135540  add        r3, r0
00135542  subs       r7, r2, r3
00135544  adds       r0, r3, r2
00135546  strd       r0, r7, [sl, #0x24]
0013554a  movw       r7, #0xdd48
0013554e  ldr        r0, [sp, #0xac]
00135550  movt       r7, #0x5246
00135554  ldr        r2, [sp, #0xb0]
00135556  umull      r0, r3, r0, r1
0013555a  mla        r3, lr, r1, r3
0013555e  ldr        r1, [sp, #0x4c]
00135560  lsrs       r0, r0, #0x1f
00135562  mov.w      lr, #-1
00135566  orr.w      r0, r0, r3, lsl #1
0013556a  umull      r1, r3, r1, r7
0013556e  mla        r3, r2, r7, r3
00135572  lsrs       r1, r1, #0x1f
00135574  movw       r7, #0x50e9
00135578  ldr        r2, [sp, #0xa8]
0013557a  orr.w      r1, r1, r3, lsl #1
0013557e  movt       r7, #0x2bc7
00135582  add        r0, r1
00135584  ldr        r1, [sp, #0xa0]
00135586  umull      r1, r3, r1, r7
0013558a  mla        r3, r2, r7, r3
0013558e  lsrs       r1, r1, #0x1f
00135590  movw       r2, #0xe582
00135594  orr.w      r1, r1, r3, lsl #1
00135598  movt       r2, #0xe9c5
0013559c  add        r0, r1
0013559e  umull      r1, r3, fp, r2
001355a2  mla        r3, fp, lr, r3
001355a6  lsrs       r1, r1, #0x1f
001355a8  add        r0, sb
001355aa  mla        r3, ip, r2, r3
001355ae  ldr        r2, [sp, #0x54]
001355b0  orr.w      r1, r1, r3, lsl #1
001355b4  umull      r3, r7, r2, r4
001355b8  mla        r7, r2, lr, r7
001355bc  lsrs       r3, r3, #0x1f
001355be  ldr        r2, [sp, #0xb8]
001355c0  mla        r7, r6, r4, r7
001355c4  movw       r6, #0xd909
001355c8  orr.w      r3, r3, r7, lsl #1
001355cc  movt       r6, #0x7847
001355d0  add        r1, r3
001355d2  umull      r3, r7, r2, r6
001355d6  ldr        r2, [sp, #0xa4]
001355d8  mov        lr, r6
001355da  mla        r7, r8, r6, r7
001355de  lsrs       r3, r3, #0x1f
001355e0  orr.w      r3, r3, r7, lsl #1
001355e4  subs       r1, r3, r1
001355e6  add        r1, r2
001355e8  subs       r2, r0, r1
001355ea  add        r0, r1
001355ec  str.w      r2, [sl, #8]
001355f0  str.w      r0, [sl, #4]
001355f4  ldrd       r1, r0, [sp, #0x64]
001355f8  add.w      fp, r0, r1
001355fc  ldrd       r1, r0, [sp, #0x6c]
00135600  adds       r7, r0, r1
00135602  ldrd       r1, r0, [sp, #0x74]
00135606  ldr.w      r3, [r5, #0x55c]
0013560a  add.w      sb, r0, r1
0013560e  ldr        r1, [sp, #0x60]
00135610  add.w      r0, sb, r7
00135614  add.w      r6, r0, fp
00135618  ldr        r0, [sp, #0xb4]
0013561a  add.w      ip, r0, r1
0013561e  add.w      r2, ip, r6
00135622  add        r2, r3
00135624  str.w      r2, [sl]
00135628  ldrd       r1, r0, [sp, #0x7c]
0013562c  subs       r2, r0, r1
0013562e  str        r2, [sp, #0xb4]
00135630  ldrd       r1, r0, [sp, #0x84]
00135634  subs       r3, r0, r1
00135636  ldr        r0, [sp, #0x9c]
00135638  ldr        r1, [sp, #0x8c]
0013563a  str        r3, [sp, #0xb8]
0013563c  sub.w      r8, r1, r0
00135640  movw       r1, #0xeba1
00135644  sub.w      r4, r8, r3
00135648  movt       r1, #0x6ed9
0013564c  mov.w      r3, #-1
00135650  add        r4, r2
00135652  umull      r2, r0, r4, r1
00135656  asrs       r4, r4, #0x1f
00135658  mla        r0, r4, r1, r0
0013565c  lsrs       r2, r2, #0x1f
0013565e  ldr.w      r4, [r5, #0x55c]
00135662  movw       r1, #0xe582
00135666  orr.w      r0, r2, r0, lsl #1
0013566a  rsb        r2, ip, r6, asr #1
0013566e  movt       r1, #0xe9c5
00135672  subs       r2, r2, r4
00135674  subs       r4, r2, r0
00135676  add        r0, r2
00135678  strd       r0, r4, [sl, #0x2c]
0013567c  umull      r0, r2, r7, r1
00135680  asrs       r4, r7, #0x1f
00135682  str.w      r8, [sp, #0x88]
00135686  mla        r2, r7, r3, r2
0013568a  lsrs       r0, r0, #0x1f
0013568c  str        r4, [sp, #0x8c]
0013568e  ldr.w      r6, [r5, #0x55c]
00135692  mla        r2, r4, r1, r2
00135696  movw       r1, #0x4175
0013569a  movt       r1, #0x9df2
0013569e  orr.w      r0, r0, r2, lsl #1
001356a2  umull      r2, r4, sb, r1
001356a6  mla        r4, sb, r3, r4
001356aa  asr.w      r3, sb, #0x1f
001356ae  lsrs       r2, r2, #0x1f
001356b0  mla        r4, r3, r1, r4
001356b4  asr.w      r1, fp, #0x1f
001356b8  str        r3, [sp, #0xb0]
001356ba  orr.w      r2, r2, r4, lsl #1
001356be  str        r1, [sp, #0xac]
001356c0  add        r0, r2
001356c2  umull      r2, r4, fp, lr
001356c6  mla        r4, r1, lr, r4
001356ca  lsrs       r2, r2, #0x1f
001356cc  ldr.w      r1, [r5, #0x52c]
001356d0  orr.w      r2, r2, r4, lsl #1
001356d4  ldr.w      r4, [r5, #0x544]
001356d8  add        r0, r2
001356da  str        r1, [sp, #0x9c]
001356dc  sub.w      r1, r6, ip, asr #1
001356e0  ldr        r2, [sp, #0xb8]
001356e2  sub.w      lr, r1, r0
001356e6  movw       r0, #0x2e32
001356ea  str        r1, [sp, #0xa8]
001356ec  asr.w      r1, r8, #0x1f
001356f0  movt       r0, #0x7e0e
001356f4  str        r1, [sp, #0x84]
001356f6  umull      ip, r6, r8, r0
001356fa  mla        r6, r1, r0, r6
001356fe  movw       r1, #0xdd48
00135702  lsr.w      r3, ip, #0x1f
00135706  movt       r1, #0x5246
0013570a  orr.w      ip, r3, r6, lsl #1
0013570e  umull      r3, r0, r2, r1
00135712  asrs       r2, r2, #0x1f
00135714  mov        r6, r1
00135716  mla        r0, r2, r1, r0
0013571a  lsrs       r3, r3, #0x1f
0013571c  str        r2, [sp, #0xa4]
0013571e  movw       r2, #0x50e9
00135722  orr.w      r0, r3, r0, lsl #1
00135726  movt       r2, #0x2bc7
0013572a  add.w      r8, r0, ip
0013572e  ldr        r0, [sp, #0xb4]
00135730  umull      r3, r1, r0, r2
00135734  asrs       r0, r0, #0x1f
00135736  str        r0, [sp, #0xa0]
00135738  mla        r0, r0, r2, r1
0013573c  lsrs       r3, r3, #0x1f
0013573e  movw       r2, #0xeba1
00135742  orr.w      r0, r3, r0, lsl #1
00135746  movt       r2, #0x6ed9
0013574a  sub.w      r1, r8, r0
0013574e  ldr        r0, [sp, #0x9c]
00135750  movw       r8, #0x4175
00135754  movt       r8, #0x9df2
00135758  subs       r0, r4, r0
0013575a  umull      r3, r4, r0, r2
0013575e  asrs       r0, r0, #0x1f
00135760  mla        r0, r0, r2, r4
00135764  lsrs       r3, r3, #0x1f
00135766  orr.w      r0, r3, r0, lsl #1
0013576a  subs       r1, r1, r0
0013576c  str        r0, [sp, #0x9c]
0013576e  sub.w      r3, lr, r1
00135772  add        r1, lr
00135774  movw       lr, #0xd909
00135778  strd       r1, r3, [sl, #0x3c]
0013577c  movt       lr, #0x7847
00135780  ldr        r0, [sp, #0xb0]
00135782  umull      r1, r2, sb, lr
00135786  mov        r3, lr
00135788  ldr.w      ip, [sp, #0x8c]
0013578c  lsrs       r1, r1, #0x1f
0013578e  mla        r2, r0, lr, r2
00135792  mov.w      lr, #-1
00135796  mov        r0, r8
00135798  orr.w      r1, r1, r2, lsl #1
0013579c  umull      r2, r3, r7, r8
001357a0  ldr        r0, [sp, #0xac]
001357a2  mla        r3, r7, lr, r3
001357a6  lsrs       r2, r2, #0x1f
001357a8  mla        r3, ip, r8, r3
001357ac  movw       r8, #0xe582
001357b0  orr.w      r2, r2, r3, lsl #1
001357b4  movt       r8, #0xe9c5
001357b8  add        r1, r2
001357ba  umull      r2, r3, fp, r8
001357be  mov        r4, r8
001357c0  mla        r3, fp, lr, r3
001357c4  lsrs       r2, r2, #0x1f
001357c6  movw       r4, #0x50e9
001357ca  ldr.w      lr, [sp, #0xa0]
001357ce  mla        r3, r0, r8, r3
001357d2  ldr        r0, [sp, #0xa8]
001357d4  movt       r4, #0x2bc7
001357d8  ldr.w      r8, [sp, #0x84]
001357dc  orr.w      r2, r2, r3, lsl #1
001357e0  add        r1, r2
001357e2  subs       r1, r0, r1
001357e4  ldr        r0, [sp, #0xb8]
001357e6  umull      r2, r3, r0, r4
001357ea  ldr        r0, [sp, #0xa4]
001357ec  lsrs       r2, r2, #0x1f
001357ee  mla        r3, r0, r4, r3
001357f2  mov        r0, r6
001357f4  ldr        r6, [sp, #0x88]
001357f6  orr.w      r2, r2, r3, lsl #1
001357fa  umull      r3, r4, r6, r0
001357fe  mla        r4, r8, r0, r4
00135802  lsrs       r3, r3, #0x1f
00135804  movw       r0, #0x2e32
00135808  orr.w      r3, r3, r4, lsl #1
0013580c  movt       r0, #0x7e0e
00135810  subs       r2, r3, r2
00135812  ldr        r3, [sp, #0xb4]
00135814  umull      r3, r4, r3, r0
00135818  mla        r4, lr, r0, r4
0013581c  lsrs       r3, r3, #0x1f
0013581e  ldr        r0, [sp, #0x9c]
00135820  mov        lr, sl
00135822  orr.w      r3, r3, r4, lsl #1
00135826  mov.w      r4, #-1
0013582a  subs       r2, r2, r3
0013582c  add        r2, r0
0013582e  movw       r0, #0xd909
00135832  subs       r3, r1, r2
00135834  add        r1, r2
00135836  movt       r0, #0x7847
0013583a  strd       r1, r3, [sl, #0x1c]
0013583e  umull      r1, r2, r7, r0
00135842  movw       r7, #0xe582
00135846  mla        r2, ip, r0, r2
0013584a  lsrs       r1, r1, #0x1f
0013584c  movt       r7, #0xe9c5
00135850  ldr        r0, [sp, #0xb0]
00135852  orr.w      r1, r1, r2, lsl #1
00135856  umull      r2, r3, sb, r7
0013585a  mla        r3, sb, r4, r3
0013585e  lsrs       r2, r2, #0x1f
00135860  mov        sb, r5
00135862  mla        r3, r0, r7, r3
00135866  movw       r7, #0x4175
0013586a  ldr        r0, [sp, #0xac]
0013586c  orr.w      r2, r2, r3, lsl #1
00135870  movt       r7, #0x9df2
00135874  add        r1, r2
00135876  umull      r2, r3, fp, r7
0013587a  mla        r3, fp, r4, r3
0013587e  lsrs       r2, r2, #0x1f
00135880  movw       r4, #0x50e9
00135884  movw       fp, #0x5800
00135888  mla        r3, r0, r7, r3
0013588c  ldr        r0, [sp, #0xa8]
0013588e  movt       r4, #0x2bc7
00135892  movt       fp, #0
00135896  orr.w      r2, r2, r3, lsl #1
0013589a  add        r1, r2
0013589c  umull      r2, r3, r6, r4
001358a0  movw       r6, #0x2e32
001358a4  subs       r1, r1, r0
001358a6  ldr        r0, [sp, #0xb8]
001358a8  mla        r3, r8, r4, r3
001358ac  lsrs       r2, r2, #0x1f
001358ae  movt       r6, #0x7e0e
001358b2  movw       r8, #0x6d70
001358b6  orr.w      r2, r2, r3, lsl #1
001358ba  movt       r8, #0
001358be  umull      r3, r7, r0, r6
001358c2  ldr        r0, [sp, #0xa4]
001358c4  lsrs       r3, r3, #0x1f
001358c6  mla        r7, r0, r6, r7
001358ca  movw       r6, #0xdd48
001358ce  ldr        r0, [sp, #0xb4]
001358d0  orr.w      r3, r3, r7, lsl #1
001358d4  movt       r6, #0x5246
001358d8  add        r2, r3
001358da  umull      r3, r7, r0, r6
001358de  ldr        r0, [sp, #0xa0]
001358e0  lsrs       r3, r3, #0x1f
001358e2  mla        r7, r0, r6, r7
001358e6  ldr        r0, [sp, #0x9c]
001358e8  orr.w      r3, r3, r7, lsl #1
001358ec  add        r2, r3
001358ee  add        r0, r2
001358f0  subs       r2, r1, r0
001358f2  add        r0, r1
001358f4  strd       r0, r2, [sl, #0xc]
001358f8  movw       sl, #0x5820
001358fc  ldr        r0, [sp, #0xbc]
001358fe  movt       sl, #0
00135902  cbnz       r0, #0x135928
00135904  b          #0x135982
00135906  nop        
00135908  ldr        r1, [sp, #0x38]
0013590a  add.w      r0, r5, r5, lsl #3
0013590e  mov        r4, lr
00135910  add.w      r0, r1, r0, lsl #3
00135914  movs       r1, #0x48
00135916  bl         #0x1369fa
0013591a  mov        lr, r4
0013591c  cbz        r5, #0x135982
0013591e  ldr.w      r0, [sb, #0xb4]
00135922  ldr        r1, [sp, #0xbc]
00135924  cmp        r1, r0
00135926  bgt        #0x135982
00135928  mvn        r0, #7
0013592c  movs       r1, #0x1c
0013592e  nop        
00135930  ldr.w      r2, [lr, r1]
00135934  ldr.w      r3, [sl, r1]
00135938  ldr.w      r5, [lr, r0, lsl #2]
0013593c  smull      r7, r6, r3, r2
00135940  lsrs       r7, r7, #0x1f
00135942  orr.w      ip, r7, r6, lsl #1
00135946  ldr.w      r6, [fp, r1]
0013594a  smull      r4, r7, r6, r5
0013594e  lsrs       r4, r4, #0x1f
00135950  orr.w      r7, r4, r7, lsl #1
00135954  add        r7, ip
00135956  str.w      r7, [lr, r0, lsl #2]
0013595a  smull      r3, r7, r5, r3
0013595e  adds       r0, #1
00135960  lsr.w      r3, r3, #0x1f
00135964  orr.w      r3, r3, r7, lsl #1
00135968  smull      r2, r7, r6, r2
0013596c  lsr.w      r2, r2, #0x1f
00135970  orr.w      r2, r2, r7, lsl #1
00135974  sub.w      r2, r2, r3
00135978  str.w      r2, [lr, r1]
0013597c  sub.w      r1, r1, #4
00135980  bne        #0x135930
00135982  ldr        r5, [sp, #0xbc]
00135984  ldr        r6, [sp, #0x98]
00135986  add.w      lr, lr, #0x48
0013598a  adds       r5, #1
0013598c  cmp        r5, #0x20
0013598e  bne.w      #0x1351d8
00135992  ldr        r3, [sp, #0x30]
00135994  ldr        r1, [sp, #0x28]
00135996  ldr        r2, [sp, #0x2c]
00135998  add.w      r0, r3, r3, lsl #3
0013599c  adds       r3, #1
0013599e  add.w      r0, r1, r0, lsl #8
001359a2  add.w      r1, r1, r2, lsl #8
001359a6  ldr        r2, [sp, #0x94]
001359a8  add.w      r0, r0, r2, lsl #2
001359ac  add.w      r1, r1, r2, lsl #2
001359b0  add.w      r2, sb, #0x570
001359b4  stm.w      r2, {r0, r1, lr}
001359b8  ldr        r0, [sp, #0x44]
001359ba  sub.w      r0, r0, #0x240
001359be  str        r0, [sp, #0x44]
001359c0  ldr        r0, [sp, #0x40]
001359c2  add.w      r0, r0, #0x900
001359c6  str        r0, [sp, #0x40]
001359c8  ldr        r0, [sp, #0x3c]
001359ca  add.w      r0, r0, #0x900
001359ce  str        r0, [sp, #0x3c]
001359d0  ldr.w      r0, [sb, #0x500]
001359d4  cmp        r3, r0
001359d6  blt.w      #0x135148
001359da  ldrd       r5, r4, [sp, #0xc]
001359de  ldrd       r3, r2, [sp, #0x14]
001359e2  cmp        r0, #1
001359e4  bne        #0x135a00
001359e6  ldr        r0, [sp, #0x28]
001359e8  ldr        r1, [sp, #4]
001359ea  mov.w      r2, #0x900
001359ee  str.w      r0, [sb, #0x570]
001359f2  str.w      r1, [sb, #0x574]
001359f6  bl         #0x136996
001359fa  ldrd       r3, r2, [sp, #0x14]
001359fe  movs       r0, #1
00135a00  ldr.w      r1, [sb, #0x504]
00135a04  adds       r3, #1
00135a06  ldr        r6, [sp, #8]
00135a08  add.w      r5, r5, #0x480
00135a0c  add.w      r2, r2, #0x1200
00135a10  add.w      r4, r4, #0x1200
00135a14  cmp        r3, r1
00135a16  blt.w      #0x13510c
00135a1a  add        sp, #0xc4
00135a1c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00135a20  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00135a24  sub        sp, #0x7c
00135a26  str        r0, [sp, #8]
00135a28  movw       sl, #0xfb88
00135a2c  adds       r0, r1, #4
00135a2e  str        r1, [sp]
00135a30  movs       r4, #0
00135a32  mov.w      sb, #0x44
00135a36  movs       r6, #0
00135a38  movs       r1, #0
00135a3a  movt       sl, #0xffff
00135a3e  ldr.w      r8, [sp, #8]
00135a42  str        r0, [sp, #4]
00135a44  add.w      r7, sl, #0x78
00135a48  add        r0, sp, #0x6c
00135a4a  add.w      fp, r8, r1
00135a4e  add.w      r3, r8, r6
00135a52  stm.w      r0, {r1, r4, sl}
00135a56  movw       r0, #0x58cc
00135a5a  str        r7, [sp, #0x78]
00135a5c  strd       sb, r6, [sp, #0x64]
00135a60  add.w      r7, r4, r4, lsl #3
00135a64  movt       r0, #0
00135a68  ldr.w      ip, [fp, #0x280]
00135a6c  mov        r5, r0
00135a6e  add        r0, sb
00135a70  add        r5, r7
00135a72  ldr        r2, [r0, #-0x44]
00135a76  ldr.w      r0, [fp, #0x380]
00135a7a  ldr.w      r7, [fp, #0x100]
00135a7e  ldr        r4, [r5, #4]
00135a80  ldr        r1, [r5, #0xc]
00135a82  ldr.w      sb, [r5, #0x10]
00135a86  smull      lr, r0, r0, r2
00135a8a  str        r2, [sp, #0x54]
00135a8c  ldr        r2, [r5, #8]
00135a8e  str        r7, [sp, #0x5c]
00135a90  ldr.w      r7, [fp, #0x180]
00135a94  smlal      lr, r0, ip, r4
00135a98  ldr.w      ip, [fp, #0x80]
00135a9c  str        r1, [sp, #0x48]
00135a9e  str        r4, [sp, #0x4c]
00135aa0  ldr.w      r4, [fp, #0x200]
00135aa4  str.w      sb, [sp, #0x44]
00135aa8  smlal      lr, r0, r7, r2
00135aac  str        r2, [sp, #0x40]
00135aae  ldr        r2, [r5, #0x14]
00135ab0  ldr.w      r7, [r3, #0x108]
00135ab4  smlal      lr, r0, ip, r1
00135ab8  ldr        r1, [sp, #0x78]
00135aba  str        r4, [sp, #0x60]
00135abc  str        r2, [sp, #0x3c]
00135abe  add.w      ip, r8, r1
00135ac2  ldr.w      r1, [ip, #0x380]
00135ac6  ldr.w      r4, [ip, #0x180]
00135aca  smlal      lr, r0, r1, sb
00135ace  ldr.w      r1, [ip, #0x280]
00135ad2  smlal      lr, r0, r1, r2
00135ad6  ldr.w      r2, [ip, #0x100]
00135ada  ldr.w      r1, [ip, #0x80]
00135ade  str        r2, [sp, #0x50]
00135ae0  ldr.w      r2, [ip, #0x200]
00135ae4  str        r2, [sp, #0x58]
00135ae6  ldr        r2, [r5, #0x18]
00135ae8  smlal      lr, r0, r4, r2
00135aec  str        r2, [sp, #0x38]
00135aee  ldr        r2, [r5, #0x1c]
00135af0  ldr.w      r4, [r3, #0x308]
00135af4  smlal      lr, r0, r1, r2
00135af8  str        r2, [sp, #0x34]
00135afa  ldr        r2, [r5, #0x20]
00135afc  ldr.w      r1, [r3, #0x88]
00135b00  smull      sb, r6, r4, r2
00135b04  str        r2, [sp, #0x30]
00135b06  ldr        r2, [r5, #0x24]
00135b08  ldr.w      r4, [r3, #0x208]
00135b0c  str        r1, [sp, #0x10]
00135b0e  ldr.w      r1, [r3, #0x188]
00135b12  smlal      sb, r6, r4, r2
00135b16  str        r2, [sp, #0x2c]
00135b18  ldr        r2, [r5, #0x28]
00135b1a  ldr        r4, [r3, #8]
00135b1c  str        r1, [sp, #0x14]
00135b1e  str        r2, [sp, #0x28]
00135b20  smlal      sb, r6, r7, r2
00135b24  ldr        r2, [r5, #0x2c]
00135b26  smlal      sb, r6, r4, r2
00135b2a  add.w      r4, r8, sl
00135b2e  str        r2, [sp, #0x24]
00135b30  ldr        r2, [r5, #0x30]
00135b32  ldr.w      r7, [r4, #0x380]
00135b36  ldr.w      r1, [r4, #0x200]
00135b3a  ldr.w      sl, [r4, #0x80]
00135b3e  str        r2, [sp, #0x20]
00135b40  smlal      sb, r6, r7, r2
00135b44  ldr        r2, [r5, #0x34]
00135b46  ldr.w      r7, [r4, #0x280]
00135b4a  str        r1, [sp, #0xc]
00135b4c  ldr        r1, [r5, #0x38]
00135b4e  smlal      sb, r6, r7, r2
00135b52  str        r2, [sp, #0x1c]
00135b54  ldr.w      r2, [r4, #0x180]
00135b58  str        r1, [sp, #0x18]
00135b5a  ldr.w      r7, [r4, #0x100]
00135b5e  smlal      sb, r6, r2, r1
00135b62  ldr        r1, [r5, #0x3c]
00135b64  ldr        r2, [sp, #0x4c]
00135b66  smlal      sb, r6, sl, r1
00135b6a  mov        sl, r1
00135b6c  ldr        r1, [sp, #0xc]
00135b6e  subs.w     lr, lr, sb
00135b72  ldr.w      sb, [sp, #0x64]
00135b76  sbcs       r0, r6
00135b78  lsr.w      r6, lr, #0x1f
00135b7c  orr.w      lr, r6, r0, lsl #1
00135b80  ldr        r0, [sp, #0x74]
00135b82  ldr        r6, [sp, #0x54]
00135b84  ldr.w      r0, [r8, r0]
00135b88  smull      r6, r0, r0, r6
00135b8c  smlal      r6, r0, r7, r2
00135b90  ldr        r2, [sp, #0x40]
00135b92  ldr.w      r7, [r4, #0x300]
00135b96  ldr.w      r4, [r4, #0x400]
00135b9a  smlal      r6, r0, r1, r2
00135b9e  ldr        r2, [sp, #0x48]
00135ba0  ldr        r1, [sp, #0x10]
00135ba2  smlal      r6, r0, r7, r2
00135ba6  ldr        r2, [sp, #0x44]
00135ba8  ldr        r7, [sp, #0x78]
00135baa  smlal      r6, r0, r4, r2
00135bae  ldr        r2, [sp, #0x3c]
00135bb0  ldr        r4, [sp, #0x70]
00135bb2  subs       r7, #4
00135bb4  smlal      r6, r0, r1, r2
00135bb8  ldr        r2, [sp, #0x38]
00135bba  ldr        r1, [sp, #0x14]
00135bbc  smlal      r6, r0, r1, r2
00135bc0  ldr.w      r1, [r3, #0x288]
00135bc4  ldr        r2, [sp, #0x34]
00135bc6  ldr        r3, [sp, #4]
00135bc8  smlal      r6, r0, r1, r2
00135bcc  ldr        r1, [sp, #0x78]
00135bce  ldr        r2, [sp, #0x30]
00135bd0  ldr.w      r1, [r8, r1]
00135bd4  smlal      r6, r0, r1, r2
00135bd8  ldr        r1, [sp, #0x50]
00135bda  ldr        r2, [sp, #0x2c]
00135bdc  smlal      r6, r0, r1, r2
00135be0  ldr        r1, [sp, #0x58]
00135be2  ldr        r2, [sp, #0x28]
00135be4  smlal      r6, r0, r1, r2
00135be8  ldr.w      r1, [ip, #0x300]
00135bec  ldr        r2, [sp, #0x24]
00135bee  smlal      r6, r0, r1, r2
00135bf2  ldr.w      r1, [ip, #0x400]
00135bf6  ldr        r2, [sp, #0x20]
00135bf8  smlal      r6, r0, r1, r2
00135bfc  ldr        r1, [sp, #0x5c]
00135bfe  ldr        r2, [sp, #0x1c]
00135c00  smlal      r6, r0, r1, r2
00135c04  ldr        r1, [sp, #0x60]
00135c06  ldr        r2, [sp, #0x18]
00135c08  smlal      r6, r0, r1, r2
00135c0c  ldr.w      r1, [fp, #0x300]
00135c10  smlal      r6, r0, r1, sl
00135c14  ldr        r1, [r5, #0x40]
00135c16  ldr.w      sl, [sp, #0x74]
00135c1a  lsls       r0, r0, #1
00135c1c  orr.w      r0, r0, r6, lsr #31
00135c20  ldr        r6, [sp, #0x68]
00135c22  add.w      sl, sl, #4
00135c26  smull      r0, r1, r0, r1
00135c2a  lsrs       r0, r0, #0x1f
00135c2c  adds       r6, #4
00135c2e  orr.w      r0, r0, r1, lsl #1
00135c32  movw       r1, #0x58cc
00135c36  movt       r1, #0
00135c3a  sub.w      r2, lr, r0
00135c3e  add        r0, lr
00135c40  ldr.w      r1, [r1, sb]
00135c44  add.w      sb, sb, #0x48
00135c48  smull      r1, r2, r2, r1
00135c4c  lsrs       r1, r1, #0x1e
00135c4e  orr.w      r1, r1, r2, lsl #2
00135c52  str        r1, [r3, r4]
00135c54  adds       r1, r3, r4
00135c56  adds       r4, #8
00135c58  str        r0, [r1, #-0x4]
00135c5c  ldr        r1, [sp, #0x6c]
00135c5e  cmp        r4, #0x78
00135c60  sub.w      r1, r1, #4
00135c64  bne.w      #0x135a48
00135c68  ldr        r6, [sp, #8]
00135c6a  movw       r3, #0x58cc
00135c6e  movt       r3, #0
00135c72  adds       r0, r6, r1
00135c74  ldr        r1, [r0, #0x40]
00135c76  ldr.w      r2, [r0, #0x80]
00135c7a  str        r1, [sp, #0x70]
00135c7c  ldr.w      r1, [r0, #0xc0]
00135c80  str        r1, [sp, #0x74]
00135c82  ldr.w      r1, [r0, #0x140]
00135c86  str        r1, [sp, #0x78]
00135c88  add.w      r1, r4, r4, lsl #3
00135c8c  add        r1, r3
00135c8e  ldr        r3, [r1, #0x30]
00135c90  ldr        r4, [r1, #0x34]
00135c92  ldr.w      ip, [r1, #0x2c]
00135c96  smull      r5, r2, r3, r2
00135c9a  ldr.w      r3, [r0, #0x180]
00135c9e  smlal      r5, r2, r4, r3
00135ca2  ldr.w      r3, [r0, #0x280]
00135ca6  ldr        r4, [r1, #0x38]
00135ca8  smlal      r5, r2, r4, r3
00135cac  ldr.w      r3, [r0, #0x380]
00135cb0  ldr        r4, [r1, #0x3c]
00135cb2  smlal      r5, r2, r4, r3
00135cb6  adds       r4, r6, r7
00135cb8  ldr        r6, [r1, #0x20]
00135cba  ldr.w      r3, [r4, #0x380]
00135cbe  ldr.w      r8, [r4, #0x280]
00135cc2  ldr.w      sl, [r4, #0xc0]
00135cc6  ldr.w      fp, [r4, #0x140]
00135cca  smull      r7, r3, r6, r3
00135cce  ldr        r6, [r1, #0x24]
00135cd0  smlal      r7, r3, r6, r8
00135cd4  ldr.w      r8, [r4, #0x180]
00135cd8  ldr        r6, [r1, #0x28]
00135cda  smlal      r7, r3, r6, r8
00135cde  ldr.w      r6, [r4, #0x80]
00135ce2  ldr.w      r8, [r4, #0x40]
00135ce6  smlal      r7, r3, ip, r6
00135cea  subs       r7, r7, r5
00135cec  sbc.w      r2, r3, r2
00135cf0  lsrs       r3, r7, #0x1f
00135cf2  orr.w      lr, r3, r2, lsl #1
00135cf6  movw       r2, #0x58cc
00135cfa  ldr.w      r3, [r4, #0x3c0]
00135cfe  movt       r2, #0
00135d02  add.w      r7, r2, sb
00135d06  ldr        r2, [sp, #0x70]
00135d08  ldr        r7, [r7, #-0x44]
00135d0c  smull      r5, r7, r7, r3
00135d10  ldr.w      r3, [r4, #0x340]
00135d14  subs       r3, r3, r2
00135d16  ldrd       r6, r2, [r1, #4]
00135d1a  ldrd       sb, ip, [r1, #0xc]
00135d1e  smlal      r5, r7, r3, r6
00135d22  ldr.w      r3, [r4, #0x2c0]
00135d26  ldr        r6, [sp, #0x74]
00135d28  add        r3, r6
00135d2a  smlal      r5, r7, r3, r2
00135d2e  ldr.w      r2, [r4, #0x240]
00135d32  ldr        r3, [sp, #0x78]
00135d34  subs       r2, r2, r3
00135d36  ldr.w      r3, [r0, #0x1c0]
00135d3a  smlal      r5, r7, r2, sb
00135d3e  ldr.w      r2, [r4, #0x1c0]
00135d42  add        r2, r3
00135d44  ldr        r3, [r1, #0x14]
00135d46  smlal      r5, r7, r2, ip
00135d4a  ldr.w      r2, [r0, #0x240]
00135d4e  sub.w      r2, fp, r2
00135d52  smlal      r5, r7, r2, r3
00135d56  ldr.w      r2, [r0, #0x2c0]
00135d5a  ldr.w      r0, [r0, #0x340]
00135d5e  ldr        r3, [r1, #0x18]
00135d60  ldr        r1, [r1, #0x1c]
00135d62  add        r2, sl
00135d64  sub.w      r0, r8, r0
00135d68  smlal      r5, r7, r2, r3
00135d6c  smlal      r5, r7, r0, r1
00135d70  lsrs       r0, r5, #0x1f
00135d72  ldr        r5, [sp]
00135d74  orr.w      r0, r0, r7, lsl #1
00135d78  ldrd       r2, r3, [r5, #0x38]
00135d7c  sub.w      r1, lr, r0
00135d80  add        r0, lr
00135d82  subs       r3, r3, r2
00135d84  adds       r6, r0, r2
00135d86  subs       r0, r0, r2
00135d88  adds       r7, r1, r3
00135d8a  subs       r1, r1, r3
00135d8c  strd       r7, r6, [r5, #0x78]
00135d90  strd       r0, r1, [r5, #0x38]
00135d94  add        sp, #0x7c
00135d96  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00135d9a  movs       r0, r0
00135d9c  push       {r4, r5, r7, lr}
00135d9e  ldr.w      ip, [r0, #0x800]
00135da2  cmp.w      ip, #1
00135da6  blt        #0x135ddc
00135da8  ldr.w      r3, [r0, #0x804]
00135dac  movs       r1, #0
00135dae  movs       r2, #0
00135db0  mov.w      lr, #0
00135db4  ldr        r4, [r3]
00135db6  adds       r1, #1
00135db8  str.w      r4, [r0, #0x818]
00135dbc  cmp        lr, r4
00135dbe  ldr        r5, [r3, #4]
00135dc0  add.w      r3, r3, #8
00135dc4  str.w      r5, [r0, #0x81c]
00135dc8  it         lt
00135dca  movlt      lr, r4
00135dcc  cmp        r2, r5
00135dce  it         lt
00135dd0  movlt      r2, r5
00135dd2  cmp        r1, ip
00135dd4  blt        #0x135db4
00135dd6  str.w      r3, [r0, #0x804]
00135dda  b          #0x135de2
00135ddc  mov.w      lr, #0
00135de0  movs       r2, #0
00135de2  cmp        lr, r2
00135de4  it         lt
00135de6  movlt      lr, r2
00135de8  str.w      lr, [r0, #0x808]
00135dec  pop        {r4, r5, r7, pc}
00135dee  push.w     {r4, r5, r6, r7, r8, lr}
00135df2  ldr.w      r3, [r0, #0x800]
00135df6  ldr.w      lr, [r0, #0x80c]
00135dfa  ldr.w      ip, [r0, #0x810]
00135dfe  cmp        r3, #1
00135e00  blt        #0x135e70
00135e02  movw       r1, #0x7ed8
00135e06  movw       r8, #0x6f48
00135e0a  movs       r5, #0
00135e0c  movt       r1, #0
00135e10  movt       r8, #0
00135e14  ldr.w      r2, [r1, lr, lsl #2]
00135e18  ldr.w      r1, [r1, ip, lsl #2]
00135e1c  add.w      r4, r1, r2, lsl #16
00135e20  ldr.w      r1, [r0, #0x804]
00135e24  movs       r2, #0
00135e26  nop        
00135e28  ldr        r6, [r1]
00135e2a  adds       r5, #1
00135e2c  str.w      r6, [r0, #0x818]
00135e30  cmp        r6, #0xf
00135e32  ldr        r7, [r1, #4]
00135e34  add.w      r1, r1, #8
00135e38  str.w      r7, [r0, #0x81c]
00135e3c  ittt       ge
00135e3e  movge      r6, #0xf
00135e40  strge.w    r6, [r0, #0x818]
00135e44  addge      r2, r4
00135e46  cmp        r7, #0xf
00135e48  lsl.w      r6, r6, #4
00135e4c  str.w      r6, [r0, #0x818]
00135e50  ittt       ge
00135e52  movge      r7, #0xf
00135e54  strge.w    r7, [r0, #0x81c]
00135e58  addge      r2, r4
00135e5a  add        r6, r7
00135e5c  cmp        r5, r3
00135e5e  str.w      r6, [r0, #0x818]
00135e62  ldr.w      r6, [r8, r6, lsl #2]
00135e66  add        r2, r6
00135e68  blt        #0x135e28
00135e6a  str.w      r1, [r0, #0x804]
00135e6e  b          #0x135e72
00135e70  movs       r2, #0
00135e72  uxth       r1, r2
00135e74  cmp.w      r1, r2, asr #16
00135e78  itte       lt
00135e7a  strlt.w    ip, [r0, #0x80c]
00135e7e  movlt      lr, ip
00135e80  asrge      r1, r2, #0x10
00135e82  str.w      lr, [r0, #0x7fc]
00135e86  ldr.w      r2, [r0, #0x7ec]
00135e8a  add        r1, r2
00135e8c  str.w      r1, [r0, #0x7ec]
00135e90  pop.w      {r4, r5, r6, r7, r8, pc}
00135e94  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00135e98  sub        sp, #0xc
00135e9a  mov        r4, r0
00135e9c  ldr.w      r0, [r0, #0x7f8]
00135ea0  str.w      r0, [r4, #0x804]
00135ea4  mov        r0, r4
00135ea6  bl         #0x135d9c
00135eaa  ldr.w      r0, [r4, #0x808]
00135eae  cmp        r0, #1
00135eb0  beq        #0x135ebc
00135eb2  cbnz       r0, #0x135ef2
00135eb4  movs       r0, #0
00135eb6  str.w      r0, [r4, #0x7fc]
00135eba  b          #0x136034
00135ebc  ldr.w      r2, [r4, #0x800]
00135ec0  ldr.w      r1, [r4, #0x7f8]
00135ec4  cmp        r2, #1
00135ec6  str.w      r1, [r4, #0x804]
00135eca  blt.w      #0x135fe4
00135ece  movw       r0, #0x490c
00135ed2  movt       r0, #0x30
00135ed6  ldr        r3, [r0, #4]
00135ed8  movs       r0, #0
00135eda  nop        
00135edc  ldrd       r7, r6, [r1], #8
00135ee0  subs       r2, #1
00135ee2  str.w      r1, [r4, #0x804]
00135ee6  add.w      r7, r6, r7, lsl #1
00135eea  ldrsb      r7, [r3, r7]
00135eec  add        r0, r7
00135eee  bne        #0x135edc
00135ef0  b          #0x135fe6
00135ef2  cmp        r0, #3
00135ef4  bgt        #0x135f66
00135ef6  movw       r1, #0x6df0
00135efa  movw       r7, #0x6ee4
00135efe  ldr.w      lr, [r4, #0x7f8]
00135f02  ldr.w      r2, [r4, #0x800]
00135f06  movt       r1, #0
00135f0a  movt       r7, #0
00135f0e  add.w      r0, r1, r0, lsl #2
00135f12  movw       r1, #0x6f24
00135f16  str.w      lr, [r4, #0x804]
00135f1a  ldr        r8, [r0, #-0x4]
00135f1e  movt       r1, #0
00135f22  cmp.w      r8, #2
00135f26  str.w      r8, [r4, #0x814]
00135f2a  it         eq
00135f2c  moveq      r7, r1
00135f2e  cmp        r2, #1
00135f30  blt        #0x136012
00135f32  movw       r1, #0x7ed8
00135f36  lsl.w      ip, r2, #1
00135f3a  movs       r3, #0
00135f3c  movt       r1, #0
00135f40  ldr.w      r5, [r1, r8, lsl #2]
00135f44  mov        r1, lr
00135f46  nop        
00135f48  ldrd       r6, r0, [r1]
00135f4c  adds       r1, #8
00135f4e  subs       r2, #1
00135f50  mla        r0, r6, r5, r0
00135f54  ldr.w      r0, [r7, r0, lsl #2]
00135f58  add        r3, r0
00135f5a  bne        #0x135f48
00135f5c  add.w      r0, lr, ip, lsl #2
00135f60  str.w      r0, [r4, #0x804]
00135f64  b          #0x136014
00135f66  cmp        r0, #0xf
00135f68  bgt        #0x135ff4
00135f6a  movw       r1, #0x6df0
00135f6e  ldr.w      r2, [r4, #0x800]
00135f72  ldr.w      r3, [r4, #0x7f8]
00135f76  movt       r1, #0
00135f7a  add.w      r0, r1, r0, lsl #2
00135f7e  cmp        r2, #1
00135f80  str.w      r3, [r4, #0x804]
00135f84  ldr        r8, [r0, #-0x4]
00135f88  add.w      r1, r8, #2
00135f8c  add.w      r7, r8, #1
00135f90  str.w      r8, [r4, #0x814]
00135f94  strd       r7, r1, [sp, #4]
00135f98  blt        #0x136090
00135f9a  movw       r0, #0x7ed8
00135f9e  movs       r5, #0
00135fa0  movt       r0, #0
00135fa4  ldr.w      sb, [r0, r8, lsl #2]
00135fa8  movw       r0, #0x490c
00135fac  movt       r0, #0x30
00135fb0  ldr.w      sl, [r0, r1, lsl #2]
00135fb4  ldr.w      fp, [r0, r7, lsl #2]
00135fb8  ldr.w      lr, [r0, r8, lsl #2]
00135fbc  movs       r1, #0
00135fbe  movs       r7, #0
00135fc0  ldrd       r6, ip, [r3], #8
00135fc4  subs       r2, #1
00135fc6  str.w      r3, [r4, #0x804]
00135fca  mla        r6, r6, sb, ip
00135fce  ldrsb.w    r0, [sl, r6]
00135fd2  add        r5, r0
00135fd4  ldrsb.w    r0, [fp, r6]
00135fd8  add        r7, r0
00135fda  ldrsb.w    r0, [lr, r6]
00135fde  add        r1, r0
00135fe0  bne        #0x135fc0
00135fe2  b          #0x136096
00135fe4  movs       r0, #0
00135fe6  movs       r1, #1
00135fe8  str.w      r1, [r4, #0x7fc]
00135fec  ldr.w      r1, [r4, #0x7ec]
00135ff0  add        r0, r1
00135ff2  b          #0x136030
00135ff4  movw       r1, #0x8681
00135ff8  movt       r1, #2
00135ffc  cmp        r0, r1
00135ffe  blt        #0x13603a
00136000  mov.w      r0, #-1
00136004  str.w      r0, [r4, #0x7fc]
00136008  movw       r0, #0x86a0
0013600c  movt       r0, #1
00136010  b          #0x136030
00136012  movs       r3, #0
00136014  uxth       r1, r3
00136016  cmp.w      r1, r3, lsr #16
0013601a  itte       lo
0013601c  addlo.w    r8, r8, #1
00136020  strlo.w    r8, [r4, #0x814]
00136024  lsrhs      r1, r3, #0x10
00136026  str.w      r8, [r4, #0x7fc]
0013602a  ldr.w      r0, [r4, #0x7ec]
0013602e  add        r0, r1
00136030  str.w      r0, [r4, #0x7ec]
00136034  add        sp, #0xc
00136036  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0013603a  movw       r1, #0x7e50
0013603e  movs       r2, #0x18
00136040  subs       r0, #0xf
00136042  movt       r1, #0
00136046  str.w      r2, [r4, #0x810]
0013604a  str.w      r0, [r4, #0x808]
0013604e  nop        
00136050  ldr.w      r3, [r1, r2, lsl #2]
00136054  cmp        r3, r0
00136056  bge        #0x136062
00136058  adds       r2, #1
0013605a  cmp        r2, #0x20
0013605c  str.w      r2, [r4, #0x810]
00136060  blo        #0x136050
00136062  subs       r2, #8
00136064  cmp        r2, #0x17
00136066  str.w      r2, [r4, #0x80c]
0013606a  bgt        #0x13607e
0013606c  ldr.w      r3, [r1, r2, lsl #2]
00136070  cmp        r3, r0
00136072  bge        #0x13607e
00136074  adds       r2, #1
00136076  cmp        r2, #0x17
00136078  str.w      r2, [r4, #0x80c]
0013607c  bls        #0x13606c
0013607e  ldr.w      r0, [r4, #0x7f8]
00136082  str.w      r0, [r4, #0x804]
00136086  mov        r0, r4
00136088  add        sp, #0xc
0013608a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0013608e  b          #0x135dee
00136090  movs       r5, #0
00136092  movs       r7, #0
00136094  movs       r1, #0
00136096  ldr        r0, [sp, #4]
00136098  cmp        r1, r7
0013609a  itt        gt
0013609c  movgt      r8, r0
0013609e  movgt      r1, r7
001360a0  ldr        r0, [sp, #8]
001360a2  cmp        r1, r5
001360a4  it         gt
001360a6  movgt      r8, r0
001360a8  str.w      r8, [r4, #0x7fc]
001360ac  it         gt
001360ae  movgt      r1, r5
001360b0  ldr.w      r0, [r4, #0x7ec]
001360b4  b          #0x135ff0
001360b6  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001360ba  mov        sb, r0
001360bc  movs       r0, #0
001360be  str.w      r0, [sb, #0x7ec]
001360c2  nop        
001360c4  add.w      r1, r0, #0x240
001360c8  cmn.w      r0, #0x240
001360cc  str.w      r1, [sb, #0x7c8]
001360d0  beq        #0x1360e8
001360d2  ldr.w      r2, [sb, #0x7e0]
001360d6  add.w      r2, r2, r0, lsl #2
001360da  subs       r0, #2
001360dc  ldr.w      r3, [r2, #0x8f8]
001360e0  ldr.w      r2, [r2, #0x8fc]
001360e4  orrs       r2, r3
001360e6  beq        #0x1360c4
001360e8  ldr.w      r2, [sb, #0x4f8]
001360ec  ldr.w      r0, [sb, #0x4f4]
001360f0  mov.w      ip, #0
001360f4  movs       r3, #0
001360f6  add.w      r2, sb, r2, lsl #3
001360fa  add.w      r0, r2, r0, lsl #2
001360fe  str.w      r1, [r0, #0xf8]
00136102  str.w      ip, [sb, #0x7c0]
00136106  str.w      ip, [sb, #0x7c4]
0013610a  ldr.w      r1, [sb, #0x7c8]
0013610e  cmp        r1, #4
00136110  blt        #0x136174
00136112  ldr.w      r0, [sb, #0x7e0]
00136116  movw       lr, #0x7f60
0013611a  movw       r8, #0x7f70
0013611e  mov.w      sl, #0
00136122  movs       r3, #0
00136124  movt       lr, #0
00136128  movt       r8, #0
0013612c  add.w      r0, r0, r1, lsl #2
00136130  sub.w      r2, r0, #8
00136134  ldrd       r6, r7, [r2, #-0x8]
00136138  ldrd       r5, r4, [r2]
0013613c  orr.w      r0, r7, r6
00136140  orrs       r0, r5
00136142  orrs       r0, r4
00136144  cmp        r0, #1
00136146  bhi        #0x136174
00136148  add.w      r0, r7, r6, lsl #1
0013614c  subs       r1, #4
0013614e  subs       r2, #0x10
00136150  add.w      r0, r5, r0, lsl #1
00136154  cmp        r1, #3
00136156  str.w      r1, [sb, #0x7c8]
0013615a  add.w      r0, r4, r0, lsl #1
0013615e  ldrsb.w    r4, [lr, r0]
00136162  ldrsb.w    r0, [r8, r0]
00136166  add        sl, r4
00136168  add        r3, r0
0013616a  str.w      sl, [sb, #0x7c4]
0013616e  str.w      r3, [sb, #0x7c0]
00136172  bgt        #0x136134
00136174  str.w      r3, [sb, #0x7ec]
00136178  ldr.w      r1, [sb, #0x4f8]
0013617c  ldr.w      r0, [sb, #0x4f4]
00136180  add.w      r1, sb, r1, lsl #3
00136184  add.w      r0, r1, r0, lsl #2
00136188  str.w      ip, [r0, #0x168]
0013618c  ldr.w      r1, [sb, #0x7c0]
00136190  ldr.w      r0, [sb, #0x7c4]
00136194  cmp        r1, r0
00136196  ble        #0x1361b2
00136198  str.w      r0, [sb, #0x7ec]
0013619c  ldr.w      r1, [sb, #0x4f8]
001361a0  ldr.w      r0, [sb, #0x4f4]
001361a4  add.w      r1, sb, r1, lsl #3
001361a8  add.w      r0, r1, r0, lsl #2
001361ac  movs       r1, #1
001361ae  str.w      r1, [r0, #0x168]
001361b2  ldr.w      r1, [sb, #0x4f8]
001361b6  ldr.w      r0, [sb, #0x4f4]
001361ba  add.w      r1, sb, r1, lsl #3
001361be  add.w      r0, r1, r0, lsl #2
001361c2  ldr.w      r1, [sb, #0x7c8]
001361c6  str.w      r1, [r0, #0xe8]
001361ca  ldr.w      r0, [sb, #0x7c8]
001361ce  cmp        r0, #0
001361d0  beq.w      #0x136316
001361d4  ldr.w      r2, [sb, #0x4f8]
001361d8  ldr.w      r1, [sb, #0x4f4]
001361dc  add.w      r3, sb, #0x4c
001361e0  add.w      r2, sb, r2, lsl #3
001361e4  add.w      r1, r2, r1, lsl #2
001361e8  add.w      r2, sb, #0x580
001361ec  add        r0, r2
001361ee  ldrsb      r0, [r0, #-0x2]
001361f2  str.w      r0, [r1, #0x148]
001361f6  str.w      r0, [sb, #0x7c0]
001361fa  ldr.w      r1, [sb, #0x4f8]
001361fe  ldr.w      r0, [sb, #0x4f4]
00136202  add.w      r1, sb, r1, lsl #3
00136206  add.w      r0, r1, r0, lsl #2
0013620a  ldr.w      r1, [sb, #0x7c8]
0013620e  add        r1, r2
00136210  ldrsb      r1, [r1, #-0x1]
00136214  str.w      r1, [r0, #0x158]
00136218  str.w      r1, [sb, #0x7c4]
0013621c  ldr.w      r2, [sb, #0x7c0]
00136220  ldr.w      r0, [sb, #0x7c8]
00136224  add        r1, r2
00136226  add.w      r2, r3, r2, lsl #2
0013622a  add.w      r1, r3, r1, lsl #2
0013622e  ldr        r1, [r1, #8]
00136230  str.w      r1, [sb, #0x7c4]
00136234  subs       r3, r0, r1
00136236  ldr        r2, [r2, #4]
00136238  asrs       r7, r3, #1
0013623a  cmp        r3, #2
0013623c  str.w      r7, [sb, #0x800]
00136240  str.w      r2, [sb, #0x7c0]
00136244  blt        #0x136284
00136246  ldr.w      r0, [sb, #0x7e0]
0013624a  add.w      r0, r0, r1, lsl #2
0013624e  str.w      r0, [sb, #0x7f8]
00136252  mov        r0, sb
00136254  bl         #0x135e94
00136258  ldr.w      r1, [sb, #0x4f8]
0013625c  ldr.w      r0, [sb, #0x4f4]
00136260  add.w      r1, r1, r1, lsl #1
00136264  add.w      r0, r0, r0, lsl #1
00136268  add.w      r1, sb, r1, lsl #3
0013626c  add.w      r0, r1, r0, lsl #2
00136270  ldr.w      r1, [sb, #0x7fc]
00136274  str.w      r1, [r0, #0x120]
00136278  ldr.w      r2, [sb, #0x7c0]
0013627c  ldr.w      r1, [sb, #0x7c4]
00136280  ldr.w      r0, [sb, #0x7c8]
00136284  cmp        r1, r0
00136286  it         ge
00136288  movge      r1, r0
0013628a  cmp        r2, r0
0013628c  it         lt
0013628e  movlt      r0, r2
00136290  asrs       r2, r0, #1
00136292  str.w      r0, [sb, #0x7c0]
00136296  str.w      r1, [sb, #0x7c4]
0013629a  cmp        r0, #1
0013629c  str.w      r2, [sb, #0x800]
001362a0  blt        #0x1362d8
001362a2  ldr.w      r0, [sb, #0x7e0]
001362a6  str.w      r0, [sb, #0x7f8]
001362aa  mov        r0, sb
001362ac  bl         #0x135e94
001362b0  ldr.w      r1, [sb, #0x4f8]
001362b4  ldr.w      r0, [sb, #0x4f4]
001362b8  add.w      r1, r1, r1, lsl #1
001362bc  add.w      r0, r0, r0, lsl #1
001362c0  add.w      r1, sb, r1, lsl #3
001362c4  add.w      r0, r1, r0, lsl #2
001362c8  ldr.w      r1, [sb, #0x7fc]
001362cc  str.w      r1, [r0, #0x118]
001362d0  ldr.w      r0, [sb, #0x7c0]
001362d4  ldr.w      r1, [sb, #0x7c4]
001362d8  subs       r1, r1, r0
001362da  asrs       r2, r1, #1
001362dc  cmp        r1, #2
001362de  str.w      r2, [sb, #0x800]
001362e2  blt        #0x136316
001362e4  ldr.w      r1, [sb, #0x7e0]
001362e8  add.w      r0, r1, r0, lsl #2
001362ec  str.w      r0, [sb, #0x7f8]
001362f0  mov        r0, sb
001362f2  bl         #0x135e94
001362f6  ldr.w      r1, [sb, #0x4f8]
001362fa  ldr.w      r0, [sb, #0x4f4]
001362fe  add.w      r1, r1, r1, lsl #1
00136302  add.w      r0, r0, r0, lsl #1
00136306  add.w      r1, sb, r1, lsl #3
0013630a  add.w      r0, r1, r0, lsl #2
0013630e  ldr.w      r1, [sb, #0x7fc]
00136312  str.w      r1, [r0, #0x11c]
00136316  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0013631a  push       {r4, lr}
0013631c  mov        r4, r0
0013631e  ldr.w      r0, [r0, #0x4f4]
00136322  movw       r3, #0x6d60
00136326  ldr.w      r1, [r4, #0x4f8]
0013632a  movt       r3, #0
0013632e  add.w      r1, r4, r1, lsl #3
00136332  add.w      r0, r1, r0, lsl #2
00136336  mvn        r1, #0x18
0013633a  ldr.w      r0, [r0, #0x108]
0013633e  rsbs.w     r0, r0, #0xd2
00136342  add.w      r1, r1, r0, asr #2
00136346  mov        r2, r0
00136348  str.w      r1, [r4, #0x7cc]
0013634c  it         mi
0013634e  rsbmi      r2, r0, #0
00136350  cmp        r1, #0
00136352  and        r2, r2, #3
00136356  ldr.w      r2, [r3, r2, lsl #2]
0013635a  str.w      r2, [r4, #0x7d0]
0013635e  ldr.w      r3, [r4, #0x7f0]
00136362  blt        #0x13636a
00136364  mul        r0, r2, r3
00136368  b          #0x136378
0013636a  asrs       r0, r0, #2
0013636c  smmul      r1, r2, r3
00136370  rsb.w      r0, r0, #0x19
00136374  asr.w      r0, r1, r0
00136378  movw       r1, #0x8681
0013637c  movt       r1, #2
00136380  cmp        r0, r1
00136382  blt        #0x136392
00136384  movw       r0, #0x86a0
00136388  movt       r0, #1
0013638c  str.w      r0, [r4, #0x7ec]
00136390  pop        {r4, pc}
00136392  mov        r0, r4
00136394  bl         #0x1368a2
00136398  mov        r0, r4
0013639a  pop.w      {r4, lr}
0013639e  b          #0x1360b6
001363a0  push.w     {r4, r5, r6, r7, r8, lr}
001363a4  mov        r4, r0
001363a6  ldr.w      r0, [r0, #0x4f4]
001363aa  ldr.w      r1, [r4, #0x4f8]
001363ae  add.w      r1, r4, r1, lsl #3
001363b2  add.w      r1, r1, r0, lsl #2
001363b6  add.w      r0, r4, r0, lsl #2
001363ba  ldr.w      r8, [r0, #0xa8]
001363be  mov        r0, r4
001363c0  str.w      r8, [r1, #0x108]
001363c4  bl         #0x13631a
001363c8  ldr.w      r0, [r4, #0xb0]
001363cc  mov        r6, r8
001363ce  cmp        r0, #1
001363d0  beq        #0x136442
001363d2  movs       r5, #0
001363d4  mov        r6, r8
001363d6  movs       r7, #0
001363d8  cbz        r7, #0x1363e0
001363da  asrs       r0, r0, #1
001363dc  str.w      r0, [r4, #0xb0]
001363e0  ldr.w      r1, [r4, #0x4f4]
001363e4  ldr.w      r3, [r4, #0x7ec]
001363e8  add.w      r2, r4, r1, lsl #2
001363ec  ldr.w      r2, [r2, #0x7d4]
001363f0  cmp        r3, r2
001363f2  ble        #0x13640c
001363f4  cbnz       r7, #0x136402
001363f6  cmp        r5, #2
001363f8  ittt       eq
001363fa  asreq      r0, r0, #1
001363fc  streq.w    r0, [r4, #0xb0]
00136400  moveq      r7, #1
00136402  add        r6, r0
00136404  cmp        r6, #0xff
00136406  bgt        #0x136442
00136408  movs       r5, #1
0013640a  b          #0x136424
0013640c  bge        #0x136442
0013640e  cbnz       r7, #0x13641c
00136410  cmp        r5, #1
00136412  ittt       eq
00136414  asreq      r0, r0, #1
00136416  streq.w    r0, [r4, #0xb0]
0013641a  moveq      r7, #1
0013641c  subs       r6, r6, r0
0013641e  cmp        r6, #0
00136420  blt        #0x136442
00136422  movs       r5, #2
00136424  ldr.w      r0, [r4, #0x4f8]
00136428  add.w      r0, r4, r0, lsl #3
0013642c  add.w      r0, r0, r1, lsl #2
00136430  str.w      r6, [r0, #0x108]
00136434  mov        r0, r4
00136436  bl         #0x13631a
0013643a  ldr.w      r0, [r4, #0xb0]
0013643e  cmp        r0, #1
00136440  bne        #0x1363d8
00136442  sub.w      r0, r8, r6
00136446  movs       r1, #4
00136448  cmp        r0, #4
0013644a  it         lo
0013644c  movlo      r1, #2
0013644e  str.w      r1, [r4, #0xb0]
00136452  pop.w      {r4, r5, r6, r7, r8, pc}
00136456  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0013645a  sub        sp, #0x24
0013645c  movs       r5, #0
0013645e  mov        r4, r0
00136460  str.w      r5, [r0, #0x7d4]
00136464  str.w      r5, [r0, #0x7d8]
00136468  bl         #0x13693c
0013646c  str.w      r5, [r4, #0x4f8]
00136470  ldr.w      r0, [r4, #0x500]
00136474  cmp        r0, #1
00136476  blt.w      #0x13682c
0013647a  movw       r0, #0x5624
0013647e  add.w      sl, sp, #0x14
00136482  add.w      sb, r4, r0
00136486  movw       r0, #0x1724
0013648a  adds       r5, r4, r0
0013648c  movw       r0, #0x3b24
00136490  add        r0, r4
00136492  str        r0, [sp, #0x10]
00136494  movw       r0, #0x3224
00136498  add        r0, r4
0013649a  str        r0, [sp, #0xc]
0013649c  movw       r0, #0x4d24
001364a0  add        r0, r4
001364a2  str        r0, [sp, #8]
001364a4  movw       r0, #0x4424
001364a8  add        r0, r4
001364aa  str        r0, [sp, #4]
001364ac  movs       r0, #0
001364ae  str.w      sb, [sp]
001364b2  nop        
001364b4  cmp        r0, #0
001364b6  ldr.w      fp, [sp, #8]
001364ba  ldr        r0, [sp, #0x10]
001364bc  it         eq
001364be  moveq      fp, r0
001364c0  ldr        r7, [sp, #4]
001364c2  ldr        r0, [sp, #0xc]
001364c4  str.w      fp, [sp, #0x18]
001364c8  it         eq
001364ca  moveq      r7, r0
001364cc  mov        r0, r4
001364ce  str        r7, [sp, #0x14]
001364d0  bl         #0x136838
001364d4  ldr        r0, [r4, #0x48]
001364d6  cmp        r0, #2
001364d8  bne        #0x136514
001364da  movs       r6, #0
001364dc  ldr.w      sb, [r7, r6, lsl #2]
001364e0  ldr.w      r8, [fp, r6, lsl #2]
001364e4  movw       r1, #0x799a
001364e8  movt       r1, #0x5a82
001364ec  add.w      r0, r8, sb
001364f0  bl         #0x13509e
001364f4  movw       r1, #0x799a
001364f8  str.w      r0, [r7, r6, lsl #2]
001364fc  sub.w      r0, sb, r8
00136500  movt       r1, #0x5a82
00136504  bl         #0x13509e
00136508  str.w      r0, [fp, r6, lsl #2]
0013650c  adds       r6, #1
0013650e  cmp.w      r6, #0x240
00136512  bne        #0x1364dc
00136514  movs       r0, #0
00136516  str.w      r0, [r4, #0x4f4]
0013651a  ldr.w      r1, [r4, #0x504]
0013651e  ldr.w      r0, [r4, #0x4f8]
00136522  cmp        r1, #1
00136524  blt.w      #0x13681c
00136528  ldr.w      sb, [sp]
0013652c  mov.w      fp, #0
00136530  movs       r1, #0
00136532  movw       r8, #0x5624
00136536  nop        
00136538  add.w      r0, r4, r0, lsl #3
0013653c  ldr        r3, [sp, #0x10]
0013653e  movs       r6, #0
00136540  movs       r7, #0
00136542  add.w      r0, r0, r1, lsl #2
00136546  str.w      fp, [r0, #0xd8]
0013654a  ldr.w      r1, [r4, #0x4f8]
0013654e  ldr.w      r0, [r4, #0x4f4]
00136552  add.w      r1, r4, r1, lsl #3
00136556  add.w      r0, r1, r0, lsl #2
0013655a  str.w      fp, [r0, #0xe8]
0013655e  ldr.w      r1, [r4, #0x4f8]
00136562  ldr.w      r0, [r4, #0x4f4]
00136566  add.w      r1, r4, r1, lsl #3
0013656a  add.w      r0, r1, r0, lsl #2
0013656e  str.w      fp, [r0, #0xf8]
00136572  add.w      r0, r4, #0x118
00136576  ldr.w      r2, [r4, #0x4f8]
0013657a  ldr.w      r1, [r4, #0x4f4]
0013657e  add.w      r2, r2, r2, lsl #1
00136582  add.w      r1, r1, r1, lsl #1
00136586  add.w      r2, r0, r2, lsl #3
0013658a  str.w      fp, [r2, r1, lsl #2]
0013658e  ldr.w      r2, [r4, #0x4f8]
00136592  ldr.w      r1, [r4, #0x4f4]
00136596  add.w      r2, r2, r2, lsl #1
0013659a  add.w      r1, r1, r1, lsl #1
0013659e  add.w      r2, r0, r2, lsl #3
001365a2  add.w      r1, r2, r1, lsl #2
001365a6  str.w      fp, [r1, #4]
001365aa  ldr.w      r2, [r4, #0x4f8]
001365ae  ldr.w      r1, [r4, #0x4f4]
001365b2  add.w      r2, r2, r2, lsl #1
001365b6  add.w      r1, r1, r1, lsl #1
001365ba  add.w      r0, r0, r2, lsl #3
001365be  ldr        r2, [sp, #8]
001365c0  add.w      r0, r0, r1, lsl #2
001365c4  str.w      fp, [r0, #8]
001365c8  ldr.w      r1, [r4, #0x4f8]
001365cc  ldr.w      r0, [r4, #0x4f4]
001365d0  add.w      r1, r4, r1, lsl #3
001365d4  add.w      r0, r1, r0, lsl #2
001365d8  str.w      fp, [r0, #0x148]
001365dc  ldr.w      r1, [r4, #0x4f8]
001365e0  ldr.w      r0, [r4, #0x4f4]
001365e4  add.w      r1, r4, r1, lsl #3
001365e8  add.w      r0, r1, r0, lsl #2
001365ec  str.w      fp, [r0, #0x158]
001365f0  ldr.w      r1, [r4, #0x4f8]
001365f4  ldr.w      r0, [r4, #0x4f4]
001365f8  add.w      r1, r4, r1, lsl #3
001365fc  add.w      r0, r1, r0, lsl #2
00136600  str.w      fp, [r0, #0x168]
00136604  ldr.w      r1, [r4, #0x4f8]
00136608  ldr.w      r0, [r4, #0x4f4]
0013660c  add.w      r1, r4, r1, lsl #3
00136610  add.w      r0, r1, r0, lsl #2
00136614  str.w      fp, [r0, #0x178]
00136618  ldr.w      r1, [r4, #0x4f8]
0013661c  ldr.w      r0, [r4, #0x4f4]
00136620  add.w      r1, r4, r1, lsl #3
00136624  add.w      r0, r1, r0, lsl #2
00136628  movs       r1, #0xd2
0013662a  str.w      r1, [r0, #0x108]
0013662e  str.w      r5, [r4, #0x7dc]
00136632  ldr.w      r1, [r4, #0x4f8]
00136636  ldr.w      r0, [r4, #0x4f4]
0013663a  cmp        r1, #0
0013663c  it         eq
0013663e  moveq      r2, r3
00136640  str        r2, [sp, #0x20]
00136642  ldr        r3, [sp, #0xc]
00136644  ldr        r2, [sp, #4]
00136646  it         eq
00136648  moveq      r2, r3
0013664a  str        r2, [sp, #0x1c]
0013664c  str.w      fp, [r4, #0x7f0]
00136650  add        r2, sp, #0x1c
00136652  ldr.w      r3, [r2, r0, lsl #2]
00136656  nop        
00136658  ldr.w      r2, [r3, r7, lsl #2]
0013665c  cmp        r2, #0
0013665e  bpl        #0x136662
00136660  rsbs       r2, r2, #0
00136662  str.w      r2, [r5, r7, lsl #2]
00136666  cmp        r2, r6
00136668  add.w      r7, r7, #1
0013666c  itt        gt
0013666e  strgt.w    r2, [r4, #0x7f0]
00136672  movgt      r6, r2
00136674  cmp.w      r7, #0x240
00136678  bne        #0x136658
0013667a  movs       r2, #0
0013667c  cmp        r6, #0
0013667e  add.w      r1, r1, r1, lsl #3
00136682  it         gt
00136684  movgt      r2, #1
00136686  str.w      r2, [r4, #0x7f4]
0013668a  cmp        r6, #0
0013668c  movw       r2, #0x197c
00136690  mla        r2, r0, r2, r4
00136694  add.w      r2, r2, r1, lsl #8
00136698  add        r2, r8
0013669a  str.w      r2, [r4, #0x7e0]
0013669e  ble        #0x136734
001366a0  mov        r0, r4
001366a2  bl         #0x1363a0
001366a6  ldr.w      r0, [r4, #0x7ec]
001366aa  str.w      r0, [r4, #0x7e8]
001366ae  ldr.w      r1, [r4, #0x4f8]
001366b2  ldr.w      r0, [r4, #0x4f4]
001366b6  add.w      r1, r4, r1, lsl #3
001366ba  add.w      r2, r4, r0, lsl #2
001366be  add.w      r0, r1, r0, lsl #2
001366c2  ldr.w      r0, [r0, #0x108]
001366c6  str.w      r0, [r2, #0xa8]
001366ca  ldr.w      r0, [r4, #0x4f4]
001366ce  ldr.w      r1, [r4, #0x4f8]
001366d2  add.w      r2, r4, r0, lsl #2
001366d6  ldr.w      r3, [r2, #0x7d4]
001366da  add.w      r2, r4, r1, lsl #3
001366de  add.w      r2, r2, r0, lsl #2
001366e2  ldr.w      r7, [r2, #0x178]
001366e6  subs       r3, r3, r7
001366e8  cmp        r3, #0
001366ea  str.w      r3, [r4, #0x7e4]
001366ee  blt        #0x13676e
001366f0  ldr.w      r0, [r4, #0x7e8]
001366f4  cmp        r0, r3
001366f6  ble        #0x13674e
001366f8  ldr.w      r0, [r2, #0x108]
001366fc  adds       r0, #1
001366fe  str.w      r0, [r2, #0x108]
00136702  b          #0x13671e
00136704  ldr.w      r1, [r4, #0x4f8]
00136708  ldr.w      r0, [r4, #0x4f4]
0013670c  add.w      r1, r4, r1, lsl #3
00136710  add.w      r0, r1, r0, lsl #2
00136714  ldr.w      r1, [r0, #0x108]
00136718  adds       r1, #1
0013671a  str.w      r1, [r0, #0x108]
0013671e  mov        r0, r4
00136720  bl         #0x13631a
00136724  ldr.w      r1, [r4, #0x7e4]
00136728  ldr.w      r0, [r4, #0x7ec]
0013672c  cmp        r0, r1
0013672e  bgt        #0x136704
00136730  b          #0x136752
00136732  nop        
00136734  lsls       r1, r1, #6
00136736  movw       r2, #0x65f
0013673a  mla        r0, r0, r2, r1
0013673e  mov.w      r1, #0x900
00136742  add.w      r0, r4, r0, lsl #2
00136746  add        r0, r8
00136748  bl         #0x1369fa
0013674c  b          #0x136784
0013674e  str.w      r0, [r4, #0x7ec]
00136752  ldr.w      r2, [r4, #0x4f8]
00136756  ldr.w      r1, [r4, #0x4f4]
0013675a  add.w      r2, r4, r2, lsl #3
0013675e  add.w      r1, r2, r1, lsl #2
00136762  str.w      r0, [r1, #0xd8]
00136766  ldr.w      r0, [r4, #0x4f4]
0013676a  ldr.w      r1, [r4, #0x4f8]
0013676e  add.w      r1, r4, r1, lsl #3
00136772  add.w      r0, r1, r0, lsl #2
00136776  ldr.w      r1, [r0, #0xd8]
0013677a  ldr.w      r2, [r0, #0x178]
0013677e  add        r1, r2
00136780  str.w      r1, [r0, #0xd8]
00136784  ldr.w      r0, [r4, #0x504]
00136788  ldr.w      r1, [r4, #0x508]
0013678c  cmp        r0, #2
0013678e  bne        #0x13679c
00136790  ldr.w      r2, [r4, #0x4f8]
00136794  ldr.w      r0, [r4, #0x4f4]
00136798  asrs       r1, r1, #1
0013679a  b          #0x1367a4
0013679c  ldr.w      r2, [r4, #0x4f8]
001367a0  ldr.w      r0, [r4, #0x4f4]
001367a4  add.w      r3, r4, r2, lsl #3
001367a8  add.w      r3, r3, r0, lsl #2
001367ac  adds       r3, #0xd8
001367ae  movw       r7, #0x197c
001367b2  add.w      r2, r2, r2, lsl #3
001367b6  ldr        r3, [r3]
001367b8  mla        r7, r0, r7, r4
001367bc  lsls       r6, r2, #6
001367be  add.w      r7, r7, r6, lsl #2
001367c2  subs       r1, r1, r3
001367c4  add        r7, r8
001367c6  str.w      r7, [r4, #0x7e0]
001367ca  ldr.w      r3, [r4, #0x4e8]
001367ce  add        r1, r3
001367d0  str.w      r1, [r4, #0x4e8]
001367d4  movw       r1, #0x65f
001367d8  muls       r1, r0, r1
001367da  add.w      r1, r1, r2, lsl #6
001367de  movs       r2, #0
001367e0  add.w      r1, sb, r1, lsl #2
001367e4  ldr.w      r3, [sl, r0, lsl #2]
001367e8  ldr.w      r3, [r3, r2, lsl #2]
001367ec  cmp.w      r3, #-1
001367f0  bgt        #0x136800
001367f2  ldr.w      r0, [r1, r2, lsl #2]
001367f6  rsbs       r0, r0, #0
001367f8  str.w      r0, [r1, r2, lsl #2]
001367fc  ldr.w      r0, [r4, #0x4f4]
00136800  adds       r2, #1
00136802  cmp.w      r2, #0x240
00136806  bne        #0x1367e4
00136808  adds       r1, r0, #1
0013680a  str.w      r1, [r4, #0x4f4]
0013680e  ldr.w      r2, [r4, #0x504]
00136812  ldr.w      r0, [r4, #0x4f8]
00136816  cmp        r1, r2
00136818  blt.w      #0x136538
0013681c  adds       r0, #1
0013681e  str.w      r0, [r4, #0x4f8]
00136822  ldr.w      r1, [r4, #0x500]
00136826  cmp        r0, r1
00136828  blt.w      #0x1364b4
0013682c  mov        r0, r4
0013682e  add        sp, #0x24
00136830  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00136834  b.w        #0x136962
00136838  push       {r4, r5, r7, lr}
0013683a  movw       r5, #0xcccd
0013683e  mov        r4, r0
00136840  ldr.w      r0, [r0, #0x51c]
00136844  movt       r5, #0xccc
00136848  add.w      r1, r5, #0x66666666
0013684c  bl         #0x13509e
00136850  ldr.w      r2, [r4, #0x4e8]
00136854  mov        r1, r0
00136856  ldr.w      r0, [r4, #0x508]
0013685a  cmp        r2, r1
0013685c  str.w      r0, [r4, #0x820]
00136860  ble        #0x136868
00136862  subs       r0, r0, r1
00136864  add        r0, r2
00136866  b          #0x136874
00136868  mov        r1, r5
0013686a  bl         #0x13509e
0013686e  ldr.w      r1, [r4, #0x820]
00136872  subs       r0, r1, r0
00136874  str.w      r0, [r4, #0x820]
00136878  ldr.w      r1, [r4, #0x504]
0013687c  cmp        r1, #2
0013687e  bne        #0x136892
00136880  asrs       r2, r0, #1
00136882  movw       r1, #0xfff
00136886  cmp        r2, r1
00136888  it         lt
0013688a  asrlt      r1, r0, #1
0013688c  str.w      r1, [r4, #0x7d8]
00136890  b          #0x13689c
00136892  movw       r1, #0xfff
00136896  cmp        r0, r1
00136898  it         lt
0013689a  movlt      r1, r0
0013689c  str.w      r1, [r4, #0x7d4]
001368a0  pop        {r4, r5, r7, pc}
001368a2  push       {r4, r5, r7, lr}
001368a4  movw       lr, #0x5d60
001368a8  movs       r1, #0
001368aa  movw       r3, #0x657
001368ae  movw       ip, #0xffb
001368b2  movt       lr, #0
001368b6  nop        
001368b8  ldr.w      r2, [r0, #0x7cc]
001368bc  cbz        r2, #0x1368d4
001368be  ldr.w      r5, [r0, #0x7dc]
001368c2  ldr.w      r4, [r0, #0x7d0]
001368c6  cmp        r2, #1
001368c8  ldr.w      r5, [r5, r1, lsl #2]
001368cc  blt        #0x1368e8
001368ce  mul        r2, r4, r5
001368d2  b          #0x1368f2
001368d4  ldr.w      r4, [r0, #0x7dc]
001368d8  ldr.w      r2, [r0, #0x7d0]
001368dc  ldr.w      r4, [r4, r1, lsl #2]
001368e0  smmul      r2, r2, r4
001368e4  b          #0x1368f2
001368e6  nop        
001368e8  smmul      r4, r4, r5
001368ec  rsbs       r2, r2, #0
001368ee  asr.w      r2, r4, r2
001368f2  cmp.w      r2, #0x1000
001368f6  blt        #0x13690c
001368f8  movs       r4, #3
001368fa  movs       r5, #4
001368fc  cmp.w      r2, #0x10000
00136900  it         ge
00136902  movge      r4, #6
00136904  it         ge
00136906  movge      r5, #8
00136908  lsrs       r2, r5
0013690a  b          #0x13690e
0013690c  movs       r4, #0
0013690e  ldrb.w     r5, [lr, r2]
00136912  cmp        r2, r3
00136914  blt        #0x136922
00136916  add.w      r5, r5, #0x100
0013691a  cmp        r2, ip
0013691c  it         gt
0013691e  addgt.w    r5, r5, #0x100
00136922  lsl.w      r2, r5, r4
00136926  ldr.w      r4, [r0, #0x7e0]
0013692a  str.w      r2, [r4, r1, lsl #2]
0013692e  adds       r1, #1
00136930  cmp.w      r1, #0x240
00136934  it         eq
00136936  popeq      {r4, r5, r7, pc}
00136938  b          #0x1368b8
0013693a  movs       r0, r0
0013693c  ldr.w      r1, [r0, #0x4a8]
00136940  cmp.w      r1, #0x2d00
00136944  ittt       gt
00136946  movgt      r1, #0
00136948  strgt.w    r1, [r0, #0x51c]
0013694c  bxgt       lr
0013694e  ldr.w      r2, [r0, #0x524]
00136952  rsb.w      r1, r1, #0x2d00
00136956  cmp        r1, r2
00136958  it         gt
0013695a  movgt      r1, r2
0013695c  str.w      r1, [r0, #0x51c]
00136960  bx         lr
00136962  ldr.w      r2, [r0, #0x4e8]
00136966  ldr.w      r3, [r0, #0x51c]
0013696a  asrs       r1, r2, #0x1f
0013696c  add.w      r1, r2, r1, lsr #29
00136970  bic        r1, r1, #7
00136974  sub.w      ip, r2, r1
00136978  subs       r3, r1, r3
0013697a  str.w      ip, [r0, #0x4f0]
0013697e  str.w      r3, [r0, #0x520]
00136982  cmp        r3, #1
00136984  ittt       ge
00136986  addge.w    r1, r3, ip
0013698a  strge.w    r1, [r0, #0x4f0]
0013698e  subge      r1, r2, r1
00136990  str.w      r1, [r0, #0x4e8]
00136994  bx         lr
00136996  push       {r4, lr}
00136998  subs       r2, #0x20
0013699a  blo.w      #0x1369b4
0013699e  ldm.w      r1!, {r3, r4, ip, lr}
001369a2  stm.w      r0!, {r3, r4, ip, lr}
001369a6  ldm.w      r1!, {r3, r4, ip, lr}
001369aa  stm.w      r0!, {r3, r4, ip, lr}
001369ae  subs       r2, #0x20
001369b0  bhs.w      #0x13699e
001369b4  lsls.w     ip, r2, #0x1c
001369b8  itt        hs
001369ba  ldmhs.w    r1!, {r3, r4, ip, lr}
001369be  stmhs.w    r0!, {r3, r4, ip, lr}
001369c2  itt        mi
001369c4  ldmmi      r1!, {r3, r4}
001369c6  stmmi      r0!, {r3, r4}
001369c8  pop.w      {r4, lr}
001369cc  lsls.w     ip, r2, #0x1e
001369d0  itt        hs
001369d2  ldrhs      r3, [r1], #4
001369d6  strhs      r3, [r0], #4
001369da  it         eq
001369dc  bxeq       lr
001369de  lsls       r2, r2, #0x1f
001369e0  it         hs
001369e2  ldrhhs     r3, [r1], #2
001369e6  it         mi
001369e8  ldrbmi     r2, [r1], #1
001369ec  it         hs
001369ee  strhhs     r3, [r0], #2
001369f2  it         mi
001369f4  strbmi     r2, [r0], #1
001369f8  bx         lr
001369fa  mov.w      r2, #0
001369fe  push       {lr}
00136a00  mov        r3, r2
00136a02  mov        ip, r2
00136a04  mov        lr, r2
00136a06  subs       r1, #0x20
00136a08  ittt       hs
00136a0a  stmhs.w    r0!, {r2, r3, ip, lr}
00136a0e  stmhs.w    r0!, {r2, r3, ip, lr}
00136a12  subshs.w   r1, r1, #0x20
00136a16  bhs.w      #0x136a08
00136a1a  lsls       r1, r1, #0x1c
00136a1c  it         hs
00136a1e  stmhs.w    r0!, {r2, r3, ip, lr}
00136a22  it         mi
00136a24  stmmi      r0!, {r2, r3}
00136a26  ldr        lr, [sp], #4
00136a2a  lsls       r1, r1, #2
00136a2c  it         hs
00136a2e  strhs      r2, [r0], #4
00136a32  it         eq
00136a34  bxeq       lr
00136a36  it         mi
00136a38  strhmi     r2, [r0], #2
00136a3c  tst.w      r1, #0x40000000
00136a40  it         ne
00136a42  strbne     r2, [r0], #1
00136a46  bx         lr
00136a48  movs       r0, r0
00136a4a  movs       r0, r0
00136a4c  movs       r0, r1
00136a4e  movs       r0, r0
00136a50  movs       r0, r2
00136a52  movs       r0, r0
00136a54  movs       r0, r3
00136a56  movs       r0, r0
00136a58  movs       r0, r4
00136a5a  movs       r0, r0
00136a5c  movs       r0, r5
00136a5e  movs       r0, r0
00136a60  movs       r0, r6
00136a62  movs       r0, r0
00136a64  movs       r0, r7
00136a66  movs       r0, r0
00136a68  lsls       r0, r0, #1
00136a6a  movs       r0, r0
00136a6c  lsls       r0, r2, #1
00136a6e  movs       r0, r0
00136a70  lsls       r0, r4, #1
00136a72  movs       r0, r0
00136a74  lsls       r0, r6, #1
00136a76  movs       r0, r0
00136a78  lsls       r0, r0, #2
00136a7a  movs       r0, r0
00136a7c  lsls       r0, r2, #2
00136a7e  movs       r0, r0
00136a80  lsls       r0, r4, #2
00136a82  movs       r0, r0
00136a84  .data      ; ffff
00136a86  .data      ; ffff
00136a88  movs       r0, r0
00136a8a  movs       r0, r0
00136a8c  movs       r0, r4
00136a8e  movs       r0, r0
00136a90  movs       r0, r5
00136a92  movs       r0, r0
00136a94  movs       r0, r6
00136a96  movs       r0, r0
00136a98  movs       r0, r7
00136a9a  movs       r0, r0
00136a9c  lsls       r0, r0, #1
00136a9e  movs       r0, r0
00136aa0  lsls       r0, r2, #1
00136aa2  movs       r0, r0
00136aa4  lsls       r0, r4, #1
00136aa6  movs       r0, r0
00136aa8  lsls       r0, r6, #1
00136aaa  movs       r0, r0
00136aac  lsls       r0, r0, #2
00136aae  movs       r0, r0
00136ab0  lsls       r0, r4, #2
00136ab2  movs       r0, r0
00136ab4  lsls       r0, r0, #3
00136ab6  movs       r0, r0
00136ab8  lsls       r0, r4, #3
00136aba  movs       r0, r0
00136abc  lsls       r0, r0, #4
00136abe  movs       r0, r0
00136ac0  lsls       r0, r0, #5
00136ac2  movs       r0, r0
00136ac4  .data      ; ffff
00136ac6  .data      ; ffff
00136ac8  movs       r0, r0
00136aca  movs       r0, r0
00136acc  movs       r0, r1
00136ace  movs       r0, r0
00136ad0  movs       r0, r2
00136ad2  movs       r0, r0
00136ad4  movs       r0, r3
00136ad6  movs       r0, r0
00136ad8  movs       r0, r4
00136ada  movs       r0, r0
00136adc  movs       r0, r5
00136ade  movs       r0, r0
00136ae0  movs       r0, r6
00136ae2  movs       r0, r0
00136ae4  movs       r0, r7
00136ae6  movs       r0, r0
00136ae8  lsls       r0, r0, #1
00136aea  movs       r0, r0
00136aec  lsls       r0, r2, #1
00136aee  movs       r0, r0
00136af0  lsls       r0, r4, #1
00136af2  movs       r0, r0
00136af4  lsls       r0, r6, #1
00136af6  movs       r0, r0
00136af8  lsls       r0, r0, #2
00136afa  movs       r0, r0
00136afc  lsls       r0, r2, #2
00136afe  movs       r0, r0
00136b00  lsls       r0, r4, #2
00136b02  movs       r0, r0
00136b04  .data      ; ffff
00136b06  vshr.u32   d18, d6, #1
00136b0a  movs       r0, #0x20
00136b0c  movs       r0, #0x20
00136b0e  movs       r0, #0x20
00136b10  movs       r0, #0x20
00136b12  movs       r0, #0x20
00136b14  movs       r0, #0x20
00136b16  adds       r7, r1, r4
00136b18  movs       r0, #0x20
00136b1a  movs       r0, #0x20
00136b1c  movs       r0, #0x20
00136b1e  movs       r0, #0x20
00136b20  movs       r0, #0x20
00136b22  movs       r0, #0x20
00136b24  asrs       r6, r1, #0x1c
00136b26  movs       r0, #0x1f
00136b28  movs       r0, #0x20
00136b2a  movs       r0, #0x20
00136b2c  movs       r0, #0x20
00136b2e  movs       r0, #0x20
00136b30  movs       r0, #0x20
00136b32  subs       r0, r2, r4
00136b34  movs       r0, #0x20
00136b36  movs       r0, #0x20
00136b38  movs       r0, #0x20
00136b3a  movs       r0, #0x20
00136b3c  movs       r0, #0x20
00136b3e  movs       r0, #0x20
00136b40  asrs       r2, r1, #4
00136b42  subs       r0, r3, #0
00136b44  movs       r0, #0x20
00136b46  movs       r0, #0x20
00136b48  movs       r0, #0x20
00136b4a  movs       r0, #0x20
00136b4c  movs       r0, #0x20
00136b4e  asrs       r2, r1, #0x20
00136b50  subs       r6, r2, r4
00136b52  movs       r0, #0x20
00136b54  movs       r0, #0x20
00136b56  movs       r0, #0x20
00136b58  movs       r0, #0x20
00136b5a  movs       r0, #0x20
00136b5c  adds       r6, r1, r4
00136b5e  movs       r0, #0x20
00136b60  movs       r0, #0x20
00136b62  movs       r0, #0x20
00136b64  movs       r0, #0x20
00136b66  movs       r0, #0x20
00136b68  movs       r0, #0x20
00136b6a  asrs       r1, r1, #0x20
00136b6c  adds       r6, r2, #0
00136b6e  movs       r0, #0x20
00136b70  movs       r0, #0x20
00136b72  movs       r0, #0x20
00136b74  movs       r0, #0x20
00136b76  movs       r0, #0x20
00136b78  lsrs       r1, r1, #0x1c
00136b7a  adds       r4, r2, r4
00136b7c  movs       r0, #0x1e
00136b7e  movs       r0, #0x20
00136b80  movs       r0, #0x20
00136b82  movs       r0, #0x20
00136b84  movs       r0, #0x20
00136b86  asrs       r2, r1, #8
00136b88  movs       r0, #0x19
00136b8a  movs       r0, #0x20
00136b8c  movs       r0, #0x20
00136b8e  movs       r0, #0x20
00136b90  movs       r0, #0x20
00136b92  movs       r0, #0x20
00136b94  lsrs       r6, r0, #0xc
00136b96  asrs       r0, r2, #0x10
00136b98  adds       r0, r3, #0
00136b9a  movs       r0, #0x20
00136b9c  movs       r0, #0x20
00136b9e  movs       r0, #0x20
00136ba0  movs       r0, #0x20
00136ba2  lsrs       r6, r0, #8
00136ba4  asrs       r7, r1, #8
00136ba6  adds       r6, r2, r4
00136ba8  movs       r0, #0x1d
00136baa  movs       r0, #0x20
00136bac  movs       r0, #0x20
00136bae  movs       r0, #0x20
00136bb0  lsrs       r6, r0, #0x10
00136bb2  asrs       r2, r2, #0x18
00136bb4  movs       r0, #0x1b
00136bb6  movs       r0, #0x20
00136bb8  movs       r0, #0x20
00136bba  movs       r0, #0x20
00136bbc  movs       r0, #0x20
00136bbe  lsrs       r5, r0, #0x20
00136bc0  lsrs       r3, r1, #0x18
00136bc2  asrs       r1, r2, #0x10
00136bc4  adds       r7, r2, r4
00136bc6  movs       r0, #0x1f
00136bc8  movs       r0, #0x20
00136bca  movs       r0, #0x20
00136bcc  lsls       r5, r0, #0x1c
00136bce  lsrs       r2, r1, #0x14
00136bd0  asrs       r0, r2, #8
00136bd2  asrs       r5, r2, #0x1c
00136bd4  movs       r0, #0x1c
00136bd6  movs       r0, #0x20
00136bd8  movs       r0, #0x20
00136bda  lsrs       r6, r0, #0xc
00136bdc  asrs       r0, r2, #0x10
00136bde  adds       r1, r3, #4
00136be0  movs       r0, #0x20
00136be2  movs       r0, #0x20
00136be4  movs       r0, #0x20
00136be6  movs       r0, #0x20
00136be8  lsls       r0, r1, #0x1c
00136bea  lsrs       r2, r1, #0x14
00136bec  asrs       r0, r2, #8
00136bee  asrs       r5, r2, #0x1c
00136bf0  movs       r0, #0x1c
00136bf2  movs       r0, #0x20
00136bf4  movs       r0, #0x20
00136bf6  lsls       r7, r1, #0x18
00136bf8  lsrs       r1, r1, #0x10
00136bfa  asrs       r6, r1, #0x20
00136bfc  asrs       r3, r2, #0x14
00136bfe  adds       r1, r3, #4
00136c00  movs       r0, #0x20
00136c02  movs       r0, #0x20
00136c04  asrs       r7, r1, #0xc
00136c06  adds       r6, r2, r4
00136c08  movs       r0, #0x1c
00136c0a  movs       r0, #0x20
00136c0c  movs       r0, #0x20
00136c0e  movs       r0, #0x20
00136c10  movs       r0, #0x20
00136c12  lsrs       r1, r1, #0x10
00136c14  lsrs       r5, r1, #0x1c
00136c16  asrs       r1, r2, #0x14
00136c18  adds       r0, r3, #0
00136c1a  movs       r0, #0x1f
00136c1c  movs       r0, #0x20
00136c1e  movs       r0, #0x20
00136c20  lsrs       r1, r1, #0xc
00136c22  lsrs       r4, r1, #0x18
00136c24  asrs       r0, r2, #0xc
00136c26  adds       r6, r2, r4
00136c28  movs       r0, #0x1c
00136c2a  movs       r0, #0x20
00136c2c  movs       r0, #0x20
00136c2e  lsrs       r3, r1, #0x14
00136c30  asrs       r7, r1, #8
00136c32  adds       r4, r2, r0
00136c34  adds       r3, r3, #0
00136c36  subs       r5, r3, #4
00136c38  movs       r0, #0x20
00136c3a  movs       r0, #0x20
00136c3c  lsrs       r6, r0, #0x20
00136c3e  lsrs       r1, r1, #0xc
00136c40  lsrs       r4, r1, #0x1c
00136c42  asrs       r1, r2, #0x10
00136c44  subs       r6, r2, r0
00136c46  adds       r4, r3, #4
00136c48  movs       r0, #0x1e
00136c4a  lsls       r6, r0, #0x1c
00136c4c  lsrs       r1, r1, #8
00136c4e  lsrs       r3, r1, #0x14
00136c50  asrs       r0, r2, #8
00136c52  adds       r4, r2, r0
00136c54  adds       r3, r3, #0
00136c56  subs       r5, r3, #4
00136c58  lsrs       r2, r1, #0x10
00136c5a  asrs       r6, r1, #0x20
00136c5c  asrs       r2, r2, #0x18
00136c5e  adds       r1, r3, r4
00136c60  adds       r2, r3, #0
00136c62  subs       r6, r3, #4
00136c64  movs       r0, #0x20
00136c66  lsls       r6, r0, #0x1c
00136c68  lsrs       r1, r1, #8
00136c6a  lsrs       r3, r1, #0x14
00136c6c  asrs       r0, r2, #8
00136c6e  adds       r4, r2, r0
00136c70  subs       r1, r3, r0
00136c72  adds       r3, r3, #4
00136c74  lsls       r5, r0, #0x1c
00136c76  lsrs       r0, r1, #4
00136c78  lsrs       r2, r1, #0x10
00136c7a  asrs       r6, r1, #0x20
00136c7c  asrs       r2, r2, #0x18
00136c7e  subs       r1, r3, r0
00136c80  adds       r2, r3, #0
00136c82  movs       r0, r0
00136c84  movs       r0, r0
00136c86  movs       r0, r0
00136c88  movs       r6, r0
00136c8a  movs       r0, r0
00136c8c  movs       r4, r1
00136c8e  movs       r0, r0
00136c90  movs       r2, r2
00136c92  movs       r0, r0
00136c94  movs       r0, r3
00136c96  movs       r0, r0
00136c98  movs       r6, r3
00136c9a  movs       r0, r0
00136c9c  movs       r4, r4
00136c9e  movs       r0, r0
00136ca0  movs       r4, r5
00136ca2  movs       r0, r0
00136ca4  movs       r6, r6
00136ca6  movs       r0, r0
00136ca8  lsls       r2, r0, #1
00136caa  movs       r0, r0
00136cac  lsls       r0, r2, #1
00136cae  movs       r0, r0
00136cb0  lsls       r0, r4, #1
00136cb2  movs       r0, r0
00136cb4  lsls       r4, r6, #1
00136cb6  movs       r0, r0
00136cb8  lsls       r4, r1, #2
00136cba  movs       r0, r0
00136cbc  lsls       r0, r5, #2
00136cbe  movs       r0, r0
00136cc0  lsls       r0, r1, #3
00136cc2  movs       r0, r0
00136cc4  lsls       r6, r5, #3
00136cc6  movs       r0, r0
00136cc8  lsls       r4, r3, #4
00136cca  movs       r0, r0
00136ccc  lsls       r0, r2, #5
00136cce  movs       r0, r0
00136cd0  lsls       r4, r1, #6
00136cd2  movs       r0, r0
00136cd4  lsls       r0, r2, #7
00136cd6  movs       r0, r0
00136cd8  lsls       r2, r1, #8
00136cda  movs       r0, r0
00136cdc  lsls       r0, r0, #9
00136cde  movs       r0, r0
00136ce0  movs       r0, r0
00136ce2  movs       r0, r0
00136ce4  movs       r6, r0
00136ce6  movs       r0, r0
00136ce8  movs       r4, r1
00136cea  movs       r0, r0
00136cec  movs       r2, r2
00136cee  movs       r0, r0
00136cf0  movs       r0, r3
00136cf2  movs       r0, r0
00136cf4  movs       r6, r3
00136cf6  movs       r0, r0
00136cf8  movs       r4, r4
00136cfa  movs       r0, r0
00136cfc  movs       r4, r5
00136cfe  movs       r0, r0
00136d00  movs       r6, r6
00136d02  movs       r0, r0
00136d04  lsls       r2, r0, #1
00136d06  movs       r0, r0
00136d08  lsls       r0, r2, #1
00136d0a  movs       r0, r0
00136d0c  lsls       r0, r4, #1
00136d0e  movs       r0, r0
00136d10  lsls       r2, r6, #1
00136d12  movs       r0, r0
00136d14  lsls       r0, r1, #2
00136d16  movs       r0, r0
00136d18  lsls       r2, r4, #2
00136d1a  movs       r0, r0
00136d1c  lsls       r2, r0, #3
00136d1e  movs       r0, r0
00136d20  lsls       r0, r5, #3
00136d22  movs       r0, r0
00136d24  lsls       r6, r2, #4
00136d26  movs       r0, r0
00136d28  lsls       r4, r1, #5
00136d2a  movs       r0, r0
00136d2c  lsls       r2, r1, #6
00136d2e  movs       r0, r0
00136d30  lsls       r0, r2, #7
00136d32  movs       r0, r0
00136d34  lsls       r4, r3, #8
00136d36  movs       r0, r0
00136d38  lsls       r0, r0, #9
00136d3a  movs       r0, r0
00136d3c  movs       r0, r0
00136d3e  movs       r0, r0
00136d40  movs       r6, r0
00136d42  movs       r0, r0
00136d44  movs       r4, r1
00136d46  movs       r0, r0
00136d48  movs       r2, r2
00136d4a  movs       r0, r0
00136d4c  movs       r0, r3
00136d4e  movs       r0, r0
00136d50  movs       r6, r3
00136d52  movs       r0, r0
00136d54  movs       r4, r4
00136d56  movs       r0, r0
00136d58  movs       r4, r5
00136d5a  movs       r0, r0
00136d5c  movs       r6, r6
00136d5e  movs       r0, r0
00136d60  lsls       r2, r0, #1
00136d62  movs       r0, r0
00136d64  lsls       r0, r2, #1
00136d66  movs       r0, r0
00136d68  lsls       r0, r4, #1
00136d6a  movs       r0, r0
00136d6c  lsls       r4, r6, #1
00136d6e  movs       r0, r0
00136d70  lsls       r4, r1, #2
00136d72  movs       r0, r0
00136d74  lsls       r0, r5, #2
00136d76  movs       r0, r0
00136d78  lsls       r0, r1, #3
00136d7a  movs       r0, r0
00136d7c  lsls       r6, r5, #3
00136d7e  movs       r0, r0
00136d80  lsls       r4, r3, #4
00136d82  movs       r0, r0
00136d84  lsls       r0, r2, #5
00136d86  movs       r0, r0
00136d88  lsls       r4, r1, #6
00136d8a  movs       r0, r0
00136d8c  lsls       r0, r2, #7
00136d8e  movs       r0, r0
00136d90  lsls       r2, r1, #8
00136d92  movs       r0, r0
00136d94  lsls       r0, r0, #9
00136d96  movs       r0, r0
00136d98  movs       r0, r0
00136d9a  movs       r0, r0
00136d9c  movs       r4, r0
00136d9e  movs       r0, r0
00136da0  movs       r0, r1
00136da2  movs       r0, r0
00136da4  movs       r4, r1
00136da6  movs       r0, r0
00136da8  movs       r0, r2
00136daa  movs       r0, r0
00136dac  movs       r4, r2
00136dae  movs       r0, r0
00136db0  movs       r0, r3
00136db2  movs       r0, r0
00136db4  movs       r6, r3
00136db6  movs       r0, r0
00136db8  movs       r4, r4
00136dba  movs       r0, r0
00136dbc  movs       r4, r5
00136dbe  movs       r0, r0
00136dc0  movs       r4, r6
00136dc2  movs       r0, r0
00136dc4  movs       r6, r7
00136dc6  movs       r0, r0
00136dc8  lsls       r2, r1, #1
00136dca  movs       r0, r0
00136dcc  lsls       r2, r3, #1
00136dce  movs       r0, r0
00136dd0  lsls       r6, r5, #1
00136dd2  movs       r0, r0
00136dd4  lsls       r6, r0, #2
00136dd6  movs       r0, r0
00136dd8  lsls       r2, r4, #2
00136dda  movs       r0, r0
00136ddc  lsls       r4, r0, #3
00136dde  movs       r0, r0
00136de0  lsls       r6, r5, #3
00136de2  movs       r0, r0
00136de4  lsls       r0, r4, #4
00136de6  movs       r0, r0
00136de8  lsls       r6, r2, #5
00136dea  movs       r0, r0
00136dec  lsls       r2, r4, #6
00136dee  movs       r0, r0
00136df0  lsls       r0, r0, #9
00136df2  movs       r0, r0
00136df4  movs       r0, r0
00136df6  movs       r0, r0
00136df8  movs       r4, r0
00136dfa  movs       r0, r0
00136dfc  movs       r0, r1
00136dfe  movs       r0, r0
00136e00  movs       r4, r1
00136e02  movs       r0, r0
00136e04  movs       r0, r2
00136e06  movs       r0, r0
00136e08  movs       r4, r2
00136e0a  movs       r0, r0
00136e0c  movs       r0, r3
00136e0e  movs       r0, r0
00136e10  movs       r6, r3
00136e12  movs       r0, r0
00136e14  movs       r4, r4
00136e16  movs       r0, r0
00136e18  movs       r2, r5
00136e1a  movs       r0, r0
00136e1c  movs       r2, r6
00136e1e  movs       r0, r0
00136e20  movs       r4, r7
00136e22  movs       r0, r0
00136e24  lsls       r0, r1, #1
00136e26  movs       r0, r0
00136e28  lsls       r0, r3, #1
00136e2a  movs       r0, r0
00136e2c  lsls       r2, r5, #1
00136e2e  movs       r0, r0
00136e30  lsls       r0, r0, #2
00136e32  movs       r0, r0
00136e34  lsls       r4, r3, #2
00136e36  movs       r0, r0
00136e38  lsls       r6, r7, #2
00136e3a  movs       r0, r0
00136e3c  lsls       r6, r4, #3
00136e3e  movs       r0, r0
00136e40  lsls       r4, r2, #4
00136e42  movs       r0, r0
00136e44  lsls       r2, r1, #5
00136e46  movs       r0, r0
00136e48  lsls       r0, r0, #6
00136e4a  movs       r0, r0
00136e4c  lsls       r0, r0, #9
00136e4e  movs       r0, r0
00136e50  movs       r0, r0
00136e52  movs       r0, r0
00136e54  movs       r4, r0
00136e56  movs       r0, r0
00136e58  movs       r0, r1
00136e5a  movs       r0, r0
00136e5c  movs       r4, r1
00136e5e  movs       r0, r0
00136e60  movs       r0, r2
00136e62  movs       r0, r0
00136e64  movs       r4, r2
00136e66  movs       r0, r0
00136e68  movs       r0, r3
00136e6a  movs       r0, r0
00136e6c  movs       r6, r3
00136e6e  movs       r0, r0
00136e70  movs       r4, r4
00136e72  movs       r0, r0
00136e74  movs       r4, r5
00136e76  movs       r0, r0
00136e78  movs       r6, r6
00136e7a  movs       r0, r0
00136e7c  lsls       r2, r0, #1
00136e7e  movs       r0, r0
00136e80  lsls       r2, r2, #1
00136e82  movs       r0, r0
00136e84  lsls       r6, r4, #1
00136e86  movs       r0, r0
00136e88  lsls       r6, r7, #1
00136e8a  movs       r0, r0
00136e8c  lsls       r4, r3, #2
00136e8e  movs       r0, r0
00136e90  lsls       r2, r0, #3
00136e92  movs       r0, r0
00136e94  lsls       r0, r6, #3
00136e96  movs       r0, r0
00136e98  lsls       r0, r5, #4
00136e9a  movs       r0, r0
00136e9c  lsls       r4, r5, #5
00136e9e  movs       r0, r0
00136ea0  lsls       r0, r0, #7
00136ea2  movs       r0, r0
00136ea4  lsls       r6, r4, #8
00136ea6  movs       r0, r0
00136ea8  lsls       r0, r0, #9
00136eaa  movs       r0, r0
00136eac  movs       r0, r0
00136eae  movs       r0, r0
00136eb0  movs       r6, r0
00136eb2  movs       r0, r0
00136eb4  movs       r4, r1
00136eb6  movs       r0, r0
00136eb8  movs       r2, r2
00136eba  movs       r0, r0
00136ebc  movs       r0, r3
00136ebe  movs       r0, r0
00136ec0  movs       r6, r3
00136ec2  movs       r0, r0
00136ec4  movs       r4, r4
00136ec6  movs       r0, r0
00136ec8  movs       r4, r5
00136eca  movs       r0, r0
00136ecc  movs       r6, r6
00136ece  movs       r0, r0
00136ed0  lsls       r2, r0, #1
00136ed2  movs       r0, r0
00136ed4  lsls       r0, r2, #1
00136ed6  movs       r0, r0
00136ed8  lsls       r0, r4, #1
00136eda  movs       r0, r0
00136edc  lsls       r4, r6, #1
00136ede  movs       r0, r0
00136ee0  lsls       r4, r1, #2
00136ee2  movs       r0, r0
00136ee4  lsls       r0, r5, #2
00136ee6  movs       r0, r0
00136ee8  lsls       r0, r1, #3
00136eea  movs       r0, r0
00136eec  lsls       r6, r5, #3
00136eee  movs       r0, r0
00136ef0  lsls       r4, r3, #4
00136ef2  movs       r0, r0
00136ef4  lsls       r0, r2, #5
00136ef6  movs       r0, r0
00136ef8  lsls       r4, r1, #6
00136efa  movs       r0, r0
00136efc  lsls       r0, r2, #7
00136efe  movs       r0, r0
00136f00  lsls       r2, r1, #8
00136f02  movs       r0, r0
00136f04  lsls       r0, r0, #9
00136f06  movs       r0, r0
00136f08  movs       r0, r0
00136f0a  movs       r0, r0
00136f0c  movs       r6, r0
00136f0e  movs       r0, r0
00136f10  movs       r4, r1
00136f12  movs       r0, r0
00136f14  movs       r2, r2
00136f16  movs       r0, r0
00136f18  movs       r0, r3
00136f1a  movs       r0, r0
00136f1c  movs       r6, r3
00136f1e  movs       r0, r0
00136f20  movs       r4, r4
00136f22  movs       r0, r0
00136f24  movs       r4, r5
00136f26  movs       r0, r0
00136f28  movs       r6, r6
00136f2a  movs       r0, r0
00136f2c  lsls       r2, r0, #1
00136f2e  movs       r0, r0
00136f30  lsls       r0, r2, #1
00136f32  movs       r0, r0
00136f34  lsls       r0, r4, #1
00136f36  movs       r0, r0
00136f38  lsls       r4, r6, #1
00136f3a  movs       r0, r0
00136f3c  lsls       r4, r1, #2
00136f3e  movs       r0, r0
00136f40  lsls       r0, r5, #2
00136f42  movs       r0, r0
00136f44  lsls       r0, r1, #3
00136f46  movs       r0, r0
00136f48  lsls       r6, r5, #3
00136f4a  movs       r0, r0
00136f4c  lsls       r4, r3, #4
00136f4e  movs       r0, r0
00136f50  lsls       r0, r2, #5
00136f52  movs       r0, r0
00136f54  lsls       r4, r1, #6
00136f56  movs       r0, r0
00136f58  lsls       r0, r2, #7
00136f5a  movs       r0, r0
00136f5c  lsls       r2, r1, #8
00136f5e  movs       r0, r0
00136f60  lsls       r0, r0, #9
00136f62  movs       r0, r0
00136f64  movs       r0, r0
00136f66  movs       r0, r0
00136f68  movs       r4, r1
00136f6a  movs       r0, r0
00136f6c  movs       r0, r3
00136f6e  movs       r0, r0
00136f70  movs       r4, r4
00136f72  movs       r0, r0
00136f74  movs       r0, r6
00136f76  movs       r0, r0
00136f78  movs       r4, r7
00136f7a  movs       r0, r0
00136f7c  lsls       r0, r1, #1
00136f7e  movs       r0, r0
00136f80  lsls       r0, r3, #1
00136f82  movs       r0, r0
00136f84  lsls       r4, r5, #1
00136f86  movs       r0, r0
00136f88  lsls       r4, r0, #2
00136f8a  movs       r0, r0
00136f8c  lsls       r0, r4, #2
00136f8e  movs       r0, r0
00136f90  lsls       r0, r0, #3
00136f92  movs       r0, r0
00136f94  lsls       r0, r5, #3
00136f96  movs       r0, r0
00136f98  lsls       r0, r3, #4
00136f9a  movs       r0, r0
00136f9c  lsls       r0, r2, #5
00136f9e  movs       r0, r0
00136fa0  lsls       r0, r2, #6
00136fa2  movs       r0, r0
00136fa4  lsls       r4, r3, #7
00136fa6  movs       r0, r0
00136fa8  lsls       r6, r6, #8
00136faa  movs       r0, r0
00136fac  lsls       r0, r7, #8
00136fae  movs       r0, r0
00136fb0  lsls       r2, r7, #8
00136fb2  movs       r0, r0
00136fb4  lsls       r4, r7, #8
00136fb6  movs       r0, r0
00136fb8  lsls       r6, r7, #8
00136fba  movs       r0, r0
00136fbc  lsls       r0, r0, #9
00136fbe  movs       r0, r0
00136fc0  adds       r1, #0x32
00136fc2  ldr        r5, [r6, r0]
00136fc4  movs       r0, r0
00136fc6  movs       r0, r0
00136fc8  ldm        r0!, {r2, r5, r6}
00136fca  ldrb       r7, [r7, #0x1f]
00136fcc  movs       r1, r0
00136fce  movs       r0, r0
