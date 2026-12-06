; EXFATS.DRV  code seg file=0x800..0x7c68 runtime=0x123800..0x12ac68 mode=arm32 insns=12152 skipped=84
; export=0x12a96c init=0x1269cd exit=0x124c45 data=0x12c000..0x12c038 extra(file off,size)=0x8800,0x8c00
00123800  movs       r1, #0
00123802  b          #0x12381c
00123804  ldr        r0, [pc, #0x1c]
00123806  add.w      r0, r0, r1, lsl #4
0012380a  ldrb       r0, [r0, #0xc]
0012380c  cmp        r0, #0xff
0012380e  bne        #0x123818
00123810  ldr        r0, [pc, #0x10]
00123812  add.w      r0, r0, r1, lsl #4
00123816  bx         lr
00123818  adds       r0, r1, #1
0012381a  uxtb       r1, r0
0012381c  cmp        r1, #2
0012381e  blt        #0x123804
00123820  movs       r0, #0
00123822  b          #0x123816
00123824  .data      ; 30b8
00123826  movs       r2, r2
00123828  movs       r0, #0x80
0012382a  ldr        r1, [pc, #0x14]
0012382c  strb       r0, [r1, #0xc]
0012382e  ldr        r0, [pc, #0x14]
00123830  str        r0, [r1]
00123832  movs       r1, #0xff
00123834  ldr        r0, [pc, #8]
00123836  strb       r1, [r0, #0x1c]
00123838  ldr        r0, [pc, #0xc]
0012383a  ldr        r1, [pc, #4]
0012383c  str        r0, [r1, #0x10]
0012383e  bx         lr
00123840  .data      ; 30b8
00123842  movs       r2, r2
00123844  bkpt       #0
00123846  movs       r2, r2
00123848  .data      ; 00bc
0012384a  movs       r2, r2
0012384c  mov        r1, r0
0012384e  movs       r0, #0
00123850  b          #0x12386a
00123852  ldr        r2, [pc, #0x1c]
00123854  add.w      r2, r2, r0, lsl #4
00123858  cmp        r2, r1
0012385a  bne        #0x123866
0012385c  movs       r2, #0xff
0012385e  ldr        r3, [pc, #0x10]
00123860  add.w      r3, r3, r0, lsl #4
00123864  strb       r2, [r3, #0xc]
00123866  adds       r2, r0, #1
00123868  uxtb       r0, r2
0012386a  cmp        r0, #2
0012386c  blt        #0x123852
0012386e  bx         lr
00123870  .data      ; 30b8
00123872  movs       r2, r2
00123874  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00123878  sub        sp, #0x90
0012387a  mov        r6, r2
0012387c  ldr        r0, [sp, #0x90]
0012387e  ldr        r0, [r0, #8]
00123880  str        r0, [sp, #0x78]
00123882  movs       r1, #0
00123884  ldr        r0, [sp, #0x78]
00123886  strb       r1, [r0, #1]
00123888  movs       r3, #0
0012388a  movs       r2, #0x20
0012388c  add        r0, sp, #0x2c
0012388e  ldr        r1, [sp, #0x94]
00123890  bl         #0x1281f6
00123894  add        r1, sp, #0x6c
00123896  ldr        r0, [sp, #0x78]
00123898  bl         #0x1285ec
0012389c  ldr        r0, [pc, #0x2b8]
0012389e  ldrb       r0, [r0]
001238a0  cmp        r0, #1
001238a2  bne        #0x1238aa
001238a4  ldr        r0, [sp, #0x90]
001238a6  bl         #0x12820c
001238aa  ldrh       r0, [r6]
001238ac  movw       r1, #0xfeff
001238b0  cmp        r0, r1
001238b2  beq        #0x1238c2
001238b4  movs       r1, #0x19
001238b6  ldr        r0, [sp, #0x78]
001238b8  strb       r1, [r0, #1]
001238ba  movs       r0, #0
001238bc  add        sp, #0x9c
001238be  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001238c2  movs       r0, #1
001238c4  str        r0, [sp, #0x8c]
001238c6  mov.w      r8, #0
001238ca  ldrh       r0, [r6]
001238cc  movw       r1, #0xfeff
001238d0  cmp        r0, r1
001238d2  bne        #0x123904
001238d4  movs       r7, #0
001238d6  b          #0x1238ee
001238d8  adds       r0, r6, #2
001238da  ldrh.w     r0, [r0, r7, lsl #1]
001238de  cbnz       r0, #0x1238e2
001238e0  b          #0x1238f2
001238e2  add.w      r0, r8, #1
001238e6  uxth.w     r8, r0
001238ea  adds       r0, r7, #1
001238ec  uxtb       r7, r0
001238ee  cmp        r7, #0xff
001238f0  blt        #0x1238d8
001238f2  nop        
001238f4  add.w      r0, r8, #0xe
001238f8  movs       r1, #0xf
001238fa  sdiv       r0, r0, r1
001238fe  uxtb       r0, r0
00123900  str        r0, [sp, #0x8c]
00123902  b          #0x123908
00123904  movs       r0, #0
00123906  b          #0x1238bc
00123908  movs       r3, #0x2d
0012390a  movs       r2, #0
0012390c  mov        r1, r2
0012390e  mov        r0, r2
00123910  bl         #0x1281e0
00123914  str        r0, [sp, #0x88]
00123916  ldrd       r1, r0, [sp, #0x8c]
0012391a  bl         #0x1280f8
0012391e  mov        sl, r0
00123920  cmp.w      sl, #0
00123924  bne        #0x123936
00123926  movs       r3, #0x2e
00123928  movs       r2, #0
0012392a  mov        r1, r2
0012392c  ldr        r0, [sp, #0x88]
0012392e  bl         #0x1281e0
00123932  movs       r0, #0
00123934  b          #0x1238bc
00123936  ldr        r0, [sp, #0x90]
00123938  bl         #0x1280d0
0012393c  mov        sl, r0
0012393e  cmp.w      sl, #0
00123942  bne        #0x123954
00123944  movs       r3, #0x2e
00123946  movs       r2, #0
00123948  mov        r1, r2
0012394a  ldr        r0, [sp, #0x88]
0012394c  bl         #0x1281e0
00123950  movs       r0, #0
00123952  b          #0x1238bc
00123954  mov.w      sb, #0
00123958  movs       r7, #0
0012395a  adds       r0, r6, #2
0012395c  str        r0, [sp, #0x84]
0012395e  b          #0x123986
00123960  and        r0, sb, #1
00123964  cbz        r0, #0x12396c
00123966  mov.w      r0, #0x8000
0012396a  b          #0x12396e
0012396c  movs       r0, #0
0012396e  add.w      r1, r0, sb, asr #1
00123972  ldr        r0, [sp, #0x84]
00123974  ldrb       r0, [r0]
00123976  add        r0, r1
00123978  uxth.w     sb, r0
0012397c  adds       r0, r7, #1
0012397e  uxtb       r7, r0
00123980  ldr        r0, [sp, #0x84]
00123982  adds       r0, r0, #1
00123984  str        r0, [sp, #0x84]
00123986  lsl.w      r0, r8, #1
0012398a  cmp        r0, r7
0012398c  bgt        #0x123960
0012398e  ldrb.w     r0, [sp, #0x2c]
00123992  strb.w     r0, [sp, #0x50]
00123996  movs       r0, #0xc0
00123998  strb.w     r0, [sp, #0x2c]
0012399c  and        r0, r8, #0xff
001239a0  strb.w     r0, [sp, #0x2f]
001239a4  strh.w     sb, [sp, #0x30]
001239a8  movs       r0, #0x85
001239aa  strb.w     r0, [sp, #0x4c]
001239ae  ldr        r0, [sp, #0x8c]
001239b0  adds       r0, r0, #1
001239b2  uxtb       r0, r0
001239b4  strb.w     r0, [sp, #0x4d]
001239b8  movs       r3, #0x26
001239ba  movs       r2, #0
001239bc  mov        r1, r2
001239be  add        r0, sp, #8
001239c0  bl         #0x1281e0
001239c4  movs       r3, #0x24
001239c6  movs       r2, #0
001239c8  mov        r1, r2
001239ca  add        r0, sp, #4
001239cc  bl         #0x1281e0
001239d0  ldrh.w     r0, [sp, #8]
001239d4  subw       r0, r0, #0x7bc
001239d8  lsls       r0, r0, #9
001239da  ldrb.w     r1, [sp, #0xa]
001239de  orr.w      r0, r0, r1, lsl #5
001239e2  ldrb.w     r1, [sp, #0xb]
001239e6  and        r1, r1, #0x1f
001239ea  orrs       r0, r1
001239ec  uxth       r0, r0
001239ee  str        r0, [sp, #0x80]
001239f0  ldrb.w     r1, [sp, #4]
001239f4  lsls       r1, r1, #0xb
001239f6  ldrb.w     r2, [sp, #5]
001239fa  orr.w      r1, r1, r2, lsl #5
001239fe  ldrb.w     r0, [sp, #6]
00123a02  add.w      r2, r0, r0, lsr #31
00123a06  orr.w      r1, r1, r2, asr #1
00123a0a  uxth       r1, r1
00123a0c  str        r1, [sp, #0x7c]
00123a0e  ldr        r1, [sp, #0x7c]
00123a10  strh.w     r1, [sp, #0x54]
00123a14  ldr        r0, [sp, #0x80]
00123a16  strh.w     r0, [sp, #0x56]
00123a1a  ldr        r1, [sp, #0x7c]
00123a1c  strh.w     r1, [sp, #0x58]
00123a20  ldr        r0, [sp, #0x80]
00123a22  strh.w     r0, [sp, #0x5a]
00123a26  ldr        r1, [sp, #0x7c]
00123a28  strh.w     r1, [sp, #0x5c]
00123a2c  ldr        r0, [sp, #0x80]
00123a2e  strh.w     r0, [sp, #0x5e]
00123a32  movs       r0, #0xd
00123a34  strb.w     r0, [sp, #0x60]
00123a38  movs       r2, #0x70
00123a3a  add        r1, sp, #0x4c
00123a3c  movs       r0, #0
00123a3e  bl         #0x12808c
00123a42  mov        sb, r0
00123a44  movs       r2, #0x73
00123a46  add        r1, sp, #0x2c
00123a48  mov        r0, sb
00123a4a  bl         #0x12808c
00123a4e  mov        sb, r0
00123a50  movs       r0, #0xc1
00123a52  strb.w     r0, [sp, #0xc]
00123a56  movs       r0, #0
00123a58  strb.w     r0, [sp, #0xd]
00123a5c  add.w      fp, r6, #2
00123a60  mov        r5, r8
00123a62  b          #0x123aa0
00123a64  cmp        r5, #0xf
00123a66  ble        #0x123a6c
00123a68  movs       r0, #0xf
00123a6a  b          #0x123a6e
00123a6c  mov        r0, r5
00123a6e  mov        r4, r0
00123a70  movs       r3, #1
00123a72  movs       r2, #0x1e
00123a74  movs       r1, #0
00123a76  add.w      r0, sp, #0xe
00123a7a  bl         #0x1281f6
00123a7e  lsls       r2, r4, #1
00123a80  movs       r3, #0
00123a82  mov        r1, fp
00123a84  add.w      r0, sp, #0xe
00123a88  bl         #0x1281f6
00123a8c  add.w      fp, fp, r4, lsl #1
00123a90  subs       r0, r5, r4
00123a92  uxth       r5, r0
00123a94  movs       r2, #0x6e
00123a96  add        r1, sp, #0xc
00123a98  mov        r0, sb
00123a9a  bl         #0x12808c
00123a9e  mov        sb, r0
00123aa0  lsls       r0, r5, #1
00123aa2  cmp        r0, #0
00123aa4  bgt        #0x123a64
00123aa6  strh.w     sb, [sp, #0x4e]
00123aaa  add        r1, sp, #0x4c
00123aac  ldr        r0, [sp, #0x90]
00123aae  bl         #0x128062
00123ab2  movs       r1, #0x6e
00123ab4  ldr        r0, [sp, #0x90]
00123ab6  bl         #0x127f7e
00123aba  mov        sl, r0
00123abc  cmp.w      sl, #0
00123ac0  bne        #0x123ad2
00123ac2  movs       r3, #0x2e
00123ac4  movs       r2, #0
00123ac6  mov        r1, r2
00123ac8  ldr        r0, [sp, #0x88]
00123aca  bl         #0x1281e0
00123ace  movs       r0, #0
00123ad0  b          #0x1238bc
00123ad2  add        r1, sp, #0x2c
00123ad4  ldr        r0, [sp, #0x90]
00123ad6  bl         #0x128062
00123ada  add.w      fp, r6, #2
00123ade  mov        r5, r8
00123ae0  b          #0x123b3a
00123ae2  cmp        r5, #0xf
00123ae4  ble        #0x123aea
00123ae6  movs       r0, #0xf
00123ae8  b          #0x123aec
00123aea  mov        r0, r5
00123aec  mov        r4, r0
00123aee  movs       r3, #1
00123af0  movs       r2, #0x1e
00123af2  movs       r1, #0
00123af4  add.w      r0, sp, #0xe
00123af8  bl         #0x1281f6
00123afc  lsls       r2, r4, #1
00123afe  movs       r3, #0
00123b00  mov        r1, fp
00123b02  add.w      r0, sp, #0xe
00123b06  bl         #0x1281f6
00123b0a  add.w      fp, fp, r4, lsl #1
00123b0e  subs       r0, r5, r4
00123b10  uxth       r5, r0
00123b12  movs       r1, #0x6e
00123b14  ldr        r0, [sp, #0x90]
00123b16  bl         #0x127f7e
00123b1a  mov        sl, r0
00123b1c  cmp.w      sl, #0
00123b20  bne        #0x123b32
00123b22  movs       r3, #0x2e
00123b24  movs       r2, #0
00123b26  mov        r1, r2
00123b28  ldr        r0, [sp, #0x88]
00123b2a  bl         #0x1281e0
00123b2e  movs       r0, #0
00123b30  b          #0x1238bc
00123b32  add        r1, sp, #0xc
00123b34  ldr        r0, [sp, #0x90]
00123b36  bl         #0x128062
00123b3a  lsls       r0, r5, #1
00123b3c  cmp        r0, #0
00123b3e  bgt        #0x123ae2
00123b40  movs       r3, #0x2e
00123b42  movs       r2, #0
00123b44  mov        r1, r2
00123b46  ldr        r0, [sp, #0x88]
00123b48  bl         #0x1281e0
00123b4c  add        r1, sp, #0x6c
00123b4e  ldr        r0, [sp, #0x78]
00123b50  bl         #0x127f60
00123b54  movs       r0, #1
00123b56  b          #0x1238bc
00123b58  stm        r0!, {r3}
00123b5a  movs       r2, r2
00123b5c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00123b60  mov        sb, r0
00123b62  mov        sl, r1
00123b64  ldr.w      r4, [sb, #8]
00123b68  mov.w      fp, #0
00123b6c  mov        r8, sl
00123b6e  movs       r0, #2
00123b70  str        r0, [sp, #8]
00123b72  movs       r0, #0
00123b74  str        r0, [sp, #4]
00123b76  str        r0, [sp]
00123b78  strb.w     r0, [r4, #0x84]
00123b7c  ldrb.w     r1, [r4, #0x78]
00123b80  add.w      r0, r4, #0x30
00123b84  add.w      r0, r0, r1, lsl #3
00123b88  ldr        r6, [r0, #4]
00123b8a  b          #0x123c66
00123b8c  add.w      r0, r8, fp
00123b90  lsrs       r5, r0, #1
00123b92  movs       r3, #0x2d
00123b94  movs       r2, #0
00123b96  mov        r1, r2
00123b98  mov        r0, r2
00123b9a  bl         #0x1281e0
00123b9e  str        r0, [sp, #0xc]
00123ba0  lsls       r0, r5, #9
00123ba2  str.w      r0, [r4, #0x80]
00123ba6  ldr.w      r0, [r4, #0x80]
00123baa  adds       r1, r0, r6
00123bac  ldrb.w     r2, [r4, #0x78]
00123bb0  add.w      r0, r4, #0x30
00123bb4  add.w      r0, r0, r2, lsl #3
00123bb8  str        r1, [r0, #4]
00123bba  mov        r0, sb
00123bbc  bl         #0x1280d0
00123bc0  mov        r7, r0
00123bc2  cbnz       r7, #0x123bd8
00123bc4  movs       r3, #0x2e
00123bc6  movs       r2, #0
00123bc8  mov        r1, r2
00123bca  ldr        r0, [sp, #0xc]
00123bcc  bl         #0x1281e0
00123bd0  movs       r0, #0
00123bd2  add        sp, #0x10
00123bd4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00123bd8  ldr        r0, [r7]
00123bda  cbnz       r0, #0x123be8
00123bdc  movs       r0, #1
00123bde  str        r0, [sp, #4]
00123be0  mov        r8, r5
00123be2  movs       r0, #0
00123be4  str        r0, [sp, #8]
00123be6  b          #0x123c46
00123be8  movs       r0, #0
00123bea  str        r0, [sp, #4]
00123bec  ldr        r0, [r4, #0x80]!
00123bf0  add.w      r0, r0, #0x200
00123bf4  str        r0, [r4]
00123bf6  ldr        r0, [r4], #-0x80
00123bfa  adds       r1, r0, r6
00123bfc  ldrb.w     r2, [r4, #0x78]
00123c00  add.w      r0, r4, #0x30
00123c04  add.w      r0, r0, r2, lsl #3
00123c08  str        r1, [r0, #4]
00123c0a  movs       r1, #0x70
00123c0c  mov        r0, sb
00123c0e  bl         #0x127f7e
00123c12  mov        r7, r0
00123c14  ldr        r0, [r7]
00123c16  cbnz       r0, #0x123c2a
00123c18  add.w      r8, r5, #1
00123c1c  movs       r3, #0x2e
00123c1e  movs       r2, #0
00123c20  mov        r1, r2
00123c22  ldr        r0, [sp, #0xc]
00123c24  bl         #0x1281e0
00123c28  b          #0x123c6e
00123c2a  ldrd       r0, r1, [sp, #4]
00123c2e  cmp        r0, r1
00123c30  bne        #0x123c40
00123c32  ldr        r0, [sp]
00123c34  cbnz       r0, #0x123c44
00123c36  movs       r0, #1
00123c38  str        r0, [sp]
00123c3a  movs       r0, #0
00123c3c  str        r0, [sp, #8]
00123c3e  b          #0x123c44
00123c40  movs       r0, #1
00123c42  str        r0, [sp, #8]
00123c44  mov        fp, r5
00123c46  ldr.w      r0, [r4, #0x80]
00123c4a  adds       r1, r0, r6
00123c4c  ldrb.w     r2, [r4, #0x78]
00123c50  add.w      r0, r4, #0x30
00123c54  add.w      r0, r0, r2, lsl #3
00123c58  str        r1, [r0, #4]
00123c5a  movs       r3, #0x2e
00123c5c  movs       r2, #0
00123c5e  mov        r1, r2
00123c60  ldr        r0, [sp, #0xc]
00123c62  bl         #0x1281e0
00123c66  add.w      r0, fp, #1
00123c6a  cmp        r0, r8
00123c6c  blo        #0x123b8c
00123c6e  nop        
00123c70  lsl.w      r0, r8, #9
00123c74  str.w      r0, [r4, #0x80]
00123c78  ldr.w      r0, [r4, #0x80]
00123c7c  adds       r1, r0, r6
00123c7e  ldrb.w     r2, [r4, #0x78]
00123c82  add.w      r0, r4, #0x30
00123c86  add.w      r0, r0, r2, lsl #3
00123c8a  str        r1, [r0, #4]
00123c8c  movs       r0, #1
00123c8e  b          #0x123bd2
00123c90  push       {r4, r5, r6, lr}
00123c92  mov        r6, r0
00123c94  mov        r5, r2
00123c96  mov        r2, r5
00123c98  mov        r0, r6
00123c9a  bl         #0x127de4
00123c9e  cbz        r0, #0x123cd0
00123ca0  movs       r2, #0
00123ca2  movs       r3, #0x2d
00123ca4  mov        r1, r2
00123ca6  mov        r0, r2
00123ca8  bl         #0x1281e0
00123cac  mov        r4, r0
00123cae  mov        r0, r6
00123cb0  bl         #0x1280d0
00123cb4  mov        r1, r0
00123cb6  movs       r3, #0
00123cb8  movs       r2, #0x20
00123cba  mov        r0, r5
00123cbc  bl         #0x1281f6
00123cc0  movs       r2, #0
00123cc2  movs       r3, #0x2e
00123cc4  mov        r1, r2
00123cc6  mov        r0, r4
00123cc8  bl         #0x1281e0
00123ccc  mov        r0, r5
00123cce  pop        {r4, r5, r6, pc}
00123cd0  movs       r0, #0
00123cd2  pop        {r4, r5, r6, pc}
00123cd4  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00123cd8  sub        sp, #0x18
00123cda  mov        r8, r0
00123cdc  mov        r4, r1
00123cde  ldr.w      r7, [r8, #8]
00123ce2  cmp        r4, #0
00123ce4  beq        #0x123d16
00123ce6  ldr        r6, [r4, #0x24]
00123ce8  ldrh       r0, [r7, #0x10]
00123cea  lsls       r0, r0, #9
00123cec  ldr        r1, [r4, #8]
00123cee  subs       r2, r0, #1
00123cf0  add        r2, r1
00123cf2  udiv       sb, r2, r0
00123cf6  ldr        r2, [r6]
00123cf8  cmp        r2, sb
00123cfa  blo        #0x123d16
00123cfc  udiv       r2, r1, r0
00123d00  mls        r0, r0, r2, r1
00123d04  ldr        r1, [r4, #0x18]
00123d06  cmp        r0, r1
00123d08  bls        #0x123d12
00123d0a  ldr        r0, [r4, #0xc]
00123d0c  add        sp, #0x24
00123d0e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00123d12  movs       r0, #1
00123d14  b          #0x123d0c
00123d16  ldrb.w     r0, [r8, #1]
00123d1a  cmp        r0, #2
00123d1c  beq        #0x123d22
00123d1e  movs       r0, #0
00123d20  b          #0x123d0c
00123d22  movs       r0, #2
00123d24  str        r0, [sp, #4]
00123d26  movs       r2, #0
00123d28  movs       r3, #0x2d
00123d2a  mov        r1, r2
00123d2c  mov        r0, r2
00123d2e  bl         #0x1281e0
00123d32  mov        fp, r0
00123d34  mov.w      sl, #0xa00000
00123d38  movs       r3, #0x12
00123d3a  mov.w      r2, #0x200
00123d3e  mov        r1, sl
00123d40  ldr        r0, [pc, #0x280]
00123d42  bl         #0x1281e0
00123d46  ldr        r0, [pc, #0x27c]
00123d48  ldr        r1, [pc, #0x27c]
00123d4a  ldr        r3, [pc, #0x280]
00123d4c  ldrb       r1, [r1]
00123d4e  add.w      r2, r0, r1, lsl #2
00123d52  ldr.w      r5, [r2, #0x1d0]
00123d56  str        r5, [r3]
00123d58  ldr        r3, [pc, #0x274]
00123d5a  ldrh.w     r2, [r2, #0x1f4]
00123d5e  strh       r2, [r3]
00123d60  add.w      r0, r0, r1, lsl #1
00123d64  movs       r5, #0
00123d66  strh.w     r5, [r0, #0x1c4]
00123d6a  movs       r3, #0x13
00123d6c  movs       r2, #0
00123d6e  mov        r1, sl
00123d70  ldr        r0, [pc, #0x250]
00123d72  bl         #0x1281e0
00123d76  ldr        r0, [pc, #0x25c]
00123d78  str        r5, [r0]
00123d7a  movs       r2, #0
00123d7c  movs       r3, #0x2e
00123d7e  mov        r1, r2
00123d80  mov        r0, fp
00123d82  bl         #0x1281e0
00123d86  ldr.w      fp, [pc, #0x250]
00123d8a  cbz        r4, #0x123daa
00123d8c  ldr        r0, [pc, #0x24c]
00123d8e  ldrb       r0, [r0]
00123d90  cmp        r0, #1
00123d92  beq        #0x123db0
00123d94  ldr        r0, [r4, #4]
00123d96  cbnz       r0, #0x123d9c
00123d98  ldr.w      r0, [fp]
00123d9c  str.w      r0, [fp]
00123da0  cbnz       r0, #0x123db0
00123da2  movs       r0, #2
00123da4  str.w      r0, [fp]
00123da8  b          #0x123db0
00123daa  ldr        r0, [r7, #0x7c]
00123dac  str.w      r0, [fp]
00123db0  ldr.w      r0, [fp]
00123db4  str        r0, [sp, #0x10]
00123db6  mov.w      sl, #1
00123dba  cbz        r4, #0x123dda
00123dbc  ldr        r2, [r6]
00123dbe  cbz        r2, #0x123dda
00123dc0  subs       r2, r2, #1
00123dc2  mov        r0, r8
00123dc4  ldr        r1, [r4, #4]
00123dc6  bl         #0x129e44
00123dca  mov        r5, r0
00123dcc  mov.w      sl, #0
00123dd0  ldr        r0, [r4, #0x14]
00123dd2  str.w      r0, [fp]
00123dd6  str        r0, [sp, #0x10]
00123dd8  b          #0x123e08
00123dda  mov        r0, r8
00123ddc  bl         #0x127ae8
00123de0  mov        r5, r0
00123de2  movs       r0, r5
00123de4  beq        #0x123df0
00123de6  cbz        r4, #0x123df4
00123de8  ldr        r0, [r4, #4]
00123dea  cbz        r0, #0x123df4
00123dec  cmp        r0, r5
00123dee  beq        #0x123df4
00123df0  movs       r0, #0
00123df2  b          #0x123d0c
00123df4  cbnz       r4, #0x123dfe
00123df6  mov        r1, r5
00123df8  mov        r0, r8
00123dfa  bl         #0x128b40
00123dfe  mov        r2, r5
00123e00  mov        r1, r4
00123e02  mov        r0, r8
00123e04  bl         #0x1248d4
00123e08  str        r5, [sp, #0xc]
00123e0a  cbz        r4, #0x123e16
00123e0c  ldr        r0, [r6]
00123e0e  sub.w      r0, sb, r0
00123e12  str        r0, [sp, #8]
00123e14  b          #0x123e1a
00123e16  ldr        r0, [sp, #0x20]
00123e18  str        r0, [sp, #8]
00123e1a  ldr.w      fp, [pc, #0x1b8]
00123e1e  b          #0x123f14
00123e20  movs       r2, #0
00123e22  movs       r3, #0x2d
00123e24  mov        r1, r2
00123e26  mov        r0, r2
00123e28  bl         #0x1281e0
00123e2c  str        r0, [sp, #0x14]
00123e2e  ldr        r0, [sp, #4]
00123e30  lsls       r5, r0
00123e32  ldr        r0, [r7, #0x14]
00123e34  add.w      r0, r0, r5, lsr #9
00123e38  ubfx       sb, r5, #0, #9
00123e3c  ldr        r1, [r7, #4]
00123e3e  adds       r6, r1, r0
00123e40  ldr.w      r0, [fp]
00123e44  cmp        r0, r6
00123e46  beq        #0x123e5e
00123e48  ldr        r5, [pc, #0x194]
00123e4a  str.w      r8, [sp]
00123e4e  movs       r3, #0
00123e50  ldr        r5, [r5]
00123e52  movs       r2, #1
00123e54  ldr        r1, [pc, #0x16c]
00123e56  mov        r0, r6
00123e58  blx        r5
00123e5a  str.w      r6, [fp]
00123e5e  movs       r2, #0
00123e60  movs       r3, #0x2e
00123e62  mov        r1, r2
00123e64  ldr        r0, [sp, #0x14]
00123e66  bl         #0x1281e0
00123e6a  mov        r0, r8
00123e6c  bl         #0x127ae8
00123e70  mov        r5, r0
00123e72  movs       r0, r5
00123e74  beq        #0x123e7a
00123e76  cbz        r4, #0x123e7e
00123e78  b          #0x123e86
00123e7a  movs       r0, #0
00123e7c  b          #0x123d0c
00123e7e  mov        r1, r5
00123e80  mov        r0, r8
00123e82  bl         #0x128b40
00123e86  mov        r2, r5
00123e88  mov        r1, r4
00123e8a  mov        r0, r8
00123e8c  bl         #0x1248d4
00123e90  cbz        r4, #0x123e98
00123e92  ldrb       r0, [r4]
00123e94  lsls       r0, r0, #0x18
00123e96  bpl        #0x123ea0
00123e98  cbnz       r4, #0x123f10
00123e9a  ldrb       r0, [r7]
00123e9c  lsls       r0, r0, #0x18
00123e9e  bmi        #0x123f10
00123ea0  movs       r2, #0
00123ea2  movs       r3, #0x2d
00123ea4  mov        r1, r2
00123ea6  mov        r0, r2
00123ea8  bl         #0x1281e0
00123eac  str        r0, [sp, #0x14]
00123eae  ldr.w      r0, [fp]
00123eb2  cmp        r0, r6
00123eb4  beq        #0x123ed0
00123eb6  ldr.w      ip, [pc, #0x128]
00123eba  str.w      r8, [sp]
00123ebe  movs       r3, #0
00123ec0  ldr.w      ip, [ip]
00123ec4  movs       r2, #1
00123ec6  ldr        r1, [pc, #0xfc]
00123ec8  mov        r0, r6
00123eca  blx        ip
00123ecc  str.w      r6, [fp]
00123ed0  cmp.w      sb, #0x1fe
00123ed4  bhs        #0x123eea
00123ed6  ldr        r0, [pc, #0xec]
00123ed8  strh.w     r5, [r0, sb]
00123edc  ldrb.w     r1, [r8, #1]
00123ee0  cmp        r1, #2
00123ee2  bne        #0x123eea
00123ee4  add        r0, sb
00123ee6  lsrs       r1, r5, #0x10
00123ee8  strh       r1, [r0, #2]
00123eea  ldr.w      ip, [pc, #0xf4]
00123eee  str.w      r8, [sp]
00123ef2  movs       r3, #1
00123ef4  ldr.w      ip, [ip]
00123ef8  mov        r2, r3
00123efa  ldr        r1, [pc, #0xc8]
00123efc  mov        r0, r6
00123efe  blx        ip
00123f00  str.w      r6, [fp]
00123f04  movs       r2, #0
00123f06  movs       r3, #0x2e
00123f08  mov        r1, r2
00123f0a  ldr        r0, [sp, #0x14]
00123f0c  bl         #0x1281e0
00123f10  add.w      sl, sl, #1
00123f14  ldr        r0, [sp, #8]
00123f16  cmp        sl, r0
00123f18  blo        #0x123e20
00123f1a  cbz        r4, #0x123f22
00123f1c  ldrb       r0, [r4]
00123f1e  lsls       r0, r0, #0x18
00123f20  bpl        #0x123f2a
00123f22  cbnz       r4, #0x123f46
00123f24  ldrb       r0, [r7]
00123f26  lsls       r0, r0, #0x18
00123f28  bmi        #0x123f46
00123f2a  mov.w      r2, #-1
00123f2e  mov        r1, r5
00123f30  mov        r0, r8
00123f32  bl         #0x127a44
00123f36  cbnz       r4, #0x123f46
00123f38  ldr        r0, [sp, #0x20]
00123f3a  cbz        r0, #0x123f46
00123f3c  ldr        r1, [r7, #0x7c]
00123f3e  mov        r0, r8
00123f40  ldr        r2, [sp, #0xc]
00123f42  bl         #0x127a44
00123f46  movs       r3, #1
00123f48  mov        r0, r8
00123f4a  ldr        r2, [sp, #8]
00123f4c  ldr        r1, [sp, #0x10]
00123f4e  bl         #0x127830
00123f52  movs       r2, #0
00123f54  movs       r3, #0x2d
00123f56  mov        r1, r2
00123f58  mov        r0, r2
00123f5a  bl         #0x1281e0
00123f5e  mov        r5, r0
00123f60  mov.w      r4, #0xa00000
00123f64  movs       r3, #0x12
00123f66  mov.w      r2, #0x200
00123f6a  mov        r1, r4
00123f6c  ldr        r0, [pc, #0x54]
00123f6e  bl         #0x1281e0
00123f72  ldr        r2, [pc, #0x50]
00123f74  ldr        r3, [pc, #0x50]
00123f76  ldr        r0, [pc, #0x54]
00123f78  ldrb       r1, [r3]
00123f7a  ldr        r0, [r0]
00123f7c  add.w      r1, r2, r1, lsl #2
00123f80  str.w      r0, [r1, #0x1d0]
00123f84  ldr        r0, [pc, #0x48]
00123f86  ldrb       r1, [r3]
00123f88  add.w      r1, r2, r1, lsl #2
00123f8c  ldrh       r0, [r0]
00123f8e  str.w      r0, [r1, #0x1f4]
00123f92  ldrb       r1, [r3]
00123f94  movw       r0, #0x1234
00123f98  add.w      r1, r2, r1, lsl #1
00123f9c  strh.w     r0, [r1, #0x1c4]
00123fa0  movs       r3, #0x13
00123fa2  movs       r2, #0
00123fa4  mov        r1, r4
00123fa6  ldr        r0, [pc, #0x1c]
00123fa8  bl         #0x1281e0
00123fac  movs       r0, #0
00123fae  str.w      r0, [fp]
00123fb2  movs       r2, #0
00123fb4  movs       r3, #0x2e
00123fb6  mov        r1, r2
00123fb8  mov        r0, r5
00123fba  bl         #0x1281e0
00123fbe  ldr        r0, [sp, #0xc]
00123fc0  b          #0x123d0c
00123fc2  movs       r0, r0
00123fc4  add        r2, sp, #0x1a0
00123fc6  movs       r2, r2
00123fc8  stm        r0!, {r0, r3}
00123fca  movs       r2, r2
00123fcc  .data      ; 08b8
00123fce  movs       r2, r2
00123fd0  .data      ; 24b8
00123fd2  movs       r2, r2
00123fd4  stm        r0!, {r2}
00123fd6  movs       r2, r2
00123fd8  add        r2, sp, #0x190
00123fda  movs       r2, r2
00123fdc  stm        r0!, {r1, r3}
00123fde  movs       r2, r2
00123fe0  stm        r0!, {r2, r4}
00123fe2  movs       r2, r2
00123fe4  push       {r4, r5, r6, r7, lr}
00123fe6  mov        r3, r0
00123fe8  mov        r2, r1
00123fea  ldr        r0, [r3, #8]
00123fec  ldr        r7, [r0, #0x1c]
00123fee  ldr        r6, [r0, #4]
00123ff0  add        r7, r6
00123ff2  subs       r6, r2, #1
00123ff4  ldrh.w     ip, [r0, #0x10]
00123ff8  mla        r5, r6, ip, r7
00123ffc  ldr        r6, [pc, #0x54]
00123ffe  ldrh       r6, [r6]
00124000  cbz        r6, #0x12400e
00124002  ldr        r6, [pc, #0x50]
00124004  ldrh       r6, [r6]
00124006  udiv       r7, r5, r6
0012400a  mls        r1, r6, r7, r5
0012400e  cbz        r1, #0x124016
00124010  ldr        r6, [pc, #0x40]
00124012  ldrh       r6, [r6]
00124014  subs       r1, r6, r1
00124016  ldrh       r6, [r0, #0x10]
00124018  udiv       r4, r1, r6
0012401c  adds       r6, r2, #1
0012401e  add        r6, r4
00124020  str        r6, [r0, #0x2c]
00124022  movs       r6, #5
00124024  ldr        r7, [pc, #0x30]
00124026  strb       r6, [r7]
00124028  ldrh       r6, [r0, #0x10]
0012402a  udiv       r7, r1, r6
0012402e  mls        r6, r6, r7, r1
00124032  cbnz       r6, #0x124042
00124034  ldrd       r7, r6, [r0, #0x28]
00124038  cmp        r6, r7
0012403a  bhs        #0x124042
0012403c  movs       r6, #0
0012403e  ldr        r7, [pc, #0x18]
00124040  strb       r6, [r7]
00124042  ldrh       r6, [r0, #0x10]
00124044  mov.w      r7, #0x2000
00124048  sdiv       r6, r7, r6
0012404c  ldr        r7, [pc, #4]
0012404e  strh       r6, [r7]
00124050  pop        {r4, r5, r6, r7, pc}
00124052  movs       r0, r0
00124054  .data      ; 26b8
00124056  movs       r2, r2
00124058  stm        r0!, {r1, r3}
0012405a  movs       r2, r2
0012405c  push.w     {r4, r5, r6, r7, r8, sb, lr}
00124060  sub        sp, #0x5c
00124062  mov        r7, r0
00124064  mov        r8, r1
00124066  mov.w      sb, #0
0012406a  movs       r5, #1
0012406c  ldr        r6, [r7, #8]
0012406e  ldrb.w     r0, [r6, #0x78]
00124072  subs       r1, r0, #1
00124074  cmp        r1, #8
00124076  bhs        #0x124082
00124078  add.w      r0, r6, r0, lsl #3
0012407c  ldr        r4, [r0, #0x30]
0012407e  cmp        r4, r8
00124080  bne        #0x12409c
00124082  b          #0x124218
00124084  movs       r2, #1
00124086  mov        r1, r4
00124088  mov        r0, r7
0012408a  bl         #0x129e44
0012408e  adds       r4, r4, #1
00124090  cmp        r4, r0
00124092  beq        #0x12409a
00124094  mov.w      sb, #1
00124098  b          #0x1240a0
0012409a  mov        r4, r0
0012409c  cmp        r4, r8
0012409e  bne        #0x124084
001240a0  cmp.w      sb, #1
001240a4  bne        #0x124082
001240a6  add        r1, sp, #0x50
001240a8  mov        r0, r6
001240aa  bl         #0x1285ec
001240ae  movs       r2, #0
001240b0  movs       r1, #0x7c
001240b2  mov        r0, r7
001240b4  bl         #0x127728
001240b8  add        r1, sp, #0x44
001240ba  mov        r0, r6
001240bc  bl         #0x1285ec
001240c0  movs       r2, #0
001240c2  movs       r3, #0x2d
001240c4  mov        r1, r2
001240c6  mov        r0, r2
001240c8  bl         #0x1281e0
001240cc  mov        r8, r0
001240ce  mov        r0, r7
001240d0  bl         #0x1280d0
001240d4  mov        r1, r0
001240d6  cbz        r1, #0x1240de
001240d8  ldrb       r0, [r1]
001240da  cmp        r0, #0x85
001240dc  beq        #0x1240e2
001240de  movs       r5, #0
001240e0  b          #0x1241f2
001240e2  movs       r3, #0
001240e4  movs       r2, #0x20
001240e6  add        r0, sp, #0x24
001240e8  bl         #0x1281f6
001240ec  movs       r1, #0x6e
001240ee  mov        r0, r7
001240f0  bl         #0x127f7e
001240f4  mov        r1, r0
001240f6  cbz        r1, #0x124100
001240f8  ldrb       r0, [r1]
001240fa  cmp        r0, #0xc0
001240fc  beq        #0x124104
001240fe  b          #0x12410a
00124100  movs       r5, #0
00124102  b          #0x1241f2
00124104  ldrb       r0, [r1, #1]
00124106  cmp        r0, #1
00124108  beq        #0x1241f2
0012410a  movs       r3, #0
0012410c  movs       r2, #0x20
0012410e  add        r0, sp, #4
00124110  bl         #0x1281f6
00124114  ldrb       r0, [r6]
00124116  orr        r0, r0, #0x80
0012411a  strb       r0, [r6]
0012411c  movs       r0, #1
0012411e  strb.w     r0, [sp, #5]
00124122  movs       r2, #0
00124124  movs       r3, #0x2e
00124126  mov        r1, r2
00124128  mov        r0, r8
0012412a  bl         #0x1281e0
0012412e  movs       r2, #0x70
00124130  add        r1, sp, #0x24
00124132  movs       r0, #0
00124134  bl         #0x12808c
00124138  movs       r2, #0x73
0012413a  add        r1, sp, #4
0012413c  bl         #0x12808c
00124140  mov        sb, r0
00124142  ldrb.w     r0, [sp, #0x25]
00124146  subs       r0, r0, #1
00124148  uxth       r4, r0
0012414a  b          #0x12418a
0012414c  subs       r4, r4, #1
0012414e  uxth       r4, r4
00124150  movs       r2, #0
00124152  movs       r3, #0x2d
00124154  mov        r1, r2
00124156  mov        r0, r2
00124158  bl         #0x1281e0
0012415c  mov        r8, r0
0012415e  movs       r1, #0x6e
00124160  mov        r0, r7
00124162  bl         #0x127f7e
00124166  mov        r1, r0
00124168  cbz        r1, #0x124170
0012416a  ldrb       r0, [r1]
0012416c  cmp        r0, #0x80
0012416e  bhs        #0x124174
00124170  movs       r5, #0
00124172  b          #0x1241f2
00124174  movs       r2, #0x6e
00124176  mov        r0, sb
00124178  bl         #0x12808c
0012417c  mov        sb, r0
0012417e  movs       r2, #0
00124180  movs       r3, #0x2e
00124182  mov        r1, r2
00124184  mov        r0, r8
00124186  bl         #0x1281e0
0012418a  cmp        r4, #0
0012418c  bne        #0x12414c
0012418e  strh.w     sb, [sp, #0x26]
00124192  add        r1, sp, #0x44
00124194  mov        r0, r6
00124196  bl         #0x127f60
0012419a  movs       r2, #0
0012419c  movs       r3, #0x2d
0012419e  mov        r1, r2
001241a0  mov        r0, r2
001241a2  bl         #0x1281e0
001241a6  mov        r8, r0
001241a8  mov        r0, r7
001241aa  bl         #0x1280d0
001241ae  cbz        r0, #0x1241b6
001241b0  ldrb       r1, [r0]
001241b2  cmp        r1, #0x85
001241b4  beq        #0x1241ba
001241b6  movs       r5, #0
001241b8  b          #0x1241f2
001241ba  movs       r3, #0
001241bc  movs       r2, #0x20
001241be  add        r1, sp, #0x24
001241c0  bl         #0x1281f6
001241c4  movs       r1, #1
001241c6  mov        r0, r7
001241c8  bl         #0x127668
001241cc  movs       r1, #0x6e
001241ce  mov        r0, r7
001241d0  bl         #0x127f7e
001241d4  cbz        r0, #0x1241dc
001241d6  ldrb       r1, [r0]
001241d8  cmp        r1, #0xc0
001241da  beq        #0x1241e0
001241dc  movs       r5, #0
001241de  b          #0x1241f2
001241e0  movs       r3, #0
001241e2  movs       r2, #0x20
001241e4  add        r1, sp, #4
001241e6  bl         #0x1281f6
001241ea  movs       r1, #1
001241ec  mov        r0, r7
001241ee  bl         #0x127668
001241f2  movs       r2, #0
001241f4  movs       r3, #0x2e
001241f6  mov        r1, r2
001241f8  mov        r0, r8
001241fa  bl         #0x1281e0
001241fe  add        r1, sp, #0x44
00124200  mov        r0, r6
00124202  bl         #0x127f60
00124206  movs       r2, #0
00124208  movs       r1, #0x2f
0012420a  mov        r0, r7
0012420c  bl         #0x127728
00124210  add        r1, sp, #0x50
00124212  mov        r0, r6
00124214  bl         #0x127f60
00124218  cbz        r5, #0x124222
0012421a  movs       r0, #1
0012421c  add        sp, #0x5c
0012421e  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00124222  movs       r0, #0
00124224  b          #0x12421c
00124226  movs       r0, r0
00124228  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012422c  mov        sb, r0
0012422e  mov        r4, r1
00124230  mov        r5, r2
00124232  mov.w      r8, #0
00124236  mov        r6, r4
00124238  ldr        r0, [pc, #0x80]
0012423a  ldrb       r0, [r0]
0012423c  cmp        r0, #1
0012423e  bne        #0x124246
00124240  mov        r0, sb
00124242  bl         #0x12820c
00124246  cbz        r5, #0x124258
00124248  cbz        r4, #0x124258
0012424a  movs       r3, #0
0012424c  mov        r2, r5
0012424e  mov        r1, r4
00124250  mov        r0, sb
00124252  bl         #0x127830
00124256  b          #0x124284
00124258  b          #0x124280
0012425a  mov        r1, r6
0012425c  mov        r0, sb
0012425e  bl         #0x12756c
00124262  mov        r7, r0
00124264  movs       r3, #0
00124266  movs       r2, #1
00124268  mov        r1, r6
0012426a  mov        r0, sb
0012426c  bl         #0x127830
00124270  movs       r2, #0
00124272  mov        r1, r6
00124274  mov        r0, sb
00124276  bl         #0x127a44
0012427a  mov        r6, r7
0012427c  add.w      r8, r8, #1
00124280  cmp        r6, #0
00124282  bne        #0x12425a
00124284  cbz        r4, #0x124292
00124286  movs       r0, #1
00124288  ldr        r1, [pc, #0x30]
0012428a  strb       r0, [r1]
0012428c  movs       r0, #0
0012428e  ldr        r1, [pc, #0x30]
00124290  str        r0, [r1]
00124292  movs       r3, #0x12
00124294  mov.w      r2, #0x200
00124298  mov.w      r1, #0xa40000
0012429c  ldr        r0, [pc, #0x24]
0012429e  bl         #0x1281e0
001242a2  movs       r0, #1
001242a4  ldr        r1, [pc, #0x1c]
001242a6  strb       r0, [r1, #1]
001242a8  movs       r3, #0x13
001242aa  movs       r2, #0
001242ac  mov.w      r1, #0xa40000
001242b0  ldr        r0, [pc, #0x10]
001242b2  bl         #0x1281e0
001242b6  mov        r0, r8
001242b8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001242bc  stm        r0!, {r3}
001242be  movs       r2, r2
001242c0  .data      ; 08b8
001242c2  movs       r2, r2
001242c4  bkpt       #0
001242c6  movs       r2, r2
001242c8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001242cc  sub        sp, #0x30
001242ce  mov        r6, r0
001242d0  mov        r7, r1
001242d2  mov        r5, r2
001242d4  ldr.w      r8, [r6, #8]
001242d8  add        r1, sp, #0x24
001242da  mov        r0, r8
001242dc  bl         #0x1285ec
001242e0  mov        sb, r7
001242e2  cbz        r5, #0x1242f4
001242e4  movs       r3, #0x20
001242e6  add        r2, sp, #4
001242e8  mov        r1, r5
001242ea  mov        r0, r6
001242ec  bl         #0x127de4
001242f0  mov        r4, r0
001242f2  b          #0x12430a
001242f4  movs       r3, #0x2d
001242f6  movs       r2, #0
001242f8  mov        r1, r2
001242fa  mov        r0, r2
001242fc  bl         #0x1281e0
00124300  mov        sl, r0
00124302  mov        r0, r6
00124304  bl         #0x1280d0
00124308  mov        r4, r0
0012430a  cbnz       r4, #0x124322
0012430c  cbnz       r5, #0x12431a
0012430e  movs       r3, #0x2e
00124310  movs       r2, #0
00124312  mov        r1, r2
00124314  mov        r0, sl
00124316  bl         #0x1281e0
0012431a  movs       r0, #0
0012431c  add        sp, #0x30
0012431e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00124322  cbnz       r5, #0x12433c
00124324  movs       r3, #0
00124326  movs       r2, #0x20
00124328  mov        r1, r4
0012432a  add        r0, sp, #4
0012432c  bl         #0x1281f6
00124330  movs       r3, #0x2e
00124332  movs       r2, #0
00124334  mov        r1, r2
00124336  mov        r0, sl
00124338  bl         #0x1281e0
0012433c  movs       r3, #0x2d
0012433e  movs       r2, #0
00124340  mov        r1, r2
00124342  mov        r0, r2
00124344  bl         #0x1281e0
00124348  mov        sl, r0
0012434a  mov        r0, r6
0012434c  bl         #0x1280d0
00124350  mov        r4, r0
00124352  cbnz       r4, #0x12436a
00124354  movs       r0, #8
00124356  strb.w     r0, [r8, #1]
0012435a  movs       r3, #0x2e
0012435c  movs       r2, #0
0012435e  mov        r1, r2
00124360  mov        r0, sl
00124362  bl         #0x1281e0
00124366  movs       r0, #0
00124368  b          #0x12431c
0012436a  ldrb       r0, [r4]
0012436c  cmp        r0, #0x85
0012436e  bne        #0x124378
00124370  ldrb       r0, [r4, #4]
00124372  strb.w     r0, [sb]
00124376  b          #0x124388
00124378  movs       r3, #0x2e
0012437a  movs       r2, #0
0012437c  mov        r1, r2
0012437e  mov        r0, sl
00124380  bl         #0x1281e0
00124384  movs       r0, #0
00124386  b          #0x12431c
00124388  ldrb       r0, [r4]
0012438a  and        r0, r0, #0x7f
0012438e  strb       r0, [r4]
00124390  movs       r1, #1
00124392  mov        r0, r6
00124394  bl         #0x127668
00124398  b          #0x1243d8
0012439a  movs       r1, #0x6e
0012439c  mov        r0, r6
0012439e  bl         #0x127f7e
001243a2  mov        r4, r0
001243a4  cbz        r4, #0x1243b2
001243a6  ldrb       r0, [r4]
001243a8  cmp        r0, #0x80
001243aa  blt        #0x1243b2
001243ac  ldrb       r0, [r4]
001243ae  cmp        r0, #0x85
001243b0  bne        #0x1243b4
001243b2  b          #0x1243da
001243b4  ldrb       r0, [r4]
001243b6  cmp        r0, #0xc0
001243b8  bne        #0x1243c8
001243ba  movs       r3, #0
001243bc  movs       r2, #0x1f
001243be  adds       r1, r4, #1
001243c0  add.w      r0, sb, #1
001243c4  bl         #0x1281f6
001243c8  ldrb       r0, [r4]
001243ca  and        r0, r0, #0x7f
001243ce  strb       r0, [r4]
001243d0  movs       r1, #1
001243d2  mov        r0, r6
001243d4  bl         #0x127668
001243d8  b          #0x12439a
001243da  nop        
001243dc  movs       r3, #0x2e
001243de  movs       r2, #0
001243e0  mov        r1, r2
001243e2  mov        r0, sl
001243e4  bl         #0x1281e0
001243e8  add        r1, sp, #0x24
001243ea  mov        r0, r8
001243ec  bl         #0x127f60
001243f0  movs       r0, #1
001243f2  b          #0x12431c
001243f4  push       {r1, r2, r3, r4, r5, r6, r7, lr}
001243f6  mov        r5, r0
001243f8  mov        r6, r1
001243fa  ldr        r4, [r5, #8]
001243fc  mov        r1, sp
001243fe  mov        r0, r4
00124400  bl         #0x1285ec
00124404  ldr        r0, [r6, #0xc]
00124406  str        r0, [r4, #0x7c]
00124408  ldr        r0, [r6, #0x10]
0012440a  str.w      r0, [r4, #0x80]
0012440e  ldr        r1, [pc, #0x7c]
00124410  movs       r0, #0
00124412  str        r0, [r1]
00124414  movs       r2, #0
00124416  movs       r3, #0x2d
00124418  mov        r1, r2
0012441a  mov        r0, r2
0012441c  bl         #0x1281e0
00124420  mov        r6, r0
00124422  mov        r0, r5
00124424  bl         #0x1280d0
00124428  cbz        r0, #0x12445e
0012442a  ldrb       r1, [r0]
0012442c  and        r1, r1, #0x7f
00124430  strb       r1, [r0]
00124432  movs       r1, #1
00124434  mov        r0, r5
00124436  bl         #0x127668
0012443a  movs       r1, #0x6e
0012443c  mov        r0, r5
0012443e  bl         #0x127f7e
00124442  cbz        r0, #0x124472
00124444  ldrb       r1, [r0]
00124446  cmp        r1, #0x80
00124448  blo        #0x124472
0012444a  cmp        r1, #0x85
0012444c  beq        #0x124472
0012444e  and        r1, r1, #0x7f
00124452  strb       r1, [r0]
00124454  movs       r1, #1
00124456  mov        r0, r5
00124458  bl         #0x127668
0012445c  b          #0x12443a
0012445e  movs       r0, #8
00124460  strb       r0, [r4, #1]
00124462  movs       r2, #0
00124464  movs       r3, #0x2e
00124466  mov        r1, r2
00124468  mov        r0, r6
0012446a  bl         #0x1281e0
0012446e  movs       r0, #0
00124470  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
00124472  movs       r2, #0
00124474  movs       r3, #0x2e
00124476  mov        r1, r2
00124478  mov        r0, r6
0012447a  bl         #0x1281e0
0012447e  mov        r1, sp
00124480  mov        r0, r4
00124482  bl         #0x127f60
00124486  movs       r0, #1
00124488  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
0012448a  movs       r0, r0
0012448c  .data      ; 00c0
0012448e  movs       r2, r2
00124490  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124494  sub        sp, #0xa4
00124496  mov        sb, r1
00124498  mov        r4, r3
0012449a  ldr        r0, [sp, #0xa4]
0012449c  ldr        r5, [r0, #8]
0012449e  movs       r3, #1
001244a0  movs       r2, #0x20
001244a2  movs       r1, #0
001244a4  add        r0, sp, #0x68
001244a6  bl         #0x1281f6
001244aa  movs       r3, #1
001244ac  movs       r2, #0x20
001244ae  movs       r1, #0
001244b0  add        r0, sp, #0x48
001244b2  bl         #0x1281f6
001244b6  movs       r0, #0
001244b8  strb       r0, [r5, #1]
001244ba  movs       r0, #1
001244bc  str        r0, [sp, #0xa0]
001244be  movs       r0, #0
001244c0  str        r0, [sp, #0xc]
001244c2  str        r0, [sp]
001244c4  movs       r0, #1
001244c6  str        r0, [sp, #0x88]
001244c8  mov.w      sl, #0
001244cc  ldrh.w     r0, [sb]
001244d0  movw       r1, #0xfeff
001244d4  cmp        r0, r1
001244d6  bne        #0x124512
001244d8  mov.w      r8, #0
001244dc  b          #0x1244fa
001244de  add.w      r0, sb, #2
001244e2  ldrh.w     r0, [r0, r8, lsl #1]
001244e6  cbnz       r0, #0x1244ea
001244e8  b          #0x124500
001244ea  add.w      r0, sl, #1
001244ee  uxth.w     sl, r0
001244f2  add.w      r0, r8, #1
001244f6  uxth.w     r8, r0
001244fa  cmp.w      r8, #0xff
001244fe  blt        #0x1244de
00124500  nop        
00124502  add.w      r0, sl, #0xe
00124506  movs       r1, #0xf
00124508  sdiv       r0, r0, r1
0012450c  uxtb       r0, r0
0012450e  str        r0, [sp, #0x88]
00124510  b          #0x12451a
00124512  movs       r0, #0
00124514  add        sp, #0xb4
00124516  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012451a  ldr        r0, [pc, #0x360]
0012451c  ldrb       r0, [r0]
0012451e  cmp        r0, #1
00124520  bne        #0x124528
00124522  ldr        r0, [sp, #0xa4]
00124524  bl         #0x12820c
00124528  ldr        r0, [sp, #0x88]
0012452a  adds       r0, r0, #2
0012452c  uxtb       r1, r0
0012452e  ldr        r0, [sp, #0xa4]
00124530  bl         #0x1280f8
00124534  str        r0, [sp, #8]
00124536  ldr        r0, [sp, #8]
00124538  cbnz       r0, #0x12453e
0012453a  movs       r0, #0
0012453c  b          #0x124514
0012453e  ldr        r0, [sp, #0xac]
00124540  cmp        r0, #0x10
00124542  bne        #0x1245f4
00124544  add        r1, sp, #0x1c
00124546  mov        r0, r5
00124548  bl         #0x1285ec
0012454c  ldr        r0, [r5, #0x7c]
0012454e  adds       r0, r0, #1
00124550  ldr        r1, [pc, #0x32c]
00124552  str        r0, [r1]
00124554  ldr        r0, [sp, #0xa4]
00124556  bl         #0x127ae8
0012455a  str        r0, [sp, #0xc]
0012455c  ldr        r0, [sp, #0xc]
0012455e  cbnz       r0, #0x124564
00124560  movs       r0, #0
00124562  b          #0x124514
00124564  ldr        r1, [sp, #0xc]
00124566  ldr        r0, [sp, #0xa4]
00124568  bl         #0x128b40
0012456c  ldr        r0, [sp, #0xc]
0012456e  str        r0, [r5, #0x7c]
00124570  movs       r3, #1
00124572  mov        r2, r3
00124574  ldr        r1, [sp, #0xc]
00124576  ldr        r0, [sp, #0xa4]
00124578  bl         #0x127830
0012457c  add        r1, sp, #0x1c
0012457e  mov        r0, r5
00124580  bl         #0x127f60
00124584  movs       r0, #3
00124586  str        r0, [sp, #0xa0]
00124588  ldrh       r0, [r5, #0x10]
0012458a  lsls       r0, r0, #9
0012458c  str        r0, [sp]
0012458e  movs       r3, #0x2d
00124590  movs       r2, #0
00124592  mov        r1, r2
00124594  mov        r0, r2
00124596  bl         #0x1281e0
0012459a  str        r0, [sp, #0x94]
0012459c  movs       r3, #0x12
0012459e  mov.w      r2, #0x200
001245a2  mov.w      r1, #0xa00000
001245a6  ldr        r0, [pc, #0x2dc]
001245a8  bl         #0x1281e0
001245ac  ldr        r0, [pc, #0x2d4]
001245ae  str        r0, [sp, #4]
001245b0  ldr        r0, [pc, #0x2d4]
001245b2  ldr        r1, [r0]
001245b4  ldr        r0, [sp, #4]
001245b6  add.w      r0, r0, #0x1d0
001245ba  ldr        r2, [pc, #0x2d0]
001245bc  ldrb       r2, [r2]
001245be  str.w      r1, [r0, r2, lsl #2]
001245c2  ldr        r0, [pc, #0x2cc]
001245c4  ldrh       r1, [r0]
001245c6  ldr        r0, [sp, #4]
001245c8  add.w      r0, r0, #0x1f4
001245cc  ldr        r2, [pc, #0x2bc]
001245ce  ldrb       r2, [r2]
001245d0  str.w      r1, [r0, r2, lsl #2]
001245d4  movs       r3, #0x13
001245d6  movs       r2, #0
001245d8  mov.w      r1, #0xa00000
001245dc  ldr        r0, [pc, #0x2a4]
001245de  bl         #0x1281e0
001245e2  movs       r0, #0
001245e4  ldr        r1, [pc, #0x2ac]
001245e6  str        r0, [r1]
001245e8  movs       r3, #0x2e
001245ea  movs       r2, #0
001245ec  mov        r1, r2
001245ee  ldr        r0, [sp, #0x94]
001245f0  bl         #0x1281e0
001245f4  ldr        r0, [sp, #0xac]
001245f6  cmp        r0, #0x20
001245f8  bne        #0x124646
001245fa  ldr        r0, [r4, #8]
001245fc  cbz        r0, #0x124646
001245fe  ldrh       r0, [r5, #0x10]
00124600  ldr        r1, [r4, #8]
00124602  add.w      r0, r1, r0, lsl #9
00124606  subs       r0, r0, #1
00124608  ldrh       r1, [r5, #0x10]
0012460a  lsls       r1, r1, #9
0012460c  udiv       r0, r0, r1
00124610  str        r0, [sp, #0x10]
00124612  movs       r0, #0
00124614  str        r0, [r4, #4]
00124616  movs       r2, #0
00124618  mov        r1, r4
0012461a  ldr        r0, [sp, #0xa4]
0012461c  bl         #0x123cd4
00124620  str        r0, [sp, #0xc]
00124622  ldr        r0, [sp, #0xc]
00124624  cbnz       r0, #0x12462a
00124626  movs       r0, #0
00124628  b          #0x124514
0012462a  ldr        r1, [pc, #0x26c]
0012462c  ldr        r0, [sp, #0x10]
0012462e  str        r0, [r1]
00124630  ldr        r0, [r4, #8]
00124632  str        r0, [sp]
00124634  movs       r0, #1
00124636  str        r0, [r1, #4]
00124638  ldrb       r0, [r4]
0012463a  and        r0, r0, #0x80
0012463e  cbz        r0, #0x12464c
00124640  movs       r0, #3
00124642  str        r0, [sp, #0xa0]
00124644  b          #0x12464c
00124646  movs       r0, #0
00124648  ldr        r1, [pc, #0x24c]
0012464a  str        r0, [r1, #4]
0012464c  mov.w      fp, #0
00124650  mov        r8, fp
00124652  add.w      r0, sb, #2
00124656  str        r0, [sp, #0x9c]
00124658  b          #0x124684
0012465a  and        r0, fp, #1
0012465e  cbz        r0, #0x124666
00124660  mov.w      r0, #0x8000
00124664  b          #0x124668
00124666  movs       r0, #0
00124668  add.w      r1, r0, fp, asr #1
0012466c  ldr        r0, [sp, #0x9c]
0012466e  ldrb       r0, [r0]
00124670  add        r0, r1
00124672  uxth.w     fp, r0
00124676  add.w      r0, r8, #1
0012467a  uxth.w     r8, r0
0012467e  ldr        r0, [sp, #0x9c]
00124680  adds       r0, r0, #1
00124682  str        r0, [sp, #0x9c]
00124684  lsl.w      r0, sl, #1
00124688  cmp        r0, r8
0012468a  bgt        #0x12465a
0012468c  movs       r0, #0xc0
0012468e  strb.w     r0, [sp, #0x48]
00124692  ldr        r0, [sp, #0xa0]
00124694  strb.w     r0, [sp, #0x49]
00124698  and        r0, sl, #0xff
0012469c  strb.w     r0, [sp, #0x4b]
001246a0  strh.w     fp, [sp, #0x4c]
001246a4  ldr        r0, [sp, #0xc]
001246a6  str        r0, [sp, #0x5c]
001246a8  ldr        r0, [sp]
001246aa  str        r0, [sp, #0x50]
001246ac  ldr        r0, [sp]
001246ae  str        r0, [sp, #0x60]
001246b0  movs       r0, #0x85
001246b2  strb.w     r0, [sp, #0x68]
001246b6  ldr        r0, [sp, #0x88]
001246b8  adds       r0, r0, #1
001246ba  uxtb       r0, r0
001246bc  strb.w     r0, [sp, #0x69]
001246c0  ldr        r0, [sp, #0xac]
001246c2  strb.w     r0, [sp, #0x6c]
001246c6  movs       r3, #0x26
001246c8  movs       r2, #0
001246ca  mov        r1, r2
001246cc  add        r0, sp, #0x18
001246ce  bl         #0x1281e0
001246d2  movs       r3, #0x24
001246d4  movs       r2, #0
001246d6  mov        r1, r2
001246d8  add        r0, sp, #0x14
001246da  bl         #0x1281e0
001246de  ldrh.w     r0, [sp, #0x18]
001246e2  subw       r0, r0, #0x7bc
001246e6  lsls       r0, r0, #9
001246e8  ldrb.w     r1, [sp, #0x1a]
001246ec  orr.w      r0, r0, r1, lsl #5
001246f0  ldrb.w     r1, [sp, #0x1b]
001246f4  and        r1, r1, #0x1f
001246f8  orrs       r0, r1
001246fa  uxth       r0, r0
001246fc  str        r0, [sp, #0x90]
001246fe  ldrb.w     r1, [sp, #0x14]
00124702  lsls       r1, r1, #0xb
00124704  ldrb.w     r2, [sp, #0x15]
00124708  orr.w      r1, r1, r2, lsl #5
0012470c  ldrb.w     r0, [sp, #0x16]
00124710  add.w      r2, r0, r0, lsr #31
00124714  orr.w      r1, r1, r2, asr #1
00124718  uxth       r1, r1
0012471a  str        r1, [sp, #0x8c]
0012471c  ldr        r1, [sp, #0x8c]
0012471e  strh.w     r1, [sp, #0x70]
00124722  ldr        r0, [sp, #0x90]
00124724  strh.w     r0, [sp, #0x72]
00124728  ldr        r1, [sp, #0x8c]
0012472a  strh.w     r1, [sp, #0x74]
0012472e  ldr        r0, [sp, #0x90]
00124730  strh.w     r0, [sp, #0x76]
00124734  ldr        r1, [sp, #0x8c]
00124736  strh.w     r1, [sp, #0x78]
0012473a  ldr        r0, [sp, #0x90]
0012473c  strh.w     r0, [sp, #0x7a]
00124740  movs       r0, #0xd
00124742  strb.w     r0, [sp, #0x7c]
00124746  movs       r2, #0x70
00124748  add        r1, sp, #0x68
0012474a  movs       r0, #0
0012474c  bl         #0x12808c
00124750  mov        fp, r0
00124752  movs       r2, #0x73
00124754  add        r1, sp, #0x48
00124756  mov        r0, fp
00124758  bl         #0x12808c
0012475c  mov        fp, r0
0012475e  movs       r0, #0xc1
00124760  strb.w     r0, [sp, #0x28]
00124764  movs       r0, #0
00124766  strb.w     r0, [sp, #0x29]
0012476a  add.w      r0, sb, #2
0012476e  str        r0, [sp, #0x98]
00124770  mov        r7, sl
00124772  b          #0x1247b4
00124774  cmp        r7, #0xf
00124776  ble        #0x12477c
00124778  movs       r0, #0xf
0012477a  b          #0x12477e
0012477c  mov        r0, r7
0012477e  mov        r6, r0
00124780  movs       r3, #1
00124782  movs       r2, #0x1e
00124784  movs       r1, #0
00124786  add.w      r0, sp, #0x2a
0012478a  bl         #0x1281f6
0012478e  lsls       r2, r6, #1
00124790  movs       r3, #0
00124792  add.w      r0, sp, #0x2a
00124796  ldr        r1, [sp, #0x98]
00124798  bl         #0x1281f6
0012479c  ldr        r0, [sp, #0x98]
0012479e  add.w      r0, r0, r6, lsl #1
001247a2  str        r0, [sp, #0x98]
001247a4  subs       r0, r7, r6
001247a6  uxth       r7, r0
001247a8  movs       r2, #0x6e
001247aa  add        r1, sp, #0x28
001247ac  mov        r0, fp
001247ae  bl         #0x12808c
001247b2  mov        fp, r0
001247b4  lsls       r0, r7, #1
001247b6  cmp        r0, #0
001247b8  bgt        #0x124774
001247ba  strh.w     fp, [sp, #0x6a]
001247be  add        r1, sp, #0x1c
001247c0  mov        r0, r5
001247c2  bl         #0x1285ec
001247c6  add        r1, sp, #0x68
001247c8  ldr        r0, [sp, #0xa4]
001247ca  bl         #0x128062
001247ce  movs       r1, #0x6e
001247d0  ldr        r0, [sp, #0xa4]
001247d2  bl         #0x127f7e
001247d6  str        r0, [sp, #8]
001247d8  ldr        r0, [sp, #8]
001247da  cbnz       r0, #0x1247e0
001247dc  movs       r0, #0
001247de  b          #0x124514
001247e0  add        r1, sp, #0x48
001247e2  ldr        r0, [sp, #0xa4]
001247e4  bl         #0x128062
001247e8  add.w      r0, sb, #2
001247ec  str        r0, [sp, #0x98]
001247ee  mov        r7, sl
001247f0  b          #0x124840
001247f2  cmp        r7, #0xf
001247f4  ble        #0x1247fa
001247f6  movs       r0, #0xf
001247f8  b          #0x1247fc
001247fa  mov        r0, r7
001247fc  mov        r6, r0
001247fe  movs       r3, #1
00124800  movs       r2, #0x1e
00124802  movs       r1, #0
00124804  add.w      r0, sp, #0x2a
00124808  bl         #0x1281f6
0012480c  lsls       r2, r6, #1
0012480e  movs       r3, #0
00124810  add.w      r0, sp, #0x2a
00124814  ldr        r1, [sp, #0x98]
00124816  bl         #0x1281f6
0012481a  ldr        r0, [sp, #0x98]
0012481c  add.w      r0, r0, r6, lsl #1
00124820  str        r0, [sp, #0x98]
00124822  subs       r0, r7, r6
00124824  uxth       r7, r0
00124826  movs       r1, #0x6e
00124828  ldr        r0, [sp, #0xa4]
0012482a  bl         #0x127f7e
0012482e  str        r0, [sp, #8]
00124830  ldr        r0, [sp, #8]
00124832  cbnz       r0, #0x124838
00124834  movs       r0, #0
00124836  b          #0x124514
00124838  add        r1, sp, #0x28
0012483a  ldr        r0, [sp, #0xa4]
0012483c  bl         #0x128062
00124840  lsls       r0, r7, #1
00124842  cmp        r0, #0
00124844  bgt        #0x1247f2
00124846  add        r1, sp, #0x1c
00124848  mov        r0, r5
0012484a  bl         #0x127f60
0012484e  ldr        r0, [sp, #0xac]
00124850  cmp        r0, #0x20
00124852  bne        #0x124878
00124854  ldr        r0, [sp, #0x5c]
00124856  str        r0, [r4, #4]
00124858  ldr        r0, [r5, #0x7c]
0012485a  str        r0, [r4, #0xc]
0012485c  ldr.w      r0, [r5, #0x80]
00124860  str        r0, [r4, #0x10]
00124862  ldr        r0, [r4, #4]
00124864  str        r0, [r4, #0x14]
00124866  movs       r0, #0
00124868  str        r0, [r4, #0x18]
0012486a  str        r0, [r4, #0x1c]
0012486c  ldrh.w     r0, [sp, #0x72]
00124870  strh       r0, [r4, #0x20]
00124872  ldrh.w     r0, [sp, #0x70]
00124876  strh       r0, [r4, #0x22]
00124878  movs       r0, #1
0012487a  b          #0x124514
0012487c  stm        r0!, {r3}
0012487e  movs       r2, r2
00124880  add        r2, sp, #0x190
00124882  movs       r2, r2
00124884  add        r2, sp, #0x1a0
00124886  movs       r2, r2
00124888  .data      ; 08b8
0012488a  movs       r2, r2
0012488c  stm        r0!, {r0, r3}
0012488e  movs       r2, r2
00124890  .data      ; 24b8
00124892  movs       r2, r2
00124894  stm        r0!, {r2}
00124896  movs       r2, r2
00124898  .data      ; 1cb8
0012489a  movs       r2, r2
0012489c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001248a0  mov        r5, r0
001248a2  mov        r4, r1
001248a4  mov        r6, r2
001248a6  mov        r8, r3
001248a8  ldr.w      sb, [r5, #8]
001248ac  movs       r0, #0
001248ae  strb.w     r0, [sb, #0x84]
001248b2  mov        r3, r8
001248b4  mov        r2, r6
001248b6  mov        r1, r4
001248b8  mov        r0, r5
001248ba  bl         #0x126770
001248be  mov        r7, r0
001248c0  cmp        r7, #0
001248c2  ble        #0x1248ce
001248c4  cbnz       r6, #0x1248ce
001248c6  ldr        r0, [r4]
001248c8  bic        r0, r0, #0xff000000
001248cc  str        r0, [r4]
001248ce  mov        r0, r7
001248d0  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001248d4  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
001248d8  mov        sl, r0
001248da  mov        sb, r2
001248dc  ldr.w      r7, [sl, #8]
001248e0  movs       r4, #0
001248e2  movs       r6, #0
001248e4  cmp.w      sb, #2
001248e8  bhs        #0x1248f0
001248ea  movs       r0, #0
001248ec  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001248f0  cbz        r1, #0x12492e
001248f2  ldr        r0, [r1, #0x14]
001248f4  cbz        r0, #0x1248fc
001248f6  ldr        r2, [r1, #4]
001248f8  cmp        r2, sb
001248fa  bne        #0x124910
001248fc  ldrb       r0, [r1]
001248fe  orr        r0, r0, #0x80
00124902  strb       r0, [r1]
00124904  str.w      sb, [r1, #0x14]
00124908  str.w      sb, [r1, #4]
0012490c  mov        r0, sb
0012490e  b          #0x1248ec
00124910  ldrb       r5, [r1]
00124912  lsls       r3, r5, #0x18
00124914  bpl        #0x124954
00124916  adds       r3, r0, #1
00124918  cmp        r3, sb
0012491a  beq        #0x12492a
0012491c  mov        r6, r2
0012491e  subs       r4, r0, r2
00124920  adds       r4, r4, #1
00124922  and        r0, r5, #0x7f
00124926  strb       r0, [r1]
00124928  b          #0x124954
0012492a  str        r3, [r1, #0x14]
0012492c  b          #0x124954
0012492e  ldrb       r1, [r7]
00124930  lsls       r0, r1, #0x18
00124932  bpl        #0x124954
00124934  ldr        r0, [r7, #0x7c]
00124936  adds       r0, r0, #1
00124938  cmp        r0, sb
0012493a  beq        #0x124952
0012493c  ldrb.w     r0, [r7, #0x78]
00124940  add.w      r0, r7, r0, lsl #3
00124944  ldr        r6, [r0, #0x30]
00124946  ldr        r0, [r7, #0x18]
00124948  subs       r4, r0, r6
0012494a  and        r0, r1, #0x7f
0012494e  strb       r0, [r7]
00124950  b          #0x124954
00124952  str        r0, [r7, #0x7c]
00124954  ldr.w      fp, [pc, #0x90]
00124958  b          #0x1249e0
0012495a  movs       r2, #0
0012495c  movs       r3, #0x2d
0012495e  mov        r1, r2
00124960  mov        r0, r2
00124962  bl         #0x1281e0
00124966  str        r0, [sp, #4]
00124968  lsls       r0, r6, #2
0012496a  ldr        r1, [r7, #0x14]
0012496c  add.w      r1, r1, r0, lsr #9
00124970  ubfx       r5, r0, #0, #9
00124974  ldr        r0, [r7, #4]
00124976  add.w      r8, r0, r1
0012497a  ldr.w      r0, [fp]
0012497e  cmp        r0, r8
00124980  beq        #0x12499c
00124982  ldr.w      ip, [pc, #0x6c]
00124986  str.w      sl, [sp]
0012498a  movs       r3, #0
0012498c  ldr.w      ip, [ip]
00124990  movs       r2, #1
00124992  ldr        r1, [pc, #0x58]
00124994  mov        r0, r8
00124996  blx        ip
00124998  str.w      r8, [fp]
0012499c  movs       r0, #0x80
0012499e  sub.w      r1, r0, r5, lsr #2
001249a2  cmp        r1, r4
001249a4  bls        #0x1249a8
001249a6  mov        r1, r4
001249a8  subs       r4, r4, r1
001249aa  movs       r0, #0
001249ac  ldr        r2, [pc, #0x3c]
001249ae  b          #0x1249ba
001249b0  adds       r3, r6, #1
001249b2  str        r3, [r2, r5]
001249b4  adds       r5, r5, #4
001249b6  adds       r0, r0, #1
001249b8  adds       r6, r6, #1
001249ba  cmp        r0, r1
001249bc  blo        #0x1249b0
001249be  ldr        r5, [pc, #0x30]
001249c0  str.w      sl, [sp]
001249c4  movs       r3, #1
001249c6  ldr        r5, [r5]
001249c8  mov        r2, r3
001249ca  ldr        r1, [pc, #0x20]
001249cc  mov        r0, r8
001249ce  blx        r5
001249d0  str.w      r8, [fp]
001249d4  movs       r2, #0
001249d6  movs       r3, #0x2e
001249d8  mov        r1, r2
001249da  ldr        r0, [sp, #4]
001249dc  bl         #0x1281e0
001249e0  cmp        r4, #0
001249e2  bne        #0x12495a
001249e4  mov        r0, sb
001249e6  b          #0x1248ec
001249e8  stm        r0!, {r2}
001249ea  movs       r2, r2
001249ec  add        r2, sp, #0x1a0
001249ee  movs       r2, r2
001249f0  stm        r0!, {r2, r4}
001249f2  movs       r2, r2
001249f4  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001249f8  mov        r4, r0
001249fa  mov        r7, r1
001249fc  mov        r8, r2
001249fe  mov        sb, r3
00124a00  movs       r3, #0x2d
00124a02  movs       r2, #0
00124a04  mov        r1, r2
00124a06  mov        r0, r2
00124a08  bl         #0x1281e0
00124a0c  mov        r6, r0
00124a0e  ldr        r5, [r4, #8]
00124a10  movs       r0, #0
00124a12  strb       r0, [r5]
00124a14  ldr        r1, [pc, #0x14]
00124a16  str        r0, [r1]
00124a18  movs       r3, #0x2e
00124a1a  movs       r2, #0
00124a1c  mov        r1, r2
00124a1e  mov        r0, r6
00124a20  bl         #0x1281e0
00124a24  movs       r0, #0
00124a26  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00124a2a  movs       r0, r0
00124a2c  .data      ; 00c0
00124a2e  movs       r2, r2
00124a30  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124a34  sub        sp, #0x34
00124a36  mov        r8, r0
00124a38  mov        r4, r1
00124a3a  ldr.w      sb, [r8, #8]
00124a3e  movs       r0, #0
00124a40  strb.w     r0, [sb, #1]
00124a44  mov        sl, r0
00124a46  movs       r7, #0
00124a48  add        r1, sp, #8
00124a4a  mov        r0, sb
00124a4c  bl         #0x1285ec
00124a50  movs       r0, #0xe0
00124a52  strb.w     r0, [sb, #0x84]
00124a56  cbz        r4, #0x124ab2
00124a58  ldrh       r0, [r4]
00124a5a  movw       r1, #0xfeff
00124a5e  cmp        r0, r1
00124a60  bne        #0x124a7e
00124a62  movs       r6, #0
00124a64  b          #0x124a78
00124a66  adds       r0, r4, #2
00124a68  ldrh.w     r0, [r0, r6, lsl #1]
00124a6c  cbnz       r0, #0x124a70
00124a6e  b          #0x124a7c
00124a70  adds       r0, r7, #1
00124a72  uxtb       r7, r0
00124a74  adds       r0, r6, #1
00124a76  uxtb       r6, r0
00124a78  cmp        r6, #0xff
00124a7a  blt        #0x124a66
00124a7c  b          #0x124a86
00124a7e  movs       r0, #0
00124a80  add        sp, #0x34
00124a82  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124a86  cmp        r7, #0xb
00124a88  ble        #0x124a8c
00124a8a  movs       r7, #0xb
00124a8c  movs       r0, #0x83
00124a8e  strb.w     r0, [sp, #0x14]
00124a92  strb.w     r7, [sp, #0x15]
00124a96  movs       r3, #1
00124a98  movs       r2, #0x1e
00124a9a  movs       r1, #0
00124a9c  add.w      r0, sp, #0x16
00124aa0  bl         #0x1281f6
00124aa4  lsls       r2, r7, #1
00124aa6  movs       r3, #0
00124aa8  adds       r1, r4, #2
00124aaa  add.w      r0, sp, #0x16
00124aae  bl         #0x1281f6
00124ab2  b          #0x124aec
00124ab4  movs       r3, #0x2d
00124ab6  movs       r2, #0
00124ab8  mov        r1, r2
00124aba  mov        r0, r2
00124abc  bl         #0x1281e0
00124ac0  mov        fp, r0
00124ac2  movs       r1, #0x6e
00124ac4  mov        r0, r8
00124ac6  bl         #0x127f7e
00124aca  mov        r5, r0
00124acc  cbz        r5, #0x124ad2
00124ace  ldrb       r0, [r5]
00124ad0  cbnz       r0, #0x124ad4
00124ad2  b          #0x124aee
00124ad4  ldrb       r0, [r5]
00124ad6  cmp        r0, #0x83
00124ad8  bne        #0x124ae0
00124ada  mov.w      sl, #1
00124ade  b          #0x124aee
00124ae0  movs       r3, #0x2e
00124ae2  movs       r2, #0
00124ae4  mov        r1, r2
00124ae6  mov        r0, fp
00124ae8  bl         #0x1281e0
00124aec  b          #0x124ab4
00124aee  nop        
00124af0  movs       r3, #0x2e
00124af2  movs       r2, #0
00124af4  mov        r1, r2
00124af6  mov        r0, fp
00124af8  bl         #0x1281e0
00124afc  cbnz       r4, #0x124b14
00124afe  add        r1, sp, #8
00124b00  mov        r0, sb
00124b02  bl         #0x127f60
00124b06  cmp.w      sl, #1
00124b0a  bne        #0x124b10
00124b0c  movs       r0, #1
00124b0e  b          #0x124a80
00124b10  movs       r0, #0
00124b12  b          #0x124a80
00124b14  cmp.w      sl, #0
00124b18  bne        #0x124b44
00124b1a  movs       r3, #0x2d
00124b1c  movs       r2, #0
00124b1e  mov        r1, r2
00124b20  mov        r0, r2
00124b22  bl         #0x1281e0
00124b26  mov        fp, r0
00124b28  movs       r1, #1
00124b2a  mov        r0, r8
00124b2c  bl         #0x1280f8
00124b30  mov        r5, r0
00124b32  movs       r3, #0x2e
00124b34  movs       r2, #0
00124b36  mov        r1, r2
00124b38  mov        r0, fp
00124b3a  bl         #0x1281e0
00124b3e  cbnz       r5, #0x124b44
00124b40  movs       r0, #0
00124b42  b          #0x124a80
00124b44  add        r1, sp, #0x14
00124b46  mov        r0, r8
00124b48  bl         #0x128062
00124b4c  movs       r3, #2
00124b4e  movs       r2, #0
00124b50  mov        r1, r2
00124b52  mov        r0, r2
00124b54  ldr.w      ip, [pc, #0x18]
00124b58  str.w      r8, [sp]
00124b5c  ldr.w      ip, [ip]
00124b60  blx        ip
00124b62  add        r1, sp, #8
00124b64  mov        r0, sb
00124b66  bl         #0x127f60
00124b6a  movs       r0, #1
00124b6c  b          #0x124a80
00124b6e  movs       r0, r0
00124b70  stm        r0!, {r2, r4}
00124b72  movs       r2, r2
00124b74  cmp        r2, #0
00124b76  beq        #0x124b88
00124b78  ldr        r0, [r2, #8]
00124b7a  cmp        r0, r1
00124b7c  bls        #0x124b88
00124b7e  subs       r0, r0, r1
00124b80  str        r0, [r2, #8]
00124b82  str        r0, [r2, #0x1c]
00124b84  movs       r0, #1
00124b86  bx         lr
00124b88  movs       r0, #0
00124b8a  bx         lr
00124b8c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124b90  sub        sp, #0xc
00124b92  mov        fp, r0
00124b94  mov        r7, r1
00124b96  mov        r8, r2
00124b98  mov.w      sl, #0
00124b9c  ldr.w      r4, [fp, #8]
00124ba0  movs       r0, #0
00124ba2  strb       r0, [r4, #1]
00124ba4  mov        sb, r8
00124ba6  ldrb.w     r1, [sb, #2]
00124baa  ldrb.w     r0, [r4, #0x78]
00124bae  cmp        r1, r0
00124bb0  beq        #0x124bba
00124bb2  movs       r0, #0
00124bb4  add        sp, #0x1c
00124bb6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124bba  and        r0, r7, #0x80000000
00124bbe  cbnz       r0, #0x124bc4
00124bc0  movs       r6, #0x80
00124bc2  b          #0x124bc6
00124bc4  movs       r6, #0x81
00124bc6  bic        sl, r7, #0x80000000
00124bca  mov        r1, sp
00124bcc  mov        r0, r4
00124bce  bl         #0x1285ec
00124bd2  cmp.w      sl, #0
00124bd6  bne        #0x124c08
00124bd8  cmp        r6, #0x80
00124bda  bne        #0x124bec
00124bdc  movs       r2, #0
00124bde  movs       r1, #0x82
00124be0  mov        r0, fp
00124be2  ldr        r3, [sp, #0x18]
00124be4  bl         #0x1271f8
00124be8  mov        r5, r0
00124bea  b          #0x124bfa
00124bec  movs       r2, #0
00124bee  movs       r1, #0x83
00124bf0  mov        r0, fp
00124bf2  ldr        r3, [sp, #0x18]
00124bf4  bl         #0x1271f8
00124bf8  mov        r5, r0
00124bfa  cbnz       r5, #0x124c08
00124bfc  mov        r1, sp
00124bfe  mov        r0, r4
00124c00  bl         #0x127f60
00124c04  movs       r0, #0
00124c06  b          #0x124bb4
00124c08  b          #0x124c2a
00124c0a  movs       r2, #0
00124c0c  mov        r1, r6
00124c0e  mov        r0, fp
00124c10  ldr        r3, [sp, #0x18]
00124c12  bl         #0x1271f8
00124c16  mov        r5, r0
00124c18  cbnz       r5, #0x124c26
00124c1a  mov        r1, sp
00124c1c  mov        r0, r4
00124c1e  bl         #0x127f60
00124c22  movs       r0, #0
00124c24  b          #0x124bb4
00124c26  sub.w      sl, sl, #1
00124c2a  cmp.w      sl, #0
00124c2e  bne        #0x124c0a
00124c30  ldr        r0, [r4, #0x7c]
00124c32  str.w      r0, [sb, #0xc]
00124c36  ldr.w      r0, [r4, #0x80]
00124c3a  str.w      r0, [sb, #0x10]
00124c3e  mov        r0, r5
00124c40  b          #0x124bb4
00124c42  movs       r0, r0
00124c44  push       {r4, lr}
00124c46  mov        r3, r0
00124c48  movs       r0, #0
00124c4a  ldr        r4, [pc, #4]
00124c4c  str        r0, [r4]
00124c4e  pop        {r4, pc}
00124c50  .data      ; 00c0
00124c52  movs       r2, r2
00124c54  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124c58  sub        sp, #0x3c
00124c5a  mov        r8, r1
00124c5c  mov        r7, r2
00124c5e  mov        sb, r3
00124c60  ldr        r0, [sp, #0x3c]
00124c62  ldr        r5, [r0, #8]
00124c64  movs       r0, #0
00124c66  strb       r0, [r5, #1]
00124c68  add        r1, sp, #0x2c
00124c6a  mov        r0, r5
00124c6c  bl         #0x1285ec
00124c70  movs       r3, #1
00124c72  movs       r2, #0x20
00124c74  movs       r1, #0
00124c76  add        r0, sp, #4
00124c78  bl         #0x1281f6
00124c7c  cmp.w      sb, #1
00124c80  bne        #0x124cec
00124c82  mov        sl, r7
00124c84  subs.w     r7, sl, #0
00124c88  beq        #0x124c9a
00124c8a  movs       r3, #0x20
00124c8c  add        r2, sp, #4
00124c8e  mov        r1, sl
00124c90  ldr        r0, [sp, #0x3c]
00124c92  bl         #0x127de4
00124c96  mov        r4, r0
00124c98  b          #0x124cec
00124c9a  movs       r3, #0x2d
00124c9c  movs       r2, #0
00124c9e  mov        r1, r2
00124ca0  mov        r0, r2
00124ca2  bl         #0x1281e0
00124ca6  str        r0, [sp, #0x24]
00124ca8  ldr        r0, [sp, #0x3c]
00124caa  bl         #0x1280d0
00124cae  mov        r4, r0
00124cb0  cbz        r4, #0x124cb8
00124cb2  ldrb       r0, [r4]
00124cb4  cmp        r0, #0x85
00124cb6  beq        #0x124cd4
00124cb8  movs       r3, #0x2e
00124cba  movs       r2, #0
00124cbc  mov        r1, r2
00124cbe  ldr        r0, [sp, #0x24]
00124cc0  bl         #0x1281e0
00124cc4  add        r1, sp, #0x2c
00124cc6  mov        r0, r5
00124cc8  bl         #0x127f60
00124ccc  movs       r0, #0
00124cce  add        sp, #0x4c
00124cd0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124cd4  movs       r3, #0
00124cd6  movs       r2, #0x20
00124cd8  mov        r1, r4
00124cda  add        r0, sp, #4
00124cdc  bl         #0x1281f6
00124ce0  movs       r3, #0x2e
00124ce2  movs       r2, #0
00124ce4  mov        r1, r2
00124ce6  ldr        r0, [sp, #0x24]
00124ce8  bl         #0x1281e0
00124cec  cmp.w      sb, #0
00124cf0  bne        #0x124d5e
00124cf2  mov        r6, r7
00124cf4  cbnz       r6, #0x124cfe
00124cf6  movs       r0, #0x19
00124cf8  strb       r0, [r5, #1]
00124cfa  movs       r0, #0
00124cfc  b          #0x124cce
00124cfe  add        r1, sp, #0x2c
00124d00  mov        r0, r5
00124d02  bl         #0x1285ec
00124d06  ldr        r0, [r6, #0xc]
00124d08  str        r0, [r5, #0x7c]
00124d0a  ldr        r0, [r6, #0x10]
00124d0c  str.w      r0, [r5, #0x80]
00124d10  movs       r3, #0x2d
00124d12  movs       r2, #0
00124d14  mov        r1, r2
00124d16  mov        r0, r2
00124d18  bl         #0x1281e0
00124d1c  str        r0, [sp, #0x24]
00124d1e  ldr        r0, [sp, #0x3c]
00124d20  bl         #0x1280d0
00124d24  mov        r4, r0
00124d26  cbz        r4, #0x124d2e
00124d28  ldrb       r0, [r4]
00124d2a  cmp        r0, #0x85
00124d2c  beq        #0x124d46
00124d2e  add        r1, sp, #0x2c
00124d30  mov        r0, r5
00124d32  bl         #0x127f60
00124d36  movs       r3, #0x2e
00124d38  movs       r2, #0
00124d3a  mov        r1, r2
00124d3c  ldr        r0, [sp, #0x24]
00124d3e  bl         #0x1281e0
00124d42  movs       r0, #0
00124d44  b          #0x124cce
00124d46  movs       r3, #0
00124d48  movs       r2, #0x20
00124d4a  mov        r1, r4
00124d4c  add        r0, sp, #4
00124d4e  bl         #0x1281f6
00124d52  movs       r3, #0x2e
00124d54  movs       r2, #0
00124d56  mov        r1, r2
00124d58  ldr        r0, [sp, #0x24]
00124d5a  bl         #0x1281e0
00124d5e  cmp.w      r8, #0
00124d62  bne        #0x124d6a
00124d64  ldrb.w     fp, [sp, #8]
00124d68  b          #0x124eaa
00124d6a  ldrb.w     r0, [sp, #8]
00124d6e  orr.w      r0, r0, r8
00124d72  strb.w     r0, [sp, #8]
00124d76  movs       r3, #0x2d
00124d78  movs       r2, #0
00124d7a  mov        r1, r2
00124d7c  mov        r0, r2
00124d7e  bl         #0x1281e0
00124d82  str        r0, [sp, #0x24]
00124d84  movs       r1, #0x6e
00124d86  ldr        r0, [sp, #0x3c]
00124d88  bl         #0x127f7e
00124d8c  mov        r4, r0
00124d8e  cbz        r4, #0x124d96
00124d90  ldrb       r0, [r4]
00124d92  cmp        r0, #0xc0
00124d94  beq        #0x124dae
00124d96  add        r1, sp, #0x2c
00124d98  mov        r0, r5
00124d9a  bl         #0x127f60
00124d9e  movs       r3, #0x2e
00124da0  movs       r2, #0
00124da2  mov        r1, r2
00124da4  ldr        r0, [sp, #0x24]
00124da6  bl         #0x1281e0
00124daa  movs       r0, #0
00124dac  b          #0x124cce
00124dae  movs       r2, #0x70
00124db0  add        r1, sp, #4
00124db2  movs       r0, #0
00124db4  bl         #0x12808c
00124db8  str        r0, [sp, #0x38]
00124dba  movs       r2, #0x73
00124dbc  mov        r1, r4
00124dbe  ldr        r0, [sp, #0x38]
00124dc0  bl         #0x12808c
00124dc4  str        r0, [sp, #0x38]
00124dc6  movs       r3, #0x2e
00124dc8  movs       r2, #0
00124dca  mov        r1, r2
00124dcc  ldr        r0, [sp, #0x24]
00124dce  bl         #0x1281e0
00124dd2  ldrb.w     r0, [sp, #5]
00124dd6  subs       r0, r0, #1
00124dd8  uxtb       r0, r0
00124dda  str        r0, [sp, #0x28]
00124ddc  b          #0x124e36
00124dde  ldr        r0, [sp, #0x28]
00124de0  subs       r0, r0, #1
00124de2  uxtb       r0, r0
00124de4  str        r0, [sp, #0x28]
00124de6  movs       r3, #0x2d
00124de8  movs       r2, #0
00124dea  mov        r1, r2
00124dec  mov        r0, r2
00124dee  bl         #0x1281e0
00124df2  str        r0, [sp, #0x24]
00124df4  movs       r1, #0x6e
00124df6  ldr        r0, [sp, #0x3c]
00124df8  bl         #0x127f7e
00124dfc  mov        r4, r0
00124dfe  cbz        r4, #0x124e06
00124e00  ldrb       r0, [r4]
00124e02  cmp        r0, #0x80
00124e04  bge        #0x124e1e
00124e06  add        r1, sp, #0x2c
00124e08  mov        r0, r5
00124e0a  bl         #0x127f60
00124e0e  movs       r3, #0x2e
00124e10  movs       r2, #0
00124e12  mov        r1, r2
00124e14  ldr        r0, [sp, #0x24]
00124e16  bl         #0x1281e0
00124e1a  movs       r0, #0
00124e1c  b          #0x124cce
00124e1e  movs       r2, #0x6e
00124e20  mov        r1, r4
00124e22  ldr        r0, [sp, #0x38]
00124e24  bl         #0x12808c
00124e28  str        r0, [sp, #0x38]
00124e2a  movs       r3, #0x2e
00124e2c  movs       r2, #0
00124e2e  mov        r1, r2
00124e30  ldr        r0, [sp, #0x24]
00124e32  bl         #0x1281e0
00124e36  ldr        r0, [sp, #0x28]
00124e38  cmp        r0, #0
00124e3a  bgt        #0x124dde
00124e3c  ldr        r0, [sp, #0x38]
00124e3e  strh.w     r0, [sp, #6]
00124e42  movs       r3, #0x2d
00124e44  movs       r2, #0
00124e46  mov        r1, r2
00124e48  mov        r0, r2
00124e4a  bl         #0x1281e0
00124e4e  str        r0, [sp, #0x24]
00124e50  cmp.w      sb, #0
00124e54  bne        #0x124e60
00124e56  ldr        r0, [r6, #0xc]
00124e58  str        r0, [r5, #0x7c]
00124e5a  ldr        r0, [r6, #0x10]
00124e5c  str.w      r0, [r5, #0x80]
00124e60  ldr        r0, [sp, #0x3c]
00124e62  bl         #0x1280d0
00124e66  mov        r4, r0
00124e68  cbz        r4, #0x124e70
00124e6a  ldrb       r0, [r4]
00124e6c  cmp        r0, #0x85
00124e6e  beq        #0x124e88
00124e70  add        r1, sp, #0x2c
00124e72  mov        r0, r5
00124e74  bl         #0x127f60
00124e78  movs       r3, #0x2e
00124e7a  movs       r2, #0
00124e7c  mov        r1, r2
00124e7e  ldr        r0, [sp, #0x24]
00124e80  bl         #0x1281e0
00124e84  movs       r0, #0
00124e86  b          #0x124cce
00124e88  movs       r3, #0
00124e8a  movs       r2, #0x20
00124e8c  add        r1, sp, #4
00124e8e  mov        r0, r4
00124e90  bl         #0x1281f6
00124e94  movs       r1, #1
00124e96  ldr        r0, [sp, #0x3c]
00124e98  bl         #0x127668
00124e9c  movs       r3, #0x2e
00124e9e  movs       r2, #0
00124ea0  mov        r1, r2
00124ea2  ldr        r0, [sp, #0x24]
00124ea4  bl         #0x1281e0
00124ea8  mov        fp, r8
00124eaa  add        r1, sp, #0x2c
00124eac  mov        r0, r5
00124eae  bl         #0x127f60
00124eb2  mov        r0, fp
00124eb4  b          #0x124cce
00124eb6  movs       r0, r0
00124eb8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124ebc  sub        sp, #0x64
00124ebe  mov        r7, r0
00124ec0  mov        r4, r1
00124ec2  ldrb       r0, [r4]
00124ec4  and        r0, r0, #0x7f
00124ec8  cmp        r0, #2
00124eca  beq        #0x124ed6
00124ecc  ldrb       r0, [r4]
00124ece  and        r0, r0, #0x7f
00124ed2  cmp        r0, #4
00124ed4  bne        #0x124fd4
00124ed6  ldr        r0, [r4, #8]
00124ed8  cmp        r0, #0
00124eda  beq        #0x124fd4
00124edc  ldr        r6, [r7, #8]
00124ede  add        r1, sp, #0xc
00124ee0  mov        r0, r6
00124ee2  bl         #0x1285ec
00124ee6  ldr        r0, [r4, #0xc]
00124ee8  str        r0, [r6, #0x7c]
00124eea  ldr        r0, [r4, #0x10]
00124eec  str.w      r0, [r6, #0x80]
00124ef0  movs       r0, #0
00124ef2  ldr        r1, [pc, #0x3cc]
00124ef4  str        r0, [r1]
00124ef6  movs       r3, #0x2d
00124ef8  movs       r2, #0
00124efa  mov        r1, r2
00124efc  mov        r0, r2
00124efe  bl         #0x1281e0
00124f02  str        r0, [sp, #8]
00124f04  mov        r0, r7
00124f06  bl         #0x1280d0
00124f0a  mov        r5, r0
00124f0c  ldr        r0, [sp, #0xc]
00124f0e  str        r0, [r6, #0x7c]
00124f10  ldr        r0, [sp, #0x10]
00124f12  str.w      r0, [r6, #0x80]
00124f16  cbz        r5, #0x124f1e
00124f18  ldrb       r0, [r5]
00124f1a  cmp        r0, #0x7f
00124f1c  bgt        #0x124f66
00124f1e  movs       r3, #0x12
00124f20  mov.w      r2, #0x200
00124f24  mov.w      r1, #0xa00000
00124f28  ldr        r0, [pc, #0x398]
00124f2a  bl         #0x1281e0
00124f2e  ldr.w      fp, [pc, #0x394]
00124f32  add.w      r0, fp, #0x1d0
00124f36  ldr        r1, [pc, #0x390]
00124f38  ldrb       r1, [r1]
00124f3a  ldr.w      r0, [r0, r1, lsl #2]
00124f3e  ldr        r1, [pc, #0x38c]
00124f40  str        r0, [r1]
00124f42  add.w      r0, fp, #0x1f4
00124f46  ldr        r1, [pc, #0x380]
00124f48  ldrb       r1, [r1]
00124f4a  ldrh.w     r0, [r0, r1, lsl #2]
00124f4e  ldr        r1, [pc, #0x380]
00124f50  strh       r0, [r1]
00124f52  movs       r0, #0
00124f54  ldr        r1, [pc, #0x37c]
00124f56  str        r0, [r1]
00124f58  movs       r3, #0x2e
00124f5a  movs       r2, #0
00124f5c  mov        r1, r2
00124f5e  ldr        r0, [sp, #8]
00124f60  bl         #0x1281e0
00124f64  b          #0x12527e
00124f66  movs       r3, #0x2e
00124f68  movs       r2, #0
00124f6a  mov        r1, r2
00124f6c  ldr        r0, [sp, #8]
00124f6e  bl         #0x1281e0
00124f72  ldr        r0, [pc, #0x364]
00124f74  ldrb       r0, [r0]
00124f76  cmp        r0, #5
00124f78  beq        #0x124f8c
00124f7a  ldr        r0, [pc, #0x35c]
00124f7c  ldrb       r0, [r0]
00124f7e  cbz        r0, #0x124f8c
00124f80  movs       r0, #1
00124f82  ldr        r1, [pc, #0x354]
00124f84  strb       r0, [r1]
00124f86  movs       r0, #2
00124f88  ldr        r1, [pc, #0x350]
00124f8a  str        r0, [r1]
00124f8c  movs       r2, #0
00124f8e  mov        r1, r4
00124f90  mov        r0, r7
00124f92  bl         #0x123cd4
00124f96  cmp        r0, #0
00124f98  beq        #0x125098
00124f9a  ldr        r0, [r4, #0xc]
00124f9c  str        r0, [r6, #0x7c]
00124f9e  ldr        r0, [r4, #0x10]
00124fa0  str.w      r0, [r6, #0x80]
00124fa4  movs       r0, #0
00124fa6  ldr        r1, [pc, #0x318]
00124fa8  str        r0, [r1]
00124faa  movs       r3, #0x2d
00124fac  movs       r2, #0
00124fae  mov        r1, r2
00124fb0  mov        r0, r2
00124fb2  bl         #0x1281e0
00124fb6  str        r0, [sp, #8]
00124fb8  ldrb.w     r0, [r6, #0x78]
00124fbc  cmp        r0, #0
00124fbe  ble        #0x124fc6
00124fc0  movs       r0, #0
00124fc2  strb.w     r0, [r6, #0x84]
00124fc6  movs       r1, #0x6e
00124fc8  mov        r0, r7
00124fca  bl         #0x127f7e
00124fce  mov        r5, r0
00124fd0  cbz        r5, #0x124fdc
00124fd2  b          #0x124fd6
00124fd4  b          #0x12527c
00124fd6  ldrb       r0, [r5]
00124fd8  cmp        r0, #0xc0
00124fda  beq        #0x124ff8
00124fdc  add        r1, sp, #0xc
00124fde  mov        r0, r6
00124fe0  bl         #0x127f60
00124fe4  movs       r3, #0x2e
00124fe6  movs       r2, #0
00124fe8  mov        r1, r2
00124fea  ldr        r0, [sp, #8]
00124fec  bl         #0x1281e0
00124ff0  movs       r0, #0
00124ff2  add        sp, #0x64
00124ff4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124ff8  movs       r3, #0
00124ffa  movs       r2, #0x20
00124ffc  mov        r1, r5
00124ffe  add        r0, sp, #0x18
00125000  bl         #0x1281f6
00125004  movs       r3, #0x2e
00125006  movs       r2, #0
00125008  mov        r1, r2
0012500a  ldr        r0, [sp, #8]
0012500c  bl         #0x1281e0
00125010  ldr        r0, [sp, #0x30]
00125012  ldr        r1, [r4, #8]
00125014  cmp        r0, r1
00125016  beq        #0x125114
00125018  ldrb       r0, [r4]
0012501a  and        r0, r0, #0x80
0012501e  cmp        r0, #0x80
00125020  bne        #0x125026
00125022  movs       r0, #3
00125024  b          #0x125028
00125026  movs       r0, #1
00125028  strb.w     r0, [sp, #0x19]
0012502c  ldr        r0, [r4, #4]
0012502e  str        r0, [sp, #0x2c]
00125030  ldr        r0, [r4, #8]
00125032  str        r0, [sp, #0x20]
00125034  movs       r0, #0
00125036  str        r0, [sp, #0x24]
00125038  ldr        r0, [r4, #8]
0012503a  str        r0, [sp, #0x30]
0012503c  movs       r0, #0
0012503e  str        r0, [sp, #0x34]
00125040  movs       r3, #0x2d
00125042  movs       r2, #0
00125044  mov        r1, r2
00125046  mov        r0, r2
00125048  bl         #0x1281e0
0012504c  str        r0, [sp, #8]
0012504e  movs       r1, #0x70
00125050  mov        r0, r7
00125052  bl         #0x127f7e
00125056  mov        r5, r0
00125058  cbz        r5, #0x125060
0012505a  ldrb       r0, [r5]
0012505c  cmp        r0, #0x85
0012505e  beq        #0x125078
00125060  add        r1, sp, #0xc
00125062  mov        r0, r6
00125064  bl         #0x127f60
00125068  movs       r3, #0x2e
0012506a  movs       r2, #0
0012506c  mov        r1, r2
0012506e  ldr        r0, [sp, #8]
00125070  bl         #0x1281e0
00125074  movs       r0, #0
00125076  b          #0x124ff2
00125078  movs       r3, #0
0012507a  movs       r2, #0x20
0012507c  mov        r1, r5
0012507e  add        r0, sp, #0x38
00125080  bl         #0x1281f6
00125084  movs       r3, #0x2e
00125086  movs       r2, #0
00125088  mov        r1, r2
0012508a  ldr        r0, [sp, #8]
0012508c  bl         #0x1281e0
00125090  movs       r3, #0x26
00125092  movs       r2, #0
00125094  mov        r1, r2
00125096  b          #0x12509a
00125098  b          #0x12525e
0012509a  add        r0, sp, #0x5c
0012509c  bl         #0x1281e0
001250a0  movs       r3, #0x24
001250a2  movs       r2, #0
001250a4  mov        r1, r2
001250a6  add        r0, sp, #0x58
001250a8  bl         #0x1281e0
001250ac  ldrh.w     r0, [sp, #0x5c]
001250b0  subw       r0, r0, #0x7bc
001250b4  lsls       r0, r0, #9
001250b6  ldrb.w     r1, [sp, #0x5e]
001250ba  orr.w      r0, r0, r1, lsl #5
001250be  ldrb.w     r1, [sp, #0x5f]
001250c2  and        r1, r1, #0x1f
001250c6  orrs       r0, r1
001250c8  uxth.w     sb, r0
001250cc  ldrb.w     r1, [sp, #0x58]
001250d0  lsls       r1, r1, #0xb
001250d2  ldrb.w     r2, [sp, #0x59]
001250d6  orr.w      r1, r1, r2, lsl #5
001250da  ldrb.w     r0, [sp, #0x5a]
001250de  add.w      r2, r0, r0, lsr #31
001250e2  orr.w      r1, r1, r2, asr #1
001250e6  uxth.w     sl, r1
001250ea  ldrh       r0, [r4, #0x22]
001250ec  strh.w     r0, [sp, #0x40]
001250f0  ldrh       r0, [r4, #0x20]
001250f2  strh.w     r0, [sp, #0x42]
001250f6  strh.w     sl, [sp, #0x44]
001250fa  strh.w     sb, [sp, #0x46]
001250fe  strh.w     sl, [sp, #0x48]
00125102  strh.w     sb, [sp, #0x4a]
00125106  movs       r0, #0xd
00125108  strb.w     r0, [sp, #0x4c]
0012510c  movs       r2, #0x70
0012510e  add        r1, sp, #0x38
00125110  movs       r0, #0
00125112  b          #0x125116
00125114  b          #0x125240
00125116  bl         #0x12808c
0012511a  str        r0, [sp, #0x60]
0012511c  movs       r2, #0x73
0012511e  add        r1, sp, #0x18
00125120  ldr        r0, [sp, #0x60]
00125122  bl         #0x12808c
00125126  str        r0, [sp, #0x60]
00125128  movs       r1, #0x6e
0012512a  mov        r0, r7
0012512c  bl         #0x127f7e
00125130  mov        r5, r0
00125132  ldrb.w     r0, [sp, #0x39]
00125136  subs       r0, r0, #1
00125138  uxth.w     r8, r0
0012513c  b          #0x125196
0012513e  sub.w      r0, r8, #1
00125142  uxth.w     r8, r0
00125146  movs       r3, #0x2d
00125148  movs       r2, #0
0012514a  mov        r1, r2
0012514c  mov        r0, r2
0012514e  bl         #0x1281e0
00125152  str        r0, [sp, #8]
00125154  movs       r1, #0x6e
00125156  mov        r0, r7
00125158  bl         #0x127f7e
0012515c  mov        r5, r0
0012515e  cbz        r5, #0x125166
00125160  ldrb       r0, [r5]
00125162  cmp        r0, #0x80
00125164  bge        #0x12517e
00125166  add        r1, sp, #0xc
00125168  mov        r0, r6
0012516a  bl         #0x127f60
0012516e  movs       r3, #0x2e
00125170  movs       r2, #0
00125172  mov        r1, r2
00125174  ldr        r0, [sp, #8]
00125176  bl         #0x1281e0
0012517a  movs       r0, #0
0012517c  b          #0x124ff2
0012517e  movs       r2, #0x6e
00125180  mov        r1, r5
00125182  ldr        r0, [sp, #0x60]
00125184  bl         #0x12808c
00125188  str        r0, [sp, #0x60]
0012518a  movs       r3, #0x2e
0012518c  movs       r2, #0
0012518e  mov        r1, r2
00125190  ldr        r0, [sp, #8]
00125192  bl         #0x1281e0
00125196  cmp.w      r8, #0
0012519a  bgt        #0x12513e
0012519c  ldr        r0, [sp, #0x60]
0012519e  strh.w     r0, [sp, #0x3a]
001251a2  ldr        r0, [r4, #0xc]
001251a4  str        r0, [r6, #0x7c]
001251a6  ldr        r0, [r4, #0x10]
001251a8  str.w      r0, [r6, #0x80]
001251ac  movs       r3, #0x2d
001251ae  movs       r2, #0
001251b0  mov        r1, r2
001251b2  mov        r0, r2
001251b4  bl         #0x1281e0
001251b8  str        r0, [sp, #8]
001251ba  mov        r0, r7
001251bc  bl         #0x1280d0
001251c0  mov        r5, r0
001251c2  cbz        r5, #0x1251ca
001251c4  ldrb       r0, [r5]
001251c6  cmp        r0, #0x85
001251c8  beq        #0x1251e2
001251ca  add        r1, sp, #0xc
001251cc  mov        r0, r6
001251ce  bl         #0x127f60
001251d2  movs       r3, #0x2e
001251d4  movs       r2, #0
001251d6  mov        r1, r2
001251d8  ldr        r0, [sp, #8]
001251da  bl         #0x1281e0
001251de  movs       r0, #0
001251e0  b          #0x124ff2
001251e2  movs       r3, #0
001251e4  movs       r2, #0x20
001251e6  add        r1, sp, #0x38
001251e8  mov        r0, r5
001251ea  bl         #0x1281f6
001251ee  movs       r1, #1
001251f0  mov        r0, r7
001251f2  bl         #0x127668
001251f6  movs       r1, #0x6e
001251f8  mov        r0, r7
001251fa  bl         #0x127f7e
001251fe  mov        r5, r0
00125200  cbz        r5, #0x125208
00125202  ldrb       r0, [r5]
00125204  cmp        r0, #0xc0
00125206  beq        #0x125220
00125208  add        r1, sp, #0xc
0012520a  mov        r0, r6
0012520c  bl         #0x127f60
00125210  movs       r3, #0x2e
00125212  movs       r2, #0
00125214  mov        r1, r2
00125216  ldr        r0, [sp, #8]
00125218  bl         #0x1281e0
0012521c  movs       r0, #0
0012521e  b          #0x124ff2
00125220  movs       r3, #0
00125222  movs       r2, #0x20
00125224  add        r1, sp, #0x18
00125226  mov        r0, r5
00125228  bl         #0x1281f6
0012522c  movs       r1, #1
0012522e  mov        r0, r7
00125230  bl         #0x127668
00125234  movs       r3, #0x2e
00125236  movs       r2, #0
00125238  mov        r1, r2
0012523a  ldr        r0, [sp, #8]
0012523c  bl         #0x1281e0
00125240  add        r1, sp, #0xc
00125242  mov        r0, r6
00125244  bl         #0x127f60
00125248  movs       r3, #2
0012524a  movs       r2, #0
0012524c  mov        r1, r2
0012524e  mov        r0, r2
00125250  ldr.w      ip, [pc, #0x8c]
00125254  str        r7, [sp]
00125256  ldr.w      ip, [ip]
0012525a  blx        ip
0012525c  b          #0x12527c
0012525e  ldrb       r0, [r4]
00125260  and        r0, r0, #0x7f
00125264  cmp        r0, #2
00125266  bne        #0x12527c
00125268  movs       r3, #2
0012526a  movs       r2, #0
0012526c  mov        r1, r2
0012526e  mov        r0, r2
00125270  ldr.w      ip, [pc, #0x6c]
00125274  str        r7, [sp]
00125276  ldr.w      ip, [ip]
0012527a  blx        ip
0012527c  nop        
0012527e  ldr        r0, [pc, #0x58]
00125280  ldrb       r0, [r0]
00125282  cmp        r0, #5
00125284  beq        #0x12528c
00125286  movs       r0, #0
00125288  ldr        r1, [pc, #0x4c]
0012528a  strb       r0, [r1]
0012528c  movs       r3, #0x2d
0012528e  movs       r2, #0
00125290  mov        r1, r2
00125292  mov        r0, r2
00125294  bl         #0x1281e0
00125298  str        r0, [sp, #8]
0012529a  ldrb       r0, [r4]
0012529c  and        r0, r0, #0x7f
001252a0  cmp        r0, #2
001252a2  bne        #0x1252aa
001252a4  movs       r0, #0xff
001252a6  strb       r0, [r4]
001252a8  b          #0x1252b0
001252aa  mov        r0, r4
001252ac  bl         #0x1271de
001252b0  movs       r3, #0x2e
001252b2  movs       r2, #0
001252b4  mov        r1, r2
001252b6  ldr        r0, [sp, #8]
001252b8  bl         #0x1281e0
001252bc  movs       r0, #1
001252be  b          #0x124ff2
001252c0  .data      ; 00c0
001252c2  movs       r2, r2
001252c4  add        r2, sp, #0x1a0
001252c6  movs       r2, r2
001252c8  stm        r0!, {r0, r3}
001252ca  movs       r2, r2
001252cc  .data      ; 08b8
001252ce  movs       r2, r2
001252d0  .data      ; 24b8
001252d2  movs       r2, r2
001252d4  stm        r0!, {r2}
001252d6  movs       r2, r2
001252d8  stm        r0!, {r1, r3}
001252da  movs       r2, r2
001252dc  add        r2, sp, #0x190
001252de  movs       r2, r2
001252e0  stm        r0!, {r2, r4}
001252e2  movs       r2, r2
001252e4  push.w     {r4, r5, r6, r7, r8, lr}
001252e8  mov        r6, r0
001252ea  mov        r7, r1
001252ec  mov        r5, r2
001252ee  mov        r8, r3
001252f0  movs       r0, #2
001252f2  bl         #0x128c34
001252f6  mov        r4, r0
001252f8  cbnz       r4, #0x125300
001252fa  movs       r0, #0
001252fc  pop.w      {r4, r5, r6, r7, r8, pc}
00125300  movs       r0, #2
00125302  strb       r0, [r4]
00125304  cbz        r5, #0x12530a
00125306  mov        r0, r5
00125308  b          #0x12530c
0012530a  movs       r0, #0
0012530c  str        r0, [r4, #8]
0012530e  movs       r0, #0
00125310  ldr        r1, [pc, #0x20]
00125312  str        r0, [r1]
00125314  mov        r0, r1
00125316  str        r0, [r4, #0x24]
00125318  mov        r3, r4
0012531a  movs       r2, #0x20
0012531c  mov        r1, r7
0012531e  mov        r0, r6
00125320  bl         #0x124490
00125324  cmp        r0, #0
00125326  ble        #0x12532c
00125328  mov        r0, r4
0012532a  b          #0x1252fc
0012532c  movs       r0, #0xff
0012532e  strb       r0, [r4]
00125330  movs       r0, #0
00125332  b          #0x1252fc
00125334  .data      ; 1cb8
00125336  movs       r2, r2
00125338  push       {r4, lr}
0012533a  mov        r4, r0
0012533c  movs       r0, #0
0012533e  pop        {r4, pc}
00125340  push       {r4, r5, lr}
00125342  sub        sp, #0x24
00125344  mov        r4, r0
00125346  ldr        r0, [r4, #8]
00125348  movs       r3, #0
0012534a  strb       r3, [r0, #1]
0012534c  cmp        r2, #0
0012534e  beq        #0x12538c
00125350  movs       r3, #0x20
00125352  add        r2, sp, #4
00125354  mov        r0, r4
00125356  bl         #0x127de4
0012535a  cbz        r0, #0x125390
0012535c  movs       r2, #0
0012535e  movs       r3, #0x2d
00125360  mov        r1, r2
00125362  mov        r0, r2
00125364  bl         #0x1281e0
00125368  mov        r5, r0
0012536a  movs       r1, #0x6e
0012536c  mov        r0, r4
0012536e  bl         #0x127f7e
00125372  cbz        r0, #0x12537a
00125374  ldrb       r1, [r0]
00125376  cmp        r1, #0xc0
00125378  beq        #0x125394
0012537a  movs       r2, #0
0012537c  movs       r3, #0x2e
0012537e  mov        r1, r2
00125380  mov        r0, r5
00125382  bl         #0x1281e0
00125386  movs       r0, #0
00125388  add        sp, #0x24
0012538a  pop        {r4, r5, pc}
0012538c  movs       r3, #0x10
0012538e  b          #0x125352
00125390  movs       r0, #0
00125392  b          #0x125388
00125394  ldr        r4, [r0, #0x14]
00125396  cbz        r4, #0x12539c
00125398  ldr        r0, [r0, #0x18]
0012539a  cbnz       r0, #0x12539e
0012539c  movs       r4, #1
0012539e  movs       r2, #0
001253a0  movs       r3, #0x2e
001253a2  mov        r1, r2
001253a4  mov        r0, r5
001253a6  bl         #0x1281e0
001253aa  mov        r0, r4
001253ac  b          #0x125388
001253ae  movs       r0, r0
001253b0  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001253b4  sub        sp, #0x6c
001253b6  mov        r5, r1
001253b8  mov        r6, r2
001253ba  mov        sb, r3
001253bc  ldr        r0, [sp, #0x6c]
001253be  ldr        r4, [r0, #8]
001253c0  movs       r0, #0
001253c2  strb       r0, [r4, #1]
001253c4  cbnz       r5, #0x1253ce
001253c6  cbnz       r6, #0x1253ce
001253c8  add        sp, #0x7c
001253ca  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001253ce  cmp.w      sb, #0
001253d2  bne        #0x1253f6
001253d4  cbz        r5, #0x1253ea
001253d6  movs       r3, #0
001253d8  movs       r2, #0x4c
001253da  add.w      r1, r4, #0x30
001253de  mov        r0, r5
001253e0  bl         #0x1281f6
001253e4  ldr        r0, [pc, #0x1fc]
001253e6  ldrb       r0, [r0]
001253e8  strb       r0, [r5, #3]
001253ea  cbz        r6, #0x1253f6
001253ec  ldr        r0, [r4, #0x7c]
001253ee  str        r0, [r6]
001253f0  ldr.w      r0, [r4, #0x80]
001253f4  str        r0, [r6, #4]
001253f6  cmp.w      sb, #1
001253fa  bne        #0x1254f2
001253fc  movs       r3, #0
001253fe  movs       r2, #0x4c
00125400  add.w      r1, r4, #0x30
00125404  add        r0, sp, #0x14
00125406  bl         #0x1281f6
0012540a  ldr        r0, [r4, #0x7c]
0012540c  str        r0, [sp, #0x64]
0012540e  ldr.w      r0, [r4, #0x80]
00125412  str        r0, [sp, #0x60]
00125414  ldr        r0, [pc, #0x1cc]
00125416  ldrb       r0, [r0]
00125418  str        r0, [sp, #8]
0012541a  ldrb       r0, [r4]
0012541c  str        r0, [sp, #0x10]
0012541e  cbz        r5, #0x125466
00125420  ldrb       r0, [r5, #3]
00125422  ldr        r1, [pc, #0x1c0]
00125424  strb       r0, [r1]
00125426  movs       r3, #0
00125428  movs       r2, #0x48
0012542a  adds       r1, r5, #4
0012542c  add.w      r0, r4, #0x34
00125430  bl         #0x1281f6
00125434  ldrb.w     r0, [r4, #0x78]
00125438  cmp        r0, #0
0012543a  ble        #0x125468
0012543c  ldrb.w     r0, [r4, #0x78]
00125440  subs       r0, r0, #1
00125442  movs       r1, #1
00125444  lsl.w      r0, r1, r0
00125448  ldr        r1, [pc, #0x198]
0012544a  ldrb       r1, [r1]
0012544c  ands       r0, r1
0012544e  str        r0, [sp, #0xc]
00125450  ldr        r0, [sp, #0xc]
00125452  cbz        r0, #0x12545e
00125454  ldrb       r0, [r4]
00125456  orr        r0, r0, #0x80
0012545a  strb       r0, [r4]
0012545c  b          #0x125470
0012545e  ldrb       r0, [r4]
00125460  and        r0, r0, #0x7f
00125464  strb       r0, [r4]
00125466  b          #0x125470
00125468  ldrb       r0, [r4]
0012546a  and        r0, r0, #0x7f
0012546e  strb       r0, [r4]
00125470  cbz        r6, #0x1254f0
00125472  mov.w      fp, #0
00125476  ldr.w      sl, [r6]
0012547a  cbz        r5, #0x1254d2
0012547c  ldrb.w     r1, [r4, #0x78]
00125480  add.w      r0, r4, #0x30
00125484  ldr.w      r8, [r0, r1, lsl #3]
00125488  b          #0x1254c4
0012548a  mov        r1, r8
0012548c  ldr        r0, [sp, #0x6c]
0012548e  bl         #0x12756c
00125492  mov        r8, r0
00125494  cmp.w      r8, #0
00125498  bne        #0x1254c0
0012549a  movs       r3, #0
0012549c  movs       r2, #0x4c
0012549e  add        r1, sp, #0x14
001254a0  add.w      r0, r4, #0x30
001254a4  bl         #0x1281f6
001254a8  ldr        r0, [sp, #0x64]
001254aa  str        r0, [r4, #0x7c]
001254ac  ldr        r0, [sp, #0x60]
001254ae  str.w      r0, [r4, #0x80]
001254b2  ldr        r0, [sp, #0x10]
001254b4  strb       r0, [r4]
001254b6  ldr        r1, [pc, #0x12c]
001254b8  ldr        r0, [sp, #8]
001254ba  strb       r0, [r1]
001254bc  movs       r0, #0
001254be  b          #0x1253c8
001254c0  add.w      fp, fp, #1
001254c4  cmp        sl, r8
001254c6  bne        #0x12548a
001254c8  ldrh       r0, [r4, #0x10]
001254ca  mul        r0, r0, fp
001254ce  lsl.w      r8, r0, #9
001254d2  str.w      sl, [r4, #0x7c]
001254d6  ldr        r0, [r6, #4]
001254d8  str.w      r0, [r4, #0x80]
001254dc  cbz        r5, #0x1254f0
001254de  ldr.w      r0, [r4, #0x80]
001254e2  add.w      r1, r0, r8
001254e6  ldrb.w     r2, [r4, #0x78]
001254ea  add.w      r0, r4, #0x30
001254ee  b          #0x1254f4
001254f0  b          #0x1254fa
001254f2  b          #0x1255de
001254f4  add.w      r0, r0, r2, lsl #3
001254f8  str        r1, [r0, #4]
001254fa  cbz        r5, #0x12552e
001254fc  ldrb.w     r1, [r4, #0x78]
00125500  add.w      r0, r4, #0x30
00125504  add.w      r0, r0, r1, lsl #3
00125508  ldr        r0, [r0, #4]
0012550a  cbnz       r0, #0x125528
0012550c  ldrb.w     r1, [r4, #0x78]
00125510  add.w      r0, r4, #0x30
00125514  ldr.w      r0, [r0, r1, lsl #3]
00125518  str        r0, [r4, #0x7c]
0012551a  movs       r0, #0
0012551c  str.w      r0, [r4, #0x80]
00125520  movs       r0, #0xe0
00125522  strb.w     r0, [r4, #0x84]
00125526  b          #0x12552e
00125528  movs       r0, #0
0012552a  strb.w     r0, [r4, #0x84]
0012552e  movs       r0, #0x6e
00125530  strb.w     r0, [r4, #0x85]
00125534  movs       r3, #0x2d
00125536  movs       r2, #0
00125538  mov        r1, r2
0012553a  mov        r0, r2
0012553c  bl         #0x1281e0
00125540  str        r0, [sp, #0x68]
00125542  ldr        r0, [sp, #0x6c]
00125544  bl         #0x1280d0
00125548  mov        r7, r0
0012554a  cbz        r7, #0x12555e
0012554c  ldrb       r0, [r7, #4]
0012554e  cmp        r0, #8
00125550  beq        #0x12555e
00125552  ldrb       r0, [r7, #4]
00125554  cmp        r0, #0xf
00125556  beq        #0x12555e
00125558  ldrb       r0, [r7]
0012555a  cmp        r0, #0x80
0012555c  bge        #0x12556e
0012555e  movs       r3, #0x2e
00125560  movs       r2, #0
00125562  mov        r1, r2
00125564  ldr        r0, [sp, #0x68]
00125566  bl         #0x1281e0
0012556a  movs       r0, #0
0012556c  b          #0x1253c8
0012556e  movs       r3, #0x2e
00125570  movs       r2, #0
00125572  mov        r1, r2
00125574  ldr        r0, [sp, #0x68]
00125576  bl         #0x1281e0
0012557a  ldrb.w     r0, [r4, #0x78]
0012557e  cmp        r0, #0
00125580  ble        #0x1255de
00125582  movs       r3, #0
00125584  movs       r2, #0x48
00125586  add.w      r1, r4, #0x34
0012558a  add        r0, sp, #0x14
0012558c  bl         #0x1281f6
00125590  ldr        r0, [r4, #0x7c]!
00125594  str        r0, [sp, #0x64]
00125596  ldr        r0, [r4, #4]
00125598  str        r0, [sp, #0x60]
0012559a  ldrsb.w    r0, [r4, #8]
0012559e  str        r0, [sp]
001255a0  ldrsb.w    r0, [r4, #9]
001255a4  subs       r4, #0x7c
001255a6  str        r0, [sp, #4]
001255a8  movs       r2, #0
001255aa  movs       r1, #0x7c
001255ac  ldr        r0, [sp, #0x6c]
001255ae  bl         #0x127728
001255b2  movs       r2, #0
001255b4  movs       r1, #0x2f
001255b6  ldr        r0, [sp, #0x6c]
001255b8  bl         #0x127728
001255bc  movs       r3, #0
001255be  movs       r2, #0x48
001255c0  add        r1, sp, #0x14
001255c2  add.w      r0, r4, #0x34
001255c6  bl         #0x1281f6
001255ca  ldr        r0, [sp, #0x64]
001255cc  str        r0, [r4, #0x7c]!
001255d0  ldr        r0, [sp, #0x60]
001255d2  str        r0, [r4, #4]
001255d4  ldr        r0, [sp]
001255d6  strb       r0, [r4, #8]
001255d8  ldr        r0, [sp, #4]
001255da  strb       r0, [r4, #9]
001255dc  subs       r4, #0x7c
001255de  movs       r0, #1
001255e0  b          #0x1253c8
001255e2  movs       r0, r0
001255e4  .data      ; 18b8
001255e6  movs       r2, r2
001255e8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001255ec  sub        sp, #0x28
001255ee  mov        r7, r0
001255f0  mov        r6, r1
001255f2  mov        sb, r2
001255f4  ldr        r4, [r7, #8]
001255f6  movs       r0, #0
001255f8  strb       r0, [r4, #1]
001255fa  cmp.w      sb, #0
001255fe  beq        #0x12562e
00125600  movs       r5, #0x20
00125602  movs       r3, #1
00125604  movs       r2, #0x20
00125606  movs       r1, #0
00125608  add        r0, sp, #8
0012560a  bl         #0x1281f6
0012560e  ldrb.w     r8, [r4]
00125612  cbz        r6, #0x125632
00125614  mov        r3, r5
00125616  add        r2, sp, #8
00125618  mov        r1, r6
0012561a  mov        r0, r7
0012561c  bl         #0x127de4
00125620  cbz        r0, #0x125654
00125622  ldrb       r0, [r0, #4]
00125624  cmp        r0, #8
00125626  beq        #0x125654
00125628  cmp        r5, #0x10
0012562a  beq        #0x125648
0012562c  b          #0x12564c
0012562e  movs       r5, #0x10
00125630  b          #0x125602
00125632  movs       r2, #0
00125634  movs       r3, #0x2d
00125636  mov        r1, r2
00125638  mov        r0, r2
0012563a  bl         #0x1281e0
0012563e  mov        sl, r0
00125640  mov        r0, r7
00125642  bl         #0x1280d0
00125646  b          #0x125620
00125648  lsls       r1, r0, #0x1b
0012564a  bpl        #0x125654
0012564c  cmp        r5, #0x20
0012564e  bne        #0x12567a
00125650  lsls       r0, r0, #0x1b
00125652  bpl        #0x12567a
00125654  cmp.w      sb, #0
00125658  beq        #0x125662
0012565a  movs       r0, #8
0012565c  strb       r0, [r4, #1]
0012565e  cbz        r6, #0x125666
00125660  b          #0x125672
00125662  movs       r0, #9
00125664  b          #0x12565c
00125666  movs       r2, #0
00125668  movs       r3, #0x2e
0012566a  mov        r1, r2
0012566c  mov        r0, sl
0012566e  bl         #0x1281e0
00125672  movs       r0, #0
00125674  add        sp, #0x28
00125676  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012567a  cbnz       r6, #0x125688
0012567c  movs       r2, #0
0012567e  movs       r3, #0x2e
00125680  mov        r1, r2
00125682  mov        r0, sl
00125684  bl         #0x1281e0
00125688  movs       r0, #0x6e
0012568a  strb.w     r0, [r4, #0x85]
0012568e  cmp        r5, #0x10
00125690  bne        #0x1256c2
00125692  movs       r3, #0
00125694  mov        r2, r3
00125696  movs       r1, #0x2f
00125698  mov        r0, r7
0012569a  bl         #0x127356
0012569e  movs       r3, #4
001256a0  movs       r2, #0
001256a2  movs       r1, #0x82
001256a4  mov        r0, r7
001256a6  bl         #0x1271f8
001256aa  mov        r5, r0
001256ac  movs       r3, #0
001256ae  mov        r2, r3
001256b0  movs       r1, #0x7c
001256b2  mov        r0, r7
001256b4  bl         #0x127356
001256b8  cbz        r5, #0x1256c2
001256ba  movs       r0, #0x13
001256bc  strb       r0, [r4, #1]
001256be  movs       r0, #0
001256c0  b          #0x125674
001256c2  movs       r2, #0
001256c4  movs       r3, #0x2d
001256c6  mov        r1, r2
001256c8  mov        r0, r2
001256ca  bl         #0x1281e0
001256ce  mov        r5, r0
001256d0  mov        r0, r7
001256d2  bl         #0x1280d0
001256d6  ldrb       r6, [r0, #1]
001256d8  ldrb       r1, [r0]
001256da  and        r1, r1, #0x7f
001256de  strb       r1, [r0]
001256e0  movs       r1, #1
001256e2  mov        r0, r7
001256e4  bl         #0x127668
001256e8  movs       r2, #0
001256ea  movs       r3, #0x2e
001256ec  mov        r1, r2
001256ee  mov        r0, r5
001256f0  bl         #0x1281e0
001256f4  b          #0x125754
001256f6  subs       r6, r6, #1
001256f8  movs       r2, #0
001256fa  movs       r3, #0x2d
001256fc  mov        r1, r2
001256fe  mov        r0, r2
00125700  bl         #0x1281e0
00125704  mov        sb, r0
00125706  movs       r1, #0x6e
00125708  mov        r0, r7
0012570a  bl         #0x127f7e
0012570e  mov        r5, r0
00125710  cbz        r5, #0x125718
00125712  ldrb       r0, [r5]
00125714  cmp        r0, #0x80
00125716  bhs        #0x125728
00125718  movs       r2, #0
0012571a  movs       r3, #0x2e
0012571c  mov        r1, r2
0012571e  mov        r0, sb
00125720  bl         #0x1281e0
00125724  movs       r0, #0
00125726  b          #0x125674
00125728  cmp        r0, #0xc0
0012572a  bne        #0x125738
0012572c  movs       r3, #0
0012572e  movs       r2, #0x20
00125730  mov        r1, r5
00125732  add        r0, sp, #8
00125734  bl         #0x1281f6
00125738  ldrb       r0, [r5]
0012573a  and        r0, r0, #0x7f
0012573e  strb       r0, [r5]
00125740  movs       r1, #1
00125742  mov        r0, r7
00125744  bl         #0x127668
00125748  movs       r2, #0
0012574a  movs       r3, #0x2e
0012574c  mov        r1, r2
0012574e  mov        r0, sb
00125750  bl         #0x1281e0
00125754  cmp        r6, #0
00125756  bne        #0x1256f6
00125758  ldrb.w     r0, [sp, #8]
0012575c  cmp        r0, #0xc0
0012575e  beq        #0x125764
00125760  movs       r0, #0
00125762  b          #0x125674
00125764  ldrh       r0, [r4, #0x10]
00125766  lsls       r0, r0, #9
00125768  ldrb.w     r1, [sp, #9]
0012576c  cmp        r1, #3
0012576e  beq        #0x12577c
00125770  movs       r2, #0
00125772  ldrb       r0, [r4]
00125774  and        r0, r0, #0x7f
00125778  strb       r0, [r4]
0012577a  b          #0x125786
0012577c  ldr        r2, [sp, #0x20]
0012577e  subs       r1, r0, #1
00125780  add        r1, r2
00125782  udiv       r2, r1, r0
00125786  mov        r0, r7
00125788  ldr        r1, [sp, #0x1c]
0012578a  bl         #0x124228
0012578e  strb.w     r8, [r4]
00125792  ldr        r4, [pc, #0x14]
00125794  movs       r3, #2
00125796  movs       r2, #0
00125798  str        r7, [sp]
0012579a  ldr        r4, [r4]
0012579c  mov        r1, r2
0012579e  mov        r0, r2
001257a0  blx        r4
001257a2  movs       r0, #1
001257a4  b          #0x125674
001257a6  movs       r0, r0
001257a8  stm        r0!, {r2, r4}
001257aa  movs       r2, r2
001257ac  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001257b0  sub        sp, #0xc
001257b2  mov        sb, r0
001257b4  mov        r5, r1
001257b6  mov        r4, r3
001257b8  ldr.w      r7, [sb, #8]
001257bc  movs       r0, #0
001257be  strb       r0, [r7, #1]
001257c0  mov        r1, sp
001257c2  mov        r0, r7
001257c4  bl         #0x1285ec
001257c8  ldrh       r2, [r7, #0x10]
001257ca  lsls       r0, r2, #9
001257cc  udiv       fp, r4, r0
001257d0  udiv       r1, r4, r0
001257d4  mls        r0, r0, r1, r4
001257d8  cmp.w      r0, r2, lsl #8
001257dc  blo        #0x1257e2
001257de  add.w      fp, fp, #1
001257e2  movs       r3, #0
001257e4  movs       r2, #2
001257e6  mov        r1, r5
001257e8  mov        r0, sb
001257ea  bl         #0x125ca8
001257ee  mov        r4, r0
001257f0  movs       r0, r4
001257f2  beq        #0x1257fe
001257f4  ldr        r5, [r4, #4]
001257f6  sub.w      r8, fp, #1
001257fa  movs       r6, #0
001257fc  b          #0x125820
001257fe  movs       r0, #0
00125800  add        sp, #0x1c
00125802  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125806  mov        r1, r4
00125808  mov        r0, sb
0012580a  bl         #0x127184
0012580e  adds       r5, r5, #1
00125810  cmp        r0, r5
00125812  beq        #0x125818
00125814  cbnz       r6, #0x125818
00125816  movs       r6, #1
00125818  mov        r5, r0
0012581a  str        r5, [r4, #0x14]
0012581c  sub.w      r8, r8, #1
00125820  cmp.w      r8, #0
00125824  bne        #0x125806
00125826  mov        r1, r4
00125828  mov        r0, sb
0012582a  bl         #0x127184
0012582e  mov        r8, r0
00125830  ldrb.w     sl, [r4]
00125834  cmp        r6, #1
00125836  beq        #0x1258b6
00125838  orr        r0, sl, #0x80
0012583c  strb       r0, [r4]
0012583e  ldr        r0, [r4, #8]
00125840  ldrh       r1, [r7, #0x10]
00125842  mul        r1, r1, fp
00125846  lsls       r1, r1, #9
00125848  str        r1, [r4, #8]
0012584a  cmp        r1, r0
0012584c  bls        #0x125850
0012584e  str        r0, [r4, #8]
00125850  ldr        r1, [r4, #8]
00125852  subs       r5, r0, r1
00125854  mov        r1, r4
00125856  mov        r0, sb
00125858  bl         #0x12a50c
0012585c  cbz        r0, #0x1258ca
0012585e  movs       r2, #0
00125860  movs       r3, #0x2d
00125862  mov        r1, r2
00125864  mov        r0, r2
00125866  bl         #0x1281e0
0012586a  mov        fp, r0
0012586c  ldrb       r0, [r4]
0012586e  movs       r6, #0xff
00125870  cmp        r0, #2
00125872  beq        #0x1258d0
00125874  mov        r0, r4
00125876  bl         #0x1271de
0012587a  movs       r2, #0
0012587c  movs       r3, #0x2e
0012587e  mov        r1, r2
00125880  mov        r0, fp
00125882  bl         #0x1281e0
00125886  movs       r3, #0
00125888  mov        r2, r3
0012588a  mov        r0, sb
0012588c  ldr        r1, [sp, #0x14]
0012588e  bl         #0x1252e4
00125892  mov        r4, r0
00125894  movs       r0, r4
00125896  beq        #0x1258d4
00125898  cbz        r5, #0x1258a8
0012589a  str.w      r8, [r4, #4]
0012589e  str.w      r8, [r4, #0x14]
001258a2  str        r5, [r4, #8]
001258a4  strb.w     sl, [r4]
001258a8  mov.w      r8, #0
001258ac  ldrb       r0, [r4]
001258ae  lsls       r0, r0, #0x18
001258b0  bmi        #0x1258f8
001258b2  ldr        r5, [r4, #4]
001258b4  b          #0x1258f4
001258b6  and        r0, sl, #0x7f
001258ba  strb       r0, [r4]
001258bc  mov.w      r2, #-1
001258c0  mov        r1, r5
001258c2  mov        r0, sb
001258c4  bl         #0x127a44
001258c8  b          #0x12583e
001258ca  b          #0x1258cc
001258cc  movs       r0, #0
001258ce  b          #0x125800
001258d0  strb       r6, [r4]
001258d2  b          #0x12587a
001258d4  movs       r0, #0
001258d6  b          #0x125800
001258d8  mov        r1, r4
001258da  mov        r0, sb
001258dc  bl         #0x127184
001258e0  adds       r5, r5, #1
001258e2  cmp        r5, r0
001258e4  beq        #0x1258f0
001258e6  cmp.w      r8, #0
001258ea  bne        #0x1258f0
001258ec  mov.w      r8, #1
001258f0  mov        r5, r0
001258f2  str        r5, [r4, #0x14]
001258f4  cmp        r5, #0
001258f6  bne        #0x1258d8
001258f8  cmp.w      r8, #0
001258fc  bne        #0x125906
001258fe  ldrb       r0, [r4]
00125900  orr        r0, r0, #0x80
00125904  strb       r0, [r4]
00125906  mov        r1, r4
00125908  mov        r0, sb
0012590a  bl         #0x12a50c
0012590e  cbz        r0, #0x125942
00125910  movs       r2, #0
00125912  movs       r3, #0x2d
00125914  mov        r1, r2
00125916  mov        r0, r2
00125918  bl         #0x1281e0
0012591c  mov        r5, r0
0012591e  ldrb       r0, [r4]
00125920  cmp        r0, #2
00125922  beq        #0x125946
00125924  mov        r0, r4
00125926  bl         #0x1271de
0012592a  movs       r2, #0
0012592c  movs       r3, #0x2e
0012592e  mov        r1, r2
00125930  mov        r0, r5
00125932  bl         #0x1281e0
00125936  mov        r1, sp
00125938  mov        r0, r7
0012593a  bl         #0x127f60
0012593e  movs       r0, #1
00125940  b          #0x125800
00125942  movs       r0, #0
00125944  b          #0x125800
00125946  strb       r6, [r4]
00125948  b          #0x12592a
0012594a  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012594e  sub        sp, #0x2c
00125950  mov        sb, r0
00125952  mov        r7, r1
00125954  mov        r4, r2
00125956  mov        r8, r3
00125958  ldr.w      sl, [sb, #8]
0012595c  movs       r0, #0
0012595e  strb.w     r0, [sl, #1]
00125962  cmp.w      r8, #0
00125966  bne        #0x12596c
00125968  ldr        r0, [r4, #8]
0012596a  str        r0, [r7]
0012596c  cmp.w      r8, #1
00125970  bne        #0x125a28
00125972  cbz        r4, #0x125984
00125974  movs       r3, #0x20
00125976  add        r2, sp, #0xc
00125978  mov        r1, r4
0012597a  mov        r0, sb
0012597c  bl         #0x127de4
00125980  mov        r5, r0
00125982  b          #0x12599a
00125984  movs       r3, #0x2d
00125986  movs       r2, #0
00125988  mov        r1, r2
0012598a  mov        r0, r2
0012598c  bl         #0x1281e0
00125990  mov        fp, r0
00125992  mov        r0, sb
00125994  bl         #0x1280d0
00125998  mov        r5, r0
0012599a  cbz        r5, #0x1259ac
0012599c  ldrb       r0, [r5, #4]
0012599e  cmp        r0, #8
001259a0  beq        #0x1259ac
001259a2  ldrb       r0, [r5, #4]
001259a4  and        r0, r0, #0x10
001259a8  cmp        r0, #0x10
001259aa  bne        #0x1259c2
001259ac  cbnz       r4, #0x1259ba
001259ae  movs       r3, #0x2e
001259b0  movs       r2, #0
001259b2  mov        r1, r2
001259b4  mov        r0, fp
001259b6  bl         #0x1281e0
001259ba  movs       r0, #0
001259bc  add        sp, #0x2c
001259be  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001259c2  cbnz       r4, #0x1259d0
001259c4  movs       r3, #0x2e
001259c6  movs       r2, #0
001259c8  mov        r1, r2
001259ca  mov        r0, fp
001259cc  bl         #0x1281e0
001259d0  movs       r3, #0x2d
001259d2  movs       r2, #0
001259d4  mov        r1, r2
001259d6  mov        r0, r2
001259d8  bl         #0x1281e0
001259dc  mov        fp, r0
001259de  mov        r1, sp
001259e0  mov        r0, sl
001259e2  bl         #0x1285ec
001259e6  movs       r1, #0x6e
001259e8  mov        r0, sb
001259ea  bl         #0x127f7e
001259ee  mov        r6, r0
001259f0  cbz        r6, #0x1259f8
001259f2  ldrb       r0, [r6]
001259f4  cmp        r0, #0xc0
001259f6  beq        #0x125a10
001259f8  mov        r1, sp
001259fa  mov        r0, sl
001259fc  bl         #0x127f60
00125a00  movs       r3, #0x2e
00125a02  movs       r2, #0
00125a04  mov        r1, r2
00125a06  mov        r0, fp
00125a08  bl         #0x1281e0
00125a0c  movs       r0, #0
00125a0e  b          #0x1259bc
00125a10  ldr        r0, [r6, #8]
00125a12  str        r0, [r7]
00125a14  mov        r1, sp
00125a16  mov        r0, sl
00125a18  bl         #0x127f60
00125a1c  movs       r3, #0x2e
00125a1e  movs       r2, #0
00125a20  mov        r1, r2
00125a22  mov        r0, fp
00125a24  bl         #0x1281e0
00125a28  movs       r0, #1
00125a2a  b          #0x1259bc
00125a2c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125a30  sub        sp, #0x1c
00125a32  mov        r4, r1
00125a34  mov        r5, r2
00125a36  ldr        r0, [sp, #0x1c]
00125a38  ldr        r0, [r0, #8]
00125a3a  str        r0, [sp, #0x10]
00125a3c  ldr        r0, [sp, #0x10]
00125a3e  movs       r1, #0
00125a40  strb       r1, [r0, #1]
00125a42  mov        r1, sp
00125a44  ldr        r0, [sp, #0x10]
00125a46  bl         #0x1285ec
00125a4a  ldr        r0, [r4, #0x14]
00125a4c  str        r0, [sp, #0x18]
00125a4e  mov        r1, r4
00125a50  ldr        r0, [sp, #0x1c]
00125a52  bl         #0x127184
00125a56  str        r0, [sp, #0x14]
00125a58  movs       r3, #0
00125a5a  mov        r2, r3
00125a5c  mov        r1, r5
00125a5e  ldr        r0, [sp, #0x1c]
00125a60  bl         #0x125ca8
00125a64  mov        r6, r0
00125a66  movs       r0, r6
00125a68  beq        #0x125aa8
00125a6a  ldr        r0, [sp, #0x10]
00125a6c  ldrh       r0, [r0, #0x10]
00125a6e  lsls       r5, r0, #9
00125a70  ldr        r0, [r6, #8]
00125a72  udiv       r8, r0, r5
00125a76  udiv       r1, r0, r5
00125a7a  mls        r0, r5, r1, r0
00125a7e  cbz        r0, #0x125a84
00125a80  add.w      r8, r8, #1
00125a84  mul        sl, r8, r5
00125a88  ldr        r0, [r4, #0x1c]
00125a8a  str        r0, [sp, #0xc]
00125a8c  ldrb       r0, [r4]
00125a8e  lsls       r0, r0, #0x18
00125a90  bpl        #0x125ae2
00125a92  movs       r2, #0
00125a94  mov        r3, r4
00125a96  mov        r1, r2
00125a98  ldr        r0, [sp, #0x1c]
00125a9a  bl         #0x128cb4
00125a9e  ldr        r7, [r4, #4]
00125aa0  mov        fp, r7
00125aa2  ldr.w      sb, [r4, #8]
00125aa6  b          #0x125acc
00125aa8  movs       r0, #0
00125aaa  add        sp, #0x2c
00125aac  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125ab0  str        r7, [r4, #0x14]
00125ab2  mov        r1, r4
00125ab4  ldr        r0, [sp, #0x1c]
00125ab6  bl         #0x127184
00125aba  mov        fp, r0
00125abc  mov        r2, fp
00125abe  mov        r1, r7
00125ac0  ldr        r0, [sp, #0x1c]
00125ac2  bl         #0x127a44
00125ac6  sub.w      sb, sb, r5
00125aca  mov        r7, fp
00125acc  cmp.w      fp, #0
00125ad0  beq        #0x125ad6
00125ad2  cmp        sb, r5
00125ad4  bhi        #0x125ab0
00125ad6  mov.w      r2, #-1
00125ada  mov        r1, r7
00125adc  ldr        r0, [sp, #0x1c]
00125ade  bl         #0x127a44
00125ae2  ldrd       r1, r0, [sp, #0x18]
00125ae6  ldr        r2, [r6, #4]
00125ae8  bl         #0x127a44
00125aec  sub.w      r8, r8, #1
00125af0  ldr.w      sb, [r6, #4]
00125af4  b          #0x125b1a
00125af6  str.w      sb, [r6, #0x14]
00125afa  mov        r1, r6
00125afc  ldr        r0, [sp, #0x1c]
00125afe  bl         #0x127184
00125b02  mov        r7, r0
00125b04  ldrb       r0, [r4]
00125b06  lsls       r0, r0, #0x18
00125b08  bpl        #0x125b14
00125b0a  mov        r2, r7
00125b0c  mov        r1, sb
00125b0e  ldr        r0, [sp, #0x1c]
00125b10  bl         #0x127a44
00125b14  mov        sb, r7
00125b16  sub.w      r8, r8, #1
00125b1a  cmp.w      r8, #0
00125b1e  bne        #0x125af6
00125b20  str.w      sb, [r6, #0x14]
00125b24  movs       r7, #0
00125b26  ldr        r0, [sp, #0x14]
00125b28  cbnz       r0, #0x125b30
00125b2a  mvn        r0, #0xf0000000
00125b2e  str        r0, [sp, #0x14]
00125b30  mov        r1, sb
00125b32  ldr        r2, [sp, #0x14]
00125b34  ldr        r0, [sp, #0x1c]
00125b36  bl         #0x127a44
00125b3a  ldr        r0, [r6, #8]
00125b3c  cmp        r0, sl
00125b3e  beq        #0x125b64
00125b40  udiv       r1, r0, r5
00125b44  mls        r7, r5, r1, r0
00125b48  str.w      sb, [r4, #0x14]
00125b4c  str        r7, [r4, #0x18]
00125b4e  ldr        r0, [sp, #0xc]
00125b50  str        r0, [r4, #0x1c]
00125b52  udiv       r1, r0, r5
00125b56  mls        r1, r5, r1, r0
00125b5a  subs       r0, r0, r1
00125b5c  ldr        r1, [r6, #8]
00125b5e  add        r0, r5
00125b60  add        r0, r1
00125b62  str        r0, [r4, #0x1c]
00125b64  ldr        r0, [r4, #8]
00125b66  add        r0, sl
00125b68  str        r0, [r4, #8]
00125b6a  ldrb       r0, [r4]
00125b6c  and        r0, r0, #0x7f
00125b70  strb       r0, [r4]
00125b72  mov        r1, r4
00125b74  ldr        r0, [sp, #0x1c]
00125b76  bl         #0x12a50c
00125b7a  cbz        r0, #0x125bd0
00125b7c  mov        r1, r6
00125b7e  ldr        r0, [sp, #0x1c]
00125b80  bl         #0x1243f4
00125b84  cbz        r0, #0x125bd4
00125b86  movs       r2, #0
00125b88  movs       r3, #0x2d
00125b8a  mov        r1, r2
00125b8c  mov        r0, r2
00125b8e  bl         #0x1281e0
00125b92  mov        r8, r0
00125b94  ldrb       r0, [r6]
00125b96  cmp        r0, #2
00125b98  beq        #0x125bd8
00125b9a  mov        r0, r6
00125b9c  bl         #0x1271de
00125ba0  movs       r2, #0
00125ba2  movs       r3, #0x2e
00125ba4  mov        r1, r2
00125ba6  mov        r0, r8
00125ba8  bl         #0x1281e0
00125bac  ldr.w      r8, [pc, #0x84]
00125bb0  movs       r6, #0
00125bb2  str.w      r6, [r8]
00125bb6  mov.w      sl, #0x200
00125bba  movs       r3, #1
00125bbc  mov        r2, sl
00125bbe  movs       r1, #0
00125bc0  ldr        r0, [pc, #0x74]
00125bc2  bl         #0x1281f6
00125bc6  ldr        r0, [pc, #0x74]
00125bc8  ldrb       r0, [r0]
00125bca  cmp        r0, #1
00125bcc  beq        #0x125bde
00125bce  b          #0x125bea
00125bd0  movs       r0, #0
00125bd2  b          #0x125aaa
00125bd4  movs       r0, #0
00125bd6  b          #0x125aaa
00125bd8  movs       r0, #0xff
00125bda  strb       r0, [r6]
00125bdc  b          #0x125ba0
00125bde  ldrb       r0, [r4]
00125be0  cmp        r0, #2
00125be2  bne        #0x125bea
00125be4  ldr        r0, [sp, #0x1c]
00125be6  bl         #0x12820c
00125bea  movs       r2, #0
00125bec  movs       r3, #0x2d
00125bee  mov        r1, r2
00125bf0  mov        r0, r2
00125bf2  bl         #0x1281e0
00125bf6  mov        sb, r0
00125bf8  b          #0x125c0a
00125bfa  mov        r3, r4
00125bfc  mov        r2, sl
00125bfe  ldr        r1, [pc, #0x38]
00125c00  ldr        r0, [sp, #0x1c]
00125c02  bl         #0x1264e4
00125c06  add.w      r7, r7, #0x200
00125c0a  udiv       r0, r7, r5
00125c0e  mls        r0, r5, r0, r7
00125c12  cmp        r0, #0
00125c14  bne        #0x125bfa
00125c16  str.w      r6, [r8]
00125c1a  movs       r2, #0
00125c1c  movs       r3, #0x2e
00125c1e  mov        r1, r2
00125c20  mov        r0, sb
00125c22  bl         #0x1281e0
00125c26  mov        r1, sp
00125c28  ldr        r0, [sp, #0x10]
00125c2a  bl         #0x127f60
00125c2e  movs       r0, #1
00125c30  b          #0x125aaa
00125c32  movs       r0, r0
00125c34  stm        r0!, {r2}
00125c36  movs       r2, r2
00125c38  add        r2, sp, #0x1a0
00125c3a  movs       r2, r2
00125c3c  stm        r0!, {r3}
00125c3e  movs       r2, r2
00125c40  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00125c44  mov        r6, r0
00125c46  mov        r7, r1
00125c48  mov        r8, r2
00125c4a  mov        r4, r3
00125c4c  ldr        r5, [r6, #8]
00125c4e  mov        sb, r7
00125c50  cbnz       r4, #0x125c72
00125c52  cmp.w      sb, #0
00125c56  bne        #0x125c62
00125c58  movs       r0, #0x19
00125c5a  strb       r0, [r5, #1]
00125c5c  movs       r0, #0
00125c5e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00125c62  mov        r2, r8
00125c64  mov        r1, r7
00125c66  mov        r0, r6
00125c68  bl         #0x1242c8
00125c6c  cbnz       r0, #0x125ca2
00125c6e  movs       r0, #0
00125c70  b          #0x125c5e
00125c72  cmp        r4, #1
00125c74  bne        #0x125c9a
00125c76  cmp.w      sb, #0
00125c7a  beq        #0x125c82
00125c7c  cmp.w      r8, #0
00125c80  bne        #0x125c8a
00125c82  movs       r0, #0x19
00125c84  strb       r0, [r5, #1]
00125c86  movs       r0, #0
00125c88  b          #0x125c5e
00125c8a  mov        r2, r8
00125c8c  mov        r1, r7
00125c8e  mov        r0, r6
00125c90  bl         #0x123874
00125c94  cbnz       r0, #0x125ca2
00125c96  movs       r0, #0
00125c98  b          #0x125c5e
00125c9a  movs       r0, #0x19
00125c9c  strb       r0, [r5, #1]
00125c9e  movs       r0, #0
00125ca0  b          #0x125c5e
00125ca2  movs       r0, #1
00125ca4  b          #0x125c5e
00125ca6  movs       r0, r0
00125ca8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125cac  sub        sp, #0x2c
00125cae  mov        fp, r0
00125cb0  mov        sb, r1
00125cb2  mov        r7, r2
00125cb4  ldr.w      r5, [fp, #8]
00125cb8  movs       r0, #0
00125cba  strb       r0, [r5, #1]
00125cbc  cmp.w      sb, #0
00125cc0  bne        #0x125cd2
00125cc2  ldrb.w     r0, [r5, #0x85]
00125cc6  cmp        r0, #0x69
00125cc8  bne        #0x125cd2
00125cca  movs       r0, #0
00125ccc  add        sp, #0x2c
00125cce  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125cd2  mov        r0, r7
00125cd4  bl         #0x128c34
00125cd8  mov        r4, r0
00125cda  cbnz       r4, #0x125ce0
00125cdc  movs       r0, #0
00125cde  b          #0x125ccc
00125ce0  cmp.w      sb, #0
00125ce4  beq        #0x125cf6
00125ce6  movs       r3, #0x20
00125ce8  add        r2, sp, #4
00125cea  mov        r1, sb
00125cec  mov        r0, fp
00125cee  bl         #0x127de4
00125cf2  mov        r8, r0
00125cf4  b          #0x125d12
00125cf6  movs       r3, #0x2d
00125cf8  movs       r2, #0
00125cfa  mov        r1, r2
00125cfc  mov        r0, r2
00125cfe  bl         #0x1281e0
00125d02  str        r0, [sp, #0x28]
00125d04  mov        r0, fp
00125d06  bl         #0x1280d0
00125d0a  mov        r8, r0
00125d0c  movs       r0, #0
00125d0e  strb.w     r0, [r5, #0x84]
00125d12  cmp.w      r8, #0
00125d16  bne        #0x125d2e
00125d18  cmp.w      sb, #0
00125d1c  bne        #0x125d2a
00125d1e  movs       r3, #0x2e
00125d20  movs       r2, #0
00125d22  mov        r1, r2
00125d24  ldr        r0, [sp, #0x28]
00125d26  bl         #0x1281e0
00125d2a  movs       r0, #0
00125d2c  b          #0x125ccc
00125d2e  cmp.w      sb, #0
00125d32  bne        #0x125d4c
00125d34  movs       r3, #0
00125d36  movs       r2, #0x20
00125d38  mov        r1, r8
00125d3a  add        r0, sp, #4
00125d3c  bl         #0x1281f6
00125d40  movs       r3, #0x2e
00125d42  movs       r2, #0
00125d44  mov        r1, r2
00125d46  ldr        r0, [sp, #0x28]
00125d48  bl         #0x1281e0
00125d4c  ldrb.w     r1, [fp, #1]
00125d50  add        r0, sp, #4
00125d52  bl         #0x127348
00125d56  mov        sl, r0
00125d58  and        r0, sl, #0x10
00125d5c  cmp        r0, #0x10
00125d5e  beq        #0x125d68
00125d60  and        r0, sl, #8
00125d64  cmp        r0, #8
00125d66  bne        #0x125d6c
00125d68  movs       r0, #0
00125d6a  b          #0x125ccc
00125d6c  ldrb.w     r0, [sp, #4]
00125d70  cmp        r0, #1
00125d72  blt        #0x125d80
00125d74  ldrb.w     r0, [sp, #4]
00125d78  cmp        r0, #0x7f
00125d7a  bgt        #0x125d80
00125d7c  movs       r0, #0
00125d7e  b          #0x125ccc
00125d80  ldr        r0, [r5, #0x7c]
00125d82  str        r0, [r4, #0xc]
00125d84  ldr.w      r0, [r5, #0x80]
00125d88  str        r0, [r4, #0x10]
00125d8a  movs       r0, #0
00125d8c  str        r0, [r4, #0x18]
00125d8e  str        r0, [r4, #0x1c]
00125d90  movs       r3, #0x2d
00125d92  movs       r2, #0
00125d94  mov        r1, r2
00125d96  mov        r0, r2
00125d98  bl         #0x1281e0
00125d9c  str        r0, [sp, #0x28]
00125d9e  movs       r1, #0x6e
00125da0  mov        r0, fp
00125da2  bl         #0x127f7e
00125da6  mov        r8, r0
00125da8  cmp.w      r8, #0
00125dac  bne        #0x125dbe
00125dae  movs       r3, #0x2e
00125db0  movs       r2, #0
00125db2  mov        r1, r2
00125db4  ldr        r0, [sp, #0x28]
00125db6  bl         #0x1281e0
00125dba  movs       r0, #0
00125dbc  b          #0x125ccc
00125dbe  movs       r3, #0
00125dc0  movs       r2, #0x20
00125dc2  mov        r1, r8
00125dc4  add        r0, sp, #4
00125dc6  bl         #0x1281f6
00125dca  movs       r3, #0x2e
00125dcc  movs       r2, #0
00125dce  mov        r1, r2
00125dd0  ldr        r0, [sp, #0x28]
00125dd2  bl         #0x1281e0
00125dd6  ldr        r0, [sp, #0x18]
00125dd8  str        r0, [r4, #4]
00125dda  ldr        r0, [sp, #0x20]
00125ddc  cbz        r0, #0x125de6
00125dde  movs       r0, #6
00125de0  strb       r0, [r5, #1]
00125de2  movs       r0, #0
00125de4  b          #0x125ccc
00125de6  movs       r0, #0
00125de8  strb       r0, [r4]
00125dea  ldrb.w     r0, [sp, #5]
00125dee  cmp        r0, #3
00125df0  bne        #0x125dfa
00125df2  ldrb       r0, [r4]
00125df4  orr        r0, r0, #0x80
00125df8  strb       r0, [r4]
00125dfa  ldr        r0, [sp, #0x1c]
00125dfc  str        r0, [r4, #8]
00125dfe  ldr        r0, [r4, #0xc]
00125e00  str        r0, [r5, #0x7c]
00125e02  ldr        r0, [r4, #0x10]
00125e04  str.w      r0, [r5, #0x80]
00125e08  ldr        r0, [r4, #4]
00125e0a  str        r0, [r4, #0x14]
00125e0c  ldrb       r0, [r4]
00125e0e  orrs       r0, r7
00125e10  strb       r0, [r4]
00125e12  cmp        r7, #1
00125e14  beq        #0x125e1a
00125e16  cmp        r7, #3
00125e18  bne        #0x125e40
00125e1a  ldr        r6, [r4, #0x24]
00125e1c  strb       r7, [r6, #0xc]
00125e1e  movs       r0, #0
00125e20  strb       r0, [r6, #0xd]
00125e22  movs       r3, #1
00125e24  movs       r2, #0x24
00125e26  movs       r1, #0
00125e28  ldr        r0, [r6]
00125e2a  bl         #0x1281f6
00125e2e  ldr        r0, [r4, #0x14]
00125e30  ldrb       r2, [r6, #0xd]
00125e32  ldr        r1, [r6]
00125e34  str.w      r0, [r1, r2, lsl #2]
00125e38  movs       r0, #1
00125e3a  strb       r0, [r6, #0xd]
00125e3c  str        r0, [r6, #4]
00125e3e  str        r0, [r6, #8]
00125e40  cmp        r7, #2
00125e42  beq        #0x125e48
00125e44  cmp        r7, #4
00125e46  bne        #0x125e74
00125e48  ldrh       r0, [r5, #0x10]
00125e4a  lsls       r0, r0, #9
00125e4c  str        r0, [sp, #0x24]
00125e4e  ldr        r1, [r4, #8]
00125e50  ldr        r0, [sp, #0x24]
00125e52  add        r1, r0
00125e54  subs       r1, r1, #1
00125e56  udiv       r0, r1, r0
00125e5a  ldr        r1, [pc, #0x1c]
00125e5c  str        r0, [r1]
00125e5e  movs       r0, #0
00125e60  str        r0, [r1, #4]
00125e62  mov        r0, r1
00125e64  str        r0, [r4, #0x24]
00125e66  ldr        r0, [r4, #0x14]
00125e68  cbnz       r0, #0x125e6e
00125e6a  ldr        r0, [r4, #0xc]
00125e6c  b          #0x125e70
00125e6e  ldr        r0, [r4, #0x14]
00125e70  ldr        r1, [pc, #8]
00125e72  str        r0, [r1]
00125e74  mov        r0, r4
00125e76  b          #0x125ccc
00125e78  .data      ; 1cb8
00125e7a  movs       r2, r2
00125e7c  add        r2, sp, #0x190
00125e7e  movs       r2, r2
00125e80  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125e84  sub        sp, #4
00125e86  mov        fp, r1
00125e88  mov        r4, r3
00125e8a  movs       r7, #0
00125e8c  ldr        r0, [sp, #4]
00125e8e  ldr.w      sl, [r0, #8]
00125e92  movs       r0, #0
00125e94  strb.w     r0, [sl, #1]
00125e98  movs       r6, #0
00125e9a  ldr        r1, [r4, #0x1c]
00125e9c  ldr        r0, [sp, #0xc]
00125e9e  add        r0, r1
00125ea0  ldr        r1, [r4, #8]
00125ea2  cmp        r0, r1
00125ea4  bls        #0x125eb0
00125ea6  ldr        r1, [r4, #0x1c]
00125ea8  ldr        r0, [r4, #8]
00125eaa  sub.w      r8, r0, r1
00125eae  b          #0x125eb4
00125eb0  ldr.w      r8, [sp, #0xc]
00125eb4  mov        r7, r8
00125eb6  ldrh       r0, [r4, #0x18]
00125eb8  ubfx       sb, r0, #0, #9
00125ebc  cmp.w      sb, #0
00125ec0  beq        #0x125f4c
00125ec2  add.w      r0, sb, r8
00125ec6  cmp.w      r0, #0x200
00125eca  bls        #0x125ed6
00125ecc  rsb.w      r6, sb, #0x200
00125ed0  sub.w      r7, r8, r6
00125ed4  b          #0x125eda
00125ed6  mov        r6, r8
00125ed8  movs       r7, #0
00125eda  movs       r3, #0x2d
00125edc  movs       r2, #0
00125ede  mov        r1, r2
00125ee0  mov        r0, r2
00125ee2  bl         #0x1281e0
00125ee6  str        r0, [sp]
00125ee8  movs       r3, #1
00125eea  mov        r2, r4
00125eec  ldr        r1, [pc, #0x13c]
00125eee  ldr        r0, [sp, #4]
00125ef0  bl         #0x126f98
00125ef4  cbnz       r0, #0x125f0a
00125ef6  movs       r3, #0x2e
00125ef8  movs       r2, #0
00125efa  mov        r1, r2
00125efc  ldr        r0, [sp]
00125efe  bl         #0x1281e0
00125f02  movs       r0, #0
00125f04  add        sp, #0x14
00125f06  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125f0a  ldr        r0, [pc, #0x120]
00125f0c  add.w      r1, r0, sb
00125f10  movs       r3, #0
00125f12  mov        r2, r6
00125f14  mov        r0, fp
00125f16  bl         #0x1281f6
00125f1a  movs       r3, #0x2e
00125f1c  movs       r2, #0
00125f1e  mov        r1, r2
00125f20  ldr        r0, [sp]
00125f22  bl         #0x1281e0
00125f26  ldr        r0, [r4, #0x1c]
00125f28  add        r0, r6
00125f2a  str        r0, [r4, #0x1c]
00125f2c  ldrh.w     r1, [sl, #0x10]
00125f30  lsls       r1, r1, #9
00125f32  ldr        r0, [r4, #0x1c]
00125f34  udiv       r2, r0, r1
00125f38  mls        r0, r1, r2, r0
00125f3c  str        r0, [r4, #0x18]
00125f3e  ldr        r0, [r4, #0x18]
00125f40  cbnz       r0, #0x125f4c
00125f42  mov        r1, r4
00125f44  ldr        r0, [sp, #4]
00125f46  bl         #0x127184
00125f4a  str        r0, [r4, #0x14]
00125f4c  cbnz       r7, #0x125f52
00125f4e  mov        r0, r6
00125f50  b          #0x125f04
00125f52  ubfx       r5, r7, #9, #8
00125f56  cbz        r5, #0x125f94
00125f58  add.w      r1, fp, r6
00125f5c  mov        r3, r5
00125f5e  mov        r2, r4
00125f60  ldr        r0, [sp, #4]
00125f62  bl         #0x126f98
00125f66  cbnz       r0, #0x125f6c
00125f68  movs       r0, #0
00125f6a  b          #0x125f04
00125f6c  ldr        r0, [r4, #0x1c]
00125f6e  add.w      r0, r0, r5, lsl #9
00125f72  str        r0, [r4, #0x1c]
00125f74  ldrh.w     r1, [sl, #0x10]
00125f78  lsls       r1, r1, #9
00125f7a  ldr        r0, [r4, #0x1c]
00125f7c  udiv       r2, r0, r1
00125f80  mls        r0, r1, r2, r0
00125f84  str        r0, [r4, #0x18]
00125f86  ldr        r0, [r4, #0x18]
00125f88  cbnz       r0, #0x125f94
00125f8a  mov        r1, r4
00125f8c  ldr        r0, [sp, #4]
00125f8e  bl         #0x127184
00125f92  str        r0, [r4, #0x14]
00125f94  ubfx       r7, r7, #0, #9
00125f98  cbnz       r7, #0x125fa0
00125f9a  add.w      r0, r6, r5, lsl #9
00125f9e  b          #0x125f04
00125fa0  movs       r3, #0x2d
00125fa2  movs       r2, #0
00125fa4  mov        r1, r2
00125fa6  mov        r0, r2
00125fa8  bl         #0x1281e0
00125fac  str        r0, [sp]
00125fae  movs       r3, #1
00125fb0  mov        r2, r4
00125fb2  ldr        r1, [pc, #0x78]
00125fb4  ldr        r0, [sp, #4]
00125fb6  bl         #0x126f98
00125fba  cbnz       r0, #0x125fcc
00125fbc  movs       r3, #0x2e
00125fbe  movs       r2, #0
00125fc0  mov        r1, r2
00125fc2  ldr        r0, [sp]
00125fc4  bl         #0x1281e0
00125fc8  movs       r0, #0
00125fca  b          #0x125f04
00125fcc  add.w      r1, fp, r6
00125fd0  add.w      r0, r1, r5, lsl #9
00125fd4  movs       r3, #0
00125fd6  mov        r2, r7
00125fd8  ldr        r1, [pc, #0x50]
00125fda  bl         #0x1281f6
00125fde  movs       r3, #0x2e
00125fe0  movs       r2, #0
00125fe2  mov        r1, r2
00125fe4  ldr        r0, [sp]
00125fe6  bl         #0x1281e0
00125fea  ldr        r0, [r4, #0x1c]
00125fec  add        r0, r7
00125fee  str        r0, [r4, #0x1c]
00125ff0  ldrh.w     r1, [sl, #0x10]
00125ff4  lsls       r1, r1, #9
00125ff6  ldr        r0, [r4, #0x1c]
00125ff8  udiv       r2, r0, r1
00125ffc  mls        r0, r1, r2, r0
00126000  str        r0, [r4, #0x18]
00126002  ldrh.w     r1, [sl, #0x10]
00126006  lsls       r1, r1, #9
00126008  ldr        r0, [r4, #0x1c]
0012600a  udiv       r2, r0, r1
0012600e  mls        r0, r1, r2, r0
00126012  str        r0, [r4, #0x18]
00126014  ldr        r0, [r4, #0x18]
00126016  cbnz       r0, #0x126022
00126018  mov        r1, r4
0012601a  ldr        r0, [sp, #4]
0012601c  bl         #0x127184
00126020  str        r0, [r4, #0x14]
00126022  add.w      r0, r6, r5, lsl #9
00126026  add        r0, r7
00126028  b          #0x125f04
0012602a  movs       r0, r0
0012602c  rev        r0, r0
0012602e  movs       r2, r2
00126030  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00126034  sub        sp, #0xb4
00126036  mov        r8, r1
00126038  mov        r5, r2
0012603a  mov        sl, r3
0012603c  ldr        r0, [sp, #0xb4]
0012603e  ldr        r7, [r0, #8]
00126040  movs       r6, #0
00126042  strb       r6, [r7, #1]
00126044  add        r1, sp, #0xa4
00126046  mov        r0, r7
00126048  bl         #0x1285ec
0012604c  ldr        r0, [pc, #0x364]
0012604e  ldrb       r0, [r0]
00126050  cmp        r0, #1
00126052  bne        #0x12605a
00126054  ldr        r0, [sp, #0xb4]
00126056  bl         #0x12820c
0012605a  ldrh.w     r2, [r8]
0012605e  movs       r1, #0x19
00126060  sub.w      r0, r2, #0xfe00
00126064  subs       r0, #0xff
00126066  beq        #0x126072
00126068  strb       r1, [r7, #1]
0012606a  movs       r0, #0
0012606c  add        sp, #0xc4
0012606e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126072  movs       r4, #0
00126074  movs       r0, #0
00126076  add.w      r2, r8, r0, lsl #1
0012607a  ldrh       r2, [r2, #2]
0012607c  cbz        r2, #0x12608a
0012607e  adds       r4, r4, #1
00126080  uxth       r4, r4
00126082  adds       r0, r0, #1
00126084  uxtb       r0, r0
00126086  cmp        r0, #0xff
00126088  blo        #0x126076
0012608a  add.w      r0, r4, #0xe
0012608e  movs       r2, #0xf
00126090  udiv       r0, r0, r2
00126094  and        sb, r0, #0xff
00126098  cmp.w      sl, #0
0012609c  bne        #0x1260fc
0012609e  cbz        r5, #0x1260e0
001260a0  ldr        r0, [r5, #0xc]
001260a2  str        r0, [r7, #0x7c]
001260a4  ldr        r0, [r5, #0x10]
001260a6  str.w      r0, [r7, #0x80]
001260aa  movs       r2, #0
001260ac  movs       r3, #0x2d
001260ae  mov        r1, r2
001260b0  mov        r0, r2
001260b2  bl         #0x1281e0
001260b6  mov        fp, r0
001260b8  ldr        r0, [sp, #0xb4]
001260ba  bl         #0x1280d0
001260be  mov        r1, r0
001260c0  cbz        r1, #0x1260c8
001260c2  ldrb       r0, [r1]
001260c4  cmp        r0, #0x85
001260c6  beq        #0x1260e6
001260c8  add        r1, sp, #0xa4
001260ca  mov        r0, r7
001260cc  bl         #0x127f60
001260d0  movs       r2, #0
001260d2  movs       r3, #0x2e
001260d4  mov        r1, r2
001260d6  mov        r0, fp
001260d8  bl         #0x1281e0
001260dc  movs       r0, #0
001260de  b          #0x12606c
001260e0  strb       r1, [r7, #1]
001260e2  movs       r0, #0
001260e4  b          #0x12606c
001260e6  movs       r3, #0
001260e8  movs       r2, #0x20
001260ea  add        r0, sp, #0x6c
001260ec  bl         #0x1281f6
001260f0  movs       r2, #0
001260f2  movs       r3, #0x2e
001260f4  mov        r1, r2
001260f6  mov        r0, fp
001260f8  bl         #0x1281e0
001260fc  cmp.w      sl, #1
00126100  bne        #0x126110
00126102  mov        r1, r5
00126104  cbz        r1, #0x126110
00126106  movs       r3, #0x20
00126108  add        r2, sp, #0x4c
0012610a  ldr        r0, [sp, #0xb4]
0012610c  bl         #0x127de4
00126110  movs       r2, #0
00126112  movs       r3, #0x2d
00126114  mov        r1, r2
00126116  mov        r0, r2
00126118  bl         #0x1281e0
0012611c  mov        r5, r0
0012611e  ldr        r0, [sp, #0xb4]
00126120  bl         #0x1280d0
00126124  add        r1, sp, #0x98
00126126  mov        r0, r7
00126128  bl         #0x1285ec
0012612c  mov        r1, sb
0012612e  ldr        r0, [sp, #0xb4]
00126130  bl         #0x1280f8
00126134  cbz        r0, #0x1261a2
00126136  movs       r2, #0
00126138  movs       r3, #0x2e
0012613a  mov        r1, r2
0012613c  mov        r0, r5
0012613e  bl         #0x1281e0
00126142  add        r1, sp, #0x8c
00126144  mov        r0, r7
00126146  bl         #0x1285ec
0012614a  add        r1, sp, #0x98
0012614c  mov        r0, r7
0012614e  bl         #0x127f60
00126152  movs       r2, #0
00126154  movs       r3, #0x2d
00126156  mov        r1, r2
00126158  mov        r0, r2
0012615a  bl         #0x1281e0
0012615e  str        r0, [sp, #0xb0]
00126160  ldr        r0, [sp, #0xb4]
00126162  bl         #0x1280d0
00126166  mov        r5, r0
00126168  cbz        r5, #0x1261b4
0012616a  movs       r3, #0
0012616c  movs       r2, #0x20
0012616e  mov        r1, r5
00126170  add        r0, sp, #0x4c
00126172  bl         #0x1281f6
00126176  ldrb       r0, [r5]
00126178  and        r0, r0, #0x7f
0012617c  strb       r0, [r5]
0012617e  movs       r1, #1
00126180  ldr        r0, [sp, #0xb4]
00126182  bl         #0x127668
00126186  movs       r1, #0x6e
00126188  ldr        r0, [sp, #0xb4]
0012618a  bl         #0x127f7e
0012618e  mov        r5, r0
00126190  cbz        r5, #0x1261c4
00126192  ldrb       r0, [r5]
00126194  cmp        r0, #0x80
00126196  blo        #0x1261c4
00126198  cmp        r0, #0x85
0012619a  beq        #0x1261c4
0012619c  cmp        r0, #0xc0
0012619e  beq        #0x1261dc
001261a0  b          #0x1261e8
001261a2  b          #0x1261a4
001261a4  movs       r2, #0
001261a6  movs       r3, #0x2e
001261a8  mov        r1, r2
001261aa  mov        r0, r5
001261ac  bl         #0x1281e0
001261b0  movs       r0, #0
001261b2  b          #0x12606c
001261b4  movs       r2, #0
001261b6  movs       r3, #0x2e
001261b8  mov        r1, r2
001261ba  ldr        r0, [sp, #0xb0]
001261bc  bl         #0x1281e0
001261c0  movs       r0, #0
001261c2  b          #0x12606c
001261c4  add        r1, sp, #0x8c
001261c6  mov        r0, r7
001261c8  bl         #0x127f60
001261cc  movs       r0, #0
001261ce  movs       r2, #0
001261d0  add.w      r1, r8, #2
001261d4  mov.w      ip, #0x8000
001261d8  lsls       r5, r4, #1
001261da  b          #0x126214
001261dc  movs       r3, #0
001261de  movs       r2, #0x20
001261e0  mov        r1, r5
001261e2  add        r0, sp, #0x2c
001261e4  bl         #0x1281f6
001261e8  ldrb       r0, [r5]
001261ea  and        r0, r0, #0x7f
001261ee  strb       r0, [r5]
001261f0  movs       r1, #1
001261f2  ldr        r0, [sp, #0xb4]
001261f4  bl         #0x127668
001261f8  b          #0x126186
001261fa  lsls       r3, r0, #0x1f
001261fc  beq        #0x126202
001261fe  mov        r3, ip
00126200  b          #0x126204
00126202  movs       r3, #0
00126204  add.w      r0, r3, r0, lsr #1
00126208  ldrb       r3, [r1], #1
0012620c  add        r0, r3
0012620e  uxth       r0, r0
00126210  adds       r2, r2, #1
00126212  uxtb       r2, r2
00126214  cmp        r5, r2
00126216  bhi        #0x1261fa
00126218  movs       r1, #0xc0
0012621a  strb.w     r1, [sp, #0x2c]
0012621e  strb.w     r4, [sp, #0x2f]
00126222  strh.w     r0, [sp, #0x30]
00126226  movs       r0, #0x85
00126228  strb.w     r0, [sp, #0x6c]
0012622c  add.w      sb, sb, #1
00126230  strb.w     sb, [sp, #0x6d]
00126234  ldrb.w     r0, [sp, #0x50]
00126238  strb.w     r0, [sp, #0x70]
0012623c  movs       r2, #0
0012623e  movs       r3, #0x26
00126240  mov        r1, r2
00126242  add        r0, sp, #8
00126244  bl         #0x1281e0
00126248  movs       r2, #0
0012624a  movs       r3, #0x24
0012624c  mov        r1, r2
0012624e  add        r0, sp, #4
00126250  bl         #0x1281e0
00126254  ldrh.w     r0, [sp, #8]
00126258  ldrb.w     r1, [sp, #0xa]
0012625c  subw       r0, r0, #0x7bc
00126260  lsls       r0, r0, #9
00126262  orr.w      r0, r0, r1, lsl #5
00126266  ldrb.w     r1, [sp, #0xb]
0012626a  and        r1, r1, #0x1f
0012626e  orrs       r0, r1
00126270  ldrb.w     r1, [sp, #4]
00126274  ldrb.w     r2, [sp, #5]
00126278  lsls       r1, r1, #0xb
0012627a  orr.w      r1, r1, r2, lsl #5
0012627e  ldrb.w     r2, [sp, #6]
00126282  orr.w      r1, r1, r2, lsr #1
00126286  ldrh.w     r2, [sp, #0x54]
0012628a  strh.w     r2, [sp, #0x74]
0012628e  ldrh.w     r2, [sp, #0x56]
00126292  strh.w     r2, [sp, #0x76]
00126296  strh.w     r1, [sp, #0x78]
0012629a  strh.w     r0, [sp, #0x7a]
0012629e  strh.w     r1, [sp, #0x7c]
001262a2  strh.w     r0, [sp, #0x7e]
001262a6  movs       r0, #0xd
001262a8  strb.w     r0, [sp, #0x80]
001262ac  movs       r2, #0x70
001262ae  add        r1, sp, #0x6c
001262b0  movs       r0, #0
001262b2  bl         #0x12808c
001262b6  movs       r2, #0x73
001262b8  add        r1, sp, #0x2c
001262ba  bl         #0x12808c
001262be  mov        sl, r0
001262c0  movs       r0, #0xc1
001262c2  strb.w     r0, [sp, #0xc]
001262c6  strb.w     r6, [sp, #0xd]
001262ca  add.w      fp, r8, #2
001262ce  mov        r5, r4
001262d0  add.w      sb, sp, #0xc
001262d4  b          #0x126310
001262d6  cmp        r5, #0xf
001262d8  bls        #0x1262de
001262da  movs       r6, #0xf
001262dc  b          #0x1262e0
001262de  mov        r6, r5
001262e0  movs       r3, #1
001262e2  movs       r2, #0x1e
001262e4  movs       r1, #0
001262e6  add.w      r0, sb, #2
001262ea  bl         #0x1281f6
001262ee  lsls       r2, r6, #1
001262f0  movs       r3, #0
001262f2  mov        r1, fp
001262f4  add.w      r0, sb, #2
001262f8  bl         #0x1281f6
001262fc  add.w      fp, fp, r6, lsl #1
00126300  subs       r0, r5, r6
00126302  uxth       r5, r0
00126304  movs       r2, #0x6e
00126306  add        r1, sp, #0xc
00126308  mov        r0, sl
0012630a  bl         #0x12808c
0012630e  mov        sl, r0
00126310  cmp        r5, #0
00126312  bne        #0x1262d6
00126314  strh.w     sl, [sp, #0x6e]
00126318  add        r1, sp, #0x6c
0012631a  ldr        r0, [sp, #0xb4]
0012631c  bl         #0x128062
00126320  movs       r1, #0x6e
00126322  ldr        r0, [sp, #0xb4]
00126324  bl         #0x127f7e
00126328  cbz        r0, #0x126338
0012632a  add        r1, sp, #0x2c
0012632c  ldr        r0, [sp, #0xb4]
0012632e  bl         #0x128062
00126332  add.w      r8, r8, #2
00126336  b          #0x126388
00126338  movs       r2, #0
0012633a  movs       r3, #0x2e
0012633c  mov        r1, r2
0012633e  ldr        r0, [sp, #0xb0]
00126340  bl         #0x1281e0
00126344  movs       r0, #0
00126346  b          #0x12606c
00126348  cmp        r4, #0xf
0012634a  bls        #0x126350
0012634c  movs       r5, #0xf
0012634e  b          #0x126352
00126350  mov        r5, r4
00126352  movs       r3, #1
00126354  movs       r2, #0x1e
00126356  movs       r1, #0
00126358  add.w      r0, sb, #2
0012635c  bl         #0x1281f6
00126360  lsls       r2, r5, #1
00126362  movs       r3, #0
00126364  mov        r1, r8
00126366  add.w      r0, sb, #2
0012636a  bl         #0x1281f6
0012636e  add.w      r8, r8, r5, lsl #1
00126372  subs       r0, r4, r5
00126374  uxth       r4, r0
00126376  movs       r1, #0x6e
00126378  ldr        r0, [sp, #0xb4]
0012637a  bl         #0x127f7e
0012637e  cbz        r0, #0x1263a4
00126380  add        r1, sp, #0xc
00126382  ldr        r0, [sp, #0xb4]
00126384  bl         #0x128062
00126388  cmp        r4, #0
0012638a  bne        #0x126348
0012638c  movs       r2, #0
0012638e  movs       r3, #0x2e
00126390  mov        r1, r2
00126392  ldr        r0, [sp, #0xb0]
00126394  bl         #0x1281e0
00126398  add        r1, sp, #0xa4
0012639a  mov        r0, r7
0012639c  bl         #0x127f60
001263a0  movs       r0, #1
001263a2  b          #0x12606c
001263a4  movs       r2, #0
001263a6  movs       r3, #0x2e
001263a8  mov        r1, r2
001263aa  ldr        r0, [sp, #0xb0]
001263ac  bl         #0x1281e0
001263b0  movs       r0, #0
001263b2  b          #0x12606c
001263b4  stm        r0!, {r3}
001263b6  movs       r2, r2
001263b8  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
001263bc  mov        r6, r1
001263be  mov        r4, r3
001263c0  ldr        r0, [sp]
001263c2  ldr        r5, [r0, #8]
001263c4  movs       r0, #0
001263c6  strb       r0, [r5, #1]
001263c8  ldr        r0, [sp, #8]
001263ca  cbz        r0, #0x1263d6
001263cc  cmp        r0, #1
001263ce  beq        #0x1263ea
001263d0  cmp        r0, #2
001263d2  bne        #0x126418
001263d4  b          #0x126406
001263d6  cmp        r6, #0
001263d8  bge        #0x1263e6
001263da  movs       r0, #0x19
001263dc  strb       r0, [r5, #1]
001263de  movs       r0, #0
001263e0  add        sp, #0x10
001263e2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001263e6  mov        r7, r6
001263e8  b          #0x126420
001263ea  cmp        r6, #0
001263ec  ble        #0x1263f0
001263ee  b          #0x126400
001263f0  rsbs       r1, r6, #0
001263f2  ldr        r0, [r4, #0x1c]
001263f4  cmp        r0, r1
001263f6  bhs        #0x126400
001263f8  movs       r0, #0x19
001263fa  strb       r0, [r5, #1]
001263fc  movs       r0, #0
001263fe  b          #0x1263e0
00126400  ldr        r0, [r4, #0x1c]
00126402  adds       r7, r0, r6
00126404  b          #0x126420
00126406  cmp        r6, #0
00126408  ble        #0x126412
0012640a  movs       r0, #0x19
0012640c  strb       r0, [r5, #1]
0012640e  movs       r0, #0
00126410  b          #0x1263e0
00126412  ldr        r0, [r4, #8]
00126414  adds       r7, r0, r6
00126416  b          #0x126420
00126418  movs       r0, #0x19
0012641a  strb       r0, [r5, #1]
0012641c  movs       r0, #0
0012641e  b          #0x1263e0
00126420  nop        
00126422  ldr        r0, [r4, #8]
00126424  cmp        r0, r7
00126426  bhs        #0x126430
00126428  movs       r0, #6
0012642a  strb       r0, [r5, #1]
0012642c  movs       r0, #0
0012642e  b          #0x1263e0
00126430  ldrh       r0, [r5, #0x10]
00126432  lsls       r0, r0, #9
00126434  udiv       sl, r7, r0
00126438  ldr        r0, [r4, #4]
0012643a  str        r0, [r4, #0x14]
0012643c  ldr        r0, [r4, #0x24]
0012643e  cbz        r0, #0x126482
00126440  ldrb       r0, [r4]
00126442  and        r0, r0, #0x7f
00126446  cmp        r0, #1
00126448  bne        #0x126456
0012644a  ldr.w      sb, [r4, #0x24]
0012644e  str.w      r0, [sb, #8]
00126452  strb.w     r0, [sb, #0xd]
00126456  ldrb       r0, [r4]
00126458  and        r0, r0, #0x7f
0012645c  cmp        r0, #2
0012645e  bne        #0x12648a
00126460  ldr.w      r8, [r4, #0x24]
00126464  mov        r1, r4
00126466  ldr        r0, [sp]
00126468  bl         #0x128fd0
0012646c  ldr.w      r0, [r8]
00126470  cbnz       r0, #0x126484
00126472  ldrh       r0, [r5, #0x10]
00126474  add.w      r0, r7, r0, lsl #9
00126478  subs       r0, r0, #1
0012647a  ldrh       r1, [r5, #0x10]
0012647c  lsls       r1, r1, #9
0012647e  udiv       sl, r0, r1
00126482  b          #0x12648a
00126484  movs       r0, #1
00126486  str.w      r0, [r8, #4]
0012648a  ldr.w      fp, [r4, #0x14]
0012648e  b          #0x1264b4
00126490  mov        r1, r4
00126492  ldr        r0, [sp]
00126494  bl         #0x127184
00126498  mov        fp, r0
0012649a  cmp.w      fp, #0
0012649e  beq        #0x1264aa
001264a0  str.w      fp, [r4, #0x14]
001264a4  sub.w      sl, sl, #1
001264a8  b          #0x1264b4
001264aa  ldrb       r0, [r5, #1]
001264ac  cbnz       r0, #0x1264b0
001264ae  b          #0x1264ba
001264b0  movs       r0, #0
001264b2  b          #0x1263e0
001264b4  cmp.w      sl, #0
001264b8  bne        #0x126490
001264ba  nop        
001264bc  ldrh       r0, [r5, #0x10]
001264be  lsls       r0, r0, #9
001264c0  udiv       r1, r7, r0
001264c4  mls        r0, r0, r1, r7
001264c8  str        r0, [r4, #0x18]
001264ca  str        r7, [r4, #0x1c]
001264cc  movs       r0, #1
001264ce  b          #0x1263e0
001264d0  push       {r4, r5, lr}
001264d2  mov        r4, r0
001264d4  mov        r5, r3
001264d6  ldr        r3, [r4, #8]
001264d8  movs       r0, #0
001264da  strb       r0, [r3, #1]
001264dc  ldr        r0, [r2, #0x1c]
001264de  str        r0, [r1]
001264e0  movs       r0, #1
001264e2  pop        {r4, r5, pc}
001264e4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001264e8  sub        sp, #0x14
001264ea  mov        sb, r1
001264ec  mov        r6, r2
001264ee  mov        r4, r3
001264f0  movs       r7, #0
001264f2  ldr        r0, [sp, #0x14]
001264f4  ldr.w      fp, [r0, #8]
001264f8  movs       r0, #0
001264fa  strb.w     r0, [fp, #1]
001264fe  cbnz       r6, #0x126524
00126500  cmp.w      sb, #0
00126504  bne        #0x12651c
00126506  ldr        r0, [pc, #0x248]
00126508  ldrb       r0, [r0]
0012650a  cmp        r0, #5
0012650c  beq        #0x126524
0012650e  movs       r0, #1
00126510  ldr        r1, [pc, #0x23c]
00126512  strb       r0, [r1]
00126514  movs       r0, #2
00126516  ldr        r1, [pc, #0x23c]
00126518  str        r0, [r1]
0012651a  b          #0x126524
0012651c  movs       r0, #0
0012651e  add        sp, #0x24
00126520  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126524  ldrb       r0, [r4]
00126526  and        r0, r0, #0x7f
0012652a  cmp        r0, #4
0012652c  bne        #0x126548
0012652e  str        r6, [r4, #8]
00126530  cmp.w      sb, #0
00126534  bne        #0x126544
00126536  ldr        r0, [pc, #0x218]
00126538  ldrb       r0, [r0]
0012653a  cmp        r0, #5
0012653c  beq        #0x126544
0012653e  movs       r0, #1
00126540  ldr        r1, [pc, #0x20c]
00126542  strb       r0, [r1]
00126544  mov        r0, r6
00126546  b          #0x12651e
00126548  ldr        r0, [r4, #0x14]
0012654a  cbz        r0, #0x126558
0012654c  ldrh.w     r0, [fp, #0x10]
00126550  ldr        r1, [r4, #0x18]
00126552  cmp.w      r1, r0, lsl #9
00126556  bne        #0x1265c4
00126558  mov        r1, r4
0012655a  ldr        r0, [sp, #0x14]
0012655c  bl         #0x127184
00126560  mov        sl, r0
00126562  cmp.w      sl, #0
00126566  bne        #0x12656c
00126568  movs       r0, #0
0012656a  b          #0x12651e
0012656c  ldr        r0, [r4, #0x1c]
0012656e  cbnz       r0, #0x12657c
00126570  str.w      sl, [r4, #4]
00126574  ldrb       r0, [r4]
00126576  orr        r0, r0, #0x80
0012657a  strb       r0, [r4]
0012657c  str.w      sl, [r4, #0x14]
00126580  movs       r0, #0
00126582  str        r0, [r4, #0x18]
00126584  cmp.w      sb, #0
00126588  bne        #0x1265c4
0012658a  cbnz       r6, #0x1265c4
0012658c  sub.w      r0, sl, #2
00126590  ldrh.w     r2, [fp, #0x10]
00126594  ldr.w      r1, [fp, #0x1c]
00126598  mla        r0, r0, r2, r1
0012659c  ldr.w      r1, [fp, #4]
001265a0  add        r0, r1
001265a2  str        r0, [sp, #0x10]
001265a4  ldr        r0, [sp, #0x14]
001265a6  ldrb       r0, [r0]
001265a8  cbnz       r0, #0x1265c0
001265aa  ldr        r0, [sp, #0x14]
001265ac  movs       r3, #7
001265ae  movs       r2, #0
001265b0  mov        r1, r2
001265b2  str        r0, [sp]
001265b4  ldr.w      ip, [pc, #0x1a0]
001265b8  ldr        r0, [sp, #0x10]
001265ba  ldr.w      ip, [ip]
001265be  blx        ip
001265c0  ldr        r0, [sp, #0x10]
001265c2  b          #0x12651e
001265c4  ldr        r1, [r4, #8]
001265c6  ldr        r0, [r4, #0x1c]
001265c8  cmp        r0, r1
001265ca  bne        #0x1265f6
001265cc  ldrh.w     r0, [fp, #0x10]
001265d0  ldr        r1, [pc, #0x188]
001265d2  ldr        r1, [r1]
001265d4  adds       r1, r1, #1
001265d6  muls       r0, r1, r0
001265d8  str        r0, [sp, #0x10]
001265da  ldr        r0, [sp, #0x10]
001265dc  cmp.w      r0, #0x800000
001265e0  bhs        #0x126604
001265e2  ldr        r1, [r4, #0x18]
001265e4  ldr        r0, [sp, #0x10]
001265e6  rsb        r0, r1, r0, lsl #9
001265ea  str        r0, [sp, #0x10]
001265ec  ldr        r0, [sp, #0x10]
001265ee  cmp        r6, r0
001265f0  bls        #0x126604
001265f2  movs       r0, #0
001265f4  b          #0x12651e
001265f6  ldr        r0, [r4, #0x1c]
001265f8  add        r0, r6
001265fa  ldr        r1, [r4, #8]
001265fc  cmp        r0, r1
001265fe  bls        #0x126604
00126600  movs       r0, #0
00126602  b          #0x12651e
00126604  movs       r5, #0
00126606  str        r6, [sp, #0xc]
00126608  ldr        r6, [sp, #0xc]
0012660a  mov        r7, r6
0012660c  ldrh       r0, [r4, #0x18]
0012660e  ubfx       r0, r0, #0, #9
00126612  str        r0, [sp, #8]
00126614  ldr        r0, [sp, #8]
00126616  cbz        r0, #0x12667c
00126618  ldrd       r0, r1, [sp, #8]
0012661c  add        r0, r1
0012661e  cmp.w      r0, #0x200
00126622  bls        #0x126630
00126624  ldr        r0, [sp, #8]
00126626  rsb.w      r5, r0, #0x200
0012662a  ldr        r0, [sp, #0xc]
0012662c  subs       r7, r0, r5
0012662e  b          #0x126634
00126630  ldr        r5, [sp, #0xc]
00126632  movs       r7, #0
00126634  movs       r3, #1
00126636  mov        r2, r4
00126638  ldr        r1, [pc, #0x124]
0012663a  ldr        r0, [sp, #0x14]
0012663c  bl         #0x126f98
00126640  ldr        r2, [pc, #0x11c]
00126642  ldr        r1, [sp, #8]
00126644  adds       r0, r2, r1
00126646  movs       r3, #0
00126648  mov        r2, r5
0012664a  mov        r1, sb
0012664c  bl         #0x1281f6
00126650  movs       r3, #1
00126652  mov        r2, r4
00126654  ldr        r1, [pc, #0x108]
00126656  ldr        r0, [sp, #0x14]
00126658  bl         #0x12a7b4
0012665c  cbnz       r0, #0x126662
0012665e  movs       r0, #0
00126660  b          #0x12651e
00126662  ldr        r0, [r4, #0x1c]
00126664  add        r0, r5
00126666  str        r0, [r4, #0x1c]
00126668  ldr        r0, [r4, #0x18]
0012666a  add        r0, r5
0012666c  str        r0, [r4, #0x18]
0012666e  ldr        r1, [r4, #8]
00126670  ldr        r0, [r4, #0x1c]
00126672  cmp        r0, r1
00126674  blo        #0x12667c
00126676  ldr        r0, [r4, #8]
00126678  add        r0, r5
0012667a  str        r0, [r4, #8]
0012667c  cbnz       r7, #0x126682
0012667e  mov        r0, r5
00126680  b          #0x12651e
00126682  lsr.w      r8, r7, #9
00126686  cmp.w      r8, #0
0012668a  beq        #0x1266c8
0012668c  ldrh.w     r1, [fp, #0x10]
00126690  lsls       r1, r1, #9
00126692  ldr        r0, [r4, #0x18]
00126694  cmp        r0, r1
00126696  bne        #0x1266aa
00126698  mov        r1, r4
0012669a  ldr        r0, [sp, #0x14]
0012669c  bl         #0x127184
001266a0  mov        sl, r0
001266a2  movs       r0, #0
001266a4  str        r0, [r4, #0x18]
001266a6  str.w      sl, [r4, #0x14]
001266aa  cmp.w      sb, #0
001266ae  bne        #0x1266b4
001266b0  movs       r0, #0
001266b2  b          #0x12651e
001266b4  add.w      r1, sb, r5
001266b8  mov        r3, r8
001266ba  mov        r2, r4
001266bc  ldr        r0, [sp, #0x14]
001266be  bl         #0x12a7b4
001266c2  cbnz       r0, #0x1266c8
001266c4  movs       r0, #0
001266c6  b          #0x12651e
001266c8  ubfx       r7, r7, #0, #9
001266cc  cbnz       r7, #0x1266d4
001266ce  add.w      r0, r5, r8, lsl #9
001266d2  b          #0x12651e
001266d4  ldrh.w     r1, [fp, #0x10]
001266d8  lsls       r1, r1, #9
001266da  ldr        r0, [r4, #0x18]
001266dc  cmp        r0, r1
001266de  bne        #0x1266f2
001266e0  mov        r1, r4
001266e2  ldr        r0, [sp, #0x14]
001266e4  bl         #0x127184
001266e8  mov        sl, r0
001266ea  movs       r0, #0
001266ec  str        r0, [r4, #0x18]
001266ee  str.w      sl, [r4, #0x14]
001266f2  movs       r3, #1
001266f4  mov        r2, r4
001266f6  ldr        r1, [pc, #0x68]
001266f8  ldr        r0, [sp, #0x14]
001266fa  bl         #0x126f98
001266fe  cmp.w      sb, #0
00126702  bne        #0x126708
00126704  movs       r0, #0
00126706  b          #0x12651e
00126708  add.w      r0, sb, r5
0012670c  add.w      r1, r0, r8, lsl #9
00126710  movs       r3, #0
00126712  mov        r2, r7
00126714  ldr        r0, [pc, #0x48]
00126716  bl         #0x1281f6
0012671a  movs       r3, #1
0012671c  mov        r2, r4
0012671e  ldr        r1, [pc, #0x40]
00126720  ldr        r0, [sp, #0x14]
00126722  bl         #0x12a7b4
00126726  cbnz       r0, #0x12672c
00126728  movs       r0, #0
0012672a  b          #0x12651e
0012672c  ldr        r0, [r4, #0x1c]
0012672e  add        r0, r7
00126730  str        r0, [r4, #0x1c]
00126732  ldr        r0, [r4, #0x18]
00126734  add        r0, r7
00126736  str        r0, [r4, #0x18]
00126738  ldr        r1, [r4, #8]
0012673a  ldr        r0, [r4, #0x1c]
0012673c  cmp        r0, r1
0012673e  blo        #0x126746
00126740  ldr        r0, [r4, #8]
00126742  add        r0, r7
00126744  str        r0, [r4, #8]
00126746  add.w      r0, r5, r8, lsl #9
0012674a  add        r0, r7
0012674c  b          #0x12651e
0012674e  movs       r0, r0
00126750  stm        r0!, {r1, r3}
00126752  movs       r2, r2
00126754  add        r2, sp, #0x190
00126756  movs       r2, r2
00126758  stm        r0!, {r2, r4}
0012675a  movs       r2, r2
0012675c  .data      ; 08b8
0012675e  movs       r2, r2
00126760  rev        r0, r0
00126762  movs       r2, r2
00126764  push       {r4, r5, lr}
00126766  mov        r4, r0
00126768  mov        r5, r1
0012676a  ldr        r1, [r4, #8]
0012676c  ldrb       r0, [r1, #1]
0012676e  pop        {r4, r5, pc}
00126770  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00126774  sub        sp, #0x1c
00126776  mov        r8, r0
00126778  mov        r4, r1
0012677a  mov        sb, r2
0012677c  ldr.w      r5, [r8, #8]
00126780  movs       r0, #0
00126782  strb       r0, [r5, #1]
00126784  ldrb.w     r0, [r5, #0x85]
00126788  cmp        r0, #0x69
0012678a  beq        #0x126798
0012678c  cmp.w      sb, #1
00126790  beq        #0x126798
00126792  cmp.w      sb, #2
00126796  bne        #0x1267a4
00126798  movs       r0, #0x19
0012679a  strb       r0, [r5, #1]
0012679c  movs       r0, #0
0012679e  add        sp, #0x1c
001267a0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001267a4  movs       r3, #0x2d
001267a6  movs       r2, #0
001267a8  mov        r1, r2
001267aa  mov        r0, r2
001267ac  bl         #0x1281e0
001267b0  str        r0, [sp, #0x10]
001267b2  mov        r0, r8
001267b4  bl         #0x1280d0
001267b8  mov        r7, r0
001267ba  cbnz       r7, #0x1267cc
001267bc  movs       r3, #0x2e
001267be  movs       r2, #0
001267c0  mov        r1, r2
001267c2  ldr        r0, [sp, #0x10]
001267c4  bl         #0x1281e0
001267c8  movs       r0, #0
001267ca  b          #0x12679e
001267cc  cmp.w      sb, #0
001267d0  bne        #0x126814
001267d2  ldrb.w     r0, [r8, #1]
001267d6  cmp        r0, #2
001267d8  bne        #0x1267f0
001267da  ldrb       r0, [r7, #1]
001267dc  str        r0, [sp, #0xc]
001267de  movs       r1, #0
001267e0  mov        r0, r8
001267e2  ldr        r2, [sp, #0xc]
001267e4  bl         #0x129174
001267e8  mov        sl, r0
001267ea  str.w      sl, [r4]
001267ee  b          #0x1267fc
001267f0  ldrb       r0, [r7, #8]
001267f2  strb       r0, [r4]
001267f4  ldrb       r0, [r7, #9]
001267f6  strb       r0, [r4, #1]
001267f8  ldrb       r0, [r7, #0xa]
001267fa  strb       r0, [r4, #2]
001267fc  ldr        r0, [r4]
001267fe  bic        r0, r0, #0xff000000
00126802  str        r0, [r4]
00126804  movs       r3, #0x2e
00126806  movs       r2, #0
00126808  mov        r1, r2
0012680a  ldr        r0, [sp, #0x10]
0012680c  bl         #0x1281e0
00126810  movs       r0, #3
00126812  b          #0x12679e
00126814  ldr        r0, [r5, #0x7c]
00126816  str        r0, [sp, #0x18]
00126818  ldr.w      fp, [r5, #0x80]
0012681c  ldrb.w     r1, [r5, #0x78]
00126820  add.w      r0, r5, #0x30
00126824  add.w      r0, r0, r1, lsl #3
00126828  ldr        r0, [r0, #4]
0012682a  str        r0, [sp, #0x14]
0012682c  ldrb.w     r0, [r8, #1]
00126830  cmp        r0, #2
00126832  beq        #0x126840
00126834  movs       r3, #0
00126836  movs       r2, #0xb
00126838  mov        r1, r7
0012683a  mov        r0, sp
0012683c  bl         #0x1281f6
00126840  sub.w      r0, sb, #2
00126844  uxth       r2, r0
00126846  adds       r1, r4, #2
00126848  mov        r0, r8
0012684a  bl         #0x129d80
0012684e  mov        r6, r0
00126850  ldr        r0, [sp, #0x18]
00126852  str        r0, [r5, #0x7c]
00126854  str.w      fp, [r5, #0x80]
00126858  ldrb.w     r2, [r5, #0x78]
0012685c  add.w      r1, r5, #0x30
00126860  add.w      r1, r1, r2, lsl #3
00126864  ldr        r0, [sp, #0x14]
00126866  str        r0, [r1, #4]
00126868  cbnz       r6, #0x126898
0012686a  ldrb.w     r0, [r8, #1]
0012686e  cmp        r0, #2
00126870  beq        #0x126886
00126872  movs       r3, #0
00126874  movs       r2, #0xb
00126876  mov        r1, sp
00126878  mov        r0, r4
0012687a  bl         #0x1281f6
0012687e  movs       r0, #0
00126880  strb       r0, [r4, #0xb]
00126882  movs       r6, #0xb
00126884  b          #0x126888
00126886  movs       r6, #0
00126888  movs       r3, #0x2e
0012688a  movs       r2, #0
0012688c  mov        r1, r2
0012688e  ldr        r0, [sp, #0x10]
00126890  bl         #0x1281e0
00126894  mov        r0, r6
00126896  b          #0x12679e
00126898  movs       r0, #0
0012689a  movs       r1, #2
0012689c  add.w      r1, r1, r6, lsl #1
001268a0  strb       r0, [r4, r1]
001268a2  movs       r1, #3
001268a4  add.w      r1, r1, r6, lsl #1
001268a8  strb       r0, [r4, r1]
001268aa  movs       r0, #0xff
001268ac  strb       r0, [r4]
001268ae  movs       r0, #0xfe
001268b0  strb       r0, [r4, #1]
001268b2  movs       r3, #0x2e
001268b4  movs       r2, #0
001268b6  mov        r1, r2
001268b8  ldr        r0, [sp, #0x10]
001268ba  bl         #0x1281e0
001268be  adds       r0, r6, #2
001268c0  uxth       r0, r0
001268c2  b          #0x12679e
001268c4  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001268c8  mov        r7, r0
001268ca  mov        r4, r1
001268cc  mov        r5, r2
001268ce  mov        sb, r3
001268d0  ldr        r6, [r7, #8]
001268d2  cmp        r5, #1
001268d4  beq        #0x1268da
001268d6  cmp        r5, #2
001268d8  bne        #0x1268fe
001268da  cmp        r5, #2
001268dc  bne        #0x1268e4
001268de  movs       r0, #1
001268e0  ldr        r1, [pc, #0x48]
001268e2  strb       r0, [r1]
001268e4  ldr        r0, [pc, #0x44]
001268e6  ldrb       r0, [r0]
001268e8  cmp        r0, #1
001268ea  bne        #0x1268f2
001268ec  mov        r0, r7
001268ee  bl         #0x12820c
001268f2  ldrh       r0, [r6, #0x10]
001268f4  ldr        r1, [pc, #0x38]
001268f6  ldr        r1, [r1]
001268f8  muls       r0, r1, r0
001268fa  str        r0, [r4]
001268fc  b          #0x126924
001268fe  cmp        r5, #3
00126900  bne        #0x12691c
00126902  ldr.w      r8, [r4]
00126906  mov        r1, r8
00126908  mov        r0, r7
0012690a  bl         #0x129f94
0012690e  str        r0, [r4]
00126910  ldrh       r0, [r6, #0x10]
00126912  ldr        r1, [pc, #0x1c]
00126914  ldr        r1, [r1]
00126916  muls       r0, r1, r0
00126918  str        r0, [r4]
0012691a  b          #0x126924
0012691c  ldrh       r1, [r6, #0x10]
0012691e  ldr        r0, [r6, #0x28]
00126920  muls       r0, r1, r0
00126922  str        r0, [r4]
00126924  movs       r0, #1
00126926  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012692a  movs       r0, r0
0012692c  stm        r0!, {r3}
0012692e  movs       r2, r2
00126930  .data      ; 08b8
00126932  movs       r2, r2
00126934  push.w     {r4, r5, r6, r7, r8, lr}
00126938  sub        sp, #0x20
0012693a  mov        r5, r0
0012693c  mov        r4, r1
0012693e  mov        r7, r2
00126940  mov        r6, r3
00126942  ldr        r0, [r5, #8]
00126944  movs       r1, #0
00126946  strb       r1, [r0, #1]
00126948  cmp        r7, #0
0012694a  beq        #0x126964
0012694c  movs       r3, #0x20
0012694e  mov        r2, sp
00126950  mov        r1, r7
00126952  mov        r0, r5
00126954  bl         #0x127de4
00126958  cbz        r0, #0x12697a
0012695a  cbz        r6, #0x126990
0012695c  ldrh       r5, [r0, #0xe]
0012695e  ldrh       r6, [r0, #0xc]
00126960  cbz        r7, #0x126996
00126962  b          #0x1269a2
00126964  movs       r2, #0
00126966  movs       r3, #0x2d
00126968  mov        r1, r2
0012696a  mov        r0, r2
0012696c  bl         #0x1281e0
00126970  mov        r8, r0
00126972  mov        r0, r5
00126974  bl         #0x1280d0
00126978  b          #0x126958
0012697a  cbnz       r7, #0x126988
0012697c  movs       r2, #0
0012697e  movs       r3, #0x2e
00126980  mov        r1, r2
00126982  mov        r0, r8
00126984  bl         #0x1281e0
00126988  movs       r0, #0
0012698a  add        sp, #0x20
0012698c  pop.w      {r4, r5, r6, r7, r8, pc}
00126990  ldrh       r5, [r0, #0xa]
00126992  ldrh       r6, [r0, #8]
00126994  b          #0x126960
00126996  movs       r2, #0
00126998  movs       r3, #0x2e
0012699a  mov        r1, r2
0012699c  mov        r0, r8
0012699e  bl         #0x1281e0
001269a2  movw       r0, #0x7bc
001269a6  add.w      r0, r0, r5, lsr #9
001269aa  strh       r0, [r4]
001269ac  ubfx       r0, r5, #5, #4
001269b0  strb       r0, [r4, #2]
001269b2  and        r0, r5, #0x1f
001269b6  strb       r0, [r4, #3]
001269b8  lsrs       r0, r6, #0xb
001269ba  strb       r0, [r4, #4]
001269bc  ubfx       r0, r6, #5, #6
001269c0  strb       r0, [r4, #5]
001269c2  lsls       r0, r6, #0x1b
001269c4  lsrs       r0, r0, #0x1a
001269c6  strb       r0, [r4, #6]
001269c8  movs       r0, #1
001269ca  b          #0x12698a
001269cc  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001269d0  sub        sp, #0x48
001269d2  movs       r0, #0
001269d4  str        r0, [sp, #0x28]
001269d6  str        r0, [sp, #0x14]
001269d8  movs       r6, #0
001269da  mov.w      r8, #1
001269de  movs       r3, #0x2d
001269e0  movs       r2, #0
001269e2  mov        r1, r2
001269e4  mov        r0, r2
001269e6  bl         #0x1281e0
001269ea  str        r0, [sp, #0x38]
001269ec  movs       r4, #0
001269ee  b          #0x126a02
001269f0  add.w      r0, r4, r4, lsl #4
001269f4  ldr        r1, [pc, #0x3f0]
001269f6  ldrb.w     r0, [r1, r0, lsl #3]
001269fa  cbnz       r0, #0x1269fe
001269fc  b          #0x126a06
001269fe  adds       r0, r4, #1
00126a00  uxtb       r4, r0
00126a02  cmp        r4, #2
00126a04  blt        #0x1269f0
00126a06  nop        
00126a08  cmp        r4, #2
00126a0a  bne        #0x126a20
00126a0c  movs       r3, #0x2e
00126a0e  movs       r2, #0
00126a10  mov        r1, r2
00126a12  ldr        r0, [sp, #0x38]
00126a14  bl         #0x1281e0
00126a18  subs       r0, r4, #3
00126a1a  add        sp, #0x54
00126a1c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126a20  ldr        r5, [sp, #0x4c]
00126a22  ldr        r1, [pc, #0x3c8]
00126a24  ldr        r0, [sp, #0x48]
00126a26  str        r0, [r1]
00126a28  movs       r3, #4
00126a2a  movs       r2, #0
00126a2c  mov        r1, r2
00126a2e  mov        r0, r2
00126a30  ldr.w      ip, [pc, #0x3b8]
00126a34  str        r5, [sp]
00126a36  ldr.w      ip, [ip]
00126a3a  blx        ip
00126a3c  and        r8, r0, #0xff
00126a40  str        r6, [sp, #0x40]
00126a42  movs       r3, #0
00126a44  movs       r2, #1
00126a46  ldr        r1, [pc, #0x3a8]
00126a48  str        r5, [sp]
00126a4a  ldr.w      ip, [pc, #0x3a0]
00126a4e  ldr        r0, [sp, #0x40]
00126a50  ldr.w      ip, [ip]
00126a54  blx        ip
00126a56  movs       r0, #0
00126a58  ldr        r1, [pc, #0x398]
00126a5a  str        r0, [r1]
00126a5c  ldr        r0, [pc, #0x390]
00126a5e  ldrh.w     r0, [r0, #0x1fe]
00126a62  movw       r1, #0xaa55
00126a66  cmp        r0, r1
00126a68  beq        #0x126a7c
00126a6a  movs       r3, #0x2e
00126a6c  movs       r2, #0
00126a6e  mov        r1, r2
00126a70  ldr        r0, [sp, #0x38]
00126a72  bl         #0x1281e0
00126a76  mov.w      r0, #-1
00126a7a  b          #0x126a1a
00126a7c  ldr        r0, [pc, #0x370]
00126a7e  ldrb.w     r0, [r0, #0x1be]
00126a82  cbz        r0, #0x126a8e
00126a84  ldr        r0, [pc, #0x368]
00126a86  ldrb.w     r0, [r0, #0x1be]
00126a8a  cmp        r0, #0x80
00126a8c  bne        #0x126b48
00126a8e  movs       r7, #0
00126a90  movs       r0, #0
00126a92  str        r0, [sp, #0x44]
00126a94  b          #0x126ace
00126a96  ldr        r0, [pc, #0x360]
00126a98  ldrh       r0, [r0, r7]
00126a9a  str        r0, [sp, #0x3c]
00126a9c  ldr        r0, [pc, #0x358]
00126a9e  add        r0, r7
00126aa0  ldrh       r1, [r0, #2]
00126aa2  ldr        r0, [sp, #0x3c]
00126aa4  add.w      r0, r0, r1, lsl #16
00126aa8  str        r0, [sp, #0x3c]
00126aaa  ldr        r0, [pc, #0x34c]
00126aac  subs       r0, r0, #4
00126aae  ldrh.w     fp, [r0, r7]
00126ab2  add        r0, r7
00126ab4  ldrh       r0, [r0, #2]
00126ab6  add.w      fp, fp, r0, lsl #16
00126aba  ldr        r0, [sp, #0x3c]
00126abc  cbz        r0, #0x126ac6
00126abe  cmp.w      fp, #0
00126ac2  beq        #0x126ac6
00126ac4  b          #0x126ad4
00126ac6  adds       r7, #0x10
00126ac8  ldr        r0, [sp, #0x44]
00126aca  adds       r0, r0, #1
00126acc  str        r0, [sp, #0x44]
00126ace  ldr        r0, [sp, #0x44]
00126ad0  cmp        r0, #4
00126ad2  blo        #0x126a96
00126ad4  nop        
00126ad6  mul        r6, fp, r8
00126ada  str        r6, [sp, #0x40]
00126adc  ldr        r1, [pc, #0x310]
00126ade  add.w      r0, r7, #0x1c2
00126ae2  ldrb       r0, [r1, r0]
00126ae4  cmp        r0, #5
00126ae6  bne        #0x126b34
00126ae8  movs       r3, #0
00126aea  movs       r2, #1
00126aec  str        r5, [sp]
00126aee  ldr.w      ip, [pc, #0x2fc]
00126af2  ldr        r0, [sp, #0x40]
00126af4  ldr.w      ip, [ip]
00126af8  blx        ip
00126afa  ldr        r0, [pc, #0x2f4]
00126afc  ldrb       r0, [r0]
00126afe  cmp        r0, #0xeb
00126b00  beq        #0x126b48
00126b02  ldr        r0, [pc, #0x2ec]
00126b04  ldrb       r0, [r0]
00126b06  cmp        r0, #0xe9
00126b08  beq        #0x126b48
00126b0a  ldr        r0, [pc, #0x2e4]
00126b0c  ldrh.w     fp, [r0, #0x1c6]
00126b10  ldrh.w     r0, [r0, #0x1c8]
00126b14  add.w      fp, fp, r0, lsl #16
00126b18  mla        r6, fp, r8, r6
00126b1c  str        r6, [sp, #0x40]
00126b1e  movs       r3, #0
00126b20  movs       r2, #1
00126b22  ldr        r1, [pc, #0x2cc]
00126b24  str        r5, [sp]
00126b26  ldr.w      ip, [pc, #0x2c4]
00126b2a  ldr        r0, [sp, #0x40]
00126b2c  ldr.w      ip, [ip]
00126b30  blx        ip
00126b32  b          #0x126b48
00126b34  movs       r3, #0
00126b36  movs       r2, #1
00126b38  ldr        r1, [pc, #0x2b4]
00126b3a  str        r5, [sp]
00126b3c  ldr.w      ip, [pc, #0x2ac]
00126b40  ldr        r0, [sp, #0x40]
00126b42  ldr.w      ip, [ip]
00126b46  blx        ip
00126b48  ldr        r0, [pc, #0x2a4]
00126b4a  ldrb       r0, [r0]
00126b4c  cmp        r0, #0xeb
00126b4e  beq        #0x126b6a
00126b50  ldr        r0, [pc, #0x29c]
00126b52  ldrb       r0, [r0]
00126b54  cmp        r0, #0xe9
00126b56  beq        #0x126b6a
00126b58  movs       r3, #0x2e
00126b5a  movs       r2, #0
00126b5c  mov        r1, r2
00126b5e  ldr        r0, [sp, #0x38]
00126b60  bl         #0x1281e0
00126b64  mov.w      r0, #-1
00126b68  b          #0x126a1a
00126b6a  ldr        r0, [pc, #0x284]
00126b6c  ldrb.w     r0, [r0, #0x6a]
00126b70  cbz        r0, #0x126b8c
00126b72  movs       r0, #0
00126b74  ldr        r1, [pc, #0x278]
00126b76  strb.w     r0, [r1, #0x6a]
00126b7a  movs       r3, #1
00126b7c  mov        r2, r3
00126b7e  str        r5, [sp]
00126b80  ldr.w      ip, [pc, #0x268]
00126b84  ldr        r0, [sp, #0x40]
00126b86  ldr.w      ip, [ip]
00126b8a  blx        ip
00126b8c  ldr        r0, [pc, #0x260]
00126b8e  ldr        r0, [r0, #0x4c]
00126b90  str        r0, [sp, #0x10]
00126b92  ldr        r0, [sp, #0x10]
00126b94  cbz        r0, #0x126ba8
00126b96  movs       r3, #0x2e
00126b98  movs       r2, #0
00126b9a  mov        r1, r2
00126b9c  ldr        r0, [sp, #0x38]
00126b9e  bl         #0x1281e0
00126ba2  mov.w      r0, #-1
00126ba6  b          #0x126a1a
00126ba8  ldr        r0, [pc, #0x244]
00126baa  ldr        r0, [r0, #0x48]
00126bac  mul        r0, r0, r8
00126bb0  str        r0, [sp, #0x10]
00126bb2  ldr        r0, [pc, #0x23c]
00126bb4  ldr        r0, [r0, #0x50]
00126bb6  mul        r0, r0, r8
00126bba  str        r0, [sp, #0x1c]
00126bbc  ldr        r0, [pc, #0x230]
00126bbe  ldr        r0, [r0, #0x54]
00126bc0  mul        r0, r0, r8
00126bc4  str        r0, [sp, #0x24]
00126bc6  ldr        r0, [pc, #0x228]
00126bc8  ldr        r0, [r0, #0x58]
00126bca  mul        r0, r0, r8
00126bce  str        r0, [sp, #0x18]
00126bd0  ldr        r0, [pc, #0x21c]
00126bd2  ldr        r0, [r0, #0x5c]
00126bd4  str        r0, [sp, #0xc]
00126bd6  ldr        r0, [pc, #0x218]
00126bd8  ldr.w      sl, [r0, #0x60]
00126bdc  ldrb.w     r1, [r0, #0x6d]
00126be0  movs       r0, #1
00126be2  lsls       r0, r1
00126be4  mul        r0, r0, r8
00126be8  uxth       r0, r0
00126bea  str        r0, [sp, #0x20]
00126bec  add.w      r0, r4, r4, lsl #4
00126bf0  ldr        r1, [pc, #0x1f4]
00126bf2  add.w      r0, r1, r0, lsl #3
00126bf6  str.w      sl, [r0, #0x7c]
00126bfa  movs       r1, #0
00126bfc  add.w      r0, r4, r4, lsl #4
00126c00  ldr        r2, [pc, #0x1e4]
00126c02  add.w      r0, r2, r0, lsl #3
00126c06  strb.w     r1, [r0, #0x78]
00126c0a  add.w      r0, r4, r4, lsl #4
00126c0e  mov        r1, r2
00126c10  add.w      r0, r1, r0, lsl #3
00126c14  str.w      sl, [r0, #0x30]
00126c18  movs       r1, #0
00126c1a  add.w      r0, r4, r4, lsl #4
00126c1e  add.w      r0, r2, r0, lsl #3
00126c22  str        r1, [r0, #0x34]
00126c24  movs       r0, #0xe0
00126c26  add.w      r1, r4, r4, lsl #4
00126c2a  add.w      r1, r2, r1, lsl #3
00126c2e  strb.w     r0, [r1, #0x84]
00126c32  movs       r0, #0x69
00126c34  add.w      r1, r4, r4, lsl #4
00126c38  add.w      r1, r2, r1, lsl #3
00126c3c  strb.w     r0, [r1, #0x85]
00126c40  add.w      r1, r4, r4, lsl #4
00126c44  add.w      r1, r2, r1, lsl #3
00126c48  ldr        r0, [sp, #0x28]
00126c4a  str        r0, [r1, #8]
00126c4c  add.w      r1, r4, r4, lsl #4
00126c50  add.w      r1, r2, r1, lsl #3
00126c54  ldr        r0, [sp, #0x24]
00126c56  str        r0, [r1, #0xc]
00126c58  add.w      r1, r4, r4, lsl #4
00126c5c  add.w      r1, r2, r1, lsl #3
00126c60  ldr        r0, [sp, #0x20]
00126c62  strh       r0, [r1, #0x10]
00126c64  add.w      r1, r4, r4, lsl #4
00126c68  add.w      r1, r2, r1, lsl #3
00126c6c  ldr        r0, [sp, #0x1c]
00126c6e  str        r0, [r1, #0x14]
00126c70  movs       r0, #0
00126c72  add.w      r1, r4, r4, lsl #4
00126c76  add.w      r1, r2, r1, lsl #3
00126c7a  str        r0, [r1, #0x18]
00126c7c  add.w      r1, r4, r4, lsl #4
00126c80  add.w      r1, r2, r1, lsl #3
00126c84  ldr        r0, [sp, #0x18]
00126c86  str        r0, [r1, #0x1c]
00126c88  add.w      r1, r4, r4, lsl #4
00126c8c  add.w      r1, r2, r1, lsl #3
00126c90  ldr        r0, [sp, #0x14]
00126c92  strh       r0, [r1, #0x20]
00126c94  add.w      r1, r4, r4, lsl #4
00126c98  add.w      r1, r2, r1, lsl #3
00126c9c  ldr        r0, [sp, #0x10]
00126c9e  str        r0, [r1, #0x24]
00126ca0  add.w      r1, r4, r4, lsl #4
00126ca4  add.w      r1, r2, r1, lsl #3
00126ca8  ldr        r0, [sp, #0xc]
00126caa  str        r0, [r1, #0x28]
00126cac  add.w      r0, r4, r4, lsl #4
00126cb0  mov        r1, r2
00126cb2  add.w      r0, r1, r0, lsl #3
00126cb6  str        r6, [r0, #4]
00126cb8  bl         #0x128af4
00126cbc  str        r0, [sp, #0x34]
00126cbe  ldr        r0, [sp, #0x34]
00126cc0  cmp        r0, #2
00126cc2  bne        #0x126cd6
00126cc4  movs       r3, #0x2e
00126cc6  movs       r2, #0
00126cc8  mov        r1, r2
00126cca  ldr        r0, [sp, #0x38]
00126ccc  bl         #0x1281e0
00126cd0  mov.w      r0, #-1
00126cd4  b          #0x126a1a
00126cd6  ldrb       r0, [r5]
00126cd8  ldr        r1, [pc, #0x120]
00126cda  strb       r0, [r1]
00126cdc  mov        r0, r1
00126cde  ldrb       r0, [r0]
00126ce0  cbnz       r0, #0x126ce8
00126ce2  ldrb       r0, [r5, #2]
00126ce4  ldr        r1, [pc, #0x118]
00126ce6  strb       r0, [r1]
00126ce8  ldr        r0, [sp, #0x34]
00126cea  cmp        r0, #0
00126cec  bne        #0x126de4
00126cee  ldr        r1, [pc, #0x114]
00126cf0  str        r0, [r1]
00126cf2  ldr        r0, [sp, #0x24]
00126cf4  cmp.w      r0, #0x4000
00126cf8  bhi        #0x126cfe
00126cfa  movs       r0, #1
00126cfc  b          #0x126d08
00126cfe  ldr        r0, [sp, #0x24]
00126d00  add.w      r0, r0, #0x4000
00126d04  subs       r0, r0, #1
00126d06  lsrs       r0, r0, #0xe
00126d08  ldr        r1, [pc, #0xfc]
00126d0a  str        r0, [r1]
00126d0c  mov.w      r0, #-1
00126d10  ldr        r1, [pc, #0xf8]
00126d12  str        r0, [r1]
00126d14  movs       r0, #0
00126d16  ldr        r1, [pc, #0xf8]
00126d18  strh       r0, [r1]
00126d1a  ldr        r1, [pc, #0xf8]
00126d1c  strh       r0, [r1]
00126d1e  movs       r3, #0x12
00126d20  mov.w      r2, #0x200
00126d24  mov.w      r1, #0xa40000
00126d28  ldr        r0, [pc, #0xc4]
00126d2a  bl         #0x1281e0
00126d2e  ldr        r0, [pc, #0xc0]
00126d30  ldrb       r0, [r0, #1]
00126d32  str        r0, [sp, #0x30]
00126d34  ldr        r0, [pc, #0xb8]
00126d36  ldrb       r0, [r0, #2]
00126d38  str        r0, [sp, #0x2c]
00126d3a  movs       r3, #0x12
00126d3c  mov.w      r2, #0x200
00126d40  mov.w      r1, #0xa00000
00126d44  ldr        r0, [pc, #0xa8]
00126d46  bl         #0x1281e0
00126d4a  ldr.w      sb, [pc, #0xa4]
00126d4e  ldr        r0, [pc, #0xac]
00126d50  ldrb       r0, [r0]
00126d52  cbnz       r0, #0x126d62
00126d54  ldr        r0, [sp, #0x30]
00126d56  cmp        r0, #1
00126d58  beq        #0x126d62
00126d5a  ldr        r0, [pc, #0xa4]
00126d5c  ldrb       r0, [r0]
00126d5e  cmp        r0, #3
00126d60  bne        #0x126d7a
00126d62  ldr        r0, [pc, #0x98]
00126d64  ldrb       r0, [r0]
00126d66  cmp        r0, #1
00126d68  bne        #0x126e38
00126d6a  ldr        r0, [pc, #0xac]
00126d6c  ldrb       r0, [r0]
00126d6e  and        r0, r0, #0x80
00126d72  cbnz       r0, #0x126de6
00126d74  ldr        r0, [sp, #0x2c]
00126d76  cmp        r0, #1
00126d78  beq        #0x126e38
00126d7a  add.w      r0, sb, #0x1c4
00126d7e  ldr        r1, [pc, #0x7c]
00126d80  ldrb       r1, [r1]
00126d82  ldrh.w     r0, [r0, r1, lsl #1]
00126d86  movw       r1, #0x1234
00126d8a  cmp        r0, r1
00126d8c  bne        #0x126e38
00126d8e  movs       r0, #0
00126d90  ldr        r1, [pc, #0x88]
00126d92  strb       r0, [r1]
00126d94  add.w      r0, sb, #0x1d0
00126d98  ldr        r1, [pc, #0x60]
00126d9a  ldrb       r1, [r1]
00126d9c  ldr.w      r0, [r0, r1, lsl #2]
00126da0  ldr        r1, [pc, #0x7c]
00126da2  str        r0, [r1]
00126da4  add.w      r0, sb, #0x1dc
00126da8  ldr        r1, [pc, #0x50]
00126daa  ldrb       r1, [r1]
00126dac  ldr.w      r0, [r0, r1, lsl #2]
00126db0  ldr        r1, [pc, #0x70]
00126db2  str        r0, [r1]
00126db4  add.w      r0, sb, #0x1e8
00126db8  ldr        r1, [pc, #0x40]
00126dba  ldrb       r1, [r1]
00126dbc  ldr.w      r0, [r0, r1, lsl #2]
00126dc0  ldr        r1, [pc, #0x64]
00126dc2  str        r0, [r1]
00126dc4  add.w      r0, sb, #0x1f4
00126dc8  ldr        r1, [pc, #0x30]
00126dca  ldrb       r1, [r1]
00126dcc  ldrh.w     r0, [r0, r1, lsl #2]
00126dd0  ldr        r1, [pc, #0x3c]
00126dd2  strh       r0, [r1]
00126dd4  movs       r3, #0xb
00126dd6  movs       r2, #2
00126dd8  ldr        r0, [pc, #0x48]
00126dda  ldr        r1, [r0]
00126ddc  adr        r0, #0x4c
00126dde  bl         #0x1281f6
00126de2  b          #0x126e52
00126de4  b          #0x126f34
00126de6  b          #0x126e38
00126de8  .data      ; f0b8
00126dea  movs       r2, r2
00126dec  stm        r0!, {r2, r4}
00126dee  movs       r2, r2
00126df0  rev        r0, r0
00126df2  movs       r2, r2
00126df4  .data      ; 00c0
00126df6  movs       r2, r2
00126df8  cbnz       r2, #0x126e6e
00126dfa  movs       r2, r2
00126dfc  stm        r0!, {r0, r3}
00126dfe  movs       r2, r2
00126e00  stm        r0!, {r4}
00126e02  movs       r2, r2
00126e04  add        r2, sp, #0x190
00126e06  movs       r2, r2
00126e08  .data      ; 00b8
00126e0a  movs       r2, r2
00126e0c  .data      ; 04b8
00126e0e  movs       r2, r2
00126e10  .data      ; 24b8
00126e12  movs       r2, r2
00126e14  .data      ; 0cb8
00126e16  movs       r2, r2
00126e18  cmp        r6, #0x7c
00126e1a  movs       r0, r4
00126e1c  stm        r0!, {r3}
00126e1e  movs       r2, r2
00126e20  .data      ; 08b8
00126e22  movs       r2, r2
00126e24  .data      ; 28b8
00126e26  movs       r2, r2
00126e28  .data      ; 2cb8
00126e2a  movs       r2, r2
00126e2c  ldr        r6, [r5, #0x74]
00126e2e  strb       r0, [r4, #0xc]
00126e30  str        r3, [r4, #0x14]
00126e32  subs       r2, #0x6e
00126e34  movs       r0, r0
00126e36  movs       r0, r0
00126e38  movs       r0, #1
00126e3a  ldr        r1, [pc, #0x120]
00126e3c  strb       r0, [r1]
00126e3e  movs       r0, #0
00126e40  ldr        r1, [pc, #0x11c]
00126e42  str        r0, [r1]
00126e44  movs       r3, #0xb
00126e46  movs       r2, #2
00126e48  ldr        r0, [pc, #0x118]
00126e4a  ldr        r1, [r0]
00126e4c  adr        r0, #0x118
00126e4e  bl         #0x1281f6
00126e52  ldr        r0, [pc, #0x11c]
00126e54  ldrb       r0, [r0]
00126e56  cbnz       r0, #0x126eb2
00126e58  movs       r3, #6
00126e5a  movs       r2, #0
00126e5c  mov        r1, r2
00126e5e  movs       r0, #1
00126e60  ldr.w      ip, [pc, #0x110]
00126e64  str        r5, [sp]
00126e66  ldr.w      ip, [ip]
00126e6a  blx        ip
00126e6c  uxtb       r0, r0
00126e6e  str        r0, [sp, #8]
00126e70  ldr        r0, [sp, #8]
00126e72  cmp        r0, #2
00126e74  beq        #0x126ea4
00126e76  movs       r3, #6
00126e78  movs       r2, #0
00126e7a  mov        r1, r2
00126e7c  movs       r0, #2
00126e7e  ldr.w      ip, [pc, #0xf4]
00126e82  str        r5, [sp]
00126e84  ldr.w      ip, [ip]
00126e88  blx        ip
00126e8a  ldr        r1, [pc, #0xec]
00126e8c  strh       r0, [r1]
00126e8e  add.w      r0, r4, r4, lsl #4
00126e92  ldr        r1, [pc, #0xe8]
00126e94  add.w      r0, r1, r0, lsl #3
00126e98  str        r0, [r5, #8]
00126e9a  mov        r1, sl
00126e9c  mov        r0, r5
00126e9e  bl         #0x123fe4
00126ea2  b          #0x126ef6
00126ea4  movs       r0, #1
00126ea6  ldr        r1, [pc, #0xd0]
00126ea8  strh       r0, [r1]
00126eaa  movs       r0, #5
00126eac  ldr        r1, [pc, #0xd0]
00126eae  strb       r0, [r1]
00126eb0  b          #0x126ef6
00126eb2  ldr        r0, [pc, #0xbc]
00126eb4  ldrb       r0, [r0]
00126eb6  cmp        r0, #1
00126eb8  bne        #0x126ed8
00126eba  lsls       r0, r0, #9
00126ebc  ldr        r1, [pc, #0xb8]
00126ebe  strh       r0, [r1]
00126ec0  add.w      r0, sl, #1
00126ec4  add.w      r1, r4, r4, lsl #4
00126ec8  ldr        r2, [pc, #0xb0]
00126eca  add.w      r1, r2, r1, lsl #3
00126ece  str        r0, [r1, #0x2c]
00126ed0  movs       r0, #0
00126ed2  ldr        r1, [pc, #0xac]
00126ed4  strb       r0, [r1]
00126ed6  b          #0x126ef6
00126ed8  mov.w      r0, #0x200
00126edc  ldr        r1, [pc, #0x98]
00126ede  strh       r0, [r1]
00126ee0  add.w      r0, sl, #1
00126ee4  add.w      r1, r4, r4, lsl #4
00126ee8  ldr        r2, [pc, #0x90]
00126eea  add.w      r1, r2, r1, lsl #3
00126eee  str        r0, [r1, #0x2c]
00126ef0  movs       r0, #5
00126ef2  ldr        r1, [pc, #0x8c]
00126ef4  strb       r0, [r1]
00126ef6  movs       r3, #1
00126ef8  lsls       r2, r3, #9
00126efa  movs       r1, #0
00126efc  ldr        r0, [pc, #0x84]
00126efe  bl         #0x1281f6
00126f02  movs       r0, #0
00126f04  ldr        r1, [pc, #0x80]
00126f06  str        r0, [r1]
00126f08  ldr        r0, [sp, #0x18]
00126f0a  add        r0, r6
00126f0c  ldr        r1, [pc, #0x7c]
00126f0e  str        r0, [r1]
00126f10  ldrb       r0, [r5, #1]
00126f12  cbnz       r0, #0x126f20
00126f14  mov        r0, r1
00126f16  ldr        r1, [r0]
00126f18  ldr        r0, [sp, #0x20]
00126f1a  add        r0, r1
00126f1c  ldr        r1, [pc, #0x6c]
00126f1e  str        r0, [r1]
00126f20  movs       r0, #0
00126f22  ldr        r1, [pc, #0x6c]
00126f24  str        r0, [r1]
00126f26  movs       r0, #2
00126f28  ldr        r1, [pc, #0x68]
00126f2a  strb       r0, [r1]
00126f2c  bl         #0x128ad4
00126f30  bl         #0x123828
00126f34  movs       r0, #0x7f
00126f36  add.w      r1, r4, r4, lsl #4
00126f3a  ldr        r2, [pc, #0x40]
00126f3c  strb.w     r0, [r2, r1, lsl #3]
00126f40  add.w      r0, r4, r4, lsl #4
00126f44  mov        r1, r2
00126f46  add.w      r0, r1, r0, lsl #3
00126f4a  str        r0, [r5, #8]
00126f4c  movs       r3, #0x2e
00126f4e  movs       r2, #0
00126f50  mov        r1, r2
00126f52  ldr        r0, [sp, #0x38]
00126f54  bl         #0x1281e0
00126f58  movs       r0, #0
00126f5a  b          #0x126a1a
00126f5c  stm        r0!, {r3}
00126f5e  movs       r2, r2
00126f60  .data      ; 08b8
00126f62  movs       r2, r2
00126f64  .data      ; 28b8
00126f66  movs       r2, r2
00126f68  str        r3, [r6, #0x34]
00126f6a  str        r0, [r4, #0x60]
00126f6c  strb       r1, [r4, #0x11]
00126f6e  movs       r2, r7
00126f70  stm        r0!, {r0, r3}
00126f72  movs       r2, r2
00126f74  stm        r0!, {r2, r4}
00126f76  movs       r2, r2
00126f78  .data      ; 26b8
00126f7a  movs       r2, r2
00126f7c  .data      ; f0b8
00126f7e  movs       r2, r2
00126f80  stm        r0!, {r1, r3}
00126f82  movs       r2, r2
00126f84  bkpt       #0
00126f86  movs       r2, r2
00126f88  .data      ; 00c0
00126f8a  movs       r2, r2
00126f8c  .data      ; 10b8
00126f8e  movs       r2, r2
00126f90  .data      ; 14b8
00126f92  movs       r2, r2
00126f94  stm        r0!, {r0, r1, r3}
00126f96  movs       r2, r2
00126f98  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00126f9c  sub        sp, #0x14
00126f9e  mov        r5, r2
00126fa0  mov        r8, r3
00126fa2  ldr        r0, [sp, #0x14]
00126fa4  ldr        r4, [r0, #8]
00126fa6  ldr        r1, [pc, #0x1c8]
00126fa8  ldr        r0, [sp, #0x18]
00126faa  cmp        r0, r1
00126fac  bne        #0x126fb4
00126fae  movs       r0, #0
00126fb0  ldr        r1, [pc, #0x1c0]
00126fb2  str        r0, [r1]
00126fb4  ldr        r0, [r5, #0x1c]
00126fb6  lsrs       r0, r0, #9
00126fb8  ldrh       r1, [r4, #0x10]
00126fba  udiv       r2, r0, r1
00126fbe  mls        r1, r1, r2, r0
00126fc2  ldr        r0, [r5, #0x14]
00126fc4  subs       r0, r0, #2
00126fc6  ldrh       r2, [r4, #0x10]
00126fc8  mla        r0, r0, r2, r1
00126fcc  str        r0, [sp, #0x10]
00126fce  ldr        r0, [sp, #0x10]
00126fd0  add        r0, r8
00126fd2  ldr        r1, [r4, #0x24]
00126fd4  cmp        r0, r1
00126fd6  bls        #0x126fe0
00126fd8  movs       r0, #0
00126fda  add        sp, #0x24
00126fdc  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126fe0  ldr        r1, [r4, #0x1c]
00126fe2  ldr        r0, [sp, #0x10]
00126fe4  add        r0, r1
00126fe6  ldr        r1, [r4, #4]
00126fe8  adds       r6, r0, r1
00126fea  ldr        r0, [pc, #0x18c]
00126fec  ldr        r0, [r0]
00126fee  cmp        r6, r0
00126ff0  blo        #0x126ff8
00126ff2  ldr        r0, [pc, #0x188]
00126ff4  ldr        r0, [r0]
00126ff6  add        r6, r0
00126ff8  movs       r7, #0
00126ffa  str.w      r8, [sp, #0xc]
00126ffe  ldr        r0, [r5, #0x1c]
00127000  lsrs       r0, r0, #9
00127002  ldrh       r1, [r4, #0x10]
00127004  udiv       r2, r0, r1
00127008  mls        fp, r1, r2, r0
0012700c  cmp.w      fp, #0
00127010  beq        #0x127050
00127012  add.w      r0, fp, r8
00127016  ldrh       r1, [r4, #0x10]
00127018  cmp        r0, r1
0012701a  bls        #0x12702a
0012701c  ldrh       r0, [r4, #0x10]
0012701e  sub.w      r7, r0, fp
00127022  sub.w      r0, r8, r7
00127026  str        r0, [sp, #0xc]
00127028  b          #0x127030
0012702a  mov        r7, r8
0012702c  movs       r0, #0
0012702e  str        r0, [sp, #0xc]
00127030  ldr        r0, [sp, #0x14]
00127032  movs       r3, #0
00127034  mov        r2, r7
00127036  str        r0, [sp]
00127038  mov        r0, r6
0012703a  ldr.w      ip, [pc, #0x144]
0012703e  ldr        r1, [sp, #0x18]
00127040  ldr.w      ip, [ip]
00127044  blx        ip
00127046  cbz        r0, #0x127050
00127048  movs       r0, #2
0012704a  strb       r0, [r4, #1]
0012704c  movs       r0, #0
0012704e  b          #0x126fda
00127050  ldrh       r1, [r4, #0x10]
00127052  ldr        r0, [sp, #0xc]
00127054  udiv       sb, r0, r1
00127058  cmp.w      sb, #0
0012705c  beq        #0x1270e4
0012705e  cbz        r7, #0x127072
00127060  mov        r1, r5
00127062  ldr        r0, [sp, #0x14]
00127064  bl         #0x127184
00127068  str        r0, [r5, #0x14]
0012706a  ldr        r0, [r5, #0x14]
0012706c  cbnz       r0, #0x127072
0012706e  movs       r0, #0
00127070  b          #0x126fda
00127072  mov.w      sl, #0
00127076  b          #0x1270e0
00127078  ldr        r1, [r4, #0x1c]
0012707a  ldr        r0, [r5, #0x14]
0012707c  subs       r0, r0, #2
0012707e  ldrh       r2, [r4, #0x10]
00127080  mla        r0, r0, r2, r1
00127084  ldr        r1, [r4, #4]
00127086  adds       r6, r0, r1
00127088  ldr        r0, [pc, #0xec]
0012708a  ldr        r0, [r0]
0012708c  cmp        r6, r0
0012708e  blo        #0x127096
00127090  ldr        r0, [pc, #0xe8]
00127092  ldr        r0, [r0]
00127094  add        r6, r0
00127096  ldr        r0, [sp, #0x14]
00127098  str        r0, [sp]
0012709a  ldrh       r2, [r4, #0x10]
0012709c  mla        r0, sl, r2, r7
001270a0  ldr        r3, [sp, #0x18]
001270a2  add.w      r1, r3, r0, lsl #9
001270a6  movs       r3, #0
001270a8  mov        r0, r6
001270aa  ldr.w      ip, [pc, #0xd4]
001270ae  ldr.w      ip, [ip]
001270b2  blx        ip
001270b4  str        r0, [sp, #8]
001270b6  ldr        r0, [sp, #8]
001270b8  cbz        r0, #0x1270c2
001270ba  movs       r0, #2
001270bc  strb       r0, [r4, #1]
001270be  movs       r0, #0
001270c0  b          #0x126fda
001270c2  sub.w      r0, sb, #1
001270c6  cmp        r0, sl
001270c8  beq        #0x1270dc
001270ca  mov        r1, r5
001270cc  ldr        r0, [sp, #0x14]
001270ce  bl         #0x127184
001270d2  str        r0, [r5, #0x14]
001270d4  ldr        r0, [r5, #0x14]
001270d6  cbnz       r0, #0x1270dc
001270d8  movs       r0, #0
001270da  b          #0x126fda
001270dc  add.w      sl, sl, #1
001270e0  cmp        sl, sb
001270e2  blo        #0x127078
001270e4  ldrh       r1, [r4, #0x10]
001270e6  ldr        r0, [sp, #0xc]
001270e8  udiv       r2, r0, r1
001270ec  mls        r0, r1, r2, r0
001270f0  str        r0, [sp, #0xc]
001270f2  ldr        r0, [sp, #0xc]
001270f4  cbnz       r0, #0x1270fa
001270f6  movs       r0, #1
001270f8  b          #0x126fda
001270fa  cmp.w      sb, #0
001270fe  beq        #0x127102
00127100  cbz        r7, #0x12710c
00127102  add.w      r0, fp, r7
00127106  ldrh       r1, [r4, #0x10]
00127108  cmp        r0, r1
0012710a  blo        #0x12711e
0012710c  mov        r1, r5
0012710e  ldr        r0, [sp, #0x14]
00127110  bl         #0x127184
00127114  str        r0, [r5, #0x14]
00127116  ldr        r0, [r5, #0x14]
00127118  cbnz       r0, #0x12711e
0012711a  movs       r0, #0
0012711c  b          #0x126fda
0012711e  ldr        r1, [r4, #0x1c]
00127120  ldr        r0, [r5, #0x14]
00127122  subs       r0, r0, #2
00127124  ldrh       r2, [r4, #0x10]
00127126  mla        r0, r0, r2, r1
0012712a  ldr        r1, [r4, #4]
0012712c  adds       r6, r0, r1
0012712e  ldr        r0, [pc, #0x48]
00127130  ldr        r0, [r0]
00127132  cmp        r6, r0
00127134  blo        #0x12713c
00127136  ldr        r0, [pc, #0x44]
00127138  ldr        r0, [r0]
0012713a  add        r6, r0
0012713c  ldr        r0, [sp, #0x14]
0012713e  str        r0, [sp]
00127140  ldrh       r0, [r4, #0x10]
00127142  mla        r0, sb, r0, r7
00127146  ldr        r2, [sp, #0x18]
00127148  add.w      r1, r2, r0, lsl #9
0012714c  movs       r3, #0
0012714e  mov        r0, r6
00127150  ldr.w      ip, [pc, #0x2c]
00127154  ldr        r2, [sp, #0xc]
00127156  ldr.w      ip, [ip]
0012715a  blx        ip
0012715c  str        r0, [sp, #8]
0012715e  ldr        r0, [sp, #8]
00127160  cbz        r0, #0x12716a
00127162  movs       r0, #2
00127164  strb       r0, [r4, #1]
00127166  movs       r0, #0
00127168  b          #0x126fda
0012716a  movs       r0, #1
0012716c  b          #0x126fda
0012716e  movs       r0, r0
00127170  rev        r0, r0
00127172  movs       r2, r2
00127174  .data      ; 00c0
00127176  movs       r2, r2
00127178  .data      ; 10b8
0012717a  movs       r2, r2
0012717c  .data      ; 14b8
0012717e  movs       r2, r2
00127180  stm        r0!, {r2, r4}
00127182  movs       r2, r2
00127184  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00127188  mov        r7, r0
0012718a  mov        r5, r1
0012718c  ldr        r4, [r7, #8]
0012718e  ldrb.w     r8, [r4]
00127192  ldr.w      sb, [r4, #0x18]
00127196  ldrb       r0, [r5]
00127198  and        r0, r0, #0x80
0012719c  cbz        r0, #0x1271be
0012719e  ldrb       r0, [r4]
001271a0  orr        r0, r0, #0x80
001271a4  strb       r0, [r4]
001271a6  ldrh       r0, [r4, #0x10]
001271a8  lsls       r6, r0, #9
001271aa  ldr        r0, [r5, #8]
001271ac  add        r0, r6
001271ae  subs       r0, r0, #1
001271b0  udiv       r6, r0, r6
001271b4  ldr        r0, [r5, #4]
001271b6  add        r0, r6
001271b8  subs       r0, r0, #1
001271ba  str        r0, [r4, #0x18]
001271bc  b          #0x1271c6
001271be  ldrb       r0, [r4]
001271c0  and        r0, r0, #0x7f
001271c4  strb       r0, [r4]
001271c6  mov        r1, r5
001271c8  mov        r0, r7
001271ca  bl         #0x128ea4
001271ce  mov        r6, r0
001271d0  strb.w     r8, [r4]
001271d4  str.w      sb, [r4, #0x18]
001271d8  mov        r0, r6
001271da  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001271de  cbnz       r0, #0x1271e2
001271e0  bx         lr
001271e2  movs       r2, #0xff
001271e4  strb       r2, [r0]
001271e6  ldr        r2, [r0, #0x24]
001271e8  cbnz       r2, #0x1271ec
001271ea  b          #0x1271e0
001271ec  ldr        r1, [r0, #0x24]
001271ee  movs       r2, #0xff
001271f0  strb       r2, [r1, #0xc]
001271f2  nop        
001271f4  b          #0x1271e0
001271f6  movs       r0, r0
001271f8  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001271fc  mov        r7, r0
001271fe  mov        sb, r1
00127200  mov        sl, r2
00127202  mov        fp, r3
00127204  ldr        r4, [r7, #8]
00127206  movs       r0, #0
00127208  strb       r0, [r4, #1]
0012720a  sub.w      r0, sb, #0x80
0012720e  cmp        r0, #5
00127210  bhs        #0x1272a2
00127212  tbb        [pc, r0]
00127216  movs       r5, #3
00127218  adds       r3, #0xe
0012721a  movs       r6, r7
0012721c  ldrb.w     r0, [r4, #0x85]
00127220  cmp        r0, #0x70
00127222  bne        #0x12722e
00127224  movs       r0, #7
00127226  strb       r0, [r4, #1]
00127228  movs       r0, #0
0012722a  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012722e  movs       r5, #0x6e
00127230  b          #0x1272aa
00127232  ldrb.w     r1, [r4, #0x78]
00127236  add.w      r0, r4, #0x30
0012723a  ldr.w      r0, [r0, r1, lsl #3]
0012723e  str        r0, [r4, #0x7c]
00127240  movs       r0, #0
00127242  str.w      r0, [r4, #0x80]
00127246  movs       r1, #0
00127248  ldrb.w     r2, [r4, #0x78]
0012724c  add.w      r0, r4, #0x30
00127250  add.w      r0, r0, r2, lsl #3
00127254  str        r1, [r0, #4]
00127256  movs       r0, #0xe0
00127258  strb.w     r0, [r4, #0x84]
0012725c  movs       r5, #0x6e
0012725e  b          #0x1272aa
00127260  ldrb.w     r1, [r4, #0x78]
00127264  add.w      r0, r4, #0x30
00127268  add.w      r0, r0, r1, lsl #3
0012726c  ldr        r0, [r0, #4]
0012726e  cbnz       r0, #0x127278
00127270  movs       r0, #7
00127272  strb       r0, [r4, #1]
00127274  movs       r0, #0
00127276  b          #0x12722a
00127278  movs       r5, #0x70
0012727a  b          #0x1272aa
0012727c  mov        r0, r7
0012727e  bl         #0x1298c2
00127282  cbnz       r0, #0x127288
00127284  movs       r0, #0
00127286  b          #0x12722a
00127288  movs       r0, #0
0012728a  strb.w     r0, [r4, #0x84]
0012728e  movs       r5, #0x70
00127290  b          #0x1272aa
00127292  movs       r3, #0
00127294  movs       r2, #0x7c
00127296  mov        r1, sl
00127298  ldr        r0, [pc, #0xa8]
0012729a  bl         #0x1281f6
0012729e  movs       r0, #0
001272a0  b          #0x12722a
001272a2  movs       r0, #0x15
001272a4  strb       r0, [r4, #1]
001272a6  movs       r0, #0
001272a8  b          #0x12722a
001272aa  nop        
001272ac  b          #0x12733c
001272ae  movs       r3, #0x2d
001272b0  movs       r2, #0
001272b2  mov        r1, r2
001272b4  mov        r0, r2
001272b6  bl         #0x1281e0
001272ba  str        r0, [sp]
001272bc  mov        r1, r5
001272be  mov        r0, r7
001272c0  bl         #0x127f7e
001272c4  mov        r6, r0
001272c6  cbnz       r6, #0x1272da
001272c8  movs       r0, #9
001272ca  strb       r0, [r4, #1]
001272cc  movs       r3, #0x2e
001272ce  movs       r2, #0
001272d0  mov        r1, r2
001272d2  ldr        r0, [sp]
001272d4  bl         #0x1281e0
001272d8  b          #0x12733e
001272da  ldrb       r0, [r6]
001272dc  cbnz       r0, #0x1272fa
001272de  cmp        r5, #0x6e
001272e0  bne        #0x1272fa
001272e2  movs       r0, #0x70
001272e4  strb.w     r0, [r4, #0x85]
001272e8  movs       r0, #7
001272ea  strb       r0, [r4, #1]
001272ec  movs       r3, #0x2e
001272ee  movs       r2, #0
001272f0  mov        r1, r2
001272f2  ldr        r0, [sp]
001272f4  bl         #0x1281e0
001272f8  b          #0x12733e
001272fa  ldrb       r2, [r7, #1]
001272fc  movs       r1, #0
001272fe  mov        r0, r6
00127300  bl         #0x129614
00127304  cmp        r0, #0
00127306  ble        #0x127330
00127308  mov        r2, fp
0012730a  mov        r1, sl
0012730c  mov        r0, r7
0012730e  bl         #0x129948
00127312  mov        r8, r0
00127314  cmp.w      r8, #0
00127318  beq        #0x127330
0012731a  movs       r0, #0x6e
0012731c  strb.w     r0, [r4, #0x85]
00127320  movs       r3, #0x2e
00127322  movs       r2, #0
00127324  mov        r1, r2
00127326  ldr        r0, [sp]
00127328  bl         #0x1281e0
0012732c  mov        r0, r8
0012732e  b          #0x12722a
00127330  movs       r3, #0x2e
00127332  movs       r2, #0
00127334  mov        r1, r2
00127336  ldr        r0, [sp]
00127338  bl         #0x1281e0
0012733c  b          #0x1272ae
0012733e  nop        
00127340  movs       r0, #0
00127342  b          #0x12722a
00127344  add        r1, sp, #0x3a0
00127346  movs       r2, r2
00127348  mov        r2, r0
0012734a  cmp        r1, #2
0012734c  bne        #0x127352
0012734e  ldrb       r0, [r2, #4]
00127350  bx         lr
00127352  ldrb       r0, [r2, #0xb]
00127354  b          #0x127350
00127356  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012735a  sub        sp, #0x24
0012735c  mov        r6, r0
0012735e  mov        r8, r1
00127360  mov        sb, r2
00127362  ldr        r4, [r6, #8]
00127364  movs       r0, #0
00127366  strb       r0, [r4, #1]
00127368  cmp.w      r8, #0x2f
0012736c  beq        #0x12742c
0012736e  cmp.w      r8, #0x3a
00127372  beq        #0x127382
00127374  cmp.w      r8, #0x5c
00127378  beq        #0x12738a
0012737a  cmp.w      r8, #0x7c
0012737e  bne        #0x127464
00127380  b          #0x1273a4
00127382  movs       r1, #0
00127384  strb.w     r1, [r4, #0x78]
00127388  b          #0x12752a
0012738a  ldrb.w     r0, [r4, #0x78]
0012738e  cmp        r0, #0
00127390  ble        #0x12739e
00127392  ldrb.w     r0, [r4, #0x78]
00127396  subs       r0, r0, #1
00127398  strb.w     r0, [r4, #0x78]
0012739c  b          #0x1273a2
0012739e  movs       r0, #7
001273a0  strb       r0, [r4, #1]
001273a2  b          #0x12752a
001273a4  ldrb.w     r0, [r4, #0x78]
001273a8  cmp        r0, #0
001273aa  ble        #0x127426
001273ac  ldrb.w     r0, [r4, #0x78]
001273b0  subs       r0, r0, #1
001273b2  strb.w     r0, [r4, #0x78]
001273b6  ldrb.w     r1, [r4, #0x78]
001273ba  add.w      r0, r4, #0x30
001273be  add.w      r0, r0, r1, lsl #3
001273c2  ldr        r0, [r0, #4]
001273c4  ldrh       r1, [r4, #0x10]
001273c6  lsls       r1, r1, #9
001273c8  udiv       fp, r0, r1
001273cc  ldrb.w     r1, [r4, #0x78]
001273d0  add.w      r0, r4, #0x30
001273d4  ldr.w      r7, [r0, r1, lsl #3]
001273d8  mov        r2, fp
001273da  mov        r1, r7
001273dc  mov        r0, r6
001273de  bl         #0x129e44
001273e2  mov        r7, r0
001273e4  cbnz       r7, #0x1273f6
001273e6  ldrb       r0, [r4, #1]
001273e8  cbnz       r0, #0x1273ee
001273ea  movs       r0, #7
001273ec  strb       r0, [r4, #1]
001273ee  movs       r0, #0
001273f0  add        sp, #0x24
001273f2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001273f6  str        r7, [r4, #0x7c]
001273f8  ldrb.w     r1, [r4, #0x78]
001273fc  add.w      r0, r4, #0x30
00127400  add.w      r0, r0, r1, lsl #3
00127404  ldr        r0, [r0, #4]
00127406  ldrh       r1, [r4, #0x10]
00127408  lsls       r1, r1, #9
0012740a  udiv       r2, r0, r1
0012740e  mls        r0, r1, r2, r0
00127412  str.w      r0, [r4, #0x80]
00127416  movs       r0, #0x6e
00127418  strb.w     r0, [r4, #0x85]
0012741c  movs       r0, #0
0012741e  strb.w     r0, [r4, #0x84]
00127422  movs       r0, #1
00127424  b          #0x1273f0
00127426  movs       r0, #7
00127428  strb       r0, [r4, #1]
0012742a  b          #0x12752a
0012742c  ldrb.w     r0, [r4, #0x78]
00127430  cmp        r0, #8
00127432  bge        #0x12751e
00127434  cmp.w      sb, #0
00127438  beq        #0x127466
0012743a  ldrb.w     r1, [r4, #0x78]
0012743e  add.w      r0, r4, #0x30
00127442  ldr.w      r7, [r0, r1, lsl #3]
00127446  movs       r3, #0x10
00127448  mov        r2, sp
0012744a  mov        r1, sb
0012744c  mov        r0, r6
0012744e  bl         #0x127de4
00127452  mov        r5, r0
00127454  movs       r3, #0x2d
00127456  movs       r2, #0
00127458  mov        r1, r2
0012745a  mov        r0, r2
0012745c  bl         #0x1281e0
00127460  str        r0, [sp, #0x20]
00127462  b          #0x12748c
00127464  b          #0x127524
00127466  ldrb.w     r0, [r4, #0x85]
0012746a  cmp        r0, #0x69
0012746c  bne        #0x127476
0012746e  movs       r0, #9
00127470  strb       r0, [r4, #1]
00127472  movs       r0, #0
00127474  b          #0x1273f0
00127476  movs       r3, #0x2d
00127478  movs       r2, #0
0012747a  mov        r1, r2
0012747c  mov        r0, r2
0012747e  bl         #0x1281e0
00127482  str        r0, [sp, #0x20]
00127484  mov        r0, r6
00127486  bl         #0x1280d0
0012748a  mov        r5, r0
0012748c  cbnz       r5, #0x1274a2
0012748e  movs       r0, #9
00127490  strb       r0, [r4, #1]
00127492  movs       r3, #0x2e
00127494  movs       r2, #0
00127496  mov        r1, r2
00127498  ldr        r0, [sp, #0x20]
0012749a  bl         #0x1281e0
0012749e  movs       r0, #0
001274a0  b          #0x1273f0
001274a2  ldrb       r1, [r6, #1]
001274a4  mov        r0, r5
001274a6  bl         #0x127348
001274aa  mov        sl, r0
001274ac  and        r0, sl, #0x10
001274b0  cmp        r0, #0x10
001274b2  bne        #0x12750a
001274b4  ldrb.w     r0, [r4, #0x78]
001274b8  adds       r0, r0, #1
001274ba  strb.w     r0, [r4, #0x78]
001274be  ldrb       r0, [r6, #1]
001274c0  cmp        r0, #2
001274c2  bne        #0x1274f4
001274c4  movs       r1, #0x6e
001274c6  mov        r0, r6
001274c8  bl         #0x127f7e
001274cc  mov        r5, r0
001274ce  cbnz       r5, #0x1274e4
001274d0  movs       r0, #9
001274d2  strb       r0, [r4, #1]
001274d4  movs       r3, #0x2e
001274d6  movs       r2, #0
001274d8  mov        r1, r2
001274da  ldr        r0, [sp, #0x20]
001274dc  bl         #0x1281e0
001274e0  movs       r0, #0
001274e2  b          #0x1273f0
001274e4  ldrb.w     r2, [r4, #0x78]
001274e8  add.w      r0, r4, #0x30
001274ec  ldr        r1, [r5, #0x14]
001274ee  str.w      r1, [r0, r2, lsl #3]
001274f2  b          #0x12750e
001274f4  ldrh       r0, [r5, #0x1a]
001274f6  ldrh       r1, [r5, #0x14]
001274f8  add.w      r1, r0, r1, lsl #16
001274fc  ldrb.w     r2, [r4, #0x78]
00127500  add.w      r0, r4, #0x30
00127504  str.w      r1, [r0, r2, lsl #3]
00127508  b          #0x12750e
0012750a  movs       r0, #0x14
0012750c  strb       r0, [r4, #1]
0012750e  movs       r3, #0x2e
00127510  movs       r2, #0
00127512  mov        r1, r2
00127514  ldr        r0, [sp, #0x20]
00127516  bl         #0x1281e0
0012751a  b          #0x127522
0012751c  b          #0x12751e
0012751e  movs       r0, #7
00127520  strb       r0, [r4, #1]
00127522  b          #0x12752a
00127524  movs       r0, #0x15
00127526  strb       r0, [r4, #1]
00127528  nop        
0012752a  nop        
0012752c  ldrb       r0, [r4, #1]
0012752e  cbnz       r0, #0x127568
00127530  cmp.w      r8, #0x7c
00127534  beq        #0x127568
00127536  movs       r1, #0
00127538  ldrb.w     r2, [r4, #0x78]
0012753c  add.w      r0, r4, #0x30
00127540  add.w      r0, r0, r2, lsl #3
00127544  str        r1, [r0, #4]
00127546  movs       r0, #0xe0
00127548  adds       r4, #0x80
0012754a  strb       r0, [r4, #4]
0012754c  movs       r0, #0x69
0012754e  strb       r0, [r4, #5]
00127550  movs       r0, #0
00127552  str        r0, [r4], #-0x80
00127556  ldrb.w     r1, [r4, #0x78]
0012755a  add.w      r0, r4, #0x30
0012755e  ldr.w      r0, [r0, r1, lsl #3]
00127562  str        r0, [r4, #0x7c]
00127564  movs       r0, #1
00127566  b          #0x1273f0
00127568  movs       r0, #0
0012756a  b          #0x1273f0
0012756c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127570  sub        sp, #0x14
00127572  mov        r6, r0
00127574  mov        r4, r1
00127576  ldr        r7, [r6, #8]
00127578  cmp        r4, #2
0012757a  bhs        #0x127584
0012757c  movs       r0, #0
0012757e  add        sp, #0x14
00127580  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127584  ldrb       r0, [r6, #1]
00127586  cmp        r0, #2
00127588  bne        #0x1275a2
0012758a  ldrb       r0, [r7]
0012758c  and        r0, r0, #0x80
00127590  cbz        r0, #0x1275a2
00127592  ldr        r0, [r7, #0x18]
00127594  cmp        r0, r4
00127596  beq        #0x12759c
00127598  adds       r5, r4, #1
0012759a  b          #0x12759e
0012759c  movs       r5, #0
0012759e  mov        r0, r5
001275a0  b          #0x12757e
001275a2  ldrb       r0, [r6, #1]
001275a4  cmp        r0, #1
001275a6  beq        #0x1275b6
001275a8  lsl.w      sl, r4, #2
001275ac  movs       r0, #0x10
001275ae  str        r0, [sp, #4]
001275b0  mvn        sb, #0xf0000000
001275b4  b          #0x1275c2
001275b6  lsl.w      sl, r4, #1
001275ba  movs       r0, #0
001275bc  str        r0, [sp, #4]
001275be  movw       sb, #0xffff
001275c2  ldr        r0, [r7, #0x14]
001275c4  add.w      r0, r0, sl, lsr #9
001275c8  str        r0, [sp, #0xc]
001275ca  ubfx       fp, sl, #0, #9
001275ce  movs       r3, #0x2d
001275d0  movs       r2, #0
001275d2  mov        r1, r2
001275d4  mov        r0, r2
001275d6  bl         #0x1281e0
001275da  str        r0, [sp, #0x10]
001275dc  ldr        r1, [r7, #4]
001275de  ldr        r0, [sp, #0xc]
001275e0  add.w      r8, r1, r0
001275e4  ldr        r0, [pc, #0x74]
001275e6  ldr        r0, [r0]
001275e8  cmp        r0, r8
001275ea  beq        #0x127626
001275ec  movs       r3, #0
001275ee  movs       r2, #1
001275f0  ldr        r1, [pc, #0x6c]
001275f2  mov        r0, r8
001275f4  ldr.w      ip, [pc, #0x6c]
001275f8  str        r6, [sp]
001275fa  ldr.w      ip, [ip]
001275fe  blx        ip
00127600  str        r0, [sp, #8]
00127602  ldr        r0, [sp, #8]
00127604  cbz        r0, #0x127620
00127606  movs       r0, #2
00127608  strb       r0, [r7, #1]
0012760a  movs       r0, #0
0012760c  ldr        r1, [pc, #0x4c]
0012760e  str        r0, [r1]
00127610  movs       r3, #0x2e
00127612  movs       r2, #0
00127614  mov        r1, r2
00127616  ldr        r0, [sp, #0x10]
00127618  bl         #0x1281e0
0012761c  movs       r0, #0
0012761e  b          #0x12757e
00127620  ldr        r0, [pc, #0x38]
00127622  str.w      r8, [r0]
00127626  ldr        r0, [pc, #0x38]
00127628  add        r0, fp
0012762a  ldrh       r5, [r0, #2]
0012762c  ldr        r0, [sp, #4]
0012762e  lsl.w      r0, r5, r0
00127632  bfc        r0, #0, #0x10
00127636  ldr        r1, [pc, #0x28]
00127638  ldrh.w     r1, [r1, fp]
0012763c  adds       r5, r0, r1
0012763e  and.w      r5, r5, sb
00127642  movs       r3, #0x2e
00127644  movs       r2, #0
00127646  mov        r1, r2
00127648  ldr        r0, [sp, #0x10]
0012764a  bl         #0x1281e0
0012764e  bic        r0, sb, #7
00127652  cmp        r0, r5
00127654  bhi        #0x127658
00127656  movs       r5, #0
00127658  mov        r0, r5
0012765a  b          #0x12757e
0012765c  stm        r0!, {r2}
0012765e  movs       r2, r2
00127660  add        r2, sp, #0x1a0
00127662  movs       r2, r2
00127664  stm        r0!, {r2, r4}
00127666  movs       r2, r2
00127668  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012766c  mov        r7, r0
0012766e  mov        r8, r1
00127670  ldr        r4, [r7, #8]
00127672  ldr        r0, [r4, #0x7c]
00127674  cmp        r0, #1
00127676  bne        #0x127680
00127678  ldrh       r1, [r4, #0x20]
0012767a  ldr        r0, [r4, #0x1c]
0012767c  subs       r6, r0, r1
0012767e  b          #0x12768c
00127680  ldr        r0, [r4, #0x7c]
00127682  subs       r0, r0, #2
00127684  ldrh       r2, [r4, #0x10]
00127686  ldr        r1, [r4, #0x1c]
00127688  mla        r6, r0, r2, r1
0012768c  ldr.w      r0, [r4, #0x80]
00127690  add.w      r6, r6, r0, lsr #9
00127694  ldr        r0, [r4, #4]
00127696  adds       r5, r0, r6
00127698  ldr        r0, [pc, #0x78]
0012769a  ldr        r0, [r0]
0012769c  cmp        r5, r0
0012769e  blo        #0x1276a6
001276a0  ldr        r0, [pc, #0x74]
001276a2  ldr        r0, [r0]
001276a4  add        r5, r0
001276a6  cmp.w      r8, #1
001276aa  bne        #0x1276b2
001276ac  movs       r0, #0
001276ae  ldr        r1, [pc, #0x6c]
001276b0  str        r0, [r1]
001276b2  movs       r3, #0x2d
001276b4  movs       r2, #0
001276b6  mov        r1, r2
001276b8  mov        r0, r2
001276ba  bl         #0x1281e0
001276be  mov        sl, r0
001276c0  ldr        r0, [pc, #0x58]
001276c2  ldr        r0, [r0]
001276c4  cmp        r0, r5
001276c6  beq        #0x127704
001276c8  mov        r3, r8
001276ca  movs       r2, #1
001276cc  ldr        r1, [pc, #0x50]
001276ce  mov        r0, r5
001276d0  ldr.w      ip, [pc, #0x50]
001276d4  str        r7, [sp]
001276d6  ldr.w      ip, [ip]
001276da  blx        ip
001276dc  mov        sb, r0
001276de  cmp.w      sb, #0
001276e2  beq        #0x127700
001276e4  movs       r0, #2
001276e6  strb       r0, [r4, #1]
001276e8  movs       r0, #0
001276ea  ldr        r1, [pc, #0x30]
001276ec  str        r0, [r1]
001276ee  movs       r3, #0x2e
001276f0  movs       r2, #0
001276f2  mov        r1, r2
001276f4  mov        r0, sl
001276f6  bl         #0x1281e0
001276fa  movs       r0, #0
001276fc  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127700  ldr        r0, [pc, #0x18]
00127702  str        r5, [r0]
00127704  movs       r3, #0x2e
00127706  movs       r2, #0
00127708  mov        r1, r2
0012770a  mov        r0, sl
0012770c  bl         #0x1281e0
00127710  movs       r0, #1
00127712  b          #0x1276fc
00127714  .data      ; 10b8
00127716  movs       r2, r2
00127718  .data      ; 14b8
0012771a  movs       r2, r2
0012771c  .data      ; 00c0
0012771e  movs       r2, r2
00127720  rev        r0, r0
00127722  movs       r2, r2
00127724  stm        r0!, {r2, r4}
00127726  movs       r2, r2
00127728  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0012772c  mov        r8, r0
0012772e  mov        r5, r1
00127730  mov        sb, r2
00127732  ldr.w      r4, [r8, #8]
00127736  movs       r0, #0
00127738  strb       r0, [r4, #1]
0012773a  mov        sl, r0
0012773c  cmp        r5, #0x7c
0012773e  bne        #0x127746
00127740  mov        r0, r8
00127742  bl         #0x12a358
00127746  movs       r3, #0
00127748  mov        r2, sb
0012774a  mov        r1, r5
0012774c  mov        r0, r8
0012774e  bl         #0x127356
00127752  mov        r7, r0
00127754  cmp        r7, #0
00127756  ble        #0x127820
00127758  ldrb.w     r0, [r4, #0x78]
0012775c  cmp        r0, #0
0012775e  ble        #0x127818
00127760  cmp        r5, #0x7c
00127762  beq        #0x127778
00127764  mov        r0, r8
00127766  bl         #0x12a358
0012776a  movs       r3, #0
0012776c  mov        r2, sb
0012776e  movs       r1, #0x7c
00127770  mov        r0, r8
00127772  bl         #0x127356
00127776  mov        r7, r0
00127778  movs       r3, #0x2d
0012777a  movs       r2, #0
0012777c  mov        r1, r2
0012777e  mov        r0, r2
00127780  bl         #0x1281e0
00127784  mov        fp, r0
00127786  movs       r0, #0
00127788  strb.w     r0, [r4, #0x84]
0012778c  ldrb.w     r0, [r4, #0x78]
00127790  cmp        r0, #8
00127792  blt        #0x1277a6
00127794  movs       r3, #0x2e
00127796  movs       r2, #0
00127798  mov        r1, r2
0012779a  mov        r0, fp
0012779c  bl         #0x1281e0
001277a0  movs       r0, #0
001277a2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001277a6  movs       r1, #0x6e
001277a8  mov        r0, r8
001277aa  bl         #0x127f7e
001277ae  mov        r6, r0
001277b0  ldrb       r0, [r6, #1]
001277b2  cmp        r0, #3
001277b4  bne        #0x1277e6
001277b6  ldrb       r0, [r4]
001277b8  orr        r0, r0, #0x80
001277bc  strb       r0, [r4]
001277be  cmp        r5, #0x2f
001277c0  bne        #0x1277c8
001277c2  ldr.w      sl, [r6, #0x14]
001277c6  b          #0x1277d4
001277c8  ldrb.w     r1, [r4, #0x78]
001277cc  add.w      r0, r4, #0x30
001277d0  ldr.w      sl, [r0, r1, lsl #3]
001277d4  ldr        r0, [r6, #0x18]
001277d6  subs       r0, r0, #1
001277d8  ldrh       r1, [r4, #0x10]
001277da  lsls       r1, r1, #9
001277dc  udiv       r0, r0, r1
001277e0  add        r0, sl
001277e2  str        r0, [r4, #0x18]
001277e4  b          #0x1277ee
001277e6  ldrb       r0, [r4]
001277e8  and        r0, r0, #0x7f
001277ec  strb       r0, [r4]
001277ee  movs       r1, #0x70
001277f0  mov        r0, r8
001277f2  bl         #0x127f7e
001277f6  mov        r6, r0
001277f8  movs       r3, #0x2e
001277fa  movs       r2, #0
001277fc  mov        r1, r2
001277fe  mov        r0, fp
00127800  bl         #0x1281e0
00127804  cmp        r5, #0x7c
00127806  beq        #0x127820
00127808  movs       r3, #0
0012780a  mov        r2, r3
0012780c  movs       r1, #0x2f
0012780e  mov        r0, r8
00127810  bl         #0x127356
00127814  mov        r7, r0
00127816  b          #0x127820
00127818  ldrb       r0, [r4]
0012781a  and        r0, r0, #0x7f
0012781e  strb       r0, [r4]
00127820  cmp        r5, #0x7c
00127822  beq        #0x12782a
00127824  mov        r0, r8
00127826  bl         #0x129f4c
0012782a  mov        r0, r7
0012782c  b          #0x1277a2
0012782e  movs       r0, r0
00127830  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127834  sub        sp, #0x1c
00127836  mov        r8, r0
00127838  mov        sb, r3
0012783a  movs       r0, #0
0012783c  str        r0, [sp, #0xc]
0012783e  str        r0, [sp, #8]
00127840  ldr.w      fp, [r8, #8]
00127844  ldr        r6, [sp, #0x24]
00127846  ldr        r1, [pc, #0x1dc]
00127848  ldr        r0, [sp, #0x20]
0012784a  str        r0, [r1]
0012784c  ldr        r0, [pc, #0x1d8]
0012784e  ldrb       r0, [r0]
00127850  cbz        r0, #0x127860
00127852  ldr        r0, [pc, #0x1d4]
00127854  ldrb       r0, [r0]
00127856  cmp        r0, #5
00127858  beq        #0x127860
0012785a  movs       r0, #1
0012785c  ldr        r1, [pc, #0x1c8]
0012785e  strb       r0, [r1]
00127860  ldr        r0, [pc, #0x1c0]
00127862  ldr        r0, [r0]
00127864  cmp        r0, #2
00127866  blo        #0x127872
00127868  ldr        r0, [pc, #0x1b8]
0012786a  ldr        r0, [r0]
0012786c  subs       r0, r0, #2
0012786e  ldr        r1, [pc, #0x1b4]
00127870  str        r0, [r1]
00127872  ldr        r0, [pc, #0x1b0]
00127874  ldr.w      sl, [r0]
00127878  ldr        r0, [pc, #0x1b0]
0012787a  ldr        r0, [r0]
0012787c  lsls       r7, r0, #3
0012787e  ldrb.w     r0, [fp, #0x28]
00127882  and        r0, r0, #7
00127886  cbz        r0, #0x127896
00127888  ldrb.w     r0, [fp, #0x28]
0012788c  and        r0, r0, #7
00127890  rsb.w      r0, r0, #8
00127894  subs       r7, r7, r0
00127896  mov.w      r0, #0x1000
0012789a  str        r0, [sp, #0x14]
0012789c  b          #0x127a08
0012789e  mov        r0, r8
001278a0  bl         #0x12a3a8
001278a4  ldr        r0, [sp, #0xc]
001278a6  cbnz       r0, #0x1278c2
001278a8  ldr        r0, [pc, #0x17c]
001278aa  ldrb       r0, [r0]
001278ac  cmp        r0, #1
001278ae  beq        #0x1278c2
001278b0  ldr        r0, [pc, #0x174]
001278b2  ldrb       r0, [r0]
001278b4  cmp        r0, #3
001278b6  beq        #0x1278c2
001278b8  movs       r0, #1
001278ba  str        r0, [sp, #0xc]
001278bc  ldr        r0, [pc, #0x164]
001278be  ldr.w      sl, [r0]
001278c2  str        r6, [sp, #0x10]
001278c4  ldr        r0, [pc, #0x15c]
001278c6  ldr        r0, [r0]
001278c8  lsrs       r5, r0, #0xc
001278ca  cmp.w      r5, r7, lsr #12
001278ce  bne        #0x1278d6
001278d0  ubfx       r0, r7, #0, #0xc
001278d4  str        r0, [sp, #0x14]
001278d6  ldr        r0, [pc, #0x158]
001278d8  ldr        r0, [r0]
001278da  add        r5, r0
001278dc  movs       r3, #0x2d
001278de  movs       r2, #0
001278e0  mov        r1, r2
001278e2  mov        r0, r2
001278e4  bl         #0x1281e0
001278e8  str        r0, [sp, #0x18]
001278ea  ldr        r0, [pc, #0x148]
001278ec  ldr        r0, [r0]
001278ee  cmp        r0, r5
001278f0  beq        #0x12790c
001278f2  movs       r3, #0
001278f4  movs       r2, #1
001278f6  ldr        r1, [pc, #0x140]
001278f8  mov        r0, r5
001278fa  ldr.w      ip, [pc, #0x140]
001278fe  str.w      r8, [sp]
00127902  ldr.w      ip, [ip]
00127906  blx        ip
00127908  ldr        r0, [pc, #0x128]
0012790a  str        r5, [r0]
0012790c  ldr        r0, [pc, #0x114]
0012790e  ldrh       r0, [r0]
00127910  ubfx       r4, r0, #0, #0xc
00127914  b          #0x1279b4
00127916  cmp.w      sb, #0
0012791a  bne        #0x12793a
0012791c  ldr        r0, [pc, #0x118]
0012791e  add.w      r0, r0, r4, lsr #3
00127922  ldrb       r1, [r0]
00127924  and        r2, r4, #7
00127928  movs       r0, #1
0012792a  lsls       r0, r2
0012792c  subs       r0, r1, r0
0012792e  ldr        r1, [pc, #0x108]
00127930  add.w      r1, r1, r4, lsr #3
00127934  strb       r0, [r1]
00127936  subs       r6, r6, #1
00127938  b          #0x12796e
0012793a  ldr        r0, [pc, #0xfc]
0012793c  add.w      r0, r0, r4, lsr #3
00127940  ldrb       r0, [r0]
00127942  and        r1, r4, #7
00127946  asrs       r0, r1
00127948  and        r0, r0, #1
0012794c  cbnz       r0, #0x12796e
0012794e  ldr        r0, [pc, #0xe8]
00127950  add.w      r0, r0, r4, lsr #3
00127954  ldrb       r0, [r0]
00127956  and        r2, r4, #7
0012795a  movs       r1, #1
0012795c  lsls       r1, r2
0012795e  orrs       r0, r1
00127960  ldr        r1, [pc, #0xd4]
00127962  add.w      r1, r1, r4, lsr #3
00127966  strb       r0, [r1]
00127968  subs       r6, r6, #1
0012796a  movs       r0, #1
0012796c  str        r0, [sp, #8]
0012796e  cbnz       r6, #0x127972
00127970  b          #0x1279ba
00127972  ldr        r0, [pc, #0xb0]
00127974  ldr        r0, [r0]
00127976  adds       r0, r0, #1
00127978  ldr        r1, [pc, #0xa8]
0012797a  str        r0, [r1]
0012797c  cmp.w      sb, #0
00127980  beq        #0x127994
00127982  ldr        r0, [sp, #8]
00127984  cmp        r0, #1
00127986  bne        #0x127994
00127988  movs       r0, #0
0012798a  str        r0, [sp, #8]
0012798c  mov        r0, r8
0012798e  bl         #0x12a3a8
00127992  add        r4, r0
00127994  ldr        r0, [sp, #0xc]
00127996  cbnz       r0, #0x1279b2
00127998  ldr        r0, [pc, #0x8c]
0012799a  ldrb       r0, [r0]
0012799c  cmp        r0, #1
0012799e  beq        #0x1279b2
001279a0  ldr        r0, [pc, #0x84]
001279a2  ldrb       r0, [r0]
001279a4  cmp        r0, #3
001279a6  beq        #0x1279b2
001279a8  movs       r0, #1
001279aa  str        r0, [sp, #0xc]
001279ac  ldr        r0, [pc, #0x74]
001279ae  ldr.w      sl, [r0]
001279b2  adds       r4, r4, #1
001279b4  ldr        r0, [sp, #0x14]
001279b6  cmp        r4, r0
001279b8  blo        #0x127916
001279ba  nop        
001279bc  ldr        r0, [sp, #0x10]
001279be  cmp        r0, r6
001279c0  beq        #0x1279dc
001279c2  movs       r3, #1
001279c4  mov        r2, r3
001279c6  ldr        r1, [pc, #0x70]
001279c8  mov        r0, r5
001279ca  ldr.w      ip, [pc, #0x70]
001279ce  str.w      r8, [sp]
001279d2  ldr.w      ip, [ip]
001279d6  blx        ip
001279d8  ldr        r0, [pc, #0x58]
001279da  str        r5, [r0]
001279dc  movs       r3, #0x2e
001279de  movs       r2, #0
001279e0  mov        r1, r2
001279e2  ldr        r0, [sp, #0x18]
001279e4  bl         #0x1281e0
001279e8  ldr        r0, [pc, #0x38]
001279ea  ldr        r0, [r0]
001279ec  cmp        r0, r7
001279ee  blo        #0x1279fe
001279f0  movs       r0, #0
001279f2  ldr        r1, [pc, #0x30]
001279f4  str        r0, [r1]
001279f6  mov        r7, sl
001279f8  mov.w      r0, #0x1000
001279fc  str        r0, [sp, #0x14]
001279fe  ldr        r0, [pc, #0x24]
00127a00  ldr        r0, [r0]
00127a02  cmp        r0, sl
00127a04  bne        #0x127a08
00127a06  b          #0x127a0e
00127a08  cmp        r6, #0
00127a0a  bne.w      #0x12789e
00127a0e  nop        
00127a10  mov.w      r0, #-1
00127a14  ldr        r1, [pc, #0x28]
00127a16  str        r0, [r1]
00127a18  ldr        r0, [pc, #8]
00127a1a  ldr        r0, [r0]
00127a1c  add        sp, #0x2c
00127a1e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127a22  movs       r0, r0
00127a24  add        r2, sp, #0x190
00127a26  movs       r2, r2
00127a28  stm        r0!, {r1, r3}
00127a2a  movs       r2, r2
00127a2c  .data      ; 2cb8
00127a2e  movs       r2, r2
00127a30  .data      ; 28b8
00127a32  movs       r2, r2
00127a34  stm        r0!, {r2}
00127a36  movs       r2, r2
00127a38  add        r2, sp, #0x1a0
00127a3a  movs       r2, r2
00127a3c  stm        r0!, {r2, r4}
00127a3e  movs       r2, r2
00127a40  .data      ; 04b8
00127a42  movs       r2, r2
00127a44  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127a48  sub        sp, #0x14
00127a4a  mov        r4, r0
00127a4c  mov        r6, r1
00127a4e  mov        r7, r2
00127a50  ldr.w      fp, [r4, #8]
00127a54  movs       r0, #2
00127a56  str        r0, [sp, #4]
00127a58  movs       r3, #0x2d
00127a5a  movs       r2, #0
00127a5c  mov        r1, r2
00127a5e  mov        r0, r2
00127a60  bl         #0x1281e0
00127a64  str        r0, [sp, #0x10]
00127a66  mov        sb, r6
00127a68  ldr        r0, [sp, #4]
00127a6a  lsl.w      sl, sb, r0
00127a6e  ldr.w      r0, [fp, #0x14]
00127a72  add.w      r0, r0, sl, lsr #9
00127a76  str        r0, [sp, #0xc]
00127a78  ubfx       r0, sl, #0, #9
00127a7c  str        r0, [sp, #8]
00127a7e  ldr.w      r1, [fp, #4]
00127a82  ldr        r0, [sp, #0xc]
00127a84  adds       r5, r1, r0
00127a86  ldr        r0, [pc, #0x54]
00127a88  ldr        r0, [r0]
00127a8a  cmp        r0, r5
00127a8c  beq        #0x127aa6
00127a8e  movs       r3, #0
00127a90  movs       r2, #1
00127a92  ldr        r1, [pc, #0x4c]
00127a94  mov        r0, r5
00127a96  ldr.w      ip, [pc, #0x4c]
00127a9a  str        r4, [sp]
00127a9c  ldr.w      ip, [ip]
00127aa0  blx        ip
00127aa2  ldr        r0, [pc, #0x38]
00127aa4  str        r5, [r0]
00127aa6  mov        r8, r7
00127aa8  mov        r7, r8
00127aaa  ldr        r1, [pc, #0x34]
00127aac  ldr        r0, [sp, #8]
00127aae  str.w      r8, [r1, r0]
00127ab2  movs       r3, #1
00127ab4  mov        r2, r3
00127ab6  mov        r0, r5
00127ab8  ldr.w      ip, [pc, #0x28]
00127abc  str        r4, [sp]
00127abe  ldr.w      ip, [ip]
00127ac2  blx        ip
00127ac4  ldr        r0, [pc, #0x14]
00127ac6  str        r5, [r0]
00127ac8  movs       r3, #0x2e
00127aca  movs       r2, #0
00127acc  mov        r1, r2
00127ace  ldr        r0, [sp, #0x10]
00127ad0  bl         #0x1281e0
00127ad4  mov        r0, sb
00127ad6  add        sp, #0x14
00127ad8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127adc  stm        r0!, {r2}
00127ade  movs       r2, r2
00127ae0  add        r2, sp, #0x1a0
00127ae2  movs       r2, r2
00127ae4  stm        r0!, {r2, r4}
00127ae6  movs       r2, r2
00127ae8  push.w     {r0, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127aec  sub        sp, #0x10
00127aee  ldr        r0, [sp, #0x10]
00127af0  ldr        r4, [r0, #8]
00127af2  ldr        r0, [pc, #0x2ac]
00127af4  ldrb       r0, [r0]
00127af6  cmp        r0, #1
00127af8  bne        #0x127b00
00127afa  ldr        r0, [sp, #0x10]
00127afc  bl         #0x12820c
00127b00  ldr        r0, [pc, #0x2a0]
00127b02  ldr        r0, [r0]
00127b04  cbz        r0, #0x127b30
00127b06  ldr        r0, [pc, #0x2a0]
00127b08  ldrb       r0, [r0]
00127b0a  cbz        r0, #0x127b38
00127b0c  ldr        r0, [pc, #0x29c]
00127b0e  str        r0, [sp, #8]
00127b10  ldr.w      r8, [pc, #0x29c]
00127b14  ldr.w      fp, [pc, #0x29c]
00127b18  ldr.w      sb, [pc, #0x29c]
00127b1c  ldrb.w     r0, [r8]
00127b20  ldr        r7, [pc, #0x298]
00127b22  mov.w      r6, #0x1000
00127b26  cmp        r0, #1
00127b28  beq        #0x127b3e
00127b2a  cmp        r0, #3
00127b2c  beq        #0x127b3e
00127b2e  b          #0x127bc6
00127b30  movs       r0, #0
00127b32  add        sp, #0x14
00127b34  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127b38  ldr        r0, [pc, #0x284]
00127b3a  str        r0, [sp, #8]
00127b3c  b          #0x127b10
00127b3e  ldr        r5, [pc, #0x284]
00127b40  cmp        r0, #1
00127b42  bne        #0x127bbe
00127b44  movs       r2, #0
00127b46  movs       r3, #0x2d
00127b48  mov        r1, r2
00127b4a  mov        r0, r2
00127b4c  bl         #0x1281e0
00127b50  str        r0, [sp, #0xc]
00127b52  movs       r3, #0x12
00127b54  mov.w      r2, #0x200
00127b58  ldr        r0, [pc, #0x26c]
00127b5a  ldr        r1, [sp, #8]
00127b5c  bl         #0x1281e0
00127b60  ldr.w      sl, [pc, #0x264]
00127b64  ldrh.w     r1, [sb]
00127b68  ldr        r3, [r7]
00127b6a  b          #0x127b9a
00127b6c  add.w      r2, sl, r0, lsr #3
00127b70  and        ip, r0, #7
00127b74  ldrb       r2, [r2]
00127b76  lsl.w      r2, r2, ip
00127b7a  lsls       r2, r2, #0x18
00127b7c  bpl        #0x127b96
00127b7e  ldr        r2, [r4, #0x2c]
00127b80  mla        r2, r0, r1, r2
00127b84  cmp        r2, r3
00127b86  blo        #0x127b96
00127b88  ldrh       r2, [r5]
00127b8a  ldr        r0, [r4, #0x2c]
00127b8c  mla        r0, r2, r1, r0
00127b90  adds       r0, r0, #1
00127b92  str        r0, [r7]
00127b94  b          #0x127ba0
00127b96  adds       r0, r0, #1
00127b98  strh       r0, [r5]
00127b9a  ldrh       r0, [r5]
00127b9c  cmp        r0, r6
00127b9e  blo        #0x127b6c
00127ba0  movs       r0, #0
00127ba2  str.w      r0, [fp]
00127ba6  movs       r2, #0
00127ba8  movs       r3, #0x2e
00127baa  mov        r1, r2
00127bac  ldr        r0, [sp, #0xc]
00127bae  bl         #0x1281e0
00127bb2  ldrh       r0, [r5]
00127bb4  cmp        r0, r6
00127bb6  blo        #0x127c04
00127bb8  movs       r0, #4
00127bba  strb.w     r0, [r8]
00127bbe  ldrb.w     r0, [r8]
00127bc2  cmp        r0, #3
00127bc4  beq        #0x127c18
00127bc6  ldr        r0, [pc, #0x204]
00127bc8  ldr        r0, [r0]
00127bca  lsls       r5, r0, #3
00127bcc  ldr        r0, [r4, #0x28]
00127bce  lsls       r1, r0, #0x1d
00127bd0  beq        #0x127bdc
00127bd2  and        r0, r0, #7
00127bd6  rsb.w      r0, r0, #8
00127bda  subs       r5, r5, r0
00127bdc  ldr        r0, [r7]
00127bde  cmp        r0, #2
00127be0  blo        #0x127be6
00127be2  subs       r0, r0, #2
00127be4  str        r0, [r7]
00127be6  ldr        r1, [pc, #0x1e8]
00127be8  ldr        r0, [r7]
00127bea  ldr        r1, [r1]
00127bec  cmp        r0, r1
00127bee  bls        #0x127ca4
00127bf0  ldr.w      sl, [pc, #0x1dc]
00127bf4  add.w      r1, r1, #0x100
00127bf8  cmp        r0, r1
00127bfa  bhs        #0x127ca4
00127bfc  uxtb       r4, r0
00127bfe  ldr.w      r8, [pc, #0x1d4]
00127c02  b          #0x127c98
00127c04  movs       r0, #3
00127c06  strb.w     r0, [r8]
00127c0a  ldr        r0, [pc, #0x198]
00127c0c  ldr        r1, [r0]
00127c0e  subs       r1, r1, #1
00127c10  str        r1, [r0]
00127c12  ldr        r0, [r7]
00127c14  subs       r0, r0, #1
00127c16  b          #0x127b32
00127c18  ldr        r0, [r7]
00127c1a  adds       r0, r0, #1
00127c1c  str        r0, [r7]
00127c1e  ldrh.w     r1, [sb]
00127c22  cbz        r1, #0x127c3e
00127c24  ldr        r2, [r4, #0x2c]
00127c26  subs       r2, r0, r2
00127c28  udiv       r3, r2, r1
00127c2c  mls        r1, r1, r3, r2
00127c30  cbnz       r1, #0x127c3e
00127c32  movs       r1, #1
00127c34  strb.w     r1, [r8]
00127c38  ldrh       r1, [r5]
00127c3a  adds       r1, r1, #1
00127c3c  strh       r1, [r5]
00127c3e  ldr        r2, [pc, #0x164]
00127c40  ldr        r1, [r2]
00127c42  subs       r1, r1, #1
00127c44  str        r1, [r2]
00127c46  subs       r0, r0, #1
00127c48  b          #0x127b32
00127c4a  ldr        r0, [r7]
00127c4c  cmp        r0, r5
00127c4e  blo        #0x127c56
00127c50  movs       r0, #0
00127c52  str        r0, [r7]
00127c54  b          #0x127c9c
00127c56  add.w      r0, r8, r4, lsr #3
00127c5a  and        r1, r4, #7
00127c5e  ldrb       r0, [r0]
00127c60  lsrs       r0, r1
00127c62  lsls       r0, r0, #0x1f
00127c64  bne        #0x127c8e
00127c66  ldr        r1, [sp, #8]
00127c68  ldr        r0, [sp, #0x10]
00127c6a  bl         #0x128bb0
00127c6e  cmp        r0, #1
00127c70  beq        #0x127c84
00127c72  ldr        r0, [r7]
00127c74  adds       r0, r0, #3
00127c76  str        r0, [r7]
00127c78  ldr        r1, [pc, #0x128]
00127c7a  ldr        r2, [r1]
00127c7c  subs       r2, r2, #1
00127c7e  str        r2, [r1]
00127c80  subs       r0, r0, #1
00127c82  b          #0x127b32
00127c84  ldrh.w     r0, [sb]
00127c88  add        r0, r4
00127c8a  subs       r0, r0, #1
00127c8c  uxth       r4, r0
00127c8e  adds       r4, r4, #1
00127c90  uxth       r4, r4
00127c92  ldr        r0, [r7]
00127c94  adds       r0, r0, #1
00127c96  str        r0, [r7]
00127c98  cmp        r4, #0xff
00127c9a  bls        #0x127c4a
00127c9c  mov.w      r0, #-1
00127ca0  str.w      r0, [sl]
00127ca4  ldr.w      r8, [r7]
00127ca8  mov.w      r6, #0x1000
00127cac  ldr.w      sl, [pc, #0x128]
00127cb0  ldr        r0, [r7]
00127cb2  lsrs       r0, r0, #0xc
00127cb4  cmp.w      r0, r5, lsr #12
00127cb8  bne        #0x127cbe
00127cba  ubfx       r6, r5, #0, #0xc
00127cbe  ldr        r1, [pc, #0x11c]
00127cc0  ldr        r1, [r1]
00127cc2  adds       r4, r0, r1
00127cc4  movs       r2, #0
00127cc6  movs       r3, #0x2d
00127cc8  mov        r1, r2
00127cca  mov        r0, r2
00127ccc  bl         #0x1281e0
00127cd0  str        r0, [sp, #0xc]
00127cd2  ldr.w      fp, [pc, #0xe0]
00127cd6  ldr.w      r0, [fp]
00127cda  cmp        r0, r4
00127cdc  beq        #0x127cf8
00127cde  ldr.w      ip, [pc, #0x100]
00127ce2  ldr        r0, [sp, #0x10]
00127ce4  str        r0, [sp]
00127ce6  movs       r3, #0
00127ce8  ldr.w      ip, [ip]
00127cec  movs       r2, #1
00127cee  ldr        r1, [pc, #0xe8]
00127cf0  mov        r0, r4
00127cf2  blx        ip
00127cf4  str.w      r4, [fp]
00127cf8  ldrh       r0, [r7]
00127cfa  ubfx       r4, r0, #0, #0xc
00127cfe  ldr.w      fp, [pc, #0xd0]
00127d02  b          #0x127d76
00127d04  add.w      r0, sl, r4, lsr #3
00127d08  and        r1, r4, #7
00127d0c  ldrb       r0, [r0]
00127d0e  lsrs       r0, r1
00127d10  lsls       r0, r0, #0x1f
00127d12  bne        #0x127d6c
00127d14  ldr        r0, [r7]
00127d16  bic        r0, r0, #0xff
00127d1a  str.w      r0, [fp]
00127d1e  ldr        r1, [sp, #8]
00127d20  ldr        r0, [sp, #0x10]
00127d22  bl         #0x128bb0
00127d26  cmp        r0, #1
00127d28  beq        #0x127d62
00127d2a  ldr        r0, [r7]
00127d2c  mov        r4, r7
00127d2e  adds       r0, r0, #3
00127d30  str        r0, [r7]
00127d32  ldr        r0, [pc, #0x70]
00127d34  ldr        r1, [r0]
00127d36  subs       r1, r1, #1
00127d38  str        r1, [r0]
00127d3a  ldr        r0, [pc, #0x94]
00127d3c  movs       r3, #0
00127d3e  movs       r2, #0x20
00127d40  ldrh       r0, [r0]
00127d42  ubfx       r0, r0, #3, #9
00127d46  add.w      r1, sl, r0
00127d4a  ldr        r0, [pc, #0x88]
00127d4c  bl         #0x1281f6
00127d50  movs       r2, #0
00127d52  movs       r3, #0x2e
00127d54  mov        r1, r2
00127d56  ldr        r0, [sp, #0xc]
00127d58  bl         #0x1281e0
00127d5c  ldr        r0, [r4]
00127d5e  subs       r0, r0, #1
00127d60  b          #0x127b32
00127d62  ldrh.w     r0, [sb]
00127d66  add        r0, r4
00127d68  subs       r0, r0, #1
00127d6a  uxth       r4, r0
00127d6c  adds       r4, r4, #1
00127d6e  uxth       r4, r4
00127d70  ldr        r0, [r7]
00127d72  adds       r0, r0, #1
00127d74  str        r0, [r7]
00127d76  cmp        r4, r6
00127d78  blo        #0x127d04
00127d7a  movs       r2, #0
00127d7c  movs       r3, #0x2e
00127d7e  mov        r1, r2
00127d80  ldr        r0, [sp, #0xc]
00127d82  bl         #0x1281e0
00127d86  ldr        r0, [r7]
00127d88  cmp        r0, r5
00127d8a  blo        #0x127d96
00127d8c  movs       r0, #0
00127d8e  str        r0, [r7]
00127d90  mov        r5, r8
00127d92  mov.w      r6, #0x1000
00127d96  ldr        r0, [r7]
00127d98  cmp        r8, r0
00127d9a  bne        #0x127cb0
00127d9c  movs       r0, #0
00127d9e  b          #0x127b32
00127da0  stm        r0!, {r3}
00127da2  movs       r2, r2
00127da4  .data      ; 08b8
00127da6  movs       r2, r2
00127da8  stm        r0!, {r0, r3}
00127daa  movs       r2, r2
00127dac  adds       r0, r0, #0
00127dae  lsls       r0, r4, #2
00127db0  stm        r0!, {r1, r3}
00127db2  movs       r2, r2
00127db4  stm        r0!, {r2}
00127db6  movs       r2, r2
00127db8  .data      ; 26b8
00127dba  movs       r2, r2
00127dbc  add        r2, sp, #0x190
00127dbe  movs       r2, r2
00127dc0  subs       r0, r0, r0
00127dc2  lsls       r0, r4, #2
00127dc4  .data      ; 24b8
00127dc6  movs       r2, r2
00127dc8  stm        r0!, {r7}
00127dca  movs       r2, r2
00127dcc  .data      ; 2cb8
00127dce  movs       r2, r2
00127dd0  .data      ; 04b8
00127dd2  movs       r2, r2
00127dd4  stm        r0!, {r3, r4}
00127dd6  movs       r2, r2
00127dd8  add        r2, sp, #0x1a0
00127dda  movs       r2, r2
00127ddc  .data      ; 28b8
00127dde  movs       r2, r2
00127de0  stm        r0!, {r2, r4}
00127de2  movs       r2, r2
00127de4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127de8  sub        sp, #0xc
00127dea  mov        r8, r0
00127dec  mov        r5, r1
00127dee  mov        r7, r3
00127df0  ldr.w      r6, [r8, #8]
00127df4  ldrb.w     r1, [r6, #0x78]
00127df8  add.w      r0, r6, #0x30
00127dfc  ldr.w      r0, [r0, r1, lsl #3]
00127e00  str        r0, [r6, #0x7c]
00127e02  movs       r1, #0
00127e04  ldrb.w     r2, [r6, #0x78]
00127e08  add.w      r0, r6, #0x30
00127e0c  add.w      r0, r0, r2, lsl #3
00127e10  str        r1, [r0, #4]
00127e12  movs       r0, #0
00127e14  str.w      r0, [r6, #0x80]
00127e18  cbnz       r5, #0x127e20
00127e1a  add        sp, #0x1c
00127e1c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127e20  movs       r0, #0xe0
00127e22  strb.w     r0, [r6, #0x84]
00127e26  ldrh       r0, [r5]
00127e28  movw       r1, #0xfeff
00127e2c  cmp        r0, r1
00127e2e  beq        #0x127e3e
00127e30  cmp        r7, #0x20
00127e32  bne        #0x127e38
00127e34  movs       r0, #0xb
00127e36  b          #0x127e3a
00127e38  movs       r0, #8
00127e3a  mov        fp, r0
00127e3c  b          #0x127e46
00127e3e  mov        r0, r5
00127e40  bl         #0x1295f6
00127e44  mov        fp, r0
00127e46  b          #0x127f26
00127e48  movs       r3, #0x2d
00127e4a  movs       r2, #0
00127e4c  mov        r1, r2
00127e4e  mov        r0, r2
00127e50  bl         #0x1281e0
00127e54  str        r0, [sp, #8]
00127e56  movs       r1, #0x6e
00127e58  mov        r0, r8
00127e5a  bl         #0x127f7e
00127e5e  mov        r4, r0
00127e60  cbnz       r4, #0x127e64
00127e62  b          #0x127f28
00127e64  ldrb       r0, [r4]
00127e66  cbnz       r0, #0x127e6c
00127e68  movs       r4, #0
00127e6a  b          #0x127f28
00127e6c  ldrb.w     r2, [r8, #1]
00127e70  movs       r1, #1
00127e72  mov        r0, r4
00127e74  bl         #0x129614
00127e78  cmp        r0, #0
00127e7a  ble        #0x127f1a
00127e7c  ldrb.w     r0, [r8, #1]
00127e80  cmp        r0, #2
00127e82  bne        #0x127ea8
00127e84  ldrb       r0, [r4, #1]
00127e86  str        r0, [sp, #4]
00127e88  ldrb       r0, [r4, #4]
00127e8a  str        r0, [sp]
00127e8c  mov        r1, r5
00127e8e  mov        r0, r8
00127e90  ldr        r2, [sp, #4]
00127e92  bl         #0x129174
00127e96  mov        sl, r0
00127e98  cmp.w      sl, #0
00127e9c  beq        #0x127f1a
00127e9e  ldr        r0, [sp]
00127ea0  ands       r0, r7
00127ea2  cmp        r0, r7
00127ea4  bne        #0x127f1a
00127ea6  b          #0x127f28
00127ea8  ldrh       r0, [r5]
00127eaa  movw       r1, #0xfeff
00127eae  cmp        r0, r1
00127eb0  beq        #0x127ece
00127eb2  ldrb       r0, [r4, #0xb]
00127eb4  cmp        r0, #0xf
00127eb6  beq        #0x127ece
00127eb8  movs       r3, #2
00127eba  mov        r2, fp
00127ebc  mov        r1, r5
00127ebe  mov        r0, r4
00127ec0  bl         #0x1281f6
00127ec4  cbnz       r0, #0x127ece
00127ec6  ldrb       r0, [r4, #0xb]
00127ec8  cmp        r0, r7
00127eca  bne        #0x127ece
00127ecc  b          #0x127f28
00127ece  ldrh       r0, [r5]
00127ed0  movw       r1, #0xfeff
00127ed4  cmp        r0, r1
00127ed6  bne        #0x127f1a
00127ed8  ldrb       r0, [r4, #0xb]
00127eda  cmp        r0, #0xf
00127edc  bne        #0x127f1a
00127ede  adds       r1, r5, #2
00127ee0  mov        r0, r4
00127ee2  bl         #0x1294e4
00127ee6  mov        sb, r0
00127ee8  cmp.w      sb, #0
00127eec  ble        #0x127f1a
00127eee  cmp.w      sb, #0xd
00127ef2  bne        #0x127f0e
00127ef4  add.w      r1, r5, #0x1c
00127ef8  mov        r0, r8
00127efa  bl         #0x129558
00127efe  cmp        r0, #1
00127f00  bne        #0x127f1a
00127f02  movs       r1, #0x6e
00127f04  mov        r0, r8
00127f06  bl         #0x127f7e
00127f0a  mov        r4, r0
00127f0c  b          #0x127f28
00127f0e  movs       r1, #0x6e
00127f10  mov        r0, r8
00127f12  bl         #0x127f7e
00127f16  mov        r4, r0
00127f18  b          #0x127f28
00127f1a  movs       r3, #0x2e
00127f1c  movs       r2, #0
00127f1e  mov        r1, r2
00127f20  ldr        r0, [sp, #8]
00127f22  bl         #0x1281e0
00127f26  b          #0x127e48
00127f28  nop        
00127f2a  cbnz       r4, #0x127f3c
00127f2c  movs       r3, #0x2e
00127f2e  movs       r2, #0
00127f30  mov        r1, r2
00127f32  ldr        r0, [sp, #8]
00127f34  bl         #0x1281e0
00127f38  movs       r0, #0
00127f3a  b          #0x127e1a
00127f3c  mov        r0, r8
00127f3e  bl         #0x1280d0
00127f42  mov        r4, r0
00127f44  movs       r3, #0
00127f46  movs       r2, #0x20
00127f48  mov        r1, r4
00127f4a  ldr        r0, [sp, #0x14]
00127f4c  bl         #0x1281f6
00127f50  movs       r3, #0x2e
00127f52  movs       r2, #0
00127f54  mov        r1, r2
00127f56  ldr        r0, [sp, #8]
00127f58  bl         #0x1281e0
00127f5c  ldr        r0, [sp, #0x14]
00127f5e  b          #0x127e1a
00127f60  push       {r4, lr}
00127f62  ldr        r2, [r1]
00127f64  str        r2, [r0, #0x7c]
00127f66  ldr        r2, [r1, #4]
00127f68  str.w      r2, [r0, #0x80]
00127f6c  ldrb.w     r4, [r0, #0x78]
00127f70  add.w      r2, r0, #0x30
00127f74  add.w      r2, r2, r4, lsl #3
00127f78  ldr        r3, [r1, #8]
00127f7a  str        r3, [r2, #4]
00127f7c  pop        {r4, pc}
00127f7e  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00127f82  mov        sl, r0
00127f84  mov        sb, r1
00127f86  ldr.w      r4, [sl, #8]
00127f8a  ldrb.w     r1, [r4, #0x78]
00127f8e  add.w      r0, r4, #0x30
00127f92  ldr.w      r0, [r0, r1, lsl #3]
00127f96  cmp        r0, #1
00127f98  bne        #0x127fa0
00127f9a  ldrh.w     r8, [r4, #0x20]
00127f9e  b          #0x127fa4
00127fa0  ldrh.w     r8, [r4, #0x10]
00127fa4  cmp.w      sb, #0x6e
00127fa8  bne        #0x127fb0
00127faa  movs       r5, #0x20
00127fac  movs       r7, #1
00127fae  b          #0x127fb6
00127fb0  mvn        r5, #0x1f
00127fb4  movs       r7, #0
00127fb6  mul        r1, r5, r7
00127fba  mul        r0, r7, r8
00127fbe  rsb        r0, r1, r0, lsl #9
00127fc2  ldr.w      r1, [r4, #0x80]
00127fc6  cmp        r0, r1
00127fc8  bne        #0x128026
00127fca  cmp.w      sb, #0x6e
00127fce  bne        #0x127ffe
00127fd0  mov        r0, sl
00127fd2  ldr        r1, [r4, #0x7c]
00127fd4  bl         #0x12756c
00127fd8  mov        r6, r0
00127fda  ldrb.w     r1, [r4, #0x78]
00127fde  add.w      r0, r4, #0x30
00127fe2  add.w      r0, r0, r1, lsl #3
00127fe6  ldr        r0, [r0, #4]
00127fe8  adds       r1, r0, r5
00127fea  ldrb.w     r2, [r4, #0x78]
00127fee  add.w      r0, r4, #0x30
00127ff2  add.w      r0, r0, r2, lsl #3
00127ff6  str        r1, [r0, #4]
00127ff8  movs       r5, #0
00127ffa  movs       r7, #0
00127ffc  b          #0x12800e
00127ffe  mov        r0, sl
00128000  ldr        r1, [r4, #0x7c]
00128002  bl         #0x129e70
00128006  mov        r6, r0
00128008  mvn        r5, #0x1f
0012800c  movs       r7, #1
0012800e  cbnz       r6, #0x128016
00128010  movs       r0, #0
00128012  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00128016  str        r6, [r4, #0x7c]
00128018  mul        r0, r7, r8
0012801c  add.w      r0, r5, r0, lsl #9
00128020  str.w      r0, [r4, #0x80]
00128024  b          #0x128036
00128026  adds       r4, #0x80
00128028  ldrb       r0, [r4, #4]
0012802a  add        r0, r5
0012802c  sxtb       r5, r0
0012802e  ldr        r0, [r4]
00128030  add        r0, r5
00128032  str        r0, [r4], #-0x80
00128036  ldrb.w     r1, [r4, #0x78]
0012803a  add.w      r0, r4, #0x30
0012803e  add.w      r0, r0, r1, lsl #3
00128042  ldr        r0, [r0, #4]
00128044  adds       r1, r0, r5
00128046  ldrb.w     r2, [r4, #0x78]
0012804a  add.w      r0, r4, #0x30
0012804e  add.w      r0, r0, r2, lsl #3
00128052  str        r1, [r0, #4]
00128054  movs       r0, #0
00128056  strb.w     r0, [r4, #0x84]
0012805a  mov        r0, sl
0012805c  bl         #0x1280d0
00128060  b          #0x128012
00128062  push       {r4, r5, r6, lr}
00128064  mov        r5, r0
00128066  mov        r6, r1
00128068  mov        r0, r5
0012806a  bl         #0x1280d0
0012806e  mov        r4, r0
00128070  cbnz       r4, #0x128076
00128072  movs       r0, #0
00128074  pop        {r4, r5, r6, pc}
00128076  movs       r3, #0
00128078  movs       r2, #0x20
0012807a  mov        r1, r6
0012807c  mov        r0, r4
0012807e  bl         #0x1281f6
00128082  movs       r1, #1
00128084  mov        r0, r5
00128086  bl         #0x127668
0012808a  b          #0x128074
0012808c  push       {r4, r5, r6, r7, lr}
0012808e  mov        r3, r0
00128090  mov        r4, r1
00128092  mov        r0, r3
00128094  mov        r5, r4
00128096  movs       r1, #0
00128098  b          #0x1280c8
0012809a  cmp        r2, #0x70
0012809c  bne        #0x1280a8
0012809e  cmp        r1, #2
001280a0  beq        #0x1280a6
001280a2  cmp        r1, #3
001280a4  bne        #0x1280a8
001280a6  b          #0x1280c2
001280a8  and        r6, r0, #1
001280ac  cbz        r6, #0x1280b4
001280ae  mov.w      r6, #0x8000
001280b2  b          #0x1280b6
001280b4  movs       r6, #0
001280b6  add.w      r6, r6, r0, asr #1
001280ba  ldrb       r7, [r5]
001280bc  add        r6, r7
001280be  uxth       r0, r6
001280c0  nop        
001280c2  adds       r6, r1, #1
001280c4  uxtb       r1, r6
001280c6  adds       r5, r5, #1
001280c8  cmp        r1, #0x20
001280ca  blt        #0x12809a
001280cc  pop        {r4, r5, r6, r7, pc}
001280ce  movs       r0, r0
001280d0  push       {r4, r5, r6, lr}
001280d2  mov        r4, r0
001280d4  ldr        r5, [r4, #8]
001280d6  movs       r1, #0
001280d8  mov        r0, r4
001280da  bl         #0x127668
001280de  cmp        r0, #0
001280e0  ble        #0x1280f0
001280e2  ldrh.w     r0, [r5, #0x80]
001280e6  ubfx       r0, r0, #0, #9
001280ea  ldr        r1, [pc, #8]
001280ec  add        r0, r1
001280ee  pop        {r4, r5, r6, pc}
001280f0  movs       r0, #0
001280f2  b          #0x1280ee
001280f4  rev        r0, r0
001280f6  movs       r2, r2
001280f8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001280fc  mov        sl, r0
001280fe  mov        sb, r1
00128100  ldr.w      r4, [sl, #8]
00128104  ldr        r7, [r4, #0x7c]
00128106  ldr.w      r8, [r4, #0x80]
0012810a  ldrb.w     r0, [r4, #0x78]
0012810e  add.w      r0, r4, r0, lsl #3
00128112  ldr        r6, [r0, #0x34]
00128114  movs       r5, #0
00128116  movs       r0, #0xe0
00128118  strb.w     r0, [r4, #0x84]
0012811c  movs       r1, #0x6e
0012811e  mov        r0, sl
00128120  bl         #0x127f7e
00128124  cbz        r0, #0x12814e
00128126  ldrb       r0, [r0]
00128128  cmp        r0, #0
0012812a  bne        #0x12811c
0012812c  cbz        r5, #0x128162
0012812e  adds       r5, r5, #1
00128130  cmp        r5, sb
00128132  bne        #0x12811c
00128134  str        r7, [r4, #0x7c]
00128136  str.w      r8, [r4, #0x80]
0012813a  ldrb.w     r0, [r4, #0x78]
0012813e  add.w      r0, r4, r0, lsl #3
00128142  str        r6, [r0, #0x34]
00128144  mov        r0, sl
00128146  pop.w      {r4, r5, r6, r7, r8, sb, sl, lr}
0012814a  b.w        #0x1280d0
0012814e  ldr        r1, [pc, #0x8c]
00128150  ldrh       r0, [r4, #0x10]
00128152  ldr        r1, [r1]
00128154  muls       r1, r0, r1
00128156  cmp.w      r5, r1, lsl #4
0012815a  bls        #0x128176
0012815c  movs       r0, #0
0012815e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00128162  ldr        r7, [r4, #0x7c]
00128164  ldr.w      r8, [r4, #0x80]
00128168  ldrb.w     r0, [r4, #0x78]
0012816c  add.w      r0, r4, r0, lsl #3
00128170  ldr        r6, [r0, #0x34]
00128172  movs       r5, #1
00128174  b          #0x128130
00128176  sub.w      r1, sb, r5
0012817a  add.w      r1, r1, r0, lsl #4
0012817e  subs       r1, r1, #1
00128180  lsls       r0, r0, #4
00128182  udiv       r0, r1, r0
00128186  uxtb       r2, r0
00128188  movs       r1, #0
0012818a  mov        r0, sl
0012818c  bl         #0x123cd4
00128190  mov        sb, r0
00128192  mov        r1, sb
00128194  mov        r0, sl
00128196  bl         #0x12405c
0012819a  cbnz       r5, #0x1281c0
0012819c  ldrh       r0, [r4, #0x10]
0012819e  lsls       r0, r0, #9
001281a0  udiv       r1, r6, r0
001281a4  mls        r0, r0, r1, r6
001281a8  cbnz       r0, #0x1281c0
001281aa  mov        r7, sb
001281ac  mov.w      r8, #0
001281b0  ldrb.w     r0, [r4, #0x78]
001281b4  add.w      r0, r4, r0, lsl #3
001281b8  ldr        r6, [r0, #0x34]
001281ba  movs       r0, #0
001281bc  strb.w     r0, [r4, #0x84]
001281c0  str        r7, [r4, #0x7c]
001281c2  str.w      r8, [r4, #0x80]
001281c6  ldrb.w     r0, [r4, #0x78]
001281ca  add.w      r0, r4, r0, lsl #3
001281ce  str        r6, [r0, #0x34]
001281d0  mov        r0, sl
001281d2  pop.w      {r4, r5, r6, r7, r8, sb, sl, lr}
001281d6  b.w        #0x1280d0
001281da  movs       r0, r0
001281dc  .data      ; 08b8
001281de  movs       r2, r2
001281e0  svc        #0xf
001281e2  svc        #0xb
001281e4  svc        #0x41
001281e6  svc        #0x11
001281e8  svc        #6
001281ea  svc        #2
001281ec  svc        #0x41
001281ee  svc        #0x40
001281f0  svc        #0x40
001281f2  svc        #0x42
001281f4  svc        #0x40
001281f6  svc        #0x10
001281f8  svc        #7
001281fa  svc        #9
001281fc  svc        #0xa
001281fe  svc        #8
00128200  svc        #1
00128202  svc        #0x41
00128204  svc        #0x43
00128206  svc        #0x45
00128208  svc        #0
0012820a  movs       r0, r0
0012820c  push.w     {r0, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00128210  sub        sp, #0x10
00128212  ldr        r0, [sp, #0x10]
00128214  ldr        r4, [r0, #8]
00128216  ldr        r0, [pc, #0x394]
00128218  ldrb       r0, [r0]
0012821a  cmp        r0, #1
0012821c  bne        #0x12831c
0012821e  ldr        r0, [r4, #0x30]
00128220  ldrh       r2, [r4, #0x10]
00128222  ldr        r1, [r4, #0x1c]
00128224  subs       r0, r0, #2
00128226  mla        r0, r0, r2, r1
0012822a  ldr        r1, [r4, #4]
0012822c  adds       r6, r1, r0
0012822e  movs       r2, #0
00128230  movs       r3, #0x2d
00128232  mov        r1, r2
00128234  mov        r0, r2
00128236  bl         #0x1281e0
0012823a  str        r0, [sp, #0xc]
0012823c  ldr        r7, [pc, #0x374]
0012823e  ldr        r0, [sp, #0x10]
00128240  str        r0, [sp]
00128242  movs       r3, #0
00128244  ldr        r7, [r7]
00128246  movs       r2, #1
00128248  ldr        r1, [pc, #0x364]
0012824a  mov        r0, r6
0012824c  blx        r7
0012824e  ldr        r7, [pc, #0x368]
00128250  cbz        r0, #0x12826c
00128252  movs       r0, #2
00128254  strb       r0, [r4, #1]
00128256  movs       r0, #0
00128258  str        r0, [r7]
0012825a  ldr        r0, [sp, #0xc]
0012825c  add        sp, #0x14
0012825e  movs       r3, #0x2e
00128260  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00128264  movs       r2, #0
00128266  mov        r1, r2
00128268  b.w        #0x1281e0
0012826c  movs       r2, #0
0012826e  movs       r3, #0x3e
00128270  mov        r1, r2
00128272  movs       r0, #0xe
00128274  bl         #0x1281e0
00128278  str        r0, [sp, #8]
0012827a  ldr        r0, [pc, #0x33c]
0012827c  str        r6, [r0]
0012827e  movs       r0, #0
00128280  ldr.w      sb, [pc, #0x32c]
00128284  ldr.w      r8, [pc, #0x334]
00128288  ldr        r7, [pc, #0x334]
0012828a  ldr.w      sl, [pc, #0x338]
0012828e  ldr.w      fp, [pc, #0x338]
00128292  add.w      r1, sb, r0
00128296  ldrb       r2, [r1]
00128298  cmp        r2, #0x81
0012829a  beq        #0x1282b4
0012829c  adds       r0, #0x20
0012829e  cmp.w      r0, #0x200
001282a2  blo        #0x128292
001282a4  movs       r2, #0
001282a6  movs       r3, #0x2e
001282a8  mov        r1, r2
001282aa  ldr        r0, [sp, #0xc]
001282ac  bl         #0x1281e0
001282b0  ldr        r6, [pc, #0x318]
001282b2  b          #0x1283cc
001282b4  ldr        r0, [r1, #0x14]
001282b6  ldr        r2, [r4, #0x1c]
001282b8  ldrh       r3, [r4, #0x10]
001282ba  subs       r0, r0, #2
001282bc  mla        r0, r0, r3, r2
001282c0  ldr        r2, [r4, #4]
001282c2  add        r0, r2
001282c4  str.w      r0, [r8]
001282c8  ldr        r1, [r1, #0x18]
001282ca  str.w      r1, [sl]
001282ce  str.w      r0, [fp]
001282d2  movs       r3, #1
001282d4  lsls       r2, r3, #9
001282d6  movs       r1, #0
001282d8  ldr        r0, [pc, #0x2f4]
001282da  bl         #0x1281f6
001282de  mov.w      r0, #-1
001282e2  str        r0, [r7]
001282e4  b          #0x1282a4
001282e6  movs       r2, #0
001282e8  movs       r3, #0x2d
001282ea  mov        r1, r2
001282ec  mov        r0, r2
001282ee  bl         #0x1281e0
001282f2  str        r0, [sp, #0xc]
001282f4  ldr.w      ip, [pc, #0x2bc]
001282f8  ldr        r0, [sp, #0x10]
001282fa  str        r0, [sp]
001282fc  movs       r3, #0
001282fe  ldr.w      ip, [ip]
00128302  movs       r2, #1
00128304  ldr        r1, [pc, #0x2a8]
00128306  ldr.w      r0, [sl]
0012830a  blx        ip
0012830c  movs       r1, #0
0012830e  ldr        r0, [pc, #0x2c4]
00128310  ldrh       r2, [r0]
00128312  movs       r0, #0
00128314  cbz        r2, #0x128394
00128316  ldr.w      r3, [sl]
0012831a  b          #0x12831e
0012831c  b          #0x1285a6
0012831e  ldr.w      ip, [r8]
00128322  sub.w      r3, r3, ip
00128326  lsls       r3, r3, #9
00128328  add.w      r3, r3, r1, lsl #3
0012832c  ldr.w      ip, [r4, #0x2c]
00128330  add        r3, r0
00128332  sub.w      r3, r3, ip
00128336  mov        ip, r3
00128338  adds       r3, r3, #2
0012833a  udiv       fp, r3, r2
0012833e  mls        r3, r2, fp, r3
00128342  cbnz       r3, #0x12834c
00128344  ldr        r5, [r6]
00128346  ldr        r3, [r7]
00128348  adds       r3, r3, #1
0012834a  str        r3, [r7]
0012834c  ldrb.w     r3, [sb, r1]
00128350  lsrs       r3, r0
00128352  lsls       r3, r3, #0x1f
00128354  bne        #0x12835c
00128356  ldr        r3, [r6]
00128358  adds       r3, r3, #1
0012835a  str        r3, [r6]
0012835c  add.w      r3, ip, #3
00128360  udiv       ip, r3, r2
00128364  mls        r3, r2, ip, r3
00128368  cbnz       r3, #0x12839e
0012836a  ldr        r3, [r6]
0012836c  subs       r3, r3, r5
0012836e  cmp        r3, r2
00128370  bne        #0x12839e
00128372  ldr.w      ip, [r7]
00128376  cmp.w      ip, #0x1000
0012837a  bhs        #0x12839e
0012837c  ldr        r3, [pc, #0x250]
0012837e  and        lr, ip, #7
00128382  add.w      r3, r3, ip, lsr #3
00128386  mov.w      ip, #0x80
0012838a  ldrb.w     fp, [r3]
0012838e  lsr.w      ip, ip, lr
00128392  b          #0x128396
00128394  b          #0x1283a4
00128396  orr.w      fp, fp, ip
0012839a  strb.w     fp, [r3]
0012839e  adds       r0, r0, #1
001283a0  cmp        r0, #8
001283a2  blo        #0x128314
001283a4  adds       r1, r1, #1
001283a6  uxth       r1, r1
001283a8  cmp.w      r1, #0x200
001283ac  blo        #0x128312
001283ae  ldr        r0, [pc, #0x208]
001283b0  ldr.w      r1, [sl]
001283b4  str        r1, [r0]
001283b6  movs       r2, #0
001283b8  movs       r3, #0x2e
001283ba  mov        r1, r2
001283bc  ldr        r0, [sp, #0xc]
001283be  bl         #0x1281e0
001283c2  ldr.w      r0, [sl]
001283c6  adds       r0, r0, #1
001283c8  str.w      r0, [sl]
001283cc  ldr        r0, [pc, #0x1f4]
001283ce  ldr.w      r1, [r8]
001283d2  ldr.w      sl, [pc, #0x1f4]
001283d6  ldr        r0, [r0]
001283d8  add.w      r0, r1, r0, lsr #9
001283dc  ldr.w      r1, [sl]
001283e0  cmp        r0, r1
001283e2  bhi        #0x1282e6
001283e4  mov.w      sl, #8
001283e8  ldr.w      fp, [pc, #0x1d8]
001283ec  ldrh.w     r0, [fp]
001283f0  lsls       r0, r0, #0x17
001283f2  beq        #0x1284e6
001283f4  movs       r2, #0
001283f6  movs       r3, #0x2d
001283f8  mov        r1, r2
001283fa  mov        r0, r2
001283fc  bl         #0x1281e0
00128400  str        r0, [sp, #0xc]
00128402  ldr        r0, [sp, #0x10]
00128404  str        r0, [sp]
00128406  ldr.w      ip, [pc, #0x1ac]
0012840a  ldr        r0, [pc, #0x1bc]
0012840c  movs       r3, #0
0012840e  ldr.w      ip, [ip]
00128412  movs       r2, #1
00128414  ldr        r1, [pc, #0x198]
00128416  ldr        r0, [r0]
00128418  blx        ip
0012841a  movs       r1, #0
0012841c  ldrh.w     r0, [fp]
00128420  ubfx       ip, r0, #0, #9
00128424  b          #0x1284ce
00128426  sub.w      r0, ip, #1
0012842a  cmp        r0, r1
0012842c  bne        #0x128438
0012842e  ldr        r0, [r4, #0x28]
00128430  lsls       r2, r0, #0x1d
00128432  beq        #0x128438
00128434  and        sl, r0, #7
00128438  movs       r0, #0
0012843a  b          #0x1284c6
0012843c  ldr        r2, [pc, #0x194]
0012843e  ldrh       r2, [r2]
00128440  cbz        r2, #0x1284c0
00128442  ldr        r3, [pc, #0x184]
00128444  ldr.w      fp, [r8]
00128448  ldr        r3, [r3]
0012844a  sub.w      r3, r3, fp
0012844e  lsls       r3, r3, #9
00128450  add.w      r3, r3, r1, lsl #3
00128454  ldr.w      fp, [r4, #0x2c]
00128458  add        r3, r0
0012845a  sub.w      r3, r3, fp
0012845e  mov        fp, r3
00128460  adds       r3, r3, #2
00128462  udiv       lr, r3, r2
00128466  mls        r3, r2, lr, r3
0012846a  cbnz       r3, #0x128474
0012846c  ldr        r5, [r6]
0012846e  ldr        r3, [r7]
00128470  adds       r3, r3, #1
00128472  str        r3, [r7]
00128474  ldrb.w     r3, [sb, r1]
00128478  lsrs       r3, r0
0012847a  lsls       r3, r3, #0x1f
0012847c  bne        #0x128484
0012847e  ldr        r3, [r6]
00128480  adds       r3, r3, #1
00128482  str        r3, [r6]
00128484  add.w      r3, fp, #3
00128488  udiv       fp, r3, r2
0012848c  mls        r3, r2, fp, r3
00128490  cbnz       r3, #0x1284be
00128492  ldr        r3, [r6]
00128494  subs       r3, r3, r5
00128496  cmp        r3, r2
00128498  bne        #0x1284be
0012849a  ldr        r2, [r7]
0012849c  cmp.w      r2, #0x1000
001284a0  bhs        #0x1284be
001284a2  ldr        r3, [pc, #0x12c]
001284a4  and        lr, r2, #7
001284a8  add.w      r3, r3, r2, lsr #3
001284ac  movs       r2, #0x80
001284ae  ldrb.w     fp, [r3]
001284b2  lsr.w      r2, r2, lr
001284b6  orr.w      fp, fp, r2
001284ba  strb.w     fp, [r3]
001284be  b          #0x1284c4
001284c0  b          #0x1284ca
001284c2  b          #0x1284e6
001284c4  adds       r0, r0, #1
001284c6  cmp        r0, sl
001284c8  blo        #0x12843c
001284ca  adds       r1, r1, #1
001284cc  uxth       r1, r1
001284ce  cmp        ip, r1
001284d0  bhi        #0x128426
001284d2  ldr        r0, [pc, #0xf4]
001284d4  ldr        r1, [r0]
001284d6  ldr        r0, [pc, #0xe0]
001284d8  str        r1, [r0]
001284da  movs       r2, #0
001284dc  movs       r3, #0x2e
001284de  mov        r1, r2
001284e0  ldr        r0, [sp, #0xc]
001284e2  bl         #0x1281e0
001284e6  ldr        r4, [pc, #0xf0]
001284e8  mov.w      r5, #0xa40000
001284ec  ldrb       r0, [r4]
001284ee  cbz        r0, #0x1284f6
001284f0  cmp        r0, #1
001284f2  beq        #0x128544
001284f4  b          #0x128576
001284f6  movs       r3, #0x13
001284f8  movs       r2, #0
001284fa  ldr        r1, [pc, #0xe0]
001284fc  ldr        r0, [pc, #0xd0]
001284fe  bl         #0x1281e0
00128502  movs       r3, #0x12
00128504  mov.w      r2, #0x200
00128508  mov        r1, r5
0012850a  ldr        r0, [pc, #0xc4]
0012850c  bl         #0x1281e0
00128510  ldr        r0, [pc, #0xcc]
00128512  ldrb       r0, [r0]
00128514  cmp        r0, #3
00128516  beq        #0x128522
00128518  ldr        r0, [pc, #0xb4]
0012851a  ldrb       r2, [r0, #1]
0012851c  cmp        r2, #1
0012851e  beq        #0x128534
00128520  b          #0x128576
00128522  ldr        r0, [pc, #0xac]
00128524  movs       r1, #1
00128526  strb       r1, [r0, #1]
00128528  movs       r3, #0x13
0012852a  movs       r2, #0
0012852c  mov        r1, r5
0012852e  bl         #0x1281e0
00128532  b          #0x128576
00128534  movs       r2, #0
00128536  strb       r2, [r0, #1]
00128538  movs       r3, #0x13
0012853a  mov        r1, r5
0012853c  ldr        r0, [pc, #0x90]
0012853e  bl         #0x1281e0
00128542  b          #0x128576
00128544  movs       r3, #0x13
00128546  movs       r2, #0
00128548  ldr        r1, [pc, #0x98]
0012854a  ldr        r0, [pc, #0x84]
0012854c  bl         #0x1281e0
00128550  movs       r3, #0x12
00128552  mov.w      r2, #0x200
00128556  mov        r1, r5
00128558  ldr        r0, [pc, #0x74]
0012855a  bl         #0x1281e0
0012855e  ldr        r2, [pc, #0x70]
00128560  ldrb       r0, [r2, #2]
00128562  cmp        r0, #1
00128564  bne        #0x128576
00128566  movs       r0, #0
00128568  strb       r0, [r2, #2]
0012856a  movs       r3, #0x13
0012856c  movs       r2, #0
0012856e  mov        r1, r5
00128570  ldr        r0, [pc, #0x5c]
00128572  bl         #0x1281e0
00128576  ldr        r0, [sp, #0x10]
00128578  bl         #0x129ed4
0012857c  ldr        r1, [pc, #0x48]
0012857e  movs       r0, #0
00128580  str        r0, [r1]
00128582  ldr        r1, [pc, #0x28]
00128584  strb       r0, [r1]
00128586  subs       r0, r0, #1
00128588  str        r0, [r7]
0012858a  movs       r2, #0
0012858c  movs       r3, #0x3e
0012858e  mov        r1, r2
00128590  ldr        r0, [sp, #8]
00128592  bl         #0x1281e0
00128596  ldrb       r0, [r4]
00128598  cmp        r0, #1
0012859a  bne        #0x1285a6
0012859c  ldr        r0, [pc, #0x48]
0012859e  ldrb       r1, [r0]
001285a0  and        r1, r1, #0x7f
001285a4  strb       r1, [r0]
001285a6  add        sp, #0x14
001285a8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001285ac  stm        r0!, {r3}
001285ae  movs       r2, r2
001285b0  add        r2, sp, #0x1a0
001285b2  movs       r2, r2
001285b4  stm        r0!, {r2, r4}
001285b6  movs       r2, r2
001285b8  stm        r0!, {r2}
001285ba  movs       r2, r2
001285bc  .data      ; 28b8
001285be  movs       r2, r2
001285c0  .data      ; 04b8
001285c2  movs       r2, r2
001285c4  .data      ; 2cb8
001285c6  movs       r2, r2
001285c8  add        r2, sp, #0x190
001285ca  movs       r2, r2
001285cc  .data      ; 08b8
001285ce  movs       r2, r2
001285d0  bkpt       #0
001285d2  movs       r2, r2
001285d4  .data      ; 26b8
001285d6  movs       r2, r2
001285d8  stm        r0!, {r0, r3}
001285da  movs       r2, r2
001285dc  subs       r0, r0, r0
001285de  lsls       r0, r4, #2
001285e0  stm        r0!, {r4}
001285e2  movs       r2, r2
001285e4  adds       r0, r0, #0
001285e6  lsls       r0, r4, #2
001285e8  cmp        r6, #0x7c
001285ea  movs       r0, r4
001285ec  ldr        r2, [r0, #0x7c]
001285ee  str        r2, [r1]
001285f0  ldr.w      r2, [r0, #0x80]
001285f4  str        r2, [r1, #4]
001285f6  ldrb.w     r3, [r0, #0x78]
001285fa  add.w      r2, r0, #0x30
001285fe  add.w      r2, r2, r3, lsl #3
00128602  ldr        r2, [r2, #4]
00128604  str        r2, [r1, #8]
00128606  bx         lr
00128608  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012860c  sub        sp, #0x14
0012860e  mov        sl, r0
00128610  ldr.w      r4, [sl, #8]
00128614  movs       r0, #0
00128616  strb       r0, [r4, #1]
00128618  ldr        r5, [sp, #0x1c]
0012861a  ldr        r0, [sp, #0x18]
0012861c  and        r0, r0, #0x80000000
00128620  cbz        r0, #0x128628
00128622  ldrb.w     r0, [r4, #0x78]
00128626  cbnz       r0, #0x12862c
00128628  movs       r7, #0x80
0012862a  b          #0x12862e
0012862c  movs       r7, #0x81
0012862e  add        r1, sp, #4
00128630  mov        r0, r4
00128632  bl         #0x1285ec
00128636  ldrb       r0, [r5, #2]
00128638  cbnz       r0, #0x12864c
0012863a  movs       r2, #0
0012863c  movs       r1, #0x3a
0012863e  mov        r0, sl
00128640  bl         #0x127728
00128644  movs       r0, #1
00128646  add        sp, #0x24
00128648  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012864c  ldrb.w     r0, [r4, #0x78]
00128650  cmp        r0, #0
00128652  ble        #0x1286a2
00128654  ldrb.w     r0, [r4, #0x78]
00128658  cmp        r0, #9
0012865a  bge        #0x1286a2
0012865c  ldrb.w     r0, [r4, #0x78]
00128660  subs       r0, r0, #1
00128662  add.w      r1, r4, #0x30
00128666  ldr.w      r0, [r1, r0, lsl #3]
0012866a  ldr        r1, [r5, #4]
0012866c  bic        r1, r1, #0xff000000
00128670  cmp        r0, r1
00128672  bne        #0x1286a2
00128674  ldrb.w     r0, [r4, #0x78]
00128678  subs       r0, r0, #1
0012867a  add.w      r1, r4, #0x30
0012867e  add.w      r0, r1, r0, lsl #3
00128682  ldr        r0, [r0, #4]
00128684  ldr        r1, [r5, #8]
00128686  cmp        r0, r1
00128688  bne        #0x1286a2
0012868a  movs       r2, #0
0012868c  movs       r1, #0x7c
0012868e  mov        r0, sl
00128690  bl         #0x127728
00128694  movs       r2, #0
00128696  movs       r1, #0x2f
00128698  mov        r0, sl
0012869a  bl         #0x127728
0012869e  movs       r0, #1
001286a0  b          #0x128646
001286a2  movs       r6, #0
001286a4  mov        r8, r6
001286a6  mov        sb, r6
001286a8  b          #0x128996
001286aa  movs       r3, #0x2d
001286ac  movs       r2, #0
001286ae  mov        r1, r2
001286b0  mov        r0, r2
001286b2  bl         #0x1281e0
001286b6  str        r0, [sp, #0x10]
001286b8  ldrb       r0, [r4, #1]
001286ba  cmp        r0, #2
001286bc  bne        #0x1286cc
001286be  movs       r3, #0x2e
001286c0  movs       r2, #0
001286c2  mov        r1, r2
001286c4  ldr        r0, [sp, #0x10]
001286c6  bl         #0x1281e0
001286ca  b          #0x128998
001286cc  movs       r3, #0x2e
001286ce  movs       r2, #0
001286d0  mov        r1, r2
001286d2  ldr        r0, [sp, #0x10]
001286d4  bl         #0x1281e0
001286d8  ldrb.w     r0, [r4, #0x78]
001286dc  ldrb       r1, [r5, #2]
001286de  cmp        r0, r1
001286e0  bne        #0x12873a
001286e2  ldrb.w     r0, [r4, #0x78]
001286e6  cmp        r0, #0
001286e8  ble        #0x12872a
001286ea  ldrb.w     r0, [r4, #0x78]
001286ee  cmp        r0, #9
001286f0  bge        #0x12872a
001286f2  ldrb.w     r0, [r4, #0x78]
001286f6  subs       r0, r0, #1
001286f8  add.w      r1, r4, #0x30
001286fc  ldr.w      r0, [r1, r0, lsl #3]
00128700  ldr        r1, [r5, #4]
00128702  bic        r1, r1, #0xff000000
00128706  cmp        r0, r1
00128708  bne        #0x128716
0012870a  movs       r2, #0
0012870c  movs       r1, #0x7c
0012870e  mov        r0, sl
00128710  bl         #0x127728
00128714  b          #0x12872a
00128716  movs       r2, #0
00128718  movs       r1, #0x7c
0012871a  mov        r0, sl
0012871c  bl         #0x127728
00128720  movs       r2, #0
00128722  movs       r1, #0x7c
00128724  mov        r0, sl
00128726  bl         #0x127728
0012872a  movs       r3, #1
0012872c  movs       r2, #0
0012872e  mov        r1, r7
00128730  mov        r0, sl
00128732  bl         #0x1271f8
00128736  mov        r6, r0
00128738  b          #0x128890
0012873a  ldrb.w     r0, [r4, #0x78]
0012873e  ldrb       r1, [r5, #2]
00128740  cmp        r0, r1
00128742  bge        #0x128824
00128744  cmp        r6, #0
00128746  bne        #0x1287e6
00128748  cmp        r7, #0x80
0012874a  bne        #0x12879c
0012874c  cmp.w      sb, #1
00128750  bne        #0x12876e
00128752  movs       r2, #0
00128754  movs       r1, #0x7c
00128756  mov        r0, sl
00128758  bl         #0x127728
0012875c  mov        r6, r0
0012875e  movs       r3, #1
00128760  movs       r2, #0
00128762  mov        r1, r7
00128764  mov        r0, sl
00128766  bl         #0x1271f8
0012876a  mov        r6, r0
0012876c  b          #0x12881a
0012876e  movs       r2, #0
00128770  movs       r1, #0x2f
00128772  mov        r0, sl
00128774  bl         #0x127728
00128778  mov        r6, r0
0012877a  cbnz       r6, #0x12878c
0012877c  movs       r3, #1
0012877e  movs       r2, #0
00128780  movs       r1, #0x82
00128782  mov        r0, sl
00128784  bl         #0x1271f8
00128788  mov        r6, r0
0012878a  b          #0x12881a
0012878c  movs       r3, #1
0012878e  movs       r2, #0
00128790  mov        r1, r7
00128792  mov        r0, sl
00128794  bl         #0x1271f8
00128798  mov        r6, r0
0012879a  b          #0x12881a
0012879c  cmp.w      r8, #0
001287a0  bne        #0x1287b0
001287a2  movs       r3, #1
001287a4  movs       r2, #0
001287a6  movs       r1, #0x83
001287a8  mov        r0, sl
001287aa  bl         #0x1271f8
001287ae  mov        r6, r0
001287b0  cbz        r6, #0x1287cc
001287b2  movs       r2, #0
001287b4  movs       r1, #0x2f
001287b6  mov        r0, sl
001287b8  bl         #0x127728
001287bc  movs       r3, #1
001287be  movs       r2, #0
001287c0  movs       r1, #0x83
001287c2  mov        r0, sl
001287c4  bl         #0x1271f8
001287c8  mov        r6, r0
001287ca  b          #0x12881a
001287cc  movs       r2, #0
001287ce  movs       r1, #0x7c
001287d0  mov        r0, sl
001287d2  bl         #0x127728
001287d6  movs       r3, #1
001287d8  movs       r2, #0
001287da  mov        r1, r7
001287dc  mov        r0, sl
001287de  bl         #0x1271f8
001287e2  mov        r6, r0
001287e4  b          #0x12881a
001287e6  cmp.w      sb, #1
001287ea  bne        #0x128806
001287ec  movs       r2, #0
001287ee  movs       r1, #0x2f
001287f0  mov        r0, sl
001287f2  bl         #0x127728
001287f6  movs       r3, #1
001287f8  movs       r2, #0
001287fa  movs       r1, #0x82
001287fc  mov        r0, sl
001287fe  bl         #0x1271f8
00128802  mov        r6, r0
00128804  b          #0x12881a
00128806  cmp.w      r8, #1
0012880a  beq        #0x12881a
0012880c  movs       r3, #1
0012880e  movs       r2, #0
00128810  mov        r1, r7
00128812  mov        r0, sl
00128814  bl         #0x1271f8
00128818  mov        r6, r0
0012881a  mov.w      r8, #0
0012881e  mov        sb, r8
00128820  b          #0x128890
00128822  b          #0x128824
00128824  ldrb       r0, [r5, #2]
00128826  str        r0, [sp]
00128828  ldrb.w     fp, [r4, #0x78]
0012882c  b          #0x128840
0012882e  movs       r2, #0
00128830  movs       r1, #0x7c
00128832  mov        r0, sl
00128834  bl         #0x127728
00128838  ldr        r0, [sp]
0012883a  adds       r0, r0, #1
0012883c  uxtb       r0, r0
0012883e  str        r0, [sp]
00128840  add.w      r1, fp, #1
00128844  ldr        r0, [sp]
00128846  cmp        r0, r1
00128848  blt        #0x12882e
0012884a  ldrb.w     r1, [r4, #0x78]
0012884e  add.w      r0, r4, #0x30
00128852  ldr.w      r0, [r0, r1, lsl #3]
00128856  ldr        r1, [r5, #4]
00128858  bic        r1, r1, #0xff000000
0012885c  cmp        r0, r1
0012885e  bne        #0x128882
00128860  ldrb.w     r1, [r4, #0x78]
00128864  add.w      r0, r4, #0x30
00128868  add.w      r0, r0, r1, lsl #3
0012886c  ldr        r0, [r0, #4]
0012886e  ldr        r1, [r5, #8]
00128870  cmp        r0, r1
00128872  bne        #0x128882
00128874  movs       r2, #0
00128876  movs       r1, #0x2f
00128878  mov        r0, sl
0012887a  bl         #0x127728
0012887e  movs       r0, #1
00128880  b          #0x128646
00128882  movs       r3, #1
00128884  movs       r2, #0
00128886  mov        r1, r7
00128888  mov        r0, sl
0012888a  bl         #0x1271f8
0012888e  mov        r6, r0
00128890  ldrb       r0, [r5, #2]
00128892  cmp        r0, #1
00128894  bne        #0x1288c2
00128896  b          #0x1288bc
00128898  ldr        r0, [r4, #0x34]
0012889a  ldr        r1, [r5, #8]
0012889c  cmp        r0, r1
0012889e  bne        #0x1288ae
001288a0  movs       r2, #0
001288a2  movs       r1, #0x2f
001288a4  mov        r0, sl
001288a6  bl         #0x127728
001288aa  movs       r0, #1
001288ac  b          #0x128646
001288ae  movs       r3, #1
001288b0  movs       r2, #0
001288b2  mov        r1, r7
001288b4  mov        r0, sl
001288b6  bl         #0x1271f8
001288ba  mov        r6, r0
001288bc  cmp        r6, #0
001288be  bne        #0x128898
001288c0  b          #0x128998
001288c2  cbz        r6, #0x128938
001288c4  ldrb.w     r1, [r4, #0x78]
001288c8  add.w      r0, r4, #0x30
001288cc  ldr.w      r0, [r0, r1, lsl #3]
001288d0  ldr        r1, [r5, #4]
001288d2  bic        r1, r1, #0xff000000
001288d6  cmp        r0, r1
001288d8  bne        #0x128912
001288da  b          #0x12890c
001288dc  ldrb.w     r1, [r4, #0x78]
001288e0  add.w      r0, r4, #0x30
001288e4  add.w      r0, r0, r1, lsl #3
001288e8  ldr        r0, [r0, #4]
001288ea  ldr        r1, [r5, #8]
001288ec  cmp        r0, r1
001288ee  bne        #0x1288fe
001288f0  movs       r2, #0
001288f2  movs       r1, #0x2f
001288f4  mov        r0, sl
001288f6  bl         #0x127728
001288fa  movs       r0, #1
001288fc  b          #0x128646
001288fe  movs       r3, #1
00128900  movs       r2, #0
00128902  mov        r1, r7
00128904  mov        r0, sl
00128906  bl         #0x1271f8
0012890a  mov        r6, r0
0012890c  cmp        r6, #0
0012890e  bne        #0x1288dc
00128910  b          #0x128998
00128912  mov.w      r8, #0
00128916  movs       r2, #0
00128918  movs       r1, #0x2f
0012891a  mov        r0, sl
0012891c  bl         #0x127728
00128920  cmp        r7, #0x80
00128922  bne        #0x12893a
00128924  movs       r3, #1
00128926  movs       r2, #0
00128928  movs       r1, #0x82
0012892a  mov        r0, sl
0012892c  bl         #0x1271f8
00128930  mov        r6, r0
00128932  mov.w      r8, #1
00128936  b          #0x128996
00128938  b          #0x128950
0012893a  movs       r3, #1
0012893c  movs       r2, #0
0012893e  movs       r1, #0x83
00128940  mov        r0, sl
00128942  bl         #0x1271f8
00128946  mov        r6, r0
00128948  cbz        r6, #0x128996
0012894a  mov.w      r8, #1
0012894e  b          #0x128996
00128950  mov.w      r8, #0
00128954  mov        sb, r8
00128956  ldrb       r0, [r4, #1]
00128958  cmp        r0, #7
0012895a  bne        #0x12896e
0012895c  ldrb.w     r0, [r4, #0x78]
00128960  cbnz       r0, #0x12896e
00128962  movs       r2, #0
00128964  movs       r1, #0x3a
00128966  mov        r0, sl
00128968  bl         #0x127728
0012896c  b          #0x128978
0012896e  movs       r2, #0
00128970  movs       r1, #0x7c
00128972  mov        r0, sl
00128974  bl         #0x127728
00128978  movs       r3, #1
0012897a  movs       r2, #0
0012897c  mov        r1, r7
0012897e  mov        r0, sl
00128980  bl         #0x1271f8
00128984  mov        r6, r0
00128986  cmp        r7, #0x81
00128988  bne        #0x12898e
0012898a  mov.w      r8, #1
0012898e  cmp        r7, #0x80
00128990  bne        #0x128996
00128992  mov.w      sb, #1
00128996  b          #0x1286aa
00128998  nop        
0012899a  add        r1, sp, #4
0012899c  mov        r0, r4
0012899e  bl         #0x127f60
001289a2  movs       r0, #0
001289a4  b          #0x128646
001289a6  push       {r4, r5, r6, lr}
001289a8  mov        r4, r0
001289aa  mov        r5, r1
001289ac  movs       r3, #0
001289ae  movs       r2, #0x10
001289b0  mov        r1, r5
001289b2  mov        r0, r4
001289b4  bl         #0x124490
001289b8  pop        {r4, r5, r6, pc}
001289ba  push       {r4, lr}
001289bc  mov        r4, r0
001289be  movs       r0, #0
001289c0  pop        {r4, pc}
001289c2  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
001289c6  mov        sb, r0
001289c8  mov        r5, r1
001289ca  mov        sl, r3
001289cc  ldr.w      r4, [sb, #8]
001289d0  movs       r0, #0
001289d2  strb       r0, [r4, #1]
001289d4  movs       r0, #1
001289d6  str        r0, [sp, #4]
001289d8  ldr        r0, [r4, #0x7c]
001289da  str        r0, [sp, #8]
001289dc  ldr.w      r0, [r4, #0x80]
001289e0  str        r0, [sp, #0xc]
001289e2  ldrb.w     r1, [r4, #0x78]
001289e6  add.w      r0, r4, #0x30
001289ea  add.w      r0, r0, r1, lsl #3
001289ee  ldr.w      fp, [r0, #4]
001289f2  ldrb.w     r1, [r4, #0x78]
001289f6  add.w      r0, r4, #0x30
001289fa  add.w      r0, r0, r1, lsl #3
001289fe  str.w      fp, [r0, #4]
00128a02  movs       r3, #0x2d
00128a04  movs       r2, #0
00128a06  mov        r1, r2
00128a08  mov        r0, r2
00128a0a  bl         #0x1281e0
00128a0e  str        r0, [sp]
00128a10  mov        r0, sb
00128a12  bl         #0x1280d0
00128a16  mov        r6, r0
00128a18  cbnz       r6, #0x128a2e
00128a1a  movs       r3, #0x2e
00128a1c  movs       r2, #0
00128a1e  mov        r1, r2
00128a20  ldr        r0, [sp]
00128a22  bl         #0x1281e0
00128a26  movs       r0, #0
00128a28  add        sp, #0x10
00128a2a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00128a2e  ldrb       r0, [r5]
00128a30  subw       r0, r0, #0x7bc
00128a34  lsls       r0, r0, #9
00128a36  ldrb       r1, [r5, #2]
00128a38  orr.w      r0, r0, r1, lsl #5
00128a3c  ldrb       r1, [r5, #3]
00128a3e  and        r1, r1, #0x1f
00128a42  orrs       r0, r1
00128a44  uxth       r7, r0
00128a46  ldrb       r1, [r5, #4]
00128a48  lsls       r1, r1, #0xb
00128a4a  ldrb       r2, [r5, #5]
00128a4c  orr.w      r1, r1, r2, lsl #5
00128a50  ldrb       r0, [r5, #6]
00128a52  add.w      r2, r0, r0, lsr #31
00128a56  orr.w      r1, r1, r2, asr #1
00128a5a  uxth.w     r8, r1
00128a5e  cmp.w      sl, #0
00128a62  bne        #0x128a6c
00128a64  strh       r7, [r6, #0x10]
00128a66  strh.w     r8, [r6, #0xe]
00128a6a  b          #0x128a72
00128a6c  strh       r7, [r6, #0x18]
00128a6e  strh.w     r8, [r6, #0x16]
00128a72  movs       r1, #0x77
00128a74  mov        r0, sb
00128a76  bl         #0x127668
00128a7a  str        r0, [sp, #4]
00128a7c  movs       r3, #0x2e
00128a7e  movs       r2, #0
00128a80  mov        r1, r2
00128a82  ldr        r0, [sp]
00128a84  bl         #0x1281e0
00128a88  ldr        r0, [sp, #8]
00128a8a  str        r0, [r4, #0x7c]
00128a8c  ldr        r0, [sp, #0xc]
00128a8e  str.w      r0, [r4, #0x80]
00128a92  ldrb.w     r1, [r4, #0x78]
00128a96  add.w      r0, r4, #0x30
00128a9a  add.w      r0, r0, r1, lsl #3
00128a9e  str.w      fp, [r0, #4]
00128aa2  ldr        r0, [sp, #4]
00128aa4  b          #0x128a28
00128aa6  movs       r0, r0
00128aa8  movs       r1, #0
00128aaa  b          #0x128ac8
00128aac  add.w      r0, r1, r1, lsl #2
00128ab0  ldr        r2, [pc, #0x1c]
00128ab2  ldrb.w     r0, [r2, r0, lsl #3]
00128ab6  cmp        r0, #0xff
00128ab8  bne        #0x128ac4
00128aba  add.w      r0, r1, r1, lsl #2
00128abe  add.w      r0, r2, r0, lsl #3
00128ac2  bx         lr
00128ac4  adds       r0, r1, #1
00128ac6  uxtb       r1, r0
00128ac8  cmp        r1, #4
00128aca  blt        #0x128aac
00128acc  movs       r0, #0
00128ace  b          #0x128ac2
00128ad0  .data      ; 50b8
00128ad2  movs       r2, r2
00128ad4  movs       r0, #0
00128ad6  b          #0x128ae8
00128ad8  movs       r1, #0xff
00128ada  add.w      r2, r0, r0, lsl #2
00128ade  ldr        r3, [pc, #0x10]
00128ae0  strb.w     r1, [r3, r2, lsl #3]
00128ae4  adds       r1, r0, #1
00128ae6  uxtb       r0, r1
00128ae8  cmp        r0, #4
00128aea  blt        #0x128ad8
00128aec  bx         lr
00128aee  movs       r0, r0
00128af0  .data      ; 50b8
00128af2  movs       r2, r2
00128af4  movs       r0, #0
00128af6  movs       r1, #0
00128af8  b          #0x128b14
00128afa  add.w      r2, r1, r1, lsl #4
00128afe  ldr        r3, [pc, #0x1c]
00128b00  ldrb.w     r2, [r3, r2, lsl #3]
00128b04  and        r2, r2, #0x7f
00128b08  cmp        r2, #0x7f
00128b0a  bne        #0x128b10
00128b0c  adds       r2, r0, #1
00128b0e  uxtb       r0, r2
00128b10  adds       r2, r1, #1
00128b12  uxtb       r1, r2
00128b14  cmp        r1, #2
00128b16  blt        #0x128afa
00128b18  bx         lr
00128b1a  movs       r0, r0
00128b1c  .data      ; f0b8
00128b1e  movs       r2, r2
00128b20  push       {r4, lr}
00128b22  mov        r4, r0
00128b24  ldr        r0, [pc, #0x10]
00128b26  ldrb       r0, [r0]
00128b28  cmp        r0, #1
00128b2a  bne        #0x128b32
00128b2c  mov        r0, r4
00128b2e  bl         #0x12820c
00128b32  ldr        r0, [pc, #8]
00128b34  ldr        r0, [r0]
00128b36  pop        {r4, pc}
00128b38  stm        r0!, {r3}
00128b3a  movs       r2, r2
00128b3c  .data      ; 08b8
00128b3e  movs       r2, r2
00128b40  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00128b44  mov        r6, r0
00128b46  mov        r7, r1
00128b48  ldr        r4, [r6, #8]
00128b4a  ldr.w      r8, [r4, #0x7c]
00128b4e  ldr.w      sb, [r4, #0x80]
00128b52  str        r7, [r4, #0x7c]
00128b54  movs       r0, #0
00128b56  str.w      r0, [r4, #0x80]
00128b5a  movs       r3, #1
00128b5c  lsls       r2, r3, #9
00128b5e  movs       r1, #0
00128b60  ldr        r0, [pc, #0x48]
00128b62  bl         #0x1281f6
00128b66  mov.w      sl, #0
00128b6a  b          #0x128b98
00128b6c  movs       r1, #1
00128b6e  mov        r0, r6
00128b70  bl         #0x127668
00128b74  mov        r5, r0
00128b76  cmp        r5, #1
00128b78  beq        #0x128b88
00128b7a  str.w      r8, [r4, #0x7c]
00128b7e  str.w      sb, [r4, #0x80]
00128b82  movs       r0, #0
00128b84  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00128b88  ldr.w      r0, [r4, #0x80]
00128b8c  add.w      r0, r0, #0x200
00128b90  str.w      r0, [r4, #0x80]
00128b94  add.w      sl, sl, #1
00128b98  ldrh       r0, [r4, #0x10]
00128b9a  cmp        r0, sl
00128b9c  bhi        #0x128b6c
00128b9e  str.w      r8, [r4, #0x7c]
00128ba2  str.w      sb, [r4, #0x80]
00128ba6  movs       r0, #1
00128ba8  b          #0x128b84
00128baa  movs       r0, r0
00128bac  rev        r0, r0
00128bae  movs       r2, r2
00128bb0  push       {r4, r5, r6, lr}
00128bb2  ldr        r4, [r0, #8]
00128bb4  ldr        r0, [pc, #0x64]
00128bb6  ldrb       r0, [r0]
00128bb8  cmp        r0, #4
00128bba  bne        #0x128c18
00128bbc  ldr        r6, [pc, #0x60]
00128bbe  ldrh       r0, [r6]
00128bc0  cbz        r0, #0x128c18
00128bc2  ldr        r5, [pc, #0x60]
00128bc4  ldr        r2, [r4, #0x2c]
00128bc6  ldr        r3, [r5]
00128bc8  subs       r2, r3, r2
00128bca  adds       r2, r2, #2
00128bcc  udiv       r3, r2, r0
00128bd0  mls        r0, r0, r3, r2
00128bd4  cbnz       r0, #0x128c18
00128bd6  movs       r3, #0x12
00128bd8  mov.w      r2, #0x200
00128bdc  ldr        r0, [pc, #0x48]
00128bde  bl         #0x1281e0
00128be2  ldr        r0, [r4, #0x2c]
00128be4  ldr        r2, [r5]
00128be6  ldrh       r1, [r6]
00128be8  subs       r0, r2, r0
00128bea  adds       r0, r0, #2
00128bec  udiv       r0, r0, r1
00128bf0  ldr        r3, [pc, #0x38]
00128bf2  uxth       r0, r0
00128bf4  strh       r0, [r3]
00128bf6  ldr        r3, [pc, #0x30]
00128bf8  add.w      r3, r3, r0, lsr #3
00128bfc  and        r0, r0, #7
00128c00  ldrb       r3, [r3]
00128c02  lsls       r3, r0
00128c04  lsls       r0, r3, #0x18
00128c06  bpl        #0x128c18
00128c08  adds       r0, r2, r1
00128c0a  subs       r0, r0, #1
00128c0c  str        r0, [r5]
00128c0e  ldr        r1, [pc, #0x20]
00128c10  movs       r0, #0
00128c12  str        r0, [r1]
00128c14  movs       r0, #1
00128c16  pop        {r4, r5, r6, pc}
00128c18  movs       r0, #0
00128c1a  pop        {r4, r5, r6, pc}
00128c1c  stm        r0!, {r1, r3}
00128c1e  movs       r2, r2
00128c20  .data      ; 26b8
00128c22  movs       r2, r2
00128c24  add        r2, sp, #0x190
00128c26  movs       r2, r2
00128c28  stm        r0!, {r7}
00128c2a  movs       r2, r2
00128c2c  .data      ; 24b8
00128c2e  movs       r2, r2
00128c30  stm        r0!, {r2}
00128c32  movs       r2, r2
00128c34  push.w     {r4, r5, r6, r7, r8, lr}
00128c38  mov        r5, r0
00128c3a  movs       r3, #0x2d
00128c3c  movs       r2, #0
00128c3e  mov        r1, r2
00128c40  mov        r0, r2
00128c42  bl         #0x1281e0
00128c46  mov        r7, r0
00128c48  bl         #0x128aa8
00128c4c  mov        r4, r0
00128c4e  cbz        r4, #0x128c74
00128c50  cmp        r5, #2
00128c52  bne        #0x128c74
00128c54  movs       r6, #0
00128c56  b          #0x128c6e
00128c58  add.w      r0, r6, r6, lsl #2
00128c5c  ldr        r1, [pc, #0x50]
00128c5e  ldrb.w     r0, [r1, r0, lsl #3]
00128c62  cmp        r0, #2
00128c64  bne        #0x128c6a
00128c66  movs       r4, #0
00128c68  b          #0x128c72
00128c6a  adds       r0, r6, #1
00128c6c  uxtb       r6, r0
00128c6e  cmp        r6, #4
00128c70  blt        #0x128c58
00128c72  nop        
00128c74  cbz        r4, #0x128c8e
00128c76  movs       r0, #0
00128c78  str        r0, [r4, #0x24]
00128c7a  cmp        r5, #1
00128c7c  beq        #0x128c82
00128c7e  cmp        r5, #3
00128c80  bne        #0x128c8e
00128c82  bl         #0x123800
00128c86  str        r0, [r4, #0x24]
00128c88  ldr        r0, [r4, #0x24]
00128c8a  cbnz       r0, #0x128c8e
00128c8c  movs       r4, #0
00128c8e  cbz        r4, #0x128c9c
00128c90  movs       r3, #1
00128c92  movs       r2, #0x23
00128c94  movs       r1, #0
00128c96  adds       r0, r4, #1
00128c98  bl         #0x1281f6
00128c9c  movs       r3, #0x2e
00128c9e  movs       r2, #0
00128ca0  mov        r1, r2
00128ca2  mov        r0, r7
00128ca4  bl         #0x1281e0
00128ca8  mov        r0, r4
00128caa  pop.w      {r4, r5, r6, r7, r8, pc}
00128cae  movs       r0, r0
00128cb0  .data      ; 50b8
00128cb2  movs       r2, r2
00128cb4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00128cb8  sub        sp, #0xc
00128cba  mov        r7, r1
00128cbc  mov        r4, r3
00128cbe  movs       r0, #0
00128cc0  str        r0, [sp, #4]
00128cc2  ldr        r0, [sp, #0xc]
00128cc4  ldr        r6, [r0, #8]
00128cc6  movs       r0, #0
00128cc8  strb       r0, [r6, #1]
00128cca  ldr        r0, [sp, #0x14]
00128ccc  cbz        r0, #0x128cd8
00128cce  cmp        r0, #1
00128cd0  beq        #0x128cec
00128cd2  cmp        r0, #2
00128cd4  bne        #0x128d40
00128cd6  b          #0x128d22
00128cd8  cmp        r7, #0
00128cda  bge        #0x128ce8
00128cdc  movs       r0, #0x19
00128cde  strb       r0, [r6, #1]
00128ce0  movs       r0, #0
00128ce2  add        sp, #0x1c
00128ce4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00128ce8  mov        r8, r7
00128cea  b          #0x128d48
00128cec  cmp        r7, #0
00128cee  ble        #0x128d08
00128cf0  ldr        r0, [r4, #0x1c]
00128cf2  add        r0, r7
00128cf4  adds       r0, r0, #1
00128cf6  cbnz       r0, #0x128d00
00128cf8  movs       r0, #0x19
00128cfa  strb       r0, [r6, #1]
00128cfc  movs       r0, #0
00128cfe  b          #0x128ce2
00128d00  ldr        r0, [r4, #0x1c]
00128d02  add.w      r8, r0, r7
00128d06  b          #0x128d20
00128d08  rsbs       r1, r7, #0
00128d0a  ldr        r0, [r4, #0x1c]
00128d0c  cmp        r0, r1
00128d0e  bhs        #0x128d18
00128d10  movs       r0, #0x19
00128d12  strb       r0, [r6, #1]
00128d14  movs       r0, #0
00128d16  b          #0x128ce2
00128d18  rsbs       r1, r7, #0
00128d1a  ldr        r0, [r4, #0x1c]
00128d1c  sub.w      r8, r0, r1
00128d20  b          #0x128d48
00128d22  cmp        r7, #0
00128d24  bgt        #0x128d2e
00128d26  rsbs       r1, r7, #0
00128d28  ldr        r0, [r4, #8]
00128d2a  cmp        r0, r1
00128d2c  bhs        #0x128d36
00128d2e  movs       r0, #0x19
00128d30  strb       r0, [r6, #1]
00128d32  movs       r0, #0
00128d34  b          #0x128ce2
00128d36  rsbs       r1, r7, #0
00128d38  ldr        r0, [r4, #8]
00128d3a  sub.w      r8, r0, r1
00128d3e  b          #0x128d48
00128d40  movs       r0, #0x19
00128d42  strb       r0, [r6, #1]
00128d44  movs       r0, #0
00128d46  b          #0x128ce2
00128d48  nop        
00128d4a  ldr        r0, [r4, #8]
00128d4c  cmp        r0, r8
00128d4e  bhs        #0x128d58
00128d50  movs       r0, #6
00128d52  strb       r0, [r6, #1]
00128d54  movs       r0, #0
00128d56  b          #0x128ce2
00128d58  ldrh       r0, [r6, #0x10]
00128d5a  lsls       r0, r0, #9
00128d5c  udiv       sb, r8, r0
00128d60  ldr        r0, [r4, #4]
00128d62  str        r0, [r4, #0x14]
00128d64  ldr        r0, [r4, #0x24]
00128d66  cmp        r0, #0
00128d68  beq        #0x128e2e
00128d6a  ldrb       r0, [r4]
00128d6c  cmp        r0, #1
00128d6e  bne        #0x128dfa
00128d70  cmp.w      sb, #0
00128d74  beq        #0x128dfa
00128d76  ldr        r5, [r4, #0x24]
00128d78  strb       r0, [r5, #0xd]
00128d7a  b          #0x128de8
00128d7c  ldrb       r1, [r5, #0xd]
00128d7e  ldr        r0, [r5]
00128d80  ldr.w      r0, [r0, r1, lsl #2]
00128d84  and        r0, r0, #0x80000000
00128d88  cbz        r0, #0x128dc8
00128d8a  ldrb       r1, [r5, #0xd]
00128d8c  ldr        r0, [r5]
00128d8e  ldr.w      r0, [r0, r1, lsl #2]
00128d92  bic        sl, r0, #0x80000000
00128d96  cmp        sb, sl
00128d98  bls        #0x128db4
00128d9a  sub.w      sb, sb, sl
00128d9e  ldrb       r0, [r5, #0xd]
00128da0  subs       r0, r0, #1
00128da2  ldr        r1, [r5]
00128da4  ldr.w      r0, [r1, r0, lsl #2]
00128da8  add        r0, sl
00128daa  str        r0, [r4, #0x14]
00128dac  ldrb       r0, [r5, #0xd]
00128dae  adds       r0, r0, #1
00128db0  strb       r0, [r5, #0xd]
00128db2  b          #0x128de8
00128db4  ldrb       r0, [r5, #0xd]
00128db6  subs       r0, r0, #1
00128db8  ldr        r1, [r5]
00128dba  ldr.w      r0, [r1, r0, lsl #2]
00128dbe  add        r0, sb
00128dc0  str        r0, [r4, #0x14]
00128dc2  movs       r0, #1
00128dc4  str        r0, [sp, #4]
00128dc6  b          #0x128df8
00128dc8  sub.w      sb, sb, #1
00128dcc  ldrb       r1, [r5, #0xd]
00128dce  ldr        r0, [r5]
00128dd0  ldr.w      r0, [r0, r1, lsl #2]
00128dd4  str        r0, [r4, #0x14]
00128dd6  cmp.w      sb, #0
00128dda  bne        #0x128de2
00128ddc  movs       r0, #1
00128dde  str        r0, [sp, #4]
00128de0  b          #0x128df8
00128de2  ldrb       r0, [r5, #0xd]
00128de4  adds       r0, r0, #1
00128de6  strb       r0, [r5, #0xd]
00128de8  ldrb       r1, [r5, #0xd]
00128dea  ldr        r0, [r5]
00128dec  ldr.w      r0, [r0, r1, lsl #2]
00128df0  cbz        r0, #0x128df8
00128df2  ldrb       r0, [r5, #0xd]
00128df4  cmp        r0, #0x80
00128df6  blt        #0x128d7c
00128df8  nop        
00128dfa  ldrb       r0, [r4]
00128dfc  and        r0, r0, #0x7f
00128e00  cmp        r0, #2
00128e02  bne        #0x128e2e
00128e04  ldr.w      fp, [r4, #0x24]
00128e08  mov        r1, r4
00128e0a  ldr        r0, [sp, #0xc]
00128e0c  bl         #0x128fd0
00128e10  ldr.w      r0, [fp]
00128e14  cbnz       r0, #0x128e28
00128e16  ldrh       r0, [r6, #0x10]
00128e18  add.w      r0, r8, r0, lsl #9
00128e1c  subs       r0, r0, #1
00128e1e  ldrh       r1, [r6, #0x10]
00128e20  lsls       r1, r1, #9
00128e22  udiv       sb, r0, r1
00128e26  b          #0x128e2e
00128e28  movs       r0, #1
00128e2a  str.w      r0, [fp, #4]
00128e2e  ldr        r0, [sp, #4]
00128e30  cmp        r0, #0
00128e32  ble        #0x128e4e
00128e34  movs       r0, #0xff
00128e36  strb       r0, [r5, #0xd]
00128e38  ldrh       r0, [r6, #0x10]
00128e3a  lsls       r0, r0, #9
00128e3c  udiv       r1, r8, r0
00128e40  mls        r0, r0, r1, r8
00128e44  str        r0, [r4, #0x18]
00128e46  str.w      r8, [r4, #0x1c]
00128e4a  movs       r0, #1
00128e4c  b          #0x128ce2
00128e4e  ldr        r0, [r4, #0x14]
00128e50  str        r0, [sp, #8]
00128e52  b          #0x128e76
00128e54  mov        r1, r4
00128e56  ldr        r0, [sp, #0xc]
00128e58  bl         #0x127184
00128e5c  str        r0, [sp, #8]
00128e5e  ldr        r0, [sp, #8]
00128e60  cbz        r0, #0x128e6c
00128e62  ldr        r0, [sp, #8]
00128e64  str        r0, [r4, #0x14]
00128e66  sub.w      sb, sb, #1
00128e6a  b          #0x128e76
00128e6c  ldrb       r0, [r6, #1]
00128e6e  cbnz       r0, #0x128e72
00128e70  b          #0x128e7c
00128e72  movs       r0, #0
00128e74  b          #0x128ce2
00128e76  cmp.w      sb, #0
00128e7a  bne        #0x128e54
00128e7c  nop        
00128e7e  ldrb       r0, [r4]
00128e80  cmp        r0, #1
00128e82  bne        #0x128e8e
00128e84  ldr        r0, [r4, #0x24]
00128e86  cbz        r0, #0x128e8e
00128e88  ldr        r5, [r4, #0x24]
00128e8a  movs       r0, #0xff
00128e8c  strb       r0, [r5, #0xd]
00128e8e  ldrh       r0, [r6, #0x10]
00128e90  lsls       r0, r0, #9
00128e92  udiv       r1, r8, r0
00128e96  mls        r0, r0, r1, r8
00128e9a  str        r0, [r4, #0x18]
00128e9c  str.w      r8, [r4, #0x1c]
00128ea0  movs       r0, #1
00128ea2  b          #0x128ce2
00128ea4  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00128ea8  mov        sl, r0
00128eaa  mov        r8, r1
00128eac  ldrb.w     r0, [r8]
00128eb0  and        r0, r0, #0x7f
00128eb4  cmp        r0, #2
00128eb6  bne        #0x128eec
00128eb8  ldr.w      r7, [r8, #0x24]
00128ebc  ldrd       r1, r0, [r7]
00128ec0  cmp        r0, r1
00128ec2  bhs        #0x128ed8
00128ec4  mov        r0, sl
00128ec6  ldr.w      r1, [r8, #0x14]
00128eca  bl         #0x12756c
00128ece  mov        r5, r0
00128ed0  ldr        r0, [r7, #4]
00128ed2  adds       r0, r0, #1
00128ed4  str        r0, [r7, #4]
00128ed6  b          #0x128ee6
00128ed8  mov        r0, sl
00128eda  bl         #0x127ae8
00128ede  mov        r5, r0
00128ee0  ldr        r0, [r7, #4]
00128ee2  adds       r0, r0, #1
00128ee4  str        r0, [r7, #4]
00128ee6  mov        r0, r5
00128ee8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00128eec  ldr.w      r4, [r8, #0x24]
00128ef0  mov.w      sb, #0
00128ef4  cbz        r4, #0x128f1c
00128ef6  ldrb       r0, [r4, #0xd]
00128ef8  cmp        r0, #0xff
00128efa  beq        #0x128f1c
00128efc  ldrb       r1, [r4, #0xd]
00128efe  ldr        r0, [r4]
00128f00  ldr.w      r5, [r0, r1, lsl #2]
00128f04  cbnz       r5, #0x128f0c
00128f06  mov.w      sb, #1
00128f0a  b          #0x128f20
00128f0c  and        r0, r5, #0x80000000
00128f10  cbz        r0, #0x128f18
00128f12  mov.w      sb, #2
00128f16  b          #0x128f20
00128f18  mov        r0, r5
00128f1a  b          #0x128ee8
00128f1c  mov.w      sb, #0
00128f20  mov        r0, sl
00128f22  ldr.w      r1, [r8, #0x14]
00128f26  bl         #0x12756c
00128f2a  mov        r6, r0
00128f2c  cbnz       r6, #0x128f32
00128f2e  movs       r0, #0
00128f30  b          #0x128ee8
00128f32  cbz        r4, #0x128f3a
00128f34  ldr        r0, [r4, #8]
00128f36  adds       r0, r0, #1
00128f38  str        r0, [r4, #8]
00128f3a  cmp.w      sb, #0
00128f3e  bne        #0x128f44
00128f40  mov        r0, r6
00128f42  b          #0x128ee8
00128f44  cmp.w      sb, #1
00128f48  bne        #0x128f74
00128f4a  ldrb       r0, [r4, #0xd]
00128f4c  subs       r0, r0, #1
00128f4e  ldr        r1, [r4]
00128f50  ldr.w      r0, [r1, r0, lsl #2]
00128f54  adds       r0, r0, #1
00128f56  cmp        r0, r6
00128f58  bne        #0x128f66
00128f5a  ldr        r0, [pc, #0x70]
00128f5c  ldrb       r2, [r4, #0xd]
00128f5e  ldr        r1, [r4]
00128f60  str.w      r0, [r1, r2, lsl #2]
00128f64  b          #0x128f74
00128f66  ldrb       r1, [r4, #0xd]
00128f68  ldr        r0, [r4]
00128f6a  str.w      r6, [r0, r1, lsl #2]
00128f6e  ldrb       r0, [r4, #0xd]
00128f70  adds       r0, r0, #1
00128f72  strb       r0, [r4, #0xd]
00128f74  cmp.w      sb, #2
00128f78  bne        #0x128fa6
00128f7a  ldrb       r0, [r4, #0xd]
00128f7c  subs       r0, r0, #1
00128f7e  ldr        r1, [r4]
00128f80  ldr.w      r0, [r1, r0, lsl #2]
00128f84  adds       r0, r0, #1
00128f86  bic        r1, r5, #0x80000000
00128f8a  add        r0, r1
00128f8c  cmp        r0, r6
00128f8e  bne        #0x128fa0
00128f90  adds       r0, r5, #1
00128f92  ldrb       r2, [r4, #0xd]
00128f94  ldr        r1, [r4]
00128f96  str.w      r0, [r1, r2, lsl #2]
00128f9a  mov.w      sb, #0
00128f9e  b          #0x128fa6
00128fa0  ldrb       r0, [r4, #0xd]
00128fa2  adds       r0, r0, #1
00128fa4  strb       r0, [r4, #0xd]
00128fa6  ldrb       r0, [r4, #0xd]
00128fa8  cmp        r0, #0x80
00128faa  bne        #0x128fb2
00128fac  movs       r0, #0xff
00128fae  strb       r0, [r4, #0xd]
00128fb0  b          #0x128fc6
00128fb2  cmp.w      sb, #2
00128fb6  bne        #0x128fc6
00128fb8  ldrb       r1, [r4, #0xd]
00128fba  ldr        r0, [r4]
00128fbc  str.w      r6, [r0, r1, lsl #2]
00128fc0  ldrb       r0, [r4, #0xd]
00128fc2  adds       r0, r0, #1
00128fc4  strb       r0, [r4, #0xd]
00128fc6  mov        r0, r6
00128fc8  b          #0x128ee8
00128fca  movs       r0, r0
00128fcc  movs       r1, r0
00128fce  strh       r0, [r0]
00128fd0  bx         lr
00128fd2  movs       r0, r0
00128fd4  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00128fd8  sub        sp, #0x10
00128fda  mov        sl, r0
00128fdc  mov        r8, r2
00128fde  ldr.w      r0, [sl, #8]
00128fe2  str        r0, [sp]
00128fe4  cmp.w      r8, #0
00128fe8  bne        #0x128ff2
00128fea  movs       r0, #0
00128fec  add        sp, #0x1c
00128fee  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00128ff2  ldr.w      fp, [pc, #0x170]
00128ff6  and        r0, r8, #0x80000000
00128ffa  cbz        r0, #0x128ffe
00128ffc  mov        fp, r8
00128ffe  add        r1, sp, #4
00129000  ldr        r0, [sp]
00129002  bl         #0x1285ec
00129006  mov        r0, sl
00129008  bl         #0x1280d0
0012900c  mov        r6, r0
0012900e  cbnz       r6, #0x129014
00129010  movs       r0, #0
00129012  b          #0x128fec
00129014  ldrb.w     r1, [sl, #1]
00129018  mov        r0, r6
0012901a  bl         #0x127348
0012901e  mov        sb, r0
00129020  ldrb.w     r0, [sl, #1]
00129024  cmp        r0, #2
00129026  bne        #0x12905a
00129028  ldrb       r5, [r6, #1]
0012902a  mov        r2, r5
0012902c  mov        r0, sl
0012902e  ldr        r1, [sp, #0x14]
00129030  bl         #0x129174
00129034  mov        r4, r0
00129036  and        r0, sb, #0x10
0012903a  cmp        r0, #0x10
0012903c  bne        #0x129042
0012903e  cbz        r4, #0x129042
00129040  ldr        r4, [pc, #0x124]
00129042  and        r0, r8, #0x80000000
00129046  cbz        r0, #0x12909e
00129048  cbz        r4, #0x12909e
0012904a  ldr.w      r0, [fp]
0012904e  bic        r0, r0, #0xff000000
00129052  cmp        r0, r4
00129054  beq        #0x12909e
00129056  movs       r4, #0
00129058  b          #0x12909e
0012905a  ldr        r4, [r6, #8]
0012905c  ldr        r0, [pc, #0x10c]
0012905e  ldrb       r0, [r0]
00129060  and        r0, r0, #1
00129064  cbnz       r0, #0x12909e
00129066  ldrb       r0, [r6]
00129068  cmp        r0, #0x2e
0012906a  bne        #0x129078
0012906c  add        r1, sp, #4
0012906e  ldr        r0, [sp]
00129070  bl         #0x127f60
00129074  movs       r0, #0
00129076  b          #0x128fec
00129078  ldr        r0, [sp, #0xc]
0012907a  cbz        r0, #0x12909e
0012907c  movs       r1, #0x70
0012907e  mov        r0, sl
00129080  bl         #0x127f7e
00129084  mov        r6, r0
00129086  cbz        r6, #0x129092
00129088  ldrb       r0, [r6, #1]
0012908a  cmp        r0, #0x2e
0012908c  bne        #0x12909e
0012908e  ldrb       r0, [r6, #2]
00129090  cbnz       r0, #0x12909e
00129092  add        r1, sp, #4
00129094  ldr        r0, [sp]
00129096  bl         #0x127f60
0012909a  movs       r0, #0
0012909c  b          #0x128fec
0012909e  add        r1, sp, #4
001290a0  ldr        r0, [sp]
001290a2  bl         #0x127f60
001290a6  cbnz       r4, #0x1290ac
001290a8  movs       r0, #0
001290aa  b          #0x128fec
001290ac  bic        r4, r4, #0xff000000
001290b0  and        r0, r8, #0x80000000
001290b4  cbz        r0, #0x1290da
001290b6  movs       r5, #0
001290b8  b          #0x1290d2
001290ba  ldrb.w     r1, [fp, r5]
001290be  lsls       r0, r5, #3
001290c0  lsr.w      r0, r4, r0
001290c4  uxtb       r0, r0
001290c6  cmp        r1, r0
001290c8  beq        #0x1290ce
001290ca  movs       r0, #0
001290cc  b          #0x128fec
001290ce  adds       r0, r5, #1
001290d0  uxtb       r5, r0
001290d2  cmp        r5, #4
001290d4  blt        #0x1290ba
001290d6  mov        r0, r4
001290d8  b          #0x128fec
001290da  movs       r5, #1
001290dc  b          #0x12915c
001290de  lsl.w      r0, r8, r5
001290e2  and        r0, r0, #0x80000000
001290e6  cbz        r0, #0x12914e
001290e8  subs       r0, r5, #1
001290ea  ldr.w      r0, [fp, r0, lsl #2]
001290ee  bic        r7, r0, #0xff000000
001290f2  cbnz       r7, #0x1290f8
001290f4  movs       r0, #0
001290f6  b          #0x128fec
001290f8  movw       r0, #0x2a2a
001290fc  cmp        r7, r0
001290fe  bne        #0x129104
00129100  mov        r0, r4
00129102  b          #0x128fec
00129104  movw       r0, #0x642a
00129108  cmp        r7, r0
0012910a  bne        #0x129118
0012910c  and        r0, sb, #0x10
00129110  cmp        r0, #0x10
00129112  bne        #0x129118
00129114  mov        r0, r7
00129116  b          #0x128fec
00129118  movw       r0, #0x662a
0012911c  cmp        r7, r0
0012911e  bne        #0x129134
00129120  and        r0, sb, #0x10
00129124  cmp        r0, #0x10
00129126  beq        #0x129134
00129128  and        r0, sb, #8
0012912c  cmp        r0, #8
0012912e  beq        #0x129134
00129130  mov        r0, r4
00129132  b          #0x128fec
00129134  movw       r0, #0x4141
00129138  cmp        r7, r0
0012913a  bne        #0x129150
0012913c  ldr        r0, [pc, #0x30]
0012913e  cmp        r4, r0
00129140  beq        #0x129148
00129142  mov        r0, r7
00129144  cmp        r4, r0
00129146  bne        #0x129150
00129148  orr        r0, r4, #0x200000
0012914c  b          #0x128fec
0012914e  b          #0x129158
00129150  cmp        r7, r4
00129152  bne        #0x129158
00129154  mov        r0, r4
00129156  b          #0x128fec
00129158  adds       r0, r5, #1
0012915a  uxtb       r5, r0
0012915c  cmp        r5, #0x20
0012915e  blt        #0x1290de
00129160  movs       r0, #0
00129162  b          #0x128fec
00129164  add        r1, sp, #0x3a0
00129166  movs       r2, r2
00129168  movs       r0, #0x20
0012916a  movs       r0, r4
0012916c  stm        r0!, {r0, r1, r3}
0012916e  movs       r2, r2
00129170  adcs       r1, r0
00129172  movs       r0, r4
00129174  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129178  sub        sp, #0x48
0012917a  mov        sb, r1
0012917c  mov        r7, r2
0012917e  movs       r3, #1
00129180  movs       r2, #0x24
00129182  movs       r1, #0
00129184  add        r0, sp, #0xc
00129186  bl         #0x1281f6
0012918a  movs       r0, #0
0012918c  str        r0, [sp, #4]
0012918e  mov        fp, r0
00129190  movs       r3, #1
00129192  movs       r2, #4
00129194  movs       r1, #0
00129196  add        r0, sp, #8
00129198  bl         #0x1281f6
0012919c  ldr        r0, [sp, #0x48]
0012919e  ldr        r0, [r0, #8]
001291a0  str        r0, [sp, #0x44]
001291a2  add        r1, sp, #0x38
001291a4  ldr        r0, [sp, #0x44]
001291a6  bl         #0x1285ec
001291aa  movs       r1, #0
001291ac  ldr        r0, [sp, #0x44]
001291ae  strb.w     r1, [r0, #0x84]
001291b2  cbnz       r7, #0x1291bc
001291b4  movs       r0, #0
001291b6  add        sp, #0x54
001291b8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001291bc  movs       r4, #0
001291be  b          #0x129292
001291c0  movs       r1, #0x6e
001291c2  ldr        r0, [sp, #0x48]
001291c4  bl         #0x127f7e
001291c8  mov        r5, r0
001291ca  cbz        r5, #0x1291e6
001291cc  ldrb       r0, [r5]
001291ce  cmp        r0, #0xc0
001291d0  blt        #0x1291e6
001291d2  cmp        r4, #1
001291d4  bne        #0x1291f2
001291d6  ldr        r0, [pc, #0x17c]
001291d8  ldrb       r0, [r0]
001291da  and        r0, r0, #1
001291de  cbnz       r0, #0x1291f2
001291e0  ldrh       r0, [r5, #2]
001291e2  cmp        r0, #0x2e
001291e4  bne        #0x1291f2
001291e6  add        r1, sp, #0x38
001291e8  ldr        r0, [sp, #0x44]
001291ea  bl         #0x127f60
001291ee  movs       r0, #0
001291f0  b          #0x1291b6
001291f2  cmp.w      sb, #0
001291f6  beq        #0x129276
001291f8  ldrb       r0, [r5]
001291fa  cmp        r0, #0xc1
001291fc  bne        #0x129276
001291fe  ldr        r0, [sp, #4]
00129200  cbnz       r0, #0x129262
00129202  movs       r6, #0
00129204  b          #0x129270
00129206  add.w      r0, fp, #1
0012920a  ldrh.w     sl, [sb, r0, lsl #1]
0012920e  adds       r0, r6, #1
00129210  ldrh.w     r8, [r5, r0, lsl #1]
00129214  cmp.w      sl, #0x61
00129218  blt        #0x129228
0012921a  cmp.w      sl, #0x7a
0012921e  bgt        #0x129228
00129220  sub.w      r0, sl, #0x20
00129224  uxth.w     sl, r0
00129228  cmp.w      r8, #0x61
0012922c  blt        #0x12923c
0012922e  cmp.w      r8, #0x7a
00129232  bgt        #0x12923c
00129234  sub.w      r0, r8, #0x20
00129238  uxth.w     r8, r0
0012923c  cmp        sl, r8
0012923e  beq        #0x129252
00129240  cmp.w      r8, #0x2e
00129244  beq        #0x129252
00129246  add        r1, sp, #0x38
00129248  ldr        r0, [sp, #0x44]
0012924a  bl         #0x127f60
0012924e  movs       r0, #0
00129250  b          #0x1291b6
00129252  add.w      r0, fp, #1
00129256  ldrh.w     r0, [sb, r0, lsl #1]
0012925a  cbnz       r0, #0x129264
0012925c  movs       r0, #1
0012925e  str        r0, [sp, #4]
00129260  b          #0x129274
00129262  b          #0x129276
00129264  adds       r0, r6, #1
00129266  uxtb       r6, r0
00129268  add.w      r0, fp, #1
0012926c  uxth.w     fp, r0
00129270  cmp        r6, #0xf
00129272  blt        #0x129206
00129274  nop        
00129276  subs       r0, r7, #2
00129278  cmp        r0, r4
0012927a  bne        #0x12928e
0012927c  cmp        r7, #2
0012927e  ble        #0x12928e
00129280  movs       r3, #0
00129282  movs       r2, #8
00129284  add.w      r1, r5, #0x18
00129288  add        r0, sp, #0xc
0012928a  bl         #0x1281f6
0012928e  adds       r0, r4, #1
00129290  sxth       r4, r0
00129292  cmp        r4, r7
00129294  blt        #0x1291c0
00129296  ldrb       r0, [r5]
00129298  cmp        r0, #0xc1
0012929a  beq        #0x1292a8
0012929c  add        r1, sp, #0x38
0012929e  ldr        r0, [sp, #0x44]
001292a0  bl         #0x127f60
001292a4  movs       r0, #0
001292a6  b          #0x1291b6
001292a8  movs       r3, #0
001292aa  movs       r2, #0x1e
001292ac  adds       r1, r5, #2
001292ae  add        r0, sp, #0x14
001292b0  bl         #0x1281f6
001292b4  movs       r0, #0
001292b6  str        r0, [sp, #0x34]
001292b8  movs       r4, #0x12
001292ba  b          #0x1292dc
001292bc  add        r0, sp, #0xc
001292be  ldrh.w     r0, [r0, r4, lsl #1]
001292c2  cbz        r0, #0x1292cc
001292c4  ldr        r0, [sp, #0x34]
001292c6  adds       r0, r0, #1
001292c8  uxtb       r0, r0
001292ca  str        r0, [sp, #0x34]
001292cc  add        r0, sp, #0xc
001292ce  ldrh.w     r0, [r0, r4, lsl #1]
001292d2  cmp        r0, #0x2e
001292d4  bne        #0x1292d8
001292d6  b          #0x1292e0
001292d8  subs       r0, r4, #1
001292da  sxth       r4, r0
001292dc  cmp        r4, #0
001292de  bge        #0x1292bc
001292e0  nop        
001292e2  cmp        r4, #0
001292e4  blt        #0x129326
001292e6  ldr        r0, [sp, #0x34]
001292e8  cmp        r0, #5
001292ea  bgt        #0x129326
001292ec  movs       r6, #0
001292ee  b          #0x12931c
001292f0  adds       r0, r4, #1
001292f2  add        r1, sp, #0xc
001292f4  ldrb.w     r0, [r1, r0, lsl #1]
001292f8  add        r1, sp, #8
001292fa  strb       r0, [r1, r6]
001292fc  add        r0, sp, #8
001292fe  ldrb       r0, [r0, r6]
00129300  cmp        r0, #0x61
00129302  blt        #0x129314
00129304  add        r0, sp, #8
00129306  ldrb       r0, [r0, r6]
00129308  cmp        r0, #0x7a
0012930a  bgt        #0x129314
0012930c  add        r0, sp, #8
0012930e  ldrb       r0, [r0, r6]
00129310  subs       r0, #0x20
00129312  strb       r0, [r1, r6]
00129314  adds       r0, r6, #1
00129316  uxtb       r6, r0
00129318  adds       r0, r4, #1
0012931a  sxth       r4, r0
0012931c  cmp        r6, #3
0012931e  bge        #0x129334
00129320  cmp        r4, #0x12
00129322  blt        #0x1292f0
00129324  b          #0x129334
00129326  movs       r0, #0x20
00129328  strb.w     r0, [sp, #8]
0012932c  strb.w     r0, [sp, #9]
00129330  strb.w     r0, [sp, #0xa]
00129334  ldrb.w     r0, [sp, #0xa]
00129338  cbnz       r0, #0x129346
0012933a  movs       r0, #0x20
0012933c  strb.w     r0, [sp, #0xa]
00129340  movs       r0, #0
00129342  strb.w     r0, [sp, #0xb]
00129346  add        r1, sp, #0x38
00129348  ldr        r0, [sp, #0x44]
0012934a  bl         #0x127f60
0012934e  ldr        r0, [sp, #8]
00129350  b          #0x1291b6
00129352  movs       r0, r0
00129354  stm        r0!, {r0, r1, r3}
00129356  movs       r2, r2
00129358  push       {r4, r5, lr}
0012935a  mov        r1, r0
0012935c  ldr        r0, [r1, #8]
0012935e  adds       r0, r0, #1
00129360  str        r0, [r1, #8]
00129362  ldr        r2, [r1, #8]
00129364  movs       r3, #0
00129366  b          #0x129394
00129368  ldr        r0, [r1]
0012936a  ldr.w      r4, [r0, r3, lsl #2]
0012936e  and        r0, r4, #0x80000000
00129372  cbz        r0, #0x129390
00129374  bic        r0, r4, #0x80000000
00129378  cmp        r0, r2
0012937a  bhs        #0x129384
0012937c  bic        r0, r4, #0x80000000
00129380  subs       r2, r2, r0
00129382  b          #0x129392
00129384  subs       r0, r3, #1
00129386  ldr        r5, [r1]
00129388  ldr.w      r0, [r5, r0, lsl #2]
0012938c  add        r0, r2
0012938e  pop        {r4, r5, pc}
00129390  subs       r2, r2, #1
00129392  adds       r3, r3, #1
00129394  cmp        r3, #0x80
00129396  blo        #0x129368
00129398  movs       r0, #0
0012939a  b          #0x12938e
0012939c  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001293a0  sub        sp, #0x10
001293a2  mov        sb, r0
001293a4  mov        r8, r2
001293a6  ldr.w      r0, [sb, #8]
001293aa  str        r0, [sp]
001293ac  cmp.w      r8, #0
001293b0  bne        #0x1293ba
001293b2  movs       r0, #0
001293b4  add        sp, #0x1c
001293b6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001293ba  ldr.w      fp, [pc, #0x11c]
001293be  and        r0, r8, #0x80000000
001293c2  cbz        r0, #0x1293c6
001293c4  mov        fp, r8
001293c6  add        r1, sp, #4
001293c8  ldr        r0, [sp]
001293ca  bl         #0x1285ec
001293ce  mov        r0, sb
001293d0  bl         #0x1280d0
001293d4  mov        r4, r0
001293d6  cbnz       r4, #0x1293dc
001293d8  movs       r0, #0
001293da  b          #0x1293b4
001293dc  ldrb.w     r1, [sb, #1]
001293e0  mov        r0, r4
001293e2  bl         #0x127348
001293e6  mov        sl, r0
001293e8  ldrb.w     r0, [sb, #1]
001293ec  cmp        r0, #2
001293ee  bne        #0x129400
001293f0  ldrb       r7, [r4, #1]
001293f2  mov        r2, r7
001293f4  mov        r0, sb
001293f6  ldr        r1, [sp, #0x14]
001293f8  bl         #0x129174
001293fc  mov        r5, r0
001293fe  b          #0x129444
00129400  ldr        r5, [r4, #8]
00129402  ldr        r0, [pc, #0xd8]
00129404  ldrb       r0, [r0]
00129406  and        r0, r0, #1
0012940a  cbnz       r0, #0x129444
0012940c  ldrb       r0, [r4]
0012940e  cmp        r0, #0x2e
00129410  bne        #0x12941e
00129412  add        r1, sp, #4
00129414  ldr        r0, [sp]
00129416  bl         #0x127f60
0012941a  movs       r0, #0
0012941c  b          #0x1293b4
0012941e  ldr        r0, [sp, #0xc]
00129420  cbz        r0, #0x129444
00129422  movs       r1, #0x70
00129424  mov        r0, sb
00129426  bl         #0x127f7e
0012942a  mov        r4, r0
0012942c  cbz        r4, #0x129438
0012942e  ldrb       r0, [r4, #1]
00129430  cmp        r0, #0x2e
00129432  bne        #0x129444
00129434  ldrb       r0, [r4, #2]
00129436  cbnz       r0, #0x129444
00129438  add        r1, sp, #4
0012943a  ldr        r0, [sp]
0012943c  bl         #0x127f60
00129440  movs       r0, #0
00129442  b          #0x1293b4
00129444  add        r1, sp, #4
00129446  ldr        r0, [sp]
00129448  bl         #0x127f60
0012944c  cbnz       r5, #0x129452
0012944e  movs       r0, #0
00129450  b          #0x1293b4
00129452  bic        r5, r5, #0xff000000
00129456  movs       r7, #0
00129458  b          #0x1294d0
0012945a  lsl.w      r0, r8, r7
0012945e  and        r0, r0, #0x80000000
00129462  cbz        r0, #0x1294c2
00129464  subs       r0, r7, #1
00129466  ldr.w      r0, [fp, r0, lsl #2]
0012946a  bic        r6, r0, #0xff000000
0012946e  cbnz       r6, #0x129474
00129470  movs       r0, #0
00129472  b          #0x1293b4
00129474  movw       r0, #0x2a2a
00129478  cmp        r6, r0
0012947a  bne        #0x129480
0012947c  mov        r0, r5
0012947e  b          #0x1293b4
00129480  movw       r0, #0x642a
00129484  cmp        r6, r0
00129486  bne        #0x129494
00129488  and        r0, sl, #0x10
0012948c  cmp        r0, #0x10
0012948e  bne        #0x129494
00129490  mov        r0, r6
00129492  b          #0x1293b4
00129494  movw       r0, #0x662a
00129498  cmp        r6, r0
0012949a  bne        #0x1294a8
0012949c  and        r0, sl, #0x20
001294a0  cmp        r0, #0x20
001294a2  bne        #0x1294a8
001294a4  mov        r0, r5
001294a6  b          #0x1293b4
001294a8  movw       r0, #0x4141
001294ac  cmp        r6, r0
001294ae  bne        #0x1294c4
001294b0  ldr        r0, [pc, #0x2c]
001294b2  cmp        r5, r0
001294b4  beq        #0x1294bc
001294b6  mov        r0, r6
001294b8  cmp        r5, r0
001294ba  bne        #0x1294c4
001294bc  orr        r0, r5, #0x200000
001294c0  b          #0x1293b4
001294c2  b          #0x1294cc
001294c4  cmp        r6, r5
001294c6  bne        #0x1294cc
001294c8  mov        r0, r5
001294ca  b          #0x1293b4
001294cc  adds       r0, r7, #1
001294ce  uxtb       r7, r0
001294d0  cmp        r7, #0x20
001294d2  blt        #0x12945a
001294d4  movs       r0, #0
001294d6  b          #0x1293b4
001294d8  add        r1, sp, #0x3a0
001294da  movs       r2, r2
001294dc  stm        r0!, {r0, r1, r3}
001294de  movs       r2, r2
001294e0  adcs       r1, r0
001294e2  movs       r0, r4
001294e4  push       {r4, r5, r6, r7, lr}
001294e6  mov        r3, r0
001294e8  mov        r5, r1
001294ea  movs       r1, #0
001294ec  movs       r2, #0
001294ee  b          #0x129530
001294f0  ldr        r0, [pc, #0x60]
001294f2  lsls       r0, r2
001294f4  and        r0, r0, #0x80000000
001294f8  cbz        r0, #0x12952c
001294fa  adds       r0, r2, #1
001294fc  ldr        r7, [pc, #0x54]
001294fe  lsls       r7, r0
00129500  and        r0, r7, #0x80000000
00129504  cbz        r0, #0x12952c
00129506  ldrh       r0, [r5, r1]
00129508  sxth       r4, r0
0012950a  cbnz       r4, #0x12950e
0012950c  b          #0x129534
0012950e  adds       r0, r2, #1
00129510  ldrb       r6, [r3, r0]
00129512  ldrb       r0, [r3, r2]
00129514  add.w      r0, r0, r6, lsl #8
00129518  sxth       r6, r0
0012951a  cmp        r4, r6
0012951c  bne        #0x129524
0012951e  adds       r0, r1, #2
00129520  uxtb       r1, r0
00129522  b          #0x129528
00129524  movs       r0, #0
00129526  pop        {r4, r5, r6, r7, pc}
00129528  adds       r0, r2, #1
0012952a  uxtb       r2, r0
0012952c  adds       r0, r2, #1
0012952e  uxtb       r2, r0
00129530  cmp        r2, #0x20
00129532  blt        #0x1294f0
00129534  nop        
00129536  mov        r7, r1
00129538  add.w      r0, r1, r7, lsr #31
0012953c  asrs       r0, r0, #1
0012953e  sub.w      r0, r1, r0, lsl #1
00129542  cbnz       r0, #0x12954e
00129544  mov        ip, r1
00129546  add.w      r0, ip, ip, lsr #31
0012954a  asrs       r0, r0, #1
0012954c  b          #0x129550
0012954e  movs       r0, #0
00129550  uxtb       r0, r0
00129552  b          #0x129526
00129554  .data      ; cfff
00129556  ldrb       r3, [r4, #0x1f]
00129558  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012955c  mov        r8, r0
0012955e  mov        r7, r1
00129560  ldr.w      sl, [r8, #8]
00129564  mov        r1, sp
00129566  mov        r0, sl
00129568  bl         #0x1285ec
0012956c  mov.w      sb, #0
00129570  movs       r4, #0
00129572  movs       r3, #0x2d
00129574  movs       r2, #0
00129576  mov        r1, r2
00129578  mov        r0, r2
0012957a  bl         #0x1281e0
0012957e  mov        fp, r0
00129580  b          #0x1295d8
00129582  movs       r1, #0x70
00129584  mov        r0, r8
00129586  bl         #0x127f7e
0012958a  mov        r6, r0
0012958c  cbz        r6, #0x12959a
0012958e  ldrb       r0, [r6, #0xb]
00129590  cmp        r0, #0xf
00129592  bne        #0x12959a
00129594  ldrb       r0, [r6]
00129596  cmp        r0, #0xe5
00129598  bne        #0x1295a8
0012959a  ldrh.w     r0, [r7, r4, lsl #1]
0012959e  cbnz       r0, #0x1295a4
001295a0  movs       r5, #1
001295a2  b          #0x1295a6
001295a4  movs       r5, #0
001295a6  b          #0x1295da
001295a8  add.w      r1, r7, r4, lsl #1
001295ac  mov        r0, r6
001295ae  bl         #0x1294e4
001295b2  mov        sb, r0
001295b4  cmp.w      sb, #0
001295b8  bne        #0x1295be
001295ba  movs       r5, #0
001295bc  b          #0x1295da
001295be  cmp.w      sb, #0xd
001295c2  bne        #0x1295d4
001295c4  add.w      r0, r4, #0xd
001295c8  uxth       r4, r0
001295ca  ldrh.w     r0, [r7, r4, lsl #1]
001295ce  cbnz       r0, #0x1295d8
001295d0  movs       r5, #1
001295d2  b          #0x1295da
001295d4  movs       r5, #1
001295d6  b          #0x1295da
001295d8  b          #0x129582
001295da  nop        
001295dc  mov        r1, sp
001295de  mov        r0, sl
001295e0  bl         #0x127f60
001295e4  movs       r3, #0x2e
001295e6  movs       r2, #0
001295e8  mov        r1, r2
001295ea  mov        r0, fp
001295ec  bl         #0x1281e0
001295f0  mov        r0, r5
001295f2  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001295f6  mov        r2, r0
001295f8  movs       r1, #0
001295fa  b          #0x12960c
001295fc  adds       r0, r1, #1
001295fe  ldrh.w     r0, [r2, r0, lsl #1]
00129602  cbnz       r0, #0x129608
00129604  mov        r0, r1
00129606  bx         lr
00129608  adds       r0, r1, #1
0012960a  uxth       r1, r0
0012960c  cmp        r1, #0xff
0012960e  ble        #0x1295fc
00129610  movs       r0, #0
00129612  b          #0x129606
00129614  mov        r3, r0
00129616  cmp        r2, #2
00129618  bne        #0x12963c
0012961a  ldrb       r0, [r3]
0012961c  cmp        r0, #0x85
0012961e  bne        #0x129638
00129620  ldr        r0, [pc, #0x64]
00129622  ldrb       r0, [r0]
00129624  and        r0, r0, #2
00129628  cbnz       r0, #0x129634
0012962a  ldrb       r0, [r3, #4]
0012962c  and        r0, r0, #2
00129630  cmp        r0, #2
00129632  beq        #0x129638
00129634  movs       r0, #1
00129636  bx         lr
00129638  movs       r0, #0
0012963a  b          #0x129636
0012963c  ldrb       r0, [r3]
0012963e  cbnz       r0, #0x129644
00129640  movs       r0, #0
00129642  b          #0x129636
00129644  ldrb       r0, [r3]
00129646  cmp        r0, #0xe5
00129648  beq        #0x129682
0012964a  ldrb       r0, [r3]
0012964c  cmp        r0, #0x2e
0012964e  beq        #0x129682
00129650  ldrb       r0, [r3, #0xb]
00129652  cmp        r0, #8
00129654  beq        #0x129682
00129656  cmp        r1, #1
00129658  beq        #0x129660
0012965a  ldrb       r0, [r3, #0xb]
0012965c  cmp        r0, #0xf
0012965e  beq        #0x12967e
00129660  ldr        r0, [pc, #0x24]
00129662  ldrb       r0, [r0]
00129664  and        r0, r0, #2
00129668  cbnz       r0, #0x12967a
0012966a  ldrb       r0, [r3, #0xb]
0012966c  cmp        r0, #0xf
0012966e  beq        #0x12967a
00129670  ldrb       r0, [r3, #0xb]
00129672  and        r0, r0, #2
00129676  cmp        r0, #2
00129678  beq        #0x12967e
0012967a  movs       r0, #1
0012967c  b          #0x129636
0012967e  movs       r0, #0
00129680  b          #0x129636
00129682  movs       r0, #0
00129684  b          #0x129636
00129686  movs       r0, r0
00129688  stm        r0!, {r0, r1, r3}
0012968a  movs       r2, r2
0012968c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00129690  mov        sl, r0
00129692  mov        r8, r1
00129694  ldrb.w     r0, [r8]
00129698  and        r0, r0, #0x7f
0012969c  cmp        r0, #2
0012969e  bne        #0x1296d4
001296a0  ldr.w      r7, [r8, #0x24]
001296a4  ldrd       r1, r0, [r7]
001296a8  cmp        r0, r1
001296aa  bhs        #0x1296c0
001296ac  mov        r0, sl
001296ae  ldr.w      r1, [r8, #0x14]
001296b2  bl         #0x12756c
001296b6  mov        r5, r0
001296b8  ldr        r0, [r7, #4]
001296ba  adds       r0, r0, #1
001296bc  str        r0, [r7, #4]
001296be  b          #0x1296ce
001296c0  mov        r0, sl
001296c2  bl         #0x127ae8
001296c6  mov        r5, r0
001296c8  ldr        r0, [r7, #4]
001296ca  adds       r0, r0, #1
001296cc  str        r0, [r7, #4]
001296ce  mov        r0, r5
001296d0  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001296d4  ldr.w      r4, [r8, #0x24]
001296d8  mov.w      sb, #0
001296dc  cbz        r4, #0x1296ee
001296de  ldrd       r1, r0, [r4, #4]
001296e2  cmp        r0, r1
001296e4  bhs        #0x1296ee
001296e6  mov        r0, r4
001296e8  bl         #0x129358
001296ec  b          #0x1296d0
001296ee  cbz        r4, #0x129716
001296f0  ldrb       r0, [r4, #0xd]
001296f2  cmp        r0, #0xff
001296f4  beq        #0x129716
001296f6  ldrb       r1, [r4, #0xd]
001296f8  ldr        r0, [r4]
001296fa  ldr.w      r5, [r0, r1, lsl #2]
001296fe  cbnz       r5, #0x129706
00129700  mov.w      sb, #1
00129704  b          #0x12971a
00129706  and        r0, r5, #0x80000000
0012970a  cbz        r0, #0x129712
0012970c  mov.w      sb, #2
00129710  b          #0x12971a
00129712  mov        r0, r5
00129714  b          #0x1296d0
00129716  mov.w      sb, #0
0012971a  mov        r0, sl
0012971c  ldr.w      r1, [r8, #0x14]
00129720  bl         #0x12756c
00129724  mov        r6, r0
00129726  cbnz       r6, #0x12972c
00129728  movs       r0, #0
0012972a  b          #0x1296d0
0012972c  cbz        r4, #0x129734
0012972e  ldr        r0, [r4, #8]
00129730  adds       r0, r0, #1
00129732  str        r0, [r4, #8]
00129734  cmp.w      sb, #0
00129738  bne        #0x12973e
0012973a  mov        r0, r6
0012973c  b          #0x1296d0
0012973e  cmp.w      sb, #1
00129742  bne        #0x12976e
00129744  ldrb       r0, [r4, #0xd]
00129746  subs       r0, r0, #1
00129748  ldr        r1, [r4]
0012974a  ldr.w      r0, [r1, r0, lsl #2]
0012974e  adds       r0, r0, #1
00129750  cmp        r0, r6
00129752  bne        #0x129760
00129754  ldr        r0, [pc, #0x6c]
00129756  ldrb       r2, [r4, #0xd]
00129758  ldr        r1, [r4]
0012975a  str.w      r0, [r1, r2, lsl #2]
0012975e  b          #0x12976e
00129760  ldrb       r1, [r4, #0xd]
00129762  ldr        r0, [r4]
00129764  str.w      r6, [r0, r1, lsl #2]
00129768  ldrb       r0, [r4, #0xd]
0012976a  adds       r0, r0, #1
0012976c  strb       r0, [r4, #0xd]
0012976e  cmp.w      sb, #2
00129772  bne        #0x1297a0
00129774  ldrb       r0, [r4, #0xd]
00129776  subs       r0, r0, #1
00129778  ldr        r1, [r4]
0012977a  ldr.w      r0, [r1, r0, lsl #2]
0012977e  adds       r0, r0, #1
00129780  bic        r1, r5, #0x80000000
00129784  add        r0, r1
00129786  cmp        r0, r6
00129788  bne        #0x12979a
0012978a  adds       r0, r5, #1
0012978c  ldrb       r2, [r4, #0xd]
0012978e  ldr        r1, [r4]
00129790  str.w      r0, [r1, r2, lsl #2]
00129794  mov.w      sb, #0
00129798  b          #0x1297a0
0012979a  ldrb       r0, [r4, #0xd]
0012979c  adds       r0, r0, #1
0012979e  strb       r0, [r4, #0xd]
001297a0  ldrb       r0, [r4, #0xd]
001297a2  cmp        r0, #0x80
001297a4  bne        #0x1297ac
001297a6  movs       r0, #0xff
001297a8  strb       r0, [r4, #0xd]
001297aa  b          #0x1297ba
001297ac  cmp.w      sb, #2
001297b0  bne        #0x1297ba
001297b2  ldrb       r1, [r4, #0xd]
001297b4  ldr        r0, [r4]
001297b6  str.w      r6, [r0, r1, lsl #2]
001297ba  ldr        r0, [r4, #4]
001297bc  adds       r0, r0, #1
001297be  str        r0, [r4, #4]
001297c0  mov        r0, r6
001297c2  b          #0x1296d0
001297c4  movs       r1, r0
001297c6  strh       r0, [r0]
001297c8  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001297cc  mov        r8, r0
001297ce  mov        sb, r1
001297d0  ldr.w      r4, [r8, #8]
001297d4  mov.w      sl, #0
001297d8  mov        r7, sb
001297da  movs       r0, #2
001297dc  str        r0, [sp, #4]
001297de  movs       r0, #0
001297e0  str        r0, [sp]
001297e2  strb.w     r0, [r4, #0x84]
001297e6  ldrb.w     r1, [r4, #0x78]
001297ea  add.w      r0, r4, #0x30
001297ee  add.w      r0, r0, r1, lsl #3
001297f2  ldr.w      fp, [r0, #4]
001297f6  b          #0x129898
001297f8  add.w      r0, r7, sl
001297fc  lsrs       r6, r0, #1
001297fe  movs       r3, #0x2d
00129800  movs       r2, #0
00129802  mov        r1, r2
00129804  mov        r0, r2
00129806  bl         #0x1281e0
0012980a  str        r0, [sp, #8]
0012980c  lsls       r0, r6, #9
0012980e  str.w      r0, [r4, #0x80]
00129812  ldr.w      r0, [r4, #0x80]
00129816  add.w      r1, r0, fp
0012981a  ldrb.w     r2, [r4, #0x78]
0012981e  add.w      r0, r4, #0x30
00129822  add.w      r0, r0, r2, lsl #3
00129826  str        r1, [r0, #4]
00129828  movs       r1, #0x70
0012982a  mov        r0, r8
0012982c  bl         #0x127f7e
00129830  mov        r5, r0
00129832  cbnz       r5, #0x129846
00129834  movs       r3, #0x2e
00129836  movs       r2, #0
00129838  mov        r1, r2
0012983a  ldr        r0, [sp, #8]
0012983c  bl         #0x1281e0
00129840  movs       r0, #0
00129842  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129846  ldr        r0, [r5]
00129848  cbnz       r0, #0x12986c
0012984a  movs       r0, #1
0012984c  str        r0, [sp]
0012984e  mov        r7, r6
00129850  ldrd       r1, r0, [sp]
00129854  cmp        r0, r1
00129856  bne        #0x129866
00129858  movs       r3, #0x2e
0012985a  movs       r2, #0
0012985c  mov        r1, r2
0012985e  ldr        r0, [sp, #8]
00129860  bl         #0x1281e0
00129864  b          #0x1298a0
00129866  movs       r0, #0
00129868  str        r0, [sp, #4]
0012986a  b          #0x12988c
0012986c  movs       r0, #0
0012986e  str        r0, [sp]
00129870  ldrd       r1, r0, [sp]
00129874  cmp        r0, r1
00129876  bne        #0x129886
00129878  movs       r3, #0x2e
0012987a  movs       r2, #0
0012987c  mov        r1, r2
0012987e  ldr        r0, [sp, #8]
00129880  bl         #0x1281e0
00129884  b          #0x1298a0
00129886  movs       r0, #1
00129888  str        r0, [sp, #4]
0012988a  mov        sl, r6
0012988c  movs       r3, #0x2e
0012988e  movs       r2, #0
00129890  mov        r1, r2
00129892  ldr        r0, [sp, #8]
00129894  bl         #0x1281e0
00129898  add.w      r0, sl, #1
0012989c  cmp        r0, r7
0012989e  blo        #0x1297f8
001298a0  nop        
001298a2  lsls       r0, r7, #9
001298a4  str.w      r0, [r4, #0x80]
001298a8  ldr.w      r0, [r4, #0x80]
001298ac  add.w      r1, r0, fp
001298b0  ldrb.w     r2, [r4, #0x78]
001298b4  add.w      r0, r4, #0x30
001298b8  add.w      r0, r0, r2, lsl #3
001298bc  str        r1, [r0, #4]
001298be  movs       r0, #1
001298c0  b          #0x129842
001298c2  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001298c6  mov        sb, r0
001298c8  ldr.w      r4, [sb, #8]
001298cc  ldr        r7, [r4, #0x7c]
001298ce  mov.w      sl, #0
001298d2  b          #0x1298f4
001298d4  mov        r1, r7
001298d6  mov        r0, sb
001298d8  bl         #0x12756c
001298dc  mov        r5, r0
001298de  cbz        r5, #0x1298e8
001298e0  add.w      sl, sl, #1
001298e4  mov        r7, r5
001298e6  b          #0x1298f4
001298e8  ldrb       r0, [r4, #1]
001298ea  cbnz       r0, #0x1298ee
001298ec  b          #0x1298f6
001298ee  movs       r0, #0
001298f0  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001298f4  b          #0x1298d4
001298f6  nop        
001298f8  cmp        r7, #1
001298fa  bne        #0x129904
001298fc  ldrh       r6, [r4, #0x20]
001298fe  mov.w      r8, #0
00129902  b          #0x129924
00129904  ldrh       r6, [r4, #0x10]
00129906  ldrb.w     r1, [r4, #0x78]
0012990a  add.w      r0, r4, #0x30
0012990e  add.w      r0, r0, r1, lsl #3
00129912  ldr        r5, [r0, #4]
00129914  lsls       r0, r6, #9
00129916  udiv       r5, r5, r0
0012991a  add.w      r0, r5, sl
0012991e  lsls       r1, r6, #9
00129920  mul        r8, r0, r1
00129924  str        r7, [r4, #0x7c]
00129926  ldrb.w     r1, [r4, #0x78]
0012992a  add.w      r0, r4, #0x30
0012992e  add.w      r0, r0, r1, lsl #3
00129932  str.w      r8, [r0, #4]
00129936  mov        r1, r6
00129938  mov        r0, sb
0012993a  bl         #0x123b5c
0012993e  cbnz       r0, #0x129944
00129940  movs       r0, #0
00129942  b          #0x1298f0
00129944  mov        r0, r7
00129946  b          #0x1298f0
00129948  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012994c  mov        r7, r0
0012994e  mov        r4, r1
00129950  mov        sb, r2
00129952  mov.w      r8, #0
00129956  cbz        r4, #0x12995e
00129958  ldrb       r0, [r7, #1]
0012995a  cmp        r0, #2
0012995c  bne        #0x12996c
0012995e  mov        r2, sb
00129960  mov        r1, r4
00129962  mov        r0, r7
00129964  bl         #0x128fd4
00129968  mov        r8, r0
0012996a  b          #0x1299d2
0012996c  ldrh       r0, [r4]
0012996e  movw       r1, #0xfeff
00129972  cmp        r0, r1
00129974  beq        #0x1299b0
00129976  mov        r0, r7
00129978  bl         #0x1280d0
0012997c  mov        r5, r0
0012997e  cbnz       r5, #0x129986
00129980  movs       r0, #0
00129982  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00129986  movs       r3, #2
00129988  movs       r2, #0xb
0012998a  mov        r1, r4
0012998c  mov        r0, r5
0012998e  bl         #0x1281f6
00129992  cbnz       r0, #0x1299d2
00129994  ldr        r0, [pc, #0x40]
00129996  ldrb       r0, [r0]
00129998  and        r0, r0, #1
0012999c  cbnz       r0, #0x1299a4
0012999e  ldrb       r0, [r5]
001299a0  cmp        r0, #0x2e
001299a2  beq        #0x1299aa
001299a4  ldr.w      r8, [r4, #8]
001299a8  b          #0x1299d2
001299aa  mov.w      r8, #0
001299ae  b          #0x1299d2
001299b0  mov        r2, sb
001299b2  mov        r1, r4
001299b4  mov        r0, r7
001299b6  bl         #0x128fd4
001299ba  mov        r8, r0
001299bc  cmp.w      r8, #0
001299c0  beq        #0x1299d2
001299c2  adds       r1, r4, #2
001299c4  mov        r0, r7
001299c6  bl         #0x129558
001299ca  mov        r6, r0
001299cc  cbnz       r6, #0x1299d2
001299ce  mov.w      r8, #0
001299d2  bic        r0, r8, #0xff000000
001299d6  b          #0x129982
001299d8  stm        r0!, {r0, r1, r3}
001299da  movs       r2, r2
001299dc  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001299e0  sub        sp, #0x3c
001299e2  mov        fp, r0
001299e4  mov        r7, r1
001299e6  mov        r8, r2
001299e8  movs       r3, #1
001299ea  movs       r2, #0x24
001299ec  movs       r1, #0
001299ee  add        r0, sp, #8
001299f0  bl         #0x1281f6
001299f4  movs       r0, #0
001299f6  str        r0, [sp]
001299f8  mov        sb, r0
001299fa  ldr.w      r0, [fp, #8]
001299fe  str        r0, [sp, #0x38]
00129a00  add        r1, sp, #0x2c
00129a02  ldr        r0, [sp, #0x38]
00129a04  bl         #0x1285ec
00129a08  movs       r1, #0
00129a0a  ldr        r0, [sp, #0x38]
00129a0c  strb.w     r1, [r0, #0x84]
00129a10  movs       r4, #0
00129a12  b          #0x129aba
00129a14  movs       r1, #0x6e
00129a16  mov        r0, fp
00129a18  bl         #0x127f7e
00129a1c  mov        r6, r0
00129a1e  cbz        r6, #0x129a3a
00129a20  ldrb       r0, [r6]
00129a22  cmp        r0, #0xc0
00129a24  blt        #0x129a3a
00129a26  cmp        r4, #1
00129a28  bne        #0x129a4a
00129a2a  ldr        r0, [pc, #0x128]
00129a2c  ldrb       r0, [r0]
00129a2e  and        r0, r0, #1
00129a32  cbnz       r0, #0x129a4a
00129a34  ldrh       r0, [r6, #2]
00129a36  cmp        r0, #0x2e
00129a38  bne        #0x129a4a
00129a3a  add        r1, sp, #0x2c
00129a3c  ldr        r0, [sp, #0x38]
00129a3e  bl         #0x127f60
00129a42  movs       r0, #0
00129a44  add        sp, #0x3c
00129a46  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129a4a  cbz        r7, #0x129a9a
00129a4c  ldrb       r0, [r6]
00129a4e  cmp        r0, #0xc1
00129a50  bne        #0x129a9a
00129a52  ldr        r0, [sp]
00129a54  cbnz       r0, #0x129a9a
00129a56  movs       r5, #0
00129a58  b          #0x129a94
00129a5a  add.w      r0, sb, #1
00129a5e  ldrh.w     r0, [r7, r0, lsl #1]
00129a62  cbnz       r0, #0x129a6a
00129a64  movs       r0, #1
00129a66  str        r0, [sp]
00129a68  b          #0x129a98
00129a6a  add.w      r0, sb, #1
00129a6e  ldrh.w     r1, [r7, r0, lsl #1]
00129a72  adds       r0, r5, #1
00129a74  ldrh.w     r0, [r6, r0, lsl #1]
00129a78  cmp        r1, r0
00129a7a  beq        #0x129a88
00129a7c  add        r1, sp, #0x2c
00129a7e  ldr        r0, [sp, #0x38]
00129a80  bl         #0x127f60
00129a84  movs       r0, #0
00129a86  b          #0x129a44
00129a88  adds       r0, r5, #1
00129a8a  uxtb       r5, r0
00129a8c  add.w      r0, sb, #1
00129a90  uxth.w     sb, r0
00129a94  cmp        r5, #0xf
00129a96  blt        #0x129a5a
00129a98  nop        
00129a9a  sub.w      r0, r8, #2
00129a9e  cmp        r0, r4
00129aa0  bne        #0x129ab6
00129aa2  cmp.w      r8, #2
00129aa6  ble        #0x129ab6
00129aa8  movs       r3, #0
00129aaa  movs       r2, #6
00129aac  add.w      r1, r6, #0x1a
00129ab0  add        r0, sp, #8
00129ab2  bl         #0x1281f6
00129ab6  adds       r0, r4, #1
00129ab8  sxth       r4, r0
00129aba  cmp        r4, r8
00129abc  blt        #0x129a14
00129abe  movs       r3, #0
00129ac0  movs       r2, #0x1e
00129ac2  adds       r1, r6, #2
00129ac4  add.w      r0, sp, #0xe
00129ac8  bl         #0x1281f6
00129acc  mov.w      sl, #0
00129ad0  movs       r4, #0x11
00129ad2  b          #0x129af4
00129ad4  add        r0, sp, #8
00129ad6  ldrh.w     r0, [r0, r4, lsl #1]
00129ada  cbz        r0, #0x129ae4
00129adc  add.w      r0, sl, #1
00129ae0  and        sl, r0, #0xff
00129ae4  add        r0, sp, #8
00129ae6  ldrh.w     r0, [r0, r4, lsl #1]
00129aea  cmp        r0, #0x2e
00129aec  bne        #0x129af0
00129aee  b          #0x129af8
00129af0  subs       r0, r4, #1
00129af2  sxth       r4, r0
00129af4  cmp        r4, #0
00129af6  bge        #0x129ad4
00129af8  nop        
00129afa  cmp        r4, #0
00129afc  blt        #0x129b3a
00129afe  cmp.w      sl, #4
00129b02  bgt        #0x129b3a
00129b04  movs       r5, #0
00129b06  b          #0x129b34
00129b08  adds       r0, r4, #1
00129b0a  add        r1, sp, #8
00129b0c  ldrb.w     r0, [r1, r0, lsl #1]
00129b10  add        r1, sp, #4
00129b12  strb       r0, [r1, r5]
00129b14  add        r0, sp, #4
00129b16  ldrb       r0, [r0, r5]
00129b18  cmp        r0, #0x61
00129b1a  blt        #0x129b2c
00129b1c  add        r0, sp, #4
00129b1e  ldrb       r0, [r0, r5]
00129b20  cmp        r0, #0x7a
00129b22  bgt        #0x129b2c
00129b24  add        r0, sp, #4
00129b26  ldrb       r0, [r0, r5]
00129b28  subs       r0, #0x20
00129b2a  strb       r0, [r1, r5]
00129b2c  adds       r0, r5, #1
00129b2e  uxtb       r5, r0
00129b30  adds       r0, r4, #1
00129b32  sxth       r4, r0
00129b34  cmp        r5, #3
00129b36  blt        #0x129b08
00129b38  b          #0x129b48
00129b3a  movs       r0, #0x20
00129b3c  strb.w     r0, [sp, #4]
00129b40  strb.w     r0, [sp, #5]
00129b44  strb.w     r0, [sp, #6]
00129b48  add        r1, sp, #0x2c
00129b4a  ldr        r0, [sp, #0x38]
00129b4c  bl         #0x127f60
00129b50  ldr        r0, [sp, #4]
00129b52  b          #0x129a44
00129b54  stm        r0!, {r0, r1, r3}
00129b56  movs       r2, r2
00129b58  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129b5c  sub        sp, #0x14
00129b5e  mov        sb, r0
00129b60  mov        r5, r2
00129b62  mov        r7, r3
00129b64  ldr.w      r4, [sb, #8]
00129b68  ldr        r1, [pc, #0x19c]
00129b6a  ldr        r0, [sp, #0x18]
00129b6c  cmp        r0, r1
00129b6e  bne        #0x129b76
00129b70  movs       r0, #0
00129b72  ldr        r1, [pc, #0x198]
00129b74  str        r0, [r1]
00129b76  ldr        r0, [r5, #0x1c]
00129b78  lsrs       r0, r0, #9
00129b7a  ldrh       r1, [r4, #0x10]
00129b7c  udiv       r2, r0, r1
00129b80  mls        r1, r1, r2, r0
00129b84  ldr        r0, [r5, #0x14]
00129b86  subs       r0, r0, #2
00129b88  ldrh       r2, [r4, #0x10]
00129b8a  mla        r0, r0, r2, r1
00129b8e  str        r0, [sp, #0xc]
00129b90  ldr        r0, [sp, #0xc]
00129b92  add        r0, r7
00129b94  ldr        r1, [r4, #0x24]
00129b96  cmp        r0, r1
00129b98  bls        #0x129ba2
00129b9a  movs       r0, #0
00129b9c  add        sp, #0x24
00129b9e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129ba2  ldr        r1, [r4, #0x1c]
00129ba4  ldr        r0, [sp, #0xc]
00129ba6  add        r0, r1
00129ba8  ldr        r1, [r4, #4]
00129baa  adds       r6, r0, r1
00129bac  ldr        r0, [pc, #0x160]
00129bae  ldr        r0, [r0]
00129bb0  cmp        r6, r0
00129bb2  blo        #0x129bba
00129bb4  ldr        r0, [pc, #0x15c]
00129bb6  ldr        r0, [r0]
00129bb8  add        r6, r0
00129bba  mov.w      r8, #0
00129bbe  mov        fp, r7
00129bc0  ldr        r0, [r5, #0x1c]
00129bc2  lsrs       r0, r0, #9
00129bc4  ldrh       r1, [r4, #0x10]
00129bc6  udiv       r2, r0, r1
00129bca  mls        sl, r1, r2, r0
00129bce  cmp.w      sl, #0
00129bd2  beq        #0x129c10
00129bd4  add.w      r0, sl, r7
00129bd8  ldrh       r1, [r4, #0x10]
00129bda  cmp        r0, r1
00129bdc  bls        #0x129bea
00129bde  ldrh       r0, [r4, #0x10]
00129be0  sub.w      r8, r0, sl
00129be4  sub.w      fp, r7, r8
00129be8  b          #0x129bf0
00129bea  mov        r8, r7
00129bec  mov.w      fp, #0
00129bf0  movs       r3, #0
00129bf2  mov        r2, r8
00129bf4  str.w      sb, [sp]
00129bf8  mov        r0, r6
00129bfa  ldr.w      ip, [pc, #0x11c]
00129bfe  ldr        r1, [sp, #0x18]
00129c00  ldr.w      ip, [ip]
00129c04  blx        ip
00129c06  cbz        r0, #0x129c10
00129c08  movs       r0, #2
00129c0a  strb       r0, [r4, #1]
00129c0c  movs       r0, #0
00129c0e  b          #0x129b9c
00129c10  ldrh       r0, [r4, #0x10]
00129c12  udiv       r0, fp, r0
00129c16  str        r0, [sp, #8]
00129c18  ldr        r0, [sp, #8]
00129c1a  cbz        r0, #0x129c86
00129c1c  movs       r0, #0
00129c1e  str        r0, [sp, #0x10]
00129c20  b          #0x129c7e
00129c22  ldr        r1, [r4, #0x1c]
00129c24  ldr        r0, [r5, #0x14]
00129c26  subs       r0, r0, #2
00129c28  ldrh       r2, [r4, #0x10]
00129c2a  mla        r0, r0, r2, r1
00129c2e  ldr        r1, [r4, #4]
00129c30  adds       r6, r0, r1
00129c32  ldr        r0, [pc, #0xdc]
00129c34  ldr        r0, [r0]
00129c36  cmp        r6, r0
00129c38  blo        #0x129c40
00129c3a  ldr        r0, [pc, #0xd8]
00129c3c  ldr        r0, [r0]
00129c3e  add        r6, r0
00129c40  str.w      sb, [sp]
00129c44  ldrh       r2, [r4, #0x10]
00129c46  ldr        r0, [sp, #0x10]
00129c48  mla        r0, r0, r2, r8
00129c4c  ldr        r3, [sp, #0x18]
00129c4e  add.w      r1, r3, r0, lsl #9
00129c52  movs       r3, #0
00129c54  mov        r0, r6
00129c56  ldr.w      ip, [pc, #0xc0]
00129c5a  ldr.w      ip, [ip]
00129c5e  blx        ip
00129c60  str        r0, [sp, #4]
00129c62  ldr        r0, [sp, #4]
00129c64  cbz        r0, #0x129c6e
00129c66  movs       r0, #2
00129c68  strb       r0, [r4, #1]
00129c6a  movs       r0, #0
00129c6c  b          #0x129b9c
00129c6e  mov        r0, sb
00129c70  ldr        r1, [r5, #0x14]
00129c72  bl         #0x12756c
00129c76  str        r0, [r5, #0x14]
00129c78  ldr        r0, [sp, #0x10]
00129c7a  adds       r0, r0, #1
00129c7c  str        r0, [sp, #0x10]
00129c7e  ldr        r1, [sp, #8]
00129c80  ldr        r0, [sp, #0x10]
00129c82  cmp        r0, r1
00129c84  blo        #0x129c22
00129c86  ldrh       r0, [r4, #0x10]
00129c88  udiv       r1, fp, r0
00129c8c  mls        fp, r0, r1, fp
00129c90  cmp.w      fp, #0
00129c94  bne        #0x129c9a
00129c96  movs       r0, #1
00129c98  b          #0x129b9c
00129c9a  add.w      r0, sl, r8
00129c9e  ldrh       r1, [r4, #0x10]
00129ca0  cmp        r0, r1
00129ca2  blo        #0x129cb6
00129ca4  mov        r1, r5
00129ca6  mov        r0, sb
00129ca8  bl         #0x127184
00129cac  str        r0, [r5, #0x14]
00129cae  ldr        r0, [r5, #0x14]
00129cb0  cbnz       r0, #0x129cb6
00129cb2  movs       r0, #0
00129cb4  b          #0x129b9c
00129cb6  ldr        r1, [r4, #0x1c]
00129cb8  ldr        r0, [r5, #0x14]
00129cba  subs       r0, r0, #2
00129cbc  ldrh       r2, [r4, #0x10]
00129cbe  mla        r0, r0, r2, r1
00129cc2  ldr        r1, [r4, #4]
00129cc4  adds       r6, r0, r1
00129cc6  ldr        r0, [pc, #0x48]
00129cc8  ldr        r0, [r0]
00129cca  cmp        r6, r0
00129ccc  blo        #0x129cd4
00129cce  ldr        r0, [pc, #0x44]
00129cd0  ldr        r0, [r0]
00129cd2  add        r6, r0
00129cd4  str.w      sb, [sp]
00129cd8  ldrh       r2, [r4, #0x10]
00129cda  ldr        r0, [sp, #8]
00129cdc  mla        r0, r0, r2, r8
00129ce0  ldr        r2, [sp, #0x18]
00129ce2  add.w      r1, r2, r0, lsl #9
00129ce6  movs       r3, #0
00129ce8  mov        r2, fp
00129cea  mov        r0, r6
00129cec  ldr.w      ip, [pc, #0x28]
00129cf0  ldr.w      ip, [ip]
00129cf4  blx        ip
00129cf6  str        r0, [sp, #4]
00129cf8  ldr        r0, [sp, #4]
00129cfa  cbz        r0, #0x129d04
00129cfc  movs       r0, #2
00129cfe  strb       r0, [r4, #1]
00129d00  movs       r0, #0
00129d02  b          #0x129b9c
00129d04  movs       r0, #1
00129d06  b          #0x129b9c
00129d08  rev        r0, r0
00129d0a  movs       r2, r2
00129d0c  .data      ; 00c0
00129d0e  movs       r2, r2
00129d10  .data      ; 10b8
00129d12  movs       r2, r2
00129d14  .data      ; 14b8
00129d16  movs       r2, r2
00129d18  stm        r0!, {r2, r4}
00129d1a  movs       r2, r2
00129d1c  push       {r4, r5, r6, r7, lr}
00129d1e  mov        r4, r0
00129d20  mov        r7, r1
00129d22  mov        r5, r3
00129d24  movs       r3, #0
00129d26  ldrh       r0, [r2]
00129d28  cbnz       r0, #0x129d2e
00129d2a  movs       r0, #0
00129d2c  pop        {r4, r5, r6, r7, pc}
00129d2e  movs       r1, #0
00129d30  b          #0x129d74
00129d32  lsl.w      r0, r5, r1
00129d36  and        r0, r0, #0x80000000
00129d3a  cbz        r0, #0x129d70
00129d3c  adds       r0, r1, #1
00129d3e  lsl.w      r0, r5, r0
00129d42  and        r0, r0, #0x80000000
00129d46  cbz        r0, #0x129d70
00129d48  adds       r0, r1, #1
00129d4a  ldrb       r6, [r4, r0]
00129d4c  ldrb       r0, [r4, r1]
00129d4e  add.w      r0, r0, r6, lsl #8
00129d52  sxth       r6, r0
00129d54  cbnz       r6, #0x129d58
00129d56  b          #0x129d78
00129d58  strh.w     r6, [r7, r3, lsl #1]
00129d5c  adds       r0, r3, #1
00129d5e  uxtb       r3, r0
00129d60  ldrh       r0, [r2]
00129d62  subs       r0, r0, #1
00129d64  strh       r0, [r2]
00129d66  ldrh       r0, [r2]
00129d68  cbnz       r0, #0x129d6c
00129d6a  b          #0x129d78
00129d6c  adds       r0, r1, #1
00129d6e  uxtb       r1, r0
00129d70  adds       r0, r1, #1
00129d72  uxtb       r1, r0
00129d74  cmp        r1, #0x20
00129d76  blt        #0x129d32
00129d78  nop        
00129d7a  mov        r0, r3
00129d7c  b          #0x129d2c
00129d7e  movs       r0, r0
00129d80  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129d84  sub        sp, #8
00129d86  mov        r7, r0
00129d88  mov        fp, r1
00129d8a  movs       r5, #0
00129d8c  movs       r0, #0
00129d8e  str        r0, [sp]
00129d90  ldr        r0, [sp, #0x10]
00129d92  str        r0, [sp, #4]
00129d94  ldrb       r0, [r7, #1]
00129d96  cmp        r0, #2
00129d98  bne        #0x129da6
00129d9a  mov.w      sl, #0x6e
00129d9e  movs       r4, #0xf
00129da0  mvn        sb, #0xc0000000
00129da4  b          #0x129db0
00129da6  mov.w      sl, #0x70
00129daa  movs       r4, #0xd
00129dac  ldr.w      sb, [pc, #0x90]
00129db0  b          #0x129e3c
00129db2  mov        r1, sl
00129db4  mov        r0, r7
00129db6  bl         #0x127f7e
00129dba  mov        r6, r0
00129dbc  cbnz       r6, #0x129dca
00129dbe  mul        r0, r5, r4
00129dc2  uxth       r0, r0
00129dc4  add        sp, #0x14
00129dc6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129dca  ldrb       r0, [r7, #1]
00129dcc  cmp        r0, #2
00129dce  beq        #0x129dde
00129dd0  ldrb       r0, [r6, #0xb]
00129dd2  cmp        r0, #0xf
00129dd4  beq        #0x129dde
00129dd6  mul        r0, r5, r4
00129dda  uxth       r0, r0
00129ddc  b          #0x129dc4
00129dde  ldrb       r0, [r7, #1]
00129de0  cmp        r0, #2
00129de2  bne        #0x129df6
00129de4  ldrb       r1, [r6]
00129de6  ldr        r0, [sp]
00129de8  adds       r0, #0xc0
00129dea  cmp        r1, r0
00129dec  beq        #0x129df6
00129dee  mul        r0, r5, r4
00129df2  uxth       r0, r0
00129df4  b          #0x129dc4
00129df6  ldrb       r0, [r7, #1]
00129df8  cmp        r0, #2
00129dfa  bne        #0x129e08
00129dfc  ldrb       r0, [r6]
00129dfe  cmp        r0, #0xc0
00129e00  bne        #0x129e08
00129e02  movs       r0, #1
00129e04  str        r0, [sp]
00129e06  b          #0x129e3c
00129e08  mul        r0, r5, r4
00129e0c  add.w      r1, fp, r0, lsl #1
00129e10  mov        r3, sb
00129e12  add        r2, sp, #4
00129e14  mov        r0, r6
00129e16  bl         #0x129d1c
00129e1a  mov        r8, r0
00129e1c  cmp.w      r8, #0
00129e20  bne        #0x129e2a
00129e22  mul        r0, r5, r4
00129e26  uxth       r0, r0
00129e28  b          #0x129dc4
00129e2a  cmp        r8, r4
00129e2c  bne        #0x129e34
00129e2e  adds       r0, r5, #1
00129e30  uxth       r5, r0
00129e32  b          #0x129e3c
00129e34  mla        r0, r5, r4, r8
00129e38  uxth       r0, r0
00129e3a  b          #0x129dc4
00129e3c  b          #0x129db2
00129e3e  movs       r0, r0
00129e40  .data      ; cfff
00129e42  ldrb       r3, [r4, #0x1f]
00129e44  push.w     {r4, r5, r6, r7, r8, lr}
00129e48  mov        r8, r0
00129e4a  mov        r5, r1
00129e4c  mov        r6, r2
00129e4e  mov        r4, r5
00129e50  movs       r7, #0
00129e52  b          #0x129e68
00129e54  mov        r1, r4
00129e56  mov        r0, r8
00129e58  bl         #0x12756c
00129e5c  mov        r4, r0
00129e5e  cbnz       r4, #0x129e66
00129e60  movs       r0, #0
00129e62  pop.w      {r4, r5, r6, r7, r8, pc}
00129e66  adds       r7, r7, #1
00129e68  cmp        r7, r6
00129e6a  blo        #0x129e54
00129e6c  mov        r0, r4
00129e6e  b          #0x129e62
00129e70  push.w     {r4, r5, r6, r7, r8, lr}
00129e74  mov        r7, r0
00129e76  mov        r5, r1
00129e78  ldr.w      r8, [r7, #8]
00129e7c  ldrb.w     r1, [r8, #0x78]
00129e80  add.w      r0, r8, #0x30
00129e84  ldr.w      r6, [r0, r1, lsl #3]
00129e88  cmp        r6, r5
00129e8a  bne        #0x129e92
00129e8c  movs       r0, #0
00129e8e  pop.w      {r4, r5, r6, r7, r8, pc}
00129e92  b          #0x129eae
00129e94  mov        r1, r6
00129e96  mov        r0, r7
00129e98  bl         #0x12756c
00129e9c  mov        r4, r0
00129e9e  cbnz       r4, #0x129ea4
00129ea0  movs       r0, #0
00129ea2  b          #0x129e8e
00129ea4  cmp        r4, r5
00129ea6  bne        #0x129eac
00129ea8  mov        r0, r6
00129eaa  b          #0x129e8e
00129eac  mov        r6, r4
00129eae  b          #0x129e94
00129eb0  push       {r4, r5, lr}
00129eb2  ldr        r5, [pc, #0x14]
00129eb4  strb       r3, [r5]
00129eb6  ldr        r5, [pc, #0x14]
00129eb8  str        r1, [r5]
00129eba  ldr        r5, [pc, #0x14]
00129ebc  str        r2, [r5]
00129ebe  cbz        r0, #0x129ec6
00129ec0  ldr        r4, [r0, #0x24]
00129ec2  movs       r5, #0
00129ec4  str        r5, [r4, #4]
00129ec6  pop        {r4, r5, pc}
00129ec8  stm        r0!, {r0, r3}
00129eca  movs       r2, r2
00129ecc  .data      ; 04b8
00129ece  movs       r2, r2
00129ed0  add        r2, sp, #0x190
00129ed2  movs       r2, r2
00129ed4  push       {r4, r5, r6, lr}
00129ed6  mov        r4, r0
00129ed8  movs       r3, #0x12
00129eda  mov.w      r2, #0x200
00129ede  mov.w      r1, #0xa00000
00129ee2  ldr        r0, [pc, #0x58]
00129ee4  bl         #0x1281e0
00129ee8  ldr        r5, [pc, #0x50]
00129eea  movw       r1, #0x1234
00129eee  ldrb       r2, [r4]
00129ef0  add.w      r0, r5, #0x1c4
00129ef4  strh.w     r1, [r0, r2, lsl #1]
00129ef8  ldr        r0, [pc, #0x44]
00129efa  ldrb       r2, [r4]
00129efc  ldr        r1, [r0]
00129efe  add.w      r0, r5, #0x1d0
00129f02  str.w      r1, [r0, r2, lsl #2]
00129f06  ldr        r0, [pc, #0x3c]
00129f08  ldrb       r2, [r4]
00129f0a  ldr        r1, [r0]
00129f0c  add.w      r0, r5, #0x1dc
00129f10  str.w      r1, [r0, r2, lsl #2]
00129f14  ldr        r0, [pc, #0x30]
00129f16  ldrb       r2, [r4]
00129f18  ldr        r1, [r0]
00129f1a  add.w      r0, r5, #0x1e8
00129f1e  str.w      r1, [r0, r2, lsl #2]
00129f22  movs       r1, #0
00129f24  ldrb       r2, [r4]
00129f26  adds       r0, #0xc
00129f28  str.w      r1, [r0, r2, lsl #2]
00129f2c  movs       r3, #0x13
00129f2e  movs       r2, #0
00129f30  mov.w      r1, #0xa00000
00129f34  mov        r0, r5
00129f36  bl         #0x1281e0
00129f3a  pop        {r4, r5, r6, pc}
00129f3c  bkpt       #0
00129f3e  movs       r2, r2
00129f40  .data      ; 08b8
00129f42  movs       r2, r2
00129f44  .data      ; 28b8
00129f46  movs       r2, r2
00129f48  .data      ; 2cb8
00129f4a  movs       r2, r2
00129f4c  mov        r1, r0
00129f4e  ldr        r0, [r1, #8]
00129f50  ldrb.w     r2, [r0, #0x78]
00129f54  cmp        r2, #0
00129f56  ble        #0x129f8e
00129f58  ldrb       r2, [r0]
00129f5a  and        r2, r2, #0x80
00129f5e  cbz        r2, #0x129f78
00129f60  ldrb.w     r2, [r0, #0x78]
00129f64  subs       r2, r2, #1
00129f66  movs       r3, #1
00129f68  lsl.w      r2, r3, r2
00129f6c  ldr        r3, [pc, #0x20]
00129f6e  ldrb       r3, [r3]
00129f70  orrs       r2, r3
00129f72  ldr        r3, [pc, #0x1c]
00129f74  strb       r2, [r3]
00129f76  b          #0x129f8e
00129f78  ldrb.w     r2, [r0, #0x78]
00129f7c  subs       r2, r2, #1
00129f7e  movs       r3, #0
00129f80  lsl.w      r2, r3, r2
00129f84  ldr        r3, [pc, #8]
00129f86  ldrb       r3, [r3]
00129f88  orrs       r2, r3
00129f8a  ldr        r3, [pc, #4]
00129f8c  strb       r2, [r3]
00129f8e  bx         lr
00129f90  .data      ; 18b8
00129f92  movs       r2, r2
00129f94  push.w     {r0, r1, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129f98  sub        sp, #0x14
00129f9a  ldr        r0, [sp, #0x14]
00129f9c  ldr        r4, [r0, #8]
00129f9e  ldrh       r0, [r4, #0x10]
00129fa0  udiv       r1, r1, r0
00129fa4  str        r1, [sp, #8]
00129fa6  ldr        r1, [r4, #0x30]
00129fa8  ldr        r2, [r4, #0x1c]
00129faa  subs       r1, r1, #2
00129fac  mla        r0, r1, r0, r2
00129fb0  ldr        r1, [r4, #4]
00129fb2  adds       r7, r1, r0
00129fb4  movs       r2, #0
00129fb6  movs       r3, #0x2d
00129fb8  mov        r1, r2
00129fba  mov        r0, r2
00129fbc  bl         #0x1281e0
00129fc0  str        r0, [sp, #0x10]
00129fc2  ldr        r6, [pc, #0x358]
00129fc4  ldr        r0, [sp, #0x14]
00129fc6  str        r0, [sp]
00129fc8  movs       r3, #0
00129fca  ldr        r6, [r6]
00129fcc  movs       r2, #1
00129fce  ldr        r1, [pc, #0x348]
00129fd0  mov        r0, r7
00129fd2  blx        r6
00129fd4  ldr.w      r8, [pc, #0x348]
00129fd8  movs       r6, #0
00129fda  cbz        r0, #0x129ff8
00129fdc  movs       r0, #2
00129fde  strb       r0, [r4, #1]
00129fe0  str.w      r6, [r8]
00129fe4  movs       r2, #0
00129fe6  movs       r3, #0x2e
00129fe8  mov        r1, r2
00129fea  ldr        r0, [sp, #0x10]
00129fec  bl         #0x1281e0
00129ff0  movs       r0, #0
00129ff2  add        sp, #0x1c
00129ff4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129ff8  movs       r2, #0
00129ffa  movs       r3, #0x3e
00129ffc  mov        r1, r2
00129ffe  movs       r0, #0xe
0012a000  bl         #0x1281e0
0012a004  str        r0, [sp, #0xc]
0012a006  ldr        r6, [pc, #0x31c]
0012a008  movs       r0, #0
0012a00a  str        r0, [r6]
0012a00c  ldr        r0, [pc, #0x310]
0012a00e  str        r7, [r0]
0012a010  movs       r0, #0
0012a012  ldr.w      sb, [pc, #0x304]
0012a016  ldr.w      r8, [pc, #0x310]
0012a01a  ldr        r7, [pc, #0x310]
0012a01c  ldr.w      sl, [pc, #0x310]
0012a020  ldr.w      fp, [pc, #0x310]
0012a024  add.w      r1, sb, r0
0012a028  ldrb       r2, [r1]
0012a02a  cmp        r2, #0x81
0012a02c  beq        #0x12a044
0012a02e  adds       r0, #0x20
0012a030  cmp.w      r0, #0x200
0012a034  blo        #0x12a024
0012a036  movs       r2, #0
0012a038  movs       r3, #0x2e
0012a03a  mov        r1, r2
0012a03c  ldr        r0, [sp, #0x10]
0012a03e  bl         #0x1281e0
0012a042  b          #0x12a160
0012a044  ldr        r0, [r1, #0x14]
0012a046  ldr        r2, [r4, #0x1c]
0012a048  ldrh       r3, [r4, #0x10]
0012a04a  subs       r0, r0, #2
0012a04c  mla        r0, r0, r3, r2
0012a050  ldr        r2, [r4, #4]
0012a052  add        r0, r2
0012a054  str.w      r0, [r8]
0012a058  ldr        r1, [r1, #0x18]
0012a05a  str.w      r1, [sl]
0012a05e  str.w      r0, [fp]
0012a062  movs       r3, #1
0012a064  lsls       r2, r3, #9
0012a066  movs       r1, #0
0012a068  ldr        r0, [pc, #0x2cc]
0012a06a  bl         #0x1281f6
0012a06e  mov.w      r0, #-1
0012a072  str        r0, [r7]
0012a074  b          #0x12a036
0012a076  movs       r2, #0
0012a078  movs       r3, #0x2d
0012a07a  mov        r1, r2
0012a07c  mov        r0, r2
0012a07e  bl         #0x1281e0
0012a082  str        r0, [sp, #0x10]
0012a084  ldr.w      ip, [pc, #0x294]
0012a088  ldr        r0, [sp, #0x14]
0012a08a  str        r0, [sp]
0012a08c  movs       r3, #0
0012a08e  ldr.w      ip, [ip]
0012a092  movs       r2, #1
0012a094  ldr        r1, [pc, #0x280]
0012a096  ldr.w      r0, [sl]
0012a09a  blx        ip
0012a09c  movs       r1, #0
0012a09e  ldr        r0, [pc, #0x29c]
0012a0a0  ldrh       r2, [r0]
0012a0a2  movs       r0, #0
0012a0a4  cbz        r2, #0x12a124
0012a0a6  ldr.w      r3, [sl]
0012a0aa  ldr.w      ip, [r8]
0012a0ae  sub.w      r3, r3, ip
0012a0b2  lsls       r3, r3, #9
0012a0b4  add.w      r3, r3, r1, lsl #3
0012a0b8  ldr.w      ip, [r4, #0x2c]
0012a0bc  add        r3, r0
0012a0be  sub.w      r3, r3, ip
0012a0c2  mov        ip, r3
0012a0c4  adds       r3, r3, #2
0012a0c6  udiv       fp, r3, r2
0012a0ca  mls        r3, r2, fp, r3
0012a0ce  cbnz       r3, #0x12a0d8
0012a0d0  ldr        r5, [r6]
0012a0d2  ldr        r3, [r7]
0012a0d4  adds       r3, r3, #1
0012a0d6  str        r3, [r7]
0012a0d8  ldrb.w     r3, [sb, r1]
0012a0dc  lsrs       r3, r0
0012a0de  lsls       r3, r3, #0x1f
0012a0e0  bne        #0x12a0e8
0012a0e2  ldr        r3, [r6]
0012a0e4  adds       r3, r3, #1
0012a0e6  str        r3, [r6]
0012a0e8  add.w      r3, ip, #3
0012a0ec  udiv       ip, r3, r2
0012a0f0  mls        r3, r2, ip, r3
0012a0f4  cbnz       r3, #0x12a12a
0012a0f6  ldr        r3, [r6]
0012a0f8  subs       r3, r3, r5
0012a0fa  cmp        r3, r2
0012a0fc  bne        #0x12a12a
0012a0fe  ldr.w      ip, [r7]
0012a102  cmp.w      ip, #0x1000
0012a106  bhs        #0x12a12a
0012a108  ldr        r3, [pc, #0x22c]
0012a10a  and        lr, ip, #7
0012a10e  add.w      r3, r3, ip, lsr #3
0012a112  mov.w      ip, #0x80
0012a116  ldrb.w     fp, [r3]
0012a11a  lsr.w      ip, ip, lr
0012a11e  orr.w      fp, fp, ip
0012a122  b          #0x12a126
0012a124  b          #0x12a130
0012a126  strb.w     fp, [r3]
0012a12a  adds       r0, r0, #1
0012a12c  cmp        r0, #8
0012a12e  blo        #0x12a0a4
0012a130  adds       r1, r1, #1
0012a132  uxth       r1, r1
0012a134  cmp.w      r1, #0x200
0012a138  blo        #0x12a0a2
0012a13a  ldr        r0, [pc, #0x1e4]
0012a13c  ldr.w      r1, [sl]
0012a140  str        r1, [r0]
0012a142  movs       r2, #0
0012a144  movs       r3, #0x2e
0012a146  mov        r1, r2
0012a148  ldr        r0, [sp, #0x10]
0012a14a  bl         #0x1281e0
0012a14e  ldr        r1, [r6]
0012a150  ldr        r0, [sp, #8]
0012a152  cmp        r1, r0
0012a154  bhs        #0x12a17a
0012a156  ldr.w      r0, [sl]
0012a15a  adds       r0, r0, #1
0012a15c  str.w      r0, [sl]
0012a160  ldr        r0, [pc, #0x1cc]
0012a162  ldr.w      r1, [r8]
0012a166  ldr.w      sl, [pc, #0x1cc]
0012a16a  ldr        r0, [r0]
0012a16c  add.w      r0, r1, r0, lsr #9
0012a170  ldr.w      r1, [sl]
0012a174  cmp        r0, r1
0012a176  bhi.w      #0x12a076
0012a17a  mov.w      sl, #8
0012a17e  ldr.w      fp, [pc, #0x1b0]
0012a182  ldrh.w     r0, [fp]
0012a186  lsls       r0, r0, #0x17
0012a188  beq        #0x12a27a
0012a18a  movs       r2, #0
0012a18c  movs       r3, #0x2d
0012a18e  mov        r1, r2
0012a190  mov        r0, r2
0012a192  bl         #0x1281e0
0012a196  str        r0, [sp, #0x10]
0012a198  ldr        r0, [sp, #0x14]
0012a19a  str        r0, [sp]
0012a19c  ldr.w      ip, [pc, #0x17c]
0012a1a0  ldr        r0, [pc, #0x190]
0012a1a2  movs       r3, #0
0012a1a4  ldr.w      ip, [ip]
0012a1a8  movs       r2, #1
0012a1aa  ldr        r1, [pc, #0x16c]
0012a1ac  ldr        r0, [r0]
0012a1ae  blx        ip
0012a1b0  movs       r1, #0
0012a1b2  ldrh.w     r0, [fp]
0012a1b6  ubfx       ip, r0, #0, #9
0012a1ba  b          #0x12a262
0012a1bc  sub.w      r0, ip, #1
0012a1c0  cmp        r0, r1
0012a1c2  bne        #0x12a1ce
0012a1c4  ldr        r0, [r4, #0x28]
0012a1c6  lsls       r2, r0, #0x1d
0012a1c8  beq        #0x12a1ce
0012a1ca  and        sl, r0, #7
0012a1ce  movs       r0, #0
0012a1d0  b          #0x12a25a
0012a1d2  ldr        r2, [pc, #0x168]
0012a1d4  ldrh       r2, [r2]
0012a1d6  cbz        r2, #0x12a252
0012a1d8  ldr        r3, [pc, #0x158]
0012a1da  ldr.w      fp, [r8]
0012a1de  ldr        r3, [r3]
0012a1e0  sub.w      r3, r3, fp
0012a1e4  lsls       r3, r3, #9
0012a1e6  add.w      r3, r3, r1, lsl #3
0012a1ea  ldr.w      fp, [r4, #0x2c]
0012a1ee  add        r3, r0
0012a1f0  sub.w      r3, r3, fp
0012a1f4  mov        fp, r3
0012a1f6  adds       r3, r3, #2
0012a1f8  udiv       lr, r3, r2
0012a1fc  mls        r3, r2, lr, r3
0012a200  cbnz       r3, #0x12a20a
0012a202  ldr        r5, [r6]
0012a204  ldr        r3, [r7]
0012a206  adds       r3, r3, #1
0012a208  str        r3, [r7]
0012a20a  ldrb.w     r3, [sb, r1]
0012a20e  lsrs       r3, r0
0012a210  lsls       r3, r3, #0x1f
0012a212  bne        #0x12a21a
0012a214  ldr        r3, [r6]
0012a216  adds       r3, r3, #1
0012a218  str        r3, [r6]
0012a21a  add.w      r3, fp, #3
0012a21e  udiv       fp, r3, r2
0012a222  mls        r3, r2, fp, r3
0012a226  cbnz       r3, #0x12a258
0012a228  ldr        r3, [r6]
0012a22a  subs       r3, r3, r5
0012a22c  cmp        r3, r2
0012a22e  bne        #0x12a258
0012a230  ldr        r2, [r7]
0012a232  cmp.w      r2, #0x1000
0012a236  bhs        #0x12a258
0012a238  ldr        r3, [pc, #0xfc]
0012a23a  and        lr, r2, #7
0012a23e  add.w      r3, r3, r2, lsr #3
0012a242  movs       r2, #0x80
0012a244  ldrb.w     fp, [r3]
0012a248  lsr.w      r2, r2, lr
0012a24c  orr.w      fp, fp, r2
0012a250  b          #0x12a254
0012a252  b          #0x12a25e
0012a254  strb.w     fp, [r3]
0012a258  adds       r0, r0, #1
0012a25a  cmp        r0, sl
0012a25c  blo        #0x12a1d2
0012a25e  adds       r1, r1, #1
0012a260  uxth       r1, r1
0012a262  cmp        ip, r1
0012a264  bhi        #0x12a1bc
0012a266  ldr        r0, [pc, #0xcc]
0012a268  ldr        r1, [r0]
0012a26a  ldr        r0, [pc, #0xb4]
0012a26c  str        r1, [r0]
0012a26e  movs       r2, #0
0012a270  movs       r3, #0x2e
0012a272  mov        r1, r2
0012a274  ldr        r0, [sp, #0x10]
0012a276  bl         #0x1281e0
0012a27a  ldr        r4, [pc, #0xc4]
0012a27c  ldrb       r0, [r4]
0012a27e  cbz        r0, #0x12a286
0012a280  cmp        r0, #1
0012a282  beq        #0x12a2d8
0012a284  b          #0x12a2e4
0012a286  movs       r3, #0x13
0012a288  movs       r2, #0
0012a28a  ldr        r1, [pc, #0xb8]
0012a28c  ldr        r0, [pc, #0xa8]
0012a28e  bl         #0x1281e0
0012a292  mov.w      r5, #0xa40000
0012a296  movs       r3, #0x12
0012a298  mov.w      r2, #0x200
0012a29c  mov        r1, r5
0012a29e  ldr        r0, [pc, #0x98]
0012a2a0  bl         #0x1281e0
0012a2a4  ldr        r0, [pc, #0xa0]
0012a2a6  ldrb       r0, [r0]
0012a2a8  cmp        r0, #3
0012a2aa  beq        #0x12a2b6
0012a2ac  ldr        r0, [pc, #0x88]
0012a2ae  ldrb       r1, [r0, #1]
0012a2b0  cmp        r1, #1
0012a2b2  beq        #0x12a2c8
0012a2b4  b          #0x12a2e4
0012a2b6  ldr        r0, [pc, #0x80]
0012a2b8  movs       r1, #1
0012a2ba  strb       r1, [r0, #1]
0012a2bc  movs       r3, #0x13
0012a2be  movs       r2, #0
0012a2c0  mov        r1, r5
0012a2c2  bl         #0x1281e0
0012a2c6  b          #0x12a2e4
0012a2c8  movs       r2, #0
0012a2ca  strb       r2, [r0, #1]
0012a2cc  movs       r3, #0x13
0012a2ce  mov        r1, r5
0012a2d0  ldr        r0, [pc, #0x64]
0012a2d2  bl         #0x1281e0
0012a2d6  b          #0x12a2e4
0012a2d8  movs       r3, #0x13
0012a2da  movs       r2, #0
0012a2dc  ldr        r1, [pc, #0x6c]
0012a2de  ldr        r0, [pc, #0x58]
0012a2e0  bl         #0x1281e0
0012a2e4  ldr        r0, [sp, #0x14]
0012a2e6  bl         #0x129ed4
0012a2ea  ldr        r1, [pc, #0x48]
0012a2ec  movs       r0, #0
0012a2ee  str        r0, [r1]
0012a2f0  ldr        r1, [pc, #0x5c]
0012a2f2  strb       r0, [r1]
0012a2f4  subs       r0, r0, #1
0012a2f6  str        r0, [r7]
0012a2f8  movs       r2, #0
0012a2fa  movs       r3, #0x3e
0012a2fc  mov        r1, r2
0012a2fe  ldr        r0, [sp, #0xc]
0012a300  bl         #0x1281e0
0012a304  ldrb       r0, [r4]
0012a306  cmp        r0, #1
0012a308  bne        #0x12a314
0012a30a  ldr        r0, [pc, #0x48]
0012a30c  ldrb       r1, [r0]
0012a30e  and        r1, r1, #0x7f
0012a312  strb       r1, [r0]
0012a314  ldr        r0, [r6]
0012a316  b          #0x129ff2
0012a318  add        r2, sp, #0x1a0
0012a31a  movs       r2, r2
0012a31c  stm        r0!, {r2, r4}
0012a31e  movs       r2, r2
0012a320  stm        r0!, {r2}
0012a322  movs       r2, r2
0012a324  .data      ; 08b8
0012a326  movs       r2, r2
0012a328  .data      ; 28b8
0012a32a  movs       r2, r2
0012a32c  .data      ; 04b8
0012a32e  movs       r2, r2
0012a330  .data      ; 2cb8
0012a332  movs       r2, r2
0012a334  add        r2, sp, #0x190
0012a336  movs       r2, r2
0012a338  bkpt       #0
0012a33a  movs       r2, r2
0012a33c  .data      ; 26b8
0012a33e  movs       r2, r2
0012a340  stm        r0!, {r0, r3}
0012a342  movs       r2, r2
0012a344  subs       r0, r0, r0
0012a346  lsls       r0, r4, #2
0012a348  stm        r0!, {r4}
0012a34a  movs       r2, r2
0012a34c  adds       r0, r0, #0
0012a34e  lsls       r0, r4, #2
0012a350  stm        r0!, {r3}
0012a352  movs       r2, r2
0012a354  cmp        r6, #0x7c
0012a356  movs       r0, r4
0012a358  push       {r4, lr}
0012a35a  mov        r1, r0
0012a35c  ldr        r0, [r1, #8]
0012a35e  ldrb.w     r3, [r0, #0x78]
0012a362  cmp        r3, #1
0012a364  bne        #0x12a370
0012a366  ldrb       r3, [r0]
0012a368  and        r3, r3, #0x7f
0012a36c  strb       r3, [r0]
0012a36e  b          #0x12a3a0
0012a370  ldrb.w     r3, [r0, #0x78]
0012a374  cmp        r3, #1
0012a376  ble        #0x12a3a0
0012a378  ldrb.w     r3, [r0, #0x78]
0012a37c  subs       r3, r3, #2
0012a37e  movs       r4, #1
0012a380  lsl.w      r3, r4, r3
0012a384  ldr        r4, [pc, #0x1c]
0012a386  ldrb       r4, [r4]
0012a388  and.w      r2, r3, r4
0012a38c  cbz        r2, #0x12a398
0012a38e  ldrb       r3, [r0]
0012a390  orr        r3, r3, #0x80
0012a394  strb       r3, [r0]
0012a396  b          #0x12a3a0
0012a398  ldrb       r3, [r0]
0012a39a  and        r3, r3, #0x7f
0012a39e  strb       r3, [r0]
0012a3a0  pop        {r4, pc}
0012a3a2  movs       r0, r0
0012a3a4  .data      ; 18b8
0012a3a6  movs       r2, r2
0012a3a8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012a3ac  mov        r7, r0
0012a3ae  ldr        r5, [r7, #8]
0012a3b0  ldr        r0, [pc, #0x138]
0012a3b2  ldrb       r0, [r0]
0012a3b4  cbnz       r0, #0x12a3ba
0012a3b6  ldr        r6, [pc, #0x138]
0012a3b8  b          #0x12a3bc
0012a3ba  ldr        r6, [pc, #0x138]
0012a3bc  ldr        r0, [pc, #0x138]
0012a3be  ldr.w      r8, [r0]
0012a3c2  ldr        r0, [pc, #0x138]
0012a3c4  ldrb       r0, [r0]
0012a3c6  cmp        r0, #1
0012a3c8  beq        #0x12a3d2
0012a3ca  ldr        r0, [pc, #0x130]
0012a3cc  ldrb       r0, [r0]
0012a3ce  cmp        r0, #0
0012a3d0  bne        #0x12a4b8
0012a3d2  movs       r3, #0x2d
0012a3d4  movs       r2, #0
0012a3d6  mov        r1, r2
0012a3d8  mov        r0, r2
0012a3da  bl         #0x1281e0
0012a3de  mov        sb, r0
0012a3e0  movs       r3, #0x12
0012a3e2  mov.w      r2, #0x200
0012a3e6  mov        r1, r6
0012a3e8  ldr        r0, [pc, #0x114]
0012a3ea  bl         #0x1281e0
0012a3ee  movs       r4, #0
0012a3f0  b          #0x12a476
0012a3f2  ldr        r0, [pc, #0x10c]
0012a3f4  add.w      r0, r0, r4, lsr #3
0012a3f8  ldrb       r0, [r0]
0012a3fa  and        r1, r4, #7
0012a3fe  lsls       r0, r1
0012a400  and        r0, r0, #0x80
0012a404  cbz        r0, #0x12a472
0012a406  ldr        r1, [pc, #0xfc]
0012a408  ldrh       r1, [r1]
0012a40a  ldr        r0, [r5, #0x2c]
0012a40c  mla        r1, r4, r1, r0
0012a410  ldr        r0, [pc, #0xe4]
0012a412  ldr        r0, [r0]
0012a414  adds       r0, r0, #2
0012a416  cmp        r1, r0
0012a418  blo        #0x12a474
0012a41a  ldr        r0, [pc, #0xe0]
0012a41c  ldrb       r0, [r0]
0012a41e  cmp        r0, #1
0012a420  bne        #0x12a434
0012a422  ldr        r1, [pc, #0xe0]
0012a424  ldrh       r1, [r1]
0012a426  ldr        r0, [r5, #0x2c]
0012a428  mla        r0, r4, r1, r0
0012a42c  subs       r0, r0, #2
0012a42e  ldr        r1, [pc, #0xc8]
0012a430  str        r0, [r1]
0012a432  b          #0x12a44a
0012a434  ldr        r1, [pc, #0xcc]
0012a436  ldrh       r1, [r1]
0012a438  ldr        r0, [r5, #0x2c]
0012a43a  mla        r1, r4, r1, r0
0012a43e  ldr        r0, [pc, #0xb8]
0012a440  ldr        r0, [r0]
0012a442  adds       r0, r0, #2
0012a444  cmp        r1, r0
0012a446  beq        #0x12a44a
0012a448  b          #0x12a47c
0012a44a  ldr        r0, [pc, #0xb4]
0012a44c  add.w      r0, r0, r4, lsr #3
0012a450  ldrb       r0, [r0]
0012a452  and        r2, r4, #7
0012a456  movs       r1, #0x80
0012a458  asrs       r1, r2
0012a45a  bics       r0, r1
0012a45c  ldr        r1, [pc, #0xa0]
0012a45e  add.w      r1, r1, r4, lsr #3
0012a462  strb       r0, [r1]
0012a464  movs       r3, #0x13
0012a466  movs       r2, #0
0012a468  mov        r1, r6
0012a46a  ldr        r0, [pc, #0x94]
0012a46c  bl         #0x1281e0
0012a470  b          #0x12a47c
0012a472  b          #0x12a474
0012a474  adds       r4, r4, #1
0012a476  cmp.w      r4, #0x1000
0012a47a  blo        #0x12a3f2
0012a47c  nop        
0012a47e  movs       r0, #0
0012a480  ldr        r1, [pc, #0x84]
0012a482  str        r0, [r1]
0012a484  movs       r3, #0x2e
0012a486  movs       r2, #0
0012a488  mov        r1, r2
0012a48a  mov        r0, sb
0012a48c  bl         #0x1281e0
0012a490  ldr        r0, [pc, #0x68]
0012a492  ldrb       r0, [r0]
0012a494  cmp        r0, #1
0012a496  bne        #0x12a4b8
0012a498  cmp.w      r4, #0x1000
0012a49c  blo        #0x12a4a6
0012a49e  movs       r0, #4
0012a4a0  ldr        r1, [pc, #0x58]
0012a4a2  strb       r0, [r1]
0012a4a4  b          #0x12a4b8
0012a4a6  movs       r0, #3
0012a4a8  ldr        r1, [pc, #0x50]
0012a4aa  strb       r0, [r1]
0012a4ac  ldr        r0, [pc, #0x48]
0012a4ae  ldr        r0, [r0]
0012a4b0  sub.w      r0, r0, r8
0012a4b4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012a4b8  ldr        r0, [pc, #0x40]
0012a4ba  ldrb       r0, [r0]
0012a4bc  cmp        r0, #3
0012a4be  bne        #0x12a4e6
0012a4c0  ldr        r0, [pc, #0x40]
0012a4c2  ldrh       r0, [r0]
0012a4c4  cbz        r0, #0x12a4e6
0012a4c6  ldr        r0, [pc, #0x30]
0012a4c8  ldr        r1, [r5, #0x2c]
0012a4ca  ldr        r0, [r0]
0012a4cc  adds       r0, r0, #2
0012a4ce  subs       r0, r0, r1
0012a4d0  adds       r0, r0, #1
0012a4d2  ldr        r1, [pc, #0x30]
0012a4d4  ldrh       r1, [r1]
0012a4d6  udiv       r2, r0, r1
0012a4da  mls        r0, r1, r2, r0
0012a4de  cbnz       r0, #0x12a4e6
0012a4e0  movs       r0, #1
0012a4e2  ldr        r1, [pc, #0x18]
0012a4e4  strb       r0, [r1]
0012a4e6  movs       r0, #0
0012a4e8  b          #0x12a4b4
0012a4ea  movs       r0, r0
0012a4ec  stm        r0!, {r0, r3}
0012a4ee  movs       r2, r2
0012a4f0  subs       r0, r0, r0
0012a4f2  lsls       r0, r4, #2
0012a4f4  adds       r0, r0, #0
0012a4f6  lsls       r0, r4, #2
0012a4f8  add        r2, sp, #0x190
0012a4fa  movs       r2, r2
0012a4fc  stm        r0!, {r1, r3}
0012a4fe  movs       r2, r2
0012a500  stm        r0!, {r7}
0012a502  movs       r2, r2
0012a504  .data      ; 26b8
0012a506  movs       r2, r2
0012a508  stm        r0!, {r2}
0012a50a  movs       r2, r2
0012a50c  push.w     {r4, r5, r6, r7, r8, sb, lr}
0012a510  sub        sp, #0x5c
0012a512  mov        r7, r0
0012a514  mov        r4, r1
0012a516  ldr        r6, [r7, #8]
0012a518  add        r1, sp, #8
0012a51a  mov        r0, r6
0012a51c  bl         #0x1285ec
0012a520  ldr        r0, [r4, #0xc]
0012a522  str        r0, [r6, #0x7c]
0012a524  ldr        r0, [r4, #0x10]
0012a526  str.w      r0, [r6, #0x80]
0012a52a  ldr        r0, [pc, #0x280]
0012a52c  movs       r5, #0
0012a52e  str        r5, [r0]
0012a530  movs       r2, #0
0012a532  movs       r3, #0x2d
0012a534  mov        r1, r2
0012a536  mov        r0, r2
0012a538  bl         #0x1281e0
0012a53c  mov        r8, r0
0012a53e  mov        r0, r7
0012a540  bl         #0x1280d0
0012a544  cbz        r0, #0x12a574
0012a546  movs       r1, #0x6e
0012a548  mov        r0, r7
0012a54a  bl         #0x127f7e
0012a54e  mov        r1, r0
0012a550  cbz        r1, #0x12a558
0012a552  ldrb       r0, [r1]
0012a554  cmp        r0, #0xc0
0012a556  beq        #0x12a584
0012a558  add        r1, sp, #8
0012a55a  mov        r0, r6
0012a55c  bl         #0x127f60
0012a560  movs       r2, #0
0012a562  movs       r3, #0x2e
0012a564  mov        r1, r2
0012a566  mov        r0, r8
0012a568  bl         #0x1281e0
0012a56c  movs       r0, #0
0012a56e  add        sp, #0x5c
0012a570  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0012a574  movs       r2, #0
0012a576  movs       r3, #0x2e
0012a578  mov        r1, r2
0012a57a  mov        r0, r8
0012a57c  bl         #0x1281e0
0012a580  movs       r0, #0
0012a582  b          #0x12a56e
0012a584  movs       r3, #0
0012a586  movs       r2, #0x20
0012a588  add        r0, sp, #0x14
0012a58a  bl         #0x1281f6
0012a58e  movs       r2, #0
0012a590  movs       r3, #0x2e
0012a592  mov        r1, r2
0012a594  mov        r0, r8
0012a596  bl         #0x1281e0
0012a59a  ldr        r0, [sp, #0x2c]
0012a59c  ldr        r1, [r4, #8]
0012a59e  cmp        r0, r1
0012a5a0  beq        #0x12a69e
0012a5a2  ldrb       r0, [r4]
0012a5a4  lsls       r0, r0, #0x18
0012a5a6  bpl        #0x12a5ac
0012a5a8  movs       r0, #3
0012a5aa  b          #0x12a5ae
0012a5ac  movs       r0, #1
0012a5ae  strb.w     r0, [sp, #0x15]
0012a5b2  ldr        r0, [r4, #4]
0012a5b4  str        r0, [sp, #0x28]
0012a5b6  ldr        r0, [r4, #8]
0012a5b8  str        r0, [sp, #0x1c]
0012a5ba  str        r5, [sp, #0x20]
0012a5bc  ldr        r0, [r4, #8]
0012a5be  str        r0, [sp, #0x2c]
0012a5c0  str        r5, [sp, #0x30]
0012a5c2  movs       r2, #0
0012a5c4  movs       r3, #0x2d
0012a5c6  mov        r1, r2
0012a5c8  mov        r0, r2
0012a5ca  bl         #0x1281e0
0012a5ce  mov        r5, r0
0012a5d0  movs       r1, #0x70
0012a5d2  mov        r0, r7
0012a5d4  bl         #0x127f7e
0012a5d8  mov        r1, r0
0012a5da  cbz        r1, #0x12a5e2
0012a5dc  ldrb       r0, [r1]
0012a5de  cmp        r0, #0x85
0012a5e0  beq        #0x12a5fa
0012a5e2  add        r1, sp, #8
0012a5e4  mov        r0, r6
0012a5e6  bl         #0x127f60
0012a5ea  movs       r2, #0
0012a5ec  movs       r3, #0x2e
0012a5ee  mov        r1, r2
0012a5f0  mov        r0, r5
0012a5f2  bl         #0x1281e0
0012a5f6  movs       r0, #0
0012a5f8  b          #0x12a56e
0012a5fa  movs       r3, #0
0012a5fc  movs       r2, #0x20
0012a5fe  add        r0, sp, #0x34
0012a600  bl         #0x1281f6
0012a604  movs       r2, #0
0012a606  movs       r3, #0x2e
0012a608  mov        r1, r2
0012a60a  mov        r0, r5
0012a60c  bl         #0x1281e0
0012a610  movs       r2, #0
0012a612  movs       r3, #0x26
0012a614  mov        r1, r2
0012a616  add        r0, sp, #0x58
0012a618  bl         #0x1281e0
0012a61c  movs       r2, #0
0012a61e  movs       r3, #0x24
0012a620  mov        r1, r2
0012a622  add        r0, sp, #0x54
0012a624  bl         #0x1281e0
0012a628  ldrh.w     r0, [sp, #0x58]
0012a62c  ldrb.w     r1, [sp, #0x5a]
0012a630  subw       r0, r0, #0x7bc
0012a634  lsls       r0, r0, #9
0012a636  orr.w      r0, r0, r1, lsl #5
0012a63a  ldrb.w     r1, [sp, #0x5b]
0012a63e  and        r1, r1, #0x1f
0012a642  orrs       r0, r1
0012a644  ldrb.w     r1, [sp, #0x54]
0012a648  ldrb.w     r2, [sp, #0x55]
0012a64c  lsls       r1, r1, #0xb
0012a64e  orr.w      r1, r1, r2, lsl #5
0012a652  ldrb.w     r2, [sp, #0x56]
0012a656  orr.w      r1, r1, r2, lsr #1
0012a65a  strh.w     r1, [sp, #0x3c]
0012a65e  strh.w     r0, [sp, #0x3e]
0012a662  strh.w     r1, [sp, #0x40]
0012a666  strh.w     r0, [sp, #0x42]
0012a66a  strh.w     r1, [sp, #0x44]
0012a66e  strh.w     r0, [sp, #0x46]
0012a672  movs       r0, #0xd
0012a674  strb.w     r0, [sp, #0x48]
0012a678  movs       r2, #0x70
0012a67a  add        r1, sp, #0x34
0012a67c  movs       r0, #0
0012a67e  bl         #0x12808c
0012a682  movs       r2, #0x73
0012a684  add        r1, sp, #0x14
0012a686  bl         #0x12808c
0012a68a  mov        r8, r0
0012a68c  movs       r1, #0x6e
0012a68e  mov        r0, r7
0012a690  bl         #0x127f7e
0012a694  ldrb.w     r0, [sp, #0x35]
0012a698  subs       r0, r0, #1
0012a69a  uxth       r5, r0
0012a69c  b          #0x12a6f2
0012a69e  b          #0x12a790
0012a6a0  subs       r5, r5, #1
0012a6a2  uxth       r5, r5
0012a6a4  movs       r2, #0
0012a6a6  movs       r3, #0x2d
0012a6a8  mov        r1, r2
0012a6aa  mov        r0, r2
0012a6ac  bl         #0x1281e0
0012a6b0  mov        sb, r0
0012a6b2  movs       r1, #0x6e
0012a6b4  mov        r0, r7
0012a6b6  bl         #0x127f7e
0012a6ba  mov        r1, r0
0012a6bc  cbz        r1, #0x12a6c4
0012a6be  ldrb       r0, [r1]
0012a6c0  cmp        r0, #0x80
0012a6c2  bhs        #0x12a6dc
0012a6c4  add        r1, sp, #8
0012a6c6  mov        r0, r6
0012a6c8  bl         #0x127f60
0012a6cc  movs       r2, #0
0012a6ce  movs       r3, #0x2e
0012a6d0  mov        r1, r2
0012a6d2  mov        r0, sb
0012a6d4  bl         #0x1281e0
0012a6d8  movs       r0, #0
0012a6da  b          #0x12a56e
0012a6dc  movs       r2, #0x6e
0012a6de  mov        r0, r8
0012a6e0  bl         #0x12808c
0012a6e4  mov        r8, r0
0012a6e6  movs       r2, #0
0012a6e8  movs       r3, #0x2e
0012a6ea  mov        r1, r2
0012a6ec  mov        r0, sb
0012a6ee  bl         #0x1281e0
0012a6f2  cmp        r5, #0
0012a6f4  bne        #0x12a6a0
0012a6f6  strh.w     r8, [sp, #0x36]
0012a6fa  ldr        r0, [r4, #0xc]
0012a6fc  str        r0, [r6, #0x7c]
0012a6fe  ldr        r0, [r4, #0x10]
0012a700  str.w      r0, [r6, #0x80]
0012a704  movs       r2, #0
0012a706  movs       r3, #0x2d
0012a708  mov        r1, r2
0012a70a  mov        r0, r2
0012a70c  bl         #0x1281e0
0012a710  mov        r4, r0
0012a712  mov        r0, r7
0012a714  bl         #0x1280d0
0012a718  cbz        r0, #0x12a720
0012a71a  ldrb       r1, [r0]
0012a71c  cmp        r1, #0x85
0012a71e  beq        #0x12a738
0012a720  add        r1, sp, #8
0012a722  mov        r0, r6
0012a724  bl         #0x127f60
0012a728  movs       r2, #0
0012a72a  movs       r3, #0x2e
0012a72c  mov        r1, r2
0012a72e  mov        r0, r4
0012a730  bl         #0x1281e0
0012a734  movs       r0, #0
0012a736  b          #0x12a56e
0012a738  movs       r3, #0
0012a73a  movs       r2, #0x20
0012a73c  add        r1, sp, #0x34
0012a73e  bl         #0x1281f6
0012a742  movs       r1, #1
0012a744  mov        r0, r7
0012a746  bl         #0x127668
0012a74a  movs       r1, #0x6e
0012a74c  mov        r0, r7
0012a74e  bl         #0x127f7e
0012a752  cbz        r0, #0x12a75a
0012a754  ldrb       r1, [r0]
0012a756  cmp        r1, #0xc0
0012a758  beq        #0x12a772
0012a75a  add        r1, sp, #8
0012a75c  mov        r0, r6
0012a75e  bl         #0x127f60
0012a762  movs       r2, #0
0012a764  movs       r3, #0x2e
0012a766  mov        r1, r2
0012a768  mov        r0, r4
0012a76a  bl         #0x1281e0
0012a76e  movs       r0, #0
0012a770  b          #0x12a56e
0012a772  movs       r3, #0
0012a774  movs       r2, #0x20
0012a776  add        r1, sp, #0x14
0012a778  bl         #0x1281f6
0012a77c  movs       r1, #1
0012a77e  mov        r0, r7
0012a780  bl         #0x127668
0012a784  movs       r2, #0
0012a786  movs       r3, #0x2e
0012a788  mov        r1, r2
0012a78a  mov        r0, r4
0012a78c  bl         #0x1281e0
0012a790  add        r1, sp, #8
0012a792  mov        r0, r6
0012a794  bl         #0x127f60
0012a798  ldr        r4, [pc, #0x14]
0012a79a  movs       r3, #2
0012a79c  movs       r2, #0
0012a79e  str        r7, [sp]
0012a7a0  ldr        r4, [r4]
0012a7a2  mov        r1, r2
0012a7a4  mov        r0, r2
0012a7a6  blx        r4
0012a7a8  movs       r0, #1
0012a7aa  b          #0x12a56e
0012a7ac  .data      ; 00c0
0012a7ae  movs       r2, r2
0012a7b0  stm        r0!, {r2, r4}
0012a7b2  movs       r2, r2
0012a7b4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012a7b8  sub        sp, #0x14
0012a7ba  mov        r8, r0
0012a7bc  mov        r4, r2
0012a7be  mov        sb, r3
0012a7c0  ldr.w      r5, [r8, #8]
0012a7c4  ldr        r0, [r4, #0x1c]
0012a7c6  lsrs       r0, r0, #9
0012a7c8  ldrh       r1, [r5, #0x10]
0012a7ca  udiv       r2, r0, r1
0012a7ce  mls        r1, r1, r2, r0
0012a7d2  ldr        r0, [r4, #0x14]
0012a7d4  subs       r0, r0, #2
0012a7d6  ldrh       r2, [r5, #0x10]
0012a7d8  mla        r0, r0, r2, r1
0012a7dc  str        r0, [sp, #0xc]
0012a7de  ldr        r1, [r5, #0x1c]
0012a7e0  ldr        r0, [sp, #0xc]
0012a7e2  add        r0, r1
0012a7e4  ldr        r1, [r5, #4]
0012a7e6  add        r0, r1
0012a7e8  str        r0, [sp, #0x10]
0012a7ea  movs       r7, #0
0012a7ec  mov        r6, sb
0012a7ee  ldr        r0, [r4, #0x1c]
0012a7f0  lsrs       r0, r0, #9
0012a7f2  ldrh       r1, [r5, #0x10]
0012a7f4  udiv       r2, r0, r1
0012a7f8  mls        r0, r1, r2, r0
0012a7fc  str        r0, [sp, #8]
0012a7fe  ldr        r0, [sp, #8]
0012a800  add        r0, sb
0012a802  ldrh       r1, [r5, #0x10]
0012a804  cmp        r0, r1
0012a806  bls        #0x12a814
0012a808  ldrh       r1, [r5, #0x10]
0012a80a  ldr        r0, [sp, #8]
0012a80c  subs       r7, r1, r0
0012a80e  sub.w      r6, sb, r7
0012a812  b          #0x12a818
0012a814  mov        r7, sb
0012a816  movs       r6, #0
0012a818  movs       r3, #1
0012a81a  mov        r2, r7
0012a81c  str.w      r8, [sp]
0012a820  ldr.w      ip, [pc, #0x140]
0012a824  ldr        r1, [sp, #0x18]
0012a826  ldr        r0, [sp, #0x10]
0012a828  ldr.w      ip, [ip]
0012a82c  blx        ip
0012a82e  cbz        r0, #0x12a83c
0012a830  movs       r0, #3
0012a832  strb       r0, [r5, #1]
0012a834  movs       r0, #0
0012a836  add        sp, #0x24
0012a838  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012a83c  ldr        r1, [pc, #0x128]
0012a83e  ldr        r0, [sp, #0x18]
0012a840  cmp        r0, r1
0012a842  beq        #0x12a864
0012a844  ldr        r0, [r4, #0x1c]
0012a846  add.w      r0, r0, r7, lsl #9
0012a84a  str        r0, [r4, #0x1c]
0012a84c  ldr        r0, [r4, #0x18]
0012a84e  add.w      r0, r0, r7, lsl #9
0012a852  str        r0, [r4, #0x18]
0012a854  ldr        r1, [r4, #8]
0012a856  ldr        r0, [r4, #0x1c]
0012a858  cmp        r0, r1
0012a85a  bls        #0x12a864
0012a85c  ldr        r0, [r4, #8]
0012a85e  add.w      r0, r0, r7, lsl #9
0012a862  str        r0, [r4, #8]
0012a864  cbnz       r6, #0x12a86a
0012a866  movs       r0, #1
0012a868  b          #0x12a836
0012a86a  ldrh       r0, [r5, #0x10]
0012a86c  udiv       sl, r6, r0
0012a870  cmp.w      sl, #0
0012a874  beq        #0x12a8e0
0012a876  mov.w      fp, #0
0012a87a  b          #0x12a8dc
0012a87c  mov        r1, r4
0012a87e  mov        r0, r8
0012a880  bl         #0x127184
0012a884  str        r0, [r4, #0x14]
0012a886  ldr        r1, [r5, #0x1c]
0012a888  ldr        r0, [r4, #0x14]
0012a88a  subs       r0, r0, #2
0012a88c  ldrh       r2, [r5, #0x10]
0012a88e  mla        r0, r0, r2, r1
0012a892  ldr        r1, [r5, #4]
0012a894  add        r0, r1
0012a896  str        r0, [sp, #0x10]
0012a898  str.w      r8, [sp]
0012a89c  ldrh       r2, [r5, #0x10]
0012a89e  mla        r0, fp, r2, r7
0012a8a2  ldr        r3, [sp, #0x18]
0012a8a4  add.w      r1, r3, r0, lsl #9
0012a8a8  movs       r3, #1
0012a8aa  ldr.w      ip, [pc, #0xb8]
0012a8ae  ldr        r0, [sp, #0x10]
0012a8b0  ldr.w      ip, [ip]
0012a8b4  blx        ip
0012a8b6  ldrh       r0, [r5, #0x10]
0012a8b8  ldr        r1, [r4, #0x1c]
0012a8ba  add.w      r0, r1, r0, lsl #9
0012a8be  str        r0, [r4, #0x1c]
0012a8c0  ldrh       r0, [r5, #0x10]
0012a8c2  lsls       r0, r0, #9
0012a8c4  str        r0, [r4, #0x18]
0012a8c6  ldr        r1, [r4, #8]
0012a8c8  ldr        r0, [r4, #0x1c]
0012a8ca  cmp        r0, r1
0012a8cc  bls        #0x12a8d8
0012a8ce  ldrh       r0, [r5, #0x10]
0012a8d0  ldr        r1, [r4, #8]
0012a8d2  add.w      r0, r1, r0, lsl #9
0012a8d6  str        r0, [r4, #8]
0012a8d8  add.w      fp, fp, #1
0012a8dc  cmp        fp, sl
0012a8de  blo        #0x12a87c
0012a8e0  ldrh       r0, [r5, #0x10]
0012a8e2  udiv       r1, r6, r0
0012a8e6  mls        r6, r0, r1, r6
0012a8ea  cbnz       r6, #0x12a8f0
0012a8ec  movs       r0, #1
0012a8ee  b          #0x12a836
0012a8f0  ldrh       r0, [r5, #0x10]
0012a8f2  ldr        r1, [r4, #0x18]
0012a8f4  cmp.w      r1, r0, lsl #9
0012a8f8  bne        #0x12a90c
0012a8fa  mov        r1, r4
0012a8fc  mov        r0, r8
0012a8fe  bl         #0x127184
0012a902  str        r0, [r4, #0x14]
0012a904  ldr        r0, [r4, #0x14]
0012a906  cbnz       r0, #0x12a90c
0012a908  movs       r0, #0
0012a90a  b          #0x12a836
0012a90c  ldr        r1, [r5, #0x1c]
0012a90e  ldr        r0, [r4, #0x14]
0012a910  subs       r0, r0, #2
0012a912  ldrh       r2, [r5, #0x10]
0012a914  mla        r0, r0, r2, r1
0012a918  ldr        r1, [r5, #4]
0012a91a  add        r0, r1
0012a91c  str        r0, [sp, #0x10]
0012a91e  str.w      r8, [sp]
0012a922  ldrh       r0, [r5, #0x10]
0012a924  mla        r0, sl, r0, r7
0012a928  ldr        r2, [sp, #0x18]
0012a92a  add.w      r1, r2, r0, lsl #9
0012a92e  movs       r3, #1
0012a930  mov        r2, r6
0012a932  ldr.w      ip, [pc, #0x30]
0012a936  ldr        r0, [sp, #0x10]
0012a938  ldr.w      ip, [ip]
0012a93c  blx        ip
0012a93e  ldr        r0, [r4, #0x1c]
0012a940  add.w      r0, r0, r6, lsl #9
0012a944  str        r0, [r4, #0x1c]
0012a946  ldr        r0, [r4, #0x18]
0012a948  add.w      r0, r0, r6, lsl #9
0012a94c  str        r0, [r4, #0x18]
0012a94e  ldr        r1, [r4, #8]
0012a950  ldr        r0, [r4, #0x1c]
0012a952  cmp        r0, r1
0012a954  bls        #0x12a95e
0012a956  ldr        r0, [r4, #8]
0012a958  add.w      r0, r0, r6, lsl #9
0012a95c  str        r0, [r4, #8]
0012a95e  movs       r0, #1
0012a960  b          #0x12a836
0012a962  movs       r0, r0
0012a964  stm        r0!, {r2, r4}
0012a966  movs       r2, r2
0012a968  rev        r0, r0
0012a96a  movs       r2, r2
0012a96c  strb       r1, [r5, #0x1c]
0012a96e  movs       r2, r2
0012a970  strb       r1, [r7, #7]
0012a972  movs       r2, r2
0012a974  ldr        r0, [pc, #0x274]
0012a976  movs       r2, r2
0012a978  strh       r1, [r6, r6]
0012a97a  movs       r2, r2
0012a97c  ldrh       r7, [r4, #0xc]
0012a97e  movs       r2, r2
0012a980  ldrb       r1, [r5, r2]
0012a982  movs       r2, r2
0012a984  strh       r5, [r4, r3]
0012a986  movs       r2, r2
0012a988  ldr        r6, [pc, #0x2e4]
0012a98a  movs       r2, r2
0012a98c  strb       r1, [r5, r7]
0012a98e  movs       r2, r2
0012a990  ldr        r3, [r1, r5]
0012a992  movs       r2, r2
0012a994  ldr        r5, [r6, #0x10]
0012a996  movs       r2, r2
0012a998  ldrh       r5, [r6, #0x24]
0012a99a  movs       r2, r2
0012a99c  str        r1, [r2, #0x4c]
0012a99e  movs       r2, r2
0012a9a0  ldrsh      r1, [r0, r2]
0012a9a2  movs       r2, r2
0012a9a4  str        r5, [r4, #0x4c]
0012a9a6  movs       r2, r2
0012a9a8  ldr        r5, [r0, #0xc]
0012a9aa  movs       r2, r2
0012a9ac  str        r5, [r4, #0x74]
0012a9ae  movs       r2, r2
0012a9b0  strh       r1, [r0, r5]
0012a9b2  movs       r2, r2
0012a9b4  strh       r1, [r7, r4]
0012a9b6  movs       r2, r2
0012a9b8  ldr        r4, [pc, #0x154]
0012a9ba  movs       r2, r2
0012a9bc  str        r1, [r6]
0012a9be  movs       r2, r2
0012a9c0  ldr        r2, [pc, #0xc4]
0012a9c2  movs       r2, r2
0012a9c4  ldrh       r3, [r0, #0xe]
0012a9c6  movs       r2, r2
0012a9c8  ldrh       r3, [r7, #0xc]
0012a9ca  movs       r2, r2
0012a9cc  ldr        r1, [pc, #0x3d4]
0012a9ce  movs       r2, r2
0012a9d0  ldrb       r1, [r0, r1]
0012a9d2  movs       r2, r2
0012a9d4  ldr        r3, [pc, #0x234]
0012a9d6  movs       r2, r2
0012a9d8  strh       r1, [r1, #0x30]
0012a9da  movs       r2, r2
0012a9dc  ldr        r3, [pc, #0x1d4]
0012a9de  movs       r2, r2
0012a9e0  ldrsb      r5, [r5, r6]
0012a9e2  movs       r2, r2
0012a9e4  ldrh       r5, [r5, r0]
0012a9e6  movs       r2, r2
0012a9e8  str        r5, [r1, r1]
0012a9ea  movs       r3, r6
0012a9ec  ldr        r5, [pc, #0x15c]
0012a9ee  lsls       r1, r0, #1
0012a9f0  adcs       r7, r2
0012a9f2  lsls       r6, r2, #1
0012a9f4  adcs       r1, r0
0012a9f6  lsls       r3, r0, #1
0012a9f8  ldr        r4, [pc, #0x118]
0012a9fa  muls       r1, r0, r1
0012a9fc  str        r1, [r0, r1]
0012a9fe  lsls       r5, r0, #1
0012aa00  ldrsb      r1, [r0, r1]
0012aa02  lsls       r1, r1, #1
0012aa04  ldr        r4, [r2, r1]
0012aa06  lsls       r4, r2, #1
0012aa08  str        r2, [r1, r1]
0012aa0a  lsls       r7, r0, #1
0012aa0c  str        r2, [r1, r1]
0012aa0e  bxns       r8
0012aa10  ldr        r5, [pc, #0x108]
0012aa12  lsls       r0, r2, #1
0012aa14  ldr        r1, [pc, #0x11c]
0012aa16  lsls       r6, r0, #1
0012aa18  strh       r4, [r1, r1]
0012aa1a  lsls       r3, r0, #1
0012aa1c  strh       r1, [r0, r5]
0012aa1e  lsls       r6, r0, #1
0012aa20  bxns       sb
0012aa22  lsls       r7, r0, #1
0012aa24  ldr        r5, [pc, #0x15c]
0012aa26  lsls       r6, r2, #1
0012aa28  ldr        r5, [pc, #0x104]
0012aa2a  lsls       r6, r2, #1
0012aa2c  adcs       r1, r0
0012aa2e  lsls       r0, r3, #1
0012aa30  adcs       r1, r0
0012aa32  movs       r0, r0
0012aa34  str        r5, [r1, r1]
0012aa36  movs       r1, r6
0012aa38  str        r5, [r1, r1]
0012aa3a  movs       r2, r6
0012aa3c  adds       r4, #0x4d
0012aa3e  lsls       r1, r0, #1
0012aa40  ldr        r7, [pc, #0x140]
0012aa42  lsls       r3, r2, #1
0012aa44  muls       r1, r0, r1
0012aa46  lsls       r4, r2, #1
0012aa48  adds       r3, #0x4d
0012aa4a  lsls       r5, r2, #1
0012aa4c  cmp        r2, #0x2a
0012aa4e  movs       r0, r4
0012aa50  cmp        r2, #0x2a
0012aa52  movs       r0, r0
0012aa54  cmp        r2, #0x2a
0012aa56  movs       r0, r4
0012aa58  cmp        r2, #0x2a
0012aa5a  movs       r0, r0
0012aa5c  str        r2, [r5, #0x60]
0012aa5e  movs       r0, r0
0012aa60  str        r2, [r5, #0x40]
0012aa62  movs       r0, r0
0012aa64  movs       r0, r0
0012aa66  movs       r0, r0
0012aa68  movs       r0, r0
0012aa6a  movs       r0, r0
0012aa6c  movs       r0, r0
0012aa6e  movs       r0, r0
0012aa70  movs       r0, r0
0012aa72  movs       r0, r0
0012aa74  movs       r0, r0
0012aa76  movs       r0, r0
0012aa78  movs       r0, r0
0012aa7a  movs       r0, r0
0012aa7c  movs       r0, r0
0012aa7e  movs       r0, r0
0012aa80  movs       r0, r0
0012aa82  movs       r0, r0
0012aa84  movs       r0, r0
0012aa86  movs       r0, r0
0012aa88  movs       r0, r0
0012aa8a  movs       r0, r0
0012aa8c  movs       r0, r0
0012aa8e  movs       r0, r0
0012aa90  movs       r0, r0
0012aa92  movs       r0, r0
0012aa94  movs       r0, r0
0012aa96  movs       r0, r0
0012aa98  movs       r0, r0
0012aa9a  movs       r0, r0
0012aa9c  movs       r0, r0
0012aa9e  movs       r0, r0
0012aaa0  movs       r0, r0
0012aaa2  movs       r0, r0
0012aaa4  movs       r0, r0
0012aaa6  movs       r0, r0
0012aaa8  movs       r0, r0
0012aaaa  movs       r0, r0
0012aaac  movs       r0, r0
0012aaae  movs       r0, r0
0012aab0  movs       r0, r0
0012aab2  movs       r0, r0
0012aab4  movs       r0, r0
0012aab6  movs       r0, r0
0012aab8  movs       r0, r0
0012aaba  movs       r0, r0
0012aabc  movs       r0, r0
0012aabe  movs       r0, r0
0012aac0  movs       r0, r0
0012aac2  movs       r0, r0
0012aac4  movs       r0, r0
0012aac6  movs       r0, r0
0012aac8  movs       r0, r0
0012aaca  movs       r0, r0
0012aacc  movs       r0, r0
0012aace  movs       r0, r0
0012aad0  movs       r0, r0
0012aad2  movs       r0, r0
0012aad4  movs       r0, r0
0012aad6  movs       r0, r0
0012aad8  movs       r0, r0
0012aada  movs       r0, r0
0012aadc  movs       r0, r0
0012aade  movs       r0, r0
0012aae0  movs       r0, r0
0012aae2  movs       r0, r0
0012aae4  movs       r0, r0
0012aae6  movs       r0, r0
0012aae8  movs       r0, r0
0012aaea  movs       r0, r0
0012aaec  movs       r0, r0
0012aaee  movs       r0, r0
0012aaf0  movs       r0, r0
0012aaf2  movs       r0, r0
0012aaf4  movs       r0, r0
0012aaf6  movs       r0, r0
0012aaf8  movs       r0, r0
0012aafa  movs       r0, r0
0012aafc  movs       r0, r0
0012aafe  movs       r0, r0
0012ab00  movs       r0, r0
0012ab02  movs       r0, r0
0012ab04  movs       r0, r0
0012ab06  movs       r0, r0
0012ab08  movs       r0, r0
0012ab0a  movs       r0, r0
0012ab0c  movs       r0, r0
0012ab0e  movs       r0, r0
0012ab10  movs       r0, r0
0012ab12  movs       r0, r0
0012ab14  movs       r0, r0
0012ab16  movs       r0, r0
0012ab18  movs       r0, r0
0012ab1a  movs       r0, r0
0012ab1c  movs       r0, r0
0012ab1e  movs       r0, r0
0012ab20  movs       r0, r0
0012ab22  movs       r0, r0
0012ab24  movs       r0, r0
0012ab26  movs       r0, r0
0012ab28  movs       r0, r0
0012ab2a  movs       r0, r0
0012ab2c  movs       r0, r0
0012ab2e  movs       r0, r0
0012ab30  movs       r0, r0
0012ab32  movs       r0, r0
0012ab34  movs       r0, r0
0012ab36  movs       r0, r0
0012ab38  movs       r0, r0
0012ab3a  movs       r0, r0
0012ab3c  movs       r0, r0
0012ab3e  movs       r0, r0
0012ab40  movs       r0, r0
0012ab42  movs       r0, r0
0012ab44  movs       r0, r0
0012ab46  movs       r0, r0
0012ab48  movs       r0, r0
0012ab4a  movs       r0, r0
0012ab4c  movs       r0, r0
0012ab4e  movs       r0, r0
0012ab50  movs       r0, r0
0012ab52  movs       r0, r0
0012ab54  movs       r0, r0
0012ab56  movs       r0, r0
0012ab58  movs       r0, r0
0012ab5a  movs       r0, r0
0012ab5c  movs       r0, r0
0012ab5e  movs       r0, r0
0012ab60  movs       r0, r0
0012ab62  movs       r0, r0
0012ab64  movs       r0, r0
0012ab66  movs       r0, r0
0012ab68  movs       r0, r0
0012ab6a  movs       r0, r0
0012ab6c  movs       r0, r0
0012ab6e  movs       r0, r0
0012ab70  movs       r0, r0
0012ab72  movs       r0, r0
0012ab74  movs       r0, r0
0012ab76  movs       r0, r0
0012ab78  movs       r0, r0
0012ab7a  movs       r0, r0
0012ab7c  movs       r0, r0
0012ab7e  movs       r0, r0
0012ab80  movs       r0, r0
0012ab82  movs       r0, r0
0012ab84  movs       r0, r0
0012ab86  movs       r0, r0
0012ab88  movs       r0, r0
0012ab8a  movs       r0, r0
0012ab8c  movs       r0, r0
0012ab8e  movs       r0, r0
0012ab90  movs       r0, r0
0012ab92  movs       r0, r0
0012ab94  movs       r0, r0
0012ab96  movs       r0, r0
0012ab98  movs       r0, r0
0012ab9a  movs       r0, r0
0012ab9c  movs       r0, r0
0012ab9e  movs       r0, r0
0012aba0  movs       r0, r0
0012aba2  movs       r0, r0
0012aba4  movs       r0, r0
0012aba6  movs       r0, r0
0012aba8  movs       r0, r0
0012abaa  movs       r0, r0
0012abac  movs       r0, r0
0012abae  movs       r0, r0
0012abb0  movs       r0, r0
0012abb2  movs       r0, r0
0012abb4  movs       r0, r0
0012abb6  movs       r0, r0
0012abb8  movs       r0, r0
0012abba  movs       r0, r0
0012abbc  movs       r0, r0
0012abbe  movs       r0, r0
0012abc0  movs       r0, r0
0012abc2  movs       r0, r0
0012abc4  movs       r0, r0
0012abc6  movs       r0, r0
0012abc8  movs       r0, r0
0012abca  movs       r0, r0
0012abcc  movs       r0, r0
0012abce  movs       r0, r0
0012abd0  movs       r0, r0
0012abd2  movs       r0, r0
0012abd4  movs       r0, r0
0012abd6  movs       r0, r0
0012abd8  movs       r0, r0
0012abda  movs       r0, r0
0012abdc  movs       r0, r0
0012abde  movs       r0, r0
0012abe0  movs       r0, r0
0012abe2  movs       r0, r0
0012abe4  movs       r0, r0
0012abe6  movs       r0, r0
0012abe8  movs       r0, r0
0012abea  movs       r0, r0
0012abec  movs       r0, r0
0012abee  movs       r0, r0
0012abf0  movs       r0, r0
0012abf2  movs       r0, r0
0012abf4  movs       r0, r0
0012abf6  movs       r0, r0
0012abf8  movs       r0, r0
0012abfa  movs       r0, r0
0012abfc  movs       r0, r0
0012abfe  movs       r0, r0
0012ac00  movs       r0, r0
0012ac02  movs       r0, r0
0012ac04  movs       r0, r0
0012ac06  movs       r0, r0
0012ac08  movs       r0, r0
0012ac0a  movs       r0, r0
0012ac0c  movs       r0, r0
0012ac0e  movs       r0, r0
0012ac10  movs       r0, r0
0012ac12  movs       r0, r0
0012ac14  movs       r0, r0
0012ac16  movs       r0, r0
0012ac18  movs       r0, r0
0012ac1a  movs       r0, r0
0012ac1c  movs       r0, r0
0012ac1e  movs       r0, r0
0012ac20  movs       r0, r0
0012ac22  movs       r0, r0
0012ac24  movs       r0, r0
0012ac26  movs       r0, r0
0012ac28  movs       r0, r0
0012ac2a  movs       r0, r0
0012ac2c  movs       r0, r0
0012ac2e  movs       r0, r0
0012ac30  movs       r0, r0
0012ac32  movs       r0, r0
0012ac34  movs       r0, r0
0012ac36  movs       r0, r0
0012ac38  movs       r0, r0
0012ac3a  movs       r0, r0
0012ac3c  movs       r0, r0
0012ac3e  movs       r0, r0
0012ac40  movs       r0, r0
0012ac42  movs       r0, r0
0012ac44  movs       r0, r0
0012ac46  movs       r0, r0
0012ac48  movs       r0, r0
0012ac4a  movs       r0, r0
0012ac4c  movs       r0, r0
0012ac4e  movs       r0, r0
0012ac50  movs       r0, r0
0012ac52  movs       r0, r0
0012ac54  movs       r0, r0
0012ac56  movs       r0, r0
0012ac58  movs       r0, r0
0012ac5a  movs       r0, r0
0012ac5c  movs       r0, r0
0012ac5e  movs       r0, r0
0012ac60  movs       r0, r0
0012ac62  movs       r0, r0
0012ac64  movs       r0, r0
0012ac66  movs       r0, r0
