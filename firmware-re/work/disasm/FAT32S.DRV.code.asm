; FAT32S.DRV  code seg file=0x800..0x8030 runtime=0x123800..0x12b030 mode=arm32 insns=12771 skipped=25
; export=0x12ab38 init=0x126585 exit=0x124b55 data=0x12c000..0x12c044 extra(file off,size)=0x9000,0x9400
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
00123824  .data      ; 00b8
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
00123840  .data      ; 00b8
00123842  movs       r2, r2
00123844  pop        {r4, r6, r7, pc}
00123846  movs       r2, r2
00123848  cbnz       r0, #0x1238c0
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
00123870  .data      ; 00b8
00123872  movs       r2, r2
00123874  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00123878  sub        sp, #0x50
0012387a  mov        r5, r2
0012387c  ldr        r7, [sp, #0x54]
0012387e  movs       r6, #1
00123880  mov.w      r8, #0
00123884  ldrh       r0, [r5]
00123886  movw       r1, #0xfeff
0012388a  cmp        r0, r1
0012388c  bne        #0x123918
0012388e  movs       r4, #0
00123890  b          #0x1238a8
00123892  adds       r0, r5, #2
00123894  ldrh.w     r0, [r0, r4, lsl #1]
00123898  cbnz       r0, #0x12389c
0012389a  b          #0x1238ac
0012389c  add.w      r0, r8, #1
001238a0  uxth.w     r8, r0
001238a4  adds       r0, r4, #1
001238a6  uxtb       r4, r0
001238a8  cmp        r4, #0xff
001238aa  blt        #0x123892
001238ac  nop        
001238ae  movs       r0, #1
001238b0  add        r1, sp, #0x40
001238b2  add        r3, sp, #0x34
001238b4  mov        r2, r8
001238b6  strd       r1, r0, [sp]
001238ba  adds       r1, r5, #2
001238bc  ldr        r0, [sp, #0x50]
001238be  bl         #0x124484
001238c2  mov        fp, r0
001238c4  cmp.w      fp, #0
001238c8  bge        #0x1238d2
001238ca  movs       r0, #0
001238cc  add        sp, #0x5c
001238ce  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001238d2  mov.w      sl, #0
001238d6  movs       r4, #0
001238d8  b          #0x1238f0
001238da  lsl.w      r0, sl, #7
001238de  orr.w      r0, r0, sl, lsr #1
001238e2  add        r1, sp, #0x34
001238e4  ldrb       r1, [r1, r4]
001238e6  add        r0, r1
001238e8  and        sl, r0, #0xff
001238ec  adds       r0, r4, #1
001238ee  uxtb       r4, r0
001238f0  cmp        r4, #0xb
001238f2  blt        #0x1238da
001238f4  movs       r0, #0xd
001238f6  sdiv       r1, r8, r0
001238fa  mls        r0, r0, r1, r8
001238fe  cbz        r0, #0x12390e
00123900  movs       r0, #0xd
00123902  sdiv       r0, r8, r0
00123906  adds       r0, r0, #1
00123908  add        r0, r6
0012390a  uxtb       r6, r0
0012390c  b          #0x123918
0012390e  movs       r0, #0xd
00123910  sdiv       r0, r8, r0
00123914  add        r0, r6
00123916  uxtb       r6, r0
00123918  ldr        r0, [pc, #0x1ec]
0012391a  ldrb       r0, [r0]
0012391c  cmp        r0, #1
0012391e  bne        #0x123926
00123920  ldr        r0, [sp, #0x50]
00123922  bl         #0x12802c
00123926  movs       r3, #0x2d
00123928  movs       r2, #0
0012392a  mov        r1, r2
0012392c  mov        r0, r2
0012392e  bl         #0x128000
00123932  str        r0, [sp, #0x48]
00123934  mov        r1, r6
00123936  ldr        r0, [sp, #0x50]
00123938  bl         #0x127f18
0012393c  str        r0, [sp, #0x4c]
0012393e  movs       r3, #0x2e
00123940  movs       r2, #0
00123942  mov        r1, r2
00123944  ldr        r0, [sp, #0x48]
00123946  bl         #0x128000
0012394a  ldr        r0, [sp, #0x4c]
0012394c  cbnz       r0, #0x123952
0012394e  movs       r0, #0
00123950  b          #0x1238cc
00123952  ldrh       r0, [r5]
00123954  movw       r1, #0xfeff
00123958  cmp        r0, r1
0012395a  bne        #0x123a2e
0012395c  movs       r3, #1
0012395e  movs       r2, #0x20
00123960  movs       r1, #0xff
00123962  add        r0, sp, #0xc
00123964  bl         #0x128016
00123968  movs       r0, #0x40
0012396a  str        r0, [sp, #0x44]
0012396c  movs       r0, #0xf
0012396e  strb.w     r0, [sp, #0x17]
00123972  movs       r0, #0
00123974  strb.w     r0, [sp, #0x18]
00123978  strb.w     sl, [sp, #0x19]
0012397c  strh.w     r0, [sp, #0x26]
00123980  b          #0x123a2a
00123982  subs       r0, r6, #1
00123984  ldr        r1, [sp, #0x44]
00123986  orrs       r0, r1
00123988  uxtb       r0, r0
0012398a  strb.w     r0, [sp, #0xc]
0012398e  mov.w      sb, #0
00123992  movs       r4, #1
00123994  b          #0x123a06
00123996  ldr        r0, [pc, #0x174]
00123998  lsls       r0, r4
0012399a  and        r0, r0, #0x80000000
0012399e  cbz        r0, #0x123a02
001239a0  adds       r0, r4, #1
001239a2  ldr        r1, [pc, #0x168]
001239a4  lsls       r1, r0
001239a6  and        r0, r1, #0x80000000
001239aa  cbz        r0, #0x123a02
001239ac  adds       r0, r5, #2
001239ae  add.w      r1, r0, sb
001239b2  subs       r0, r6, #2
001239b4  add.w      r2, r0, r0, lsl #2
001239b8  add.w      r0, r2, r0, lsl #3
001239bc  ldrb.w     r0, [r1, r0, lsl #1]
001239c0  add        r1, sp, #0xc
001239c2  strb       r0, [r1, r4]
001239c4  adds       r0, r5, #2
001239c6  add        r0, sb
001239c8  adds       r0, r0, #1
001239ca  subs       r1, r6, #2
001239cc  add.w      r2, r1, r1, lsl #2
001239d0  add.w      r1, r2, r1, lsl #3
001239d4  ldrb.w     r0, [r0, r1, lsl #1]
001239d8  add        r1, sp, #0xc
001239da  add        r1, r4
001239dc  strb       r0, [r1, #1]
001239de  adds       r0, r5, #2
001239e0  add.w      r1, r0, sb
001239e4  subs       r0, r6, #2
001239e6  add.w      r2, r0, r0, lsl #2
001239ea  add.w      r0, r2, r0, lsl #3
001239ee  ldrh.w     r0, [r1, r0, lsl #1]
001239f2  cbnz       r0, #0x1239f6
001239f4  b          #0x123a0a
001239f6  adds       r0, r4, #1
001239f8  uxtb       r4, r0
001239fa  add.w      r0, sb, #2
001239fe  and        sb, r0, #0xff
00123a02  adds       r0, r4, #1
00123a04  uxtb       r4, r0
00123a06  cmp        r4, #0x20
00123a08  blt        #0x123996
00123a0a  nop        
00123a0c  movs       r0, #0
00123a0e  str        r0, [sp, #0x44]
00123a10  add        r1, sp, #0xc
00123a12  ldr        r0, [sp, #0x50]
00123a14  bl         #0x127eec
00123a18  movs       r1, #0x6e
00123a1a  ldr        r0, [sp, #0x50]
00123a1c  bl         #0x127e08
00123a20  cbnz       r0, #0x123a26
00123a22  movs       r0, #0
00123a24  b          #0x1238cc
00123a26  subs       r0, r6, #1
00123a28  uxtb       r6, r0
00123a2a  cmp        r6, #1
00123a2c  bgt        #0x123982
00123a2e  movs       r3, #1
00123a30  movs       r2, #0x20
00123a32  movs       r1, #0
00123a34  add        r0, sp, #0xc
00123a36  bl         #0x128016
00123a3a  ldrh       r0, [r5]
00123a3c  movw       r1, #0xfeff
00123a40  cmp        r0, r1
00123a42  beq        #0x123a52
00123a44  movs       r3, #0
00123a46  movs       r2, #0xb
00123a48  mov        r1, r5
00123a4a  add        r0, sp, #0xc
00123a4c  bl         #0x128016
00123a50  b          #0x123a5e
00123a52  movs       r3, #0
00123a54  movs       r2, #0xb
00123a56  add        r1, sp, #0x34
00123a58  add        r0, sp, #0xc
00123a5a  bl         #0x128016
00123a5e  movs       r3, #0x26
00123a60  movs       r2, #0
00123a62  mov        r1, r2
00123a64  add        r0, sp, #0x30
00123a66  bl         #0x128000
00123a6a  movs       r3, #0x24
00123a6c  movs       r2, #0
00123a6e  mov        r1, r2
00123a70  add        r0, sp, #0x2c
00123a72  bl         #0x128000
00123a76  ldrb       r0, [r7, #0xb]
00123a78  strb.w     r0, [sp, #0x17]
00123a7c  ldr        r0, [r7, #0x1c]
00123a7e  str        r0, [sp, #0x28]
00123a80  ldrh       r0, [r7, #0x14]
00123a82  strh.w     r0, [sp, #0x20]
00123a86  ldrh       r0, [r7, #0x1a]
00123a88  strh.w     r0, [sp, #0x26]
00123a8c  ldrh       r0, [r7, #0xe]
00123a8e  strh.w     r0, [sp, #0x1a]
00123a92  ldrh       r0, [r7, #0x10]
00123a94  strh.w     r0, [sp, #0x1c]
00123a98  ldrh.w     r0, [sp, #0x30]
00123a9c  subw       r0, r0, #0x7bc
00123aa0  lsls       r0, r0, #9
00123aa2  ldrb.w     r1, [sp, #0x32]
00123aa6  orr.w      r0, r0, r1, lsl #5
00123aaa  ldrb.w     r1, [sp, #0x33]
00123aae  and        r1, r1, #0x1f
00123ab2  orrs       r0, r1
00123ab4  uxth       r0, r0
00123ab6  strh.w     r0, [sp, #0x22]
00123aba  ldrb.w     r1, [sp, #0x2c]
00123abe  lsls       r1, r1, #0xb
00123ac0  ldrb.w     r2, [sp, #0x2d]
00123ac4  orr.w      r1, r1, r2, lsl #5
00123ac8  ldrb.w     r0, [sp, #0x2e]
00123acc  add.w      r2, r0, r0, lsr #31
00123ad0  orr.w      r1, r1, r2, asr #1
00123ad4  uxth       r1, r1
00123ad6  strh.w     r1, [sp, #0x24]
00123ada  ldrh       r0, [r7, #0x12]
00123adc  strh.w     r0, [sp, #0x1e]
00123ae0  movs       r3, #0x2d
00123ae2  movs       r2, #0
00123ae4  mov        r1, r2
00123ae6  mov        r0, r2
00123ae8  bl         #0x128000
00123aec  str        r0, [sp, #0x48]
00123aee  add        r1, sp, #0xc
00123af0  ldr        r0, [sp, #0x50]
00123af2  bl         #0x127eec
00123af6  movs       r3, #0x2e
00123af8  movs       r2, #0
00123afa  mov        r1, r2
00123afc  ldr        r0, [sp, #0x48]
00123afe  bl         #0x128000
00123b02  movs       r0, #1
00123b04  b          #0x1238cc
00123b06  movs       r0, r0
00123b08  stm        r0!, {r4, r5}
00123b0a  movs       r2, r2
00123b0c  .data      ; cfff
00123b0e  ldrb       r3, [r4, #0x1f]
00123b10  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00123b14  mov        sb, r0
00123b16  mov        sl, r1
00123b18  ldr.w      r4, [sb, #8]
00123b1c  mov.w      fp, #0
00123b20  mov        r8, sl
00123b22  movs       r0, #2
00123b24  str        r0, [sp, #8]
00123b26  movs       r0, #0
00123b28  str        r0, [sp, #4]
00123b2a  str        r0, [sp]
00123b2c  strb.w     r0, [r4, #0x84]
00123b30  ldrb.w     r1, [r4, #0x78]
00123b34  add.w      r0, r4, #0x30
00123b38  add.w      r0, r0, r1, lsl #3
00123b3c  ldr        r6, [r0, #4]
00123b3e  b          #0x123c1a
00123b40  add.w      r0, r8, fp
00123b44  lsrs       r5, r0, #1
00123b46  movs       r3, #0x2d
00123b48  movs       r2, #0
00123b4a  mov        r1, r2
00123b4c  mov        r0, r2
00123b4e  bl         #0x128000
00123b52  str        r0, [sp, #0xc]
00123b54  lsls       r0, r5, #9
00123b56  str.w      r0, [r4, #0x80]
00123b5a  ldr.w      r0, [r4, #0x80]
00123b5e  adds       r1, r0, r6
00123b60  ldrb.w     r2, [r4, #0x78]
00123b64  add.w      r0, r4, #0x30
00123b68  add.w      r0, r0, r2, lsl #3
00123b6c  str        r1, [r0, #4]
00123b6e  mov        r0, sb
00123b70  bl         #0x127de0
00123b74  mov        r7, r0
00123b76  cbnz       r7, #0x123b8c
00123b78  movs       r3, #0x2e
00123b7a  movs       r2, #0
00123b7c  mov        r1, r2
00123b7e  ldr        r0, [sp, #0xc]
00123b80  bl         #0x128000
00123b84  movs       r0, #0
00123b86  add        sp, #0x10
00123b88  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00123b8c  ldr        r0, [r7]
00123b8e  cbnz       r0, #0x123b9c
00123b90  movs       r0, #1
00123b92  str        r0, [sp, #4]
00123b94  mov        r8, r5
00123b96  movs       r0, #0
00123b98  str        r0, [sp, #8]
00123b9a  b          #0x123bfa
00123b9c  movs       r0, #0
00123b9e  str        r0, [sp, #4]
00123ba0  ldr        r0, [r4, #0x80]!
00123ba4  add.w      r0, r0, #0x200
00123ba8  str        r0, [r4]
00123baa  ldr        r0, [r4], #-0x80
00123bae  adds       r1, r0, r6
00123bb0  ldrb.w     r2, [r4, #0x78]
00123bb4  add.w      r0, r4, #0x30
00123bb8  add.w      r0, r0, r2, lsl #3
00123bbc  str        r1, [r0, #4]
00123bbe  movs       r1, #0x70
00123bc0  mov        r0, sb
00123bc2  bl         #0x127e08
00123bc6  mov        r7, r0
00123bc8  ldr        r0, [r7]
00123bca  cbnz       r0, #0x123bde
00123bcc  add.w      r8, r5, #1
00123bd0  movs       r3, #0x2e
00123bd2  movs       r2, #0
00123bd4  mov        r1, r2
00123bd6  ldr        r0, [sp, #0xc]
00123bd8  bl         #0x128000
00123bdc  b          #0x123c22
00123bde  ldrd       r0, r1, [sp, #4]
00123be2  cmp        r0, r1
00123be4  bne        #0x123bf4
00123be6  ldr        r0, [sp]
00123be8  cbnz       r0, #0x123bf8
00123bea  movs       r0, #1
00123bec  str        r0, [sp]
00123bee  movs       r0, #0
00123bf0  str        r0, [sp, #8]
00123bf2  b          #0x123bf8
00123bf4  movs       r0, #1
00123bf6  str        r0, [sp, #8]
00123bf8  mov        fp, r5
00123bfa  ldr.w      r0, [r4, #0x80]
00123bfe  adds       r1, r0, r6
00123c00  ldrb.w     r2, [r4, #0x78]
00123c04  add.w      r0, r4, #0x30
00123c08  add.w      r0, r0, r2, lsl #3
00123c0c  str        r1, [r0, #4]
00123c0e  movs       r3, #0x2e
00123c10  movs       r2, #0
00123c12  mov        r1, r2
00123c14  ldr        r0, [sp, #0xc]
00123c16  bl         #0x128000
00123c1a  add.w      r0, fp, #1
00123c1e  cmp        r0, r8
00123c20  blo        #0x123b40
00123c22  nop        
00123c24  lsl.w      r0, r8, #9
00123c28  str.w      r0, [r4, #0x80]
00123c2c  ldr.w      r0, [r4, #0x80]
00123c30  adds       r1, r0, r6
00123c32  ldrb.w     r2, [r4, #0x78]
00123c36  add.w      r0, r4, #0x30
00123c3a  add.w      r0, r0, r2, lsl #3
00123c3e  str        r1, [r0, #4]
00123c40  movs       r0, #1
00123c42  b          #0x123b86
00123c44  push       {r4, r5, r6, lr}
00123c46  mov        r2, r0
00123c48  ldr        r0, [r2, #8]
00123c4a  ldr        r6, [r0, #0x1c]
00123c4c  ldr        r5, [r0, #4]
00123c4e  add        r5, r6
00123c50  ldrh       r6, [r0, #0x10]
00123c52  adds       r4, r5, r6
00123c54  ldr        r5, [pc, #0x58]
00123c56  ldrh       r5, [r5]
00123c58  cbz        r5, #0x123c66
00123c5a  ldr        r5, [pc, #0x54]
00123c5c  ldrh       r5, [r5]
00123c5e  udiv       r6, r4, r5
00123c62  mls        r1, r5, r6, r4
00123c66  cbz        r1, #0x123c6e
00123c68  ldr        r5, [pc, #0x44]
00123c6a  ldrh       r5, [r5]
00123c6c  subs       r1, r5, r1
00123c6e  ldrh       r5, [r0, #0x10]
00123c70  udiv       r3, r1, r5
00123c74  adds       r5, r3, #3
00123c76  str        r5, [r0, #0x2c]
00123c78  movs       r5, #5
00123c7a  ldr        r6, [pc, #0x38]
00123c7c  strh       r5, [r6]
00123c7e  ldrh       r5, [r0, #0x10]
00123c80  udiv       r6, r1, r5
00123c84  mls        r5, r5, r6, r1
00123c88  cbnz       r5, #0x123c98
00123c8a  ldrd       r6, r5, [r0, #0x28]
00123c8e  cmp        r5, r6
00123c90  bhs        #0x123c98
00123c92  movs       r5, #0
00123c94  ldr        r6, [pc, #0x1c]
00123c96  strh       r5, [r6]
00123c98  ldrh       r5, [r0, #0x10]
00123c9a  mov.w      r6, #0x2000
00123c9e  sdiv       r5, r6, r5
00123ca2  ldr        r6, [pc, #0xc]
00123ca4  strh       r5, [r6]
00123ca6  movs       r5, #0
00123ca8  ldr        r6, [pc, #0xc]
00123caa  str        r5, [r6]
00123cac  pop        {r4, r5, r6, pc}
00123cae  movs       r0, r0
00123cb0  stm        r0!, {r2, r3, r4, r5}
00123cb2  movs       r2, r2
00123cb4  stm        r0!, {r1, r2, r3, r4, r5}
00123cb6  movs       r2, r2
00123cb8  stm        r0!, {r3}
00123cba  movs       r2, r2
00123cbc  push       {r4, r5, r6, r7, lr}
00123cbe  mov        r5, r0
00123cc0  mov        r6, r1
00123cc2  mov        r4, r2
00123cc4  mov        r2, r6
00123cc6  mov        r1, r5
00123cc8  mov        r0, r4
00123cca  bl         #0x12a5cc
00123cce  mov        r7, r0
00123cd0  adds       r0, r7, #1
00123cd2  cbnz       r0, #0x123cda
00123cd4  movs       r0, #0x3f
00123cd6  strh       r0, [r4]
00123cd8  movs       r7, #0x19
00123cda  mov        r0, r7
00123cdc  pop        {r4, r5, r6, r7, pc}
00123cde  movs       r0, r0
00123ce0  ldr        r1, [pc, #0x14]
00123ce2  ldrh       r1, [r1]
00123ce4  cmp        r1, #0
00123ce6  beq        #0x123cf2
00123ce8  udiv       r2, r0, r1
00123cec  mls        r0, r1, r2, r0
00123cf0  bx         lr
00123cf2  movs       r0, #1
00123cf4  bx         lr
00123cf6  movs       r0, r0
00123cf8  stm        r0!, {r2, r3, r4, r5}
00123cfa  movs       r2, r2
00123cfc  ldr        r1, [pc, #0x14]
00123cfe  ldrh       r1, [r1]
00123d00  cmp        r1, #0
00123d02  beq        #0x123d0e
00123d04  udiv       r2, r0, r1
00123d08  mls        r0, r1, r2, r0
00123d0c  bx         lr
00123d0e  movs       r0, #1
00123d10  bx         lr
00123d12  movs       r0, r0
00123d14  stm        r0!, {r2, r3, r4, r5}
00123d16  movs       r2, r2
00123d18  ldr        r1, [pc, #0x14]
00123d1a  ldrh       r1, [r1]
00123d1c  cmp        r1, #0
00123d1e  beq        #0x123d2a
00123d20  udiv       r2, r0, r1
00123d24  mls        r0, r1, r2, r0
00123d28  bx         lr
00123d2a  movs       r0, #1
00123d2c  bx         lr
00123d2e  movs       r0, r0
00123d30  stm        r0!, {r2, r3, r4, r5}
00123d32  movs       r2, r2
00123d34  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
00123d38  mov        r8, r0
00123d3a  mov        r7, r1
00123d3c  ldr.w      r4, [r8, #8]
00123d40  mov        r1, sp
00123d42  mov        r0, r4
00123d44  bl         #0x127a12
00123d48  ldrb.w     r1, [r4, #0x78]
00123d4c  movs       r0, #0
00123d4e  add.w      r1, r4, r1, lsl #3
00123d52  str        r0, [r1, #0x34]
00123d54  movs       r5, #0
00123d56  str.w      r0, [r4, #0x80]
00123d5a  strb.w     r0, [r4, #0x84]
00123d5e  mov        r0, r8
00123d60  bl         #0x127de0
00123d64  mov        r6, r0
00123d66  ldrb       r0, [r6]
00123d68  cmp        r0, #0xe5
00123d6a  bne        #0x123dbc
00123d6c  mov        r1, sp
00123d6e  mov        r0, r4
00123d70  bl         #0x127a12
00123d74  adds       r5, r5, #1
00123d76  b          #0x123d9c
00123d78  ldrb.w     r0, [r4, #0x78]
00123d7c  add.w      r0, r4, r0, lsl #3
00123d80  ldr        r1, [r0, #0x34]
00123d82  adds       r1, #0x20
00123d84  str        r1, [r0, #0x34]
00123d86  ldr.w      r0, [r4, #0x80]
00123d8a  adds       r0, #0x20
00123d8c  str.w      r0, [r4, #0x80]
00123d90  ldrb       r0, [r6]
00123d92  cmp        r0, #0xe5
00123d94  beq        #0x123d9a
00123d96  movs       r5, #0
00123d98  b          #0x123da6
00123d9a  adds       r5, r5, #1
00123d9c  cmp        r5, r7
00123d9e  beq        #0x123da6
00123da0  ldrb       r0, [r6]
00123da2  cmp        r0, #0xe5
00123da4  beq        #0x123d78
00123da6  cmp        r5, r7
00123da8  bne        #0x123dbc
00123daa  mov        r1, sp
00123dac  mov        r0, r4
00123dae  bl         #0x1279f4
00123db2  mov        r0, r8
00123db4  bl         #0x127de0
00123db8  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
00123dbc  ldrb.w     r0, [r4, #0x78]
00123dc0  add.w      r0, r4, r0, lsl #3
00123dc4  ldr        r1, [r0, #0x34]
00123dc6  adds       r1, #0x20
00123dc8  str        r1, [r0, #0x34]
00123dca  adds       r4, #0x78
00123dcc  ldr        r0, [r4, #8]
00123dce  adds       r0, #0x20
00123dd0  str        r0, [r4, #8]
00123dd2  ldrb       r0, [r4], #-0x78
00123dd6  add.w      r0, r4, r0, lsl #3
00123dda  ldr        r0, [r0, #0x34]
00123ddc  cmp.w      r0, #0x4000
00123de0  blo        #0x123d5e
00123de2  movs       r0, #0
00123de4  b          #0x123db8
00123de6  movs       r0, r0
00123de8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00123dec  mov        r6, r0
00123dee  mov        sb, r1
00123df0  mov        r5, r2
00123df2  mov.w      r8, #0x200
00123df6  lsr.w      r4, r8, r5
00123dfa  cmp        r4, #0
00123dfc  beq        #0x123e08
00123dfe  ldr        r0, [pc, #0xa4]
00123e00  ldrh       r0, [r0]
00123e02  cmp        r0, #4
00123e04  beq        #0x123e0e
00123e06  b          #0x123ea0
00123e08  movs       r0, #1
00123e0a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00123e0e  cmp        r6, #0
00123e10  ble        #0x123ea0
00123e12  ldr        r7, [pc, #0x94]
00123e14  ldrh       r0, [r7]
00123e16  sdiv       r0, r6, r0
00123e1a  cmp.w      r0, #0x1000
00123e1e  blt        #0x123e24
00123e20  movs       r0, #0
00123e22  b          #0x123e0a
00123e24  mov        r0, r6
00123e26  bl         #0x123cfc
00123e2a  cbnz       r0, #0x123e9e
00123e2c  movs       r3, #0x12
00123e2e  mov        r2, r8
00123e30  mov        r1, sb
00123e32  ldr        r0, [pc, #0x78]
00123e34  bl         #0x128000
00123e38  ldrh       r1, [r7]
00123e3a  ldr        r0, [pc, #0x74]
00123e3c  cbz        r1, #0x123e44
00123e3e  sdiv       r2, r6, r1
00123e42  strh       r2, [r0]
00123e44  ldr        r2, [pc, #0x64]
00123e46  ldrh       r0, [r0]
00123e48  add.w      r2, r2, r0, lsr #3
00123e4c  and        r0, r0, #7
00123e50  ldrb       r2, [r2]
00123e52  lsls       r2, r0
00123e54  lsls       r0, r2, #0x18
00123e56  bpl        #0x123ea0
00123e58  udiv       r2, r1, r4
00123e5c  ldr        r0, [pc, #0x54]
00123e5e  ldr        r3, [r0]
00123e60  add        r3, r2
00123e62  str        r3, [r0]
00123e64  ldr        r3, [pc, #0x50]
00123e66  lsls       r1, r5
00123e68  ldrh       r0, [r3]
00123e6a  add        r0, r1
00123e6c  asrs       r1, r0, #0x1f
00123e6e  add.w      r1, r0, r1, lsr #23
00123e72  bfc        r1, #0, #9
00123e76  subs       r0, r0, r1
00123e78  rsbs       r1, r5, #0
00123e7a  add.w      r0, r0, r1, lsl #1
00123e7e  strh       r0, [r3]
00123e80  ldr        r0, [pc, #0x38]
00123e82  movs       r1, #0
00123e84  str        r1, [r0]
00123e86  ldr        r0, [pc, #0x38]
00123e88  ldr        r0, [r0]
00123e8a  cbz        r0, #0x123e9a
00123e8c  subs       r2, r2, #1
00123e8e  udiv       r1, r2, r0
00123e92  ldr        r0, [pc, #0x30]
00123e94  ldr        r2, [r0]
00123e96  add        r1, r2
00123e98  str        r1, [r0]
00123e9a  movs       r0, #1
00123e9c  b          #0x123e0a
00123e9e  b          #0x123ea0
00123ea0  movs       r0, #0
00123ea2  b          #0x123e0a
00123ea4  stm        r0!, {r1, r2, r3, r4, r5}
00123ea6  movs       r2, r2
00123ea8  stm        r0!, {r2, r3, r4, r5}
00123eaa  movs       r2, r2
00123eac  stm        r0!, {r7}
00123eae  movs       r2, r2
00123eb0  stm        r0!, {r6}
00123eb2  movs       r2, r2
00123eb4  stm        r0!, {r2, r3, r4}
00123eb6  movs       r2, r2
00123eb8  stm        r0!, {r4}
00123eba  movs       r2, r2
00123ebc  stm        r0!, {r2, r3, r5}
00123ebe  movs       r2, r2
00123ec0  .data      ; 00c0
00123ec2  movs       r2, r2
00123ec4  stm        r0!, {r2}
00123ec6  movs       r2, r2
00123ec8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00123ecc  mov        r7, r0
00123ece  mov        r8, r1
00123ed0  mov        r4, r2
00123ed2  mov.w      sb, #0
00123ed6  movs       r3, #2
00123ed8  movs       r2, #8
00123eda  mov        r1, r8
00123edc  mov        r0, r7
00123ede  bl         #0x128016
00123ee2  cbnz       r0, #0x123f44
00123ee4  ldrb       r0, [r7, #0xb]
00123ee6  and        r0, r0, #0x10
00123eea  cmp        r0, #0x10
00123eec  bne        #0x123ef8
00123eee  cmp        r4, #1
00123ef0  bne        #0x123ef8
00123ef2  ldr        r0, [pc, #0x5c]
00123ef4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00123ef8  and        r0, r4, #0x80000000
00123efc  cbz        r0, #0x123f02
00123efe  mov        r6, r4
00123f00  b          #0x123f20
00123f02  ldr        r6, [pc, #0x50]
00123f04  movs       r5, #0
00123f06  b          #0x123f1c
00123f08  lsl.w      r0, r4, r5
00123f0c  and        r0, r0, #0x80000000
00123f10  cbz        r0, #0x123f18
00123f12  subs       r0, r5, #1
00123f14  add.w      r6, r6, r0, lsl #2
00123f18  adds       r0, r5, #1
00123f1a  uxtb       r5, r0
00123f1c  cmp        r5, #0x20
00123f1e  blt        #0x123f08
00123f20  movs       r3, #2
00123f22  movs       r2, #3
00123f24  mov        r1, r6
00123f26  add.w      r0, r7, #8
00123f2a  bl         #0x128016
00123f2e  cbnz       r0, #0x123f46
00123f30  ldr        r0, [pc, #0x24]
00123f32  ldrb       r0, [r0]
00123f34  and        r0, r0, #1
00123f38  cbnz       r0, #0x123f40
00123f3a  ldrb       r0, [r7]
00123f3c  cmp        r0, #0x2e
00123f3e  beq        #0x123f46
00123f40  ldr.w      sb, [r6]
00123f44  b          #0x123f4a
00123f46  mov.w      sb, #0
00123f4a  mov        r0, sb
00123f4c  b          #0x123ef4
00123f4e  movs       r0, r0
00123f50  movs       r0, #0x20
00123f52  movs       r0, r4
00123f54  add        r3, sp, #0x2d0
00123f56  movs       r2, r2
00123f58  stm        r0!, {r0, r1, r4, r5}
00123f5a  movs       r2, r2
00123f5c  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00123f60  mov        r5, r0
00123f62  mov        r4, r1
00123f64  movs       r6, #0
00123f66  mov        r8, r6
00123f68  ldr        r7, [r5, #8]
00123f6a  ldrb       r0, [r5, #1]
00123f6c  cmp        r0, #0
00123f6e  beq        #0x123f7a
00123f70  mov.w      sb, #1
00123f74  mov.w      sl, #0
00123f78  b          #0x124010
00123f7a  mov.w      sb, #2
00123f7e  b          #0x123f74
00123f80  ldr        r0, [r7, #0x30]
00123f82  cmp        r0, r4
00123f84  bls        #0x123f8c
00123f86  movs       r0, #0
00123f88  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00123f8c  mov        r1, r4
00123f8e  mov        r0, r5
00123f90  bl         #0x1274c8
00123f94  str        r0, [sp, #4]
00123f96  movs       r2, #0
00123f98  movs       r3, #0x2d
00123f9a  mov        r1, r2
00123f9c  mov        r0, r2
00123f9e  bl         #0x128000
00123fa2  str        r0, [sp, #8]
00123fa4  lsl.w      r4, r4, sb
00123fa8  ldr        r0, [r7, #0x14]
00123faa  add.w      r0, r0, r4, lsr #9
00123fae  ubfx       r4, r4, #0, #9
00123fb2  ldr        r1, [r7, #4]
00123fb4  add.w      fp, r1, r0
00123fb8  cmp        r6, fp
00123fba  beq        #0x123fe0
00123fbc  cbz        r6, #0x123fce
00123fbe  mov        r0, r6
00123fc0  ldr        r6, [pc, #0xdc]
00123fc2  str        r5, [sp]
00123fc4  movs       r3, #1
00123fc6  ldr        r6, [r6]
00123fc8  mov        r2, r3
00123fca  ldr        r1, [pc, #0xd0]
00123fcc  blx        r6
00123fce  ldr        r6, [pc, #0xd0]
00123fd0  str        r5, [sp]
00123fd2  movs       r3, #0
00123fd4  ldr        r6, [r6]
00123fd6  movs       r2, #1
00123fd8  ldr        r1, [pc, #0xc0]
00123fda  mov        r0, fp
00123fdc  blx        r6
00123fde  mov        r6, fp
00123fe0  mov.w      r1, #0x1fe
00123fe4  cmp        r4, r1
00123fe6  bhi        #0x123fee
00123fe8  ldr        r0, [pc, #0xb0]
00123fea  strh.w     sl, [r0, r4]
00123fee  ldrb       r0, [r5, #1]
00123ff0  cbnz       r0, #0x123ffe
00123ff2  cmp        r4, r1
00123ff4  bhs        #0x123ffe
00123ff6  ldr        r0, [pc, #0xa4]
00123ff8  add        r0, r4
00123ffa  strh.w     sl, [r0, #2]
00123ffe  movs       r2, #0
00124000  movs       r3, #0x2e
00124002  mov        r1, r2
00124004  ldr        r0, [sp, #8]
00124006  bl         #0x128000
0012400a  ldr        r4, [sp, #4]
0012400c  add.w      r8, r8, #1
00124010  cmp        r4, #0
00124012  bne        #0x123f80
00124014  cbz        r6, #0x124026
00124016  ldr        r4, [pc, #0x88]
00124018  str        r5, [sp]
0012401a  movs       r3, #1
0012401c  ldr        r4, [r4]
0012401e  mov        r2, r3
00124020  ldr        r1, [pc, #0x78]
00124022  mov        r0, r6
00124024  blx        r4
00124026  cmp.w      r8, #0
0012402a  beq        #0x124096
0012402c  ldr        r1, [pc, #0x74]
0012402e  movs       r0, #1
00124030  strb       r0, [r1]
00124032  ldr        r0, [pc, #0x74]
00124034  str.w      sl, [r0]
00124038  movs       r2, #0
0012403a  movs       r3, #0x2d
0012403c  mov        r1, r2
0012403e  mov        r0, r2
00124040  bl         #0x128000
00124044  mov        r4, r0
00124046  mov.w      r5, #0xa00000
0012404a  movs       r3, #0x12
0012404c  mov.w      r2, #0x200
00124050  mov        r1, r5
00124052  ldr        r0, [pc, #0x58]
00124054  bl         #0x128000
00124058  ldr        r0, [pc, #0x50]
0012405a  ldr        r1, [pc, #0x54]
0012405c  ldrb       r1, [r1]
0012405e  add.w      r0, r0, r1, lsl #1
00124062  strh.w     sl, [r0, #0x1c4]
00124066  movs       r3, #0x13
00124068  movs       r2, #0
0012406a  mov        r1, r5
0012406c  ldr        r0, [pc, #0x3c]
0012406e  bl         #0x128000
00124072  ldr        r0, [pc, #0x40]
00124074  str.w      sl, [r0]
00124078  ldr        r0, [pc, #0x3c]
0012407a  str.w      sl, [r0]
0012407e  ldr        r0, [pc, #0x3c]
00124080  str.w      sl, [r0]
00124084  ldr        r0, [pc, #0x38]
00124086  strh.w     sl, [r0]
0012408a  movs       r2, #0
0012408c  movs       r3, #0x2e
0012408e  mov        r1, r2
00124090  mov        r0, r4
00124092  bl         #0x128000
00124096  mov        r0, r8
00124098  b          #0x123f88
0012409a  movs       r0, r0
0012409c  stm        r0!, {r7}
0012409e  movs       r2, r2
001240a0  stm        r0!, {r3, r4, r5}
001240a2  movs       r2, r2
001240a4  stm        r0!, {r4, r5}
001240a6  movs       r2, r2
001240a8  stm        r0!, {r2, r3}
001240aa  movs       r2, r2
001240ac  add        r4, sp, #0xc0
001240ae  movs       r2, r2
001240b0  stm        r0!, {r1, r4, r5}
001240b2  movs       r2, r2
001240b4  stm        r0!, {r2, r3, r5}
001240b6  movs       r2, r2
001240b8  stm        r0!, {r2, r3, r4}
001240ba  movs       r2, r2
001240bc  stm        r0!, {r2}
001240be  movs       r2, r2
001240c0  stm        r0!, {r4}
001240c2  movs       r2, r2
001240c4  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001240c8  sub        sp, #0x30
001240ca  mov        r6, r0
001240cc  mov        r7, r1
001240ce  mov        r5, r2
001240d0  ldr.w      r8, [r6, #8]
001240d4  add        r1, sp, #4
001240d6  mov        r0, r8
001240d8  bl         #0x127a12
001240dc  mov        sb, r7
001240de  cbz        r5, #0x1240f0
001240e0  movs       r3, #0x20
001240e2  add        r2, sp, #0x10
001240e4  mov        r1, r5
001240e6  mov        r0, r6
001240e8  bl         #0x1272fc
001240ec  mov        r4, r0
001240ee  b          #0x124106
001240f0  movs       r3, #0x2d
001240f2  movs       r2, #0
001240f4  mov        r1, r2
001240f6  mov        r0, r2
001240f8  bl         #0x128000
001240fc  mov        sl, r0
001240fe  mov        r0, r6
00124100  bl         #0x127de0
00124104  mov        r4, r0
00124106  cbnz       r4, #0x12411e
00124108  cbnz       r5, #0x124116
0012410a  movs       r3, #0x2e
0012410c  movs       r2, #0
0012410e  mov        r1, r2
00124110  mov        r0, sl
00124112  bl         #0x128000
00124116  movs       r0, #0
00124118  add        sp, #0x30
0012411a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012411e  cbnz       r5, #0x124138
00124120  movs       r3, #0
00124122  movs       r2, #0x20
00124124  mov        r1, r4
00124126  add        r0, sp, #0x10
00124128  bl         #0x128016
0012412c  movs       r3, #0x2e
0012412e  movs       r2, #0
00124130  mov        r1, r2
00124132  mov        r0, sl
00124134  bl         #0x128000
00124138  movs       r3, #0x2d
0012413a  movs       r2, #0
0012413c  mov        r1, r2
0012413e  mov        r0, r2
00124140  bl         #0x128000
00124144  mov        sl, r0
00124146  mov        r0, r6
00124148  bl         #0x127de0
0012414c  mov        r4, r0
0012414e  cbnz       r4, #0x124166
00124150  movs       r0, #8
00124152  strb.w     r0, [r8, #1]
00124156  movs       r3, #0x2e
00124158  movs       r2, #0
0012415a  mov        r1, r2
0012415c  mov        r0, sl
0012415e  bl         #0x128000
00124162  movs       r0, #0
00124164  b          #0x124118
00124166  movs       r3, #0
00124168  movs       r2, #0x20
0012416a  add        r1, sp, #0x10
0012416c  mov        r0, sb
0012416e  bl         #0x128016
00124172  movs       r0, #0xe5
00124174  strb       r0, [r4]
00124176  movs       r1, #1
00124178  mov        r0, r6
0012417a  bl         #0x12723c
0012417e  b          #0x1241a0
00124180  movs       r1, #0x70
00124182  mov        r0, r6
00124184  bl         #0x127e08
00124188  mov        r4, r0
0012418a  cbz        r4, #0x124192
0012418c  ldrb       r0, [r4, #0xb]
0012418e  cmp        r0, #0xf
00124190  beq        #0x124194
00124192  b          #0x1241a2
00124194  movs       r0, #0xe5
00124196  strb       r0, [r4]
00124198  movs       r1, #1
0012419a  mov        r0, r6
0012419c  bl         #0x12723c
001241a0  b          #0x124180
001241a2  nop        
001241a4  movs       r3, #0x2e
001241a6  movs       r2, #0
001241a8  mov        r1, r2
001241aa  mov        r0, sl
001241ac  bl         #0x128000
001241b0  add        r1, sp, #4
001241b2  mov        r0, r8
001241b4  bl         #0x1279f4
001241b8  movs       r0, #1
001241ba  b          #0x124118
001241bc  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
001241c0  mov        r7, r0
001241c2  mov        r6, r1
001241c4  ldr        r5, [r7, #8]
001241c6  mov        r1, sp
001241c8  mov        r0, r5
001241ca  bl         #0x127a12
001241ce  ldr        r0, [r6, #0xc]
001241d0  str        r0, [r5, #0x7c]
001241d2  ldr        r0, [r6, #0x10]
001241d4  str.w      r0, [r5, #0x80]
001241d8  movs       r0, #0
001241da  ldr        r1, [pc, #0x7c]
001241dc  str        r0, [r1]
001241de  movs       r3, #0x2d
001241e0  movs       r2, #0
001241e2  mov        r1, r2
001241e4  mov        r0, r2
001241e6  bl         #0x128000
001241ea  mov        r8, r0
001241ec  mov        r0, r7
001241ee  bl         #0x127de0
001241f2  mov        r4, r0
001241f4  cbnz       r4, #0x12420c
001241f6  movs       r0, #8
001241f8  strb       r0, [r5, #1]
001241fa  movs       r3, #0x2e
001241fc  movs       r2, #0
001241fe  mov        r1, r2
00124200  mov        r0, r8
00124202  bl         #0x128000
00124206  movs       r0, #0
00124208  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
0012420c  movs       r0, #0xe5
0012420e  strb       r0, [r4]
00124210  movs       r1, #1
00124212  mov        r0, r7
00124214  bl         #0x12723c
00124218  b          #0x12423a
0012421a  movs       r1, #0x70
0012421c  mov        r0, r7
0012421e  bl         #0x127e08
00124222  mov        r4, r0
00124224  cbz        r4, #0x12422c
00124226  ldrb       r0, [r4, #0xb]
00124228  cmp        r0, #0xf
0012422a  beq        #0x12422e
0012422c  b          #0x12423c
0012422e  movs       r0, #0xe5
00124230  strb       r0, [r4]
00124232  movs       r1, #1
00124234  mov        r0, r7
00124236  bl         #0x12723c
0012423a  b          #0x12421a
0012423c  nop        
0012423e  movs       r3, #0x2e
00124240  movs       r2, #0
00124242  mov        r1, r2
00124244  mov        r0, r8
00124246  bl         #0x128000
0012424a  mov        r1, sp
0012424c  mov        r0, r5
0012424e  bl         #0x1279f4
00124252  movs       r0, #1
00124254  b          #0x124208
00124256  movs       r0, r0
00124258  stm        r0!, {r3, r5}
0012425a  movs       r2, r2
0012425c  mov        r1, r0
0012425e  cmp        r1, #0x20
00124260  blt        #0x124286
00124262  cmp        r1, #0x2a
00124264  beq        #0x124286
00124266  cmp        r1, #0x3f
00124268  beq        #0x124286
0012426a  cmp        r1, #0x3c
0012426c  beq        #0x124286
0012426e  cmp        r1, #0x3e
00124270  beq        #0x124286
00124272  cmp        r1, #0x7c
00124274  beq        #0x124286
00124276  cmp        r1, #0x22
00124278  beq        #0x124286
0012427a  cmp        r1, #0x3a
0012427c  beq        #0x124286
0012427e  cmp        r1, #0x2f
00124280  beq        #0x124286
00124282  cmp        r1, #0x5c
00124284  bne        #0x12428a
00124286  movs       r0, #1
00124288  bx         lr
0012428a  movs       r0, #0
0012428c  b          #0x124288
0012428e  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00124292  mov        r5, r1
00124294  sub        sp, #0x20
00124296  mov        r6, r0
00124298  mov        r1, r2
0012429a  ldr        r4, [r6, #8]
0012429c  mov.w      r8, #0
001242a0  strb.w     r8, [r4, #1]
001242a4  movs       r7, #7
001242a6  cmp        r5, #0x2f
001242a8  beq        #0x12433c
001242aa  cmp        r5, #0x3a
001242ac  beq        #0x1242c2
001242ae  cmp        r5, #0x5c
001242b0  beq        #0x1242c8
001242b2  cmp        r5, #0x7c
001242b4  beq        #0x1242da
001242b6  movs       r0, #0x15
001242b8  strb       r0, [r4, #1]
001242ba  ldrb       r0, [r4, #1]
001242bc  cmp        r0, #0
001242be  beq        #0x1243b4
001242c0  b          #0x124442
001242c2  strb.w     r8, [r4, #0x78]
001242c6  b          #0x1242ba
001242c8  ldrb.w     r0, [r4, #0x78]
001242cc  cbz        r0, #0x1242d6
001242ce  subs       r0, r0, #1
001242d0  strb.w     r0, [r4, #0x78]
001242d4  b          #0x1242ba
001242d6  strb       r7, [r4, #1]
001242d8  b          #0x1242ba
001242da  ldrb.w     r0, [r4, #0x78]
001242de  cbz        r0, #0x124338
001242e0  subs       r0, r0, #1
001242e2  uxtb       r0, r0
001242e4  strb.w     r0, [r4, #0x78]
001242e8  add.w      r0, r4, r0, lsl #3
001242ec  ldrh       r2, [r4, #0x10]
001242ee  ldr        r1, [r0, #0x34]
001242f0  lsls       r2, r2, #9
001242f2  udiv       r2, r1, r2
001242f6  ldr        r1, [r0, #0x30]
001242f8  mov        r0, r6
001242fa  bl         #0x127db4
001242fe  cbz        r0, #0x12432e
00124300  str        r0, [r4, #0x7c]
00124302  ldrb.w     r0, [r4, #0x78]
00124306  ldrh       r1, [r4, #0x10]
00124308  add.w      r0, r4, r0, lsl #3
0012430c  lsls       r1, r1, #9
0012430e  ldr        r0, [r0, #0x34]
00124310  udiv       r2, r0, r1
00124314  mls        r0, r1, r2, r0
00124318  str.w      r0, [r4, #0x80]
0012431c  movs       r0, #0x6e
0012431e  strb.w     r0, [r4, #0x85]
00124322  strb.w     r8, [r4, #0x84]
00124326  movs       r0, #1
00124328  add        sp, #0x20
0012432a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012432e  ldrb       r0, [r4, #1]
00124330  cbnz       r0, #0x124334
00124332  strb       r7, [r4, #1]
00124334  movs       r0, #0
00124336  b          #0x124328
00124338  strb       r7, [r4, #1]
0012433a  b          #0x1242ba
0012433c  ldrb.w     r0, [r4, #0x78]
00124340  cmp        r0, #8
00124342  bhs        #0x124410
00124344  mov.w      sb, #9
00124348  cbz        r1, #0x124366
0012434a  movs       r3, #0x10
0012434c  mov        r2, sp
0012434e  mov        r0, r6
00124350  bl         #0x1272fc
00124354  mov        r7, r0
00124356  movs       r2, #0
00124358  movs       r3, #0x2d
0012435a  mov        r1, r2
0012435c  mov        r0, r2
0012435e  bl         #0x128000
00124362  mov        sl, r0
00124364  b          #0x124384
00124366  ldrb.w     r0, [r4, #0x85]
0012436a  cmp        r0, #0x69
0012436c  beq        #0x1243b6
0012436e  movs       r2, #0
00124370  movs       r3, #0x2d
00124372  mov        r1, r2
00124374  mov        r0, r2
00124376  bl         #0x128000
0012437a  mov        sl, r0
0012437c  mov        r0, r6
0012437e  bl         #0x127de0
00124382  mov        r7, r0
00124384  cbz        r7, #0x1243be
00124386  ldrb       r1, [r6, #1]
00124388  mov        r0, r7
0012438a  bl         #0x129a22
0012438e  lsls       r0, r0, #0x1b
00124390  bpl        #0x1243fe
00124392  ldrb.w     r0, [r4, #0x78]
00124396  adds       r0, r0, #1
00124398  uxtb       r0, r0
0012439a  strb.w     r0, [r4, #0x78]
0012439e  ldrb       r1, [r6, #1]
001243a0  cmp        r1, #2
001243a2  beq        #0x1243d2
001243a4  ldrh       r1, [r7, #0x1a]
001243a6  ldrh       r2, [r7, #0x14]
001243a8  add.w      r0, r4, r0, lsl #3
001243ac  add.w      r1, r1, r2, lsl #16
001243b0  str        r1, [r0, #0x30]
001243b2  b          #0x124402
001243b4  b          #0x124414
001243b6  strb.w     sb, [r4, #1]
001243ba  movs       r0, #0
001243bc  b          #0x124328
001243be  strb.w     sb, [r4, #1]
001243c2  movs       r2, #0
001243c4  movs       r3, #0x2e
001243c6  mov        r1, r2
001243c8  mov        r0, sl
001243ca  bl         #0x128000
001243ce  movs       r0, #0
001243d0  b          #0x124328
001243d2  movs       r1, #0x6e
001243d4  mov        r0, r6
001243d6  bl         #0x127e08
001243da  cbz        r0, #0x1243ea
001243dc  ldrb.w     r1, [r4, #0x78]
001243e0  ldr        r0, [r0, #0x14]
001243e2  add.w      r1, r4, r1, lsl #3
001243e6  str        r0, [r1, #0x30]
001243e8  b          #0x124402
001243ea  strb.w     sb, [r4, #1]
001243ee  movs       r2, #0
001243f0  movs       r3, #0x2e
001243f2  mov        r1, r2
001243f4  mov        r0, sl
001243f6  bl         #0x128000
001243fa  movs       r0, #0
001243fc  b          #0x124328
001243fe  movs       r0, #0x14
00124400  strb       r0, [r4, #1]
00124402  movs       r2, #0
00124404  movs       r3, #0x2e
00124406  mov        r1, r2
00124408  mov        r0, sl
0012440a  bl         #0x128000
0012440e  b          #0x1242ba
00124410  strb       r7, [r4, #1]
00124412  b          #0x1242ba
00124414  cmp        r5, #0x7c
00124416  beq        #0x124442
00124418  ldrb.w     r0, [r4, #0x78]
0012441c  add.w      r0, r4, r0, lsl #3
00124420  str.w      r8, [r0, #0x34]
00124424  movs       r0, #0xe0
00124426  adds       r4, #0x78
00124428  strb       r0, [r4, #0xc]
0012442a  movs       r0, #0x69
0012442c  strb       r0, [r4, #0xd]
0012442e  str.w      r8, [r4, #8]
00124432  ldrb       r0, [r4], #-0x78
00124436  add.w      r0, r4, r0, lsl #3
0012443a  ldr        r0, [r0, #0x30]
0012443c  str        r0, [r4, #0x7c]
0012443e  movs       r0, #1
00124440  b          #0x124328
00124442  movs       r0, #0
00124444  b          #0x124328
00124446  movs       r0, r0
00124448  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012444c  mov        r4, r0
0012444e  mov        r7, r1
00124450  mov        r8, r2
00124452  mov        sb, r3
00124454  movs       r3, #0x2d
00124456  movs       r2, #0
00124458  mov        r1, r2
0012445a  mov        r0, r2
0012445c  bl         #0x128000
00124460  mov        r6, r0
00124462  ldr        r5, [r4, #8]
00124464  movs       r0, #0
00124466  strb       r0, [r5]
00124468  ldr        r1, [pc, #0x14]
0012446a  str        r0, [r1]
0012446c  movs       r3, #0x2e
0012446e  movs       r2, #0
00124470  mov        r1, r2
00124472  mov        r0, r6
00124474  bl         #0x128000
00124478  movs       r0, #0
0012447a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012447e  movs       r0, r0
00124480  stm        r0!, {r3, r5}
00124482  movs       r2, r2
00124484  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124488  sub        sp, #0x4c
0012448a  mov        r8, r3
0012448c  movs       r0, #0
0012448e  str        r0, [sp, #0x1c]
00124490  ldr.w      fp, [sp, #0x50]
00124494  movs       r0, #1
00124496  str        r0, [sp, #0xc]
00124498  nop        
0012449a  ldrb.w     r0, [sp, #8]
0012449e  bic        r0, r0, #1
001244a2  adds       r0, r0, #1
001244a4  str        r0, [sp, #8]
001244a6  ldrb.w     r0, [sp, #8]
001244aa  bic        r0, r0, #2
001244ae  adds       r0, r0, #2
001244b0  str        r0, [sp, #8]
001244b2  ldrb.w     r0, [sp, #8]
001244b6  bic        r0, r0, #4
001244ba  adds       r0, r0, #4
001244bc  str        r0, [sp, #8]
001244be  nop        
001244c0  nop        
001244c2  ldrb.w     r0, [sp, #4]
001244c6  bic        r0, r0, #1
001244ca  adds       r0, r0, #1
001244cc  str        r0, [sp, #4]
001244ce  ldrb.w     r0, [sp, #4]
001244d2  bic        r0, r0, #2
001244d6  adds       r0, r0, #2
001244d8  str        r0, [sp, #4]
001244da  ldrb.w     r0, [sp, #4]
001244de  bic        r0, r0, #4
001244e2  adds       r0, r0, #4
001244e4  str        r0, [sp, #4]
001244e6  nop        
001244e8  ldr        r0, [sp, #0x54]
001244ea  add.w      r0, fp, r0, lsl #1
001244ee  str        r0, [sp, #0x48]
001244f0  ldr        r6, [sp, #0x48]
001244f2  subs       r6, r6, #2
001244f4  b          #0x12450e
001244f6  ldrh       r0, [r6]
001244f8  cmp        r0, #0x2e
001244fa  bne        #0x12450c
001244fc  ldr        r0, [sp, #0x48]
001244fe  subs       r0, r0, #2
00124500  cmp        r0, r6
00124502  bne        #0x12450a
00124504  ldr        r0, [sp, #0x54]
00124506  str        r0, [sp, #0x1c]
00124508  movs       r6, #0
0012450a  b          #0x124512
0012450c  subs       r6, r6, #2
0012450e  cmp        r6, fp
00124510  bhs        #0x1244f6
00124512  nop        
00124514  sub.w      r0, fp, #2
00124518  cmp        r0, r6
0012451a  bne        #0x124524
0012451c  ldr        r0, [sp, #0x54]
0012451e  str        r0, [sp, #0x1c]
00124520  movs       r6, #0
00124522  b          #0x12455e
00124524  cbz        r6, #0x12455e
00124526  str.w      fp, [sp, #0x44]
0012452a  b          #0x12453e
0012452c  ldr        r1, [sp, #0x44]
0012452e  ldrh       r0, [r1]
00124530  bl         #0x128786
00124534  cbnz       r0, #0x124538
00124536  b          #0x124544
00124538  ldr        r0, [sp, #0x44]
0012453a  adds       r0, r0, #2
0012453c  str        r0, [sp, #0x44]
0012453e  ldr        r0, [sp, #0x44]
00124540  cmp        r0, r6
00124542  blo        #0x12452c
00124544  nop        
00124546  ldr        r0, [sp, #0x44]
00124548  cmp        r0, r6
0012454a  beq        #0x124558
0012454c  sub.w      r0, r6, fp
00124550  asrs       r0, r0, #1
00124552  str        r0, [sp, #0x1c]
00124554  adds       r6, r6, #2
00124556  b          #0x12455e
00124558  ldr        r0, [sp, #0x54]
0012455a  str        r0, [sp, #0x1c]
0012455c  movs       r6, #0
0012455e  movs       r0, #6
00124560  str        r0, [sp, #0x14]
00124562  movs       r0, #2
00124564  str        r0, [sp, #0x10]
00124566  movs       r5, #0
00124568  mov        r7, r5
0012456a  add        r0, sp, #0x38
0012456c  str        r0, [sp, #0x28]
0012456e  mov        sl, fp
00124570  b          #0x1245f4
00124572  add        r3, sp, #8
00124574  mov        r2, sl
00124576  movs       r1, #6
00124578  add        r0, sp, #0x20
0012457a  bl         #0x12a344
0012457e  mov        sb, r0
00124580  cmp.w      sb, #0
00124584  bne        #0x124588
00124586  b          #0x1245ee
00124588  cmp        r5, #2
0012458a  bge        #0x124596
0012458c  add.w      r0, r5, sb
00124590  cmp        r0, #2
00124592  ble        #0x124596
00124594  str        r5, [sp, #0x10]
00124596  cmp        r5, #6
00124598  bge        #0x1245a4
0012459a  add.w      r0, r5, sb
0012459e  cmp        r0, #6
001245a0  ble        #0x1245a4
001245a2  str        r5, [sp, #0x14]
001245a4  movs       r4, #0
001245a6  b          #0x1245c0
001245a8  add        r0, sp, #0x20
001245aa  ldrb       r1, [r0, r4]
001245ac  ldr        r0, [sp, #0x28]
001245ae  strb       r1, [r0]
001245b0  ldr        r0, [sp, #0x28]
001245b2  adds       r0, r0, #1
001245b4  str        r0, [sp, #0x28]
001245b6  adds       r5, r5, #1
001245b8  cmp        r5, #8
001245ba  blt        #0x1245be
001245bc  b          #0x1245c8
001245be  adds       r4, r4, #1
001245c0  cmp        r4, sb
001245c2  bge        #0x1245c8
001245c4  cmp        r4, #6
001245c6  blt        #0x1245a8
001245c8  nop        
001245ca  cmp        r5, #8
001245cc  blt        #0x1245ec
001245ce  sub.w      r0, sb, #1
001245d2  cmp        r0, r4
001245d4  bgt        #0x1245e6
001245d6  add.w      r0, sl, #2
001245da  sub.w      r1, r0, fp
001245de  ldr        r0, [sp, #0x1c]
001245e0  cmp.w      r0, r1, asr #1
001245e4  ble        #0x1245ea
001245e6  movs       r0, #0
001245e8  str        r0, [sp, #0xc]
001245ea  b          #0x1245fa
001245ec  nop        
001245ee  adds       r7, r7, #1
001245f0  add.w      sl, sl, #2
001245f4  ldr        r0, [sp, #0x1c]
001245f6  cmp        r7, r0
001245f8  blt        #0x124572
001245fa  nop        
001245fc  cbnz       r5, #0x124608
001245fe  mvn        r0, #0x18
00124602  add        sp, #0x5c
00124604  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124608  movs       r0, #0
0012460a  str        r0, [sp, #0x18]
0012460c  cbz        r6, #0x12466e
0012460e  add        r0, sp, #0x34
00124610  str        r0, [sp, #0x28]
00124612  mov        sl, r6
00124614  b          #0x124676
00124616  add        r3, sp, #4
00124618  mov        r2, sl
0012461a  movs       r1, #6
0012461c  add        r0, sp, #0x20
0012461e  bl         #0x12a344
00124622  mov        sb, r0
00124624  cmp.w      sb, #0
00124628  bne        #0x12462c
0012462a  b          #0x124672
0012462c  ldr        r0, [sp, #0x18]
0012462e  add        r0, sb
00124630  cmp        r0, #3
00124632  ble        #0x12463a
00124634  movs       r0, #0
00124636  str        r0, [sp, #0xc]
00124638  b          #0x12467c
0012463a  movs       r4, #0
0012463c  b          #0x124654
0012463e  add        r0, sp, #0x20
00124640  ldrb       r1, [r0, r4]
00124642  ldr        r0, [sp, #0x28]
00124644  strb       r1, [r0]
00124646  ldr        r0, [sp, #0x28]
00124648  adds       r0, r0, #1
0012464a  str        r0, [sp, #0x28]
0012464c  ldr        r0, [sp, #0x18]
0012464e  adds       r0, r0, #1
00124650  str        r0, [sp, #0x18]
00124652  adds       r4, r4, #1
00124654  cmp        r4, sb
00124656  blt        #0x12463e
00124658  ldr        r0, [sp, #0x18]
0012465a  cmp        r0, #3
0012465c  blt        #0x124670
0012465e  add.w      r0, sl, #2
00124662  ldr        r1, [sp, #0x48]
00124664  cmp        r0, r1
00124666  beq        #0x12466c
00124668  movs       r0, #0
0012466a  str        r0, [sp, #0xc]
0012466c  b          #0x12467c
0012466e  b          #0x12467e
00124670  nop        
00124672  add.w      sl, sl, #2
00124676  ldr        r0, [sp, #0x48]
00124678  cmp        sl, r0
0012467a  blo        #0x124616
0012467c  nop        
0012467e  movs       r1, #0
00124680  add        r2, sp, #0x34
00124682  ldr        r0, [sp, #0x18]
00124684  strb       r1, [r2, r0]
00124686  movs       r0, #0
00124688  add        r1, sp, #0x38
0012468a  strb       r0, [r1, r5]
0012468c  ldrb.w     r0, [sp, #0x38]
00124690  cmp        r0, #0xe5
00124692  bne        #0x12469a
00124694  movs       r0, #5
00124696  strb.w     r0, [sp, #0x38]
0012469a  movs       r3, #1
0012469c  movs       r2, #0xb
0012469e  movs       r1, #0x20
001246a0  mov        r0, r8
001246a2  bl         #0x128016
001246a6  movs       r3, #0
001246a8  mov        r2, r5
001246aa  add        r1, sp, #0x38
001246ac  mov        r0, r8
001246ae  bl         #0x128016
001246b2  movs       r3, #0
001246b4  add        r1, sp, #0x34
001246b6  add.w      r0, r8, #8
001246ba  ldr        r2, [sp, #0x18]
001246bc  bl         #0x128016
001246c0  movs       r1, #0
001246c2  ldr        r0, [sp, #0x80]
001246c4  strb       r1, [r0]
001246c6  ldr        r0, [sp, #0xc]
001246c8  cbz        r0, #0x124748
001246ca  ldrb.w     r0, [sp, #8]
001246ce  ubfx       r0, r0, #2, #1
001246d2  cbz        r0, #0x124748
001246d4  ldrb.w     r0, [sp, #4]
001246d8  ubfx       r0, r0, #2, #1
001246dc  cbz        r0, #0x124748
001246de  mov        r1, r8
001246e0  ldr        r2, [sp, #0x84]
001246e2  ldr        r0, [sp, #0x4c]
001246e4  bl         #0x125164
001246e8  cbz        r0, #0x1246f0
001246ea  mvn        r0, #0x16
001246ee  b          #0x124602
001246f0  ldrb.w     r0, [sp, #8]
001246f4  ubfx       r0, r0, #1, #1
001246f8  cbnz       r0, #0x124704
001246fa  ldrb.w     r0, [sp, #8]
001246fe  and        r0, r0, #1
00124702  cbz        r0, #0x124760
00124704  ldrb.w     r0, [sp, #4]
00124708  ubfx       r0, r0, #1, #1
0012470c  cbnz       r0, #0x124718
0012470e  ldrb.w     r0, [sp, #4]
00124712  and        r0, r0, #1
00124716  cbz        r0, #0x124760
00124718  ldrb.w     r0, [sp, #8]
0012471c  ubfx       r0, r0, #1, #1
00124720  cbnz       r0, #0x124738
00124722  ldrb.w     r0, [sp, #8]
00124726  and        r0, r0, #1
0012472a  cbz        r0, #0x124738
0012472c  ldr        r0, [sp, #0x80]
0012472e  ldrb       r0, [r0]
00124730  orr        r1, r0, #8
00124734  ldr        r0, [sp, #0x80]
00124736  strb       r1, [r0]
00124738  ldrb.w     r0, [sp, #4]
0012473c  ubfx       r0, r0, #1, #1
00124740  cbnz       r0, #0x12475c
00124742  ldrb.w     r0, [sp, #4]
00124746  b          #0x12474a
00124748  b          #0x124764
0012474a  and        r0, r0, #1
0012474e  cbz        r0, #0x12475c
00124750  ldr        r0, [sp, #0x80]
00124752  ldrb       r0, [r0]
00124754  orr        r1, r0, #0x10
00124758  ldr        r0, [sp, #0x80]
0012475a  strb       r1, [r0]
0012475c  movs       r0, #1
0012475e  b          #0x124602
00124760  movs       r0, #0
00124762  b          #0x124602
00124764  cmp        r5, #6
00124766  ble        #0x124770
00124768  ldr        r5, [sp, #0x14]
0012476a  movs       r0, #0x20
0012476c  strb.w     r0, [r8, #7]
00124770  movs       r0, #0x7e
00124772  strb.w     r0, [r8, r5]
00124776  movs       r7, #1
00124778  b          #0x124798
0012477a  add.w      r0, r7, #0x30
0012477e  uxtb       r1, r0
00124780  adds       r0, r5, #1
00124782  strb.w     r1, [r8, r0]
00124786  mov        r1, r8
00124788  ldr        r2, [sp, #0x84]
0012478a  ldr        r0, [sp, #0x4c]
0012478c  bl         #0x125164
00124790  cbnz       r0, #0x124796
00124792  movs       r0, #0
00124794  b          #0x124602
00124796  adds       r7, r7, #1
00124798  cmp        r7, #0xa
0012479a  blt        #0x12477a
0012479c  ubfx       r0, r7, #5, #3
001247a0  str        r0, [sp, #0x1c]
001247a2  uxth       r7, r7
001247a4  cmp        r5, #2
001247a6  ble        #0x1247b0
001247a8  ldr        r5, [sp, #0x10]
001247aa  movs       r0, #0x20
001247ac  strb.w     r0, [r8, #7]
001247b0  movs       r1, #0x7e
001247b2  adds       r0, r5, #4
001247b4  strb.w     r1, [r8, r0]
001247b8  ldr        r0, [sp, #0x1c]
001247ba  adds       r0, #0x31
001247bc  uxtb       r1, r0
001247be  adds       r0, r5, #5
001247c0  strb.w     r1, [r8, r0]
001247c4  b          #0x124844
001247c6  ubfx       r4, r7, #0xc, #4
001247ca  cmp        r4, #9
001247cc  ble        #0x1247d4
001247ce  add.w      r0, r4, #0x37
001247d2  b          #0x1247d8
001247d4  add.w      r0, r4, #0x31
001247d8  uxtb       r0, r0
001247da  strb.w     r0, [sp, #0x2c]
001247de  ubfx       r4, r7, #8, #4
001247e2  cmp        r4, #9
001247e4  ble        #0x1247ec
001247e6  add.w      r0, r4, #0x37
001247ea  b          #0x1247f0
001247ec  add.w      r0, r4, #0x31
001247f0  uxtb       r0, r0
001247f2  strb.w     r0, [sp, #0x2d]
001247f6  ubfx       r4, r7, #4, #4
001247fa  cmp        r4, #9
001247fc  ble        #0x124804
001247fe  add.w      r0, r4, #0x37
00124802  b          #0x124808
00124804  add.w      r0, r4, #0x31
00124808  uxtb       r0, r0
0012480a  strb.w     r0, [sp, #0x2e]
0012480e  and        r4, r7, #0xf
00124812  cmp        r4, #9
00124814  ble        #0x12481c
00124816  add.w      r0, r4, #0x37
0012481a  b          #0x124820
0012481c  add.w      r0, r4, #0x31
00124820  uxtb       r0, r0
00124822  strb.w     r0, [sp, #0x2f]
00124826  add.w      r0, r8, r5
0012482a  movs       r3, #0
0012482c  movs       r2, #4
0012482e  add        r1, sp, #0x2c
00124830  bl         #0x128016
00124834  mov        r1, r8
00124836  ldr        r2, [sp, #0x84]
00124838  ldr        r0, [sp, #0x4c]
0012483a  bl         #0x125164
0012483e  cbnz       r0, #0x124842
00124840  b          #0x124846
00124842  subs       r7, #0xb
00124844  b          #0x1247c6
00124846  nop        
00124848  movs       r0, #0
0012484a  b          #0x124602
0012484c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124850  sub        sp, #0x4c
00124852  mov        r5, r0
00124854  mov        r6, r1
00124856  ldr.w      sl, [r5, #8]
0012485a  movs       r0, #0
0012485c  strb.w     r0, [sl, #1]
00124860  add        r1, sp, #0x38
00124862  mov        r0, sl
00124864  bl         #0x127a12
00124868  cmp        r6, #0
0012486a  beq        #0x1248f6
0012486c  mov.w      r8, #0
00124870  movs       r3, #1
00124872  movs       r2, #0xc
00124874  movs       r1, #0
00124876  add        r0, sp, #8
00124878  bl         #0x128016
0012487c  ldrh       r0, [r6]
0012487e  movw       r1, #0xfeff
00124882  cmp        r0, r1
00124884  bne        #0x1248bc
00124886  movs       r4, #0
00124888  b          #0x1248a4
0012488a  adds       r0, r6, #2
0012488c  ldrh.w     r0, [r0, r4, lsl #1]
00124890  cbz        r0, #0x12489e
00124892  adds       r0, r6, #2
00124894  ldrb.w     r0, [r0, r4, lsl #1]
00124898  add        r1, sp, #8
0012489a  strb       r0, [r1, r4]
0012489c  b          #0x1248a0
0012489e  b          #0x1248a8
001248a0  adds       r0, r4, #1
001248a2  uxtb       r4, r0
001248a4  cmp        r4, #0xb
001248a6  blt        #0x12488a
001248a8  nop        
001248aa  adds       r0, r4, #1
001248ac  and        r8, r0, #0xff
001248b0  cmp.w      r8, #0xb
001248b4  ble        #0x1248e8
001248b6  mov.w      r8, #0xb
001248ba  b          #0x1248e8
001248bc  movs       r4, #0
001248be  b          #0x1248cc
001248c0  add.w      r0, r8, #1
001248c4  and        r8, r0, #0xff
001248c8  adds       r0, r4, #1
001248ca  uxtb       r4, r0
001248cc  ldrb       r0, [r6, r4]
001248ce  cmp        r0, #0
001248d0  bne        #0x1248c0
001248d2  cmp.w      r8, #0xb
001248d6  ble        #0x1248dc
001248d8  mov.w      r8, #0xb
001248dc  movs       r3, #0
001248de  mov        r2, r8
001248e0  mov        r1, r6
001248e2  add        r0, sp, #8
001248e4  bl         #0x128016
001248e8  ldr        r0, [pc, #0x18c]
001248ea  ldrb       r0, [r0]
001248ec  cmp        r0, #1
001248ee  bne        #0x1248f6
001248f0  mov        r0, r5
001248f2  bl         #0x12802c
001248f6  movs       r0, #0xe0
001248f8  strb.w     r0, [sl, #0x84]
001248fc  mov.w      sb, #0
00124900  mov.w      fp, #0
00124904  b          #0x124964
00124906  movs       r3, #0x2d
00124908  movs       r2, #0
0012490a  mov        r1, r2
0012490c  mov        r0, r2
0012490e  bl         #0x128000
00124912  str        r0, [sp, #0x34]
00124914  ldr        r0, [r5, #8]
00124916  ldr.w      r1, [r0, #0x80]
0012491a  ldrh       r0, [r0, #0x10]
0012491c  movs       r2, #0x20
0012491e  rsb        r0, r2, r0, lsl #9
00124922  cmp        r1, r0
00124924  bne        #0x12492c
00124926  ldr        r0, [r5, #8]
00124928  ldr.w      fp, [r0, #0x7c]
0012492c  movs       r1, #0x6e
0012492e  mov        r0, r5
00124930  bl         #0x127e08
00124934  mov        r7, r0
00124936  ldr        r0, [r5, #8]
00124938  ldr        r0, [r0, #0x7c]
0012493a  cmp        r0, fp
0012493c  bne        #0x124940
0012493e  b          #0x124966
00124940  ldrh       r0, [r7]
00124942  cbnz       r0, #0x124946
00124944  b          #0x124966
00124946  ldrb       r0, [r7, #0xb]
00124948  cmp        r0, #8
0012494a  bne        #0x124958
0012494c  ldrb       r0, [r7]
0012494e  cmp        r0, #0xe5
00124950  beq        #0x124958
00124952  mov.w      sb, #1
00124956  b          #0x124966
00124958  movs       r3, #0x2e
0012495a  movs       r2, #0
0012495c  mov        r1, r2
0012495e  ldr        r0, [sp, #0x34]
00124960  bl         #0x128000
00124964  b          #0x124906
00124966  nop        
00124968  movs       r3, #0x2e
0012496a  movs       r2, #0
0012496c  mov        r1, r2
0012496e  ldr        r0, [sp, #0x34]
00124970  bl         #0x128000
00124974  cbnz       r6, #0x124990
00124976  add        r1, sp, #0x38
00124978  mov        r0, sl
0012497a  bl         #0x1279f4
0012497e  cmp.w      sb, #1
00124982  bne        #0x12498c
00124984  movs       r0, #1
00124986  add        sp, #0x4c
00124988  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012498c  movs       r0, #0
0012498e  b          #0x124986
00124990  movs       r3, #0x2d
00124992  movs       r2, #0
00124994  mov        r1, r2
00124996  mov        r0, r2
00124998  bl         #0x128000
0012499c  str        r0, [sp, #0x34]
0012499e  cmp.w      sb, #0
001249a2  bne        #0x1249c0
001249a4  movs       r1, #1
001249a6  mov        r0, r5
001249a8  bl         #0x127f18
001249ac  mov        r7, r0
001249ae  cbnz       r7, #0x1249c0
001249b0  movs       r3, #0x2e
001249b2  movs       r2, #0
001249b4  mov        r1, r2
001249b6  ldr        r0, [sp, #0x34]
001249b8  bl         #0x128000
001249bc  movs       r0, #0
001249be  b          #0x124986
001249c0  movs       r3, #1
001249c2  movs       r2, #0x20
001249c4  movs       r1, #0
001249c6  add        r0, sp, #0x14
001249c8  bl         #0x128016
001249cc  movs       r3, #1
001249ce  movs       r2, #0xb
001249d0  movs       r1, #0x20
001249d2  add        r0, sp, #0x14
001249d4  bl         #0x128016
001249d8  movs       r0, #8
001249da  strb.w     r0, [sp, #0x1f]
001249de  movs       r3, #0
001249e0  mov        r2, r8
001249e2  add        r1, sp, #8
001249e4  add        r0, sp, #0x14
001249e6  bl         #0x128016
001249ea  movs       r3, #0x26
001249ec  movs       r2, #0
001249ee  mov        r1, r2
001249f0  add        r0, sp, #0x48
001249f2  bl         #0x128000
001249f6  movs       r3, #0x24
001249f8  movs       r2, #0
001249fa  mov        r1, r2
001249fc  add        r0, sp, #0x44
001249fe  bl         #0x128000
00124a02  ldrh.w     r0, [sp, #0x48]
00124a06  subw       r0, r0, #0x7bc
00124a0a  lsls       r0, r0, #9
00124a0c  ldrb.w     r1, [sp, #0x4a]
00124a10  orr.w      r0, r0, r1, lsl #5
00124a14  ldrb.w     r1, [sp, #0x4b]
00124a18  and        r1, r1, #0x1f
00124a1c  orrs       r0, r1
00124a1e  uxth       r0, r0
00124a20  strh.w     r0, [sp, #0x2c]
00124a24  ldrb.w     r1, [sp, #0x44]
00124a28  lsls       r1, r1, #0xb
00124a2a  ldrb.w     r2, [sp, #0x45]
00124a2e  orr.w      r1, r1, r2, lsl #5
00124a32  ldrb.w     r0, [sp, #0x46]
00124a36  add.w      r2, r0, r0, lsr #31
00124a3a  orr.w      r1, r1, r2, asr #1
00124a3e  uxth       r1, r1
00124a40  strh.w     r1, [sp, #0x2a]
00124a44  add        r1, sp, #0x14
00124a46  mov        r0, r5
00124a48  bl         #0x127eec
00124a4c  movs       r3, #2
00124a4e  movs       r2, #0
00124a50  mov        r1, r2
00124a52  mov        r0, r2
00124a54  ldr.w      ip, [pc, #0x24]
00124a58  str        r5, [sp]
00124a5a  ldr.w      ip, [ip]
00124a5e  blx        ip
00124a60  movs       r3, #0x2e
00124a62  movs       r2, #0
00124a64  mov        r1, r2
00124a66  ldr        r0, [sp, #0x34]
00124a68  bl         #0x128000
00124a6c  add        r1, sp, #0x38
00124a6e  mov        r0, sl
00124a70  bl         #0x1279f4
00124a74  movs       r0, #1
00124a76  b          #0x124986
00124a78  stm        r0!, {r4, r5}
00124a7a  movs       r2, r2
00124a7c  stm        r0!, {r3, r4, r5}
00124a7e  movs       r2, r2
00124a80  push       {r4, lr}
00124a82  mov        r4, r0
00124a84  cbz        r2, #0x124a9a
00124a86  ldr        r0, [r2, #8]
00124a88  cmp        r0, r1
00124a8a  bls        #0x124a9a
00124a8c  ldr        r0, [r2, #8]
00124a8e  subs       r0, r0, r1
00124a90  str        r0, [r2, #8]
00124a92  ldr        r0, [r2, #8]
00124a94  str        r0, [r2, #0x1c]
00124a96  movs       r0, #1
00124a98  pop        {r4, pc}
00124a9a  movs       r0, #0
00124a9c  b          #0x124a98
00124a9e  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124aa2  sub        sp, #0xc
00124aa4  mov        fp, r0
00124aa6  mov        r7, r1
00124aa8  mov        r8, r2
00124aaa  mov.w      sl, #0
00124aae  ldr.w      r4, [fp, #8]
00124ab2  movs       r0, #0
00124ab4  strb       r0, [r4, #1]
00124ab6  mov        sb, r8
00124ab8  ldrb.w     r1, [sb, #2]
00124abc  ldrb.w     r0, [r4, #0x78]
00124ac0  cmp        r1, r0
00124ac2  beq        #0x124acc
00124ac4  movs       r0, #0
00124ac6  add        sp, #0x1c
00124ac8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124acc  and        r0, r7, #0x80000000
00124ad0  cbnz       r0, #0x124ad6
00124ad2  movs       r6, #0x80
00124ad4  b          #0x124ad8
00124ad6  movs       r6, #0x81
00124ad8  bic        sl, r7, #0x80000000
00124adc  mov        r1, sp
00124ade  mov        r0, r4
00124ae0  bl         #0x127a12
00124ae4  cmp.w      sl, #0
00124ae8  bne        #0x124b1a
00124aea  cmp        r6, #0x80
00124aec  bne        #0x124afe
00124aee  movs       r2, #0
00124af0  movs       r1, #0x82
00124af2  mov        r0, fp
00124af4  ldr        r3, [sp, #0x18]
00124af6  bl         #0x127084
00124afa  mov        r5, r0
00124afc  b          #0x124b0c
00124afe  movs       r2, #0
00124b00  movs       r1, #0x83
00124b02  mov        r0, fp
00124b04  ldr        r3, [sp, #0x18]
00124b06  bl         #0x127084
00124b0a  mov        r5, r0
00124b0c  cbnz       r5, #0x124b1a
00124b0e  mov        r1, sp
00124b10  mov        r0, r4
00124b12  bl         #0x1279f4
00124b16  movs       r0, #0
00124b18  b          #0x124ac6
00124b1a  b          #0x124b3c
00124b1c  movs       r2, #0
00124b1e  mov        r1, r6
00124b20  mov        r0, fp
00124b22  ldr        r3, [sp, #0x18]
00124b24  bl         #0x127084
00124b28  mov        r5, r0
00124b2a  cbnz       r5, #0x124b38
00124b2c  mov        r1, sp
00124b2e  mov        r0, r4
00124b30  bl         #0x1279f4
00124b34  movs       r0, #0
00124b36  b          #0x124ac6
00124b38  sub.w      sl, sl, #1
00124b3c  cmp.w      sl, #0
00124b40  bne        #0x124b1c
00124b42  ldr        r0, [r4, #0x7c]
00124b44  str.w      r0, [sb, #0xc]
00124b48  ldr.w      r0, [r4, #0x80]
00124b4c  str.w      r0, [sb, #0x10]
00124b50  mov        r0, r5
00124b52  b          #0x124ac6
00124b54  push       {r4, lr}
00124b56  mov        r3, r0
00124b58  movs       r0, #0
00124b5a  ldr        r4, [pc, #4]
00124b5c  str        r0, [r4]
00124b5e  pop        {r4, pc}
00124b60  stm        r0!, {r3, r5}
00124b62  movs       r2, r2
00124b64  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124b68  sub        sp, #0x34
00124b6a  mov        r6, r1
00124b6c  mov        r5, r2
00124b6e  mov        r8, r3
00124b70  ldr        r0, [sp, #0x34]
00124b72  ldr.w      fp, [r0, #8]
00124b76  movs       r0, #0
00124b78  strb.w     r0, [fp, #1]
00124b7c  add        r1, sp, #0x24
00124b7e  mov        r0, fp
00124b80  bl         #0x127a12
00124b84  movs       r0, #0
00124b86  strb.w     r0, [sp, #0xf]
00124b8a  cmp.w      r8, #1
00124b8e  bne        #0x124bfa
00124b90  mov        sb, r5
00124b92  subs.w     r5, sb, #0
00124b96  beq        #0x124ba8
00124b98  movs       r3, #0x20
00124b9a  add        r2, sp, #4
00124b9c  mov        r1, sb
00124b9e  ldr        r0, [sp, #0x34]
00124ba0  bl         #0x1272fc
00124ba4  mov        r4, r0
00124ba6  b          #0x124bfa
00124ba8  movs       r3, #0x2d
00124baa  movs       r2, #0
00124bac  mov        r1, r2
00124bae  mov        r0, r2
00124bb0  bl         #0x128000
00124bb4  str        r0, [sp, #0x30]
00124bb6  ldr        r0, [sp, #0x34]
00124bb8  bl         #0x127de0
00124bbc  mov        r4, r0
00124bbe  cbz        r4, #0x124bc6
00124bc0  ldrb       r0, [r4, #0xb]
00124bc2  cmp        r0, #0xf
00124bc4  bne        #0x124be2
00124bc6  movs       r3, #0x2e
00124bc8  movs       r2, #0
00124bca  mov        r1, r2
00124bcc  ldr        r0, [sp, #0x30]
00124bce  bl         #0x128000
00124bd2  add        r1, sp, #0x24
00124bd4  mov        r0, fp
00124bd6  bl         #0x1279f4
00124bda  movs       r0, #0
00124bdc  add        sp, #0x44
00124bde  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124be2  movs       r3, #0
00124be4  movs       r2, #0x20
00124be6  mov        r1, r4
00124be8  add        r0, sp, #4
00124bea  bl         #0x128016
00124bee  movs       r3, #0x2e
00124bf0  movs       r2, #0
00124bf2  mov        r1, r2
00124bf4  ldr        r0, [sp, #0x30]
00124bf6  bl         #0x128000
00124bfa  cmp.w      r8, #0
00124bfe  bne        #0x124c20
00124c00  mov        sl, r5
00124c02  subs.w     r5, sl, #0
00124c06  bne        #0x124c12
00124c08  movs       r0, #0x19
00124c0a  strb.w     r0, [fp, #1]
00124c0e  movs       r0, #0
00124c10  b          #0x124bdc
00124c12  add        r2, sp, #4
00124c14  ldr.w      r1, [sl, #4]
00124c18  ldr        r0, [sp, #0x34]
00124c1a  bl         #0x128894
00124c1e  mov        r4, r0
00124c20  cbnz       r6, #0x124c28
00124c22  ldrb.w     r7, [sp, #0xf]
00124c26  b          #0x124c5e
00124c28  movs       r3, #0x2d
00124c2a  movs       r2, #0
00124c2c  mov        r1, r2
00124c2e  mov        r0, r2
00124c30  bl         #0x128000
00124c34  str        r0, [sp, #0x30]
00124c36  ldr        r0, [sp, #0x34]
00124c38  bl         #0x127de0
00124c3c  mov        r4, r0
00124c3e  ldrb.w     r0, [sp, #0xf]
00124c42  orrs       r0, r6
00124c44  strb.w     r0, [sp, #0xf]
00124c48  add        r1, sp, #4
00124c4a  ldr        r0, [sp, #0x34]
00124c4c  bl         #0x127eec
00124c50  movs       r3, #0x2e
00124c52  movs       r2, #0
00124c54  mov        r1, r2
00124c56  ldr        r0, [sp, #0x30]
00124c58  bl         #0x128000
00124c5c  mov        r7, r6
00124c5e  add        r1, sp, #0x24
00124c60  mov        r0, fp
00124c62  bl         #0x1279f4
00124c66  mov        r0, r7
00124c68  b          #0x124bdc
00124c6a  movs       r0, r0
00124c6c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00124c70  sub        sp, #0x18
00124c72  mov        r7, r0
00124c74  mov        r4, r1
00124c76  mov        sb, r2
00124c78  mov        sl, r3
00124c7a  ldrb       r0, [r4]
00124c7c  cmp        r0, #2
00124c7e  beq        #0x124c86
00124c80  ldrb       r0, [r4]
00124c82  cmp        r0, #4
00124c84  bne        #0x124d66
00124c86  ldr        r0, [r4, #8]
00124c88  cmp        r0, #0
00124c8a  beq        #0x124d66
00124c8c  ldr        r6, [r7, #8]
00124c8e  add        r1, sp, #4
00124c90  mov        r0, r6
00124c92  bl         #0x127a12
00124c96  ldr        r0, [r4, #0xc]
00124c98  str        r0, [r6, #0x7c]
00124c9a  ldr        r0, [r4, #0x10]
00124c9c  str.w      r0, [r6, #0x80]
00124ca0  movs       r0, #0
00124ca2  ldr        r1, [pc, #0x1bc]
00124ca4  str        r0, [r1]
00124ca6  movs       r3, #0x2d
00124ca8  movs       r2, #0
00124caa  mov        r1, r2
00124cac  mov        r0, r2
00124cae  bl         #0x128000
00124cb2  mov        r8, r0
00124cb4  mov        r0, r7
00124cb6  bl         #0x127de0
00124cba  mov        r5, r0
00124cbc  ldr        r0, [sp, #4]
00124cbe  str        r0, [r6, #0x7c]
00124cc0  ldr        r0, [sp, #8]
00124cc2  str.w      r0, [r6, #0x80]
00124cc6  cbz        r5, #0x124cce
00124cc8  ldrb       r0, [r5]
00124cca  cmp        r0, #0xe5
00124ccc  bne        #0x124cea
00124cce  ldrb       r0, [r4]
00124cd0  cmp        r0, #2
00124cd2  bne        #0x124cea
00124cd4  mov        r1, r4
00124cd6  mov        r0, r7
00124cd8  bl         #0x128df4
00124cdc  movs       r3, #0x2e
00124cde  movs       r2, #0
00124ce0  mov        r1, r2
00124ce2  mov        r0, r8
00124ce4  bl         #0x128000
00124ce8  b          #0x124e22
00124cea  movs       r3, #0x2e
00124cec  movs       r2, #0
00124cee  mov        r1, r2
00124cf0  mov        r0, r8
00124cf2  bl         #0x128000
00124cf6  ldr        r0, [pc, #0x16c]
00124cf8  ldrh       r0, [r0]
00124cfa  cbz        r0, #0x124d0a
00124cfc  ldr        r0, [pc, #0x164]
00124cfe  ldrh       r0, [r0]
00124d00  cmp        r0, #5
00124d02  beq        #0x124d0a
00124d04  movs       r0, #1
00124d06  ldr        r1, [pc, #0x15c]
00124d08  strh       r0, [r1]
00124d0a  movs       r2, #0
00124d0c  mov        r1, r4
00124d0e  mov        r0, r7
00124d10  bl         #0x1275c4
00124d14  cmp        r0, #0
00124d16  beq        #0x124e06
00124d18  add        r1, sp, #4
00124d1a  mov        r0, r6
00124d1c  bl         #0x127a12
00124d20  ldr        r0, [r4, #0xc]
00124d22  str        r0, [r6, #0x7c]
00124d24  ldr        r0, [r4, #0x10]
00124d26  str.w      r0, [r6, #0x80]
00124d2a  movs       r0, #0
00124d2c  ldr        r1, [pc, #0x130]
00124d2e  str        r0, [r1]
00124d30  movs       r3, #0x2d
00124d32  movs       r2, #0
00124d34  mov        r1, r2
00124d36  mov        r0, r2
00124d38  bl         #0x128000
00124d3c  mov        r8, r0
00124d3e  mov        r0, r7
00124d40  bl         #0x127de0
00124d44  mov        r5, r0
00124d46  cbnz       r5, #0x124d68
00124d48  ldr        r0, [sp, #4]
00124d4a  str        r0, [r6, #0x7c]
00124d4c  ldr        r0, [sp, #8]
00124d4e  str.w      r0, [r6, #0x80]
00124d52  movs       r3, #0x2e
00124d54  movs       r2, #0
00124d56  mov        r1, r2
00124d58  mov        r0, r8
00124d5a  bl         #0x128000
00124d5e  movs       r0, #0
00124d60  add        sp, #0x18
00124d62  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00124d66  b          #0x124e20
00124d68  ldr        r0, [r4, #4]
00124d6a  lsrs       r0, r0, #0x10
00124d6c  strh       r0, [r5, #0x14]
00124d6e  ldrh       r0, [r4, #4]
00124d70  strh       r0, [r5, #0x1a]
00124d72  ldr        r0, [r4, #8]
00124d74  str        r0, [r5, #0x1c]
00124d76  ldrh       r0, [r4, #0x20]
00124d78  strh       r0, [r5, #0x10]
00124d7a  ldrh       r0, [r4, #0x22]
00124d7c  strh       r0, [r5, #0xe]
00124d7e  movs       r3, #0x26
00124d80  movs       r2, #0
00124d82  mov        r1, r2
00124d84  add        r0, sp, #0x14
00124d86  bl         #0x128000
00124d8a  movs       r3, #0x24
00124d8c  movs       r2, #0
00124d8e  mov        r1, r2
00124d90  add        r0, sp, #0x10
00124d92  bl         #0x128000
00124d96  ldrh.w     r0, [sp, #0x14]
00124d9a  subw       r0, r0, #0x7bc
00124d9e  lsls       r0, r0, #9
00124da0  ldrb.w     r1, [sp, #0x16]
00124da4  orr.w      r0, r0, r1, lsl #5
00124da8  ldrb.w     r1, [sp, #0x17]
00124dac  and        r1, r1, #0x1f
00124db0  orrs       r0, r1
00124db2  strh       r0, [r5, #0x18]
00124db4  ldrb.w     r1, [sp, #0x10]
00124db8  lsls       r1, r1, #0xb
00124dba  ldrb.w     r2, [sp, #0x11]
00124dbe  orr.w      r1, r1, r2, lsl #5
00124dc2  ldrb.w     r0, [sp, #0x12]
00124dc6  add.w      r2, r0, r0, lsr #31
00124dca  orr.w      r1, r1, r2, asr #1
00124dce  strh       r1, [r5, #0x16]
00124dd0  movs       r1, #1
00124dd2  mov        r0, r7
00124dd4  bl         #0x12723c
00124dd8  movs       r3, #0x2e
00124dda  movs       r2, #0
00124ddc  mov        r1, r2
00124dde  mov        r0, r8
00124de0  bl         #0x128000
00124de4  ldr        r0, [sp, #4]
00124de6  str        r0, [r6, #0x7c]
00124de8  ldr        r0, [sp, #8]
00124dea  str.w      r0, [r6, #0x80]
00124dee  movs       r3, #2
00124df0  movs       r2, #0
00124df2  mov        r1, r2
00124df4  mov        r0, r2
00124df6  ldr.w      ip, [pc, #0x70]
00124dfa  str        r7, [sp]
00124dfc  ldr.w      ip, [ip]
00124e00  blx        ip
00124e02  b          #0x124e20
00124e04  b          #0x124e06
00124e06  ldrb       r0, [r4]
00124e08  cmp        r0, #2
00124e0a  bne        #0x124e20
00124e0c  movs       r3, #2
00124e0e  movs       r2, #0
00124e10  mov        r1, r2
00124e12  mov        r0, r2
00124e14  ldr.w      ip, [pc, #0x50]
00124e18  str        r7, [sp]
00124e1a  ldr.w      ip, [ip]
00124e1e  blx        ip
00124e20  nop        
00124e22  ldr        r0, [pc, #0x40]
00124e24  ldrh       r0, [r0]
00124e26  cmp        r0, #5
00124e28  beq        #0x124e30
00124e2a  movs       r0, #0
00124e2c  ldr        r1, [pc, #0x34]
00124e2e  strh       r0, [r1]
00124e30  movs       r3, #0x2d
00124e32  movs       r2, #0
00124e34  mov        r1, r2
00124e36  mov        r0, r2
00124e38  bl         #0x128000
00124e3c  mov        r8, r0
00124e3e  ldrb       r0, [r4]
00124e40  cmp        r0, #2
00124e42  bne        #0x124e4a
00124e44  movs       r0, #0xff
00124e46  strb       r0, [r4]
00124e48  b          #0x124e50
00124e4a  mov        r0, r4
00124e4c  bl         #0x12706c
00124e50  movs       r3, #0x2e
00124e52  movs       r2, #0
00124e54  mov        r1, r2
00124e56  mov        r0, r8
00124e58  bl         #0x128000
00124e5c  movs       r0, #1
00124e5e  b          #0x124d60
00124e60  stm        r0!, {r3, r5}
00124e62  movs       r2, r2
00124e64  stm        r0!, {r1, r2, r3, r4, r5}
00124e66  movs       r2, r2
00124e68  stm        r0!, {r3, r4, r5}
00124e6a  movs       r2, r2
00124e6c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00124e70  sub        sp, #0x54
00124e72  mov        r6, r1
00124e74  mov        sl, r2
00124e76  ldr        r0, [sp, #0x54]
00124e78  ldr        r7, [r0, #8]
00124e7a  movs       r0, #0
00124e7c  strb       r0, [r7, #1]
00124e7e  mov        r8, r0
00124e80  add        r1, sp, #0x38
00124e82  mov        r0, r7
00124e84  bl         #0x127a12
00124e88  movs       r0, #2
00124e8a  bl         #0x128d74
00124e8e  mov        r4, r0
00124e90  movs       r0, r4
00124e92  beq        #0x124ed0
00124e94  movs       r5, #1
00124e96  mov.w      fp, #0
00124e9a  ldrh       r1, [r6]
00124e9c  sub.w      r0, r1, #0xfe00
00124ea0  subs       r0, #0xff
00124ea2  bne        #0x124f30
00124ea4  add.w      r1, r6, r0, lsl #1
00124ea8  ldrh       r1, [r1, #2]
00124eaa  cbz        r1, #0x124ebc
00124eac  add.w      fp, fp, #1
00124eb0  uxth.w     fp, fp
00124eb4  adds       r0, r0, #1
00124eb6  uxtb       r0, r0
00124eb8  cmp        r0, #0xff
00124eba  blo        #0x124ea4
00124ebc  mov        r1, fp
00124ebe  adds       r0, r6, #2
00124ec0  bl         #0x12693c
00124ec4  cmp        r0, #0
00124ec6  bge        #0x124ed4
00124ec8  movs       r0, #0
00124eca  add        sp, #0x64
00124ecc  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00124ed0  movs       r0, #0
00124ed2  b          #0x124eca
00124ed4  movs       r0, #1
00124ed6  add        r1, sp, #0x50
00124ed8  strd       r1, r0, [sp]
00124edc  add        r3, sp, #0x44
00124ede  mov        r2, fp
00124ee0  adds       r1, r6, #2
00124ee2  ldr        r0, [sp, #0x54]
00124ee4  bl         #0x124484
00124ee8  cmp        r0, #0
00124eea  bge        #0x124ef0
00124eec  movs       r0, #0
00124eee  b          #0x124eca
00124ef0  mov.w      sb, #0
00124ef4  movs       r0, #0
00124ef6  add        r1, sp, #0x44
00124ef8  lsl.w      r2, sb, #7
00124efc  ldrb       r3, [r1, r0]
00124efe  orr.w      r2, r2, sb, lsr #1
00124f02  add        r2, r3
00124f04  and        sb, r2, #0xff
00124f08  adds       r0, r0, #1
00124f0a  uxtb       r0, r0
00124f0c  cmp        r0, #0xb
00124f0e  blo        #0x124ef8
00124f10  movs       r0, #0xd
00124f12  udiv       r1, fp, r0
00124f16  mls        r1, r0, r1, fp
00124f1a  cbz        r1, #0x124f28
00124f1c  udiv       r0, fp, r0
00124f20  adds       r0, r0, #1
00124f22  add        r0, r5
00124f24  uxtb       r5, r0
00124f26  b          #0x124f30
00124f28  udiv       r0, fp, r0
00124f2c  add        r0, r5
00124f2e  uxtb       r5, r0
00124f30  ldr        r0, [pc, #0x21c]
00124f32  ldrb       r0, [r0]
00124f34  cmp        r0, #1
00124f36  bne        #0x124f3e
00124f38  ldr        r0, [sp, #0x54]
00124f3a  bl         #0x12802c
00124f3e  movs       r2, #0
00124f40  movs       r3, #0x2d
00124f42  mov        r1, r2
00124f44  mov        r0, r2
00124f46  bl         #0x128000
00124f4a  str        r0, [sp, #0x2c]
00124f4c  mov        r1, r5
00124f4e  ldr        r0, [sp, #0x54]
00124f50  bl         #0x127f18
00124f54  mov        fp, r0
00124f56  movs       r2, #0
00124f58  movs       r3, #0x2e
00124f5a  mov        r1, r2
00124f5c  ldr        r0, [sp, #0x2c]
00124f5e  bl         #0x128000
00124f62  cmp.w      fp, #0
00124f66  beq        #0x124fb6
00124f68  ldr.w      fp, [pc, #0x1e8]
00124f6c  movs       r0, #0
00124f6e  str.w      r0, [fp]
00124f72  str.w      fp, [r4, #0x24]
00124f76  movs       r1, #2
00124f78  strb       r1, [r4]
00124f7a  str        r0, [r4, #4]
00124f7c  cmp.w      sl, #0
00124f80  beq        #0x124fbe
00124f82  ldrh       r0, [r7, #0x10]
00124f84  add.w      r1, sl, r0, lsl #9
00124f88  subs       r1, r1, #1
00124f8a  lsls       r0, r0, #9
00124f8c  udiv       r0, r1, r0
00124f90  str        r0, [sp, #0x28]
00124f92  str.w      sl, [r4, #8]
00124f96  movs       r2, #0
00124f98  mov        r1, r4
00124f9a  ldr        r0, [sp, #0x54]
00124f9c  bl         #0x1275c4
00124fa0  mov        r8, r0
00124fa2  movs.w     r0, r8
00124fa6  beq        #0x124fba
00124fa8  ldr        r0, [sp, #0x28]
00124faa  str.w      r0, [fp]
00124fae  movs       r0, #1
00124fb0  str.w      r0, [fp, #4]
00124fb4  b          #0x124fc4
00124fb6  movs       r0, #0
00124fb8  b          #0x124eca
00124fba  movs       r0, #0
00124fbc  b          #0x124eca
00124fbe  movs       r0, #0
00124fc0  str.w      r0, [fp, #4]
00124fc4  ldrh       r1, [r6]
00124fc6  sub.w      r0, r1, #0xfe00
00124fca  subs       r0, #0xff
00124fcc  bne        #0x12506e
00124fce  movs       r3, #1
00124fd0  movs       r2, #0x20
00124fd2  movs       r1, #0xff
00124fd4  add        r0, sp, #8
00124fd6  bl         #0x128016
00124fda  mov.w      fp, #0x40
00124fde  movs       r0, #0xf
00124fe0  strb.w     r0, [sp, #0x13]
00124fe4  movs       r0, #0
00124fe6  strb.w     r0, [sp, #0x14]
00124fea  strb.w     sb, [sp, #0x15]
00124fee  strh.w     r0, [sp, #0x22]
00124ff2  b          #0x12506a
00124ff4  sub.w      sb, r5, #1
00124ff8  orr.w      r0, sb, fp
00124ffc  strb.w     r0, [sp, #8]
00125000  movs       r1, #0
00125002  movs       r0, #1
00125004  ldr.w      lr, [pc, #0x150]
00125008  mov        r2, lr
0012500a  lsls.w     r3, lr, r0
0012500e  bpl        #0x125048
00125010  adds       r3, r0, #1
00125012  lsls       r2, r3
00125014  bpl        #0x125048
00125016  subs       r2, r5, #2
00125018  add.w      fp, r2, r2, lsl #2
0012501c  add.w      ip, r6, r1
00125020  add.w      r2, fp, r2, lsl #3
00125024  add.w      r2, ip, r2, lsl #1
00125028  add.w      ip, sp, #8
0012502c  ldrb.w     fp, [r2, #2]
00125030  strb.w     fp, [ip, r0]
00125034  add        r0, ip
00125036  ldrb.w     fp, [r2, #3]
0012503a  strb.w     fp, [r0, #1]
0012503e  ldrh       r0, [r2, #2]
00125040  cbz        r0, #0x125050
00125042  uxtb       r0, r3
00125044  adds       r1, r1, #2
00125046  uxtb       r1, r1
00125048  adds       r0, r0, #1
0012504a  uxtb       r0, r0
0012504c  cmp        r0, #0x20
0012504e  blo        #0x125008
00125050  mov.w      fp, #0
00125054  add        r1, sp, #8
00125056  ldr        r0, [sp, #0x54]
00125058  bl         #0x127eec
0012505c  movs       r1, #0x6e
0012505e  ldr        r0, [sp, #0x54]
00125060  bl         #0x127e08
00125064  cbz        r0, #0x125092
00125066  and        r5, sb, #0xff
0012506a  cmp        r5, #1
0012506c  bhi        #0x124ff4
0012506e  movs       r3, #1
00125070  movs       r2, #0x20
00125072  movs       r1, #0
00125074  add        r0, sp, #8
00125076  bl         #0x128016
0012507a  ldrh       r1, [r6]
0012507c  sub.w      r0, r1, #0xfe00
00125080  subs       r0, #0xff
00125082  beq        #0x125096
00125084  movs       r3, #0
00125086  movs       r2, #0xb
00125088  mov        r1, r6
0012508a  add        r0, sp, #8
0012508c  bl         #0x128016
00125090  b          #0x1250a2
00125092  movs       r0, #0
00125094  b          #0x124eca
00125096  movs       r3, #0
00125098  movs       r2, #0xb
0012509a  add        r1, sp, #0x44
0012509c  add        r0, sp, #8
0012509e  bl         #0x128016
001250a2  movs       r0, #0x20
001250a4  strb.w     r0, [sp, #0x13]
001250a8  str.w      sl, [sp, #0x24]
001250ac  lsr.w      r0, r8, #0x10
001250b0  strh.w     r0, [sp, #0x1c]
001250b4  strh.w     r8, [sp, #0x22]
001250b8  movs       r2, #0
001250ba  movs       r3, #0x2d
001250bc  mov        r1, r2
001250be  mov        r0, r2
001250c0  bl         #0x128000
001250c4  mov        r5, r0
001250c6  add        r1, sp, #8
001250c8  ldr        r0, [sp, #0x54]
001250ca  bl         #0x127eec
001250ce  movs       r2, #0
001250d0  movs       r3, #0x2e
001250d2  mov        r1, r2
001250d4  mov        r0, r5
001250d6  bl         #0x128000
001250da  movs       r2, #0
001250dc  movs       r3, #0x26
001250de  mov        r1, r2
001250e0  add        r0, sp, #0x34
001250e2  bl         #0x128000
001250e6  movs       r2, #0
001250e8  movs       r3, #0x24
001250ea  mov        r1, r2
001250ec  add        r0, sp, #0x30
001250ee  bl         #0x128000
001250f2  ldrh.w     r0, [sp, #0x22]
001250f6  ldrh.w     r1, [sp, #0x1c]
001250fa  add.w      r0, r0, r1, lsl #16
001250fe  str        r0, [r4, #4]
00125100  ldr        r1, [sp, #0x24]
00125102  str        r1, [r4, #8]
00125104  ldr        r1, [r7, #0x7c]
00125106  str        r1, [r4, #0xc]
00125108  ldr.w      r1, [r7, #0x80]
0012510c  str        r1, [r4, #0x10]
0012510e  str        r0, [r4, #0x14]
00125110  movs       r0, #0
00125112  str        r0, [r4, #0x18]
00125114  str        r0, [r4, #0x1c]
00125116  ldrh.w     r0, [sp, #0x34]
0012511a  ldrb.w     r1, [sp, #0x36]
0012511e  subw       r0, r0, #0x7bc
00125122  lsls       r0, r0, #9
00125124  orr.w      r0, r0, r1, lsl #5
00125128  ldrb.w     r1, [sp, #0x37]
0012512c  and        r1, r1, #0x1f
00125130  orrs       r0, r1
00125132  strh       r0, [r4, #0x20]
00125134  ldrb.w     r0, [sp, #0x30]
00125138  ldrb.w     r1, [sp, #0x31]
0012513c  lsls       r0, r0, #0xb
0012513e  orr.w      r0, r0, r1, lsl #5
00125142  ldrb.w     r1, [sp, #0x32]
00125146  orr.w      r0, r0, r1, lsr #1
0012514a  strh       r0, [r4, #0x22]
0012514c  mov        r0, r4
0012514e  b          #0x124eca
00125150  stm        r0!, {r4, r5}
00125152  movs       r2, r2
00125154  stm        r0!, {r5}
00125156  movs       r2, r2
00125158  .data      ; cfff
0012515a  ldrb       r3, [r4, #0x1f]
0012515c  push       {r4, lr}
0012515e  mov        r4, r0
00125160  movs       r0, #0
00125162  pop        {r4, pc}
00125164  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00125168  sub        sp, #0x20
0012516a  mov        r6, r0
0012516c  mov        r8, r1
0012516e  mov        r7, r2
00125170  ldr.w      sl, [r6, #8]
00125174  movs       r0, #0
00125176  strb.w     r0, [sl, #1]
0012517a  cbnz       r7, #0x125180
0012517c  movs       r0, #0x10
0012517e  b          #0x125182
00125180  movs       r0, #0x20
00125182  mov        sb, r0
00125184  mov        r3, sb
00125186  mov        r2, sp
00125188  mov        r1, r8
0012518a  mov        r0, r6
0012518c  bl         #0x1272fc
00125190  mov        r4, r0
00125192  cbnz       r4, #0x12519c
00125194  movs       r0, #0
00125196  add        sp, #0x20
00125198  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012519c  ldrh       r0, [r4, #0x1a]
0012519e  ldrh       r1, [r4, #0x14]
001251a0  add.w      r5, r0, r1, lsl #16
001251a4  cbz        r5, #0x1251aa
001251a6  ldr        r0, [r4, #0x1c]
001251a8  cbnz       r0, #0x1251ac
001251aa  movs       r5, #1
001251ac  mov        r0, r5
001251ae  b          #0x125196
001251b0  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001251b4  sub        sp, #4
001251b6  mov        r5, r1
001251b8  mov        r6, r2
001251ba  mov        sl, r3
001251bc  ldr        r0, [sp, #4]
001251be  ldr        r4, [r0, #8]
001251c0  movs       r0, #0
001251c2  strb       r0, [r4, #1]
001251c4  cbnz       r5, #0x1251ce
001251c6  cbnz       r6, #0x1251ce
001251c8  add        sp, #0x14
001251ca  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001251ce  cmp.w      sl, #0
001251d2  bne        #0x12520e
001251d4  ldrb.w     r0, [r4, #0x78]
001251d8  adds       r7, r0, #1
001251da  b          #0x1251ee
001251dc  movs       r1, #0
001251de  add.w      r0, r4, #0x30
001251e2  str.w      r1, [r0, r7, lsl #3]
001251e6  add.w      r0, r0, r7, lsl #3
001251ea  str        r1, [r0, #4]
001251ec  adds       r7, r7, #1
001251ee  cmp        r7, #9
001251f0  blo        #0x1251dc
001251f2  cbz        r5, #0x125202
001251f4  movs       r3, #0
001251f6  movs       r2, #0x4c
001251f8  add.w      r1, r4, #0x30
001251fc  mov        r0, r5
001251fe  bl         #0x128016
00125202  cbz        r6, #0x12520e
00125204  ldr        r0, [r4, #0x7c]
00125206  str        r0, [r6]
00125208  ldr.w      r0, [r4, #0x80]
0012520c  str        r0, [r6, #4]
0012520e  cmp.w      sl, #1
00125212  bne        #0x12530e
00125214  cbz        r5, #0x125224
00125216  movs       r3, #0
00125218  movs       r2, #0x48
0012521a  adds       r1, r5, #4
0012521c  add.w      r0, r4, #0x34
00125220  bl         #0x128016
00125224  cbz        r6, #0x125280
00125226  movs       r7, #0
00125228  ldr.w      fp, [r6]
0012522c  cbz        r5, #0x12525e
0012522e  ldrb.w     r1, [r4, #0x78]
00125232  add.w      r0, r4, #0x30
00125236  ldr.w      sb, [r0, r1, lsl #3]
0012523a  b          #0x125252
0012523c  mov        r1, sb
0012523e  ldr        r0, [sp, #4]
00125240  bl         #0x1274c8
00125244  mov        sb, r0
00125246  cmp.w      sb, #0
0012524a  bne        #0x125250
0012524c  movs       r0, #0
0012524e  b          #0x1251c8
00125250  adds       r7, r7, #1
00125252  cmp        fp, sb
00125254  bne        #0x12523c
00125256  ldrh       r0, [r4, #0x10]
00125258  muls       r0, r7, r0
0012525a  lsl.w      sb, r0, #9
0012525e  str.w      fp, [r4, #0x7c]
00125262  ldr        r0, [r6, #4]
00125264  str.w      r0, [r4, #0x80]
00125268  cbz        r5, #0x125280
0012526a  ldr.w      r0, [r4, #0x80]
0012526e  add.w      r1, r0, sb
00125272  ldrb.w     r2, [r4, #0x78]
00125276  add.w      r0, r4, #0x30
0012527a  add.w      r0, r0, r2, lsl #3
0012527e  str        r1, [r0, #4]
00125280  cbz        r5, #0x1252c4
00125282  ldrb.w     r1, [r4, #0x78]
00125286  add.w      r0, r4, #0x30
0012528a  add.w      r0, r0, r1, lsl #3
0012528e  ldr        r0, [r0, #4]
00125290  cbnz       r0, #0x1252be
00125292  ldrb.w     r1, [r4, #0x78]
00125296  add.w      r0, r4, #0x30
0012529a  ldr.w      r0, [r0, r1, lsl #3]
0012529e  str        r0, [r4, #0x7c]
001252a0  movs       r0, #0
001252a2  str.w      r0, [r4, #0x80]
001252a6  ldrb.w     r0, [r4, #0x78]
001252aa  cmp        r0, #0
001252ac  ble        #0x1252b6
001252ae  movs       r0, #0xe0
001252b0  strb.w     r0, [r4, #0x84]
001252b4  b          #0x1252c4
001252b6  movs       r0, #0
001252b8  strb.w     r0, [r4, #0x84]
001252bc  b          #0x1252c4
001252be  movs       r0, #0
001252c0  strb.w     r0, [r4, #0x84]
001252c4  movs       r0, #0x6e
001252c6  strb.w     r0, [r4, #0x85]
001252ca  movs       r3, #0x2d
001252cc  movs       r2, #0
001252ce  mov        r1, r2
001252d0  mov        r0, r2
001252d2  bl         #0x128000
001252d6  str        r0, [sp]
001252d8  ldr        r0, [sp, #4]
001252da  bl         #0x127de0
001252de  mov        r8, r0
001252e0  cmp.w      r8, #0
001252e4  beq        #0x1252fe
001252e6  ldrb.w     r0, [r8, #0xb]
001252ea  cmp        r0, #8
001252ec  beq        #0x1252fe
001252ee  ldrb.w     r0, [r8, #0xb]
001252f2  cmp        r0, #0xf
001252f4  beq        #0x1252fe
001252f6  ldrb.w     r0, [r8]
001252fa  cmp        r0, #0xe5
001252fc  bne        #0x125310
001252fe  movs       r3, #0x2e
00125300  movs       r2, #0
00125302  mov        r1, r2
00125304  ldr        r0, [sp]
00125306  bl         #0x128000
0012530a  movs       r0, #0
0012530c  b          #0x1251c8
0012530e  b          #0x12531c
00125310  movs       r3, #0x2e
00125312  movs       r2, #0
00125314  mov        r1, r2
00125316  ldr        r0, [sp]
00125318  bl         #0x128000
0012531c  movs       r0, #1
0012531e  b          #0x1251c8
00125320  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125324  sub        sp, #0x2c
00125326  mov        sb, r0
00125328  mov        r7, r1
0012532a  mov        r8, r2
0012532c  ldr.w      r6, [sb, #8]
00125330  movs       r0, #0
00125332  strb       r0, [r6, #1]
00125334  cmp.w      r8, #0
00125338  bne        #0x12533e
0012533a  movs       r0, #0x10
0012533c  b          #0x125340
0012533e  movs       r0, #0x20
00125340  mov        r5, r0
00125342  cbnz       r7, #0x12535c
00125344  movs       r3, #0x2d
00125346  movs       r2, #0
00125348  mov        r1, r2
0012534a  mov        r0, r2
0012534c  bl         #0x128000
00125350  str        r0, [sp, #0x28]
00125352  mov        r0, sb
00125354  bl         #0x127de0
00125358  mov        r4, r0
0012535a  b          #0x12536a
0012535c  mov        r3, r5
0012535e  add        r2, sp, #8
00125360  mov        r1, r7
00125362  mov        r0, sb
00125364  bl         #0x1272fc
00125368  mov        r4, r0
0012536a  cbz        r4, #0x125374
0012536c  ldrb       r0, [r4, #0xb]
0012536e  ands       r0, r5
00125370  cmp        r0, r5
00125372  beq        #0x125398
00125374  cmp.w      r8, #0
00125378  bne        #0x12537e
0012537a  movs       r0, #9
0012537c  b          #0x125380
0012537e  movs       r0, #8
00125380  strb       r0, [r6, #1]
00125382  cbnz       r7, #0x125390
00125384  movs       r3, #0x2e
00125386  movs       r2, #0
00125388  mov        r1, r2
0012538a  ldr        r0, [sp, #0x28]
0012538c  bl         #0x128000
00125390  movs       r0, #0
00125392  add        sp, #0x2c
00125394  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125398  ldrh       r0, [r4, #0x1a]
0012539a  ldrh       r1, [r4, #0x14]
0012539c  add.w      sl, r0, r1, lsl #16
001253a0  cbnz       r7, #0x1253ae
001253a2  movs       r3, #0x2e
001253a4  movs       r2, #0
001253a6  mov        r1, r2
001253a8  ldr        r0, [sp, #0x28]
001253aa  bl         #0x128000
001253ae  movs       r0, #0x6e
001253b0  strb.w     r0, [r6, #0x85]
001253b4  cmp        r5, #0x10
001253b6  bne        #0x1253ec
001253b8  movs       r3, #0
001253ba  mov        r2, r3
001253bc  movs       r1, #0x2f
001253be  mov        r0, sb
001253c0  bl         #0x12428e
001253c4  movs       r3, #4
001253c6  movs       r2, #0
001253c8  movs       r1, #0x82
001253ca  mov        r0, sb
001253cc  bl         #0x127084
001253d0  mov        fp, r0
001253d2  movs       r3, #0
001253d4  mov        r2, r3
001253d6  movs       r1, #0x7c
001253d8  mov        r0, sb
001253da  bl         #0x12428e
001253de  cmp.w      fp, #0
001253e2  beq        #0x1253ec
001253e4  movs       r0, #0x13
001253e6  strb       r0, [r6, #1]
001253e8  movs       r0, #0
001253ea  b          #0x125392
001253ec  movs       r3, #0x2d
001253ee  movs       r2, #0
001253f0  mov        r1, r2
001253f2  mov        r0, r2
001253f4  bl         #0x128000
001253f8  str        r0, [sp, #0x28]
001253fa  mov        r0, sb
001253fc  bl         #0x127de0
00125400  mov        r4, r0
00125402  cbz        r4, #0x12540c
00125404  ldrb       r0, [r4, #0xb]
00125406  ands       r0, r5
00125408  cmp        r0, r5
0012540a  beq        #0x12542a
0012540c  cmp.w      r8, #0
00125410  bne        #0x125416
00125412  movs       r0, #9
00125414  b          #0x125418
00125416  movs       r0, #8
00125418  strb       r0, [r6, #1]
0012541a  movs       r3, #0x2e
0012541c  movs       r2, #0
0012541e  mov        r1, r2
00125420  ldr        r0, [sp, #0x28]
00125422  bl         #0x128000
00125426  movs       r0, #0
00125428  b          #0x125392
0012542a  movs       r0, #0xe5
0012542c  strb       r0, [r4]
0012542e  movs       r1, #1
00125430  mov        r0, sb
00125432  bl         #0x12723c
00125436  b          #0x125458
00125438  movs       r1, #0x70
0012543a  mov        r0, sb
0012543c  bl         #0x127e08
00125440  mov        r4, r0
00125442  cbz        r4, #0x12544a
00125444  ldrb       r0, [r4, #0xb]
00125446  cmp        r0, #0xf
00125448  beq        #0x12544c
0012544a  b          #0x12545a
0012544c  movs       r0, #0xe5
0012544e  strb       r0, [r4]
00125450  movs       r1, #1
00125452  mov        r0, sb
00125454  bl         #0x12723c
00125458  b          #0x125438
0012545a  nop        
0012545c  movs       r3, #0x2e
0012545e  movs       r2, #0
00125460  mov        r1, r2
00125462  ldr        r0, [sp, #0x28]
00125464  bl         #0x128000
00125468  mov        r1, sl
0012546a  mov        r0, sb
0012546c  bl         #0x123f5c
00125470  movs       r3, #2
00125472  movs       r2, #0
00125474  mov        r1, r2
00125476  mov        r0, r2
00125478  ldr.w      ip, [pc, #0x10]
0012547c  str.w      sb, [sp]
00125480  ldr.w      ip, [ip]
00125484  blx        ip
00125486  movs       r0, #1
00125488  b          #0x125392
0012548a  movs       r0, r0
0012548c  stm        r0!, {r3, r4, r5}
0012548e  movs       r2, r2
00125490  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125494  sub        sp, #0x24
00125496  mov        sl, r0
00125498  mov        fp, r3
0012549a  ldr.w      r5, [sl, #8]
0012549e  movs       r0, #0
001254a0  strb       r0, [r5, #1]
001254a2  add        r1, sp, #4
001254a4  mov        r0, r5
001254a6  bl         #0x127a12
001254aa  ldrh       r0, [r5, #0x10]
001254ac  lsls       r0, r0, #9
001254ae  udiv       r0, fp, r0
001254b2  str        r0, [sp, #0x18]
001254b4  ldrh       r0, [r5, #0x10]
001254b6  lsls       r0, r0, #9
001254b8  udiv       r1, fp, r0
001254bc  mls        r0, r0, r1, fp
001254c0  str        r0, [sp, #0x10]
001254c2  ldrh       r1, [r5, #0x10]
001254c4  lsls       r0, r1, #9
001254c6  add.w      r2, r0, r0, lsr #31
001254ca  ldr        r1, [sp, #0x10]
001254cc  cmp.w      r1, r2, asr #1
001254d0  blo        #0x1254d8
001254d2  ldr        r0, [sp, #0x18]
001254d4  adds       r0, r0, #1
001254d6  str        r0, [sp, #0x18]
001254d8  movs       r3, #0
001254da  movs       r2, #2
001254dc  mov        r0, sl
001254de  ldr        r1, [sp, #0x28]
001254e0  bl         #0x1258a0
001254e4  mov        r4, r0
001254e6  cbnz       r4, #0x1254f0
001254e8  movs       r0, #0
001254ea  add        sp, #0x34
001254ec  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001254f0  ldr        r0, [r4, #4]
001254f2  str        r0, [sp, #0x1c]
001254f4  ldr        r0, [sp, #0x18]
001254f6  subs       r2, r0, #1
001254f8  mov        r0, sl
001254fa  ldr        r1, [sp, #0x1c]
001254fc  bl         #0x127db4
00125500  str        r0, [sp, #0x20]
00125502  movs       r2, #1
00125504  mov        r0, sl
00125506  ldr        r1, [sp, #0x20]
00125508  bl         #0x127db4
0012550c  mov        r7, r0
0012550e  ldrb.w     r0, [sl, #1]
00125512  cbnz       r0, #0x12551a
00125514  mvn        r8, #0xf0000000
00125518  b          #0x12551e
0012551a  movw       r8, #0xffff
0012551e  mov        r2, r8
00125520  mov        r0, sl
00125522  ldr        r1, [sp, #0x20]
00125524  bl         #0x127a30
00125528  ldr        r6, [r4, #8]
0012552a  ldr        r0, [sp, #0x18]
0012552c  lsls       r0, r0, #9
0012552e  ldrh       r1, [r5, #0x10]
00125530  muls       r0, r1, r0
00125532  str        r0, [r4, #8]
00125534  ldr        r0, [r4, #8]
00125536  cmp        r0, r6
00125538  bls        #0x12553c
0012553a  str        r6, [r4, #8]
0012553c  ldr        r0, [r4, #8]
0012553e  subs       r6, r6, r0
00125540  mov        r1, r4
00125542  mov        r0, sl
00125544  bl         #0x12a478
00125548  mov        sb, r0
0012554a  cmp.w      sb, #0
0012554e  bne        #0x125554
00125550  movs       r0, #0
00125552  b          #0x1254ea
00125554  movs       r3, #0x2d
00125556  movs       r2, #0
00125558  mov        r1, r2
0012555a  mov        r0, r2
0012555c  bl         #0x128000
00125560  str        r0, [sp, #0x14]
00125562  ldrb       r0, [r4]
00125564  cmp        r0, #2
00125566  bne        #0x12556e
00125568  movs       r0, #0xff
0012556a  strb       r0, [r4]
0012556c  b          #0x125574
0012556e  mov        r0, r4
00125570  bl         #0x12706c
00125574  movs       r3, #0x2e
00125576  movs       r2, #0
00125578  mov        r1, r2
0012557a  ldr        r0, [sp, #0x14]
0012557c  bl         #0x128000
00125580  movs       r3, #0
00125582  mov        r2, r3
00125584  mov        r0, sl
00125586  ldr        r1, [sp, #0x2c]
00125588  bl         #0x124e6c
0012558c  mov        r4, r0
0012558e  cbnz       r4, #0x125594
00125590  movs       r0, #0
00125592  b          #0x1254ea
00125594  cbz        r6, #0x12559c
00125596  str        r7, [r4, #4]
00125598  str        r7, [r4, #0x14]
0012559a  str        r6, [r4, #8]
0012559c  mov        r1, r4
0012559e  mov        r0, sl
001255a0  bl         #0x12a478
001255a4  mov        sb, r0
001255a6  cmp.w      sb, #0
001255aa  bne        #0x1255b0
001255ac  movs       r0, #0
001255ae  b          #0x1254ea
001255b0  movs       r3, #0x2d
001255b2  movs       r2, #0
001255b4  mov        r1, r2
001255b6  mov        r0, r2
001255b8  bl         #0x128000
001255bc  str        r0, [sp, #0x14]
001255be  ldrb       r0, [r4]
001255c0  cmp        r0, #2
001255c2  bne        #0x1255ca
001255c4  movs       r0, #0xff
001255c6  strb       r0, [r4]
001255c8  b          #0x1255d0
001255ca  mov        r0, r4
001255cc  bl         #0x12706c
001255d0  movs       r3, #0x2e
001255d2  movs       r2, #0
001255d4  mov        r1, r2
001255d6  ldr        r0, [sp, #0x14]
001255d8  bl         #0x128000
001255dc  add        r1, sp, #4
001255de  mov        r0, r5
001255e0  bl         #0x1279f4
001255e4  movs       r0, #1
001255e6  b          #0x1254ea
001255e8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001255ec  sub        sp, #0x20
001255ee  mov        r8, r0
001255f0  mov        r6, r1
001255f2  mov        r5, r2
001255f4  mov        r7, r3
001255f6  ldr.w      sl, [r8, #8]
001255fa  movs       r0, #0
001255fc  strb.w     r0, [sl, #1]
00125600  cbnz       r7, #0x125606
00125602  ldr        r0, [r5, #8]
00125604  str        r0, [r6]
00125606  cmp        r7, #1
00125608  bne        #0x125672
0012560a  movs       r3, #0x2d
0012560c  movs       r2, #0
0012560e  mov        r1, r2
00125610  mov        r0, r2
00125612  bl         #0x128000
00125616  mov        sb, r0
00125618  cbz        r5, #0x12562a
0012561a  movs       r3, #0x20
0012561c  mov        r2, sp
0012561e  mov        r1, r5
00125620  mov        r0, r8
00125622  bl         #0x1272fc
00125626  mov        r4, r0
00125628  b          #0x125632
0012562a  mov        r0, r8
0012562c  bl         #0x127de0
00125630  mov        r4, r0
00125632  cbnz       r4, #0x125648
00125634  movs       r3, #0x2e
00125636  movs       r2, #0
00125638  mov        r1, r2
0012563a  mov        r0, sb
0012563c  bl         #0x128000
00125640  movs       r0, #0
00125642  add        sp, #0x20
00125644  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00125648  ldrb       r0, [r4, #0xb]
0012564a  and        r0, r0, #0x20
0012564e  cmp        r0, #0x20
00125650  beq        #0x125662
00125652  movs       r3, #0x2e
00125654  movs       r2, #0
00125656  mov        r1, r2
00125658  mov        r0, sb
0012565a  bl         #0x128000
0012565e  movs       r0, #0
00125660  b          #0x125642
00125662  ldr        r0, [r4, #0x1c]
00125664  str        r0, [r6]
00125666  movs       r3, #0x2e
00125668  movs       r2, #0
0012566a  mov        r1, r2
0012566c  mov        r0, sb
0012566e  bl         #0x128000
00125672  movs       r0, #1
00125674  b          #0x125642
00125676  movs       r0, r0
00125678  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012567c  sub        sp, #0x24
0012567e  mov        r5, r1
00125680  ldr        r0, [sp, #0x24]
00125682  ldr        r0, [r0, #8]
00125684  str        r0, [sp, #0x14]
00125686  movs       r1, #0
00125688  ldr        r0, [sp, #0x14]
0012568a  strb       r1, [r0, #1]
0012568c  add        r1, sp, #4
0012568e  ldr        r0, [sp, #0x14]
00125690  bl         #0x127a12
00125694  ldr        r0, [sp, #0x24]
00125696  ldrb       r0, [r0, #1]
00125698  cbnz       r0, #0x1256a0
0012569a  mvn        sb, #0xf0000000
0012569e  b          #0x1256a4
001256a0  movw       sb, #0xffff
001256a4  ldr        r0, [r5, #0x14]
001256a6  str        r0, [sp, #0x20]
001256a8  movs       r2, #1
001256aa  ldrd       r1, r0, [sp, #0x20]
001256ae  bl         #0x127db4
001256b2  str        r0, [sp, #0x1c]
001256b4  movs       r3, #0
001256b6  mov        r2, r3
001256b8  ldr        r1, [sp, #0x2c]
001256ba  ldr        r0, [sp, #0x24]
001256bc  bl         #0x1258a0
001256c0  mov        r4, r0
001256c2  cbnz       r4, #0x1256cc
001256c4  movs       r0, #0
001256c6  add        sp, #0x34
001256c8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001256cc  ldr        r2, [r4, #4]
001256ce  ldrd       r1, r0, [sp, #0x20]
001256d2  bl         #0x127a30
001256d6  ldr        r0, [sp, #0x14]
001256d8  ldrh       r0, [r0, #0x10]
001256da  lsls       r6, r0, #9
001256dc  ldr        r0, [r4, #8]
001256de  udiv       r7, r0, r6
001256e2  ldr        r0, [r4, #8]
001256e4  udiv       r1, r0, r6
001256e8  mls        r0, r6, r1, r0
001256ec  cbz        r0, #0x1256f0
001256ee  adds       r7, r7, #1
001256f0  mul        r0, r7, r6
001256f4  str        r0, [sp, #0x18]
001256f6  mov.w      sl, #0
001256fa  ldr        r0, [sp, #0x1c]
001256fc  cbnz       r0, #0x125702
001256fe  str.w      sb, [sp, #0x1c]
00125702  ldr        r1, [r4, #8]
00125704  ldr        r0, [sp, #0x18]
00125706  cmp        r1, r0
00125708  beq        #0x12574a
0012570a  subs       r2, r7, #1
0012570c  ldr        r1, [r4, #4]
0012570e  ldr        r0, [sp, #0x24]
00125710  bl         #0x127db4
00125714  mov        r8, r0
00125716  mov        r1, r8
00125718  ldr        r2, [sp, #0x1c]
0012571a  ldr        r0, [sp, #0x24]
0012571c  bl         #0x127a30
00125720  ldr        r0, [r4, #8]
00125722  udiv       r1, r0, r6
00125726  mls        sl, r6, r1, r0
0012572a  str.w      r8, [r5, #0x14]
0012572e  str.w      sl, [r5, #0x18]
00125732  ldr        r0, [r5, #0x1c]
00125734  udiv       r1, r0, r6
00125738  mls        r0, r6, r1, r0
0012573c  ldr        r1, [r5, #0x1c]
0012573e  subs       r0, r1, r0
00125740  ldr        r1, [r4, #8]
00125742  add        r1, r6
00125744  add        r0, r1
00125746  str        r0, [r5, #0x1c]
00125748  b          #0x125760
0012574a  subs       r2, r7, #1
0012574c  ldr        r1, [r4, #4]
0012574e  ldr        r0, [sp, #0x24]
00125750  bl         #0x127db4
00125754  mov        r8, r0
00125756  mov        r1, r8
00125758  ldr        r2, [sp, #0x1c]
0012575a  ldr        r0, [sp, #0x24]
0012575c  bl         #0x127a30
00125760  ldr        r1, [r5, #8]
00125762  ldr        r0, [sp, #0x18]
00125764  add        r0, r1
00125766  str        r0, [r5, #8]
00125768  mov        r1, r5
0012576a  ldr        r0, [sp, #0x24]
0012576c  bl         #0x12a478
00125770  mov        fp, r0
00125772  cmp.w      fp, #0
00125776  bne        #0x12577c
00125778  movs       r0, #0
0012577a  b          #0x1256c6
0012577c  mov        r1, r4
0012577e  ldr        r0, [sp, #0x24]
00125780  bl         #0x1241bc
00125784  mov        fp, r0
00125786  cmp.w      fp, #0
0012578a  bne        #0x125790
0012578c  movs       r0, #0
0012578e  b          #0x1256c6
00125790  movs       r3, #0x2d
00125792  movs       r2, #0
00125794  mov        r1, r2
00125796  mov        r0, r2
00125798  bl         #0x128000
0012579c  str        r0, [sp, #0x10]
0012579e  ldrb       r0, [r4]
001257a0  cmp        r0, #2
001257a2  bne        #0x1257aa
001257a4  movs       r0, #0xff
001257a6  strb       r0, [r4]
001257a8  b          #0x1257b0
001257aa  mov        r0, r4
001257ac  bl         #0x12706c
001257b0  movs       r3, #0x2e
001257b2  movs       r2, #0
001257b4  mov        r1, r2
001257b6  ldr        r0, [sp, #0x10]
001257b8  bl         #0x128000
001257bc  movs       r0, #0
001257be  ldr        r1, [pc, #0x6c]
001257c0  str        r0, [r1]
001257c2  movs       r3, #1
001257c4  lsls       r2, r3, #9
001257c6  movs       r1, #0
001257c8  ldr        r0, [pc, #0x64]
001257ca  bl         #0x128016
001257ce  ldr        r0, [pc, #0x64]
001257d0  ldrb       r0, [r0]
001257d2  cmp        r0, #1
001257d4  bne        #0x1257e2
001257d6  ldrb       r0, [r5]
001257d8  cmp        r0, #2
001257da  bne        #0x1257e2
001257dc  ldr        r0, [sp, #0x24]
001257de  bl         #0x12802c
001257e2  movs       r3, #0x2d
001257e4  movs       r2, #0
001257e6  mov        r1, r2
001257e8  mov        r0, r2
001257ea  bl         #0x128000
001257ee  str        r0, [sp, #0x10]
001257f0  b          #0x125804
001257f2  mov        r3, r5
001257f4  mov.w      r2, #0x200
001257f8  ldr        r1, [pc, #0x34]
001257fa  ldr        r0, [sp, #0x24]
001257fc  bl         #0x1260a4
00125800  add.w      sl, sl, #0x200
00125804  udiv       r0, sl, r6
00125808  mls        r0, r6, r0, sl
0012580c  cmp        r0, #0
0012580e  bne        #0x1257f2
00125810  ldr        r1, [pc, #0x18]
00125812  str        r0, [r1]
00125814  movs       r3, #0x2e
00125816  movs       r2, #0
00125818  mov        r1, r2
0012581a  ldr        r0, [sp, #0x10]
0012581c  bl         #0x128000
00125820  add        r1, sp, #4
00125822  ldr        r0, [sp, #0x14]
00125824  bl         #0x1279f4
00125828  movs       r0, #1
0012582a  b          #0x1256c6
0012582c  stm        r0!, {r2, r3, r5}
0012582e  movs       r2, r2
00125830  add        r4, sp, #0xc0
00125832  movs       r2, r2
00125834  stm        r0!, {r4, r5}
00125836  movs       r2, r2
00125838  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012583c  mov        r6, r0
0012583e  mov        r7, r1
00125840  mov        r8, r2
00125842  mov        r4, r3
00125844  ldr        r5, [r6, #8]
00125846  mov        sb, r7
00125848  cbnz       r4, #0x12586a
0012584a  cmp.w      sb, #0
0012584e  bne        #0x12585a
00125850  movs       r0, #0x19
00125852  strb       r0, [r5, #1]
00125854  movs       r0, #0
00125856  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012585a  mov        r2, r8
0012585c  mov        r1, r7
0012585e  mov        r0, r6
00125860  bl         #0x1240c4
00125864  cbnz       r0, #0x12589a
00125866  movs       r0, #0
00125868  b          #0x125856
0012586a  cmp        r4, #1
0012586c  bne        #0x125892
0012586e  cmp.w      sb, #0
00125872  beq        #0x12587a
00125874  cmp.w      r8, #0
00125878  bne        #0x125882
0012587a  movs       r0, #0x19
0012587c  strb       r0, [r5, #1]
0012587e  movs       r0, #0
00125880  b          #0x125856
00125882  mov        r2, r8
00125884  mov        r1, r7
00125886  mov        r0, r6
00125888  bl         #0x123874
0012588c  cbnz       r0, #0x12589a
0012588e  movs       r0, #0
00125890  b          #0x125856
00125892  movs       r0, #0x19
00125894  strb       r0, [r5, #1]
00125896  movs       r0, #0
00125898  b          #0x125856
0012589a  movs       r0, #1
0012589c  b          #0x125856
0012589e  movs       r0, r0
001258a0  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001258a4  sub        sp, #0x2c
001258a6  mov        sl, r0
001258a8  mov        sb, r1
001258aa  mov        r7, r2
001258ac  ldr.w      r8, [sl, #8]
001258b0  movs       r0, #0
001258b2  strb.w     r0, [r8, #1]
001258b6  cmp.w      sb, #0
001258ba  bne        #0x1258cc
001258bc  ldrb.w     r0, [r8, #0x85]
001258c0  cmp        r0, #0x69
001258c2  bne        #0x1258cc
001258c4  movs       r0, #0
001258c6  add        sp, #0x2c
001258c8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001258cc  mov        r0, r7
001258ce  bl         #0x128d74
001258d2  mov        r4, r0
001258d4  cbnz       r4, #0x1258da
001258d6  movs       r0, #0
001258d8  b          #0x1258c6
001258da  cmp.w      sb, #0
001258de  beq        #0x1258f0
001258e0  movs       r3, #0x20
001258e2  add        r2, sp, #4
001258e4  mov        r1, sb
001258e6  mov        r0, sl
001258e8  bl         #0x1272fc
001258ec  mov        r5, r0
001258ee  b          #0x125906
001258f0  movs       r3, #0x2d
001258f2  movs       r2, #0
001258f4  mov        r1, r2
001258f6  mov        r0, r2
001258f8  bl         #0x128000
001258fc  str        r0, [sp, #0x28]
001258fe  mov        r0, sl
00125900  bl         #0x127de0
00125904  mov        r5, r0
00125906  cbnz       r5, #0x12591e
00125908  cmp.w      sb, #0
0012590c  bne        #0x12591a
0012590e  movs       r3, #0x2e
00125910  movs       r2, #0
00125912  mov        r1, r2
00125914  ldr        r0, [sp, #0x28]
00125916  bl         #0x128000
0012591a  movs       r0, #0
0012591c  b          #0x1258c6
0012591e  cmp.w      sb, #0
00125922  bne        #0x12593c
00125924  movs       r3, #0
00125926  movs       r2, #0x20
00125928  mov        r1, r5
0012592a  add        r0, sp, #4
0012592c  bl         #0x128016
00125930  movs       r3, #0x2e
00125932  movs       r2, #0
00125934  mov        r1, r2
00125936  ldr        r0, [sp, #0x28]
00125938  bl         #0x128000
0012593c  ldrb.w     r1, [sl, #1]
00125940  add        r0, sp, #4
00125942  bl         #0x129a22
00125946  mov        fp, r0
00125948  and        r0, fp, #0x10
0012594c  cmp        r0, #0x10
0012594e  beq        #0x125958
00125950  and        r0, fp, #8
00125954  cmp        r0, #8
00125956  bne        #0x12595c
00125958  movs       r0, #0
0012595a  b          #0x1258c6
0012595c  ldrb.w     r0, [sp, #4]
00125960  cmp        r0, #0xe5
00125962  bne        #0x125968
00125964  movs       r0, #0
00125966  b          #0x1258c6
00125968  ldrb.w     r0, [sl, #1]
0012596c  cmp        r0, #2
0012596e  bne        #0x1259ca
00125970  movs       r3, #0x2d
00125972  movs       r2, #0
00125974  mov        r1, r2
00125976  mov        r0, r2
00125978  bl         #0x128000
0012597c  str        r0, [sp, #0x28]
0012597e  movs       r1, #0x6e
00125980  mov        r0, sl
00125982  bl         #0x127e08
00125986  mov        r5, r0
00125988  cbnz       r5, #0x12599a
0012598a  movs       r3, #0x2e
0012598c  movs       r2, #0
0012598e  mov        r1, r2
00125990  ldr        r0, [sp, #0x28]
00125992  bl         #0x128000
00125996  movs       r0, #0
00125998  b          #0x1258c6
0012599a  movs       r3, #0
0012599c  movs       r2, #0x20
0012599e  mov        r1, r5
001259a0  add        r0, sp, #4
001259a2  bl         #0x128016
001259a6  movs       r3, #0x2e
001259a8  movs       r2, #0
001259aa  mov        r1, r2
001259ac  ldr        r0, [sp, #0x28]
001259ae  bl         #0x128000
001259b2  ldr        r0, [sp, #0x18]
001259b4  str        r0, [r4, #4]
001259b6  ldr        r0, [sp, #0x20]
001259b8  cbz        r0, #0x1259c4
001259ba  movs       r0, #6
001259bc  strb.w     r0, [r8, #1]
001259c0  movs       r0, #0
001259c2  b          #0x1258c6
001259c4  ldr        r0, [sp, #0x1c]
001259c6  str        r0, [r4, #8]
001259c8  b          #0x1259d8
001259ca  ldrh       r0, [r5, #0x1a]
001259cc  ldrh       r1, [r5, #0x14]
001259ce  add.w      r0, r0, r1, lsl #16
001259d2  str        r0, [r4, #4]
001259d4  ldr        r0, [r5, #0x1c]
001259d6  str        r0, [r4, #8]
001259d8  ldr.w      r0, [r8, #0x7c]
001259dc  str        r0, [r4, #0xc]
001259de  ldr.w      r0, [r8, #0x80]
001259e2  str        r0, [r4, #0x10]
001259e4  ldr        r0, [r4, #4]
001259e6  str        r0, [r4, #0x14]
001259e8  movs       r0, #0
001259ea  str        r0, [r4, #0x18]
001259ec  str        r0, [r4, #0x1c]
001259ee  strb       r7, [r4]
001259f0  cmp        r7, #1
001259f2  beq        #0x1259f8
001259f4  cmp        r7, #3
001259f6  bne        #0x125a1e
001259f8  ldr        r6, [r4, #0x24]
001259fa  strb       r7, [r6, #0xc]
001259fc  movs       r0, #0
001259fe  strb       r0, [r6, #0xd]
00125a00  movs       r3, #1
00125a02  lsls       r2, r3, #9
00125a04  movs       r1, #0
00125a06  ldr        r0, [r6]
00125a08  bl         #0x128016
00125a0c  ldr        r0, [r4, #0x14]
00125a0e  ldrb       r2, [r6, #0xd]
00125a10  ldr        r1, [r6]
00125a12  str.w      r0, [r1, r2, lsl #2]
00125a16  movs       r0, #1
00125a18  strb       r0, [r6, #0xd]
00125a1a  str        r0, [r6, #4]
00125a1c  str        r0, [r6, #8]
00125a1e  cmp        r7, #2
00125a20  beq        #0x125a26
00125a22  cmp        r7, #4
00125a24  bne        #0x125a46
00125a26  ldrh.w     r0, [r8, #0x10]
00125a2a  lsls       r0, r0, #9
00125a2c  str        r0, [sp, #0x24]
00125a2e  ldr        r1, [r4, #8]
00125a30  ldr        r0, [sp, #0x24]
00125a32  add        r1, r0
00125a34  subs       r1, r1, #1
00125a36  udiv       r0, r1, r0
00125a3a  ldr        r1, [pc, #0x10]
00125a3c  str        r0, [r1]
00125a3e  movs       r0, #0
00125a40  str        r0, [r1, #4]
00125a42  mov        r0, r1
00125a44  str        r0, [r4, #0x24]
00125a46  mov        r0, r4
00125a48  b          #0x1258c6
00125a4a  movs       r0, r0
00125a4c  stm        r0!, {r5}
00125a4e  movs       r2, r2
00125a50  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00125a54  mov        sl, r0
00125a56  mov        sb, r1
00125a58  mov        r4, r3
00125a5a  ldr.w      r8, [sl, #8]
00125a5e  movs       r0, #0
00125a60  strb.w     r0, [r8, #1]
00125a64  movs       r5, #0
00125a66  ldr        r0, [r4, #0x1c]
00125a68  ldr        r1, [r4, #8]
00125a6a  adds       r3, r0, r2
00125a6c  cmp        r3, r1
00125a6e  bls        #0x125a72
00125a70  subs       r2, r1, r0
00125a72  mov        r7, r2
00125a74  ldrh       r0, [r4, #0x18]
00125a76  ubfx       r6, r0, #0, #9
00125a7a  cbz        r6, #0x125ade
00125a7c  adds       r0, r6, r2
00125a7e  cmp.w      r0, #0x200
00125a82  bls        #0x125a8c
00125a84  rsb.w      r5, r6, #0x200
00125a88  subs       r7, r2, r5
00125a8a  b          #0x125a90
00125a8c  mov        r5, r2
00125a8e  movs       r7, #0
00125a90  movs       r2, #0
00125a92  movs       r3, #0x2d
00125a94  mov        r1, r2
00125a96  mov        r0, r2
00125a98  bl         #0x128000
00125a9c  mov        fp, r0
00125a9e  movs       r3, #1
00125aa0  mov        r2, r4
00125aa2  ldr        r1, [pc, #0x134]
00125aa4  mov        r0, sl
00125aa6  bl         #0x126e80
00125aaa  cbz        r0, #0x125ae0
00125aac  ldr        r0, [pc, #0x128]
00125aae  movs       r3, #0
00125ab0  adds       r1, r0, r6
00125ab2  mov        r2, r5
00125ab4  mov        r0, sb
00125ab6  bl         #0x128016
00125aba  movs       r2, #0
00125abc  movs       r3, #0x2e
00125abe  mov        r1, r2
00125ac0  mov        r0, fp
00125ac2  bl         #0x128000
00125ac6  ldr        r0, [r4, #0x1c]
00125ac8  add        r0, r5
00125aca  str        r0, [r4, #0x1c]
00125acc  ldrh.w     r1, [r8, #0x10]
00125ad0  lsls       r1, r1, #9
00125ad2  udiv       r2, r0, r1
00125ad6  mls        r0, r1, r2, r0
00125ada  str        r0, [r4, #0x18]
00125adc  cbz        r0, #0x125af2
00125ade  b          #0x125afc
00125ae0  movs       r2, #0
00125ae2  movs       r3, #0x2e
00125ae4  mov        r1, r2
00125ae6  mov        r0, fp
00125ae8  bl         #0x128000
00125aec  movs       r0, #0
00125aee  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00125af2  mov        r1, r4
00125af4  mov        r0, sl
00125af6  bl         #0x126d58
00125afa  str        r0, [r4, #0x14]
00125afc  cbz        r7, #0x125b30
00125afe  ubfx       r6, r7, #9, #8
00125b02  cbz        r6, #0x125b42
00125b04  add.w      r1, sb, r5
00125b08  mov        r3, r6
00125b0a  mov        r2, r4
00125b0c  mov        r0, sl
00125b0e  bl         #0x126e80
00125b12  cbz        r0, #0x125b34
00125b14  ldr        r0, [r4, #0x1c]
00125b16  add.w      r0, r0, r6, lsl #9
00125b1a  str        r0, [r4, #0x1c]
00125b1c  ldrh.w     r1, [r8, #0x10]
00125b20  lsls       r1, r1, #9
00125b22  udiv       r2, r0, r1
00125b26  mls        r0, r1, r2, r0
00125b2a  str        r0, [r4, #0x18]
00125b2c  cbz        r0, #0x125b38
00125b2e  b          #0x125b42
00125b30  mov        r0, r5
00125b32  b          #0x125aee
00125b34  movs       r0, #0
00125b36  b          #0x125aee
00125b38  mov        r1, r4
00125b3a  mov        r0, sl
00125b3c  bl         #0x126d58
00125b40  str        r0, [r4, #0x14]
00125b42  ubfx       r7, r7, #0, #9
00125b46  cbz        r7, #0x125bac
00125b48  movs       r2, #0
00125b4a  movs       r3, #0x2d
00125b4c  mov        r1, r2
00125b4e  mov        r0, r2
00125b50  bl         #0x128000
00125b54  mov        fp, r0
00125b56  movs       r3, #1
00125b58  mov        r2, r4
00125b5a  ldr        r1, [pc, #0x7c]
00125b5c  mov        r0, sl
00125b5e  bl         #0x126e80
00125b62  cbz        r0, #0x125bb4
00125b64  add.w      r0, sb, r5
00125b68  add.w      r0, r0, r6, lsl #9
00125b6c  movs       r3, #0
00125b6e  mov        r2, r7
00125b70  ldr        r1, [pc, #0x64]
00125b72  bl         #0x128016
00125b76  movs       r2, #0
00125b78  movs       r3, #0x2e
00125b7a  mov        r1, r2
00125b7c  mov        r0, fp
00125b7e  bl         #0x128000
00125b82  ldr        r0, [r4, #0x1c]
00125b84  add        r0, r7
00125b86  str        r0, [r4, #0x1c]
00125b88  ldrh.w     r1, [r8, #0x10]
00125b8c  lsls       r1, r1, #9
00125b8e  udiv       r2, r0, r1
00125b92  mls        r1, r1, r2, r0
00125b96  str        r1, [r4, #0x18]
00125b98  ldrh.w     r1, [r8, #0x10]
00125b9c  lsls       r1, r1, #9
00125b9e  udiv       r2, r0, r1
00125ba2  mls        r0, r1, r2, r0
00125ba6  str        r0, [r4, #0x18]
00125ba8  cbz        r0, #0x125bc4
00125baa  b          #0x125bce
00125bac  b          #0x125bae
00125bae  add.w      r0, r5, r6, lsl #9
00125bb2  b          #0x125aee
00125bb4  movs       r2, #0
00125bb6  movs       r3, #0x2e
00125bb8  mov        r1, r2
00125bba  mov        r0, fp
00125bbc  bl         #0x128000
00125bc0  movs       r0, #0
00125bc2  b          #0x125aee
00125bc4  mov        r1, r4
00125bc6  mov        r0, sl
00125bc8  bl         #0x126d58
00125bcc  str        r0, [r4, #0x14]
00125bce  add.w      r0, r5, r6, lsl #9
00125bd2  add        r0, r7
00125bd4  b          #0x125aee
00125bd6  movs       r0, r0
00125bd8  cbnz       r0, #0x125c10
00125bda  movs       r2, r2
00125bdc  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00125be0  sub        sp, #0x9c
00125be2  mov        r5, r1
00125be4  mov        sb, r2
00125be6  ldr        r0, [sp, #0x9c]
00125be8  ldr.w      fp, [r0, #8]
00125bec  movs       r0, #0
00125bee  strb.w     r0, [fp, #1]
00125bf2  add        r1, sp, #0x68
00125bf4  mov        r0, fp
00125bf6  bl         #0x127a12
00125bfa  mov.w      r8, #0
00125bfe  movs       r6, #1
00125c00  ldrh       r0, [r5]
00125c02  movw       r1, #0xfeff
00125c06  cmp        r0, r1
00125c08  bne        #0x125cac
00125c0a  movs       r4, #0
00125c0c  b          #0x125c24
00125c0e  adds       r0, r5, #2
00125c10  ldrh.w     r0, [r0, r4, lsl #1]
00125c14  cbnz       r0, #0x125c18
00125c16  b          #0x125c28
00125c18  add.w      r0, r8, #1
00125c1c  uxth.w     r8, r0
00125c20  adds       r0, r4, #1
00125c22  uxtb       r4, r0
00125c24  cmp        r4, #0xff
00125c26  blt        #0x125c0e
00125c28  nop        
00125c2a  mov        r1, r8
00125c2c  adds       r0, r5, #2
00125c2e  bl         #0x12693c
00125c32  str        r0, [sp, #0x78]
00125c34  ldr        r0, [sp, #0x78]
00125c36  cmp        r0, #0
00125c38  bge        #0x125c42
00125c3a  movs       r0, #0
00125c3c  add        sp, #0xac
00125c3e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00125c42  movs       r0, #1
00125c44  add        r1, sp, #0x88
00125c46  add        r3, sp, #0x7c
00125c48  mov        r2, r8
00125c4a  strd       r1, r0, [sp]
00125c4e  adds       r1, r5, #2
00125c50  ldr        r0, [sp, #0x9c]
00125c52  bl         #0x124484
00125c56  str        r0, [sp, #0x78]
00125c58  ldr        r0, [sp, #0x78]
00125c5a  cmp        r0, #0
00125c5c  bge        #0x125c62
00125c5e  movs       r0, #0
00125c60  b          #0x125c3c
00125c62  movs       r0, #0
00125c64  str        r0, [sp, #0x90]
00125c66  movs       r4, #0
00125c68  b          #0x125c80
00125c6a  ldr        r0, [sp, #0x90]
00125c6c  lsls       r1, r0, #7
00125c6e  orr.w      r0, r1, r0, lsr #1
00125c72  add        r1, sp, #0x7c
00125c74  ldrb       r1, [r1, r4]
00125c76  add        r0, r1
00125c78  uxtb       r0, r0
00125c7a  str        r0, [sp, #0x90]
00125c7c  adds       r0, r4, #1
00125c7e  uxtb       r4, r0
00125c80  cmp        r4, #0xb
00125c82  blt        #0x125c6a
00125c84  movs       r0, #0xd
00125c86  sdiv       r1, r8, r0
00125c8a  mls        r0, r0, r1, r8
00125c8e  cbz        r0, #0x125c9e
00125c90  movs       r0, #0xd
00125c92  sdiv       r0, r8, r0
00125c96  adds       r0, r0, #1
00125c98  add        r0, r6
00125c9a  uxtb       r6, r0
00125c9c  b          #0x125cac
00125c9e  and        r0, r8, #0xff
00125ca2  movs       r1, #0xd
00125ca4  sdiv       r0, r0, r1
00125ca8  add        r0, r6
00125caa  uxtb       r6, r0
00125cac  ldr        r0, [pc, #0x2ec]
00125cae  ldrb       r0, [r0]
00125cb0  cmp        r0, #1
00125cb2  bne        #0x125cba
00125cb4  ldr        r0, [sp, #0x9c]
00125cb6  bl         #0x12802c
00125cba  add        r1, sp, #0x68
00125cbc  mov        r0, fp
00125cbe  bl         #0x1279f4
00125cc2  ldr        r0, [sp, #0xa8]
00125cc4  cbnz       r0, #0x125ce6
00125cc6  mov        sl, sb
00125cc8  subs.w     sb, sl, #0
00125ccc  bne        #0x125cd8
00125cce  movs       r0, #0x19
00125cd0  strb.w     r0, [fp, #1]
00125cd4  movs       r0, #0
00125cd6  b          #0x125c3c
00125cd8  add        r2, sp, #0x30
00125cda  ldr.w      r1, [sl, #4]
00125cde  ldr        r0, [sp, #0x9c]
00125ce0  bl         #0x128894
00125ce4  mov        r7, r0
00125ce6  ldr        r0, [sp, #0xa8]
00125ce8  cmp        r0, #1
00125cea  bne        #0x125d08
00125cec  str.w      sb, [sp, #0x74]
00125cf0  ldr.w      sb, [sp, #0x74]
00125cf4  cmp.w      sb, #0
00125cf8  beq        #0x125d08
00125cfa  movs       r3, #0x20
00125cfc  add        r2, sp, #0x30
00125cfe  ldr        r1, [sp, #0x74]
00125d00  ldr        r0, [sp, #0x9c]
00125d02  bl         #0x1272fc
00125d06  mov        r7, r0
00125d08  movs       r3, #0x2d
00125d0a  movs       r2, #0
00125d0c  mov        r1, r2
00125d0e  mov        r0, r2
00125d10  bl         #0x128000
00125d14  str        r0, [sp, #0x98]
00125d16  add        r1, sp, #0x5c
00125d18  mov        r0, fp
00125d1a  bl         #0x127a12
00125d1e  mov        r1, r6
00125d20  ldr        r0, [sp, #0x9c]
00125d22  bl         #0x127f18
00125d26  mov        r7, r0
00125d28  cbnz       r7, #0x125d3a
00125d2a  movs       r3, #0x2e
00125d2c  movs       r2, #0
00125d2e  mov        r1, r2
00125d30  ldr        r0, [sp, #0x98]
00125d32  bl         #0x128000
00125d36  movs       r0, #0
00125d38  b          #0x125c3c
00125d3a  movs       r3, #0x2e
00125d3c  movs       r2, #0
00125d3e  mov        r1, r2
00125d40  ldr        r0, [sp, #0x98]
00125d42  bl         #0x128000
00125d46  add        r1, sp, #0x50
00125d48  mov        r0, fp
00125d4a  bl         #0x127a12
00125d4e  add        r1, sp, #0x5c
00125d50  mov        r0, fp
00125d52  bl         #0x1279f4
00125d56  movs       r3, #0x2d
00125d58  movs       r2, #0
00125d5a  mov        r1, r2
00125d5c  mov        r0, r2
00125d5e  bl         #0x128000
00125d62  str        r0, [sp, #0x98]
00125d64  ldr        r0, [sp, #0x9c]
00125d66  bl         #0x127de0
00125d6a  mov        r7, r0
00125d6c  cbnz       r7, #0x125d7e
00125d6e  movs       r3, #0x2e
00125d70  movs       r2, #0
00125d72  mov        r1, r2
00125d74  ldr        r0, [sp, #0x98]
00125d76  bl         #0x128000
00125d7a  movs       r0, #0
00125d7c  b          #0x125c3c
00125d7e  movs       r3, #0
00125d80  movs       r2, #0x20
00125d82  mov        r1, r7
00125d84  add        r0, sp, #0x30
00125d86  bl         #0x128016
00125d8a  movs       r0, #0xe5
00125d8c  strb       r0, [r7]
00125d8e  movs       r1, #1
00125d90  ldr        r0, [sp, #0x9c]
00125d92  bl         #0x12723c
00125d96  b          #0x125db8
00125d98  movs       r1, #0x70
00125d9a  ldr        r0, [sp, #0x9c]
00125d9c  bl         #0x127e08
00125da0  mov        r7, r0
00125da2  cbz        r7, #0x125daa
00125da4  ldrb       r0, [r7, #0xb]
00125da6  cmp        r0, #0xf
00125da8  beq        #0x125dac
00125daa  b          #0x125dba
00125dac  movs       r0, #0xe5
00125dae  strb       r0, [r7]
00125db0  movs       r1, #1
00125db2  ldr        r0, [sp, #0x9c]
00125db4  bl         #0x12723c
00125db8  b          #0x125d98
00125dba  nop        
00125dbc  add        r1, sp, #0x50
00125dbe  mov        r0, fp
00125dc0  bl         #0x1279f4
00125dc4  ldrh       r0, [r5]
00125dc6  movw       r1, #0xfeff
00125dca  cmp        r0, r1
00125dcc  bne        #0x125eb2
00125dce  movs       r3, #1
00125dd0  movs       r2, #0x20
00125dd2  movs       r1, #0xff
00125dd4  add        r0, sp, #0x10
00125dd6  bl         #0x128016
00125dda  movs       r0, #0x40
00125ddc  str        r0, [sp, #0x8c]
00125dde  movs       r0, #0xf
00125de0  strb.w     r0, [sp, #0x1b]
00125de4  movs       r0, #0
00125de6  strb.w     r0, [sp, #0x1c]
00125dea  ldr        r0, [sp, #0x90]
00125dec  strb.w     r0, [sp, #0x1d]
00125df0  movs       r0, #0
00125df2  strh.w     r0, [sp, #0x2a]
00125df6  b          #0x125eae
00125df8  subs       r0, r6, #1
00125dfa  ldr        r1, [sp, #0x8c]
00125dfc  orrs       r0, r1
00125dfe  uxtb       r0, r0
00125e00  strb.w     r0, [sp, #0x10]
00125e04  movs       r0, #0
00125e06  str        r0, [sp, #0x94]
00125e08  movs       r4, #1
00125e0a  b          #0x125e7e
00125e0c  ldr        r0, [pc, #0x190]
00125e0e  lsls       r0, r4
00125e10  and        r0, r0, #0x80000000
00125e14  cbz        r0, #0x125e7a
00125e16  adds       r0, r4, #1
00125e18  ldr        r1, [pc, #0x184]
00125e1a  lsls       r1, r0
00125e1c  and        r0, r1, #0x80000000
00125e20  cbz        r0, #0x125e7a
00125e22  adds       r0, r5, #2
00125e24  ldr        r1, [sp, #0x94]
00125e26  add        r1, r0
00125e28  subs       r0, r6, #2
00125e2a  add.w      r2, r0, r0, lsl #2
00125e2e  add.w      r0, r2, r0, lsl #3
00125e32  ldrb.w     r0, [r1, r0, lsl #1]
00125e36  add        r1, sp, #0x10
00125e38  strb       r0, [r1, r4]
00125e3a  adds       r0, r5, #2
00125e3c  ldr        r1, [sp, #0x94]
00125e3e  add        r0, r1
00125e40  adds       r0, r0, #1
00125e42  subs       r1, r6, #2
00125e44  add.w      r2, r1, r1, lsl #2
00125e48  add.w      r1, r2, r1, lsl #3
00125e4c  ldrb.w     r0, [r0, r1, lsl #1]
00125e50  add        r1, sp, #0x10
00125e52  add        r1, r4
00125e54  strb       r0, [r1, #1]
00125e56  adds       r0, r5, #2
00125e58  ldr        r1, [sp, #0x94]
00125e5a  add        r1, r0
00125e5c  subs       r0, r6, #2
00125e5e  add.w      r2, r0, r0, lsl #2
00125e62  add.w      r0, r2, r0, lsl #3
00125e66  ldrh.w     r0, [r1, r0, lsl #1]
00125e6a  cbnz       r0, #0x125e6e
00125e6c  b          #0x125e82
00125e6e  adds       r0, r4, #1
00125e70  uxtb       r4, r0
00125e72  ldr        r0, [sp, #0x94]
00125e74  adds       r0, r0, #2
00125e76  uxtb       r0, r0
00125e78  str        r0, [sp, #0x94]
00125e7a  adds       r0, r4, #1
00125e7c  uxtb       r4, r0
00125e7e  cmp        r4, #0x20
00125e80  blt        #0x125e0c
00125e82  nop        
00125e84  movs       r0, #0
00125e86  str        r0, [sp, #0x8c]
00125e88  add        r1, sp, #0x10
00125e8a  ldr        r0, [sp, #0x9c]
00125e8c  bl         #0x127eec
00125e90  movs       r1, #0x6e
00125e92  ldr        r0, [sp, #0x9c]
00125e94  bl         #0x127e08
00125e98  cbnz       r0, #0x125eaa
00125e9a  movs       r3, #0x2e
00125e9c  movs       r2, #0
00125e9e  mov        r1, r2
00125ea0  ldr        r0, [sp, #0x98]
00125ea2  bl         #0x128000
00125ea6  movs       r0, #0
00125ea8  b          #0x125c3c
00125eaa  subs       r0, r6, #1
00125eac  uxtb       r6, r0
00125eae  cmp        r6, #1
00125eb0  bgt        #0x125df8
00125eb2  movs       r3, #1
00125eb4  movs       r2, #0x20
00125eb6  movs       r1, #0
00125eb8  add        r0, sp, #0x10
00125eba  bl         #0x128016
00125ebe  ldrh       r0, [r5]
00125ec0  movw       r1, #0xfeff
00125ec4  cmp        r0, r1
00125ec6  beq        #0x125ed6
00125ec8  movs       r3, #0
00125eca  movs       r2, #0xb
00125ecc  mov        r1, r5
00125ece  add        r0, sp, #0x10
00125ed0  bl         #0x128016
00125ed4  b          #0x125ee2
00125ed6  movs       r3, #0
00125ed8  movs       r2, #0xb
00125eda  add        r1, sp, #0x7c
00125edc  add        r0, sp, #0x10
00125ede  bl         #0x128016
00125ee2  ldrb.w     r0, [sp, #0x3b]
00125ee6  strb.w     r0, [sp, #0x1b]
00125eea  ldr        r0, [sp, #0x4c]
00125eec  str        r0, [sp, #0x2c]
00125eee  ldrh.w     r0, [sp, #0x44]
00125ef2  strh.w     r0, [sp, #0x24]
00125ef6  ldrh.w     r0, [sp, #0x4a]
00125efa  strh.w     r0, [sp, #0x2a]
00125efe  ldrh.w     r0, [sp, #0x3e]
00125f02  strh.w     r0, [sp, #0x1e]
00125f06  ldrh.w     r0, [sp, #0x40]
00125f0a  strh.w     r0, [sp, #0x20]
00125f0e  movs       r3, #0x26
00125f10  movs       r2, #0
00125f12  mov        r1, r2
00125f14  add        r0, sp, #0xc
00125f16  bl         #0x128000
00125f1a  movs       r3, #0x24
00125f1c  movs       r2, #0
00125f1e  mov        r1, r2
00125f20  add        r0, sp, #8
00125f22  bl         #0x128000
00125f26  ldrh.w     r0, [sp, #0xc]
00125f2a  subw       r0, r0, #0x7bc
00125f2e  lsls       r0, r0, #9
00125f30  ldrb.w     r1, [sp, #0xe]
00125f34  orr.w      r0, r0, r1, lsl #5
00125f38  ldrb.w     r1, [sp, #0xf]
00125f3c  and        r1, r1, #0x1f
00125f40  orrs       r0, r1
00125f42  uxth       r0, r0
00125f44  strh.w     r0, [sp, #0x28]
00125f48  ldrb.w     r1, [sp, #8]
00125f4c  lsls       r1, r1, #0xb
00125f4e  ldrb.w     r2, [sp, #9]
00125f52  orr.w      r1, r1, r2, lsl #5
00125f56  ldrb.w     r0, [sp, #0xa]
00125f5a  add.w      r2, r0, r0, lsr #31
00125f5e  orr.w      r1, r1, r2, asr #1
00125f62  uxth       r1, r1
00125f64  strh.w     r1, [sp, #0x26]
00125f68  add        r1, sp, #0x10
00125f6a  ldr        r0, [sp, #0x9c]
00125f6c  bl         #0x127eec
00125f70  movs       r3, #0x2e
00125f72  movs       r2, #0
00125f74  mov        r1, r2
00125f76  ldr        r0, [sp, #0x98]
00125f78  bl         #0x128000
00125f7c  ldr        r0, [sp, #0xa8]
00125f7e  cbnz       r0, #0x125f90
00125f80  ldr.w      r0, [fp, #0x80]
00125f84  str.w      r0, [sl, #0x10]
00125f88  ldr.w      r0, [fp, #0x7c]
00125f8c  str.w      r0, [sl, #0xc]
00125f90  add        r1, sp, #0x68
00125f92  mov        r0, fp
00125f94  bl         #0x1279f4
00125f98  movs       r0, #1
00125f9a  b          #0x125c3c
00125f9c  stm        r0!, {r4, r5}
00125f9e  movs       r2, r2
00125fa0  .data      ; cfff
00125fa2  ldrb       r3, [r4, #0x1f]
00125fa4  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00125fa8  mov        r8, r0
00125faa  mov        r4, r3
00125fac  ldr.w      r5, [r8, #8]
00125fb0  movs       r0, #0
00125fb2  strb       r0, [r5, #1]
00125fb4  movs       r0, #0x19
00125fb6  cmp        r2, #0
00125fb8  beq        #0x125fca
00125fba  cmp        r2, #1
00125fbc  beq        #0x125fd8
00125fbe  cmp        r2, #2
00125fc0  beq        #0x125ff0
00125fc2  strb       r0, [r5, #1]
00125fc4  movs       r0, #0
00125fc6  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00125fca  cmp        r1, #0
00125fcc  bge        #0x125fd4
00125fce  strb       r0, [r5, #1]
00125fd0  movs       r0, #0
00125fd2  b          #0x125fc6
00125fd4  mov        r6, r1
00125fd6  b          #0x125ffe
00125fd8  cmp        r1, #0
00125fda  bgt        #0x125fea
00125fdc  ldr        r2, [r4, #0x1c]
00125fde  rsbs       r3, r1, #0
00125fe0  cmp        r2, r3
00125fe2  bhs        #0x125fea
00125fe4  strb       r0, [r5, #1]
00125fe6  movs       r0, #0
00125fe8  b          #0x125fc6
00125fea  ldr        r0, [r4, #0x1c]
00125fec  adds       r6, r0, r1
00125fee  b          #0x125ffe
00125ff0  cmp        r1, #0
00125ff2  ble        #0x125ffa
00125ff4  strb       r0, [r5, #1]
00125ff6  movs       r0, #0
00125ff8  b          #0x125fc6
00125ffa  ldr        r0, [r4, #8]
00125ffc  adds       r6, r0, r1
00125ffe  ldr        r0, [r4, #8]
00126000  cmp        r0, r6
00126002  bhs        #0x12600c
00126004  movs       r0, #6
00126006  strb       r0, [r5, #1]
00126008  movs       r0, #0
0012600a  b          #0x125fc6
0012600c  ldrh       r0, [r5, #0x10]
0012600e  lsls       r0, r0, #9
00126010  udiv       r7, r6, r0
00126014  ldr        r0, [r4, #4]
00126016  str        r0, [r4, #0x14]
00126018  ldr        r0, [r4, #0x24]
0012601a  cbz        r0, #0x126062
0012601c  ldrb       r1, [r4]
0012601e  mov.w      sl, #1
00126022  and        r1, r1, #0x7f
00126026  cmp        r1, #1
00126028  bne        #0x126032
0012602a  str.w      sl, [r0, #8]
0012602e  strb.w     sl, [r0, #0xd]
00126032  ldrb       r0, [r4]
00126034  and        r0, r0, #0x7f
00126038  cmp        r0, #2
0012603a  bne        #0x126072
0012603c  ldr.w      sb, [r4, #0x24]
00126040  mov        r1, r4
00126042  mov        r0, r8
00126044  bl         #0x128df4
00126048  ldr.w      r0, [sb]
0012604c  cbz        r0, #0x126054
0012604e  str.w      sl, [sb, #4]
00126052  b          #0x126072
00126054  ldrh       r0, [r5, #0x10]
00126056  add.w      r1, r6, r0, lsl #9
0012605a  subs       r1, r1, #1
0012605c  lsls       r0, r0, #9
0012605e  udiv       r7, r1, r0
00126062  b          #0x126072
00126064  mov        r1, r4
00126066  mov        r0, r8
00126068  bl         #0x126d58
0012606c  cbz        r0, #0x12608a
0012606e  str        r0, [r4, #0x14]
00126070  subs       r7, r7, #1
00126072  cmp        r7, #0
00126074  bne        #0x126064
00126076  ldrh       r0, [r5, #0x10]
00126078  lsls       r0, r0, #9
0012607a  udiv       r1, r6, r0
0012607e  mls        r0, r0, r1, r6
00126082  str        r0, [r4, #0x18]
00126084  str        r6, [r4, #0x1c]
00126086  movs       r0, #1
00126088  b          #0x125fc6
0012608a  ldrb       r0, [r5, #1]
0012608c  cmp        r0, #0
0012608e  beq        #0x126076
00126090  movs       r0, #0
00126092  b          #0x125fc6
00126094  ldr        r0, [r0, #8]
00126096  movs       r3, #0
00126098  strb       r3, [r0, #1]
0012609a  ldr        r0, [r2, #0x1c]
0012609c  str        r0, [r1]
0012609e  movs       r0, #1
001260a0  bx         lr
001260a2  movs       r0, r0
001260a4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001260a8  sub        sp, #0x14
001260aa  mov        sl, r1
001260ac  mov        r6, r2
001260ae  mov        r4, r3
001260b0  movs       r7, #0
001260b2  ldr        r0, [sp, #0x14]
001260b4  ldr.w      sb, [r0, #8]
001260b8  movs       r0, #0
001260ba  strb.w     r0, [sb, #1]
001260be  cbnz       r6, #0x1260e4
001260c0  cmp.w      sl, #0
001260c4  bne        #0x1260dc
001260c6  ldr        r0, [pc, #0x250]
001260c8  ldrh       r0, [r0]
001260ca  cmp        r0, #5
001260cc  beq        #0x1260e4
001260ce  movs       r0, #1
001260d0  ldr        r1, [pc, #0x244]
001260d2  strh       r0, [r1]
001260d4  movs       r0, #0
001260d6  ldr        r1, [pc, #0x244]
001260d8  str        r0, [r1]
001260da  b          #0x1260e4
001260dc  movs       r0, #0
001260de  add        sp, #0x24
001260e0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001260e4  ldrb       r0, [r4]
001260e6  cmp        r0, #4
001260e8  bne        #0x126104
001260ea  str        r6, [r4, #8]
001260ec  cmp.w      sl, #0
001260f0  bne        #0x126100
001260f2  ldr        r0, [pc, #0x224]
001260f4  ldrh       r0, [r0]
001260f6  cmp        r0, #5
001260f8  beq        #0x126100
001260fa  movs       r0, #1
001260fc  ldr        r1, [pc, #0x218]
001260fe  strh       r0, [r1]
00126100  mov        r0, r6
00126102  b          #0x1260de
00126104  ldr        r0, [r4, #0x14]
00126106  cbz        r0, #0x126114
00126108  ldrh.w     r0, [sb, #0x10]
0012610c  ldr        r1, [r4, #0x18]
0012610e  cmp.w      r1, r0, lsl #9
00126112  bne        #0x126178
00126114  mov        r1, r4
00126116  ldr        r0, [sp, #0x14]
00126118  bl         #0x126d58
0012611c  mov        fp, r0
0012611e  cmp.w      fp, #0
00126122  bne        #0x126128
00126124  movs       r0, #0
00126126  b          #0x1260de
00126128  ldr        r0, [r4, #0x1c]
0012612a  cbnz       r0, #0x126130
0012612c  str.w      fp, [r4, #4]
00126130  str.w      fp, [r4, #0x14]
00126134  movs       r0, #0
00126136  str        r0, [r4, #0x18]
00126138  cmp.w      sl, #0
0012613c  bne        #0x126178
0012613e  cbnz       r6, #0x126178
00126140  sub.w      r0, fp, #2
00126144  ldrh.w     r2, [sb, #0x10]
00126148  ldr.w      r1, [sb, #0x1c]
0012614c  mla        r0, r0, r2, r1
00126150  ldr.w      r1, [sb, #4]
00126154  add        r0, r1
00126156  str        r0, [sp, #0x10]
00126158  ldr        r0, [sp, #0x14]
0012615a  ldrb       r0, [r0]
0012615c  cbnz       r0, #0x126174
0012615e  ldr        r0, [sp, #0x14]
00126160  movs       r3, #7
00126162  movs       r2, #0
00126164  mov        r1, r2
00126166  str        r0, [sp]
00126168  ldr.w      ip, [pc, #0x1b4]
0012616c  ldr        r0, [sp, #0x10]
0012616e  ldr.w      ip, [ip]
00126172  blx        ip
00126174  ldr        r0, [sp, #0x10]
00126176  b          #0x1260de
00126178  ldrh.w     r0, [sb, #0x10]
0012617c  lsls       r0, r0, #9
0012617e  ldr        r1, [pc, #0x1a4]
00126180  ldr        r1, [r1]
00126182  adds       r1, r1, #1
00126184  muls       r0, r1, r0
00126186  ldr        r1, [r4, #0x18]
00126188  subs       r0, r0, r1
0012618a  str        r0, [sp, #0x10]
0012618c  ldr        r1, [r4, #8]
0012618e  ldr        r0, [r4, #0x1c]
00126190  cmp        r0, r1
00126192  bne        #0x1261be
00126194  ldrh.w     r0, [sb, #0x10]
00126198  ldr        r1, [pc, #0x188]
0012619a  ldr        r1, [r1]
0012619c  adds       r1, r1, #1
0012619e  muls       r0, r1, r0
001261a0  str        r0, [sp, #0x10]
001261a2  ldr        r0, [sp, #0x10]
001261a4  cmp.w      r0, #0x800000
001261a8  bhs        #0x1261cc
001261aa  ldr        r1, [r4, #0x18]
001261ac  ldr        r0, [sp, #0x10]
001261ae  rsb        r0, r1, r0, lsl #9
001261b2  str        r0, [sp, #0x10]
001261b4  ldr        r0, [sp, #0x10]
001261b6  cmp        r6, r0
001261b8  bls        #0x1261cc
001261ba  movs       r0, #0
001261bc  b          #0x1260de
001261be  ldr        r0, [r4, #0x1c]
001261c0  add        r0, r6
001261c2  ldr        r1, [r4, #8]
001261c4  cmp        r0, r1
001261c6  bls        #0x1261cc
001261c8  movs       r0, #0
001261ca  b          #0x1260de
001261cc  movs       r5, #0
001261ce  str        r6, [sp, #0xc]
001261d0  ldr        r6, [sp, #0xc]
001261d2  mov        r7, r6
001261d4  ldrh       r0, [r4, #0x18]
001261d6  ubfx       r0, r0, #0, #9
001261da  str        r0, [sp, #8]
001261dc  ldr        r0, [sp, #8]
001261de  cbz        r0, #0x126244
001261e0  ldrd       r0, r1, [sp, #8]
001261e4  add        r0, r1
001261e6  cmp.w      r0, #0x200
001261ea  bls        #0x1261f8
001261ec  ldr        r0, [sp, #8]
001261ee  rsb.w      r5, r0, #0x200
001261f2  ldr        r0, [sp, #0xc]
001261f4  subs       r7, r0, r5
001261f6  b          #0x1261fc
001261f8  ldr        r5, [sp, #0xc]
001261fa  movs       r7, #0
001261fc  movs       r3, #1
001261fe  mov        r2, r4
00126200  ldr        r1, [pc, #0x124]
00126202  ldr        r0, [sp, #0x14]
00126204  bl         #0x126e80
00126208  ldr        r2, [pc, #0x11c]
0012620a  ldr        r1, [sp, #8]
0012620c  adds       r0, r2, r1
0012620e  movs       r3, #0
00126210  mov        r2, r5
00126212  mov        r1, sl
00126214  bl         #0x128016
00126218  movs       r3, #1
0012621a  mov        r2, r4
0012621c  ldr        r1, [pc, #0x108]
0012621e  ldr        r0, [sp, #0x14]
00126220  bl         #0x12a6e4
00126224  cbnz       r0, #0x12622a
00126226  movs       r0, #0
00126228  b          #0x1260de
0012622a  ldr        r0, [r4, #0x1c]
0012622c  add        r0, r5
0012622e  str        r0, [r4, #0x1c]
00126230  ldr        r0, [r4, #0x18]
00126232  add        r0, r5
00126234  str        r0, [r4, #0x18]
00126236  ldr        r1, [r4, #8]
00126238  ldr        r0, [r4, #0x1c]
0012623a  cmp        r0, r1
0012623c  blo        #0x126244
0012623e  ldr        r0, [r4, #8]
00126240  add        r0, r5
00126242  str        r0, [r4, #8]
00126244  cbnz       r7, #0x12624a
00126246  mov        r0, r5
00126248  b          #0x1260de
0012624a  lsr.w      r8, r7, #9
0012624e  cmp.w      r8, #0
00126252  beq        #0x126290
00126254  ldrh.w     r1, [sb, #0x10]
00126258  lsls       r1, r1, #9
0012625a  ldr        r0, [r4, #0x18]
0012625c  cmp        r0, r1
0012625e  bne        #0x126272
00126260  mov        r1, r4
00126262  ldr        r0, [sp, #0x14]
00126264  bl         #0x126d58
00126268  mov        fp, r0
0012626a  movs       r0, #0
0012626c  str        r0, [r4, #0x18]
0012626e  str.w      fp, [r4, #0x14]
00126272  cmp.w      sl, #0
00126276  bne        #0x12627c
00126278  movs       r0, #0
0012627a  b          #0x1260de
0012627c  add.w      r1, sl, r5
00126280  mov        r3, r8
00126282  mov        r2, r4
00126284  ldr        r0, [sp, #0x14]
00126286  bl         #0x12a6e4
0012628a  cbnz       r0, #0x126290
0012628c  movs       r0, #0
0012628e  b          #0x1260de
00126290  ubfx       r7, r7, #0, #9
00126294  cbnz       r7, #0x12629c
00126296  add.w      r0, r5, r8, lsl #9
0012629a  b          #0x1260de
0012629c  ldrh.w     r1, [sb, #0x10]
001262a0  lsls       r1, r1, #9
001262a2  ldr        r0, [r4, #0x18]
001262a4  cmp        r0, r1
001262a6  bne        #0x1262ba
001262a8  mov        r1, r4
001262aa  ldr        r0, [sp, #0x14]
001262ac  bl         #0x126d58
001262b0  mov        fp, r0
001262b2  movs       r0, #0
001262b4  str        r0, [r4, #0x18]
001262b6  str.w      fp, [r4, #0x14]
001262ba  movs       r3, #1
001262bc  mov        r2, r4
001262be  ldr        r1, [pc, #0x68]
001262c0  ldr        r0, [sp, #0x14]
001262c2  bl         #0x126e80
001262c6  cmp.w      sl, #0
001262ca  bne        #0x1262d0
001262cc  movs       r0, #0
001262ce  b          #0x1260de
001262d0  add.w      r0, sl, r5
001262d4  add.w      r1, r0, r8, lsl #9
001262d8  movs       r3, #0
001262da  mov        r2, r7
001262dc  ldr        r0, [pc, #0x48]
001262de  bl         #0x128016
001262e2  movs       r3, #1
001262e4  mov        r2, r4
001262e6  ldr        r1, [pc, #0x40]
001262e8  ldr        r0, [sp, #0x14]
001262ea  bl         #0x12a6e4
001262ee  cbnz       r0, #0x1262f4
001262f0  movs       r0, #0
001262f2  b          #0x1260de
001262f4  ldr        r0, [r4, #0x1c]
001262f6  add        r0, r7
001262f8  str        r0, [r4, #0x1c]
001262fa  ldr        r0, [r4, #0x18]
001262fc  add        r0, r7
001262fe  str        r0, [r4, #0x18]
00126300  ldr        r1, [r4, #8]
00126302  ldr        r0, [r4, #0x1c]
00126304  cmp        r0, r1
00126306  blo        #0x12630e
00126308  ldr        r0, [r4, #8]
0012630a  add        r0, r7
0012630c  str        r0, [r4, #8]
0012630e  add.w      r0, r5, r8, lsl #9
00126312  add        r0, r7
00126314  b          #0x1260de
00126316  movs       r0, r0
00126318  stm        r0!, {r1, r2, r3, r4, r5}
0012631a  movs       r2, r2
0012631c  stm        r0!, {r3}
0012631e  movs       r2, r2
00126320  stm        r0!, {r3, r4, r5}
00126322  movs       r2, r2
00126324  stm        r0!, {r2, r3}
00126326  movs       r2, r2
00126328  cbnz       r0, #0x126360
0012632a  movs       r2, r2
0012632c  ldr        r0, [r0, #8]
0012632e  ldrb       r0, [r0, #1]
00126330  bx         lr
00126332  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00126336  mov        r7, r0
00126338  mov        r5, r1
0012633a  mov        r6, r2
0012633c  ldr        r4, [r7, #8]
0012633e  mov.w      r8, #0
00126342  strb.w     r8, [r4, #1]
00126346  ldrb.w     r0, [r4, #0x85]
0012634a  cmp        r0, #0x69
0012634c  beq        #0x1263e8
0012634e  cmp        r6, #1
00126350  beq        #0x1263e8
00126352  cmp        r6, #2
00126354  beq        #0x1263e8
00126356  movs       r2, #0
00126358  movs       r3, #0x2d
0012635a  mov        r1, r2
0012635c  mov        r0, r2
0012635e  bl         #0x128000
00126362  str        r0, [sp, #0xc]
00126364  mov        r0, r7
00126366  bl         #0x127de0
0012636a  mov        r1, r0
0012636c  cbz        r1, #0x1263e4
0012636e  cbz        r6, #0x1263e6
00126370  ldr.w      sl, [r4, #0x7c]
00126374  ldr.w      sb, [r4, #0x80]
00126378  ldrb.w     r0, [r4, #0x78]
0012637c  add.w      r0, r4, r0, lsl #3
00126380  ldr.w      fp, [r0, #0x34]
00126384  ldrb       r0, [r7, #1]
00126386  cmp        r0, #2
00126388  beq        #0x126394
0012638a  movs       r3, #0
0012638c  movs       r2, #0xb
0012638e  mov        r0, sp
00126390  bl         #0x128016
00126394  subs       r6, r6, #2
00126396  uxth       r2, r6
00126398  adds       r1, r5, #2
0012639a  mov        r0, r7
0012639c  bl         #0x12934c
001263a0  mov        r6, r0
001263a2  str.w      sl, [r4, #0x7c]
001263a6  str.w      sb, [r4, #0x80]
001263aa  ldrb.w     r0, [r4, #0x78]
001263ae  add.w      r0, r4, r0, lsl #3
001263b2  str.w      fp, [r0, #0x34]
001263b6  movs       r0, r6
001263b8  beq        #0x126438
001263ba  add.w      r0, r5, r6, lsl #1
001263be  strb.w     r8, [r0, #2]
001263c2  strb.w     r8, [r0, #3]
001263c6  movs       r0, #0xff
001263c8  strb       r0, [r5]
001263ca  movs       r0, #0xfe
001263cc  strb       r0, [r5, #1]
001263ce  movs       r2, #0
001263d0  movs       r3, #0x2e
001263d2  mov        r1, r2
001263d4  ldr        r0, [sp, #0xc]
001263d6  bl         #0x128000
001263da  adds       r6, r6, #2
001263dc  uxth       r0, r6
001263de  add        sp, #0x10
001263e0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001263e4  b          #0x1263f0
001263e6  b          #0x126400
001263e8  movs       r0, #0x19
001263ea  strb       r0, [r4, #1]
001263ec  movs       r0, #0
001263ee  b          #0x1263de
001263f0  movs       r2, #0
001263f2  movs       r3, #0x2e
001263f4  mov        r1, r2
001263f6  ldr        r0, [sp, #0xc]
001263f8  bl         #0x128000
001263fc  movs       r0, #0
001263fe  b          #0x1263de
00126400  ldrb       r0, [r7, #1]
00126402  cmp        r0, #2
00126404  beq        #0x12642a
00126406  ldrb       r0, [r1, #8]
00126408  strb       r0, [r5]
0012640a  ldrb       r0, [r1, #9]
0012640c  strb       r0, [r5, #1]
0012640e  ldrb       r0, [r1, #0xa]
00126410  strb       r0, [r5, #2]
00126412  ldr        r0, [r5]
00126414  bic        r0, r0, #0xff000000
00126418  str        r0, [r5]
0012641a  movs       r2, #0
0012641c  movs       r3, #0x2e
0012641e  mov        r1, r2
00126420  ldr        r0, [sp, #0xc]
00126422  bl         #0x128000
00126426  movs       r0, #3
00126428  b          #0x1263de
0012642a  ldrb       r2, [r1, #1]
0012642c  movs       r1, #0
0012642e  mov        r0, r7
00126430  bl         #0x129b28
00126434  str        r0, [r5]
00126436  b          #0x126412
00126438  ldrb       r0, [r7, #1]
0012643a  cmp        r0, #2
0012643c  beq        #0x126450
0012643e  movs       r3, #0
00126440  movs       r2, #0xb
00126442  mov        r1, sp
00126444  mov        r0, r5
00126446  bl         #0x128016
0012644a  strb.w     r8, [r5, #0xb]
0012644e  movs       r6, #0xb
00126450  movs       r2, #0
00126452  movs       r3, #0x2e
00126454  mov        r1, r2
00126456  ldr        r0, [sp, #0xc]
00126458  bl         #0x128000
0012645c  mov        r0, r6
0012645e  b          #0x1263de
00126460  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00126464  mov        r7, r0
00126466  mov        r4, r1
00126468  mov        r5, r2
0012646a  mov        sb, r3
0012646c  ldr        r6, [r7, #8]
0012646e  cmp        r5, #1
00126470  beq        #0x126476
00126472  cmp        r5, #2
00126474  bne        #0x12649a
00126476  cmp        r5, #2
00126478  bne        #0x126480
0012647a  movs       r0, #1
0012647c  ldr        r1, [pc, #0x44]
0012647e  strb       r0, [r1]
00126480  ldr        r0, [pc, #0x40]
00126482  ldrb       r0, [r0]
00126484  cmp        r0, #1
00126486  bne        #0x12648e
00126488  mov        r0, r7
0012648a  bl         #0x12802c
0012648e  ldrh       r0, [r6, #0x10]
00126490  ldr        r1, [pc, #0x34]
00126492  ldr        r1, [r1]
00126494  muls       r0, r1, r0
00126496  str        r0, [r4]
00126498  b          #0x1264be
0012649a  cmp        r5, #3
0012649c  bne        #0x1264b6
0012649e  ldr.w      r8, [r4]
001264a2  mov        r1, r8
001264a4  mov        r0, r7
001264a6  bl         #0x129f9c
001264aa  str        r0, [r4]
001264ac  ldrh       r1, [r6, #0x10]
001264ae  ldr        r0, [r4]
001264b0  muls       r0, r1, r0
001264b2  str        r0, [r4]
001264b4  b          #0x1264be
001264b6  ldrh       r1, [r6, #0x10]
001264b8  ldr        r0, [r6, #0x28]
001264ba  muls       r0, r1, r0
001264bc  str        r0, [r4]
001264be  movs       r0, #1
001264c0  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001264c4  stm        r0!, {r4, r5}
001264c6  movs       r2, r2
001264c8  stm        r0!, {r2, r3}
001264ca  movs       r2, r2
001264cc  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001264d0  sub        sp, #0x24
001264d2  mov        sb, r0
001264d4  mov        r4, r1
001264d6  mov        r5, r2
001264d8  mov        sl, r3
001264da  ldr.w      fp, [sb, #8]
001264de  movs       r0, #0
001264e0  strb.w     r0, [fp, #1]
001264e4  cbz        r5, #0x1264f6
001264e6  movs       r3, #0x20
001264e8  mov        r2, sp
001264ea  mov        r1, r5
001264ec  mov        r0, sb
001264ee  bl         #0x1272fc
001264f2  mov        r8, r0
001264f4  b          #0x12650c
001264f6  movs       r3, #0x2d
001264f8  movs       r2, #0
001264fa  mov        r1, r2
001264fc  mov        r0, r2
001264fe  bl         #0x128000
00126502  str        r0, [sp, #0x20]
00126504  mov        r0, sb
00126506  bl         #0x127de0
0012650a  mov        r8, r0
0012650c  cmp.w      r8, #0
00126510  bne        #0x126528
00126512  cbnz       r5, #0x126520
00126514  movs       r3, #0x2e
00126516  movs       r2, #0
00126518  mov        r1, r2
0012651a  ldr        r0, [sp, #0x20]
0012651c  bl         #0x128000
00126520  movs       r0, #0
00126522  add        sp, #0x24
00126524  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126528  cbnz       r5, #0x126542
0012652a  movs       r3, #0
0012652c  movs       r2, #0x20
0012652e  mov        r1, r8
00126530  mov        r0, sp
00126532  bl         #0x128016
00126536  movs       r3, #0x2e
00126538  movs       r2, #0
0012653a  mov        r1, r2
0012653c  ldr        r0, [sp, #0x20]
0012653e  bl         #0x128000
00126542  cmp.w      sl, #0
00126546  bne        #0x126552
00126548  ldrh.w     r6, [sp, #0x10]
0012654c  ldrh.w     r7, [sp, #0xe]
00126550  b          #0x12655a
00126552  ldrh.w     r6, [sp, #0x18]
00126556  ldrh.w     r7, [sp, #0x16]
0012655a  movw       r0, #0x7bc
0012655e  add.w      r0, r0, r6, asr #9
00126562  strh       r0, [r4]
00126564  ubfx       r0, r6, #5, #4
00126568  strb       r0, [r4, #2]
0012656a  and        r0, r6, #0x1f
0012656e  strb       r0, [r4, #3]
00126570  lsrs       r0, r7, #0xb
00126572  strb       r0, [r4, #4]
00126574  ubfx       r0, r7, #5, #6
00126578  strb       r0, [r4, #5]
0012657a  lsls       r0, r7, #0x1b
0012657c  lsrs       r0, r0, #0x1a
0012657e  strb       r0, [r4, #6]
00126580  movs       r0, #1
00126582  b          #0x126522
00126584  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00126588  mov        sb, r0
0012658a  mov        sl, r1
0012658c  movs       r3, #0x2d
0012658e  movs       r2, #0
00126590  mov        r1, r2
00126592  mov        r0, r2
00126594  bl         #0x128000
00126598  str        r0, [sp, #8]
0012659a  movs       r4, #0
0012659c  b          #0x1265b0
0012659e  add.w      r0, r4, r4, lsl #4
001265a2  ldr        r1, [pc, #0x2f8]
001265a4  ldrb.w     r0, [r1, r0, lsl #3]
001265a8  cbnz       r0, #0x1265ac
001265aa  b          #0x1265b4
001265ac  adds       r0, r4, #1
001265ae  uxtb       r4, r0
001265b0  cmp        r4, #2
001265b2  blt        #0x12659e
001265b4  nop        
001265b6  cmp        r4, #2
001265b8  bne        #0x1265cc
001265ba  movs       r3, #0x2e
001265bc  movs       r2, #0
001265be  mov        r1, r2
001265c0  ldr        r0, [sp, #8]
001265c2  bl         #0x128000
001265c6  subs       r0, r4, #3
001265c8  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001265cc  mov        r5, sl
001265ce  ldr        r0, [pc, #0x2d0]
001265d0  str.w      sb, [r0]
001265d4  mov        r2, r4
001265d6  mov        r1, r5
001265d8  mov        r0, sb
001265da  bl         #0x1289f8
001265de  adds       r0, r0, #1
001265e0  cbnz       r0, #0x1265f4
001265e2  movs       r3, #0x2e
001265e4  movs       r2, #0
001265e6  mov        r1, r2
001265e8  ldr        r0, [sp, #8]
001265ea  bl         #0x128000
001265ee  mov.w      r0, #-1
001265f2  b          #0x1265c8
001265f4  bl         #0x128964
001265f8  mov        r7, r0
001265fa  cmp        r7, #2
001265fc  bne        #0x12660e
001265fe  movs       r3, #0x2e
00126600  movs       r2, #0
00126602  mov        r1, r2
00126604  ldr        r0, [sp, #8]
00126606  bl         #0x128000
0012660a  subs       r0, r7, #3
0012660c  b          #0x1265c8
0012660e  ldrb       r0, [r5]
00126610  ldr        r1, [pc, #0x290]
00126612  strb       r0, [r1]
00126614  mov        r0, r1
00126616  ldrb       r0, [r0]
00126618  cbnz       r0, #0x126620
0012661a  ldrb       r0, [r5, #2]
0012661c  ldr        r1, [pc, #0x288]
0012661e  strb       r0, [r1]
00126620  cmp        r7, #0
00126622  bne        #0x12671e
00126624  movs       r0, #0
00126626  ldr        r1, [pc, #0x284]
00126628  str        r0, [r1]
0012662a  add.w      r0, r4, r4, lsl #4
0012662e  ldr        r1, [pc, #0x26c]
00126630  add.w      r0, r1, r0, lsl #3
00126634  ldr        r0, [r0, #0xc]
00126636  cmp.w      r0, #0x4000
0012663a  bhi        #0x126640
0012663c  movs       r0, #1
0012663e  b          #0x126654
00126640  add.w      r0, r4, r4, lsl #4
00126644  ldr        r1, [pc, #0x254]
00126646  add.w      r0, r1, r0, lsl #3
0012664a  ldr        r0, [r0, #0xc]
0012664c  add.w      r0, r0, #0x4000
00126650  subs       r0, r0, #1
00126652  lsrs       r0, r0, #0xe
00126654  ldr        r1, [pc, #0x258]
00126656  str        r0, [r1]
00126658  movs       r0, #0
0012665a  ldr        r1, [pc, #0x258]
0012665c  str        r0, [r1]
0012665e  ldr        r1, [pc, #0x258]
00126660  strh       r0, [r1]
00126662  movs       r3, #0x12
00126664  mov.w      r2, #0x200
00126668  mov.w      r1, #0xa40000
0012666c  ldr        r0, [pc, #0x24c]
0012666e  bl         #0x128000
00126672  ldr        r0, [pc, #0x248]
00126674  ldrb       r0, [r0, #1]
00126676  str        r0, [sp, #4]
00126678  ldr        r0, [pc, #0x240]
0012667a  ldrb.w     r8, [r0, #2]
0012667e  movs       r3, #0xb
00126680  movs       r2, #2
00126682  ldr        r0, [pc, #0x220]
00126684  ldrb       r1, [r0]
00126686  adr        r0, #0x238
00126688  bl         #0x128016
0012668c  movs       r3, #0xb
0012668e  movs       r2, #2
00126690  ldr        r0, [pc, #0x214]
00126692  ldrb       r1, [r0]
00126694  adr        r0, #0x23c
00126696  bl         #0x128016
0012669a  movs       r3, #0x12
0012669c  mov.w      r2, #0x200
001266a0  mov.w      r1, #0xa00000
001266a4  ldr        r0, [pc, #0x214]
001266a6  bl         #0x128000
001266aa  ldr        r6, [pc, #0x210]
001266ac  ldr        r0, [pc, #0x22c]
001266ae  ldrb       r1, [r0]
001266b0  movs       r3, #0xb
001266b2  movs       r2, #2
001266b4  adr        r0, #0x228
001266b6  bl         #0x128016
001266ba  movs       r3, #0xb
001266bc  movs       r2, #2
001266be  mov        r1, r8
001266c0  adr        r0, #0x22c
001266c2  bl         #0x128016
001266c6  ldr        r0, [pc, #0x1dc]
001266c8  ldrb       r0, [r0]
001266ca  cbnz       r0, #0x1266da
001266cc  ldr        r0, [sp, #4]
001266ce  cmp        r0, #1
001266d0  beq        #0x1266da
001266d2  ldr        r0, [pc, #0x1d4]
001266d4  ldrb       r0, [r0]
001266d6  cmp        r0, #3
001266d8  bne        #0x1266f2
001266da  ldr        r0, [pc, #0x1c8]
001266dc  ldrb       r0, [r0]
001266de  cmp        r0, #1
001266e0  bne        #0x12676a
001266e2  ldr        r0, [pc, #0x1f8]
001266e4  ldrb       r0, [r0]
001266e6  and        r0, r0, #0x80
001266ea  cbnz       r0, #0x126768
001266ec  cmp.w      r8, #1
001266f0  beq        #0x12676a
001266f2  add.w      r0, r6, #0x1c4
001266f6  ldr        r1, [pc, #0x1ac]
001266f8  ldrb       r1, [r1]
001266fa  ldrh.w     r0, [r0, r1, lsl #1]
001266fe  movw       r1, #0x1234
00126702  cmp        r0, r1
00126704  bne        #0x12676a
00126706  movs       r0, #0
00126708  ldr        r1, [pc, #0x1f8]
0012670a  strb       r0, [r1]
0012670c  add.w      r0, r6, #0x1d0
00126710  ldr        r1, [pc, #0x190]
00126712  ldrb       r1, [r1]
00126714  ldr.w      r0, [r0, r1, lsl #2]
00126718  ldr        r1, [pc, #0x1ec]
0012671a  str        r0, [r1]
0012671c  b          #0x126720
0012671e  b          #0x126874
00126720  add.w      r0, r6, #0x1dc
00126724  ldr        r1, [pc, #0x17c]
00126726  ldrb       r1, [r1]
00126728  ldr.w      r0, [r0, r1, lsl #2]
0012672c  ldr        r1, [pc, #0x17c]
0012672e  str        r0, [r1]
00126730  add.w      r0, r6, #0x1e8
00126734  ldr        r1, [pc, #0x16c]
00126736  ldrb       r1, [r1]
00126738  ldr.w      r0, [r0, r1, lsl #2]
0012673c  ldr        r1, [pc, #0x174]
0012673e  str        r0, [r1]
00126740  add.w      r0, r6, #0x1ca
00126744  ldr        r1, [pc, #0x15c]
00126746  ldrb       r1, [r1]
00126748  ldrh.w     r0, [r0, r1, lsl #1]
0012674c  ldr        r1, [pc, #0x168]
0012674e  strh       r0, [r1]
00126750  add.w      r0, r6, #0x1f4
00126754  ldr        r1, [pc, #0x14c]
00126756  ldrb       r1, [r1]
00126758  ldrh.w     r0, [r0, r1, lsl #2]
0012675c  ldr        r1, [pc, #0x1ac]
0012675e  strh       r0, [r1]
00126760  movs       r0, #1
00126762  ldr        r1, [pc, #0x1ac]
00126764  strb       r0, [r1]
00126766  b          #0x126776
00126768  b          #0x12676a
0012676a  movs       r0, #1
0012676c  ldr        r1, [pc, #0x194]
0012676e  strb       r0, [r1]
00126770  movs       r0, #0
00126772  ldr        r1, [pc, #0x194]
00126774  str        r0, [r1]
00126776  movs       r3, #0xb
00126778  movs       r2, #2
0012677a  ldr        r0, [pc, #0x188]
0012677c  ldrb       r1, [r0]
0012677e  adr        r0, #0x194
00126780  bl         #0x128016
00126784  movs       r3, #1
00126786  lsls       r2, r3, #9
00126788  movs       r1, #0
0012678a  ldr        r0, [pc, #0x190]
0012678c  bl         #0x128016
00126790  movs       r0, #0
00126792  ldr        r1, [pc, #0x18c]
00126794  str        r0, [r1]
00126796  add.w      r0, r4, r4, lsl #4
0012679a  ldr        r1, [pc, #0x100]
0012679c  add.w      r0, r1, r0, lsl #3
001267a0  ldr        r0, [r0, #0x1c]
001267a2  add.w      r1, r4, r4, lsl #4
001267a6  ldr        r2, [pc, #0xf4]
001267a8  add.w      r1, r2, r1, lsl #3
001267ac  ldr        r1, [r1, #4]
001267ae  add        r0, r1
001267b0  ldr        r1, [pc, #0x170]
001267b2  str        r0, [r1]
001267b4  ldrb       r0, [r5, #1]
001267b6  cbnz       r0, #0x1267ce
001267b8  add.w      r0, r4, r4, lsl #4
001267bc  mov        r1, r2
001267be  add.w      r0, r1, r0, lsl #3
001267c2  ldrh       r0, [r0, #0x10]
001267c4  ldr        r1, [pc, #0x15c]
001267c6  ldr        r1, [r1]
001267c8  add        r0, r1
001267ca  ldr        r1, [pc, #0x158]
001267cc  str        r0, [r1]
001267ce  movs       r0, #0
001267d0  ldr        r1, [pc, #0x154]
001267d2  str        r0, [r1]
001267d4  ldr        r0, [pc, #0xcc]
001267d6  ldrb       r0, [r0]
001267d8  cbnz       r0, #0x126832
001267da  movs       r3, #6
001267dc  movs       r2, #0
001267de  mov        r1, r2
001267e0  movs       r0, #1
001267e2  ldr.w      ip, [pc, #0xbc]
001267e6  str        r5, [sp]
001267e8  ldr.w      ip, [ip]
001267ec  blx        ip
001267ee  and        fp, r0, #0xff
001267f2  cmp.w      fp, #2
001267f6  beq        #0x126824
001267f8  movs       r3, #6
001267fa  movs       r2, #0
001267fc  mov        r1, r2
001267fe  movs       r0, #2
00126800  ldr.w      ip, [pc, #0x9c]
00126804  str        r5, [sp]
00126806  ldr.w      ip, [ip]
0012680a  blx        ip
0012680c  ldr        r1, [pc, #0x11c]
0012680e  strh       r0, [r1]
00126810  add.w      r0, r4, r4, lsl #4
00126814  ldr        r1, [pc, #0x84]
00126816  add.w      r0, r1, r0, lsl #3
0012681a  str        r0, [r5, #8]
0012681c  mov        r0, r5
0012681e  bl         #0x123c44
00126822  b          #0x126866
00126824  movs       r0, #1
00126826  ldr        r1, [pc, #0x104]
00126828  strh       r0, [r1]
0012682a  movs       r0, #5
0012682c  ldr        r1, [pc, #0x100]
0012682e  strh       r0, [r1]
00126830  b          #0x126866
00126832  ldr        r0, [pc, #0x70]
00126834  ldrb       r0, [r0]
00126836  cmp        r0, #1
00126838  bne        #0x12685a
0012683a  lsls       r0, r0, #9
0012683c  ldr        r1, [pc, #0xec]
0012683e  strh       r0, [r1]
00126840  movs       r0, #3
00126842  add.w      r1, r4, r4, lsl #4
00126846  ldr        r2, [pc, #0x54]
00126848  add.w      r1, r2, r1, lsl #3
0012684c  str        r0, [r1, #0x2c]
0012684e  movs       r0, #0
00126850  ldr        r1, [pc, #0xe0]
00126852  str        r0, [r1]
00126854  ldr        r1, [pc, #0xd8]
00126856  strh       r0, [r1]
00126858  b          #0x126866
0012685a  movs       r0, #1
0012685c  ldr        r1, [pc, #0xcc]
0012685e  strh       r0, [r1]
00126860  movs       r0, #5
00126862  ldr        r1, [pc, #0xcc]
00126864  strh       r0, [r1]
00126866  movs       r0, #2
00126868  ldr        r1, [pc, #0xcc]
0012686a  strb       r0, [r1]
0012686c  bl         #0x128874
00126870  bl         #0x123828
00126874  movs       r0, #0xff
00126876  add.w      r1, r4, r4, lsl #4
0012687a  ldr        r2, [pc, #0x20]
0012687c  strb.w     r0, [r2, r1, lsl #3]
00126880  add.w      r0, r4, r4, lsl #4
00126884  mov        r1, r2
00126886  add.w      r0, r1, r0, lsl #3
0012688a  str        r0, [r5, #8]
0012688c  movs       r3, #0x2e
0012688e  movs       r2, #0
00126890  mov        r1, r2
00126892  ldr        r0, [sp, #8]
00126894  bl         #0x128000
00126898  movs       r0, #0
0012689a  b          #0x1265c8
0012689c  .data      ; c0b8
0012689e  movs       r2, r2
001268a0  stm        r0!, {r3, r4, r5}
001268a2  movs       r2, r2
001268a4  stm        r0!, {r1, r4, r5}
001268a6  movs       r2, r2
001268a8  stm        r0!, {r2, r4, r5}
001268aa  movs       r2, r2
001268ac  stm        r0!, {r2, r3, r4}
001268ae  movs       r2, r2
001268b0  .data      ; 00c0
001268b2  movs       r2, r2
001268b4  stm        r0!, {r2}
001268b6  movs       r2, r2
001268b8  stm        r0!, {r4}
001268ba  movs       r2, r2
001268bc  cbnz       r0, #0x1268f4
001268be  movs       r2, r2
001268c0  strb       r4, [r4, #9]
001268c2  ldrsh      r6, [r6, r5]
001268c4  str        r3, [r6, #0x54]
001268c6  strb       r3, [r4, #0x11]
001268c8  strb       r7, [r5, #9]
001268ca  ldr        r7, [r3, #0x74]
001268cc  str        r6, [r4, #0x64]
001268ce  str        r3, [r6, #0x54]
001268d0  subs       r2, #0x74
001268d2  movs       r0, r0
001268d4  ldr        r4, [r4, #0x14]
001268d6  ldr        r3, [r6, #0x34]
001268d8  movs       r2, r7
001268da  movs       r0, r0
001268dc  cmp        r6, #0x7c
001268de  movs       r0, r4
001268e0  ldrsh      r7, [r4, r5]
001268e2  str        r3, [r4, #0x14]
001268e4  str        r2, [r6, #0x44]
001268e6  strb       r7, [r3, #1]
001268e8  strb       r1, [r4, #9]
001268ea  subs       r2, #0x61
001268ec  movs       r0, r0
001268ee  movs       r0, r0
001268f0  str        r3, [r4, #0x14]
001268f2  str        r2, [r6, #0x44]
001268f4  strb       r7, [r3, #0x1d]
001268f6  ldr        r2, [r6, #0x14]
001268f8  str        r4, [r6, #0x54]
001268fa  str        r7, [r3, #0x64]
001268fc  str        r4, [r5, #0x14]
001268fe  subs       r2, #0x67
00126900  movs       r0, r0
00126902  movs       r0, r0
00126904  stm        r0!, {r4, r5}
00126906  movs       r2, r2
00126908  stm        r0!, {r2, r3}
0012690a  movs       r2, r2
0012690c  stm        r0!, {r6}
0012690e  movs       r2, r2
00126910  stm        r0!, {r0, r4, r5}
00126912  movs       r2, r2
00126914  str        r3, [r6, #0x34]
00126916  str        r0, [r4, #0x60]
00126918  strb       r1, [r4, #0x11]
0012691a  movs       r2, r7
0012691c  pop        {r4, r6, r7, pc}
0012691e  movs       r2, r2
00126920  stm        r0!, {r3, r5}
00126922  movs       r2, r2
00126924  stm        r0!, {r2, r4}
00126926  movs       r2, r2
00126928  stm        r0!, {r3, r4}
0012692a  movs       r2, r2
0012692c  stm        r0!, {r2, r3, r4, r5}
0012692e  movs       r2, r2
00126930  stm        r0!, {r1, r2, r3, r4, r5}
00126932  movs       r2, r2
00126934  stm        r0!, {r3}
00126936  movs       r2, r2
00126938  stm        r0!, {r0, r1, r4, r5}
0012693a  movs       r2, r2
0012693c  push.w     {r4, r5, r6, r7, r8, lr}
00126940  mov        r5, r0
00126942  mov        r6, r1
00126944  mov        r7, r5
00126946  movs       r4, #0
00126948  b          #0x12695e
0012694a  ldrh.w     r0, [r7, r4, lsl #1]
0012694e  bl         #0x12425c
00126952  cbz        r0, #0x12695c
00126954  mvn        r0, #0x18
00126958  pop.w      {r4, r5, r6, r7, r8, pc}
0012695c  adds       r4, r4, #1
0012695e  cmp        r4, r6
00126960  blt        #0x12694a
00126962  movs       r0, #0
00126964  b          #0x126958
00126966  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012696a  sub        sp, #0x14
0012696c  mov        sl, r0
0012696e  ldr.w      r4, [sl, #8]
00126972  movs       r0, #0
00126974  strb       r0, [r4, #1]
00126976  ldr        r5, [sp, #0x1c]
00126978  ldr        r0, [sp, #0x18]
0012697a  and        r0, r0, #0x80000000
0012697e  cbz        r0, #0x126986
00126980  ldrb.w     r0, [r4, #0x78]
00126984  cbnz       r0, #0x12698a
00126986  movs       r7, #0x80
00126988  b          #0x12698c
0012698a  movs       r7, #0x81
0012698c  add        r1, sp, #4
0012698e  mov        r0, r4
00126990  bl         #0x127a12
00126994  ldrb       r0, [r5, #2]
00126996  cbnz       r0, #0x1269aa
00126998  movs       r2, #0
0012699a  movs       r1, #0x3a
0012699c  mov        r0, sl
0012699e  bl         #0x126cf4
001269a2  movs       r0, #1
001269a4  add        sp, #0x24
001269a6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001269aa  ldrb.w     r0, [r4, #0x78]
001269ae  cmp        r0, #0
001269b0  ble        #0x1269fc
001269b2  ldrb.w     r0, [r4, #0x78]
001269b6  cmp        r0, #9
001269b8  bge        #0x1269fc
001269ba  ldrb.w     r0, [r4, #0x78]
001269be  subs       r0, r0, #1
001269c0  add.w      r1, r4, #0x30
001269c4  ldr.w      r0, [r1, r0, lsl #3]
001269c8  ldr        r1, [r5, #4]
001269ca  cmp        r0, r1
001269cc  bne        #0x1269fc
001269ce  ldrb.w     r0, [r4, #0x78]
001269d2  subs       r0, r0, #1
001269d4  add.w      r1, r4, #0x30
001269d8  add.w      r0, r1, r0, lsl #3
001269dc  ldr        r0, [r0, #4]
001269de  ldr        r1, [r5, #8]
001269e0  cmp        r0, r1
001269e2  bne        #0x1269fc
001269e4  movs       r2, #0
001269e6  movs       r1, #0x7c
001269e8  mov        r0, sl
001269ea  bl         #0x126cf4
001269ee  movs       r2, #0
001269f0  movs       r1, #0x2f
001269f2  mov        r0, sl
001269f4  bl         #0x126cf4
001269f8  movs       r0, #1
001269fa  b          #0x1269a4
001269fc  movs       r6, #0
001269fe  mov        r8, r6
00126a00  mov        sb, r6
00126a02  b          #0x126ce4
00126a04  movs       r3, #0x2d
00126a06  movs       r2, #0
00126a08  mov        r1, r2
00126a0a  mov        r0, r2
00126a0c  bl         #0x128000
00126a10  str        r0, [sp, #0x10]
00126a12  ldrb       r0, [r4, #1]
00126a14  cmp        r0, #2
00126a16  bne        #0x126a26
00126a18  movs       r3, #0x2e
00126a1a  movs       r2, #0
00126a1c  mov        r1, r2
00126a1e  ldr        r0, [sp, #0x10]
00126a20  bl         #0x128000
00126a24  b          #0x126ce6
00126a26  movs       r3, #0x2e
00126a28  movs       r2, #0
00126a2a  mov        r1, r2
00126a2c  ldr        r0, [sp, #0x10]
00126a2e  bl         #0x128000
00126a32  ldrb.w     r0, [r4, #0x78]
00126a36  ldrb       r1, [r5, #2]
00126a38  cmp        r0, r1
00126a3a  bne        #0x126a90
00126a3c  ldrb.w     r0, [r4, #0x78]
00126a40  cmp        r0, #0
00126a42  ble        #0x126a80
00126a44  ldrb.w     r0, [r4, #0x78]
00126a48  cmp        r0, #9
00126a4a  bge        #0x126a80
00126a4c  ldrb.w     r0, [r4, #0x78]
00126a50  subs       r0, r0, #1
00126a52  add.w      r1, r4, #0x30
00126a56  ldr.w      r0, [r1, r0, lsl #3]
00126a5a  ldr        r1, [r5, #4]
00126a5c  cmp        r0, r1
00126a5e  bne        #0x126a6c
00126a60  movs       r2, #0
00126a62  movs       r1, #0x7c
00126a64  mov        r0, sl
00126a66  bl         #0x126cf4
00126a6a  b          #0x126a80
00126a6c  movs       r2, #0
00126a6e  movs       r1, #0x7c
00126a70  mov        r0, sl
00126a72  bl         #0x126cf4
00126a76  movs       r2, #0
00126a78  movs       r1, #0x7c
00126a7a  mov        r0, sl
00126a7c  bl         #0x126cf4
00126a80  movs       r3, #1
00126a82  movs       r2, #0
00126a84  mov        r1, r7
00126a86  mov        r0, sl
00126a88  bl         #0x127084
00126a8c  mov        r6, r0
00126a8e  b          #0x126be2
00126a90  ldrb.w     r0, [r4, #0x78]
00126a94  ldrb       r1, [r5, #2]
00126a96  cmp        r0, r1
00126a98  bge        #0x126b7a
00126a9a  cmp        r6, #0
00126a9c  bne        #0x126b3c
00126a9e  cmp        r7, #0x80
00126aa0  bne        #0x126af2
00126aa2  cmp.w      sb, #1
00126aa6  bne        #0x126ac4
00126aa8  movs       r2, #0
00126aaa  movs       r1, #0x7c
00126aac  mov        r0, sl
00126aae  bl         #0x126cf4
00126ab2  mov        r6, r0
00126ab4  movs       r3, #1
00126ab6  movs       r2, #0
00126ab8  mov        r1, r7
00126aba  mov        r0, sl
00126abc  bl         #0x127084
00126ac0  mov        r6, r0
00126ac2  b          #0x126b70
00126ac4  movs       r2, #0
00126ac6  movs       r1, #0x2f
00126ac8  mov        r0, sl
00126aca  bl         #0x126cf4
00126ace  mov        r6, r0
00126ad0  cbnz       r6, #0x126ae2
00126ad2  movs       r3, #1
00126ad4  movs       r2, #0
00126ad6  movs       r1, #0x82
00126ad8  mov        r0, sl
00126ada  bl         #0x127084
00126ade  mov        r6, r0
00126ae0  b          #0x126b70
00126ae2  movs       r3, #1
00126ae4  movs       r2, #0
00126ae6  mov        r1, r7
00126ae8  mov        r0, sl
00126aea  bl         #0x127084
00126aee  mov        r6, r0
00126af0  b          #0x126b70
00126af2  cmp.w      r8, #0
00126af6  bne        #0x126b06
00126af8  movs       r3, #1
00126afa  movs       r2, #0
00126afc  movs       r1, #0x83
00126afe  mov        r0, sl
00126b00  bl         #0x127084
00126b04  mov        r6, r0
00126b06  cbz        r6, #0x126b22
00126b08  movs       r2, #0
00126b0a  movs       r1, #0x2f
00126b0c  mov        r0, sl
00126b0e  bl         #0x126cf4
00126b12  movs       r3, #1
00126b14  movs       r2, #0
00126b16  movs       r1, #0x83
00126b18  mov        r0, sl
00126b1a  bl         #0x127084
00126b1e  mov        r6, r0
00126b20  b          #0x126b70
00126b22  movs       r2, #0
00126b24  movs       r1, #0x7c
00126b26  mov        r0, sl
00126b28  bl         #0x126cf4
00126b2c  movs       r3, #1
00126b2e  movs       r2, #0
00126b30  mov        r1, r7
00126b32  mov        r0, sl
00126b34  bl         #0x127084
00126b38  mov        r6, r0
00126b3a  b          #0x126b70
00126b3c  cmp.w      sb, #1
00126b40  bne        #0x126b5c
00126b42  movs       r2, #0
00126b44  movs       r1, #0x2f
00126b46  mov        r0, sl
00126b48  bl         #0x126cf4
00126b4c  movs       r3, #1
00126b4e  movs       r2, #0
00126b50  movs       r1, #0x82
00126b52  mov        r0, sl
00126b54  bl         #0x127084
00126b58  mov        r6, r0
00126b5a  b          #0x126b70
00126b5c  cmp.w      r8, #1
00126b60  beq        #0x126b70
00126b62  movs       r3, #1
00126b64  movs       r2, #0
00126b66  mov        r1, r7
00126b68  mov        r0, sl
00126b6a  bl         #0x127084
00126b6e  mov        r6, r0
00126b70  mov.w      r8, #0
00126b74  mov        sb, r8
00126b76  b          #0x126be2
00126b78  b          #0x126b7a
00126b7a  ldrb       r0, [r5, #2]
00126b7c  str        r0, [sp]
00126b7e  ldrb.w     fp, [r4, #0x78]
00126b82  b          #0x126b96
00126b84  movs       r2, #0
00126b86  movs       r1, #0x7c
00126b88  mov        r0, sl
00126b8a  bl         #0x126cf4
00126b8e  ldr        r0, [sp]
00126b90  adds       r0, r0, #1
00126b92  uxtb       r0, r0
00126b94  str        r0, [sp]
00126b96  add.w      r1, fp, #1
00126b9a  ldr        r0, [sp]
00126b9c  cmp        r0, r1
00126b9e  blt        #0x126b84
00126ba0  ldrb.w     r1, [r4, #0x78]
00126ba4  add.w      r0, r4, #0x30
00126ba8  ldr.w      r0, [r0, r1, lsl #3]
00126bac  ldr        r1, [r5, #4]
00126bae  cmp        r0, r1
00126bb0  bne        #0x126bd4
00126bb2  ldrb.w     r1, [r4, #0x78]
00126bb6  add.w      r0, r4, #0x30
00126bba  add.w      r0, r0, r1, lsl #3
00126bbe  ldr        r0, [r0, #4]
00126bc0  ldr        r1, [r5, #8]
00126bc2  cmp        r0, r1
00126bc4  bne        #0x126bd4
00126bc6  movs       r2, #0
00126bc8  movs       r1, #0x2f
00126bca  mov        r0, sl
00126bcc  bl         #0x126cf4
00126bd0  movs       r0, #1
00126bd2  b          #0x1269a4
00126bd4  movs       r3, #1
00126bd6  movs       r2, #0
00126bd8  mov        r1, r7
00126bda  mov        r0, sl
00126bdc  bl         #0x127084
00126be0  mov        r6, r0
00126be2  ldrb       r0, [r5, #2]
00126be4  cmp        r0, #1
00126be6  bne        #0x126c14
00126be8  b          #0x126c0e
00126bea  ldr        r0, [r4, #0x34]
00126bec  ldr        r1, [r5, #8]
00126bee  cmp        r0, r1
00126bf0  bne        #0x126c00
00126bf2  movs       r2, #0
00126bf4  movs       r1, #0x2f
00126bf6  mov        r0, sl
00126bf8  bl         #0x126cf4
00126bfc  movs       r0, #1
00126bfe  b          #0x1269a4
00126c00  movs       r3, #1
00126c02  movs       r2, #0
00126c04  mov        r1, r7
00126c06  mov        r0, sl
00126c08  bl         #0x127084
00126c0c  mov        r6, r0
00126c0e  cmp        r6, #0
00126c10  bne        #0x126bea
00126c12  b          #0x126ce6
00126c14  cbz        r6, #0x126c86
00126c16  ldrb.w     r1, [r4, #0x78]
00126c1a  add.w      r0, r4, #0x30
00126c1e  ldr.w      r0, [r0, r1, lsl #3]
00126c22  ldr        r1, [r5, #4]
00126c24  cmp        r0, r1
00126c26  bne        #0x126c60
00126c28  b          #0x126c5a
00126c2a  ldrb.w     r1, [r4, #0x78]
00126c2e  add.w      r0, r4, #0x30
00126c32  add.w      r0, r0, r1, lsl #3
00126c36  ldr        r0, [r0, #4]
00126c38  ldr        r1, [r5, #8]
00126c3a  cmp        r0, r1
00126c3c  bne        #0x126c4c
00126c3e  movs       r2, #0
00126c40  movs       r1, #0x2f
00126c42  mov        r0, sl
00126c44  bl         #0x126cf4
00126c48  movs       r0, #1
00126c4a  b          #0x1269a4
00126c4c  movs       r3, #1
00126c4e  movs       r2, #0
00126c50  mov        r1, r7
00126c52  mov        r0, sl
00126c54  bl         #0x127084
00126c58  mov        r6, r0
00126c5a  cmp        r6, #0
00126c5c  bne        #0x126c2a
00126c5e  b          #0x126ce6
00126c60  mov.w      r8, #0
00126c64  movs       r2, #0
00126c66  movs       r1, #0x2f
00126c68  mov        r0, sl
00126c6a  bl         #0x126cf4
00126c6e  cmp        r7, #0x80
00126c70  bne        #0x126c88
00126c72  movs       r3, #1
00126c74  movs       r2, #0
00126c76  movs       r1, #0x82
00126c78  mov        r0, sl
00126c7a  bl         #0x127084
00126c7e  mov        r6, r0
00126c80  mov.w      r8, #1
00126c84  b          #0x126ce4
00126c86  b          #0x126c9e
00126c88  movs       r3, #1
00126c8a  movs       r2, #0
00126c8c  movs       r1, #0x83
00126c8e  mov        r0, sl
00126c90  bl         #0x127084
00126c94  mov        r6, r0
00126c96  cbz        r6, #0x126ce4
00126c98  mov.w      r8, #1
00126c9c  b          #0x126ce4
00126c9e  mov.w      r8, #0
00126ca2  mov        sb, r8
00126ca4  ldrb       r0, [r4, #1]
00126ca6  cmp        r0, #7
00126ca8  bne        #0x126cbc
00126caa  ldrb.w     r0, [r4, #0x78]
00126cae  cbnz       r0, #0x126cbc
00126cb0  movs       r2, #0
00126cb2  movs       r1, #0x3a
00126cb4  mov        r0, sl
00126cb6  bl         #0x126cf4
00126cba  b          #0x126cc6
00126cbc  movs       r2, #0
00126cbe  movs       r1, #0x7c
00126cc0  mov        r0, sl
00126cc2  bl         #0x126cf4
00126cc6  movs       r3, #1
00126cc8  movs       r2, #0
00126cca  mov        r1, r7
00126ccc  mov        r0, sl
00126cce  bl         #0x127084
00126cd2  mov        r6, r0
00126cd4  cmp        r7, #0x81
00126cd6  bne        #0x126cdc
00126cd8  mov.w      r8, #1
00126cdc  cmp        r7, #0x80
00126cde  bne        #0x126ce4
00126ce0  mov.w      sb, #1
00126ce4  b          #0x126a04
00126ce6  nop        
00126ce8  add        r1, sp, #4
00126cea  mov        r0, r4
00126cec  bl         #0x1279f4
00126cf0  movs       r0, #0
00126cf2  b          #0x1269a4
00126cf4  push.w     {r4, r5, r6, r7, r8, lr}
00126cf8  mov        r5, r0
00126cfa  mov        r7, r1
00126cfc  mov        r8, r2
00126cfe  ldr        r4, [r5, #8]
00126d00  movs       r0, #0
00126d02  strb       r0, [r4, #1]
00126d04  ldrb       r0, [r5, #1]
00126d06  cmp        r0, #1
00126d08  bne        #0x126d44
00126d0a  ldrb.w     r0, [r4, #0x78]
00126d0e  cmp        r0, #1
00126d10  bne        #0x126d44
00126d12  cmp        r7, #0x7c
00126d14  bne        #0x126d44
00126d16  ldrb.w     r0, [r4, #0x78]
00126d1a  subs       r0, r0, #1
00126d1c  strb.w     r0, [r4, #0x78]
00126d20  movs       r0, #1
00126d22  str        r0, [r4, #0x7c]
00126d24  ldrb.w     r1, [r4, #0x78]
00126d28  add.w      r0, r4, #0x30
00126d2c  add.w      r0, r0, r1, lsl #3
00126d30  ldr        r0, [r0, #4]
00126d32  str        r0, [r4, #0x80]!
00126d36  movs       r0, #0x6e
00126d38  strb       r0, [r4, #5]
00126d3a  movs       r0, #0
00126d3c  strb       r0, [r4, #4]
00126d3e  subs       r4, #0x80
00126d40  movs       r6, #1
00126d42  b          #0x126d52
00126d44  movs       r3, #0
00126d46  mov        r2, r8
00126d48  mov        r1, r7
00126d4a  mov        r0, r5
00126d4c  bl         #0x12428e
00126d50  mov        r6, r0
00126d52  mov        r0, r6
00126d54  pop.w      {r4, r5, r6, r7, r8, pc}
00126d58  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00126d5c  mov        sl, r0
00126d5e  mov        r8, r1
00126d60  ldrb.w     r0, [r8]
00126d64  cmp        r0, #2
00126d66  bne        #0x126d9c
00126d68  ldr.w      r7, [r8, #0x24]
00126d6c  ldrd       r1, r0, [r7]
00126d70  cmp        r0, r1
00126d72  bhs        #0x126d88
00126d74  mov        r0, sl
00126d76  ldr.w      r1, [r8, #0x14]
00126d7a  bl         #0x1274c8
00126d7e  mov        r5, r0
00126d80  ldr        r0, [r7, #4]
00126d82  adds       r0, r0, #1
00126d84  str        r0, [r7, #4]
00126d86  b          #0x126d96
00126d88  mov        r0, sl
00126d8a  bl         #0x127af4
00126d8e  mov        r5, r0
00126d90  ldr        r0, [r7, #4]
00126d92  adds       r0, r0, #1
00126d94  str        r0, [r7, #4]
00126d96  mov        r0, r5
00126d98  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00126d9c  ldr.w      r4, [r8, #0x24]
00126da0  mov.w      sb, #0
00126da4  cbz        r4, #0x126dcc
00126da6  ldrb       r0, [r4, #0xd]
00126da8  cmp        r0, #0xff
00126daa  beq        #0x126dcc
00126dac  ldrb       r1, [r4, #0xd]
00126dae  ldr        r0, [r4]
00126db0  ldr.w      r5, [r0, r1, lsl #2]
00126db4  cbnz       r5, #0x126dbc
00126db6  mov.w      sb, #1
00126dba  b          #0x126dd0
00126dbc  and        r0, r5, #0x80000000
00126dc0  cbz        r0, #0x126dc8
00126dc2  mov.w      sb, #2
00126dc6  b          #0x126dd0
00126dc8  mov        r0, r5
00126dca  b          #0x126d98
00126dcc  mov.w      sb, #0
00126dd0  mov        r0, sl
00126dd2  ldr.w      r1, [r8, #0x14]
00126dd6  bl         #0x1274c8
00126dda  mov        r6, r0
00126ddc  cbnz       r6, #0x126de2
00126dde  movs       r0, #0
00126de0  b          #0x126d98
00126de2  cbz        r4, #0x126dea
00126de4  ldr        r0, [r4, #8]
00126de6  adds       r0, r0, #1
00126de8  str        r0, [r4, #8]
00126dea  cmp.w      sb, #0
00126dee  bne        #0x126df4
00126df0  mov        r0, r6
00126df2  b          #0x126d98
00126df4  cmp.w      sb, #1
00126df8  bne        #0x126e24
00126dfa  ldrb       r0, [r4, #0xd]
00126dfc  subs       r0, r0, #1
00126dfe  ldr        r1, [r4]
00126e00  ldr.w      r0, [r1, r0, lsl #2]
00126e04  adds       r0, r0, #1
00126e06  cmp        r0, r6
00126e08  bne        #0x126e16
00126e0a  ldr        r0, [pc, #0x70]
00126e0c  ldrb       r2, [r4, #0xd]
00126e0e  ldr        r1, [r4]
00126e10  str.w      r0, [r1, r2, lsl #2]
00126e14  b          #0x126e24
00126e16  ldrb       r1, [r4, #0xd]
00126e18  ldr        r0, [r4]
00126e1a  str.w      r6, [r0, r1, lsl #2]
00126e1e  ldrb       r0, [r4, #0xd]
00126e20  adds       r0, r0, #1
00126e22  strb       r0, [r4, #0xd]
00126e24  cmp.w      sb, #2
00126e28  bne        #0x126e56
00126e2a  ldrb       r0, [r4, #0xd]
00126e2c  subs       r0, r0, #1
00126e2e  ldr        r1, [r4]
00126e30  ldr.w      r0, [r1, r0, lsl #2]
00126e34  adds       r0, r0, #1
00126e36  bic        r1, r5, #0x80000000
00126e3a  add        r0, r1
00126e3c  cmp        r0, r6
00126e3e  bne        #0x126e50
00126e40  adds       r0, r5, #1
00126e42  ldrb       r2, [r4, #0xd]
00126e44  ldr        r1, [r4]
00126e46  str.w      r0, [r1, r2, lsl #2]
00126e4a  mov.w      sb, #0
00126e4e  b          #0x126e56
00126e50  ldrb       r0, [r4, #0xd]
00126e52  adds       r0, r0, #1
00126e54  strb       r0, [r4, #0xd]
00126e56  ldrb       r0, [r4, #0xd]
00126e58  cmp        r0, #0x80
00126e5a  bne        #0x126e62
00126e5c  movs       r0, #0xff
00126e5e  strb       r0, [r4, #0xd]
00126e60  b          #0x126e76
00126e62  cmp.w      sb, #2
00126e66  bne        #0x126e76
00126e68  ldrb       r1, [r4, #0xd]
00126e6a  ldr        r0, [r4]
00126e6c  str.w      r6, [r0, r1, lsl #2]
00126e70  ldrb       r0, [r4, #0xd]
00126e72  adds       r0, r0, #1
00126e74  strb       r0, [r4, #0xd]
00126e76  mov        r0, r6
00126e78  b          #0x126d98
00126e7a  movs       r0, r0
00126e7c  movs       r1, r0
00126e7e  strh       r0, [r0]
00126e80  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00126e84  sub        sp, #0x14
00126e86  mov        r5, r2
00126e88  mov        r8, r3
00126e8a  ldr        r0, [sp, #0x14]
00126e8c  ldr        r4, [r0, #8]
00126e8e  ldr        r1, [pc, #0x1c8]
00126e90  ldr        r0, [sp, #0x18]
00126e92  cmp        r0, r1
00126e94  bne        #0x126e9c
00126e96  movs       r0, #0
00126e98  ldr        r1, [pc, #0x1c0]
00126e9a  str        r0, [r1]
00126e9c  ldr        r0, [r5, #0x1c]
00126e9e  lsrs       r0, r0, #9
00126ea0  ldrh       r1, [r4, #0x10]
00126ea2  udiv       r2, r0, r1
00126ea6  mls        r1, r1, r2, r0
00126eaa  ldr        r0, [r5, #0x14]
00126eac  subs       r0, r0, #2
00126eae  ldrh       r2, [r4, #0x10]
00126eb0  mla        r0, r0, r2, r1
00126eb4  str        r0, [sp, #0x10]
00126eb6  ldr        r0, [sp, #0x10]
00126eb8  add        r0, r8
00126eba  ldr        r1, [r4, #0x24]
00126ebc  cmp        r0, r1
00126ebe  bls        #0x126ec8
00126ec0  movs       r0, #0
00126ec2  add        sp, #0x24
00126ec4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00126ec8  ldr        r1, [r4, #0x1c]
00126eca  ldr        r0, [sp, #0x10]
00126ecc  add        r0, r1
00126ece  ldr        r1, [r4, #4]
00126ed0  adds       r6, r0, r1
00126ed2  ldr        r0, [pc, #0x18c]
00126ed4  ldr        r0, [r0]
00126ed6  cmp        r6, r0
00126ed8  blo        #0x126ee0
00126eda  ldr        r0, [pc, #0x188]
00126edc  ldr        r0, [r0]
00126ede  add        r6, r0
00126ee0  movs       r7, #0
00126ee2  str.w      r8, [sp, #0xc]
00126ee6  ldr        r0, [r5, #0x1c]
00126ee8  lsrs       r0, r0, #9
00126eea  ldrh       r1, [r4, #0x10]
00126eec  udiv       r2, r0, r1
00126ef0  mls        fp, r1, r2, r0
00126ef4  cmp.w      fp, #0
00126ef8  beq        #0x126f38
00126efa  add.w      r0, fp, r8
00126efe  ldrh       r1, [r4, #0x10]
00126f00  cmp        r0, r1
00126f02  bls        #0x126f12
00126f04  ldrh       r0, [r4, #0x10]
00126f06  sub.w      r7, r0, fp
00126f0a  sub.w      r0, r8, r7
00126f0e  str        r0, [sp, #0xc]
00126f10  b          #0x126f18
00126f12  mov        r7, r8
00126f14  movs       r0, #0
00126f16  str        r0, [sp, #0xc]
00126f18  ldr        r0, [sp, #0x14]
00126f1a  movs       r3, #0
00126f1c  mov        r2, r7
00126f1e  str        r0, [sp]
00126f20  mov        r0, r6
00126f22  ldr.w      ip, [pc, #0x144]
00126f26  ldr        r1, [sp, #0x18]
00126f28  ldr.w      ip, [ip]
00126f2c  blx        ip
00126f2e  cbz        r0, #0x126f38
00126f30  movs       r0, #2
00126f32  strb       r0, [r4, #1]
00126f34  movs       r0, #0
00126f36  b          #0x126ec2
00126f38  ldrh       r1, [r4, #0x10]
00126f3a  ldr        r0, [sp, #0xc]
00126f3c  udiv       sb, r0, r1
00126f40  cmp.w      sb, #0
00126f44  beq        #0x126fcc
00126f46  cbz        r7, #0x126f5a
00126f48  mov        r1, r5
00126f4a  ldr        r0, [sp, #0x14]
00126f4c  bl         #0x126d58
00126f50  str        r0, [r5, #0x14]
00126f52  ldr        r0, [r5, #0x14]
00126f54  cbnz       r0, #0x126f5a
00126f56  movs       r0, #0
00126f58  b          #0x126ec2
00126f5a  mov.w      sl, #0
00126f5e  b          #0x126fc8
00126f60  ldr        r1, [r4, #0x1c]
00126f62  ldr        r0, [r5, #0x14]
00126f64  subs       r0, r0, #2
00126f66  ldrh       r2, [r4, #0x10]
00126f68  mla        r0, r0, r2, r1
00126f6c  ldr        r1, [r4, #4]
00126f6e  adds       r6, r0, r1
00126f70  ldr        r0, [pc, #0xec]
00126f72  ldr        r0, [r0]
00126f74  cmp        r6, r0
00126f76  blo        #0x126f7e
00126f78  ldr        r0, [pc, #0xe8]
00126f7a  ldr        r0, [r0]
00126f7c  add        r6, r0
00126f7e  ldr        r0, [sp, #0x14]
00126f80  str        r0, [sp]
00126f82  ldrh       r2, [r4, #0x10]
00126f84  mla        r0, sl, r2, r7
00126f88  ldr        r3, [sp, #0x18]
00126f8a  add.w      r1, r3, r0, lsl #9
00126f8e  movs       r3, #0
00126f90  mov        r0, r6
00126f92  ldr.w      ip, [pc, #0xd4]
00126f96  ldr.w      ip, [ip]
00126f9a  blx        ip
00126f9c  str        r0, [sp, #8]
00126f9e  ldr        r0, [sp, #8]
00126fa0  cbz        r0, #0x126faa
00126fa2  movs       r0, #2
00126fa4  strb       r0, [r4, #1]
00126fa6  movs       r0, #0
00126fa8  b          #0x126ec2
00126faa  sub.w      r0, sb, #1
00126fae  cmp        r0, sl
00126fb0  beq        #0x126fc4
00126fb2  mov        r1, r5
00126fb4  ldr        r0, [sp, #0x14]
00126fb6  bl         #0x126d58
00126fba  str        r0, [r5, #0x14]
00126fbc  ldr        r0, [r5, #0x14]
00126fbe  cbnz       r0, #0x126fc4
00126fc0  movs       r0, #0
00126fc2  b          #0x126ec2
00126fc4  add.w      sl, sl, #1
00126fc8  cmp        sl, sb
00126fca  blo        #0x126f60
00126fcc  ldrh       r1, [r4, #0x10]
00126fce  ldr        r0, [sp, #0xc]
00126fd0  udiv       r2, r0, r1
00126fd4  mls        r0, r1, r2, r0
00126fd8  str        r0, [sp, #0xc]
00126fda  ldr        r0, [sp, #0xc]
00126fdc  cbnz       r0, #0x126fe2
00126fde  movs       r0, #1
00126fe0  b          #0x126ec2
00126fe2  cmp.w      sb, #0
00126fe6  beq        #0x126fea
00126fe8  cbz        r7, #0x126ff4
00126fea  add.w      r0, fp, r7
00126fee  ldrh       r1, [r4, #0x10]
00126ff0  cmp        r0, r1
00126ff2  blo        #0x127006
00126ff4  mov        r1, r5
00126ff6  ldr        r0, [sp, #0x14]
00126ff8  bl         #0x126d58
00126ffc  str        r0, [r5, #0x14]
00126ffe  ldr        r0, [r5, #0x14]
00127000  cbnz       r0, #0x127006
00127002  movs       r0, #0
00127004  b          #0x126ec2
00127006  ldr        r1, [r4, #0x1c]
00127008  ldr        r0, [r5, #0x14]
0012700a  subs       r0, r0, #2
0012700c  ldrh       r2, [r4, #0x10]
0012700e  mla        r0, r0, r2, r1
00127012  ldr        r1, [r4, #4]
00127014  adds       r6, r0, r1
00127016  ldr        r0, [pc, #0x48]
00127018  ldr        r0, [r0]
0012701a  cmp        r6, r0
0012701c  blo        #0x127024
0012701e  ldr        r0, [pc, #0x44]
00127020  ldr        r0, [r0]
00127022  add        r6, r0
00127024  ldr        r0, [sp, #0x14]
00127026  str        r0, [sp]
00127028  ldrh       r0, [r4, #0x10]
0012702a  mla        r0, sb, r0, r7
0012702e  ldr        r2, [sp, #0x18]
00127030  add.w      r1, r2, r0, lsl #9
00127034  movs       r3, #0
00127036  mov        r0, r6
00127038  ldr.w      ip, [pc, #0x2c]
0012703c  ldr        r2, [sp, #0xc]
0012703e  ldr.w      ip, [ip]
00127042  blx        ip
00127044  str        r0, [sp, #8]
00127046  ldr        r0, [sp, #8]
00127048  cbz        r0, #0x127052
0012704a  movs       r0, #2
0012704c  strb       r0, [r4, #1]
0012704e  movs       r0, #0
00127050  b          #0x126ec2
00127052  movs       r0, #1
00127054  b          #0x126ec2
00127056  movs       r0, r0
00127058  cbnz       r0, #0x127090
0012705a  movs       r2, r2
0012705c  stm        r0!, {r3, r5}
0012705e  movs       r2, r2
00127060  stm        r0!, {r2, r4}
00127062  movs       r2, r2
00127064  stm        r0!, {r3, r4}
00127066  movs       r2, r2
00127068  stm        r0!, {r3, r4, r5}
0012706a  movs       r2, r2
0012706c  cbnz       r0, #0x127070
0012706e  bx         lr
00127070  movs       r2, #0xff
00127072  strb       r2, [r0]
00127074  ldr        r2, [r0, #0x24]
00127076  cbnz       r2, #0x12707a
00127078  b          #0x12706e
0012707a  ldr        r1, [r0, #0x24]
0012707c  movs       r2, #0xff
0012707e  strb       r2, [r1, #0xc]
00127080  nop        
00127082  b          #0x12706e
00127084  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00127088  mov        r6, r0
0012708a  mov        sb, r2
0012708c  mov        sl, r3
0012708e  ldr        r4, [r6, #8]
00127090  movs       r5, #0
00127092  strb       r5, [r4, #1]
00127094  subs       r1, #0x80
00127096  movs       r7, #7
00127098  cmp        r1, #5
0012709a  bhs        #0x12711c
0012709c  tbb        [pc, r1]
001270a0  subs       r3, r0, r4
001270a2  movs       r6, #0xd
001270a4  movs       r0, r6
001270a6  ldrb.w     r0, [r4, #0x85]
001270aa  cmp        r0, #0x70
001270ac  beq        #0x1270b2
001270ae  movs       r5, #0x6e
001270b0  b          #0x127194
001270b2  strb       r7, [r4, #1]
001270b4  movs       r0, #0
001270b6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001270ba  ldrb.w     r0, [r4, #0x78]
001270be  add.w      r0, r4, r0, lsl #3
001270c2  ldr        r1, [r0, #0x30]
001270c4  str        r1, [r4, #0x7c]
001270c6  str.w      r5, [r4, #0x80]
001270ca  str        r5, [r0, #0x34]
001270cc  movs       r0, #0xe0
001270ce  strb.w     r0, [r4, #0x84]
001270d2  movs       r5, #0x6e
001270d4  b          #0x127194
001270d6  ldrb.w     r0, [r4, #0x78]
001270da  add.w      r0, r4, r0, lsl #3
001270de  ldr        r0, [r0, #0x34]
001270e0  cbz        r0, #0x1270e6
001270e2  movs       r5, #0x70
001270e4  b          #0x127194
001270e6  strb       r7, [r4, #1]
001270e8  movs       r0, #0
001270ea  b          #0x1270b6
001270ec  mov        r0, r6
001270ee  bl         #0x129a30
001270f2  cbz        r0, #0x1270fc
001270f4  strb.w     r5, [r4, #0x84]
001270f8  movs       r5, #0x70
001270fa  b          #0x127194
001270fc  movs       r0, #0
001270fe  b          #0x1270b6
00127100  movs       r3, #0
00127102  movs       r2, #0x7c
00127104  mov        r1, sb
00127106  ldr        r0, [pc, #0xa8]
00127108  bl         #0x128016
0012710c  movs       r2, #0
0012710e  movs       r3, #0xb
00127110  mov        r1, r2
00127112  adr        r0, #0xa0
00127114  bl         #0x128016
00127118  movs       r0, #0
0012711a  b          #0x1270b6
0012711c  movs       r0, #0x15
0012711e  strb       r0, [r4, #1]
00127120  movs       r0, #0
00127122  b          #0x1270b6
00127124  movs       r0, #9
00127126  strb       r0, [r4, #1]
00127128  movs       r2, #0
0012712a  movs       r3, #0x2e
0012712c  mov        r1, r2
0012712e  mov        r0, r8
00127130  bl         #0x128000
00127134  b          #0x127184
00127136  ldrb       r1, [r0]
00127138  cbnz       r1, #0x12713e
0012713a  cmp        r5, #0x6e
0012713c  beq        #0x127170
0012713e  ldrb       r2, [r6, #1]
00127140  movs       r1, #0
00127142  bl         #0x1271c4
00127146  cbz        r0, #0x127188
00127148  mov        r2, sl
0012714a  mov        r1, sb
0012714c  mov        r0, r6
0012714e  bl         #0x1292a0
00127152  mov        fp, r0
00127154  cmp.w      fp, #0
00127158  beq        #0x127188
0012715a  movs       r0, #0x6e
0012715c  strb.w     r0, [r4, #0x85]
00127160  movs       r2, #0
00127162  movs       r3, #0x2e
00127164  mov        r1, r2
00127166  mov        r0, r8
00127168  bl         #0x128000
0012716c  mov        r0, fp
0012716e  b          #0x1270b6
00127170  movs       r0, #0x70
00127172  strb.w     r0, [r4, #0x85]
00127176  strb       r7, [r4, #1]
00127178  movs       r2, #0
0012717a  movs       r3, #0x2e
0012717c  mov        r1, r2
0012717e  mov        r0, r8
00127180  bl         #0x128000
00127184  movs       r0, #0
00127186  b          #0x1270b6
00127188  movs       r2, #0
0012718a  movs       r3, #0x2e
0012718c  mov        r1, r2
0012718e  mov        r0, r8
00127190  bl         #0x128000
00127194  movs       r2, #0
00127196  movs       r3, #0x2d
00127198  mov        r1, r2
0012719a  mov        r0, r2
0012719c  bl         #0x128000
001271a0  mov        r8, r0
001271a2  mov        r1, r5
001271a4  mov        r0, r6
001271a6  bl         #0x127e08
001271aa  cmp        r0, #0
001271ac  bne        #0x127136
001271ae  b          #0x127124
001271b0  add        r3, sp, #0x2d0
001271b2  movs       r2, r2
001271b4  ldr        r2, [r6, #0x74]
001271b6  ldrsh      r5, [r5, r5]
001271b8  ldrb       r5, [r4, #1]
001271ba  ldrsh      r4, [r6, r5]
001271bc  str        r6, [r5, #0x14]
001271be  str        r5, [r5, #0x54]
001271c0  movs       r2, r1
001271c2  movs       r0, r0
001271c4  mov        r3, r0
001271c6  cmp        r2, #2
001271c8  bne        #0x1271ec
001271ca  ldrb       r0, [r3]
001271cc  cmp        r0, #0x85
001271ce  bne        #0x1271e8
001271d0  ldr        r0, [pc, #0x64]
001271d2  ldrb       r0, [r0]
001271d4  and        r0, r0, #2
001271d8  cbnz       r0, #0x1271e4
001271da  ldrb       r0, [r3, #4]
001271dc  and        r0, r0, #2
001271e0  cmp        r0, #2
001271e2  beq        #0x1271e8
001271e4  movs       r0, #1
001271e6  bx         lr
001271e8  movs       r0, #0
001271ea  b          #0x1271e6
001271ec  ldrb       r0, [r3]
001271ee  cbnz       r0, #0x1271f4
001271f0  movs       r0, #0
001271f2  b          #0x1271e6
001271f4  ldrb       r0, [r3]
001271f6  cmp        r0, #0xe5
001271f8  beq        #0x127232
001271fa  ldrb       r0, [r3]
001271fc  cmp        r0, #0x2e
001271fe  beq        #0x127232
00127200  ldrb       r0, [r3, #0xb]
00127202  cmp        r0, #8
00127204  beq        #0x127232
00127206  cmp        r1, #1
00127208  beq        #0x127210
0012720a  ldrb       r0, [r3, #0xb]
0012720c  cmp        r0, #0xf
0012720e  beq        #0x12722e
00127210  ldr        r0, [pc, #0x24]
00127212  ldrb       r0, [r0]
00127214  and        r0, r0, #2
00127218  cbnz       r0, #0x12722a
0012721a  ldrb       r0, [r3, #0xb]
0012721c  cmp        r0, #0xf
0012721e  beq        #0x12722a
00127220  ldrb       r0, [r3, #0xb]
00127222  and        r0, r0, #2
00127226  cmp        r0, #2
00127228  beq        #0x12722e
0012722a  movs       r0, #1
0012722c  b          #0x1271e6
0012722e  movs       r0, #0
00127230  b          #0x1271e6
00127232  movs       r0, #0
00127234  b          #0x1271e6
00127236  movs       r0, r0
00127238  stm        r0!, {r0, r1, r4, r5}
0012723a  movs       r2, r2
0012723c  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127240  mov        r7, r0
00127242  mov        r8, r1
00127244  ldr        r4, [r7, #8]
00127246  ldr        r0, [r4, #0x7c]
00127248  cmp        r0, #1
0012724a  bne        #0x127254
0012724c  ldrh       r1, [r4, #0x20]
0012724e  ldr        r0, [r4, #0x1c]
00127250  subs       r6, r0, r1
00127252  b          #0x127260
00127254  ldr        r0, [r4, #0x7c]
00127256  subs       r0, r0, #2
00127258  ldrh       r2, [r4, #0x10]
0012725a  ldr        r1, [r4, #0x1c]
0012725c  mla        r6, r0, r2, r1
00127260  ldr.w      r0, [r4, #0x80]
00127264  add.w      r6, r6, r0, lsr #9
00127268  ldr        r0, [r4, #4]
0012726a  adds       r5, r0, r6
0012726c  ldr        r0, [pc, #0x78]
0012726e  ldr        r0, [r0]
00127270  cmp        r5, r0
00127272  blo        #0x12727a
00127274  ldr        r0, [pc, #0x74]
00127276  ldr        r0, [r0]
00127278  add        r5, r0
0012727a  cmp.w      r8, #1
0012727e  bne        #0x127286
00127280  movs       r0, #0
00127282  ldr        r1, [pc, #0x6c]
00127284  str        r0, [r1]
00127286  movs       r3, #0x2d
00127288  movs       r2, #0
0012728a  mov        r1, r2
0012728c  mov        r0, r2
0012728e  bl         #0x128000
00127292  mov        sl, r0
00127294  ldr        r0, [pc, #0x58]
00127296  ldr        r0, [r0]
00127298  cmp        r0, r5
0012729a  beq        #0x1272d8
0012729c  mov        r3, r8
0012729e  movs       r2, #1
001272a0  ldr        r1, [pc, #0x50]
001272a2  mov        r0, r5
001272a4  ldr.w      ip, [pc, #0x50]
001272a8  str        r7, [sp]
001272aa  ldr.w      ip, [ip]
001272ae  blx        ip
001272b0  mov        sb, r0
001272b2  cmp.w      sb, #0
001272b6  beq        #0x1272d4
001272b8  movs       r0, #2
001272ba  strb       r0, [r4, #1]
001272bc  movs       r0, #0
001272be  ldr        r1, [pc, #0x30]
001272c0  str        r0, [r1]
001272c2  movs       r3, #0x2e
001272c4  movs       r2, #0
001272c6  mov        r1, r2
001272c8  mov        r0, sl
001272ca  bl         #0x128000
001272ce  movs       r0, #0
001272d0  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001272d4  ldr        r0, [pc, #0x18]
001272d6  str        r5, [r0]
001272d8  movs       r3, #0x2e
001272da  movs       r2, #0
001272dc  mov        r1, r2
001272de  mov        r0, sl
001272e0  bl         #0x128000
001272e4  movs       r0, #1
001272e6  b          #0x1272d0
001272e8  stm        r0!, {r2, r4}
001272ea  movs       r2, r2
001272ec  stm        r0!, {r3, r4}
001272ee  movs       r2, r2
001272f0  stm        r0!, {r3, r5}
001272f2  movs       r2, r2
001272f4  cbnz       r0, #0x12732c
001272f6  movs       r2, r2
001272f8  stm        r0!, {r3, r4, r5}
001272fa  movs       r2, r2
001272fc  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127300  sub        sp, #0xc
00127302  mov        r8, r0
00127304  mov        r5, r1
00127306  mov        r6, r3
00127308  ldr.w      r7, [r8, #8]
0012730c  ldrb.w     r1, [r7, #0x78]
00127310  add.w      r0, r7, #0x30
00127314  ldr.w      r0, [r0, r1, lsl #3]
00127318  str        r0, [r7, #0x7c]
0012731a  movs       r1, #0
0012731c  ldrb.w     r2, [r7, #0x78]
00127320  add.w      r0, r7, #0x30
00127324  add.w      r0, r0, r2, lsl #3
00127328  str        r1, [r0, #4]
0012732a  movs       r0, #0
0012732c  str.w      r0, [r7, #0x80]
00127330  cbnz       r5, #0x127338
00127332  add        sp, #0x1c
00127334  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127338  movs       r0, #0xe0
0012733a  strb.w     r0, [r7, #0x84]
0012733e  ldrh       r0, [r5]
00127340  movw       r1, #0xfeff
00127344  cmp        r0, r1
00127346  beq        #0x127356
00127348  cmp        r6, #0x20
0012734a  bne        #0x127350
0012734c  movs       r0, #0xb
0012734e  b          #0x127352
00127350  movs       r0, #8
00127352  str        r0, [sp]
00127354  b          #0x12735e
00127356  mov        r0, r5
00127358  bl         #0x1296ce
0012735c  str        r0, [sp]
0012735e  b          #0x12748e
00127360  movs       r3, #0x2d
00127362  movs       r2, #0
00127364  mov        r1, r2
00127366  mov        r0, r2
00127368  bl         #0x128000
0012736c  str        r0, [sp, #8]
0012736e  movs       r1, #0x6e
00127370  mov        r0, r8
00127372  bl         #0x127e08
00127376  mov        r4, r0
00127378  cbnz       r4, #0x12737c
0012737a  b          #0x127490
0012737c  ldrb       r0, [r4]
0012737e  cbnz       r0, #0x127384
00127380  movs       r4, #0
00127382  b          #0x127490
00127384  ldrb.w     r2, [r8, #1]
00127388  movs       r1, #1
0012738a  mov        r0, r4
0012738c  bl         #0x1271c4
00127390  cmp        r0, #0
00127392  ble        #0x127482
00127394  ldrb.w     r0, [r8, #1]
00127398  cmp        r0, #2
0012739a  bne        #0x1273c2
0012739c  ldrb.w     fp, [r4, #1]
001273a0  ldrb       r0, [r4, #4]
001273a2  str        r0, [sp, #4]
001273a4  and        r2, fp, #0xff
001273a8  mov        r1, r5
001273aa  mov        r0, r8
001273ac  bl         #0x129b28
001273b0  mov        sl, r0
001273b2  cmp.w      sl, #0
001273b6  beq        #0x127482
001273b8  ldr        r0, [sp, #4]
001273ba  ands       r0, r6
001273bc  cmp        r0, r6
001273be  bne        #0x127482
001273c0  b          #0x127490
001273c2  ldrh       r0, [r5]
001273c4  movw       r1, #0xfeff
001273c8  cmp        r0, r1
001273ca  beq        #0x127414
001273cc  ldrb       r0, [r4, #0xb]
001273ce  cmp        r0, #0xf
001273d0  beq        #0x127414
001273d2  movs       r3, #2
001273d4  mov        r1, r5
001273d6  mov        r0, r4
001273d8  ldr        r2, [sp]
001273da  bl         #0x128016
001273de  cbnz       r0, #0x127414
001273e0  ldrb       r0, [r4, #0xb]
001273e2  cmp        r0, r6
001273e4  beq        #0x127412
001273e6  ldrb       r0, [r4, #0xb]
001273e8  orr        r1, r6, #2
001273ec  cmp        r0, r1
001273ee  beq        #0x127412
001273f0  ldrb       r0, [r4, #0xb]
001273f2  and        r0, r0, #0x10
001273f6  cmp        r0, #0x10
001273f8  beq        #0x127412
001273fa  cmp        r6, #0x20
001273fc  bne        #0x127408
001273fe  ldrb       r0, [r4, #0xb]
00127400  and        r0, r0, #0x20
00127404  cmp        r0, #0x20
00127406  beq        #0x127412
00127408  and        r0, r6, #2
0012740c  ldrb       r1, [r4, #0xb]
0012740e  cmp        r0, r1
00127410  bne        #0x127414
00127412  b          #0x127490
00127414  ldrh       r0, [r5]
00127416  movw       r1, #0xfeff
0012741a  cmp        r0, r1
0012741c  bne        #0x127482
0012741e  ldrb       r0, [r4, #0xb]
00127420  cmp        r0, #0xf
00127422  bne        #0x127482
00127424  adds       r1, r5, #2
00127426  mov        r0, r4
00127428  bl         #0x129034
0012742c  mov        sb, r0
0012742e  cmp.w      sb, #0
00127432  ble        #0x127482
00127434  cmp.w      sb, #0xd
00127438  bne        #0x127464
0012743a  add.w      r1, r5, #0x1c
0012743e  mov        r0, r8
00127440  bl         #0x129630
00127444  cmp        r0, #1
00127446  bne        #0x127482
00127448  movs       r1, #0x6e
0012744a  mov        r0, r8
0012744c  bl         #0x127e08
00127450  mov        r4, r0
00127452  ldrb.w     r2, [r8, #1]
00127456  movs       r1, #0
00127458  mov        r0, r4
0012745a  bl         #0x1271c4
0012745e  cmp        r0, #0
00127460  ble        #0x127482
00127462  b          #0x127490
00127464  movs       r1, #0x6e
00127466  mov        r0, r8
00127468  bl         #0x127e08
0012746c  mov        r4, r0
0012746e  ldrb.w     r2, [r8, #1]
00127472  movs       r1, #0
00127474  mov        r0, r4
00127476  bl         #0x1271c4
0012747a  cmp        r0, #0
0012747c  ble        #0x127482
0012747e  b          #0x127490
00127480  b          #0x127482
00127482  movs       r3, #0x2e
00127484  movs       r2, #0
00127486  mov        r1, r2
00127488  ldr        r0, [sp, #8]
0012748a  bl         #0x128000
0012748e  b          #0x127360
00127490  nop        
00127492  cbnz       r4, #0x1274a4
00127494  movs       r3, #0x2e
00127496  movs       r2, #0
00127498  mov        r1, r2
0012749a  ldr        r0, [sp, #8]
0012749c  bl         #0x128000
001274a0  movs       r0, #0
001274a2  b          #0x127332
001274a4  mov        r0, r8
001274a6  bl         #0x127de0
001274aa  mov        r4, r0
001274ac  movs       r3, #0
001274ae  movs       r2, #0x20
001274b0  mov        r1, r4
001274b2  ldr        r0, [sp, #0x14]
001274b4  bl         #0x128016
001274b8  movs       r3, #0x2e
001274ba  movs       r2, #0
001274bc  mov        r1, r2
001274be  ldr        r0, [sp, #8]
001274c0  bl         #0x128000
001274c4  ldr        r0, [sp, #0x14]
001274c6  b          #0x127332
001274c8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001274cc  sub        sp, #0x14
001274ce  mov        r6, r0
001274d0  mov        r4, r1
001274d2  ldr        r7, [r6, #8]
001274d4  cmp        r4, #2
001274d6  bhs        #0x1274e0
001274d8  movs       r0, #0
001274da  add        sp, #0x14
001274dc  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001274e0  ldrb       r0, [r6, #1]
001274e2  cmp        r0, #2
001274e4  bne        #0x1274fe
001274e6  ldrb       r0, [r7]
001274e8  and        r0, r0, #0x80
001274ec  cbz        r0, #0x1274fe
001274ee  ldr        r0, [r7, #0x18]
001274f0  cmp        r0, r4
001274f2  beq        #0x1274f8
001274f4  adds       r5, r4, #1
001274f6  b          #0x1274fa
001274f8  movs       r5, #0
001274fa  mov        r0, r5
001274fc  b          #0x1274da
001274fe  ldrb       r0, [r6, #1]
00127500  cmp        r0, #1
00127502  beq        #0x127512
00127504  lsl.w      sl, r4, #2
00127508  movs       r0, #0x10
0012750a  str        r0, [sp, #4]
0012750c  mvn        sb, #0xf0000000
00127510  b          #0x12751e
00127512  lsl.w      sl, r4, #1
00127516  movs       r0, #0
00127518  str        r0, [sp, #4]
0012751a  movw       sb, #0xffff
0012751e  ldr        r0, [r7, #0x14]
00127520  add.w      r0, r0, sl, lsr #9
00127524  str        r0, [sp, #0xc]
00127526  ubfx       fp, sl, #0, #9
0012752a  movs       r3, #0x2d
0012752c  movs       r2, #0
0012752e  mov        r1, r2
00127530  mov        r0, r2
00127532  bl         #0x128000
00127536  str        r0, [sp, #0x10]
00127538  ldr        r1, [r7, #4]
0012753a  ldr        r0, [sp, #0xc]
0012753c  add.w      r8, r1, r0
00127540  ldr        r0, [pc, #0x74]
00127542  ldr        r0, [r0]
00127544  cmp        r0, r8
00127546  beq        #0x127582
00127548  movs       r3, #0
0012754a  movs       r2, #1
0012754c  ldr        r1, [pc, #0x6c]
0012754e  mov        r0, r8
00127550  ldr.w      ip, [pc, #0x6c]
00127554  str        r6, [sp]
00127556  ldr.w      ip, [ip]
0012755a  blx        ip
0012755c  str        r0, [sp, #8]
0012755e  ldr        r0, [sp, #8]
00127560  cbz        r0, #0x12757c
00127562  movs       r0, #2
00127564  strb       r0, [r7, #1]
00127566  movs       r0, #0
00127568  ldr        r1, [pc, #0x4c]
0012756a  str        r0, [r1]
0012756c  movs       r3, #0x2e
0012756e  movs       r2, #0
00127570  mov        r1, r2
00127572  ldr        r0, [sp, #0x10]
00127574  bl         #0x128000
00127578  movs       r0, #0
0012757a  b          #0x1274da
0012757c  ldr        r0, [pc, #0x38]
0012757e  str.w      r8, [r0]
00127582  ldr        r0, [pc, #0x38]
00127584  add        r0, fp
00127586  ldrh       r5, [r0, #2]
00127588  ldr        r0, [sp, #4]
0012758a  lsl.w      r0, r5, r0
0012758e  bfc        r0, #0, #0x10
00127592  ldr        r1, [pc, #0x28]
00127594  ldrh.w     r1, [r1, fp]
00127598  adds       r5, r0, r1
0012759a  and.w      r5, r5, sb
0012759e  movs       r3, #0x2e
001275a0  movs       r2, #0
001275a2  mov        r1, r2
001275a4  ldr        r0, [sp, #0x10]
001275a6  bl         #0x128000
001275aa  bic        r0, sb, #7
001275ae  cmp        r0, r5
001275b0  bhi        #0x1275b4
001275b2  movs       r5, #0
001275b4  mov        r0, r5
001275b6  b          #0x1274da
001275b8  stm        r0!, {r2, r3, r5}
001275ba  movs       r2, r2
001275bc  add        r4, sp, #0xc0
001275be  movs       r2, r2
001275c0  stm        r0!, {r3, r4, r5}
001275c2  movs       r2, r2
001275c4  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001275c8  sub        sp, #0x20
001275ca  mov        r8, r0
001275cc  mov        r5, r1
001275ce  ldr.w      sb, [r8, #8]
001275d2  cmp        r5, #0
001275d4  beq        #0x12760a
001275d6  ldr        r6, [r5, #0x24]
001275d8  ldrh.w     r0, [sb, #0x10]
001275dc  lsls       r0, r0, #9
001275de  ldr        r1, [r5, #8]
001275e0  subs       r2, r0, #1
001275e2  add        r2, r1
001275e4  udiv       r7, r2, r0
001275e8  cbz        r6, #0x12760a
001275ea  ldr        r2, [r6]
001275ec  cmp        r2, r7
001275ee  blo        #0x12760a
001275f0  udiv       r2, r1, r0
001275f4  mls        r0, r0, r2, r1
001275f8  ldr        r1, [r5, #0x18]
001275fa  cmp        r0, r1
001275fc  bls        #0x127606
001275fe  ldr        r0, [r5, #0xc]
00127600  add        sp, #0x2c
00127602  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127606  movs       r0, #1
00127608  b          #0x127600
0012760a  ldrb.w     r0, [r8, #1]
0012760e  cbz        r0, #0x12768c
00127610  movs       r0, #1
00127612  str        r0, [sp, #8]
00127614  movs       r0, #0
00127616  str        r0, [sp, #0xc]
00127618  movw       r0, #0xffff
0012761c  str        r0, [sp, #0x14]
0012761e  movs       r2, #0
00127620  movs       r3, #0x2d
00127622  mov        r1, r2
00127624  mov        r0, r2
00127626  bl         #0x128000
0012762a  str        r0, [sp, #0x1c]
0012762c  mov.w      fp, #0xa00000
00127630  movs       r3, #0x12
00127632  mov.w      r2, #0x200
00127636  mov        r1, fp
00127638  ldr        r0, [pc, #0x37c]
0012763a  bl         #0x128000
0012763e  ldr        r1, [pc, #0x378]
00127640  ldr.w      sl, [pc, #0x378]
00127644  ldr        r3, [pc, #0x378]
00127646  ldrb.w     r2, [sl]
0012764a  add.w      r0, r1, r2, lsl #2
0012764e  add.w      r0, r0, #0x1d0
00127652  ldr        r4, [r0]
00127654  str        r4, [r3]
00127656  ldr        r3, [pc, #0x36c]
00127658  ldr        r4, [r0, #0xc]
0012765a  str        r4, [r3]
0012765c  ldr        r3, [pc, #0x368]
0012765e  ldr        r4, [r0, #0x18]
00127660  str        r4, [r3]
00127662  add.w      r1, r1, r2, lsl #1
00127666  ldr        r2, [pc, #0x364]
00127668  ldrh.w     r3, [r1, #0x1ca]
0012766c  strh       r3, [r2]
0012766e  ldr        r2, [pc, #0x360]
00127670  ldrh       r0, [r0, #0x24]
00127672  strh       r0, [r2]
00127674  movs       r4, #0
00127676  strh.w     r4, [r1, #0x1c4]
0012767a  movs       r3, #0x13
0012767c  movs       r2, #0
0012767e  mov        r1, fp
00127680  ldr        r0, [pc, #0x334]
00127682  bl         #0x128000
00127686  ldr        r0, [pc, #0x34c]
00127688  str        r4, [r0]
0012768a  b          #0x12768e
0012768c  b          #0x1276b0
0012768e  ldr        r1, [pc, #0x348]
00127690  movs       r0, #1
00127692  strb       r0, [r1]
00127694  ldr        r0, [pc, #0x344]
00127696  str        r4, [r0]
00127698  movs       r2, #0
0012769a  movs       r3, #0x2e
0012769c  mov        r1, r2
0012769e  ldr        r0, [sp, #0x1c]
001276a0  bl         #0x128000
001276a4  ldrb.w     r0, [sl]
001276a8  cbz        r0, #0x1276c0
001276aa  cmp        r0, #1
001276ac  beq        #0x1276c6
001276ae  b          #0x1276ca
001276b0  movs       r0, #2
001276b2  str        r0, [sp, #8]
001276b4  movs       r0, #0x10
001276b6  str        r0, [sp, #0xc]
001276b8  mvn        r0, #0xf0000000
001276bc  str        r0, [sp, #0x14]
001276be  b          #0x12761e
001276c0  ldr        r1, [pc, #0x31c]
001276c2  str        r1, [sp, #0x10]
001276c4  b          #0x1276ca
001276c6  ldr        r1, [pc, #0x31c]
001276c8  str        r1, [sp, #0x10]
001276ca  cbz        r0, #0x1276d0
001276cc  cmp        r0, #1
001276ce  bne        #0x1276de
001276d0  movs       r3, #0x12
001276d2  mov.w      r2, #0x200
001276d6  ldr        r0, [pc, #0x310]
001276d8  ldr        r1, [sp, #0x10]
001276da  bl         #0x128000
001276de  mov.w      sl, #1
001276e2  cbz        r5, #0x1276fc
001276e4  cbz        r6, #0x1276fc
001276e6  ldr        r2, [r6]
001276e8  cbz        r2, #0x1276fc
001276ea  subs       r2, r2, #1
001276ec  mov        r0, r8
001276ee  ldr        r1, [r5, #4]
001276f0  bl         #0x127db4
001276f4  mov        r4, r0
001276f6  mov.w      sl, #0
001276fa  b          #0x127720
001276fc  mov        r0, r8
001276fe  bl         #0x127af4
00127702  mov        r4, r0
00127704  movs       r0, r4
00127706  beq        #0x127712
00127708  cbz        r5, #0x127716
0012770a  ldr        r0, [r5, #4]
0012770c  cbz        r0, #0x127716
0012770e  cmp        r0, r4
00127710  beq        #0x127716
00127712  movs       r0, #0
00127714  b          #0x127600
00127716  cbnz       r5, #0x127720
00127718  mov        r1, r4
0012771a  mov        r0, r8
0012771c  bl         #0x128ce8
00127720  str        r4, [sp, #0x18]
00127722  cbz        r5, #0x127732
00127724  ldr        r0, [r5, #4]
00127726  cbnz       r0, #0x127732
00127728  ldrb       r0, [r5]
0012772a  cmp        r0, #4
0012772c  bne        #0x127732
0012772e  ldr        r0, [sp, #0x18]
00127730  str        r0, [r5, #4]
00127732  cbz        r5, #0x12773e
00127734  cbz        r6, #0x12773e
00127736  ldr        r0, [r6]
00127738  sub.w      fp, r7, r0
0012773c  b          #0x127742
0012773e  ldr.w      fp, [sp, #0x28]
00127742  cmp.w      fp, #0
00127746  beq        #0x127844
00127748  ldr        r0, [pc, #0x274]
0012774a  ldr        r1, [r0]
0012774c  sub.w      r0, fp, #1
00127750  cmp        r1, r0
00127752  bhs        #0x127844
00127754  movs       r0, #0
00127756  b          #0x127600
00127758  movs       r2, #0
0012775a  movs       r3, #0x2d
0012775c  mov        r1, r2
0012775e  mov        r0, r2
00127760  bl         #0x128000
00127764  str        r0, [sp, #0x1c]
00127766  ldr        r0, [sp, #8]
00127768  lsls       r4, r0
0012776a  ldr.w      r0, [sb, #0x14]
0012776e  add.w      r0, r0, r4, lsr #9
00127772  ubfx       r6, r4, #0, #9
00127776  ldr.w      r1, [sb, #4]
0012777a  adds       r7, r1, r0
0012777c  ldr        r0, [pc, #0x254]
0012777e  ldr        r0, [r0]
00127780  cmp        r0, r7
00127782  beq        #0x12779a
00127784  ldr        r4, [pc, #0x264]
00127786  str.w      r8, [sp]
0012778a  movs       r3, #0
0012778c  ldr        r4, [r4]
0012778e  movs       r2, #1
00127790  ldr        r1, [pc, #0x224]
00127792  mov        r0, r7
00127794  blx        r4
00127796  ldr        r0, [pc, #0x23c]
00127798  str        r7, [r0]
0012779a  movs       r0, #0
0012779c  cmp.w      r6, #0x1fe
001277a0  bhs        #0x1277a8
001277a2  ldr        r0, [pc, #0x214]
001277a4  add        r0, r6
001277a6  ldrh       r0, [r0, #2]
001277a8  cmp.w      r6, #0x1fe
001277ac  bhi        #0x1277c0
001277ae  ldr        r1, [sp, #0xc]
001277b0  lsls       r0, r1
001277b2  lsrs       r1, r0, #0x10
001277b4  ldr        r0, [pc, #0x200]
001277b6  lsls       r1, r1, #0x10
001277b8  ldrh       r0, [r0, r6]
001277ba  add        r0, r1
001277bc  ldr        r1, [sp, #0x14]
001277be  ands       r0, r1
001277c0  cbz        r0, #0x1277dc
001277c2  ldr        r1, [sp, #0x14]
001277c4  bic        r1, r1, #7
001277c8  cmp        r1, r0
001277ca  bls        #0x1277dc
001277cc  movs       r2, #0
001277ce  movs       r3, #0x2e
001277d0  mov        r1, r2
001277d2  ldr        r0, [sp, #0x1c]
001277d4  bl         #0x128000
001277d8  movs       r0, #0
001277da  b          #0x127600
001277dc  mov        r0, r8
001277de  bl         #0x127af4
001277e2  mov        r4, r0
001277e4  movs       r0, r4
001277e6  beq        #0x12780e
001277e8  ldr        r0, [pc, #0x1e8]
001277ea  ldr        r0, [r0]
001277ec  cmp        r0, r7
001277ee  beq        #0x12780a
001277f0  ldr.w      ip, [pc, #0x1f8]
001277f4  str.w      r8, [sp]
001277f8  movs       r3, #0
001277fa  ldr.w      ip, [ip]
001277fe  movs       r2, #1
00127800  ldr        r1, [pc, #0x1b4]
00127802  mov        r0, r7
00127804  blx        ip
00127806  ldr        r0, [pc, #0x1cc]
00127808  str        r7, [r0]
0012780a  cbz        r5, #0x12781e
0012780c  b          #0x127826
0012780e  movs       r2, #0
00127810  movs       r3, #0x2e
00127812  mov        r1, r2
00127814  ldr        r0, [sp, #0x1c]
00127816  bl         #0x128000
0012781a  movs       r0, #0
0012781c  b          #0x127600
0012781e  mov        r1, r4
00127820  mov        r0, r8
00127822  bl         #0x128ce8
00127826  ldr        r0, [pc, #0x1c8]
00127828  ldrh       r0, [r0]
0012782a  cbz        r0, #0x12786a
0012782c  ldr.w      r1, [sb, #0x2c]
00127830  cmp        r1, r4
00127832  bhi        #0x12786a
00127834  subs       r1, r4, r1
00127836  udiv       r2, r1, r0
0012783a  cmp.w      r2, #0x1000
0012783e  bhs        #0x12786a
00127840  lsls       r2, r0, #3
00127842  b          #0x127846
00127844  b          #0x1278ae
00127846  udiv       ip, r1, r2
0012784a  udiv       r0, r1, r0
0012784e  ldr.w      lr, [pc, #0x198]
00127852  udiv       r1, r1, r2
00127856  ldrb.w     r3, [lr, ip]
0012785a  and        ip, r0, #7
0012785e  movs       r0, #0x80
00127860  lsr.w      r0, r0, ip
00127864  bics       r3, r0
00127866  strb.w     r3, [lr, r1]
0012786a  mov.w      r1, #0x1fe
0012786e  cmp        r6, r1
00127870  bhi        #0x127876
00127872  ldr        r0, [pc, #0x144]
00127874  strh       r4, [r0, r6]
00127876  ldrb.w     r0, [r8, #1]
0012787a  cbnz       r0, #0x127888
0012787c  cmp        r6, r1
0012787e  bhs        #0x127888
00127880  ldr        r0, [pc, #0x134]
00127882  lsrs       r1, r4, #0x10
00127884  add        r0, r6
00127886  strh       r1, [r0, #2]
00127888  ldr        r6, [pc, #0x160]
0012788a  str.w      r8, [sp]
0012788e  movs       r3, #1
00127890  ldr        r6, [r6]
00127892  mov        r2, r3
00127894  ldr        r1, [pc, #0x120]
00127896  mov        r0, r7
00127898  blx        r6
0012789a  ldr        r0, [pc, #0x138]
0012789c  str        r7, [r0]
0012789e  movs       r2, #0
001278a0  movs       r3, #0x2e
001278a2  mov        r1, r2
001278a4  ldr        r0, [sp, #0x1c]
001278a6  bl         #0x128000
001278aa  add.w      sl, sl, #1
001278ae  cmp        sl, fp
001278b0  blo.w      #0x127758
001278b4  mov        r1, r4
001278b6  mov        r0, r8
001278b8  ldr        r2, [sp, #0x14]
001278ba  bl         #0x127a30
001278be  ldr        r0, [pc, #0x130]
001278c0  ldrh       r0, [r0]
001278c2  cbz        r0, #0x1278f6
001278c4  ldr.w      r1, [sb, #0x2c]
001278c8  cmp        r1, r4
001278ca  bhi        #0x1278f6
001278cc  subs       r1, r4, r1
001278ce  udiv       r2, r1, r0
001278d2  cmp.w      r2, #0x1000
001278d6  bhs        #0x1278f6
001278d8  lsls       r2, r0, #3
001278da  udiv       r3, r1, r2
001278de  udiv       r0, r1, r0
001278e2  ldr        r4, [pc, #0x104]
001278e4  and        r6, r0, #7
001278e8  movs       r0, #0x80
001278ea  ldrb       r3, [r4, r3]
001278ec  lsrs       r0, r6
001278ee  bics       r3, r0
001278f0  udiv       r0, r1, r2
001278f4  strb       r3, [r4, r0]
001278f6  cbnz       r5, #0x127908
001278f8  ldr        r0, [sp, #0x28]
001278fa  cbz        r0, #0x127908
001278fc  ldr.w      r1, [sb, #0x7c]
00127900  mov        r0, r8
00127902  ldr        r2, [sp, #0x18]
00127904  bl         #0x127a30
00127908  ldr        r4, [pc, #0xb0]
0012790a  ldrb       r0, [r4]
0012790c  cbz        r0, #0x127912
0012790e  cmp        r0, #1
00127910  bne        #0x12791e
00127912  movs       r3, #0x13
00127914  movs       r2, #0
00127916  ldr        r0, [pc, #0xd0]
00127918  ldr        r1, [sp, #0x10]
0012791a  bl         #0x128000
0012791e  movs       r2, #0
00127920  movs       r3, #0x2d
00127922  mov        r1, r2
00127924  mov        r0, r2
00127926  bl         #0x128000
0012792a  mov        r6, r0
0012792c  mov.w      r5, #0xa00000
00127930  movs       r3, #0x12
00127932  mov.w      r2, #0x200
00127936  mov        r1, r5
00127938  ldr        r0, [pc, #0x7c]
0012793a  bl         #0x128000
0012793e  ldr        r2, [pc, #0x78]
00127940  ldr        r0, [pc, #0x7c]
00127942  ldrb       r1, [r4]
00127944  add.w      r1, r2, r1, lsl #2
00127948  ldr        r0, [r0]
0012794a  str.w      r0, [r1, #0x1d0]
0012794e  ldr        r0, [pc, #0x74]
00127950  ldr        r1, [r0]
00127952  ldrb       r0, [r4]
00127954  add.w      r0, r2, r0, lsl #2
00127958  str.w      r1, [r0, #0x1dc]
0012795c  ldr        r0, [pc, #0x68]
0012795e  ldrb       r1, [r4]
00127960  add.w      r1, r2, r1, lsl #2
00127964  ldr        r0, [r0]
00127966  str.w      r0, [r1, #0x1e8]
0012796a  ldr        r0, [pc, #0x60]
0012796c  ldrb       r1, [r4]
0012796e  add.w      r1, r2, r1, lsl #1
00127972  ldrh       r0, [r0]
00127974  strh.w     r0, [r1, #0x1ca]
00127978  ldr        r0, [pc, #0x54]
0012797a  ldrb       r1, [r4]
0012797c  add.w      r1, r2, r1, lsl #2
00127980  ldrh       r0, [r0]
00127982  str.w      r0, [r1, #0x1f4]
00127986  ldrb       r1, [r4]
00127988  movw       r0, #0x1234
0012798c  add.w      r1, r2, r1, lsl #1
00127990  strh.w     r0, [r1, #0x1c4]
00127994  movs       r3, #0x13
00127996  movs       r2, #0
00127998  mov        r1, r5
0012799a  ldr        r0, [pc, #0x1c]
0012799c  bl         #0x128000
001279a0  ldr        r1, [pc, #0x30]
001279a2  movs       r0, #0
001279a4  str        r0, [r1]
001279a6  movs       r2, #0
001279a8  movs       r3, #0x2e
001279aa  mov        r1, r2
001279ac  mov        r0, r6
001279ae  bl         #0x128000
001279b2  ldr        r0, [sp, #0x18]
001279b4  b          #0x127600
001279b6  movs       r0, r0
001279b8  add        r4, sp, #0xc0
001279ba  movs       r2, r2
001279bc  stm        r0!, {r1, r4, r5}
001279be  movs       r2, r2
001279c0  stm        r0!, {r2, r3}
001279c2  movs       r2, r2
001279c4  stm        r0!, {r2, r3, r4}
001279c6  movs       r2, r2
001279c8  stm        r0!, {r2}
001279ca  movs       r2, r2
001279cc  stm        r0!, {r4}
001279ce  movs       r2, r2
001279d0  stm        r0!, {r6}
001279d2  movs       r2, r2
001279d4  stm        r0!, {r2, r3, r5}
001279d6  movs       r2, r2
001279d8  stm        r0!, {r0, r4, r5}
001279da  movs       r2, r2
001279dc  stm        r0!, {r3}
001279de  movs       r2, r2
001279e0  subs       r0, r0, r0
001279e2  lsls       r0, r4, #2
001279e4  adds       r0, r0, #0
001279e6  lsls       r0, r4, #2
001279e8  pop        {r4, r6, r7, pc}
001279ea  movs       r2, r2
001279ec  stm        r0!, {r3, r4, r5}
001279ee  movs       r2, r2
001279f0  stm        r0!, {r2, r3, r4, r5}
001279f2  movs       r2, r2
001279f4  push       {r4, lr}
001279f6  ldr        r2, [r1]
001279f8  str        r2, [r0, #0x7c]
001279fa  ldr        r2, [r1, #4]
001279fc  str.w      r2, [r0, #0x80]
00127a00  ldrb.w     r4, [r0, #0x78]
00127a04  add.w      r2, r0, #0x30
00127a08  add.w      r2, r2, r4, lsl #3
00127a0c  ldr        r3, [r1, #8]
00127a0e  str        r3, [r2, #4]
00127a10  pop        {r4, pc}
00127a12  ldr        r2, [r0, #0x7c]
00127a14  str        r2, [r1]
00127a16  ldr.w      r2, [r0, #0x80]
00127a1a  str        r2, [r1, #4]
00127a1c  ldrb.w     r3, [r0, #0x78]
00127a20  add.w      r2, r0, #0x30
00127a24  add.w      r2, r2, r3, lsl #3
00127a28  ldr        r2, [r2, #4]
00127a2a  str        r2, [r1, #8]
00127a2c  bx         lr
00127a2e  movs       r0, r0
00127a30  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00127a34  mov        r4, r0
00127a36  mov        r7, r1
00127a38  mov        sl, r2
00127a3a  ldr        r6, [r4, #8]
00127a3c  ldr        r0, [r6, #0x30]
00127a3e  cmp        r0, r7
00127a40  bls        #0x127a48
00127a42  movs       r0, #0
00127a44  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00127a48  ldrb       r0, [r4, #1]
00127a4a  cbz        r0, #0x127aae
00127a4c  movs       r5, #1
00127a4e  movw       r8, #0xffff
00127a52  movs       r2, #0
00127a54  movs       r3, #0x2d
00127a56  mov        r1, r2
00127a58  mov        r0, r2
00127a5a  bl         #0x128000
00127a5e  str        r0, [sp, #4]
00127a60  lsl.w      r0, r7, r5
00127a64  ldr        r1, [r6, #0x14]
00127a66  add.w      r1, r1, r0, lsr #9
00127a6a  ubfx       r5, r0, #0, #9
00127a6e  ldr        r0, [r6, #4]
00127a70  adds       r6, r0, r1
00127a72  ldr.w      sb, [pc, #0x74]
00127a76  ldr.w      fp, [pc, #0x74]
00127a7a  ldr.w      r0, [sb]
00127a7e  cmp        r0, r6
00127a80  beq        #0x127a96
00127a82  str        r4, [sp]
00127a84  movs       r3, #0
00127a86  ldr.w      ip, [fp]
00127a8a  movs       r2, #1
00127a8c  ldr        r1, [pc, #0x60]
00127a8e  mov        r0, r6
00127a90  blx        ip
00127a92  str.w      r6, [sb]
00127a96  and.w      sl, sl, r8
00127a9a  mov.w      r1, #0x1fe
00127a9e  ldr        r0, [pc, #0x50]
00127aa0  cmp        r5, r1
00127aa2  bhi        #0x127aa8
00127aa4  strh.w     sl, [r0, r5]
00127aa8  ldrb       r2, [r4, #1]
00127aaa  cbz        r2, #0x127ab8
00127aac  b          #0x127ac4
00127aae  b          #0x127ab0
00127ab0  movs       r5, #2
00127ab2  mvn        r8, #0xf0000000
00127ab6  b          #0x127a52
00127ab8  cmp        r5, r1
00127aba  bhs        #0x127ac4
00127abc  add        r0, r5
00127abe  lsr.w      r1, sl, #0x10
00127ac2  strh       r1, [r0, #2]
00127ac4  str        r4, [sp]
00127ac6  movs       r3, #1
00127ac8  ldr.w      r4, [fp]
00127acc  mov        r2, r3
00127ace  ldr        r1, [pc, #0x20]
00127ad0  mov        r0, r6
00127ad2  blx        r4
00127ad4  str.w      r6, [sb]
00127ad8  movs       r2, #0
00127ada  movs       r3, #0x2e
00127adc  mov        r1, r2
00127ade  ldr        r0, [sp, #4]
00127ae0  bl         #0x128000
00127ae4  mov        r0, r7
00127ae6  b          #0x127a44
00127ae8  stm        r0!, {r2, r3, r5}
00127aea  movs       r2, r2
00127aec  stm        r0!, {r3, r4, r5}
00127aee  movs       r2, r2
00127af0  add        r4, sp, #0xc0
00127af2  movs       r2, r2
00127af4  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00127af8  mov        r5, r0
00127afa  ldr        r4, [r5, #8]
00127afc  ldr        r0, [pc, #0x264]
00127afe  ldrb       r0, [r0]
00127b00  cmp        r0, #1
00127b02  bne        #0x127b0a
00127b04  mov        r0, r5
00127b06  bl         #0x12802c
00127b0a  ldr        r0, [pc, #0x25c]
00127b0c  ldr        r0, [r0]
00127b0e  cbz        r0, #0x127b1a
00127b10  ldr        r6, [pc, #0x258]
00127b12  ldr        r0, [r4, #0xc]
00127b14  ldr        r1, [r6]
00127b16  cmp        r0, r1
00127b18  bhs        #0x127b20
00127b1a  movs       r0, #0
00127b1c  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00127b20  ldr        r0, [pc, #0x24c]
00127b22  ldrb       r0, [r0]
00127b24  cbz        r0, #0x127b40
00127b26  ldr        r0, [pc, #0x24c]
00127b28  str        r0, [sp, #4]
00127b2a  ldr.w      r8, [pc, #0x24c]
00127b2e  ldr.w      sl, [pc, #0x24c]
00127b32  ldrh.w     r0, [r8]
00127b36  cmp        r0, #1
00127b38  beq        #0x127b46
00127b3a  cmp        r0, #3
00127b3c  beq        #0x127b46
00127b3e  b          #0x127be2
00127b40  ldr        r0, [pc, #0x23c]
00127b42  str        r0, [sp, #4]
00127b44  b          #0x127b2a
00127b46  ldr        r7, [pc, #0x23c]
00127b48  cmp        r0, #1
00127b4a  bne        #0x127bda
00127b4c  movs       r2, #0
00127b4e  movs       r3, #0x2d
00127b50  mov        r1, r2
00127b52  mov        r0, r2
00127b54  bl         #0x128000
00127b58  str        r0, [sp, #8]
00127b5a  movs       r3, #0x12
00127b5c  mov.w      r2, #0x200
00127b60  ldr        r0, [pc, #0x224]
00127b62  ldr        r1, [sp, #4]
00127b64  bl         #0x128000
00127b68  ldr        r0, [pc, #0x224]
00127b6a  ldr.w      sb, [pc, #0x220]
00127b6e  mov.w      fp, #0x1000
00127b72  ldr.w      lr, [pc, #0x214]
00127b76  ldrh       r2, [r0]
00127b78  ldr        r3, [r7]
00127b7a  b          #0x127ba2
00127b7c  add.w      r1, lr, r0, lsr #3
00127b80  and        ip, r0, #7
00127b84  ldrb       r1, [r1]
00127b86  lsl.w      r1, r1, ip
00127b8a  lsls       r1, r1, #0x18
00127b8c  bpl        #0x127b9c
00127b8e  ldr        r1, [r4, #0x2c]
00127b90  mla        r1, r0, r2, r1
00127b94  cmp        r1, r3
00127b96  blo        #0x127b9c
00127b98  str        r1, [r7]
00127b9a  b          #0x127baa
00127b9c  adds       r0, r0, #1
00127b9e  strh.w     r0, [sb]
00127ba2  ldrh.w     r0, [sb]
00127ba6  cmp        r0, fp
00127ba8  blo        #0x127b7c
00127baa  movs       r2, #0
00127bac  movs       r3, #0x2e
00127bae  mov        r1, r2
00127bb0  ldr        r0, [sp, #8]
00127bb2  bl         #0x128000
00127bb6  ldrh.w     r0, [sb]
00127bba  cmp        r0, fp
00127bbc  blo        #0x127c44
00127bbe  movs       r0, #4
00127bc0  strh.w     r0, [r8]
00127bc4  movs       r0, #0
00127bc6  str        r0, [r6]
00127bc8  ldr        r1, [pc, #0x1c8]
00127bca  strh       r0, [r1]
00127bcc  ldr        r1, [pc, #0x1c8]
00127bce  movs       r2, #1
00127bd0  strb       r2, [r1]
00127bd2  str.w      r0, [sl]
00127bd6  ldr        r1, [pc, #0x1c4]
00127bd8  str        r0, [r1]
00127bda  ldrh.w     r0, [r8]
00127bde  cmp        r0, #3
00127be0  beq        #0x127c58
00127be2  ldrb       r0, [r5, #1]
00127be4  cbz        r0, #0x127c56
00127be6  movs       r7, #1
00127be8  ldr.w      r8, [pc, #0x1ac]
00127bec  ldrb.w     r0, [r8]
00127bf0  cbz        r0, #0x127c16
00127bf2  ldr        r0, [pc, #0x17c]
00127bf4  ldr.w      r1, [sl]
00127bf8  movs       r3, #0x12
00127bfa  ldrb       r0, [r0]
00127bfc  lsrs       r1, r1, #8
00127bfe  lsls       r0, r0, #0xb
00127c00  add.w      r0, r0, r1, lsl #5
00127c04  ldr        r1, [pc, #0x198]
00127c06  movs       r2, #0x20
00127c08  add        r1, r0
00127c0a  ldr        r0, [pc, #0x198]
00127c0c  bl         #0x128000
00127c10  movs       r0, #0
00127c12  strb.w     r0, [r8]
00127c16  ldr.w      sl, [pc, #0x190]
00127c1a  mov.w      r8, #0
00127c1e  ldr        r0, [pc, #0x15c]
00127c20  ldr        r1, [pc, #0x180]
00127c22  ldrb       r0, [r0]
00127c24  ubfx       r2, r0, #3, #5
00127c28  and        r0, r0, #7
00127c2c  ldrb       r1, [r1, r2]
00127c2e  lsls       r1, r0
00127c30  lsls       r0, r1, #0x18
00127c32  bmi        #0x127c80
00127c34  ldr        r0, [pc, #0x174]
00127c36  ldr        r1, [r6]
00127c38  ldr        r0, [r0]
00127c3a  add        r0, r1
00127c3c  str        r0, [r6]
00127c3e  bl         #0x12898c
00127c42  b          #0x127d56
00127c44  movs       r0, #3
00127c46  strh.w     r0, [r8]
00127c4a  ldr        r1, [pc, #0x11c]
00127c4c  ldr        r0, [r1]
00127c4e  subs       r0, r0, #1
00127c50  str        r0, [r1]
00127c52  ldr        r0, [r7]
00127c54  b          #0x127b1c
00127c56  b          #0x127c7c
00127c58  ldr        r0, [r7]
00127c5a  adds       r0, r0, #1
00127c5c  str        r0, [r7]
00127c5e  ldr        r1, [r4, #0x2c]
00127c60  subs       r0, r0, r1
00127c62  adds       r0, r0, #1
00127c64  bl         #0x123cfc
00127c68  cbnz       r0, #0x127c70
00127c6a  movs       r0, #1
00127c6c  strh.w     r0, [r8]
00127c70  ldr        r1, [pc, #0xf4]
00127c72  ldr        r0, [r1]
00127c74  subs       r0, r0, #1
00127c76  str        r0, [r1]
00127c78  ldr        r0, [r7]
00127c7a  b          #0x127b1c
00127c7c  movs       r7, #2
00127c7e  b          #0x127be8
00127c80  ldr        r1, [r4, #0x14]
00127c82  ldr        r0, [r4, #4]
00127c84  add        r0, r1
00127c86  ldr        r1, [r6]
00127c88  add.w      sb, r0, r1
00127c8c  movs       r2, #0
00127c8e  movs       r3, #0x2d
00127c90  mov        r1, r2
00127c92  mov        r0, r2
00127c94  bl         #0x128000
00127c98  str        r0, [sp, #8]
00127c9a  ldr.w      fp, [pc, #0x100]
00127c9e  ldr.w      r0, [fp]
00127ca2  cmp        r0, sb
00127ca4  beq        #0x127cbe
00127ca6  ldr.w      ip, [pc, #0x108]
00127caa  str        r5, [sp]
00127cac  movs       r3, #0
00127cae  ldr.w      ip, [ip]
00127cb2  movs       r2, #1
00127cb4  ldr        r1, [pc, #0xf0]
00127cb6  mov        r0, sb
00127cb8  blx        ip
00127cba  str.w      sb, [fp]
00127cbe  mov.w      r2, #0x200
00127cc2  ldr.w      fp, [pc, #0xd0]
00127cc6  ldr        r3, [r6]
00127cc8  b          #0x127ce4
00127cca  ldrb       r1, [r5, #1]
00127ccc  cbz        r1, #0x127d00
00127cce  ldrh.w     r1, [sl, r0]
00127cd2  add.w      sb, r0, r3, lsl #9
00127cd6  lsr.w      sb, sb, r7
00127cda  add.w      r0, r0, r7, lsl #1
00127cde  strh.w     r0, [fp]
00127ce2  cbz        r1, #0x127d06
00127ce4  ldrh.w     r0, [fp]
00127ce8  cmp        r0, r2
00127cea  blo        #0x127cca
00127cec  movs       r2, #0
00127cee  movs       r3, #0x2e
00127cf0  mov        r1, r2
00127cf2  ldr        r0, [sp, #8]
00127cf4  bl         #0x128000
00127cf8  cmp.w      r8, #0
00127cfc  beq        #0x127d34
00127cfe  b          #0x127d40
00127d00  ldr.w      r1, [sl, r0]
00127d04  b          #0x127cd2
00127d06  ldr        r0, [r4, #0x2c]
00127d08  mov        r2, r7
00127d0a  sub.w      r0, sb, r0
00127d0e  ldr        r1, [sp, #4]
00127d10  bl         #0x123de8
00127d14  mov        r8, r0
00127d16  cmp.w      r8, #1
00127d1a  beq        #0x127cec
00127d1c  ldr        r1, [pc, #0x48]
00127d1e  ldr        r0, [r1]
00127d20  subs       r0, r0, #1
00127d22  str        r0, [r1]
00127d24  movs       r2, #0
00127d26  movs       r3, #0x2e
00127d28  mov        r1, r2
00127d2a  ldr        r0, [sp, #8]
00127d2c  bl         #0x128000
00127d30  mov        r0, sb
00127d32  b          #0x127b1c
00127d34  movs       r0, #0
00127d36  strh.w     r0, [fp]
00127d3a  ldr        r0, [r6]
00127d3c  adds       r0, r0, #1
00127d3e  str        r0, [r6]
00127d40  ldr        r0, [pc, #0x68]
00127d42  ldr        r0, [r0]
00127d44  cbz        r0, #0x127d56
00127d46  ldr        r1, [r6]
00127d48  udiv       r2, r1, r0
00127d4c  mls        r0, r0, r2, r1
00127d50  cbnz       r0, #0x127d56
00127d52  bl         #0x12898c
00127d56  ldr        r0, [r4, #0xc]
00127d58  ldr        r1, [r6]
00127d5a  cmp        r0, r1
00127d5c  bhi.w      #0x127c1a
00127d60  movs       r0, #0
00127d62  b          #0x127b1c
00127d64  stm        r0!, {r4, r5}
00127d66  movs       r2, r2
00127d68  stm        r0!, {r2, r3}
00127d6a  movs       r2, r2
00127d6c  stm        r0!, {r2, r3, r4}
00127d6e  movs       r2, r2
00127d70  stm        r0!, {r1, r4, r5}
00127d72  movs       r2, r2
00127d74  adds       r0, r0, #0
00127d76  lsls       r0, r4, #2
00127d78  stm        r0!, {r1, r2, r3, r4, r5}
00127d7a  movs       r2, r2
00127d7c  stm        r0!, {r2}
00127d7e  movs       r2, r2
00127d80  subs       r0, r0, r0
00127d82  lsls       r0, r4, #2
00127d84  stm        r0!, {r3}
00127d86  movs       r2, r2
00127d88  stm        r0!, {r7}
00127d8a  movs       r2, r2
00127d8c  stm        r0!, {r6}
00127d8e  movs       r2, r2
00127d90  stm        r0!, {r2, r3, r4, r5}
00127d92  movs       r2, r2
00127d94  stm        r0!, {r4}
00127d96  movs       r2, r2
00127d98  stm        r0!, {r0, r4, r5}
00127d9a  movs       r2, r2
00127d9c  stm        r0!, {r2, r3, r5}
00127d9e  movs       r2, r2
00127da0  lsls       r0, r0, #8
00127da2  lsls       r0, r4, #2
00127da4  hint       #0xd
00127da6  movs       r2, r2
00127da8  add        r4, sp, #0xc0
00127daa  movs       r2, r2
00127dac  .data      ; 00c0
00127dae  movs       r2, r2
00127db0  stm        r0!, {r3, r4, r5}
00127db2  movs       r2, r2
00127db4  push.w     {r4, r5, r6, r7, r8, lr}
00127db8  mov        r8, r0
00127dba  mov        r5, r1
00127dbc  mov        r6, r2
00127dbe  mov        r4, r5
00127dc0  movs       r7, #0
00127dc2  b          #0x127dd8
00127dc4  mov        r1, r4
00127dc6  mov        r0, r8
00127dc8  bl         #0x1274c8
00127dcc  mov        r4, r0
00127dce  cbnz       r4, #0x127dd6
00127dd0  movs       r0, #0
00127dd2  pop.w      {r4, r5, r6, r7, r8, pc}
00127dd6  adds       r7, r7, #1
00127dd8  cmp        r7, r6
00127dda  blo        #0x127dc4
00127ddc  mov        r0, r4
00127dde  b          #0x127dd2
00127de0  push       {r4, r5, r6, lr}
00127de2  mov        r4, r0
00127de4  ldr        r5, [r4, #8]
00127de6  movs       r1, #0
00127de8  mov        r0, r4
00127dea  bl         #0x12723c
00127dee  cmp        r0, #0
00127df0  ble        #0x127e00
00127df2  ldrh.w     r0, [r5, #0x80]
00127df6  ubfx       r0, r0, #0, #9
00127dfa  ldr        r1, [pc, #8]
00127dfc  add        r0, r1
00127dfe  pop        {r4, r5, r6, pc}
00127e00  movs       r0, #0
00127e02  b          #0x127dfe
00127e04  cbnz       r0, #0x127e3c
00127e06  movs       r2, r2
00127e08  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00127e0c  mov        sl, r0
00127e0e  mov        sb, r1
00127e10  ldr.w      r4, [sl, #8]
00127e14  ldrb.w     r1, [r4, #0x78]
00127e18  add.w      r0, r4, #0x30
00127e1c  ldr.w      r0, [r0, r1, lsl #3]
00127e20  cmp        r0, #1
00127e22  bne        #0x127e2a
00127e24  ldrh.w     r8, [r4, #0x20]
00127e28  b          #0x127e2e
00127e2a  ldrh.w     r8, [r4, #0x10]
00127e2e  cmp.w      sb, #0x6e
00127e32  bne        #0x127e3a
00127e34  movs       r5, #0x20
00127e36  movs       r7, #1
00127e38  b          #0x127e40
00127e3a  mvn        r5, #0x1f
00127e3e  movs       r7, #0
00127e40  mul        r1, r5, r7
00127e44  mul        r0, r7, r8
00127e48  rsb        r0, r1, r0, lsl #9
00127e4c  ldr.w      r1, [r4, #0x80]
00127e50  cmp        r0, r1
00127e52  bne        #0x127eb0
00127e54  cmp.w      sb, #0x6e
00127e58  bne        #0x127e88
00127e5a  mov        r0, sl
00127e5c  ldr        r1, [r4, #0x7c]
00127e5e  bl         #0x1274c8
00127e62  mov        r6, r0
00127e64  ldrb.w     r1, [r4, #0x78]
00127e68  add.w      r0, r4, #0x30
00127e6c  add.w      r0, r0, r1, lsl #3
00127e70  ldr        r0, [r0, #4]
00127e72  adds       r1, r0, r5
00127e74  ldrb.w     r2, [r4, #0x78]
00127e78  add.w      r0, r4, #0x30
00127e7c  add.w      r0, r0, r2, lsl #3
00127e80  str        r1, [r0, #4]
00127e82  movs       r5, #0
00127e84  movs       r7, #0
00127e86  b          #0x127e98
00127e88  mov        r0, sl
00127e8a  ldr        r1, [r4, #0x7c]
00127e8c  bl         #0x129f5c
00127e90  mov        r6, r0
00127e92  mvn        r5, #0x1f
00127e96  movs       r7, #1
00127e98  cbnz       r6, #0x127ea0
00127e9a  movs       r0, #0
00127e9c  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00127ea0  str        r6, [r4, #0x7c]
00127ea2  mul        r0, r7, r8
00127ea6  add.w      r0, r5, r0, lsl #9
00127eaa  str.w      r0, [r4, #0x80]
00127eae  b          #0x127ec0
00127eb0  adds       r4, #0x80
00127eb2  ldrb       r0, [r4, #4]
00127eb4  add        r0, r5
00127eb6  sxtb       r5, r0
00127eb8  ldr        r0, [r4]
00127eba  add        r0, r5
00127ebc  str        r0, [r4], #-0x80
00127ec0  ldrb.w     r1, [r4, #0x78]
00127ec4  add.w      r0, r4, #0x30
00127ec8  add.w      r0, r0, r1, lsl #3
00127ecc  ldr        r0, [r0, #4]
00127ece  adds       r1, r0, r5
00127ed0  ldrb.w     r2, [r4, #0x78]
00127ed4  add.w      r0, r4, #0x30
00127ed8  add.w      r0, r0, r2, lsl #3
00127edc  str        r1, [r0, #4]
00127ede  movs       r0, #0
00127ee0  strb.w     r0, [r4, #0x84]
00127ee4  mov        r0, sl
00127ee6  bl         #0x127de0
00127eea  b          #0x127e9c
00127eec  push       {r4, r5, r6, lr}
00127eee  mov        r5, r0
00127ef0  mov        r6, r1
00127ef2  mov        r0, r5
00127ef4  bl         #0x127de0
00127ef8  mov        r4, r0
00127efa  cbnz       r4, #0x127f00
00127efc  movs       r0, #0
00127efe  pop        {r4, r5, r6, pc}
00127f00  movs       r3, #0
00127f02  movs       r2, #0x20
00127f04  mov        r1, r6
00127f06  mov        r0, r4
00127f08  bl         #0x128016
00127f0c  movs       r1, #1
00127f0e  mov        r0, r5
00127f10  bl         #0x12723c
00127f14  b          #0x127efe
00127f16  movs       r0, r0
00127f18  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr}
00127f1c  mov        r8, r0
00127f1e  mov        r6, r1
00127f20  ldr.w      r5, [r8, #8]
00127f24  mov        r1, sp
00127f26  mov        r0, r5
00127f28  bl         #0x127a12
00127f2c  movs       r4, #0
00127f2e  movs       r0, #0xe0
00127f30  strb.w     r0, [r5, #0x84]
00127f34  mov.w      r7, #0x4000
00127f38  movs       r1, #0x6e
00127f3a  mov        r0, r8
00127f3c  bl         #0x127e08
00127f40  ldrb.w     r1, [r5, #0x78]
00127f44  cbnz       r1, #0x127f6a
00127f46  ldr        r1, [r5, #0x30]
00127f48  cmp        r1, #1
00127f4a  bne        #0x127f6a
00127f4c  ldr        r1, [r5, #0x34]
00127f4e  cmp        r1, r7
00127f50  blo        #0x127f6a
00127f52  mov        r1, r6
00127f54  mov        r0, r8
00127f56  bl         #0x123d34
00127f5a  cbz        r0, #0x127f66
00127f5c  mov        r0, r8
00127f5e  bl         #0x127de0
00127f62  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, pc}
00127f66  movs       r0, #0
00127f68  b          #0x127f62
00127f6a  cbz        r0, #0x127f8a
00127f6c  ldrb       r0, [r0]
00127f6e  cmp        r0, #0
00127f70  bne        #0x127f38
00127f72  cbz        r4, #0x127f9c
00127f74  adds       r4, r4, #1
00127f76  cmp        r4, r6
00127f78  bne        #0x127f38
00127f7a  mov        r1, sp
00127f7c  mov        r0, r5
00127f7e  bl         #0x1279f4
00127f82  mov        r0, r8
00127f84  bl         #0x127de0
00127f88  b          #0x127f62
00127f8a  ldr        r1, [pc, #0x70]
00127f8c  ldrh       r0, [r5, #0x10]
00127f8e  ldr        r1, [r1]
00127f90  muls       r1, r0, r1
00127f92  cmp.w      r4, r1, lsl #4
00127f96  bls        #0x127fa8
00127f98  movs       r0, #0
00127f9a  b          #0x127f62
00127f9c  mov        r1, sp
00127f9e  mov        r0, r5
00127fa0  bl         #0x127a12
00127fa4  movs       r4, #1
00127fa6  b          #0x127f76
00127fa8  subs       r1, r6, r4
00127faa  add.w      r1, r1, r0, lsl #4
00127fae  subs       r1, r1, #1
00127fb0  lsls       r0, r0, #4
00127fb2  udiv       r0, r1, r0
00127fb6  uxtb       r2, r0
00127fb8  movs       r1, #0
00127fba  mov        r0, r8
00127fbc  bl         #0x1275c4
00127fc0  mov        r2, r0
00127fc2  cbnz       r4, #0x127fea
00127fc4  ldrh       r1, [r5, #0x10]
00127fc6  ldr        r0, [sp, #8]
00127fc8  lsls       r1, r1, #9
00127fca  udiv       r3, r0, r1
00127fce  mls        r0, r1, r3, r0
00127fd2  cbnz       r0, #0x127fea
00127fd4  str        r2, [sp]
00127fd6  movs       r0, #0
00127fd8  str        r0, [sp, #4]
00127fda  ldrb.w     r1, [r5, #0x78]
00127fde  add.w      r1, r5, r1, lsl #3
00127fe2  ldr        r1, [r1, #0x34]
00127fe4  str        r1, [sp, #8]
00127fe6  strb.w     r0, [r5, #0x84]
00127fea  mov        r1, sp
00127fec  mov        r0, r5
00127fee  bl         #0x1279f4
00127ff2  mov        r0, r8
00127ff4  bl         #0x127de0
00127ff8  b          #0x127f62
00127ffa  movs       r0, r0
00127ffc  stm        r0!, {r2, r3}
00127ffe  movs       r2, r2
00128000  svc        #0xf
00128002  svc        #0xb
00128004  svc        #0x41
00128006  svc        #0x11
00128008  svc        #6
0012800a  svc        #2
0012800c  svc        #0x41
0012800e  svc        #0x40
00128010  svc        #0x40
00128012  svc        #0x42
00128014  svc        #0x40
00128016  svc        #0x10
00128018  svc        #7
0012801a  svc        #9
0012801c  svc        #0xa
0012801e  svc        #8
00128020  svc        #1
00128022  svc        #0x41
00128024  svc        #0x43
00128026  svc        #0x45
00128028  svc        #0
0012802a  movs       r0, r0
0012802c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00128030  sub        sp, #0x14
00128032  mov        r6, r0
00128034  ldr        r5, [r6, #8]
00128036  mov.w      sb, #0
0012803a  ldr        r0, [pc, #0x348]
0012803c  ldrb       r0, [r0]
0012803e  cmp        r0, #1
00128040  bne        #0x128122
00128042  mov.w      sl, #0
00128046  ldr        r0, [pc, #0x340]
00128048  movw       r1, #0xffff
0012804c  strh       r1, [r0]
0012804e  movs       r3, #1
00128050  lsls       r2, r3, #9
00128052  movs       r1, #0
00128054  ldr        r0, [pc, #0x334]
00128056  bl         #0x128016
0012805a  ldrb       r1, [r6, #1]
0012805c  ldr        r0, [pc, #0x330]
0012805e  cbz        r1, #0x128086
00128060  movs       r1, #2
00128062  str        r1, [sp, #4]
00128064  ldr        r1, [r0]
00128066  lsls       r4, r1, #8
00128068  movs       r7, #0
0012806a  ldr.w      r8, [pc, #0x328]
0012806e  movs       r1, #0
00128070  str.w      r1, [r8]
00128074  ldr        r1, [r5, #0xc]
00128076  ldr        r2, [r0]
00128078  cmp        r1, r2
0012807a  bhs        #0x128084
0012807c  movs       r1, #0
0012807e  str        r1, [r0]
00128080  ldr        r2, [pc, #0x314]
00128082  str        r1, [r2]
00128084  b          #0x128208
00128086  movs       r1, #4
00128088  str        r1, [sp, #4]
0012808a  ldr        r1, [r0]
0012808c  lsls       r4, r1, #7
0012808e  b          #0x128068
00128090  ldr.w      r1, [r8]
00128094  str        r1, [sp, #0xc]
00128096  ldr        r3, [r5, #0x14]
00128098  ldr        r1, [r5, #4]
0012809a  add        r1, r3
0012809c  add        r0, r1
0012809e  str        r0, [sp, #8]
001280a0  movs       r2, #0
001280a2  movs       r3, #0x2d
001280a4  mov        r1, r2
001280a6  mov        r0, r2
001280a8  bl         #0x128000
001280ac  str        r0, [sp, #0x10]
001280ae  cmp.w      sb, #0
001280b2  beq        #0x1280ce
001280b4  ldr.w      fp, [pc, #0x2e4]
001280b8  mov.w      sb, #0
001280bc  movs       r3, #0
001280be  ldr        r0, [r5, #0x2c]
001280c0  cmp        r0, r4
001280c2  bhi        #0x128114
001280c4  subs       r0, r4, r0
001280c6  bl         #0x123ce0
001280ca  cbz        r0, #0x128108
001280cc  b          #0x128114
001280ce  ldr        r0, [sp, #8]
001280d0  lsls       r0, r0, #0x1f
001280d2  beq        #0x1280ea
001280d4  ldr.w      ip, [pc, #0x2cc]
001280d8  str        r6, [sp]
001280da  movs       r3, #0
001280dc  ldr.w      ip, [ip]
001280e0  movs       r2, #1
001280e2  ldr        r1, [pc, #0x2bc]
001280e4  ldr        r0, [sp, #8]
001280e6  blx        ip
001280e8  b          #0x128102
001280ea  ldr.w      ip, [pc, #0x2b8]
001280ee  str        r6, [sp]
001280f0  movs       r3, #0
001280f2  ldr.w      ip, [ip]
001280f6  movs       r2, #2
001280f8  ldr        r1, [pc, #0x2a4]
001280fa  ldr        r0, [sp, #8]
001280fc  blx        ip
001280fe  mov.w      sb, #1
00128102  ldr.w      fp, [pc, #0x29c]
00128106  b          #0x1280bc
00128108  ldr.w      sl, [r8]
0012810c  ldr        r0, [pc, #0x278]
0012810e  ldrh       r1, [r0]
00128110  adds       r1, r1, #1
00128112  strh       r1, [r0]
00128114  adds       r4, r4, #1
00128116  ldrb       r0, [r6, #1]
00128118  cbz        r0, #0x128124
0012811a  ldrh.w     r0, [fp, r3]
0012811e  cbz        r0, #0x12812a
00128120  b          #0x12813c
00128122  b          #0x12837e
00128124  ldr.w      r0, [fp, r3]
00128128  b          #0x12811e
0012812a  ldr        r0, [r5, #0x28]
0012812c  adds       r0, r0, #2
0012812e  cmp        r0, r4
00128130  blo        #0x12813c
00128132  ldr.w      r0, [r8]
00128136  adds       r0, r0, #1
00128138  str.w      r0, [r8]
0012813c  ldr        r0, [r5, #0x2c]
0012813e  subs       r0, r4, r0
00128140  bl         #0x123ce0
00128144  cbnz       r0, #0x128176
00128146  ldr        r1, [pc, #0x260]
00128148  ldr.w      r0, [r8]
0012814c  ldrh       r1, [r1]
0012814e  sub.w      r0, r0, sl
00128152  cmp        r0, r1
00128154  bne        #0x128176
00128156  ldr        r0, [pc, #0x230]
00128158  ldrh       r0, [r0]
0012815a  cmp.w      r0, #0x1000
0012815e  bhs        #0x128176
00128160  ldr        r1, [pc, #0x228]
00128162  and        ip, r0, #7
00128166  add.w      r1, r1, r0, lsr #3
0012816a  movs       r0, #0x80
0012816c  ldrb       r2, [r1]
0012816e  lsr.w      r0, r0, ip
00128172  orrs       r2, r0
00128174  strb       r2, [r1]
00128176  ldr        r0, [sp, #4]
00128178  add        r0, r3
0012817a  uxth       r3, r0
0012817c  cmp.w      r3, #0x200
00128180  blo        #0x1280be
00128182  ldr        r1, [pc, #0x228]
00128184  ldr        r0, [sp, #8]
00128186  str        r0, [r1]
00128188  movs       r2, #0
0012818a  movs       r3, #0x2e
0012818c  mov        r1, r2
0012818e  ldr        r0, [sp, #0x10]
00128190  bl         #0x128000
00128194  ldr        r0, [sp, #0xc]
00128196  ldr.w      r1, [r8]
0012819a  cmp        r0, r1
0012819c  bhs        #0x1281a0
0012819e  movs       r7, #1
001281a0  ldr        r1, [pc, #0x1ec]
001281a2  ldr        r0, [r1]
001281a4  adds       r0, r0, #1
001281a6  str        r0, [r1]
001281a8  ldr        r1, [pc, #0x204]
001281aa  ldr        r1, [r1]
001281ac  cbz        r1, #0x128208
001281ae  udiv       r2, r0, r1
001281b2  mls        r0, r1, r2, r0
001281b6  cbnz       r0, #0x128208
001281b8  cbz        r7, #0x1281d4
001281ba  ldr        r0, [pc, #0x1dc]
001281bc  ldr        r2, [pc, #0x1f4]
001281be  ldrh       r0, [r0]
001281c0  ubfx       r1, r0, #3, #9
001281c4  and        r7, r0, #7
001281c8  ldrb       r3, [r2, r1]
001281ca  movs       r0, #0x80
001281cc  lsrs       r0, r7
001281ce  orrs       r3, r0
001281d0  strb       r3, [r2, r1]
001281d2  movs       r7, #0
001281d4  ldr        r1, [pc, #0x1c0]
001281d6  ldr        r0, [r1]
001281d8  adds       r0, r0, #1
001281da  str        r0, [r1]
001281dc  lsls       r1, r0, #0x14
001281de  bne        #0x128208
001281e0  ldr        r1, [pc, #0x1d4]
001281e2  subs       r0, r0, #1
001281e4  lsrs       r0, r0, #0xc
001281e6  ldrb       r1, [r1]
001281e8  movs       r3, #0x13
001281ea  lsls       r1, r1, #0xb
001281ec  add.w      r1, r1, r0, lsl #9
001281f0  ldr        r0, [pc, #0x1c8]
001281f2  movs       r2, #0
001281f4  add        r1, r0
001281f6  ldr        r0, [pc, #0x1bc]
001281f8  bl         #0x128000
001281fc  movs       r3, #1
001281fe  lsls       r2, r3, #9
00128200  movs       r1, #0
00128202  ldr        r0, [pc, #0x1b0]
00128204  bl         #0x128016
00128208  ldr        r2, [pc, #0x184]
0012820a  ldr        r1, [r5, #0xc]
0012820c  ldr        r0, [r2]
0012820e  cmp        r1, r0
00128210  bhi.w      #0x128090
00128214  ldr        r2, [r5, #0xc]
00128216  ldr        r5, [pc, #0x178]
00128218  ldr        r1, [r5]
0012821a  cmp        r2, r1
0012821c  bne        #0x12831a
0012821e  cbnz       r7, #0x128226
00128220  cmp.w      r0, #0x4000
00128224  bhs        #0x128264
00128226  cbz        r7, #0x128244
00128228  ldr        r1, [pc, #0x16c]
0012822a  ldr        r0, [r1]
0012822c  adds       r0, r0, #1
0012822e  str        r0, [r1]
00128230  ldr        r2, [pc, #0x180]
00128232  ubfx       r1, r0, #3, #9
00128236  and        r4, r0, #7
0012823a  ldrb       r3, [r2, r1]
0012823c  movs       r0, #0x80
0012823e  lsrs       r0, r4
00128240  orrs       r3, r0
00128242  strb       r3, [r2, r1]
00128244  ldr        r0, [pc, #0x170]
00128246  movs       r3, #0x13
00128248  movs       r2, #0
0012824a  ldrb       r0, [r0]
0012824c  lsls       r1, r0, #0xb
0012824e  ldr        r0, [pc, #0x148]
00128250  ldr        r0, [r0]
00128252  subs       r0, r0, #1
00128254  lsrs       r0, r0, #0xc
00128256  add.w      r1, r1, r0, lsl #9
0012825a  ldr        r0, [pc, #0x160]
0012825c  add        r1, r0
0012825e  ldr        r0, [pc, #0x154]
00128260  bl         #0x128000
00128264  movs       r4, #0
00128266  str        r4, [r5]
00128268  ldr        r0, [pc, #0x12c]
0012826a  str        r4, [r0]
0012826c  ldr        r0, [pc, #0x150]
0012826e  str        r4, [r0]
00128270  ldr        r0, [pc, #0x110]
00128272  strb       r4, [r0]
00128274  ldr        r0, [pc, #0x110]
00128276  strh       r4, [r0]
00128278  mov.w      r6, #0x200
0012827c  mov.w      r7, #0xa00000
00128280  movs       r3, #0x12
00128282  mov        r2, r6
00128284  mov        r1, r7
00128286  ldr        r0, [pc, #0x12c]
00128288  bl         #0x128000
0012828c  ldr        r0, [pc, #0x124]
0012828e  ldr        r5, [pc, #0x128]
00128290  movw       r1, #0x1234
00128294  ldrb       r2, [r5]
00128296  add.w      r2, r0, r2, lsl #1
0012829a  strh.w     r1, [r2, #0x1c4]
0012829e  ldrb       r2, [r5]
001282a0  ldr.w      r1, [r8]
001282a4  add.w      r2, r0, r2, lsl #2
001282a8  str.w      r1, [r2, #0x1d0]
001282ac  ldrb       r1, [r5]
001282ae  add.w      r1, r0, r1, lsl #2
001282b2  str.w      r4, [r1, #0x1dc]
001282b6  ldrb       r1, [r5]
001282b8  add.w      r1, r0, r1, lsl #2
001282bc  str.w      r4, [r1, #0x1e8]
001282c0  ldrb       r1, [r5]
001282c2  add.w      r1, r0, r1, lsl #1
001282c6  strh.w     r4, [r1, #0x1ca]
001282ca  ldrb       r1, [r5]
001282cc  add.w      r0, r0, r1, lsl #2
001282d0  str.w      r4, [r0, #0x1f4]
001282d4  movs       r3, #0x13
001282d6  movs       r2, #0
001282d8  mov        r1, r7
001282da  ldr        r0, [pc, #0xd8]
001282dc  bl         #0x128000
001282e0  ldrb       r0, [r5]
001282e2  movs       r5, #1
001282e4  mov.w      r7, #0xa40000
001282e8  cbz        r0, #0x1282f0
001282ea  cmp        r0, #1
001282ec  beq        #0x12833c
001282ee  b          #0x128368
001282f0  movs       r3, #0x13
001282f2  movs       r2, #0
001282f4  ldr        r1, [pc, #0xcc]
001282f6  ldr        r0, [pc, #0x94]
001282f8  bl         #0x128000
001282fc  movs       r3, #0x12
001282fe  mov        r2, r6
00128300  mov        r1, r7
00128302  ldr        r0, [pc, #0xb0]
00128304  bl         #0x128000
00128308  ldr        r0, [pc, #0xbc]
0012830a  ldrb       r0, [r0]
0012830c  cmp        r0, #3
0012830e  beq        #0x12831c
00128310  ldr        r0, [pc, #0xa0]
00128312  ldrb       r1, [r0, #1]
00128314  cmp        r1, #1
00128316  beq        #0x12832c
00128318  b          #0x128368
0012831a  b          #0x12836c
0012831c  ldr        r0, [pc, #0x94]
0012831e  strb       r5, [r0, #1]
00128320  movs       r3, #0x13
00128322  movs       r2, #0
00128324  mov        r1, r7
00128326  bl         #0x128000
0012832a  b          #0x128368
0012832c  strb       r4, [r0, #1]
0012832e  movs       r3, #0x13
00128330  movs       r2, #0
00128332  mov        r1, r7
00128334  ldr        r0, [pc, #0x7c]
00128336  bl         #0x128000
0012833a  b          #0x128368
0012833c  movs       r3, #0x13
0012833e  movs       r2, #0
00128340  ldr        r1, [pc, #0x88]
00128342  ldr        r0, [pc, #0x48]
00128344  bl         #0x128000
00128348  movs       r3, #0x12
0012834a  mov        r2, r6
0012834c  mov        r1, r7
0012834e  ldr        r0, [pc, #0x64]
00128350  bl         #0x128000
00128354  ldr        r0, [pc, #0x5c]
00128356  ldrb       r2, [r0, #2]
00128358  cmp        r2, #1
0012835a  bne        #0x128368
0012835c  strb       r4, [r0, #2]
0012835e  movs       r3, #0x13
00128360  movs       r2, #0
00128362  mov        r1, r7
00128364  bl         #0x128000
00128368  ldr        r0, [pc, #0x64]
0012836a  strb       r5, [r0]
0012836c  ldr        r0, [pc, #0x48]
0012836e  ldrb       r0, [r0]
00128370  cmp        r0, #1
00128372  bne        #0x12837e
00128374  ldr        r0, [pc, #0x5c]
00128376  ldrb       r1, [r0]
00128378  and        r1, r1, #0x7f
0012837c  strb       r1, [r0]
0012837e  add        sp, #0x14
00128380  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00128384  stm        r0!, {r4, r5}
00128386  movs       r2, r2
00128388  stm        r0!, {r6}
0012838a  movs       r2, r2
0012838c  cbnz       r0, #0x128404
0012838e  movs       r2, r2
00128390  stm        r0!, {r2, r3, r4}
00128392  movs       r2, r2
00128394  stm        r0!, {r2, r3}
00128396  movs       r2, r2
00128398  stm        r0!, {r2}
0012839a  movs       r2, r2
0012839c  add        r6, sp, #0xc0
0012839e  movs       r2, r2
001283a0  add        r4, sp, #0xc0
001283a2  movs       r2, r2
001283a4  stm        r0!, {r3, r4, r5}
001283a6  movs       r2, r2
001283a8  stm        r0!, {r2, r3, r4, r5}
001283aa  movs       r2, r2
001283ac  stm        r0!, {r2, r3, r5}
001283ae  movs       r2, r2
001283b0  .data      ; 00c0
001283b2  movs       r2, r2
001283b4  pop        {r4, r6, r7, pc}
001283b6  movs       r2, r2
001283b8  stm        r0!, {r1, r4, r5}
001283ba  movs       r2, r2
001283bc  lsls       r0, r0, #8
001283be  lsls       r0, r4, #2
001283c0  stm        r0!, {r3}
001283c2  movs       r2, r2
001283c4  subs       r0, r0, r0
001283c6  lsls       r0, r4, #2
001283c8  stm        r0!, {r2, r4, r5}
001283ca  movs       r2, r2
001283cc  adds       r0, r0, #0
001283ce  lsls       r0, r4, #2
001283d0  stm        r0!, {r0, r4, r5}
001283d2  movs       r2, r2
001283d4  cmp        r6, #0x7c
001283d6  movs       r0, r4
001283d8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001283dc  sub        sp, #0x44
001283de  mov        sb, r0
001283e0  mov        r6, r1
001283e2  ldr.w      r5, [sb, #8]
001283e6  mov.w      sl, #0
001283ea  strb.w     sl, [r5, #1]
001283ee  movs       r4, #1
001283f0  mov.w      r8, #0
001283f4  movs       r7, #0
001283f6  ldrh       r1, [r6]
001283f8  sub.w      r0, r1, #0xfe00
001283fc  subs       r0, #0xff
001283fe  bne        #0x128480
00128400  add.w      r1, r6, r0, lsl #1
00128404  ldrh       r1, [r1, #2]
00128406  cbz        r1, #0x128418
00128408  add.w      r8, r8, #1
0012840c  uxth.w     r8, r8
00128410  adds       r0, r0, #1
00128412  uxtb       r0, r0
00128414  cmp        r0, #0xff
00128416  blo        #0x128400
00128418  mov        r1, r8
0012841a  adds       r0, r6, #2
0012841c  bl         #0x12693c
00128420  cmp        r0, #0
00128422  bge        #0x12842c
00128424  movs       r0, #0
00128426  add        sp, #0x44
00128428  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012842c  add        r0, sp, #0x40
0012842e  strd       r0, sl, [sp]
00128432  add        r3, sp, #0x34
00128434  mov        r2, r8
00128436  adds       r1, r6, #2
00128438  mov        r0, sb
0012843a  bl         #0x124484
0012843e  cmp        r0, #0
00128440  bge        #0x128446
00128442  movs       r0, #0
00128444  b          #0x128426
00128446  movs       r7, #0
00128448  movs       r0, #0
0012844a  add        r1, sp, #0x34
0012844c  lsls       r2, r7, #7
0012844e  ldrb       r3, [r1, r0]
00128450  orr.w      r2, r2, r7, lsr #1
00128454  add        r2, r3
00128456  uxtb       r7, r2
00128458  adds       r0, r0, #1
0012845a  uxtb       r0, r0
0012845c  cmp        r0, #0xb
0012845e  blo        #0x12844c
00128460  movs       r0, #0xd
00128462  udiv       r1, r8, r0
00128466  mls        r1, r0, r1, r8
0012846a  cbz        r1, #0x128478
0012846c  udiv       r0, r8, r0
00128470  adds       r0, r0, #1
00128472  add        r0, r4
00128474  uxtb       r4, r0
00128476  b          #0x128480
00128478  udiv       r0, r8, r0
0012847c  add        r0, r4
0012847e  uxtb       r4, r0
00128480  ldr        r0, [pc, #0x220]
00128482  ldrb       r0, [r0]
00128484  cmp        r0, #1
00128486  bne        #0x12848e
00128488  mov        r0, sb
0012848a  bl         #0x12802c
0012848e  movs       r2, #0
00128490  movs       r3, #0x2d
00128492  mov        r1, r2
00128494  mov        r0, r2
00128496  bl         #0x128000
0012849a  mov        r8, r0
0012849c  mov        r1, r4
0012849e  mov        r0, sb
001284a0  bl         #0x127f18
001284a4  mov        fp, r0
001284a6  movs       r2, #0
001284a8  movs       r3, #0x2e
001284aa  mov        r1, r2
001284ac  mov        r0, r8
001284ae  bl         #0x128000
001284b2  cmp.w      fp, #0
001284b6  beq        #0x1284e0
001284b8  movs       r3, #1
001284ba  movs       r2, #0x20
001284bc  movs       r1, #0xff
001284be  add        r0, sp, #8
001284c0  bl         #0x128016
001284c4  mov.w      fp, #0x40
001284c8  movs       r0, #0xf
001284ca  strb.w     r0, [sp, #0x13]
001284ce  strb.w     sl, [sp, #0x14]
001284d2  strb.w     r7, [sp, #0x15]
001284d6  strh.w     sl, [sp, #0x22]
001284da  ldr.w      r8, [pc, #0x1cc]
001284de  b          #0x128554
001284e0  movs       r0, #0
001284e2  b          #0x128426
001284e4  subs       r7, r4, #1
001284e6  orr.w      r0, r7, fp
001284ea  strb.w     r0, [sp, #8]
001284ee  movs       r0, #0
001284f0  movs       r1, #1
001284f2  lsls.w     r2, r8, r1
001284f6  bpl        #0x128532
001284f8  adds       r3, r1, #1
001284fa  lsls.w     r2, r8, r3
001284fe  bpl        #0x128532
00128500  subs       r2, r4, #2
00128502  add.w      fp, r2, r2, lsl #2
00128506  add.w      ip, r6, r0
0012850a  add.w      r2, fp, r2, lsl #3
0012850e  add.w      r2, ip, r2, lsl #1
00128512  add.w      ip, sp, #8
00128516  ldrb.w     fp, [r2, #2]
0012851a  strb.w     fp, [ip, r1]
0012851e  add        r1, ip
00128520  ldrb.w     fp, [r2, #3]
00128524  strb.w     fp, [r1, #1]
00128528  ldrh       r1, [r2, #2]
0012852a  cbz        r1, #0x12853a
0012852c  uxtb       r1, r3
0012852e  adds       r0, r0, #2
00128530  uxtb       r0, r0
00128532  adds       r1, r1, #1
00128534  uxtb       r1, r1
00128536  cmp        r1, #0x20
00128538  blo        #0x1284f2
0012853a  mov.w      fp, #0
0012853e  add        r1, sp, #8
00128540  mov        r0, sb
00128542  bl         #0x127eec
00128546  movs       r1, #0x6e
00128548  mov        r0, sb
0012854a  bl         #0x127e08
0012854e  cmp        r0, #0
00128550  beq        #0x128650
00128552  uxtb       r4, r7
00128554  cmp        r4, #1
00128556  bhi        #0x1284e4
00128558  movs       r2, #0
0012855a  mov        r1, r2
0012855c  mov        r0, sb
0012855e  bl         #0x1275c4
00128562  mov        r4, r0
00128564  movs       r0, r4
00128566  beq        #0x128660
00128568  adds       r5, #0x78
0012856a  ldr.w      r8, [r5, #4]
0012856e  ldr        r0, [r5, #8]
00128570  str        r0, [sp, #0x28]
00128572  movs       r2, #0
00128574  movs       r3, #0x26
00128576  mov        r1, r2
00128578  add        r0, sp, #0x30
0012857a  bl         #0x128000
0012857e  movs       r2, #0
00128580  movs       r3, #0x24
00128582  mov        r1, r2
00128584  add        r0, sp, #0x2c
00128586  bl         #0x128000
0012858a  ldrh.w     r0, [sp, #0x30]
0012858e  ldrb.w     r1, [sp, #0x32]
00128592  subw       r0, r0, #0x7bc
00128596  lsls       r0, r0, #9
00128598  orr.w      r7, r0, r1, lsl #5
0012859c  ldrb.w     r0, [sp, #0x33]
001285a0  and        r0, r0, #0x1f
001285a4  orrs       r7, r0
001285a6  ldrb.w     r0, [sp, #0x2c]
001285aa  ldrb.w     r1, [sp, #0x2d]
001285ae  lsls       r0, r0, #0xb
001285b0  orr.w      r0, r0, r1, lsl #5
001285b4  ldrb.w     r1, [sp, #0x2e]
001285b8  orr.w      fp, r0, r1, lsr #1
001285bc  str        r4, [r5, #4]
001285be  movs       r0, #0
001285c0  str        r0, [r5, #8]
001285c2  movs       r3, #1
001285c4  movs       r2, #0x20
001285c6  movs       r1, #0
001285c8  add        r0, sp, #8
001285ca  bl         #0x128016
001285ce  movs       r3, #1
001285d0  movs       r2, #0xb
001285d2  movs       r1, #0x20
001285d4  add        r0, sp, #8
001285d6  bl         #0x128016
001285da  movs       r0, #0x2e
001285dc  strb.w     r0, [sp, #8]
001285e0  movs       r0, #0x10
001285e2  strb.w     r0, [sp, #0x13]
001285e6  lsr.w      sl, r4, #0x10
001285ea  strh.w     sl, [sp, #0x1c]
001285ee  uxth       r4, r4
001285f0  strh.w     r4, [sp, #0x22]
001285f4  strh.w     fp, [sp, #0x16]
001285f8  strh.w     r7, [sp, #0x18]
001285fc  strh.w     fp, [sp, #0x1e]
00128600  strh.w     r7, [sp, #0x20]
00128604  strh.w     r7, [sp, #0x1a]
00128608  add        r1, sp, #8
0012860a  mov        r0, sb
0012860c  bl         #0x127eec
00128610  movs       r0, #0x2e
00128612  strb.w     r0, [sp, #9]
00128616  ldrb       r0, [r5], #-0x78
0012861a  cbz        r0, #0x128664
0012861c  lsr.w      r0, r8, #0x10
00128620  strh.w     r0, [sp, #0x1c]
00128624  strh.w     r8, [sp, #0x22]
00128628  movs       r0, #0x20
0012862a  str        r0, [r5, #0x80]!
0012862e  add        r1, sp, #8
00128630  mov        r0, sb
00128632  bl         #0x127eec
00128636  str        r8, [r5, #-0x4]
0012863a  ldr        r0, [sp, #0x28]
0012863c  str        r0, [r5]
0012863e  ldrh       r1, [r6]
00128640  sub.w      r0, r1, #0xfe00
00128644  subs       r0, #0xff
00128646  beq        #0x128670
00128648  movs       r3, #0
0012864a  movs       r2, #0xb
0012864c  mov        r1, r6
0012864e  b          #0x128654
00128650  b          #0x12865c
00128652  b          #0x128660
00128654  add        r0, sp, #8
00128656  bl         #0x128016
0012865a  b          #0x12867c
0012865c  movs       r0, #0
0012865e  b          #0x128426
00128660  movs       r0, #0
00128662  b          #0x128426
00128664  movs       r0, #0
00128666  strh.w     r0, [sp, #0x1c]
0012866a  strh.w     r0, [sp, #0x22]
0012866e  b          #0x128628
00128670  movs       r3, #0
00128672  movs       r2, #0xb
00128674  add        r1, sp, #0x34
00128676  add        r0, sp, #8
00128678  bl         #0x128016
0012867c  strh.w     sl, [sp, #0x1c]
00128680  strh.w     r4, [sp, #0x22]
00128684  add        r1, sp, #8
00128686  mov        r0, sb
00128688  bl         #0x127eec
0012868c  ldr        r4, [pc, #0x1c]
0012868e  movs       r3, #2
00128690  movs       r2, #0
00128692  str.w      sb, [sp]
00128696  ldr        r4, [r4]
00128698  mov        r1, r2
0012869a  mov        r0, r2
0012869c  blx        r4
0012869e  movs       r0, #1
001286a0  b          #0x128426
001286a2  movs       r0, r0
001286a4  stm        r0!, {r4, r5}
001286a6  movs       r2, r2
001286a8  .data      ; cfff
001286aa  ldrb       r3, [r4, #0x1f]
001286ac  stm        r0!, {r3, r4, r5}
001286ae  movs       r2, r2
001286b0  mov        r1, r0
001286b2  cmp        r1, #0x5b
001286b4  beq        #0x1286ca
001286b6  cmp        r1, #0x5d
001286b8  beq        #0x1286ca
001286ba  cmp        r1, #0x3b
001286bc  beq        #0x1286ca
001286be  cmp        r1, #0x2c
001286c0  beq        #0x1286ca
001286c2  cmp        r1, #0x2b
001286c4  beq        #0x1286ca
001286c6  cmp        r1, #0x3d
001286c8  bne        #0x1286ce
001286ca  movs       r0, #1
001286cc  bx         lr
001286ce  movs       r0, #0
001286d0  b          #0x1286cc
001286d2  push       {r4, lr}
001286d4  mov        r4, r0
001286d6  movs       r0, #0
001286d8  pop        {r4, pc}
001286da  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
001286de  mov        r8, r0
001286e0  mov        r4, r1
001286e2  mov        sb, r3
001286e4  ldr.w      sl, [r8, #8]
001286e8  movs       r0, #0
001286ea  strb.w     r0, [sl, #1]
001286ee  mov.w      fp, #1
001286f2  mov        r1, sp
001286f4  mov        r0, sl
001286f6  bl         #0x127a12
001286fa  movs       r3, #0x2d
001286fc  movs       r2, #0
001286fe  mov        r1, r2
00128700  mov        r0, r2
00128702  bl         #0x128000
00128706  str        r0, [sp, #0xc]
00128708  mov        r0, r8
0012870a  bl         #0x127de0
0012870e  mov        r5, r0
00128710  cbnz       r5, #0x128726
00128712  movs       r3, #0x2e
00128714  movs       r2, #0
00128716  mov        r1, r2
00128718  ldr        r0, [sp, #0xc]
0012871a  bl         #0x128000
0012871e  movs       r0, #0
00128720  add        sp, #0x10
00128722  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00128726  ldrb       r0, [r4]
00128728  subw       r0, r0, #0x7bc
0012872c  lsls       r0, r0, #9
0012872e  ldrb       r1, [r4, #2]
00128730  orr.w      r0, r0, r1, lsl #5
00128734  ldrb       r1, [r4, #3]
00128736  and        r1, r1, #0x1f
0012873a  orrs       r0, r1
0012873c  uxth       r6, r0
0012873e  ldrb       r1, [r4, #4]
00128740  lsls       r1, r1, #0xb
00128742  ldrb       r2, [r4, #5]
00128744  orr.w      r1, r1, r2, lsl #5
00128748  ldrb       r0, [r4, #6]
0012874a  add.w      r2, r0, r0, lsr #31
0012874e  orr.w      r1, r1, r2, asr #1
00128752  uxth       r7, r1
00128754  cmp.w      sb, #0
00128758  bne        #0x128760
0012875a  strh       r6, [r5, #0x10]
0012875c  strh       r7, [r5, #0xe]
0012875e  b          #0x128764
00128760  strh       r6, [r5, #0x18]
00128762  strh       r7, [r5, #0x16]
00128764  movs       r1, #0x77
00128766  mov        r0, r8
00128768  bl         #0x12723c
0012876c  mov        fp, r0
0012876e  movs       r3, #0x2e
00128770  movs       r2, #0
00128772  mov        r1, r2
00128774  ldr        r0, [sp, #0xc]
00128776  bl         #0x128000
0012877a  mov        r1, sp
0012877c  mov        r0, sl
0012877e  bl         #0x1279f4
00128782  mov        r0, fp
00128784  b          #0x128720
00128786  mov        r1, r0
00128788  cmp        r1, #0x2e
0012878a  beq        #0x128790
0012878c  cmp        r1, #0x20
0012878e  bne        #0x128794
00128790  movs       r0, #1
00128792  bx         lr
00128794  movs       r0, #0
00128796  b          #0x128792
00128798  push       {r4, r5, r6, lr}
0012879a  mov        r4, r0
0012879c  mov        r5, r1
0012879e  subs       r0, r5, #1
001287a0  ldrb       r0, [r4, r0]
001287a2  cmp        r0, #0x20
001287a4  bne        #0x1287aa
001287a6  movs       r0, #0x19
001287a8  pop        {r4, r5, r6, pc}
001287aa  cmp        r5, #3
001287ac  beq        #0x1287b6
001287ae  bls        #0x1287f2
001287b0  ldrb       r0, [r4, #3]
001287b2  cmp        r0, #0x2e
001287b4  bne        #0x1287f2
001287b6  movs       r3, #5
001287b8  movs       r2, #3
001287ba  adr        r1, #0x74
001287bc  mov        r0, r4
001287be  bl         #0x128016
001287c2  cbz        r0, #0x1287ee
001287c4  movs       r3, #5
001287c6  movs       r2, #3
001287c8  adr        r1, #0x68
001287ca  mov        r0, r4
001287cc  bl         #0x128016
001287d0  cbz        r0, #0x1287ee
001287d2  movs       r3, #5
001287d4  movs       r2, #3
001287d6  adr        r1, #0x60
001287d8  mov        r0, r4
001287da  bl         #0x128016
001287de  cbz        r0, #0x1287ee
001287e0  movs       r3, #5
001287e2  movs       r2, #3
001287e4  adr        r1, #0x54
001287e6  mov        r0, r4
001287e8  bl         #0x128016
001287ec  cbnz       r0, #0x1287f2
001287ee  movs       r0, #0x19
001287f0  b          #0x1287a8
001287f2  cmp        r5, #4
001287f4  beq        #0x1287fe
001287f6  bls        #0x12882a
001287f8  ldrb       r0, [r4, #4]
001287fa  cmp        r0, #0x2e
001287fc  bne        #0x12882a
001287fe  ldrb       r0, [r4, #3]
00128800  cmp        r0, #0x31
00128802  blt        #0x12882a
00128804  ldrb       r0, [r4, #3]
00128806  cmp        r0, #0x39
00128808  bgt        #0x12882a
0012880a  movs       r3, #5
0012880c  movs       r2, #3
0012880e  adr        r1, #0x30
00128810  mov        r0, r4
00128812  bl         #0x128016
00128816  cbz        r0, #0x128826
00128818  movs       r3, #5
0012881a  movs       r2, #3
0012881c  adr        r1, #0x24
0012881e  mov        r0, r4
00128820  bl         #0x128016
00128824  cbnz       r0, #0x12882a
00128826  movs       r0, #0x19
00128828  b          #0x1287a8
0012882a  movs       r0, #0
0012882c  b          #0x1287a8
0012882e  movs       r0, r0
00128830  strb       r1, [r4, #0x15]
00128832  lsls       r0, r7, #1
00128834  ldr        r3, [r4, #0x74]
00128836  lsls       r6, r5, #1
00128838  strb       r6, [r5, #0x15]
0012883a  lsls       r4, r5, #1
0012883c  strb       r0, [r6, #9]
0012883e  lsls       r6, r5, #1
00128840  ldr        r3, [r4, #0x74]
00128842  lsls       r5, r5, #1
00128844  strb       r4, [r5, #1]
00128846  lsls       r4, r6, #1
00128848  movs       r1, #0
0012884a  b          #0x128868
0012884c  add.w      r0, r1, r1, lsl #2
00128850  ldr        r2, [pc, #0x1c]
00128852  ldrb.w     r0, [r2, r0, lsl #3]
00128856  cmp        r0, #0xff
00128858  bne        #0x128864
0012885a  add.w      r0, r1, r1, lsl #2
0012885e  add.w      r0, r2, r0, lsl #3
00128862  bx         lr
00128864  adds       r0, r1, #1
00128866  uxtb       r1, r0
00128868  cmp        r1, #4
0012886a  blt        #0x12884c
0012886c  movs       r0, #0
0012886e  b          #0x128862
00128870  .data      ; 20b8
00128872  movs       r2, r2
00128874  movs       r0, #0
00128876  b          #0x128888
00128878  movs       r1, #0xff
0012887a  add.w      r2, r0, r0, lsl #2
0012887e  ldr        r3, [pc, #0x10]
00128880  strb.w     r1, [r3, r2, lsl #3]
00128884  adds       r1, r0, #1
00128886  uxtb       r0, r1
00128888  cmp        r0, #4
0012888a  blt        #0x128878
0012888c  bx         lr
0012888e  movs       r0, r0
00128890  .data      ; 20b8
00128892  movs       r2, r2
00128894  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00128898  mov        r6, r0
0012889a  mov        r8, r1
0012889c  mov        sb, r2
0012889e  ldr        r5, [r6, #8]
001288a0  ldrb.w     r1, [r5, #0x78]
001288a4  add.w      r0, r5, #0x30
001288a8  ldr.w      r0, [r0, r1, lsl #3]
001288ac  str        r0, [r5, #0x7c]
001288ae  movs       r1, #0
001288b0  ldrb.w     r2, [r5, #0x78]
001288b4  add.w      r0, r5, #0x30
001288b8  add.w      r0, r0, r2, lsl #3
001288bc  str        r1, [r0, #4]
001288be  movs       r0, #0
001288c0  str.w      r0, [r5, #0x80]
001288c4  movs       r0, #0xe0
001288c6  strb.w     r0, [r5, #0x84]
001288ca  b          #0x12892e
001288cc  movs       r3, #0x2d
001288ce  movs       r2, #0
001288d0  mov        r1, r2
001288d2  mov        r0, r2
001288d4  bl         #0x128000
001288d8  mov        sl, r0
001288da  movs       r1, #0x6e
001288dc  mov        r0, r6
001288de  bl         #0x127e08
001288e2  mov        r4, r0
001288e4  cbnz       r4, #0x1288e8
001288e6  b          #0x128930
001288e8  ldrb       r0, [r4]
001288ea  cbnz       r0, #0x1288f0
001288ec  movs       r4, #0
001288ee  b          #0x128930
001288f0  ldrb       r2, [r6, #1]
001288f2  movs       r1, #0
001288f4  mov        r0, r4
001288f6  bl         #0x1271c4
001288fa  cbz        r0, #0x128922
001288fc  ldrh       r0, [r4, #0x1a]
001288fe  ldrh       r1, [r4, #0x14]
00128900  add.w      r7, r0, r1, lsl #16
00128904  cmp        r7, r8
00128906  bne        #0x12890a
00128908  b          #0x128930
0012890a  cbnz       r7, #0x128922
0012890c  ldr        r0, [r4, #0x1c]
0012890e  cbnz       r0, #0x128922
00128910  ldrh       r0, [r4, #0x18]
00128912  cbnz       r0, #0x128922
00128914  ldrh       r0, [r4, #0x16]
00128916  cbnz       r0, #0x128922
00128918  ldrh       r0, [r4, #0x10]
0012891a  cbnz       r0, #0x128922
0012891c  ldrh       r0, [r4, #0xe]
0012891e  cbnz       r0, #0x128922
00128920  b          #0x128930
00128922  movs       r3, #0x2e
00128924  movs       r2, #0
00128926  mov        r1, r2
00128928  mov        r0, sl
0012892a  bl         #0x128000
0012892e  b          #0x1288cc
00128930  nop        
00128932  cbnz       r4, #0x128946
00128934  movs       r3, #0x2e
00128936  movs       r2, #0
00128938  mov        r1, r2
0012893a  mov        r0, sl
0012893c  bl         #0x128000
00128940  movs       r0, #0
00128942  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00128946  movs       r3, #0
00128948  movs       r2, #0x20
0012894a  mov        r1, r4
0012894c  mov        r0, sb
0012894e  bl         #0x128016
00128952  movs       r3, #0x2e
00128954  movs       r2, #0
00128956  mov        r1, r2
00128958  mov        r0, sl
0012895a  bl         #0x128000
0012895e  mov        r0, sb
00128960  b          #0x128942
00128962  movs       r0, r0
00128964  movs       r0, #0
00128966  movs       r1, #0
00128968  b          #0x128980
0012896a  add.w      r2, r1, r1, lsl #4
0012896e  ldr        r3, [pc, #0x18]
00128970  ldrb.w     r2, [r3, r2, lsl #3]
00128974  cmp        r2, #0xff
00128976  bne        #0x12897c
00128978  adds       r2, r0, #1
0012897a  uxtb       r0, r2
0012897c  adds       r2, r1, #1
0012897e  uxtb       r1, r2
00128980  cmp        r1, #2
00128982  blt        #0x12896a
00128984  bx         lr
00128986  movs       r0, r0
00128988  .data      ; c0b8
0012898a  movs       r2, r2
0012898c  push       {r4, lr}
0012898e  ldr        r0, [pc, #0x34]
00128990  ldr        r0, [r0]
00128992  adds       r0, r0, #1
00128994  ldr        r1, [pc, #0x2c]
00128996  str        r0, [r1]
00128998  mov        r0, r1
0012899a  ldrb       r0, [r0]
0012899c  cbnz       r0, #0x1289c2
0012899e  ldr        r0, [pc, #0x28]
001289a0  ldrb       r0, [r0]
001289a2  ldr        r2, [pc, #0x28]
001289a4  add.w      r2, r2, r0, lsl #11
001289a8  mov        r0, r1
001289aa  ldr        r0, [r0]
001289ac  lsrs       r0, r0, #8
001289ae  add.w      r1, r2, r0, lsl #5
001289b2  movs       r3, #0x12
001289b4  movs       r2, #0x20
001289b6  ldr        r0, [pc, #0x18]
001289b8  bl         #0x128000
001289bc  movs       r0, #0
001289be  ldr        r1, [pc, #0x14]
001289c0  strb       r0, [r1]
001289c2  pop        {r4, pc}
001289c4  stm        r0!, {r2}
001289c6  movs       r2, r2
001289c8  stm        r0!, {r1, r4, r5}
001289ca  movs       r2, r2
001289cc  lsls       r0, r0, #8
001289ce  lsls       r0, r4, #2
001289d0  hint       #0xd
001289d2  movs       r2, r2
001289d4  stm        r0!, {r0, r4, r5}
001289d6  movs       r2, r2
001289d8  push       {r4, lr}
001289da  mov        r4, r0
001289dc  ldr        r0, [pc, #0x10]
001289de  ldrb       r0, [r0]
001289e0  cmp        r0, #1
001289e2  bne        #0x1289ea
001289e4  mov        r0, r4
001289e6  bl         #0x12802c
001289ea  ldr        r0, [pc, #8]
001289ec  ldr        r0, [r0]
001289ee  pop        {r4, pc}
001289f0  stm        r0!, {r4, r5}
001289f2  movs       r2, r2
001289f4  stm        r0!, {r2, r3}
001289f6  movs       r2, r2
001289f8  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001289fc  sub        sp, #0x40
001289fe  mov        r7, r1
00128a00  mov        r4, r2
00128a02  movs       r6, #0
00128a04  movs       r5, #1
00128a06  ldr        r1, [pc, #0x2cc]
00128a08  ldr        r0, [sp, #0x40]
00128a0a  str        r0, [r1]
00128a0c  movs       r3, #4
00128a0e  movs       r2, #0
00128a10  mov        r1, r2
00128a12  mov        r0, r2
00128a14  ldr.w      ip, [pc, #0x2bc]
00128a18  str        r7, [sp]
00128a1a  ldr.w      ip, [ip]
00128a1e  blx        ip
00128a20  uxtb       r5, r0
00128a22  str        r6, [sp, #0x38]
00128a24  movs       r3, #0
00128a26  movs       r2, #1
00128a28  ldr        r1, [pc, #0x2ac]
00128a2a  str        r7, [sp]
00128a2c  ldr.w      ip, [pc, #0x2a4]
00128a30  ldr        r0, [sp, #0x38]
00128a32  ldr.w      ip, [ip]
00128a36  blx        ip
00128a38  movs       r0, #0
00128a3a  ldr        r1, [pc, #0x2a0]
00128a3c  str        r0, [r1]
00128a3e  ldr        r0, [pc, #0x298]
00128a40  ldrh.w     r0, [r0, #0x1fe]
00128a44  movw       r1, #0xaa55
00128a48  cmp        r0, r1
00128a4a  beq        #0x128a54
00128a4c  subs       r0, r6, #1
00128a4e  add        sp, #0x4c
00128a50  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00128a54  ldr        r0, [pc, #0x280]
00128a56  ldrb.w     r0, [r0, #0x1be]
00128a5a  cbz        r0, #0x128a66
00128a5c  ldr        r0, [pc, #0x278]
00128a5e  ldrb.w     r0, [r0, #0x1be]
00128a62  cmp        r0, #0x80
00128a64  bne        #0x128b26
00128a66  mov.w      r8, #0
00128a6a  movs       r0, #0
00128a6c  str        r0, [sp, #0x3c]
00128a6e  b          #0x128aac
00128a70  ldr        r0, [pc, #0x26c]
00128a72  ldrh.w     r0, [r0, r8]
00128a76  str        r0, [sp, #0x34]
00128a78  ldr        r0, [pc, #0x264]
00128a7a  add        r0, r8
00128a7c  ldrh       r1, [r0, #2]
00128a7e  ldr        r0, [sp, #0x34]
00128a80  add.w      r0, r0, r1, lsl #16
00128a84  str        r0, [sp, #0x34]
00128a86  ldr        r0, [pc, #0x258]
00128a88  subs       r0, r0, #4
00128a8a  ldrh.w     sb, [r0, r8]
00128a8e  add        r0, r8
00128a90  ldrh       r0, [r0, #2]
00128a92  add.w      sb, sb, r0, lsl #16
00128a96  ldr        r0, [sp, #0x34]
00128a98  cbz        r0, #0x128aa2
00128a9a  cmp.w      sb, #0
00128a9e  beq        #0x128aa2
00128aa0  b          #0x128ab2
00128aa2  add.w      r8, r8, #0x10
00128aa6  ldr        r0, [sp, #0x3c]
00128aa8  adds       r0, r0, #1
00128aaa  str        r0, [sp, #0x3c]
00128aac  ldr        r0, [sp, #0x3c]
00128aae  cmp        r0, #4
00128ab0  blo        #0x128a70
00128ab2  nop        
00128ab4  mul        r6, sb, r5
00128ab8  str        r6, [sp, #0x38]
00128aba  ldr        r1, [pc, #0x21c]
00128abc  add.w      r0, r8, #0x1c2
00128ac0  ldrb       r0, [r1, r0]
00128ac2  cmp        r0, #5
00128ac4  bne        #0x128b12
00128ac6  movs       r3, #0
00128ac8  movs       r2, #1
00128aca  str        r7, [sp]
00128acc  ldr.w      ip, [pc, #0x204]
00128ad0  ldr        r0, [sp, #0x38]
00128ad2  ldr.w      ip, [ip]
00128ad6  blx        ip
00128ad8  ldr        r0, [pc, #0x1fc]
00128ada  ldrb       r0, [r0]
00128adc  cmp        r0, #0xeb
00128ade  beq        #0x128b26
00128ae0  ldr        r0, [pc, #0x1f4]
00128ae2  ldrb       r0, [r0]
00128ae4  cmp        r0, #0xe9
00128ae6  beq        #0x128b26
00128ae8  ldr        r0, [pc, #0x1ec]
00128aea  ldrh.w     sb, [r0, #0x1c6]
00128aee  ldrh.w     r0, [r0, #0x1c8]
00128af2  add.w      sb, sb, r0, lsl #16
00128af6  mla        r6, sb, r5, r6
00128afa  str        r6, [sp, #0x38]
00128afc  movs       r3, #0
00128afe  movs       r2, #1
00128b00  ldr        r1, [pc, #0x1d4]
00128b02  str        r7, [sp]
00128b04  ldr.w      ip, [pc, #0x1cc]
00128b08  ldr        r0, [sp, #0x38]
00128b0a  ldr.w      ip, [ip]
00128b0e  blx        ip
00128b10  b          #0x128b26
00128b12  movs       r3, #0
00128b14  movs       r2, #1
00128b16  ldr        r1, [pc, #0x1c0]
00128b18  str        r7, [sp]
00128b1a  ldr.w      ip, [pc, #0x1b8]
00128b1e  ldr        r0, [sp, #0x38]
00128b20  ldr.w      ip, [ip]
00128b24  blx        ip
00128b26  ldr        r0, [pc, #0x1b0]
00128b28  ldrb       r0, [r0]
00128b2a  cmp        r0, #0xeb
00128b2c  beq        #0x128b3c
00128b2e  ldr        r0, [pc, #0x1a8]
00128b30  ldrb       r0, [r0]
00128b32  cmp        r0, #0xe9
00128b34  beq        #0x128b3c
00128b36  mov.w      r0, #-1
00128b3a  b          #0x128a4e
00128b3c  ldr        r0, [pc, #0x198]
00128b3e  ldrb       r0, [r0, #0xb]
00128b40  ldr        r1, [pc, #0x194]
00128b42  ldrb       r1, [r1, #0xc]
00128b44  add.w      r0, r0, r1, lsl #8
00128b48  uxth       r0, r0
00128b4a  str        r0, [sp, #0x2c]
00128b4c  ldrb       r0, [r7, #1]
00128b4e  cbnz       r0, #0x128b68
00128b50  ldr        r0, [pc, #0x184]
00128b52  ldr        r0, [r0, #0x2c]
00128b54  str        r0, [sp, #0x28]
00128b56  ldr        r0, [pc, #0x180]
00128b58  ldr        r0, [r0, #0x20]
00128b5a  mul        sl, r0, r5
00128b5e  ldr        r0, [pc, #0x178]
00128b60  ldr        r0, [r0, #0x24]
00128b62  mul        fp, r0, r5
00128b66  b          #0x128b98
00128b68  movs       r0, #1
00128b6a  str        r0, [sp, #0x28]
00128b6c  ldr        r0, [pc, #0x168]
00128b6e  ldrb       r0, [r0, #0x13]
00128b70  ldr        r1, [pc, #0x164]
00128b72  ldrb       r1, [r1, #0x14]
00128b74  add.w      r0, r0, r1, lsl #8
00128b78  uxth       r0, r0
00128b7a  str        r0, [sp, #0x30]
00128b7c  ldr        r0, [sp, #0x30]
00128b7e  cbnz       r0, #0x128b8a
00128b80  ldr        r0, [pc, #0x154]
00128b82  ldr        r0, [r0, #0x20]
00128b84  mul        sl, r0, r5
00128b88  b          #0x128b90
00128b8a  ldr        r0, [sp, #0x30]
00128b8c  mul        sl, r0, r5
00128b90  ldr        r0, [pc, #0x144]
00128b92  ldrh       r0, [r0, #0x16]
00128b94  mul        fp, r0, r5
00128b98  ldr        r0, [pc, #0x13c]
00128b9a  ldrb       r0, [r0, #0xd]
00128b9c  muls       r0, r5, r0
00128b9e  str        r0, [sp, #0x24]
00128ba0  ldr        r0, [pc, #0x134]
00128ba2  ldrh       r0, [r0, #0xe]
00128ba4  muls       r0, r5, r0
00128ba6  str        r0, [sp, #0x20]
00128ba8  ldr        r0, [sp, #0x20]
00128baa  add        r0, fp
00128bac  str        r0, [sp, #0x1c]
00128bae  ldr        r0, [pc, #0x128]
00128bb0  ldrb       r0, [r0, #0x10]
00128bb2  cmp        r0, #2
00128bb4  bne        #0x128bbe
00128bb6  ldr        r0, [sp, #0x1c]
00128bb8  add        r0, fp
00128bba  str        r0, [sp, #0x18]
00128bbc  b          #0x128bc2
00128bbe  ldr        r0, [sp, #0x1c]
00128bc0  str        r0, [sp, #0x18]
00128bc2  ldr        r0, [pc, #0x114]
00128bc4  ldrb       r0, [r0, #0x11]
00128bc6  ldr        r1, [pc, #0x110]
00128bc8  ldrb       r1, [r1, #0x12]
00128bca  add.w      r0, r0, r1, lsl #8
00128bce  uxth       r0, r0
00128bd0  str        r0, [sp, #0x14]
00128bd2  ldr        r0, [sp, #0x2c]
00128bd4  subs       r1, r0, #1
00128bd6  ldr        r0, [sp, #0x14]
00128bd8  add.w      r1, r1, r0, lsl #5
00128bdc  ldr        r0, [sp, #0x2c]
00128bde  sdiv       r0, r1, r0
00128be2  muls       r0, r5, r0
00128be4  uxth       r0, r0
00128be6  str        r0, [sp, #0x10]
00128be8  ldr        r1, [sp, #0x18]
00128bea  ldr        r0, [sp, #0x10]
00128bec  add        r0, r1
00128bee  str        r0, [sp, #0x18]
00128bf0  ldr        r0, [sp, #0x18]
00128bf2  sub.w      r0, sl, r0
00128bf6  str        r0, [sp, #0xc]
00128bf8  ldr        r1, [sp, #0x24]
00128bfa  ldr        r0, [sp, #0xc]
00128bfc  udiv       r0, r0, r1
00128c00  str        r0, [sp, #8]
00128c02  ldr        r1, [sp, #0x24]
00128c04  ldr        r0, [sp, #0xc]
00128c06  udiv       r2, r0, r1
00128c0a  mls        r1, r1, r2, r0
00128c0e  subs       r0, r0, r1
00128c10  str        r0, [sp, #0xc]
00128c12  add.w      r1, r4, r4, lsl #4
00128c16  ldr        r2, [pc, #0xcc]
00128c18  add.w      r1, r2, r1, lsl #3
00128c1c  ldr        r0, [sp, #0x28]
00128c1e  str        r0, [r1, #0x7c]
00128c20  movs       r1, #0
00128c22  add.w      r0, r4, r4, lsl #4
00128c26  add.w      r0, r2, r0, lsl #3
00128c2a  strb.w     r1, [r0, #0x78]
00128c2e  add.w      r1, r4, r4, lsl #4
00128c32  add.w      r1, r2, r1, lsl #3
00128c36  ldr        r0, [sp, #0x28]
00128c38  str        r0, [r1, #0x30]
00128c3a  movs       r1, #0
00128c3c  add.w      r0, r4, r4, lsl #4
00128c40  add.w      r0, r2, r0, lsl #3
00128c44  str        r1, [r0, #0x34]
00128c46  movs       r0, #0xe0
00128c48  add.w      r1, r4, r4, lsl #4
00128c4c  add.w      r1, r2, r1, lsl #3
00128c50  strb.w     r0, [r1, #0x84]
00128c54  movs       r0, #0x69
00128c56  add.w      r1, r4, r4, lsl #4
00128c5a  add.w      r1, r2, r1, lsl #3
00128c5e  strb.w     r0, [r1, #0x85]
00128c62  add.w      r0, r4, r4, lsl #4
00128c66  mov        r1, r2
00128c68  add.w      r0, r1, r0, lsl #3
00128c6c  str.w      sl, [r0, #8]
00128c70  add.w      r0, r4, r4, lsl #4
00128c74  add.w      r0, r1, r0, lsl #3
00128c78  str.w      fp, [r0, #0xc]
00128c7c  add.w      r1, r4, r4, lsl #4
00128c80  add.w      r1, r2, r1, lsl #3
00128c84  ldr        r0, [sp, #0x24]
00128c86  strh       r0, [r1, #0x10]
00128c88  add.w      r1, r4, r4, lsl #4
00128c8c  add.w      r1, r2, r1, lsl #3
00128c90  ldr        r0, [sp, #0x20]
00128c92  str        r0, [r1, #0x14]
00128c94  add.w      r1, r4, r4, lsl #4
00128c98  add.w      r1, r2, r1, lsl #3
00128c9c  ldr        r0, [sp, #0x18]
00128c9e  str        r0, [r1, #0x1c]
00128ca0  add.w      r1, r4, r4, lsl #4
00128ca4  add.w      r1, r2, r1, lsl #3
00128ca8  ldr        r0, [sp, #0x10]
00128caa  strh       r0, [r1, #0x20]
00128cac  add.w      r1, r4, r4, lsl #4
00128cb0  add.w      r1, r2, r1, lsl #3
00128cb4  ldr        r0, [sp, #0xc]
00128cb6  str        r0, [r1, #0x24]
00128cb8  add.w      r1, r4, r4, lsl #4
00128cbc  add.w      r1, r2, r1, lsl #3
00128cc0  ldr        r0, [sp, #8]
00128cc2  str        r0, [r1, #0x28]
00128cc4  add.w      r0, r4, r4, lsl #4
00128cc8  mov        r1, r2
00128cca  add.w      r0, r1, r0, lsl #3
00128cce  str        r6, [r0, #4]
00128cd0  movs       r0, #0
00128cd2  b          #0x128a4e
00128cd4  stm        r0!, {r3, r4, r5}
00128cd6  movs       r2, r2
00128cd8  cbnz       r0, #0x128d10
00128cda  movs       r2, r2
00128cdc  stm        r0!, {r3, r5}
00128cde  movs       r2, r2
00128ce0  cbnz       r2, #0x128d4a
00128ce2  movs       r2, r2
00128ce4  .data      ; c0b8
00128ce6  movs       r2, r2
00128ce8  push.w     {r4, r5, r6, r7, r8, lr}
00128cec  mov        r8, r0
00128cee  ldr.w      r4, [r8, #8]
00128cf2  ldr        r6, [r4, #0x7c]
00128cf4  ldr.w      r7, [r4, #0x80]
00128cf8  str        r1, [r4, #0x7c]
00128cfa  movs       r0, #0
00128cfc  str.w      r0, [r4, #0x80]
00128d00  movs       r3, #1
00128d02  lsls       r2, r3, #9
00128d04  movs       r1, #0
00128d06  ldr        r0, [pc, #0x40]
00128d08  bl         #0x128016
00128d0c  movs       r5, #0
00128d0e  b          #0x128d36
00128d10  movs       r1, #1
00128d12  mov        r0, r8
00128d14  bl         #0x12723c
00128d18  cmp        r0, #1
00128d1a  beq        #0x128d28
00128d1c  str        r6, [r4, #0x7c]
00128d1e  str.w      r7, [r4, #0x80]
00128d22  movs       r0, #0
00128d24  pop.w      {r4, r5, r6, r7, r8, pc}
00128d28  ldr.w      r0, [r4, #0x80]
00128d2c  add.w      r0, r0, #0x200
00128d30  str.w      r0, [r4, #0x80]
00128d34  adds       r5, r5, #1
00128d36  ldrh       r0, [r4, #0x10]
00128d38  cmp        r0, r5
00128d3a  bhi        #0x128d10
00128d3c  str        r6, [r4, #0x7c]
00128d3e  str.w      r7, [r4, #0x80]
00128d42  movs       r0, #1
00128d44  b          #0x128d24
00128d46  movs       r0, r0
00128d48  cbnz       r0, #0x128d80
00128d4a  movs       r2, r2
00128d4c  mov        r1, r0
00128d4e  ldr        r0, [pc, #0xc]
00128d50  ldrb       r2, [r0, r1]
00128d52  cbz        r2, #0x128d58
00128d54  mov        r0, r2
00128d56  bx         lr
00128d58  mov        r0, r1
00128d5a  b          #0x128d56
00128d5c  add        r0, sp, #0x2b0
00128d5e  movs       r2, r2
00128d60  mov        r1, r0
00128d62  ldr        r0, [pc, #0xc]
00128d64  ldrb       r2, [r0, r1]
00128d66  cbz        r2, #0x128d6c
00128d68  mov        r0, r2
00128d6a  bx         lr
00128d6c  mov        r0, r1
00128d6e  b          #0x128d6a
00128d70  add        r1, sp, #0x2b0
00128d72  movs       r2, r2
00128d74  push.w     {r4, r5, r6, r7, r8, lr}
00128d78  mov        r5, r0
00128d7a  movs       r3, #0x2d
00128d7c  movs       r2, #0
00128d7e  mov        r1, r2
00128d80  mov        r0, r2
00128d82  bl         #0x128000
00128d86  mov        r7, r0
00128d88  bl         #0x128848
00128d8c  mov        r4, r0
00128d8e  cbz        r4, #0x128dc4
00128d90  cmp        r5, #2
00128d92  beq        #0x128d98
00128d94  cmp        r5, #4
00128d96  bne        #0x128dc4
00128d98  movs       r6, #0
00128d9a  b          #0x128dbe
00128d9c  add.w      r0, r6, r6, lsl #2
00128da0  ldr        r1, [pc, #0x4c]
00128da2  ldrb.w     r0, [r1, r0, lsl #3]
00128da6  cmp        r0, #2
00128da8  beq        #0x128db6
00128daa  add.w      r0, r6, r6, lsl #2
00128dae  ldrb.w     r0, [r1, r0, lsl #3]
00128db2  cmp        r0, #4
00128db4  bne        #0x128dba
00128db6  movs       r4, #0
00128db8  b          #0x128dc2
00128dba  adds       r0, r6, #1
00128dbc  uxtb       r6, r0
00128dbe  cmp        r6, #4
00128dc0  blt        #0x128d9c
00128dc2  nop        
00128dc4  cbz        r4, #0x128dde
00128dc6  movs       r0, #0
00128dc8  str        r0, [r4, #0x24]
00128dca  cmp        r5, #1
00128dcc  beq        #0x128dd2
00128dce  cmp        r5, #3
00128dd0  bne        #0x128dde
00128dd2  bl         #0x123800
00128dd6  str        r0, [r4, #0x24]
00128dd8  ldr        r0, [r4, #0x24]
00128dda  cbnz       r0, #0x128dde
00128ddc  movs       r4, #0
00128dde  movs       r3, #0x2e
00128de0  movs       r2, #0
00128de2  mov        r1, r2
00128de4  mov        r0, r7
00128de6  bl         #0x128000
00128dea  mov        r0, r4
00128dec  pop.w      {r4, r5, r6, r7, r8, pc}
00128df0  .data      ; 20b8
00128df2  movs       r2, r2
00128df4  push.w     {r4, r5, r6, r7, r8, lr}
00128df8  mov        r8, r0
00128dfa  mov        r5, r1
00128dfc  cmp        r5, #0
00128dfe  beq        #0x128e90
00128e00  movs       r3, #0x2d
00128e02  movs       r2, #0
00128e04  mov        r1, r2
00128e06  mov        r0, r2
00128e08  bl         #0x128000
00128e0c  mov        r7, r0
00128e0e  movs       r3, #0x12
00128e10  mov.w      r2, #0x200
00128e14  mov.w      r1, #0xa00000
00128e18  ldr        r0, [pc, #0x78]
00128e1a  bl         #0x128000
00128e1e  ldr        r4, [pc, #0x74]
00128e20  add.w      r0, r4, #0x1d0
00128e24  ldr        r1, [pc, #0x70]
00128e26  ldrb       r1, [r1]
00128e28  ldr.w      r0, [r0, r1, lsl #2]
00128e2c  ldr        r1, [pc, #0x6c]
00128e2e  str        r0, [r1]
00128e30  add.w      r0, r4, #0x1dc
00128e34  ldr        r1, [pc, #0x60]
00128e36  ldrb       r1, [r1]
00128e38  ldr.w      r0, [r0, r1, lsl #2]
00128e3c  ldr        r1, [pc, #0x60]
00128e3e  str        r0, [r1]
00128e40  add.w      r0, r4, #0x1e8
00128e44  ldr        r1, [pc, #0x50]
00128e46  ldrb       r1, [r1]
00128e48  ldr.w      r0, [r0, r1, lsl #2]
00128e4c  ldr        r1, [pc, #0x54]
00128e4e  str        r0, [r1]
00128e50  add.w      r0, r4, #0x1ca
00128e54  ldr        r1, [pc, #0x40]
00128e56  ldrb       r1, [r1]
00128e58  ldrh.w     r0, [r0, r1, lsl #1]
00128e5c  ldr        r1, [pc, #0x48]
00128e5e  strh       r0, [r1]
00128e60  add.w      r0, r4, #0x1f4
00128e64  ldr        r1, [pc, #0x30]
00128e66  ldrb       r1, [r1]
00128e68  ldrh.w     r0, [r0, r1, lsl #2]
00128e6c  ldr        r1, [pc, #0x3c]
00128e6e  strh       r0, [r1]
00128e70  movs       r0, #0
00128e72  ldr        r1, [pc, #0x3c]
00128e74  str        r0, [r1]
00128e76  movs       r0, #1
00128e78  ldr        r1, [pc, #0x38]
00128e7a  strb       r0, [r1]
00128e7c  ldr        r6, [r5, #0x24]
00128e7e  cbz        r6, #0x128e84
00128e80  movs       r0, #0
00128e82  str        r0, [r6, #4]
00128e84  movs       r3, #0x2e
00128e86  movs       r2, #0
00128e88  mov        r1, r2
00128e8a  mov        r0, r7
00128e8c  bl         #0x128000
00128e90  pop.w      {r4, r5, r6, r7, r8, pc}
00128e94  add        r4, sp, #0xc0
00128e96  movs       r2, r2
00128e98  stm        r0!, {r1, r4, r5}
00128e9a  movs       r2, r2
00128e9c  stm        r0!, {r2, r3}
00128e9e  movs       r2, r2
00128ea0  stm        r0!, {r2, r3, r4}
00128ea2  movs       r2, r2
00128ea4  stm        r0!, {r2}
00128ea6  movs       r2, r2
00128ea8  stm        r0!, {r4}
00128eaa  movs       r2, r2
00128eac  stm        r0!, {r6}
00128eae  movs       r2, r2
00128eb0  stm        r0!, {r2, r3, r5}
00128eb2  movs       r2, r2
00128eb4  stm        r0!, {r0, r4, r5}
00128eb6  movs       r2, r2
00128eb8  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00128ebc  mov        sl, r0
00128ebe  mov        r8, r2
00128ec0  ldr.w      r0, [sl, #8]
00128ec4  str        r0, [sp]
00128ec6  ldr.w      fp, [pc, #0x15c]
00128eca  and        r0, r8, #0x80000000
00128ece  cbz        r0, #0x128ed2
00128ed0  mov        fp, r8
00128ed2  add        r1, sp, #4
00128ed4  ldr        r0, [sp]
00128ed6  bl         #0x127a12
00128eda  mov        r0, sl
00128edc  bl         #0x127de0
00128ee0  mov        r6, r0
00128ee2  cbnz       r6, #0x128eec
00128ee4  movs       r0, #0
00128ee6  add        sp, #0x10
00128ee8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00128eec  ldrb.w     r1, [sl, #1]
00128ef0  mov        r0, r6
00128ef2  bl         #0x129a22
00128ef6  mov        sb, r0
00128ef8  ldr        r5, [r6, #8]
00128efa  ldr        r0, [pc, #0x12c]
00128efc  ldrb       r0, [r0]
00128efe  and        r0, r0, #1
00128f02  cbnz       r0, #0x128f48
00128f04  ldrb       r0, [r6]
00128f06  cmp        r0, #0x2e
00128f08  bne        #0x128f16
00128f0a  add        r1, sp, #4
00128f0c  ldr        r0, [sp]
00128f0e  bl         #0x1279f4
00128f12  movs       r0, #0
00128f14  b          #0x128ee6
00128f16  ldr        r0, [sp, #0xc]
00128f18  cbz        r0, #0x128f48
00128f1a  movs       r1, #0x70
00128f1c  mov        r0, sl
00128f1e  bl         #0x127e08
00128f22  mov        r6, r0
00128f24  cbnz       r6, #0x128f32
00128f26  add        r1, sp, #4
00128f28  ldr        r0, [sp]
00128f2a  bl         #0x1279f4
00128f2e  movs       r0, #0
00128f30  b          #0x128ee6
00128f32  ldrb       r0, [r6, #1]
00128f34  cmp        r0, #0x2e
00128f36  bne        #0x128f48
00128f38  ldrb       r0, [r6, #2]
00128f3a  cbnz       r0, #0x128f48
00128f3c  add        r1, sp, #4
00128f3e  ldr        r0, [sp]
00128f40  bl         #0x1279f4
00128f44  movs       r0, #0
00128f46  b          #0x128ee6
00128f48  add        r1, sp, #4
00128f4a  ldr        r0, [sp]
00128f4c  bl         #0x1279f4
00128f50  and        r0, sb, #0x10
00128f54  cmp        r0, #0x10
00128f56  bne        #0x128f66
00128f58  cmp.w      r8, #1
00128f5c  bne        #0x128f62
00128f5e  ldr        r0, [pc, #0xcc]
00128f60  b          #0x128ee6
00128f62  movs       r0, #0
00128f64  b          #0x128ee6
00128f66  cbnz       r5, #0x128f6c
00128f68  movs       r0, #0
00128f6a  b          #0x128ee6
00128f6c  bic        r5, r5, #0xff000000
00128f70  and        r0, r8, #0x80000000
00128f74  cbz        r0, #0x128f9a
00128f76  movs       r4, #0
00128f78  b          #0x128f92
00128f7a  ldrb.w     r1, [fp, r4]
00128f7e  lsls       r0, r4, #3
00128f80  lsr.w      r0, r5, r0
00128f84  uxtb       r0, r0
00128f86  cmp        r1, r0
00128f88  beq        #0x128f8e
00128f8a  movs       r0, #0
00128f8c  b          #0x128ee6
00128f8e  adds       r0, r4, #1
00128f90  uxtb       r4, r0
00128f92  cmp        r4, #4
00128f94  blt        #0x128f7a
00128f96  mov        r0, r5
00128f98  b          #0x128ee6
00128f9a  movs       r4, #1
00128f9c  b          #0x12901c
00128f9e  lsl.w      r0, r8, r4
00128fa2  and        r0, r0, #0x80000000
00128fa6  cbz        r0, #0x12900e
00128fa8  subs       r0, r4, #1
00128faa  ldr.w      r0, [fp, r0, lsl #2]
00128fae  bic        r7, r0, #0xff000000
00128fb2  cbnz       r7, #0x128fb8
00128fb4  movs       r0, #0
00128fb6  b          #0x128ee6
00128fb8  movw       r0, #0x2a2a
00128fbc  cmp        r7, r0
00128fbe  bne        #0x128fc4
00128fc0  mov        r0, r5
00128fc2  b          #0x128ee6
00128fc4  movw       r0, #0x642a
00128fc8  cmp        r7, r0
00128fca  bne        #0x128fd8
00128fcc  and        r0, sb, #0x10
00128fd0  cmp        r0, #0x10
00128fd2  bne        #0x128fd8
00128fd4  mov        r0, r7
00128fd6  b          #0x128ee6
00128fd8  movw       r0, #0x662a
00128fdc  cmp        r7, r0
00128fde  bne        #0x128ff4
00128fe0  and        r0, sb, #0x10
00128fe4  cmp        r0, #0x10
00128fe6  beq        #0x128ff4
00128fe8  and        r0, sb, #8
00128fec  cmp        r0, #8
00128fee  beq        #0x128ff4
00128ff0  mov        r0, r5
00128ff2  b          #0x128ee6
00128ff4  movw       r0, #0x4141
00128ff8  cmp        r7, r0
00128ffa  bne        #0x129010
00128ffc  ldr        r0, [pc, #0x30]
00128ffe  cmp        r5, r0
00129000  beq        #0x129008
00129002  mov        r0, r7
00129004  cmp        r5, r0
00129006  bne        #0x129010
00129008  orr        r0, r5, #0x200000
0012900c  b          #0x128ee6
0012900e  b          #0x129018
00129010  cmp        r7, r5
00129012  bne        #0x129018
00129014  mov        r0, r5
00129016  b          #0x128ee6
00129018  adds       r0, r4, #1
0012901a  uxtb       r4, r0
0012901c  cmp        r4, #0x20
0012901e  blt        #0x128f9e
00129020  movs       r0, #0
00129022  b          #0x128ee6
00129024  add        r3, sp, #0x2d0
00129026  movs       r2, r2
00129028  stm        r0!, {r0, r1, r4, r5}
0012902a  movs       r2, r2
0012902c  movs       r0, #0x20
0012902e  movs       r0, r4
00129030  adcs       r1, r0
00129032  movs       r0, r4
00129034  push.w     {r4, r5, r6, r7, r8, lr}
00129038  mov        r4, r0
0012903a  mov        r5, r1
0012903c  mov        r7, r4
0012903e  movs       r1, #0
00129040  movs       r2, #0
00129042  b          #0x12908c
00129044  ldr        r0, [pc, #0x68]
00129046  lsls       r0, r2
00129048  and        r0, r0, #0x80000000
0012904c  cbz        r0, #0x129088
0012904e  adds       r0, r2, #1
00129050  ldr.w      ip, [pc, #0x5c]
00129054  lsl.w      ip, ip, r0
00129058  and        r0, ip, #0x80000000
0012905c  cbz        r0, #0x129088
0012905e  ldrh       r3, [r5, r1]
00129060  adds       r0, r2, #1
00129062  ldrb       r6, [r7, r0]
00129064  ldrb       r0, [r7, r2]
00129066  add.w      r0, r0, r6, lsl #8
0012906a  uxth       r6, r0
0012906c  cmp        r3, r6
0012906e  bne        #0x129076
00129070  adds       r0, r1, #2
00129072  uxtb       r1, r0
00129074  b          #0x12907c
00129076  movs       r0, #0
00129078  pop.w      {r4, r5, r6, r7, r8, pc}
0012907c  cbnz       r3, #0x129084
0012907e  subs       r0, r1, #2
00129080  uxtb       r1, r0
00129082  b          #0x129090
00129084  adds       r0, r2, #1
00129086  uxtb       r2, r0
00129088  adds       r0, r2, #1
0012908a  uxtb       r2, r0
0012908c  cmp        r2, #0x20
0012908e  blt        #0x129044
00129090  nop        
00129092  mov        r8, r1
00129094  add.w      r0, r1, r8, lsr #31
00129098  asrs       r0, r0, #1
0012909a  sub.w      r0, r1, r0, lsl #1
0012909e  cbnz       r0, #0x1290aa
001290a0  mov        ip, r1
001290a2  add.w      r0, ip, ip, lsr #31
001290a6  asrs       r0, r0, #1
001290a8  b          #0x1290ac
001290aa  movs       r0, #0
001290ac  uxtb       r0, r0
001290ae  b          #0x129078
001290b0  .data      ; cfff
001290b2  ldrb       r3, [r4, #0x1f]
001290b4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001290b8  sub        sp, #0xc
001290ba  mov        r7, r1
001290bc  mov        r4, r3
001290be  movs       r0, #0
001290c0  str        r0, [sp, #4]
001290c2  ldr        r0, [sp, #0xc]
001290c4  ldr        r6, [r0, #8]
001290c6  movs       r0, #0
001290c8  strb       r0, [r6, #1]
001290ca  ldr        r0, [sp, #0x14]
001290cc  cbz        r0, #0x1290d8
001290ce  cmp        r0, #1
001290d0  beq        #0x1290ec
001290d2  cmp        r0, #2
001290d4  bne        #0x129140
001290d6  b          #0x129122
001290d8  cmp        r7, #0
001290da  bge        #0x1290e8
001290dc  movs       r0, #0x19
001290de  strb       r0, [r6, #1]
001290e0  movs       r0, #0
001290e2  add        sp, #0x1c
001290e4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001290e8  mov        r8, r7
001290ea  b          #0x129148
001290ec  cmp        r7, #0
001290ee  ble        #0x129108
001290f0  ldr        r0, [r4, #0x1c]
001290f2  add        r0, r7
001290f4  adds       r0, r0, #1
001290f6  cbnz       r0, #0x129100
001290f8  movs       r0, #0x19
001290fa  strb       r0, [r6, #1]
001290fc  movs       r0, #0
001290fe  b          #0x1290e2
00129100  ldr        r0, [r4, #0x1c]
00129102  add.w      r8, r0, r7
00129106  b          #0x129120
00129108  rsbs       r1, r7, #0
0012910a  ldr        r0, [r4, #0x1c]
0012910c  cmp        r0, r1
0012910e  bhs        #0x129118
00129110  movs       r0, #0x19
00129112  strb       r0, [r6, #1]
00129114  movs       r0, #0
00129116  b          #0x1290e2
00129118  rsbs       r1, r7, #0
0012911a  ldr        r0, [r4, #0x1c]
0012911c  sub.w      r8, r0, r1
00129120  b          #0x129148
00129122  cmp        r7, #0
00129124  bgt        #0x12912e
00129126  rsbs       r1, r7, #0
00129128  ldr        r0, [r4, #8]
0012912a  cmp        r0, r1
0012912c  bhs        #0x129136
0012912e  movs       r0, #0x19
00129130  strb       r0, [r6, #1]
00129132  movs       r0, #0
00129134  b          #0x1290e2
00129136  rsbs       r1, r7, #0
00129138  ldr        r0, [r4, #8]
0012913a  sub.w      r8, r0, r1
0012913e  b          #0x129148
00129140  movs       r0, #0x19
00129142  strb       r0, [r6, #1]
00129144  movs       r0, #0
00129146  b          #0x1290e2
00129148  nop        
0012914a  ldr        r0, [r4, #8]
0012914c  cmp        r0, r8
0012914e  bhs        #0x129158
00129150  movs       r0, #6
00129152  strb       r0, [r6, #1]
00129154  movs       r0, #0
00129156  b          #0x1290e2
00129158  ldrh       r0, [r6, #0x10]
0012915a  lsls       r0, r0, #9
0012915c  udiv       sb, r8, r0
00129160  ldr        r0, [r4, #4]
00129162  str        r0, [r4, #0x14]
00129164  ldr        r0, [r4, #0x24]
00129166  cmp        r0, #0
00129168  beq        #0x12922a
0012916a  ldrb       r0, [r4]
0012916c  cmp        r0, #1
0012916e  bne        #0x1291fa
00129170  cmp.w      sb, #0
00129174  beq        #0x1291fa
00129176  ldr        r5, [r4, #0x24]
00129178  strb       r0, [r5, #0xd]
0012917a  b          #0x1291e8
0012917c  ldrb       r1, [r5, #0xd]
0012917e  ldr        r0, [r5]
00129180  ldr.w      r0, [r0, r1, lsl #2]
00129184  and        r0, r0, #0x80000000
00129188  cbz        r0, #0x1291c8
0012918a  ldrb       r1, [r5, #0xd]
0012918c  ldr        r0, [r5]
0012918e  ldr.w      r0, [r0, r1, lsl #2]
00129192  bic        sl, r0, #0x80000000
00129196  cmp        sb, sl
00129198  bls        #0x1291b4
0012919a  sub.w      sb, sb, sl
0012919e  ldrb       r0, [r5, #0xd]
001291a0  subs       r0, r0, #1
001291a2  ldr        r1, [r5]
001291a4  ldr.w      r0, [r1, r0, lsl #2]
001291a8  add        r0, sl
001291aa  str        r0, [r4, #0x14]
001291ac  ldrb       r0, [r5, #0xd]
001291ae  adds       r0, r0, #1
001291b0  strb       r0, [r5, #0xd]
001291b2  b          #0x1291e8
001291b4  ldrb       r0, [r5, #0xd]
001291b6  subs       r0, r0, #1
001291b8  ldr        r1, [r5]
001291ba  ldr.w      r0, [r1, r0, lsl #2]
001291be  add        r0, sb
001291c0  str        r0, [r4, #0x14]
001291c2  movs       r0, #1
001291c4  str        r0, [sp, #4]
001291c6  b          #0x1291f8
001291c8  sub.w      sb, sb, #1
001291cc  ldrb       r1, [r5, #0xd]
001291ce  ldr        r0, [r5]
001291d0  ldr.w      r0, [r0, r1, lsl #2]
001291d4  str        r0, [r4, #0x14]
001291d6  cmp.w      sb, #0
001291da  bne        #0x1291e2
001291dc  movs       r0, #1
001291de  str        r0, [sp, #4]
001291e0  b          #0x1291f8
001291e2  ldrb       r0, [r5, #0xd]
001291e4  adds       r0, r0, #1
001291e6  strb       r0, [r5, #0xd]
001291e8  ldrb       r1, [r5, #0xd]
001291ea  ldr        r0, [r5]
001291ec  ldr.w      r0, [r0, r1, lsl #2]
001291f0  cbz        r0, #0x1291f8
001291f2  ldrb       r0, [r5, #0xd]
001291f4  cmp        r0, #0x80
001291f6  blt        #0x12917c
001291f8  nop        
001291fa  ldrb       r0, [r4]
001291fc  cmp        r0, #2
001291fe  bne        #0x12922a
00129200  ldr.w      fp, [r4, #0x24]
00129204  mov        r1, r4
00129206  ldr        r0, [sp, #0xc]
00129208  bl         #0x128df4
0012920c  ldr.w      r0, [fp]
00129210  cbnz       r0, #0x129224
00129212  ldrh       r0, [r6, #0x10]
00129214  add.w      r0, r8, r0, lsl #9
00129218  subs       r0, r0, #1
0012921a  ldrh       r1, [r6, #0x10]
0012921c  lsls       r1, r1, #9
0012921e  udiv       sb, r0, r1
00129222  b          #0x12922a
00129224  movs       r0, #1
00129226  str.w      r0, [fp, #4]
0012922a  ldr        r0, [sp, #4]
0012922c  cmp        r0, #0
0012922e  ble        #0x12924a
00129230  movs       r0, #0xff
00129232  strb       r0, [r5, #0xd]
00129234  ldrh       r0, [r6, #0x10]
00129236  lsls       r0, r0, #9
00129238  udiv       r1, r8, r0
0012923c  mls        r0, r0, r1, r8
00129240  str        r0, [r4, #0x18]
00129242  str.w      r8, [r4, #0x1c]
00129246  movs       r0, #1
00129248  b          #0x1290e2
0012924a  ldr        r0, [r4, #0x14]
0012924c  str        r0, [sp, #8]
0012924e  b          #0x129272
00129250  mov        r1, r4
00129252  ldr        r0, [sp, #0xc]
00129254  bl         #0x126d58
00129258  str        r0, [sp, #8]
0012925a  ldr        r0, [sp, #8]
0012925c  cbz        r0, #0x129268
0012925e  ldr        r0, [sp, #8]
00129260  str        r0, [r4, #0x14]
00129262  sub.w      sb, sb, #1
00129266  b          #0x129272
00129268  ldrb       r0, [r6, #1]
0012926a  cbnz       r0, #0x12926e
0012926c  b          #0x129278
0012926e  movs       r0, #0
00129270  b          #0x1290e2
00129272  cmp.w      sb, #0
00129276  bne        #0x129250
00129278  nop        
0012927a  ldrb       r0, [r4]
0012927c  cmp        r0, #1
0012927e  bne        #0x12928a
00129280  ldr        r0, [r4, #0x24]
00129282  cbz        r0, #0x12928a
00129284  ldr        r5, [r4, #0x24]
00129286  movs       r0, #0xff
00129288  strb       r0, [r5, #0xd]
0012928a  ldrh       r0, [r6, #0x10]
0012928c  lsls       r0, r0, #9
0012928e  udiv       r1, r8, r0
00129292  mls        r0, r0, r1, r8
00129296  str        r0, [r4, #0x18]
00129298  str.w      r8, [r4, #0x1c]
0012929c  movs       r0, #1
0012929e  b          #0x1290e2
001292a0  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001292a4  mov        sb, r0
001292a6  mov        r5, r1
001292a8  mov        sl, r2
001292aa  mov.w      r8, #0
001292ae  movs       r3, #1
001292b0  movs       r2, #8
001292b2  movs       r1, #0x20
001292b4  mov        r0, sp
001292b6  bl         #0x128016
001292ba  cbnz       r5, #0x1292ca
001292bc  mov        r2, sl
001292be  mov        r1, r5
001292c0  mov        r0, sb
001292c2  bl         #0x128eb8
001292c6  mov        r8, r0
001292c8  b          #0x129344
001292ca  ldrh       r0, [r5]
001292cc  movw       r1, #0xfeff
001292d0  cmp        r0, r1
001292d2  beq        #0x129322
001292d4  mov        r0, sb
001292d6  bl         #0x127de0
001292da  mov        r6, r0
001292dc  cbnz       r6, #0x1292e4
001292de  movs       r0, #0
001292e0  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001292e4  movs       r4, #0
001292e6  b          #0x12930a
001292e8  ldrb       r0, [r5, r4]
001292ea  cmp        r0, #0x61
001292ec  ble        #0x129300
001292ee  ldrb       r0, [r5, r4]
001292f0  cmp        r0, #0x7a
001292f2  bge        #0x129300
001292f4  ldrb       r0, [r5, r4]
001292f6  subs       r0, #0x20
001292f8  uxtb       r0, r0
001292fa  strb.w     r0, [sp, r4]
001292fe  b          #0x129306
00129300  ldrb       r0, [r5, r4]
00129302  strb.w     r0, [sp, r4]
00129306  adds       r0, r4, #1
00129308  uxtb       r4, r0
0012930a  cmp        r4, #8
0012930c  bge        #0x129314
0012930e  ldrb       r0, [r5, r4]
00129310  cmp        r0, #0
00129312  bne        #0x1292e8
00129314  mov        r2, sl
00129316  mov        r1, sp
00129318  mov        r0, r6
0012931a  bl         #0x123ec8
0012931e  mov        r8, r0
00129320  b          #0x129344
00129322  mov        r2, sl
00129324  mov        r1, r5
00129326  mov        r0, sb
00129328  bl         #0x128eb8
0012932c  mov        r8, r0
0012932e  cmp.w      r8, #0
00129332  beq        #0x129344
00129334  adds       r1, r5, #2
00129336  mov        r0, sb
00129338  bl         #0x129630
0012933c  mov        r7, r0
0012933e  cbnz       r7, #0x129344
00129340  mov.w      r8, #0
00129344  bic        r0, r8, #0xff000000
00129348  b          #0x1292e0
0012934a  movs       r0, r0
0012934c  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129350  sub        sp, #8
00129352  mov        r7, r0
00129354  mov        fp, r1
00129356  movs       r6, #0
00129358  movs       r0, #0
0012935a  str        r0, [sp]
0012935c  ldr        r0, [sp, #0x10]
0012935e  str        r0, [sp, #4]
00129360  ldrb       r0, [r7, #1]
00129362  cmp        r0, #2
00129364  bne        #0x129372
00129366  mov.w      sl, #0x6e
0012936a  movs       r4, #0xf
0012936c  mvn        sb, #0xc0000000
00129370  b          #0x12937c
00129372  mov.w      sl, #0x70
00129376  movs       r4, #0xd
00129378  ldr.w      sb, [pc, #0xb0]
0012937c  b          #0x12942a
0012937e  and        r1, sl, #0xff
00129382  mov        r0, r7
00129384  bl         #0x127e08
00129388  mov        r5, r0
0012938a  cbz        r5, #0x129398
0012938c  ldrb       r0, [r7, #1]
0012938e  cmp        r0, #2
00129390  beq        #0x1293a4
00129392  ldrb       r0, [r5]
00129394  cmp        r0, #0xe5
00129396  bne        #0x1293a4
00129398  mul        r0, r6, r4
0012939c  uxth       r0, r0
0012939e  add        sp, #0x14
001293a0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001293a4  ldrb       r0, [r7, #1]
001293a6  cmp        r0, #2
001293a8  beq        #0x1293b8
001293aa  ldrb       r0, [r5, #0xb]
001293ac  cmp        r0, #0xf
001293ae  beq        #0x1293b8
001293b0  mul        r0, r6, r4
001293b4  uxth       r0, r0
001293b6  b          #0x12939e
001293b8  ldrb       r0, [r7, #1]
001293ba  cmp        r0, #2
001293bc  beq        #0x1293cc
001293be  ldrb       r0, [r5, #0xb]
001293c0  cmp        r0, #0xf
001293c2  beq        #0x1293cc
001293c4  mul        r0, r6, r4
001293c8  uxth       r0, r0
001293ca  b          #0x12939e
001293cc  ldrb       r0, [r7, #1]
001293ce  cmp        r0, #2
001293d0  bne        #0x1293e4
001293d2  ldrb       r1, [r5]
001293d4  ldr        r0, [sp]
001293d6  adds       r0, #0xc0
001293d8  cmp        r1, r0
001293da  beq        #0x1293e4
001293dc  mul        r0, r6, r4
001293e0  uxth       r0, r0
001293e2  b          #0x12939e
001293e4  ldrb       r0, [r7, #1]
001293e6  cmp        r0, #2
001293e8  bne        #0x1293f6
001293ea  ldrb       r0, [r5]
001293ec  cmp        r0, #0xc0
001293ee  bne        #0x1293f6
001293f0  movs       r0, #1
001293f2  str        r0, [sp]
001293f4  b          #0x12942a
001293f6  mul        r0, r6, r4
001293fa  add.w      r1, fp, r0, lsl #1
001293fe  mov        r3, sb
00129400  add        r2, sp, #4
00129402  mov        r0, r5
00129404  bl         #0x129e68
00129408  mov        r8, r0
0012940a  cmp.w      r8, #0
0012940e  bne        #0x129418
00129410  mul        r0, r6, r4
00129414  uxth       r0, r0
00129416  b          #0x12939e
00129418  cmp        r8, r4
0012941a  bne        #0x129422
0012941c  adds       r0, r6, #1
0012941e  uxth       r6, r0
00129420  b          #0x12942a
00129422  mla        r0, r6, r4, r8
00129426  uxth       r0, r0
00129428  b          #0x12939e
0012942a  b          #0x12937e
0012942c  .data      ; cfff
0012942e  ldrb       r3, [r4, #0x1f]
00129430  push       {r4, r5, lr}
00129432  mov        r1, r0
00129434  ldr        r0, [r1, #8]
00129436  adds       r0, r0, #1
00129438  str        r0, [r1, #8]
0012943a  ldr        r2, [r1, #8]
0012943c  movs       r3, #0
0012943e  b          #0x12946c
00129440  ldr        r0, [r1]
00129442  ldr.w      r4, [r0, r3, lsl #2]
00129446  and        r0, r4, #0x80000000
0012944a  cbz        r0, #0x129468
0012944c  bic        r0, r4, #0x80000000
00129450  cmp        r0, r2
00129452  bhs        #0x12945c
00129454  bic        r0, r4, #0x80000000
00129458  subs       r2, r2, r0
0012945a  b          #0x12946a
0012945c  subs       r0, r3, #1
0012945e  ldr        r5, [r1]
00129460  ldr.w      r0, [r5, r0, lsl #2]
00129464  add        r0, r2
00129466  pop        {r4, r5, pc}
00129468  subs       r2, r2, #1
0012946a  adds       r3, r3, #1
0012946c  cmp        r3, #0x80
0012946e  blo        #0x129440
00129470  movs       r0, #0
00129472  b          #0x129466
00129474  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129478  sub        sp, #0x10
0012947a  mov        sb, r0
0012947c  mov        r8, r2
0012947e  ldr.w      r0, [sb, #8]
00129482  str        r0, [sp]
00129484  cmp.w      r8, #0
00129488  bne        #0x129492
0012948a  movs       r0, #0
0012948c  add        sp, #0x1c
0012948e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129492  ldr.w      fp, [pc, #0x11c]
00129496  and        r0, r8, #0x80000000
0012949a  cbz        r0, #0x12949e
0012949c  mov        fp, r8
0012949e  add        r1, sp, #4
001294a0  ldr        r0, [sp]
001294a2  bl         #0x127a12
001294a6  mov        r0, sb
001294a8  bl         #0x127de0
001294ac  mov        r4, r0
001294ae  cbnz       r4, #0x1294b4
001294b0  movs       r0, #0
001294b2  b          #0x12948c
001294b4  ldrb.w     r1, [sb, #1]
001294b8  mov        r0, r4
001294ba  bl         #0x129a22
001294be  mov        sl, r0
001294c0  ldrb.w     r0, [sb, #1]
001294c4  cmp        r0, #2
001294c6  bne        #0x1294d8
001294c8  ldrb       r7, [r4, #1]
001294ca  mov        r2, r7
001294cc  mov        r0, sb
001294ce  ldr        r1, [sp, #0x14]
001294d0  bl         #0x129b28
001294d4  mov        r5, r0
001294d6  b          #0x12951c
001294d8  ldr        r5, [r4, #8]
001294da  ldr        r0, [pc, #0xd8]
001294dc  ldrb       r0, [r0]
001294de  and        r0, r0, #1
001294e2  cbnz       r0, #0x12951c
001294e4  ldrb       r0, [r4]
001294e6  cmp        r0, #0x2e
001294e8  bne        #0x1294f6
001294ea  add        r1, sp, #4
001294ec  ldr        r0, [sp]
001294ee  bl         #0x1279f4
001294f2  movs       r0, #0
001294f4  b          #0x12948c
001294f6  ldr        r0, [sp, #0xc]
001294f8  cbz        r0, #0x12951c
001294fa  movs       r1, #0x70
001294fc  mov        r0, sb
001294fe  bl         #0x127e08
00129502  mov        r4, r0
00129504  cbz        r4, #0x129510
00129506  ldrb       r0, [r4, #1]
00129508  cmp        r0, #0x2e
0012950a  bne        #0x12951c
0012950c  ldrb       r0, [r4, #2]
0012950e  cbnz       r0, #0x12951c
00129510  add        r1, sp, #4
00129512  ldr        r0, [sp]
00129514  bl         #0x1279f4
00129518  movs       r0, #0
0012951a  b          #0x12948c
0012951c  add        r1, sp, #4
0012951e  ldr        r0, [sp]
00129520  bl         #0x1279f4
00129524  cbnz       r5, #0x12952a
00129526  movs       r0, #0
00129528  b          #0x12948c
0012952a  bic        r5, r5, #0xff000000
0012952e  movs       r7, #0
00129530  b          #0x1295a8
00129532  lsl.w      r0, r8, r7
00129536  and        r0, r0, #0x80000000
0012953a  cbz        r0, #0x12959a
0012953c  subs       r0, r7, #1
0012953e  ldr.w      r0, [fp, r0, lsl #2]
00129542  bic        r6, r0, #0xff000000
00129546  cbnz       r6, #0x12954c
00129548  movs       r0, #0
0012954a  b          #0x12948c
0012954c  movw       r0, #0x2a2a
00129550  cmp        r6, r0
00129552  bne        #0x129558
00129554  mov        r0, r5
00129556  b          #0x12948c
00129558  movw       r0, #0x642a
0012955c  cmp        r6, r0
0012955e  bne        #0x12956c
00129560  and        r0, sl, #0x10
00129564  cmp        r0, #0x10
00129566  bne        #0x12956c
00129568  mov        r0, r6
0012956a  b          #0x12948c
0012956c  movw       r0, #0x662a
00129570  cmp        r6, r0
00129572  bne        #0x129580
00129574  and        r0, sl, #0x20
00129578  cmp        r0, #0x20
0012957a  bne        #0x129580
0012957c  mov        r0, r5
0012957e  b          #0x12948c
00129580  movw       r0, #0x4141
00129584  cmp        r6, r0
00129586  bne        #0x12959c
00129588  ldr        r0, [pc, #0x2c]
0012958a  cmp        r5, r0
0012958c  beq        #0x129594
0012958e  mov        r0, r6
00129590  cmp        r5, r0
00129592  bne        #0x12959c
00129594  orr        r0, r5, #0x200000
00129598  b          #0x12948c
0012959a  b          #0x1295a4
0012959c  cmp        r6, r5
0012959e  bne        #0x1295a4
001295a0  mov        r0, r5
001295a2  b          #0x12948c
001295a4  adds       r0, r7, #1
001295a6  uxtb       r7, r0
001295a8  cmp        r7, #0x20
001295aa  blt        #0x129532
001295ac  movs       r0, #0
001295ae  b          #0x12948c
001295b0  add        r3, sp, #0x2d0
001295b2  movs       r2, r2
001295b4  stm        r0!, {r0, r1, r4, r5}
001295b6  movs       r2, r2
001295b8  adcs       r1, r0
001295ba  movs       r0, r4
001295bc  push       {r4, r5, r6, r7, lr}
001295be  mov        r3, r0
001295c0  mov        r5, r1
001295c2  movs       r1, #0
001295c4  movs       r2, #0
001295c6  b          #0x129608
001295c8  ldr        r0, [pc, #0x60]
001295ca  lsls       r0, r2
001295cc  and        r0, r0, #0x80000000
001295d0  cbz        r0, #0x129604
001295d2  adds       r0, r2, #1
001295d4  ldr        r7, [pc, #0x54]
001295d6  lsls       r7, r0
001295d8  and        r0, r7, #0x80000000
001295dc  cbz        r0, #0x129604
001295de  ldrh       r0, [r5, r1]
001295e0  sxth       r4, r0
001295e2  cbnz       r4, #0x1295e6
001295e4  b          #0x12960c
001295e6  adds       r0, r2, #1
001295e8  ldrb       r6, [r3, r0]
001295ea  ldrb       r0, [r3, r2]
001295ec  add.w      r0, r0, r6, lsl #8
001295f0  sxth       r6, r0
001295f2  cmp        r4, r6
001295f4  bne        #0x1295fc
001295f6  adds       r0, r1, #2
001295f8  uxtb       r1, r0
001295fa  b          #0x129600
001295fc  movs       r0, #0
001295fe  pop        {r4, r5, r6, r7, pc}
00129600  adds       r0, r2, #1
00129602  uxtb       r2, r0
00129604  adds       r0, r2, #1
00129606  uxtb       r2, r0
00129608  cmp        r2, #0x20
0012960a  blt        #0x1295c8
0012960c  nop        
0012960e  mov        r7, r1
00129610  add.w      r0, r1, r7, lsr #31
00129614  asrs       r0, r0, #1
00129616  sub.w      r0, r1, r0, lsl #1
0012961a  cbnz       r0, #0x129626
0012961c  mov        ip, r1
0012961e  add.w      r0, ip, ip, lsr #31
00129622  asrs       r0, r0, #1
00129624  b          #0x129628
00129626  movs       r0, #0
00129628  uxtb       r0, r0
0012962a  b          #0x1295fe
0012962c  .data      ; cfff
0012962e  ldrb       r3, [r4, #0x1f]
00129630  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129634  mov        r8, r0
00129636  mov        r7, r1
00129638  ldr.w      sl, [r8, #8]
0012963c  mov        r1, sp
0012963e  mov        r0, sl
00129640  bl         #0x127a12
00129644  mov.w      sb, #0
00129648  movs       r4, #0
0012964a  movs       r3, #0x2d
0012964c  movs       r2, #0
0012964e  mov        r1, r2
00129650  mov        r0, r2
00129652  bl         #0x128000
00129656  mov        fp, r0
00129658  b          #0x1296b0
0012965a  movs       r1, #0x70
0012965c  mov        r0, r8
0012965e  bl         #0x127e08
00129662  mov        r6, r0
00129664  cbz        r6, #0x129672
00129666  ldrb       r0, [r6, #0xb]
00129668  cmp        r0, #0xf
0012966a  bne        #0x129672
0012966c  ldrb       r0, [r6]
0012966e  cmp        r0, #0xe5
00129670  bne        #0x129680
00129672  ldrh.w     r0, [r7, r4, lsl #1]
00129676  cbnz       r0, #0x12967c
00129678  movs       r5, #1
0012967a  b          #0x12967e
0012967c  movs       r5, #0
0012967e  b          #0x1296b2
00129680  add.w      r1, r7, r4, lsl #1
00129684  mov        r0, r6
00129686  bl         #0x129034
0012968a  mov        sb, r0
0012968c  cmp.w      sb, #0
00129690  bne        #0x129696
00129692  movs       r5, #0
00129694  b          #0x1296b2
00129696  cmp.w      sb, #0xd
0012969a  bne        #0x1296ac
0012969c  add.w      r0, r4, #0xd
001296a0  uxth       r4, r0
001296a2  ldrh.w     r0, [r7, r4, lsl #1]
001296a6  cbnz       r0, #0x1296b0
001296a8  movs       r5, #1
001296aa  b          #0x1296b2
001296ac  movs       r5, #1
001296ae  b          #0x1296b2
001296b0  b          #0x12965a
001296b2  nop        
001296b4  mov        r1, sp
001296b6  mov        r0, sl
001296b8  bl         #0x1279f4
001296bc  movs       r3, #0x2e
001296be  movs       r2, #0
001296c0  mov        r1, r2
001296c2  mov        r0, fp
001296c4  bl         #0x128000
001296c8  mov        r0, r5
001296ca  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001296ce  mov        r2, r0
001296d0  movs       r1, #0
001296d2  b          #0x1296e4
001296d4  adds       r0, r1, #1
001296d6  ldrh.w     r0, [r2, r0, lsl #1]
001296da  cbnz       r0, #0x1296e0
001296dc  mov        r0, r1
001296de  bx         lr
001296e0  adds       r0, r1, #1
001296e2  uxth       r1, r0
001296e4  cmp        r1, #0xff
001296e6  ble        #0x1296d4
001296e8  movs       r0, #0
001296ea  b          #0x1296de
001296ec  push.w     {r4, r5, r6, r7, r8, lr}
001296f0  ldrb       r2, [r1]
001296f2  ldr        r4, [r1, #0x24]
001296f4  and        r2, r2, #0x7f
001296f8  cmp        r2, #2
001296fa  beq        #0x129712
001296fc  movs       r5, #0
001296fe  cbz        r4, #0x129736
00129700  ldrd       r3, r2, [r4, #4]
00129704  cmp        r2, r3
00129706  bhs        #0x129736
00129708  mov        r0, r4
0012970a  pop.w      {r4, r5, r6, r7, r8, lr}
0012970e  b.w        #0x129430
00129712  ldrd       r3, r2, [r4]
00129716  cmp        r2, r3
00129718  bhs        #0x12972a
0012971a  ldr        r1, [r1, #0x14]
0012971c  bl         #0x1274c8
00129720  ldr        r1, [r4, #4]
00129722  adds       r1, r1, #1
00129724  str        r1, [r4, #4]
00129726  pop.w      {r4, r5, r6, r7, r8, pc}
0012972a  bl         #0x127af4
0012972e  ldr        r1, [r4, #4]
00129730  adds       r1, r1, #1
00129732  str        r1, [r4, #4]
00129734  b          #0x129726
00129736  cbz        r4, #0x129754
00129738  ldrb       r2, [r4, #0xd]
0012973a  cmp        r2, #0xff
0012973c  beq        #0x129754
0012973e  ldr        r3, [r4]
00129740  ldr.w      r6, [r3, r2, lsl #2]
00129744  cmp        r6, #0
00129746  beq        #0x129750
00129748  bge        #0x12976e
0012974a  mov.w      r5, #2
0012974e  b          #0x129754
00129750  mov.w      r5, #1
00129754  ldr        r1, [r1, #0x14]
00129756  bl         #0x1274c8
0012975a  cbz        r0, #0x129772
0012975c  cbz        r4, #0x129764
0012975e  ldr        r1, [r4, #8]
00129760  adds       r1, r1, #1
00129762  str        r1, [r4, #8]
00129764  cmp        r5, #0
00129766  beq        #0x129726
00129768  cmp        r5, #1
0012976a  beq        #0x129776
0012976c  b          #0x129798
0012976e  mov        r0, r6
00129770  b          #0x129726
00129772  movs       r0, #0
00129774  b          #0x129726
00129776  ldrb       r1, [r4, #0xd]
00129778  ldr        r2, [r4]
0012977a  subs       r3, r1, #1
0012977c  ldr.w      r3, [r2, r3, lsl #2]
00129780  adds       r3, r3, #1
00129782  cmp        r3, r0
00129784  bne        #0x12978e
00129786  ldr        r3, [pc, #0x58]
00129788  str.w      r3, [r2, r1, lsl #2]
0012978c  b          #0x129798
0012978e  str.w      r0, [r2, r1, lsl #2]
00129792  ldrb       r1, [r4, #0xd]
00129794  adds       r1, r1, #1
00129796  strb       r1, [r4, #0xd]
00129798  cmp        r5, #2
0012979a  bne        #0x1297c0
0012979c  ldrb       r1, [r4, #0xd]
0012979e  ldr        r2, [r4]
001297a0  subs       r3, r1, #1
001297a2  ldr.w      r7, [r2, r3, lsl #2]
001297a6  bic        r3, r6, #0x80000000
001297aa  adds       r3, r3, #1
001297ac  add        r3, r7
001297ae  cmp        r3, r0
001297b0  bne        #0x1297bc
001297b2  adds       r6, r6, #1
001297b4  str.w      r6, [r2, r1, lsl #2]
001297b8  movs       r5, #0
001297ba  b          #0x1297c0
001297bc  adds       r1, r1, #1
001297be  strb       r1, [r4, #0xd]
001297c0  ldrb       r1, [r4, #0xd]
001297c2  cmp        r1, #0x80
001297c4  beq        #0x1297cc
001297c6  cmp        r5, #2
001297c8  beq        #0x1297d2
001297ca  b          #0x1297d8
001297cc  movs       r1, #0xff
001297ce  strb       r1, [r4, #0xd]
001297d0  b          #0x1297d8
001297d2  ldr        r2, [r4]
001297d4  str.w      r0, [r2, r1, lsl #2]
001297d8  ldr        r1, [r4, #4]
001297da  adds       r1, r1, #1
001297dc  str        r1, [r4, #4]
001297de  b          #0x129726
001297e0  movs       r1, r0
001297e2  strh       r0, [r0]
001297e4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001297e8  sub        sp, #0xc
001297ea  mov        r8, r0
001297ec  mov        r5, r1
001297ee  mov        r7, r3
001297f0  ldr.w      r6, [r8, #8]
001297f4  ldrb.w     r1, [r6, #0x78]
001297f8  add.w      r0, r6, #0x30
001297fc  ldr.w      r0, [r0, r1, lsl #3]
00129800  str        r0, [r6, #0x7c]
00129802  movs       r1, #0
00129804  ldrb.w     r2, [r6, #0x78]
00129808  add.w      r0, r6, #0x30
0012980c  add.w      r0, r0, r2, lsl #3
00129810  str        r1, [r0, #4]
00129812  movs       r0, #0
00129814  str.w      r0, [r6, #0x80]
00129818  cbnz       r5, #0x129820
0012981a  add        sp, #0x1c
0012981c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129820  movs       r0, #0xe0
00129822  strb.w     r0, [r6, #0x84]
00129826  ldrh       r0, [r5]
00129828  movw       r1, #0xfeff
0012982c  cmp        r0, r1
0012982e  beq        #0x12983e
00129830  cmp        r7, #0x20
00129832  bne        #0x129838
00129834  movs       r0, #0xb
00129836  b          #0x12983a
00129838  movs       r0, #8
0012983a  mov        fp, r0
0012983c  b          #0x129846
0012983e  mov        r0, r5
00129840  bl         #0x1296ce
00129844  mov        fp, r0
00129846  b          #0x129926
00129848  movs       r3, #0x2d
0012984a  movs       r2, #0
0012984c  mov        r1, r2
0012984e  mov        r0, r2
00129850  bl         #0x128000
00129854  str        r0, [sp, #8]
00129856  movs       r1, #0x6e
00129858  mov        r0, r8
0012985a  bl         #0x127e08
0012985e  mov        r4, r0
00129860  cbnz       r4, #0x129864
00129862  b          #0x129928
00129864  ldrb       r0, [r4]
00129866  cbnz       r0, #0x12986c
00129868  movs       r4, #0
0012986a  b          #0x129928
0012986c  ldrb.w     r2, [r8, #1]
00129870  movs       r1, #1
00129872  mov        r0, r4
00129874  bl         #0x1271c4
00129878  cmp        r0, #0
0012987a  ble        #0x12991a
0012987c  ldrb.w     r0, [r8, #1]
00129880  cmp        r0, #2
00129882  bne        #0x1298a8
00129884  ldrb       r0, [r4, #1]
00129886  str        r0, [sp, #4]
00129888  ldrb       r0, [r4, #4]
0012988a  str        r0, [sp]
0012988c  mov        r1, r5
0012988e  mov        r0, r8
00129890  ldr        r2, [sp, #4]
00129892  bl         #0x129b28
00129896  mov        sl, r0
00129898  cmp.w      sl, #0
0012989c  beq        #0x12991a
0012989e  ldr        r0, [sp]
001298a0  ands       r0, r7
001298a2  cmp        r0, r7
001298a4  bne        #0x12991a
001298a6  b          #0x129928
001298a8  ldrh       r0, [r5]
001298aa  movw       r1, #0xfeff
001298ae  cmp        r0, r1
001298b0  beq        #0x1298ce
001298b2  ldrb       r0, [r4, #0xb]
001298b4  cmp        r0, #0xf
001298b6  beq        #0x1298ce
001298b8  movs       r3, #2
001298ba  mov        r2, fp
001298bc  mov        r1, r5
001298be  mov        r0, r4
001298c0  bl         #0x128016
001298c4  cbnz       r0, #0x1298ce
001298c6  ldrb       r0, [r4, #0xb]
001298c8  cmp        r0, r7
001298ca  bne        #0x1298ce
001298cc  b          #0x129928
001298ce  ldrh       r0, [r5]
001298d0  movw       r1, #0xfeff
001298d4  cmp        r0, r1
001298d6  bne        #0x12991a
001298d8  ldrb       r0, [r4, #0xb]
001298da  cmp        r0, #0xf
001298dc  bne        #0x12991a
001298de  adds       r1, r5, #2
001298e0  mov        r0, r4
001298e2  bl         #0x129034
001298e6  mov        sb, r0
001298e8  cmp.w      sb, #0
001298ec  ble        #0x12991a
001298ee  cmp.w      sb, #0xd
001298f2  bne        #0x12990e
001298f4  add.w      r1, r5, #0x1c
001298f8  mov        r0, r8
001298fa  bl         #0x129630
001298fe  cmp        r0, #1
00129900  bne        #0x12991a
00129902  movs       r1, #0x6e
00129904  mov        r0, r8
00129906  bl         #0x127e08
0012990a  mov        r4, r0
0012990c  b          #0x129928
0012990e  movs       r1, #0x6e
00129910  mov        r0, r8
00129912  bl         #0x127e08
00129916  mov        r4, r0
00129918  b          #0x129928
0012991a  movs       r3, #0x2e
0012991c  movs       r2, #0
0012991e  mov        r1, r2
00129920  ldr        r0, [sp, #8]
00129922  bl         #0x128000
00129926  b          #0x129848
00129928  nop        
0012992a  cbnz       r4, #0x12993c
0012992c  movs       r3, #0x2e
0012992e  movs       r2, #0
00129930  mov        r1, r2
00129932  ldr        r0, [sp, #8]
00129934  bl         #0x128000
00129938  movs       r0, #0
0012993a  b          #0x12981a
0012993c  mov        r0, r8
0012993e  bl         #0x127de0
00129942  mov        r4, r0
00129944  movs       r3, #0
00129946  movs       r2, #0x20
00129948  mov        r1, r4
0012994a  ldr        r0, [sp, #0x14]
0012994c  bl         #0x128016
00129950  movs       r3, #0x2e
00129952  movs       r2, #0
00129954  mov        r1, r2
00129956  ldr        r0, [sp, #8]
00129958  bl         #0x128000
0012995c  ldr        r0, [sp, #0x14]
0012995e  b          #0x12981a
00129960  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00129964  mov        sl, r0
00129966  mov        r6, r1
00129968  ldr.w      r4, [sl, #8]
0012996c  mov.w      r8, #0
00129970  movs       r5, #2
00129972  movs       r0, #0
00129974  strb.w     r0, [r4, #0x84]
00129978  ldrb.w     r0, [r4, #0x78]
0012997c  add.w      r0, r4, r0, lsl #3
00129980  ldr.w      sb, [r0, #0x34]
00129984  b          #0x1299cc
00129986  add.w      r0, r6, r8
0012998a  lsrs       r7, r0, #1
0012998c  movs       r2, #0
0012998e  movs       r3, #0x2d
00129990  mov        r1, r2
00129992  mov        r0, r2
00129994  bl         #0x128000
00129998  mov        fp, r0
0012999a  lsls       r0, r7, #9
0012999c  str.w      r0, [r4, #0x80]
001299a0  ldrb.w     r1, [r4, #0x78]
001299a4  add        r0, sb
001299a6  add.w      r1, r4, r1, lsl #3
001299aa  str        r0, [r1, #0x34]
001299ac  movs       r1, #0x70
001299ae  mov        r0, sl
001299b0  bl         #0x127e08
001299b4  cbz        r0, #0x1299ec
001299b6  ldr        r0, [r0]
001299b8  cbz        r0, #0x1299fc
001299ba  cbz        r5, #0x129a14
001299bc  movs       r5, #1
001299be  mov        r8, r7
001299c0  movs       r2, #0
001299c2  movs       r3, #0x2e
001299c4  mov        r1, r2
001299c6  mov        r0, fp
001299c8  bl         #0x128000
001299cc  add.w      r0, r8, #1
001299d0  cmp        r0, r6
001299d2  blo        #0x129986
001299d4  lsls       r0, r6, #9
001299d6  str.w      r0, [r4, #0x80]
001299da  ldrb.w     r1, [r4, #0x78]
001299de  add        r0, sb
001299e0  add.w      r1, r4, r1, lsl #3
001299e4  str        r0, [r1, #0x34]
001299e6  movs       r0, #1
001299e8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
001299ec  movs       r2, #0
001299ee  movs       r3, #0x2e
001299f0  mov        r1, r2
001299f2  mov        r0, fp
001299f4  bl         #0x128000
001299f8  movs       r0, #0
001299fa  b          #0x1299e8
001299fc  mov        r6, r7
001299fe  cmp        r5, #1
00129a00  beq        #0x129a06
00129a02  movs       r5, #0
00129a04  b          #0x1299c0
00129a06  movs       r2, #0
00129a08  movs       r3, #0x2e
00129a0a  mov        r1, r2
00129a0c  mov        r0, fp
00129a0e  bl         #0x128000
00129a12  b          #0x1299d4
00129a14  movs       r2, #0
00129a16  movs       r3, #0x2e
00129a18  mov        r1, r2
00129a1a  mov        r0, fp
00129a1c  bl         #0x128000
00129a20  b          #0x1299d4
00129a22  mov        r2, r0
00129a24  cmp        r1, #2
00129a26  bne        #0x129a2c
00129a28  ldrb       r0, [r2, #4]
00129a2a  bx         lr
00129a2c  ldrb       r0, [r2, #0xb]
00129a2e  b          #0x129a2a
00129a30  push.w     {r4, r5, r6, r7, r8, lr}
00129a34  mov        r7, r0
00129a36  ldr        r4, [r7, #8]
00129a38  ldr        r6, [r4, #0x7c]
00129a3a  movs       r5, #0
00129a3c  mov        r1, r6
00129a3e  mov        r0, r7
00129a40  bl         #0x1274c8
00129a44  cbz        r0, #0x129a4c
00129a46  adds       r5, r5, #1
00129a48  mov        r6, r0
00129a4a  b          #0x129a3c
00129a4c  ldrb       r0, [r4, #1]
00129a4e  cbz        r0, #0x129a56
00129a50  movs       r0, #0
00129a52  pop.w      {r4, r5, r6, r7, r8, pc}
00129a56  cmp        r6, #1
00129a58  beq        #0x129a8a
00129a5a  ldrh       r1, [r4, #0x10]
00129a5c  ldrb.w     r0, [r4, #0x78]
00129a60  add.w      r0, r4, r0, lsl #3
00129a64  ldr        r0, [r0, #0x34]
00129a66  lsls       r2, r1, #9
00129a68  udiv       r0, r0, r2
00129a6c  add        r0, r5
00129a6e  muls       r0, r1, r0
00129a70  lsls       r0, r0, #9
00129a72  str        r6, [r4, #0x7c]
00129a74  ldrb.w     r2, [r4, #0x78]
00129a78  add.w      r2, r4, r2, lsl #3
00129a7c  str        r0, [r2, #0x34]
00129a7e  mov        r0, r7
00129a80  bl         #0x123b10
00129a84  cbz        r0, #0x129a90
00129a86  mov        r0, r6
00129a88  b          #0x129a52
00129a8a  ldrh       r1, [r4, #0x20]
00129a8c  movs       r0, #0
00129a8e  b          #0x129a72
00129a90  movs       r0, #0
00129a92  b          #0x129a52
00129a94  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00129a98  mov        r7, r0
00129a9a  mov        r4, r1
00129a9c  mov        sb, r2
00129a9e  mov.w      r8, #0
00129aa2  cbz        r4, #0x129aaa
00129aa4  ldrb       r0, [r7, #1]
00129aa6  cmp        r0, #2
00129aa8  bne        #0x129ab8
00129aaa  mov        r2, sb
00129aac  mov        r1, r4
00129aae  mov        r0, r7
00129ab0  bl         #0x128eb8
00129ab4  mov        r8, r0
00129ab6  b          #0x129b1e
00129ab8  ldrh       r0, [r4]
00129aba  movw       r1, #0xfeff
00129abe  cmp        r0, r1
00129ac0  beq        #0x129afc
00129ac2  mov        r0, r7
00129ac4  bl         #0x127de0
00129ac8  mov        r5, r0
00129aca  cbnz       r5, #0x129ad2
00129acc  movs       r0, #0
00129ace  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00129ad2  movs       r3, #2
00129ad4  movs       r2, #0xb
00129ad6  mov        r1, r4
00129ad8  mov        r0, r5
00129ada  bl         #0x128016
00129ade  cbnz       r0, #0x129b1e
00129ae0  ldr        r0, [pc, #0x40]
00129ae2  ldrb       r0, [r0]
00129ae4  and        r0, r0, #1
00129ae8  cbnz       r0, #0x129af0
00129aea  ldrb       r0, [r5]
00129aec  cmp        r0, #0x2e
00129aee  beq        #0x129af6
00129af0  ldr.w      r8, [r4, #8]
00129af4  b          #0x129b1e
00129af6  mov.w      r8, #0
00129afa  b          #0x129b1e
00129afc  mov        r2, sb
00129afe  mov        r1, r4
00129b00  mov        r0, r7
00129b02  bl         #0x128eb8
00129b06  mov        r8, r0
00129b08  cmp.w      r8, #0
00129b0c  beq        #0x129b1e
00129b0e  adds       r1, r4, #2
00129b10  mov        r0, r7
00129b12  bl         #0x129630
00129b16  mov        r6, r0
00129b18  cbnz       r6, #0x129b1e
00129b1a  mov.w      r8, #0
00129b1e  bic        r0, r8, #0xff000000
00129b22  b          #0x129ace
00129b24  stm        r0!, {r0, r1, r4, r5}
00129b26  movs       r2, r2
00129b28  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129b2c  sub        sp, #0x3c
00129b2e  mov        fp, r0
00129b30  mov        r7, r1
00129b32  mov        r8, r2
00129b34  movs       r3, #1
00129b36  movs       r2, #0x24
00129b38  movs       r1, #0
00129b3a  add        r0, sp, #8
00129b3c  bl         #0x128016
00129b40  movs       r0, #0
00129b42  str        r0, [sp]
00129b44  mov        sb, r0
00129b46  ldr.w      r0, [fp, #8]
00129b4a  str        r0, [sp, #0x38]
00129b4c  add        r1, sp, #0x2c
00129b4e  ldr        r0, [sp, #0x38]
00129b50  bl         #0x127a12
00129b54  movs       r1, #0
00129b56  ldr        r0, [sp, #0x38]
00129b58  strb.w     r1, [r0, #0x84]
00129b5c  movs       r4, #0
00129b5e  b          #0x129c06
00129b60  movs       r1, #0x6e
00129b62  mov        r0, fp
00129b64  bl         #0x127e08
00129b68  mov        r6, r0
00129b6a  cbz        r6, #0x129b86
00129b6c  ldrb       r0, [r6]
00129b6e  cmp        r0, #0xc0
00129b70  blt        #0x129b86
00129b72  cmp        r4, #1
00129b74  bne        #0x129b96
00129b76  ldr        r0, [pc, #0x128]
00129b78  ldrb       r0, [r0]
00129b7a  and        r0, r0, #1
00129b7e  cbnz       r0, #0x129b96
00129b80  ldrh       r0, [r6, #2]
00129b82  cmp        r0, #0x2e
00129b84  bne        #0x129b96
00129b86  add        r1, sp, #0x2c
00129b88  ldr        r0, [sp, #0x38]
00129b8a  bl         #0x1279f4
00129b8e  movs       r0, #0
00129b90  add        sp, #0x3c
00129b92  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129b96  cbz        r7, #0x129be6
00129b98  ldrb       r0, [r6]
00129b9a  cmp        r0, #0xc1
00129b9c  bne        #0x129be6
00129b9e  ldr        r0, [sp]
00129ba0  cbnz       r0, #0x129be6
00129ba2  movs       r5, #0
00129ba4  b          #0x129be0
00129ba6  add.w      r0, sb, #1
00129baa  ldrh.w     r0, [r7, r0, lsl #1]
00129bae  cbnz       r0, #0x129bb6
00129bb0  movs       r0, #1
00129bb2  str        r0, [sp]
00129bb4  b          #0x129be4
00129bb6  add.w      r0, sb, #1
00129bba  ldrh.w     r1, [r7, r0, lsl #1]
00129bbe  adds       r0, r5, #1
00129bc0  ldrh.w     r0, [r6, r0, lsl #1]
00129bc4  cmp        r1, r0
00129bc6  beq        #0x129bd4
00129bc8  add        r1, sp, #0x2c
00129bca  ldr        r0, [sp, #0x38]
00129bcc  bl         #0x1279f4
00129bd0  movs       r0, #0
00129bd2  b          #0x129b90
00129bd4  adds       r0, r5, #1
00129bd6  uxtb       r5, r0
00129bd8  add.w      r0, sb, #1
00129bdc  uxth.w     sb, r0
00129be0  cmp        r5, #0xf
00129be2  blt        #0x129ba6
00129be4  nop        
00129be6  sub.w      r0, r8, #2
00129bea  cmp        r0, r4
00129bec  bne        #0x129c02
00129bee  cmp.w      r8, #2
00129bf2  ble        #0x129c02
00129bf4  movs       r3, #0
00129bf6  movs       r2, #6
00129bf8  add.w      r1, r6, #0x1a
00129bfc  add        r0, sp, #8
00129bfe  bl         #0x128016
00129c02  adds       r0, r4, #1
00129c04  sxth       r4, r0
00129c06  cmp        r4, r8
00129c08  blt        #0x129b60
00129c0a  movs       r3, #0
00129c0c  movs       r2, #0x1e
00129c0e  adds       r1, r6, #2
00129c10  add.w      r0, sp, #0xe
00129c14  bl         #0x128016
00129c18  mov.w      sl, #0
00129c1c  movs       r4, #0x11
00129c1e  b          #0x129c40
00129c20  add        r0, sp, #8
00129c22  ldrh.w     r0, [r0, r4, lsl #1]
00129c26  cbz        r0, #0x129c30
00129c28  add.w      r0, sl, #1
00129c2c  and        sl, r0, #0xff
00129c30  add        r0, sp, #8
00129c32  ldrh.w     r0, [r0, r4, lsl #1]
00129c36  cmp        r0, #0x2e
00129c38  bne        #0x129c3c
00129c3a  b          #0x129c44
00129c3c  subs       r0, r4, #1
00129c3e  sxth       r4, r0
00129c40  cmp        r4, #0
00129c42  bge        #0x129c20
00129c44  nop        
00129c46  cmp        r4, #0
00129c48  blt        #0x129c86
00129c4a  cmp.w      sl, #4
00129c4e  bgt        #0x129c86
00129c50  movs       r5, #0
00129c52  b          #0x129c80
00129c54  adds       r0, r4, #1
00129c56  add        r1, sp, #8
00129c58  ldrb.w     r0, [r1, r0, lsl #1]
00129c5c  add        r1, sp, #4
00129c5e  strb       r0, [r1, r5]
00129c60  add        r0, sp, #4
00129c62  ldrb       r0, [r0, r5]
00129c64  cmp        r0, #0x61
00129c66  blt        #0x129c78
00129c68  add        r0, sp, #4
00129c6a  ldrb       r0, [r0, r5]
00129c6c  cmp        r0, #0x7a
00129c6e  bgt        #0x129c78
00129c70  add        r0, sp, #4
00129c72  ldrb       r0, [r0, r5]
00129c74  subs       r0, #0x20
00129c76  strb       r0, [r1, r5]
00129c78  adds       r0, r5, #1
00129c7a  uxtb       r5, r0
00129c7c  adds       r0, r4, #1
00129c7e  sxth       r4, r0
00129c80  cmp        r5, #3
00129c82  blt        #0x129c54
00129c84  b          #0x129c94
00129c86  movs       r0, #0x20
00129c88  strb.w     r0, [sp, #4]
00129c8c  strb.w     r0, [sp, #5]
00129c90  strb.w     r0, [sp, #6]
00129c94  add        r1, sp, #0x2c
00129c96  ldr        r0, [sp, #0x38]
00129c98  bl         #0x1279f4
00129c9c  ldr        r0, [sp, #4]
00129c9e  b          #0x129b90
00129ca0  stm        r0!, {r0, r1, r4, r5}
00129ca2  movs       r2, r2
00129ca4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129ca8  sub        sp, #0x14
00129caa  mov        sb, r0
00129cac  mov        r5, r2
00129cae  mov        r7, r3
00129cb0  ldr.w      r4, [sb, #8]
00129cb4  ldr        r1, [pc, #0x19c]
00129cb6  ldr        r0, [sp, #0x18]
00129cb8  cmp        r0, r1
00129cba  bne        #0x129cc2
00129cbc  movs       r0, #0
00129cbe  ldr        r1, [pc, #0x198]
00129cc0  str        r0, [r1]
00129cc2  ldr        r0, [r5, #0x1c]
00129cc4  lsrs       r0, r0, #9
00129cc6  ldrh       r1, [r4, #0x10]
00129cc8  udiv       r2, r0, r1
00129ccc  mls        r1, r1, r2, r0
00129cd0  ldr        r0, [r5, #0x14]
00129cd2  subs       r0, r0, #2
00129cd4  ldrh       r2, [r4, #0x10]
00129cd6  mla        r0, r0, r2, r1
00129cda  str        r0, [sp, #0xc]
00129cdc  ldr        r0, [sp, #0xc]
00129cde  add        r0, r7
00129ce0  ldr        r1, [r4, #0x24]
00129ce2  cmp        r0, r1
00129ce4  bls        #0x129cee
00129ce6  movs       r0, #0
00129ce8  add        sp, #0x24
00129cea  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129cee  ldr        r1, [r4, #0x1c]
00129cf0  ldr        r0, [sp, #0xc]
00129cf2  add        r0, r1
00129cf4  ldr        r1, [r4, #4]
00129cf6  adds       r6, r0, r1
00129cf8  ldr        r0, [pc, #0x160]
00129cfa  ldr        r0, [r0]
00129cfc  cmp        r6, r0
00129cfe  blo        #0x129d06
00129d00  ldr        r0, [pc, #0x15c]
00129d02  ldr        r0, [r0]
00129d04  add        r6, r0
00129d06  mov.w      r8, #0
00129d0a  mov        fp, r7
00129d0c  ldr        r0, [r5, #0x1c]
00129d0e  lsrs       r0, r0, #9
00129d10  ldrh       r1, [r4, #0x10]
00129d12  udiv       r2, r0, r1
00129d16  mls        sl, r1, r2, r0
00129d1a  cmp.w      sl, #0
00129d1e  beq        #0x129d5c
00129d20  add.w      r0, sl, r7
00129d24  ldrh       r1, [r4, #0x10]
00129d26  cmp        r0, r1
00129d28  bls        #0x129d36
00129d2a  ldrh       r0, [r4, #0x10]
00129d2c  sub.w      r8, r0, sl
00129d30  sub.w      fp, r7, r8
00129d34  b          #0x129d3c
00129d36  mov        r8, r7
00129d38  mov.w      fp, #0
00129d3c  movs       r3, #0
00129d3e  mov        r2, r8
00129d40  str.w      sb, [sp]
00129d44  mov        r0, r6
00129d46  ldr.w      ip, [pc, #0x11c]
00129d4a  ldr        r1, [sp, #0x18]
00129d4c  ldr.w      ip, [ip]
00129d50  blx        ip
00129d52  cbz        r0, #0x129d5c
00129d54  movs       r0, #2
00129d56  strb       r0, [r4, #1]
00129d58  movs       r0, #0
00129d5a  b          #0x129ce8
00129d5c  ldrh       r0, [r4, #0x10]
00129d5e  udiv       r0, fp, r0
00129d62  str        r0, [sp, #8]
00129d64  ldr        r0, [sp, #8]
00129d66  cbz        r0, #0x129dd2
00129d68  movs       r0, #0
00129d6a  str        r0, [sp, #0x10]
00129d6c  b          #0x129dca
00129d6e  ldr        r1, [r4, #0x1c]
00129d70  ldr        r0, [r5, #0x14]
00129d72  subs       r0, r0, #2
00129d74  ldrh       r2, [r4, #0x10]
00129d76  mla        r0, r0, r2, r1
00129d7a  ldr        r1, [r4, #4]
00129d7c  adds       r6, r0, r1
00129d7e  ldr        r0, [pc, #0xdc]
00129d80  ldr        r0, [r0]
00129d82  cmp        r6, r0
00129d84  blo        #0x129d8c
00129d86  ldr        r0, [pc, #0xd8]
00129d88  ldr        r0, [r0]
00129d8a  add        r6, r0
00129d8c  str.w      sb, [sp]
00129d90  ldrh       r2, [r4, #0x10]
00129d92  ldr        r0, [sp, #0x10]
00129d94  mla        r0, r0, r2, r8
00129d98  ldr        r3, [sp, #0x18]
00129d9a  add.w      r1, r3, r0, lsl #9
00129d9e  movs       r3, #0
00129da0  mov        r0, r6
00129da2  ldr.w      ip, [pc, #0xc0]
00129da6  ldr.w      ip, [ip]
00129daa  blx        ip
00129dac  str        r0, [sp, #4]
00129dae  ldr        r0, [sp, #4]
00129db0  cbz        r0, #0x129dba
00129db2  movs       r0, #2
00129db4  strb       r0, [r4, #1]
00129db6  movs       r0, #0
00129db8  b          #0x129ce8
00129dba  mov        r0, sb
00129dbc  ldr        r1, [r5, #0x14]
00129dbe  bl         #0x1274c8
00129dc2  str        r0, [r5, #0x14]
00129dc4  ldr        r0, [sp, #0x10]
00129dc6  adds       r0, r0, #1
00129dc8  str        r0, [sp, #0x10]
00129dca  ldr        r1, [sp, #8]
00129dcc  ldr        r0, [sp, #0x10]
00129dce  cmp        r0, r1
00129dd0  blo        #0x129d6e
00129dd2  ldrh       r0, [r4, #0x10]
00129dd4  udiv       r1, fp, r0
00129dd8  mls        fp, r0, r1, fp
00129ddc  cmp.w      fp, #0
00129de0  bne        #0x129de6
00129de2  movs       r0, #1
00129de4  b          #0x129ce8
00129de6  add.w      r0, sl, r8
00129dea  ldrh       r1, [r4, #0x10]
00129dec  cmp        r0, r1
00129dee  blo        #0x129e02
00129df0  mov        r1, r5
00129df2  mov        r0, sb
00129df4  bl         #0x126d58
00129df8  str        r0, [r5, #0x14]
00129dfa  ldr        r0, [r5, #0x14]
00129dfc  cbnz       r0, #0x129e02
00129dfe  movs       r0, #0
00129e00  b          #0x129ce8
00129e02  ldr        r1, [r4, #0x1c]
00129e04  ldr        r0, [r5, #0x14]
00129e06  subs       r0, r0, #2
00129e08  ldrh       r2, [r4, #0x10]
00129e0a  mla        r0, r0, r2, r1
00129e0e  ldr        r1, [r4, #4]
00129e10  adds       r6, r0, r1
00129e12  ldr        r0, [pc, #0x48]
00129e14  ldr        r0, [r0]
00129e16  cmp        r6, r0
00129e18  blo        #0x129e20
00129e1a  ldr        r0, [pc, #0x44]
00129e1c  ldr        r0, [r0]
00129e1e  add        r6, r0
00129e20  str.w      sb, [sp]
00129e24  ldrh       r2, [r4, #0x10]
00129e26  ldr        r0, [sp, #8]
00129e28  mla        r0, r0, r2, r8
00129e2c  ldr        r2, [sp, #0x18]
00129e2e  add.w      r1, r2, r0, lsl #9
00129e32  movs       r3, #0
00129e34  mov        r2, fp
00129e36  mov        r0, r6
00129e38  ldr.w      ip, [pc, #0x28]
00129e3c  ldr.w      ip, [ip]
00129e40  blx        ip
00129e42  str        r0, [sp, #4]
00129e44  ldr        r0, [sp, #4]
00129e46  cbz        r0, #0x129e50
00129e48  movs       r0, #2
00129e4a  strb       r0, [r4, #1]
00129e4c  movs       r0, #0
00129e4e  b          #0x129ce8
00129e50  movs       r0, #1
00129e52  b          #0x129ce8
00129e54  cbnz       r0, #0x129e8c
00129e56  movs       r2, r2
00129e58  stm        r0!, {r3, r5}
00129e5a  movs       r2, r2
00129e5c  stm        r0!, {r2, r4}
00129e5e  movs       r2, r2
00129e60  stm        r0!, {r3, r4}
00129e62  movs       r2, r2
00129e64  stm        r0!, {r3, r4, r5}
00129e66  movs       r2, r2
00129e68  push       {r4, r5, r6, r7, lr}
00129e6a  mov        r6, r0
00129e6c  movs       r0, #0
00129e6e  ldrh       r4, [r2]
00129e70  cmp        r4, #0
00129e72  beq        #0x129eb4
00129e74  movs       r4, #0
00129e76  lsls.w     r5, r3, r4
00129e7a  bpl        #0x129eaa
00129e7c  adds       r5, r4, #1
00129e7e  lsls.w     r7, r3, r5
00129e82  bpl        #0x129eaa
00129e84  adds       r7, r6, r4
00129e86  ldrb       r7, [r7, #1]
00129e88  ldrb       r4, [r6, r4]
00129e8a  add.w      r4, r4, r7, lsl #8
00129e8e  sxth       r4, r4
00129e90  cmp        r4, #0
00129e92  beq        #0x129eb2
00129e94  strh.w     r4, [r1, r0, lsl #1]
00129e98  adds       r0, r0, #1
00129e9a  uxtb       r0, r0
00129e9c  ldrh       r4, [r2]
00129e9e  subs       r4, r4, #1
00129ea0  uxth       r4, r4
00129ea2  strh       r4, [r2]
00129ea4  cmp        r4, #0
00129ea6  beq        #0x129eb2
00129ea8  uxtb       r4, r5
00129eaa  adds       r4, r4, #1
00129eac  uxtb       r4, r4
00129eae  cmp        r4, #0x20
00129eb0  blo        #0x129e76
00129eb2  pop        {r4, r5, r6, r7, pc}
00129eb4  movs       r0, #0
00129eb6  pop        {r4, r5, r6, r7, pc}
00129eb8  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129ebc  mov        r7, r0
00129ebe  mov        sl, r1
00129ec0  movs       r4, #0
00129ec2  movs       r6, #0
00129ec4  str        r2, [sp]
00129ec6  ldrb       r0, [r7, #1]
00129ec8  cmp        r0, #2
00129eca  beq        #0x129ed8
00129ecc  mov.w      sb, #0x70
00129ed0  movs       r5, #0xd
00129ed2  ldr.w      r8, [pc, #0x84]
00129ed6  b          #0x129f3a
00129ed8  mov.w      sb, #0x6e
00129edc  movs       r5, #0xf
00129ede  mvn        r8, #0xc0000000
00129ee2  b          #0x129f3a
00129ee4  muls       r4, r5, r4
00129ee6  uxth       r0, r4
00129ee8  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00129eec  ldrb       r1, [r7, #1]
00129eee  cmp        r1, #2
00129ef0  beq        #0x129efe
00129ef2  ldrb       r2, [r0, #0xb]
00129ef4  cmp        r2, #0xf
00129ef6  beq        #0x129efe
00129ef8  muls       r4, r5, r4
00129efa  uxth       r0, r4
00129efc  b          #0x129ee8
00129efe  cmp        r1, #2
00129f00  bne        #0x129f12
00129f02  ldrb       r3, [r0]
00129f04  add.w      r2, r6, #0xc0
00129f08  cmp        r3, r2
00129f0a  beq        #0x129f12
00129f0c  muls       r4, r5, r4
00129f0e  uxth       r0, r4
00129f10  b          #0x129ee8
00129f12  cmp        r1, #2
00129f14  bne        #0x129f1c
00129f16  ldrb       r1, [r0]
00129f18  cmp        r1, #0xc0
00129f1a  beq        #0x129f38
00129f1c  mul        r1, r4, r5
00129f20  add.w      r1, sl, r1, lsl #1
00129f24  mov        r3, r8
00129f26  mov        r2, sp
00129f28  bl         #0x129e68
00129f2c  cbz        r0, #0x129f48
00129f2e  cmp        r0, r5
00129f30  bne        #0x129f4e
00129f32  adds       r4, r4, #1
00129f34  uxth       r4, r4
00129f36  b          #0x129f3a
00129f38  movs       r6, #1
00129f3a  mov        r1, sb
00129f3c  mov        r0, r7
00129f3e  bl         #0x127e08
00129f42  cmp        r0, #0
00129f44  bne        #0x129eec
00129f46  b          #0x129ee4
00129f48  muls       r4, r5, r4
00129f4a  uxth       r0, r4
00129f4c  b          #0x129ee8
00129f4e  mla        r0, r4, r5, r0
00129f52  uxth       r0, r0
00129f54  b          #0x129ee8
00129f56  movs       r0, r0
00129f58  .data      ; cfff
00129f5a  ldrb       r3, [r4, #0x1f]
00129f5c  push.w     {r4, r5, r6, r7, r8, lr}
00129f60  mov        r7, r0
00129f62  mov        r5, r1
00129f64  ldr.w      r8, [r7, #8]
00129f68  ldrb.w     r1, [r8, #0x78]
00129f6c  add.w      r0, r8, #0x30
00129f70  ldr.w      r6, [r0, r1, lsl #3]
00129f74  cmp        r6, r5
00129f76  bne        #0x129f7e
00129f78  movs       r0, #0
00129f7a  pop.w      {r4, r5, r6, r7, r8, pc}
00129f7e  b          #0x129f9a
00129f80  mov        r1, r6
00129f82  mov        r0, r7
00129f84  bl         #0x1274c8
00129f88  mov        r4, r0
00129f8a  cbnz       r4, #0x129f90
00129f8c  movs       r0, #0
00129f8e  b          #0x129f7a
00129f90  cmp        r4, r5
00129f92  bne        #0x129f98
00129f94  mov        r0, r6
00129f96  b          #0x129f7a
00129f98  mov        r6, r4
00129f9a  b          #0x129f80
00129f9c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00129fa0  sub        sp, #0x1c
00129fa2  mov        r8, r0
00129fa4  ldr.w      r5, [r8, #8]
00129fa8  ldrh       r0, [r5, #0x10]
00129faa  udiv       r0, r1, r0
00129fae  str        r0, [sp, #8]
00129fb0  movs       r2, #0
00129fb2  movs       r3, #0x3e
00129fb4  mov        r1, r2
00129fb6  movs       r0, #0xe
00129fb8  bl         #0x128000
00129fbc  str        r0, [sp, #0xc]
00129fbe  mov.w      sb, #0
00129fc2  ldr        r0, [pc, #0x2fc]
00129fc4  movw       r1, #0xffff
00129fc8  strh       r1, [r0]
00129fca  movs       r3, #1
00129fcc  lsls       r2, r3, #9
00129fce  movs       r1, #0
00129fd0  ldr        r0, [pc, #0x2f0]
00129fd2  bl         #0x128016
00129fd6  ldrb.w     r1, [r8, #1]
00129fda  ldr        r0, [pc, #0x2ec]
00129fdc  cbz        r1, #0x12a004
00129fde  mov.w      sl, #2
00129fe2  ldr        r1, [r0]
00129fe4  lsls       r4, r1, #8
00129fe6  movs       r6, #0
00129fe8  ldr        r7, [pc, #0x2e0]
00129fea  movs       r1, #0
00129fec  str        r1, [r7]
00129fee  ldr        r1, [r5, #0xc]
00129ff0  ldr        r2, [r0]
00129ff2  cmp        r1, r2
00129ff4  bhs        #0x129ffe
00129ff6  movs       r1, #0
00129ff8  str        r1, [r0]
00129ffa  ldr        r2, [pc, #0x2d4]
00129ffc  str        r1, [r2]
00129ffe  ldr.w      fp, [pc, #0x2d4]
0012a002  b          #0x12a150
0012a004  mov.w      sl, #4
0012a008  ldr        r1, [r0]
0012a00a  lsls       r4, r1, #7
0012a00c  b          #0x129fe6
0012a00e  ldr        r1, [r7]
0012a010  str        r1, [sp, #0x14]
0012a012  ldr        r3, [r5, #0x14]
0012a014  ldr        r1, [r5, #4]
0012a016  add        r1, r3
0012a018  add        r0, r1
0012a01a  str        r0, [sp, #0x10]
0012a01c  movs       r2, #0
0012a01e  movs       r3, #0x2d
0012a020  mov        r1, r2
0012a022  mov        r0, r2
0012a024  bl         #0x128000
0012a028  str        r0, [sp, #0x18]
0012a02a  ldr.w      ip, [pc, #0x2ac]
0012a02e  str.w      r8, [sp]
0012a032  movs       r3, #0
0012a034  ldr.w      ip, [ip]
0012a038  movs       r2, #1
0012a03a  ldr        r1, [pc, #0x298]
0012a03c  ldr        r0, [sp, #0x10]
0012a03e  blx        ip
0012a040  movs       r3, #0
0012a042  ldr        r0, [r5, #0x2c]
0012a044  cmp        r0, r4
0012a046  bhi        #0x12a05c
0012a048  subs       r0, r4, r0
0012a04a  bl         #0x123d18
0012a04e  cbnz       r0, #0x12a05c
0012a050  ldr.w      sb, [r7]
0012a054  ldr        r1, [pc, #0x268]
0012a056  ldrh       r0, [r1]
0012a058  adds       r0, r0, #1
0012a05a  strh       r0, [r1]
0012a05c  adds       r4, r4, #1
0012a05e  ldrb.w     r0, [r8, #1]
0012a062  cbz        r0, #0x12a06c
0012a064  ldrh.w     r0, [fp, r3]
0012a068  cbz        r0, #0x12a072
0012a06a  b          #0x12a080
0012a06c  ldr.w      r0, [fp, r3]
0012a070  b          #0x12a068
0012a072  ldr        r0, [r5, #0x28]
0012a074  adds       r0, r0, #2
0012a076  cmp        r0, r4
0012a078  blo        #0x12a080
0012a07a  ldr        r0, [r7]
0012a07c  adds       r0, r0, #1
0012a07e  str        r0, [r7]
0012a080  ldr        r0, [r5, #0x2c]
0012a082  subs       r0, r4, r0
0012a084  bl         #0x123d18
0012a088  cbnz       r0, #0x12a0b8
0012a08a  ldr        r1, [pc, #0x250]
0012a08c  ldr        r0, [r7]
0012a08e  ldrh       r1, [r1]
0012a090  sub.w      r0, r0, sb
0012a094  cmp        r0, r1
0012a096  bne        #0x12a0b8
0012a098  ldr        r0, [pc, #0x224]
0012a09a  ldrh       r1, [r0]
0012a09c  cmp.w      r1, #0x1000
0012a0a0  bhs        #0x12a0b8
0012a0a2  ldr        r0, [pc, #0x220]
0012a0a4  and        ip, r1, #7
0012a0a8  add.w      r0, r0, r1, lsr #3
0012a0ac  movs       r1, #0x80
0012a0ae  ldrb       r2, [r0]
0012a0b0  lsr.w      r1, r1, ip
0012a0b4  orrs       r2, r1
0012a0b6  strb       r2, [r0]
0012a0b8  add.w      r0, r3, sl
0012a0bc  uxth       r3, r0
0012a0be  cmp.w      r3, #0x200
0012a0c2  blo        #0x12a042
0012a0c4  ldr        r1, [pc, #0x218]
0012a0c6  ldr        r0, [sp, #0x10]
0012a0c8  str        r0, [r1]
0012a0ca  movs       r2, #0
0012a0cc  movs       r3, #0x2e
0012a0ce  mov        r1, r2
0012a0d0  ldr        r0, [sp, #0x18]
0012a0d2  bl         #0x128000
0012a0d6  ldr        r0, [sp, #0x14]
0012a0d8  ldr        r1, [r7]
0012a0da  cmp        r0, r1
0012a0dc  bhs        #0x12a0e0
0012a0de  movs       r6, #1
0012a0e0  ldr        r1, [pc, #0x1e4]
0012a0e2  ldr        r0, [r1]
0012a0e4  adds       r0, r0, #1
0012a0e6  str        r0, [r1]
0012a0e8  ldr        r1, [pc, #0x1f8]
0012a0ea  ldr        r1, [r1]
0012a0ec  cbz        r1, #0x12a148
0012a0ee  udiv       r2, r0, r1
0012a0f2  mls        r0, r1, r2, r0
0012a0f6  cbnz       r0, #0x12a148
0012a0f8  cbz        r6, #0x12a114
0012a0fa  ldr        r0, [pc, #0x1d4]
0012a0fc  ldr        r2, [pc, #0x1e8]
0012a0fe  ldrh       r0, [r0]
0012a100  ubfx       r1, r0, #3, #9
0012a104  and        r6, r0, #7
0012a108  ldrb       r3, [r2, r1]
0012a10a  movs       r0, #0x80
0012a10c  lsrs       r0, r6
0012a10e  orrs       r3, r0
0012a110  strb       r3, [r2, r1]
0012a112  movs       r6, #0
0012a114  ldr        r1, [pc, #0x1b8]
0012a116  ldr        r0, [r1]
0012a118  adds       r0, r0, #1
0012a11a  str        r0, [r1]
0012a11c  lsls       r1, r0, #0x14
0012a11e  bne        #0x12a148
0012a120  ldr        r1, [pc, #0x1c8]
0012a122  subs       r0, r0, #1
0012a124  lsrs       r0, r0, #0xc
0012a126  ldrb       r1, [r1]
0012a128  movs       r3, #0x13
0012a12a  lsls       r1, r1, #0xb
0012a12c  add.w      r1, r1, r0, lsl #9
0012a130  ldr        r0, [pc, #0x1bc]
0012a132  movs       r2, #0
0012a134  add        r1, r0
0012a136  ldr        r0, [pc, #0x1b0]
0012a138  bl         #0x128000
0012a13c  movs       r3, #1
0012a13e  lsls       r2, r3, #9
0012a140  movs       r1, #0
0012a142  ldr        r0, [pc, #0x1a4]
0012a144  bl         #0x128016
0012a148  ldr        r1, [r7]
0012a14a  ldr        r0, [sp, #8]
0012a14c  cmp        r1, r0
0012a14e  bhs        #0x12a15c
0012a150  ldr        r2, [pc, #0x174]
0012a152  ldr        r1, [r5, #0xc]
0012a154  ldr        r0, [r2]
0012a156  cmp        r1, r0
0012a158  bhi.w      #0x12a00e
0012a15c  ldr        r1, [r5, #0xc]
0012a15e  ldr        r5, [pc, #0x168]
0012a160  ldr        r0, [r5]
0012a162  cmp        r1, r0
0012a164  beq        #0x12a16e
0012a166  ldr        r2, [r7]
0012a168  ldr        r1, [sp, #8]
0012a16a  cmp        r2, r1
0012a16c  blo        #0x12a268
0012a16e  cbnz       r6, #0x12a176
0012a170  cmp.w      r0, #0x4000
0012a174  bhs        #0x12a1b4
0012a176  cbz        r6, #0x12a194
0012a178  ldr        r1, [pc, #0x154]
0012a17a  ldr        r0, [r1]
0012a17c  adds       r0, r0, #1
0012a17e  str        r0, [r1]
0012a180  ldr        r2, [pc, #0x164]
0012a182  ubfx       r1, r0, #3, #9
0012a186  and        r4, r0, #7
0012a18a  ldrb       r3, [r2, r1]
0012a18c  movs       r0, #0x80
0012a18e  lsrs       r0, r4
0012a190  orrs       r3, r0
0012a192  strb       r3, [r2, r1]
0012a194  ldr        r0, [pc, #0x154]
0012a196  movs       r3, #0x13
0012a198  movs       r2, #0
0012a19a  ldrb       r0, [r0]
0012a19c  lsls       r1, r0, #0xb
0012a19e  ldr        r0, [pc, #0x130]
0012a1a0  ldr        r0, [r0]
0012a1a2  subs       r0, r0, #1
0012a1a4  lsrs       r0, r0, #0xc
0012a1a6  add.w      r1, r1, r0, lsl #9
0012a1aa  ldr        r0, [pc, #0x144]
0012a1ac  add        r1, r0
0012a1ae  ldr        r0, [pc, #0x138]
0012a1b0  bl         #0x128000
0012a1b4  movs       r4, #0
0012a1b6  str        r4, [r5]
0012a1b8  ldr        r0, [pc, #0x114]
0012a1ba  str        r4, [r0]
0012a1bc  ldr        r0, [pc, #0x134]
0012a1be  str        r4, [r0]
0012a1c0  ldr        r0, [pc, #0x134]
0012a1c2  strb       r4, [r0]
0012a1c4  ldr        r0, [pc, #0xf8]
0012a1c6  strh       r4, [r0]
0012a1c8  mov.w      r6, #0x200
0012a1cc  mov.w      r8, #0xa00000
0012a1d0  movs       r3, #0x12
0012a1d2  mov        r2, r6
0012a1d4  mov        r1, r8
0012a1d6  ldr        r0, [pc, #0x110]
0012a1d8  bl         #0x128000
0012a1dc  ldr        r0, [pc, #0x108]
0012a1de  ldr        r5, [pc, #0x10c]
0012a1e0  movw       r1, #0x1234
0012a1e4  ldrb       r2, [r5]
0012a1e6  add.w      r2, r0, r2, lsl #1
0012a1ea  strh.w     r1, [r2, #0x1c4]
0012a1ee  ldrb       r2, [r5]
0012a1f0  ldr        r1, [r7]
0012a1f2  add.w      r2, r0, r2, lsl #2
0012a1f6  str.w      r1, [r2, #0x1d0]
0012a1fa  ldrb       r1, [r5]
0012a1fc  add.w      r1, r0, r1, lsl #2
0012a200  str.w      r4, [r1, #0x1dc]
0012a204  ldrb       r1, [r5]
0012a206  add.w      r1, r0, r1, lsl #2
0012a20a  str.w      r4, [r1, #0x1e8]
0012a20e  ldrb       r1, [r5]
0012a210  add.w      r1, r0, r1, lsl #1
0012a214  strh.w     r4, [r1, #0x1ca]
0012a218  ldrb       r1, [r5]
0012a21a  add.w      r0, r0, r1, lsl #2
0012a21e  str.w      r4, [r0, #0x1f4]
0012a222  movs       r3, #0x13
0012a224  movs       r2, #0
0012a226  mov        r1, r8
0012a228  ldr        r0, [pc, #0xbc]
0012a22a  bl         #0x128000
0012a22e  ldrb       r0, [r5]
0012a230  movs       r5, #1
0012a232  cbz        r0, #0x12a23a
0012a234  cmp        r0, #1
0012a236  beq        #0x12a28a
0012a238  b          #0x12a296
0012a23a  movs       r3, #0x13
0012a23c  movs       r2, #0
0012a23e  ldr        r1, [pc, #0xbc]
0012a240  ldr        r0, [pc, #0x80]
0012a242  bl         #0x128000
0012a246  mov        r2, r6
0012a248  mov.w      r6, #0xa40000
0012a24c  movs       r3, #0x12
0012a24e  mov        r1, r6
0012a250  ldr        r0, [pc, #0x94]
0012a252  bl         #0x128000
0012a256  ldr        r0, [pc, #0xa8]
0012a258  ldrb       r0, [r0]
0012a25a  cmp        r0, #3
0012a25c  beq        #0x12a26a
0012a25e  ldr        r0, [pc, #0x88]
0012a260  ldrb       r1, [r0, #1]
0012a262  cmp        r1, #1
0012a264  beq        #0x12a27a
0012a266  b          #0x12a296
0012a268  b          #0x12a29a
0012a26a  ldr        r0, [pc, #0x7c]
0012a26c  strb       r5, [r0, #1]
0012a26e  movs       r3, #0x13
0012a270  movs       r2, #0
0012a272  mov        r1, r6
0012a274  bl         #0x128000
0012a278  b          #0x12a296
0012a27a  strb       r4, [r0, #1]
0012a27c  movs       r3, #0x13
0012a27e  movs       r2, #0
0012a280  mov        r1, r6
0012a282  ldr        r0, [pc, #0x64]
0012a284  bl         #0x128000
0012a288  b          #0x12a296
0012a28a  movs       r3, #0x13
0012a28c  movs       r2, #0
0012a28e  ldr        r1, [pc, #0x74]
0012a290  ldr        r0, [pc, #0x30]
0012a292  bl         #0x128000
0012a296  ldr        r0, [pc, #0x70]
0012a298  strb       r5, [r0]
0012a29a  movs       r2, #0
0012a29c  movs       r3, #0x3e
0012a29e  mov        r1, r2
0012a2a0  ldr        r0, [sp, #0xc]
0012a2a2  bl         #0x128000
0012a2a6  ldr        r0, [pc, #0x44]
0012a2a8  ldrb       r0, [r0]
0012a2aa  cmp        r0, #1
0012a2ac  bne        #0x12a2b8
0012a2ae  ldr        r0, [pc, #0x5c]
0012a2b0  ldrb       r1, [r0]
0012a2b2  and        r1, r1, #0x7f
0012a2b6  strb       r1, [r0]
0012a2b8  ldr        r0, [r7]
0012a2ba  add        sp, #0x1c
0012a2bc  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012a2c0  stm        r0!, {r6}
0012a2c2  movs       r2, r2
0012a2c4  cbnz       r0, #0x12a33c
0012a2c6  movs       r2, r2
0012a2c8  stm        r0!, {r2, r3, r4}
0012a2ca  movs       r2, r2
0012a2cc  stm        r0!, {r2, r3}
0012a2ce  movs       r2, r2
0012a2d0  stm        r0!, {r2}
0012a2d2  movs       r2, r2
0012a2d4  add        r4, sp, #0xc0
0012a2d6  movs       r2, r2
0012a2d8  stm        r0!, {r3, r4, r5}
0012a2da  movs       r2, r2
0012a2dc  stm        r0!, {r2, r3, r4, r5}
0012a2de  movs       r2, r2
0012a2e0  stm        r0!, {r2, r3, r5}
0012a2e2  movs       r2, r2
0012a2e4  .data      ; 00c0
0012a2e6  movs       r2, r2
0012a2e8  pop        {r4, r6, r7, pc}
0012a2ea  movs       r2, r2
0012a2ec  stm        r0!, {r1, r4, r5}
0012a2ee  movs       r2, r2
0012a2f0  lsls       r0, r0, #8
0012a2f2  lsls       r0, r4, #2
0012a2f4  stm        r0!, {r3}
0012a2f6  movs       r2, r2
0012a2f8  stm        r0!, {r4, r5}
0012a2fa  movs       r2, r2
0012a2fc  subs       r0, r0, r0
0012a2fe  lsls       r0, r4, #2
0012a300  stm        r0!, {r2, r4, r5}
0012a302  movs       r2, r2
0012a304  adds       r0, r0, #0
0012a306  lsls       r0, r4, #2
0012a308  stm        r0!, {r0, r4, r5}
0012a30a  movs       r2, r2
0012a30c  cmp        r6, #0x7c
0012a30e  movs       r0, r4
0012a310  push       {r4, r5, r6, lr}
0012a312  mov        r3, r0
0012a314  mov        r4, r1
0012a316  mov        r2, r4
0012a318  mov        r1, r3
0012a31a  b          #0x12a338
0012a31c  ldrb       r0, [r1]
0012a31e  cmp        r0, #0x80
0012a320  blt        #0x12a330
0012a322  ldrb       r5, [r1]
0012a324  adds       r1, r1, #1
0012a326  ldrb       r6, [r1]
0012a328  add.w      r0, r6, r5, lsl #8
0012a32c  strh       r0, [r2]
0012a32e  b          #0x12a334
0012a330  ldrb       r0, [r1]
0012a332  strh       r0, [r2]
0012a334  adds       r1, r1, #1
0012a336  adds       r2, r2, #2
0012a338  ldrb       r0, [r1]
0012a33a  cmp        r0, #0
0012a33c  bne        #0x12a31c
0012a33e  strh       r0, [r2]
0012a340  movs       r0, #1
0012a342  pop        {r4, r5, r6, pc}
0012a344  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012a348  mov        r5, r0
0012a34a  mov        r8, r1
0012a34c  mov        r6, r2
0012a34e  mov        r4, r3
0012a350  ldrh       r0, [r6]
0012a352  bl         #0x128786
0012a356  cbz        r0, #0x12a366
0012a358  ldrb       r0, [r4]
0012a35a  bic        r0, r0, #4
0012a35e  strb       r0, [r4]
0012a360  movs       r0, #0
0012a362  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012a366  ldrh       r0, [r6]
0012a368  bl         #0x1286b0
0012a36c  cbz        r0, #0x12a37e
0012a36e  ldrb       r0, [r4]
0012a370  bic        r0, r0, #4
0012a374  strb       r0, [r4]
0012a376  movs       r0, #0x5f
0012a378  strb       r0, [r5]
0012a37a  movs       r0, #1
0012a37c  b          #0x12a362
0012a37e  ldrh       r0, [r6]
0012a380  mov        r2, r8
0012a382  mov        r1, r5
0012a384  bl         #0x12a412
0012a388  mov        r7, r0
0012a38a  cmp        r7, #0
0012a38c  bgt        #0x12a39e
0012a38e  ldrb       r0, [r4]
0012a390  bic        r0, r0, #4
0012a394  strb       r0, [r4]
0012a396  movs       r0, #0x5f
0012a398  strb       r0, [r5]
0012a39a  movs       r7, #1
0012a39c  b          #0x12a40e
0012a39e  cmp        r7, #1
0012a3a0  bne        #0x12a3fe
0012a3a2  ldrb.w     sb, [r5]
0012a3a6  ldrb       r0, [r5]
0012a3a8  cmp        r0, #0x7f
0012a3aa  blt        #0x12a3bc
0012a3ac  ldrb       r0, [r4]
0012a3ae  bic        r0, r0, #1
0012a3b2  strb       r0, [r4]
0012a3b4  ldrb       r0, [r4]
0012a3b6  bic        r0, r0, #2
0012a3ba  strb       r0, [r4]
0012a3bc  ldrb       r0, [r5]
0012a3be  bl         #0x128d60
0012a3c2  strb       r0, [r5]
0012a3c4  ldrb       r0, [r5]
0012a3c6  cmp        r0, #0x61
0012a3c8  blt        #0x12a3d0
0012a3ca  ldrb       r0, [r5]
0012a3cc  cmp        r0, #0x7a
0012a3ce  ble        #0x12a3dc
0012a3d0  ldrb       r0, [r5]
0012a3d2  cmp        r0, #0x41
0012a3d4  blt        #0x12a3e0
0012a3d6  ldrb       r0, [r5]
0012a3d8  cmp        r0, #0x5a
0012a3da  bgt        #0x12a3e0
0012a3dc  movs       r0, #1
0012a3de  b          #0x12a3e2
0012a3e0  movs       r0, #0
0012a3e2  cbz        r0, #0x12a3fc
0012a3e4  ldrb       r0, [r5]
0012a3e6  cmp        r0, sb
0012a3e8  bne        #0x12a3f4
0012a3ea  ldrb       r0, [r4]
0012a3ec  bic        r0, r0, #1
0012a3f0  strb       r0, [r4]
0012a3f2  b          #0x12a3fc
0012a3f4  ldrb       r0, [r4]
0012a3f6  bic        r0, r0, #2
0012a3fa  strb       r0, [r4]
0012a3fc  b          #0x12a40e
0012a3fe  ldrb       r0, [r4]
0012a400  bic        r0, r0, #1
0012a404  strb       r0, [r4]
0012a406  ldrb       r0, [r4]
0012a408  bic        r0, r0, #2
0012a40c  strb       r0, [r4]
0012a40e  mov        r0, r7
0012a410  b          #0x12a362
0012a412  push       {r4, r5, r6, r7, lr}
0012a414  mov        r5, r0
0012a416  mov        r4, r1
0012a418  mov        r7, r2
0012a41a  mov        r2, r7
0012a41c  mov        r1, r5
0012a41e  mov        r0, r4
0012a420  bl         #0x12a684
0012a424  mov        r6, r0
0012a426  adds       r0, r6, #1
0012a428  cbnz       r0, #0x12a432
0012a42a  movs       r0, #0x3f
0012a42c  strb       r0, [r4]
0012a42e  movs       r0, #0x19
0012a430  pop        {r4, r5, r6, r7, pc}
0012a432  mov        r0, r6
0012a434  b          #0x12a430
0012a436  push       {r4, lr}
0012a438  mov        r2, r0
0012a43a  mov        r3, r1
0012a43c  movs       r0, #0
0012a43e  b          #0x12a456
0012a440  ldrh.w     r1, [r2, r0, lsl #1]
0012a444  cmp        r1, #0x61
0012a446  blt        #0x12a454
0012a448  cmp        r1, #0x7a
0012a44a  bgt        #0x12a454
0012a44c  sub.w      r4, r1, #0x20
0012a450  strh.w     r4, [r2, r0, lsl #1]
0012a454  adds       r0, r0, #1
0012a456  cmp        r0, r3
0012a458  blt        #0x12a440
0012a45a  pop        {r4, pc}
0012a45c  mov        r2, r0
0012a45e  mov        r1, r2
0012a460  movs       r0, #0
0012a462  b          #0x12a468
0012a464  adds       r1, r1, #2
0012a466  adds       r0, r0, #1
0012a468  ldrh       r3, [r1]
0012a46a  cmp        r3, #0x5c
0012a46c  beq        #0x12a474
0012a46e  ldrh       r3, [r1]
0012a470  cmp        r3, #0
0012a472  bne        #0x12a464
0012a474  bx         lr
0012a476  movs       r0, r0
0012a478  push.w     {r4, r5, r6, r7, r8, lr}
0012a47c  sub        sp, #0x18
0012a47e  mov        r7, r0
0012a480  mov        r4, r1
0012a482  ldr        r6, [r7, #8]
0012a484  add        r1, sp, #4
0012a486  mov        r0, r6
0012a488  bl         #0x127a12
0012a48c  ldr        r0, [r4, #0xc]
0012a48e  str        r0, [r6, #0x7c]
0012a490  ldr        r0, [r4, #0x10]
0012a492  str.w      r0, [r6, #0x80]
0012a496  movs       r0, #0
0012a498  ldr        r1, [pc, #0xd4]
0012a49a  str        r0, [r1]
0012a49c  movs       r3, #0x2d
0012a49e  movs       r2, #0
0012a4a0  mov        r1, r2
0012a4a2  mov        r0, r2
0012a4a4  bl         #0x128000
0012a4a8  mov        r8, r0
0012a4aa  mov        r0, r7
0012a4ac  bl         #0x127de0
0012a4b0  mov        r5, r0
0012a4b2  cbnz       r5, #0x12a4d2
0012a4b4  ldr        r0, [sp, #4]
0012a4b6  str        r0, [r6, #0x7c]
0012a4b8  ldr        r0, [sp, #8]
0012a4ba  str.w      r0, [r6, #0x80]
0012a4be  movs       r3, #0x2e
0012a4c0  movs       r2, #0
0012a4c2  mov        r1, r2
0012a4c4  mov        r0, r8
0012a4c6  bl         #0x128000
0012a4ca  movs       r0, #0
0012a4cc  add        sp, #0x18
0012a4ce  pop.w      {r4, r5, r6, r7, r8, pc}
0012a4d2  ldr        r0, [r4, #4]
0012a4d4  lsrs       r0, r0, #0x10
0012a4d6  strh       r0, [r5, #0x14]
0012a4d8  ldrh       r0, [r4, #4]
0012a4da  strh       r0, [r5, #0x1a]
0012a4dc  ldr        r0, [r4, #8]
0012a4de  str        r0, [r5, #0x1c]
0012a4e0  ldrh       r0, [r4, #0x20]
0012a4e2  strh       r0, [r5, #0x10]
0012a4e4  ldrh       r0, [r4, #0x22]
0012a4e6  strh       r0, [r5, #0xe]
0012a4e8  movs       r3, #0x26
0012a4ea  movs       r2, #0
0012a4ec  mov        r1, r2
0012a4ee  add        r0, sp, #0x14
0012a4f0  bl         #0x128000
0012a4f4  movs       r3, #0x24
0012a4f6  movs       r2, #0
0012a4f8  mov        r1, r2
0012a4fa  add        r0, sp, #0x10
0012a4fc  bl         #0x128000
0012a500  ldrh.w     r0, [sp, #0x14]
0012a504  subw       r0, r0, #0x7bc
0012a508  lsls       r0, r0, #9
0012a50a  ldrb.w     r1, [sp, #0x16]
0012a50e  orr.w      r0, r0, r1, lsl #5
0012a512  ldrb.w     r1, [sp, #0x17]
0012a516  and        r1, r1, #0x1f
0012a51a  orrs       r0, r1
0012a51c  strh       r0, [r5, #0x18]
0012a51e  ldrb.w     r1, [sp, #0x10]
0012a522  lsls       r1, r1, #0xb
0012a524  ldrb.w     r2, [sp, #0x11]
0012a528  orr.w      r1, r1, r2, lsl #5
0012a52c  ldrb.w     r0, [sp, #0x12]
0012a530  add.w      r2, r0, r0, lsr #31
0012a534  orr.w      r1, r1, r2, asr #1
0012a538  strh       r1, [r5, #0x16]
0012a53a  movs       r1, #1
0012a53c  mov        r0, r7
0012a53e  bl         #0x12723c
0012a542  movs       r3, #0x2e
0012a544  movs       r2, #0
0012a546  mov        r1, r2
0012a548  mov        r0, r8
0012a54a  bl         #0x128000
0012a54e  ldr        r0, [sp, #4]
0012a550  str        r0, [r6, #0x7c]
0012a552  ldr        r0, [sp, #8]
0012a554  str.w      r0, [r6, #0x80]
0012a558  movs       r3, #2
0012a55a  movs       r2, #0
0012a55c  mov        r1, r2
0012a55e  mov        r0, r2
0012a560  ldr.w      ip, [pc, #0x10]
0012a564  str        r7, [sp]
0012a566  ldr.w      ip, [ip]
0012a56a  blx        ip
0012a56c  movs       r0, #1
0012a56e  b          #0x12a4cc
0012a570  stm        r0!, {r3, r5}
0012a572  movs       r2, r2
0012a574  stm        r0!, {r3, r4, r5}
0012a576  movs       r2, r2
0012a578  push.w     {r4, r5, r6, r7, r8, sb, lr}
0012a57c  mov        r8, r0
0012a57e  mov        sb, r1
0012a580  mov        r5, r2
0012a582  mov        r6, r8
0012a584  mov        r4, sb
0012a586  b          #0x12a5b8
0012a588  ldrb       r0, [r4]
0012a58a  and        r0, r0, #0x80
0012a58e  cbz        r0, #0x12a5ae
0012a590  mov        r2, r5
0012a592  mov        r1, r4
0012a594  mov        r0, r6
0012a596  bl         #0x12a5cc
0012a59a  mov        r7, r0
0012a59c  adds       r0, r7, #1
0012a59e  cbnz       r0, #0x12a5a6
0012a5a0  adds       r4, r4, #1
0012a5a2  subs       r5, r5, #1
0012a5a4  b          #0x12a5b8
0012a5a6  adds       r6, r6, #2
0012a5a8  add        r4, r7
0012a5aa  subs       r5, r5, r7
0012a5ac  b          #0x12a5b8
0012a5ae  ldrb       r0, [r4]
0012a5b0  strh       r0, [r6]
0012a5b2  adds       r6, r6, #2
0012a5b4  adds       r4, r4, #1
0012a5b6  subs       r5, r5, #1
0012a5b8  ldrb       r0, [r4]
0012a5ba  cbz        r0, #0x12a5c0
0012a5bc  cmp        r5, #0
0012a5be  bgt        #0x12a588
0012a5c0  sub.w      r0, r6, r8
0012a5c4  asrs       r0, r0, #1
0012a5c6  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0012a5ca  movs       r0, r0
0012a5cc  push.w     {r4, r5, r6, r7, r8, lr}
0012a5d0  mov        r6, r0
0012a5d2  mov        r3, r1
0012a5d4  mov        r7, r2
0012a5d6  movs       r5, #0
0012a5d8  ldrb.w     ip, [r3]
0012a5dc  mov        r2, ip
0012a5de  ldr        r1, [pc, #0x58]
0012a5e0  b          #0x12a62e
0012a5e2  adds       r5, r5, #1
0012a5e4  ldr        r0, [r1]
0012a5e6  and.w      r0, r0, ip
0012a5ea  ldr.w      r8, [r1, #4]
0012a5ee  cmp        r0, r8
0012a5f0  bne        #0x12a60a
0012a5f2  ldr        r0, [r1, #0xc]
0012a5f4  ands       r2, r0
0012a5f6  ldr        r0, [r1, #0x10]
0012a5f8  cmp        r0, r2
0012a5fa  ble        #0x12a604
0012a5fc  mov.w      r0, #-1
0012a600  pop.w      {r4, r5, r6, r7, r8, pc}
0012a604  strh       r2, [r6]
0012a606  mov        r0, r5
0012a608  b          #0x12a600
0012a60a  cmp        r7, r5
0012a60c  bgt        #0x12a614
0012a60e  mov.w      r0, #-1
0012a612  b          #0x12a600
0012a614  adds       r3, r3, #1
0012a616  ldrb       r0, [r3]
0012a618  eor        r4, r0, #0x80
0012a61c  and        r0, r4, #0xc0
0012a620  cbz        r0, #0x12a628
0012a622  mov.w      r0, #-1
0012a626  b          #0x12a600
0012a628  orr.w      r2, r4, r2, lsl #6
0012a62c  adds       r1, #0x14
0012a62e  ldr        r0, [r1]
0012a630  cmp        r0, #0
0012a632  bne        #0x12a5e2
0012a634  subs       r0, r0, #1
0012a636  b          #0x12a600
0012a638  add        r2, sp, #0x2b0
0012a63a  movs       r2, r2
0012a63c  push.w     {r4, r5, r6, r7, r8, sb, lr}
0012a640  mov        r8, r0
0012a642  mov        sb, r1
0012a644  mov        r7, r2
0012a646  mov        r5, r8
0012a648  mov        r4, sb
0012a64a  b          #0x12a674
0012a64c  ldrh       r0, [r4]
0012a64e  cmp        r0, #0x7f
0012a650  ble        #0x12a66c
0012a652  ldrh       r1, [r4]
0012a654  mov        r2, r7
0012a656  mov        r0, r5
0012a658  bl         #0x12a684
0012a65c  mov        r6, r0
0012a65e  adds       r0, r6, #1
0012a660  cbnz       r0, #0x12a666
0012a662  subs       r7, r7, #1
0012a664  b          #0x12a672
0012a666  add        r5, r6
0012a668  subs       r7, r7, r6
0012a66a  b          #0x12a672
0012a66c  ldrb       r0, [r4]
0012a66e  strb       r0, [r5]
0012a670  adds       r5, r5, #1
0012a672  adds       r4, r4, #2
0012a674  ldrh       r0, [r4]
0012a676  cbz        r0, #0x12a67c
0012a678  cmp        r7, #0
0012a67a  bgt        #0x12a64c
0012a67c  sub.w      r0, r5, r8
0012a680  pop.w      {r4, r5, r6, r7, r8, sb, pc}
0012a684  push       {r4, r5, r6, r7, lr}
0012a686  mov        r3, r0
0012a688  mov        r7, r1
0012a68a  mov        r5, r2
0012a68c  cbnz       r3, #0x12a692
0012a68e  movs       r0, #0
0012a690  pop        {r4, r5, r6, r7, pc}
0012a692  mov        r4, r7
0012a694  movs       r6, #0
0012a696  ldr        r1, [pc, #0x48]
0012a698  b          #0x12a6d0
0012a69a  adds       r6, r6, #1
0012a69c  ldr        r0, [r1, #0xc]
0012a69e  cmp        r0, r4
0012a6a0  blt        #0x12a6cc
0012a6a2  ldr        r2, [r1, #8]
0012a6a4  ldrb       r0, [r1, #4]
0012a6a6  lsr.w      ip, r4, r2
0012a6aa  orr.w      r0, r0, ip
0012a6ae  strb       r0, [r3]
0012a6b0  b          #0x12a6c4
0012a6b2  subs       r2, r2, #6
0012a6b4  adds       r3, r3, #1
0012a6b6  lsr.w      r0, r4, r2
0012a6ba  and        r0, r0, #0x3f
0012a6be  orr        r0, r0, #0x80
0012a6c2  strb       r0, [r3]
0012a6c4  cmp        r2, #0
0012a6c6  bgt        #0x12a6b2
0012a6c8  mov        r0, r6
0012a6ca  b          #0x12a690
0012a6cc  adds       r1, #0x14
0012a6ce  subs       r5, r5, #1
0012a6d0  ldr        r0, [r1]
0012a6d2  cbz        r0, #0x12a6d8
0012a6d4  cmp        r5, #0
0012a6d6  bne        #0x12a69a
0012a6d8  mov.w      r0, #-1
0012a6dc  b          #0x12a690
0012a6de  movs       r0, r0
0012a6e0  add        r2, sp, #0x2b0
0012a6e2  movs       r2, r2
0012a6e4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0012a6e8  sub        sp, #0x14
0012a6ea  mov        r8, r0
0012a6ec  mov        r4, r2
0012a6ee  mov        sb, r3
0012a6f0  ldr.w      r5, [r8, #8]
0012a6f4  ldr        r0, [r4, #0x1c]
0012a6f6  lsrs       r0, r0, #9
0012a6f8  ldrh       r1, [r5, #0x10]
0012a6fa  udiv       r2, r0, r1
0012a6fe  mls        r1, r1, r2, r0
0012a702  ldr        r0, [r4, #0x14]
0012a704  subs       r0, r0, #2
0012a706  ldrh       r2, [r5, #0x10]
0012a708  mla        r0, r0, r2, r1
0012a70c  str        r0, [sp, #0xc]
0012a70e  ldr        r1, [r5, #0x1c]
0012a710  ldr        r0, [sp, #0xc]
0012a712  add        r0, r1
0012a714  ldr        r1, [r5, #4]
0012a716  add        r0, r1
0012a718  str        r0, [sp, #0x10]
0012a71a  movs       r7, #0
0012a71c  mov        r6, sb
0012a71e  ldr        r0, [r4, #0x1c]
0012a720  lsrs       r0, r0, #9
0012a722  ldrh       r1, [r5, #0x10]
0012a724  udiv       r2, r0, r1
0012a728  mls        r0, r1, r2, r0
0012a72c  str        r0, [sp, #8]
0012a72e  ldr        r0, [sp, #8]
0012a730  add        r0, sb
0012a732  ldrh       r1, [r5, #0x10]
0012a734  cmp        r0, r1
0012a736  bls        #0x12a744
0012a738  ldrh       r1, [r5, #0x10]
0012a73a  ldr        r0, [sp, #8]
0012a73c  subs       r7, r1, r0
0012a73e  sub.w      r6, sb, r7
0012a742  b          #0x12a748
0012a744  mov        r7, sb
0012a746  movs       r6, #0
0012a748  movs       r3, #1
0012a74a  mov        r2, r7
0012a74c  str.w      r8, [sp]
0012a750  ldr.w      ip, [pc, #0x150]
0012a754  ldr        r1, [sp, #0x18]
0012a756  ldr        r0, [sp, #0x10]
0012a758  ldr.w      ip, [ip]
0012a75c  blx        ip
0012a75e  cbz        r0, #0x12a76c
0012a760  movs       r0, #3
0012a762  strb       r0, [r5, #1]
0012a764  movs       r0, #0
0012a766  add        sp, #0x24
0012a768  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012a76c  ldr        r1, [pc, #0x138]
0012a76e  ldr        r0, [sp, #0x18]
0012a770  cmp        r0, r1
0012a772  beq        #0x12a794
0012a774  ldr        r0, [r4, #0x1c]
0012a776  add.w      r0, r0, r7, lsl #9
0012a77a  str        r0, [r4, #0x1c]
0012a77c  ldr        r0, [r4, #0x18]
0012a77e  add.w      r0, r0, r7, lsl #9
0012a782  str        r0, [r4, #0x18]
0012a784  ldr        r1, [r4, #8]
0012a786  ldr        r0, [r4, #0x1c]
0012a788  cmp        r0, r1
0012a78a  bls        #0x12a794
0012a78c  ldr        r0, [r4, #8]
0012a78e  add.w      r0, r0, r7, lsl #9
0012a792  str        r0, [r4, #8]
0012a794  cbnz       r6, #0x12a79a
0012a796  movs       r0, #1
0012a798  b          #0x12a766
0012a79a  ldrh       r0, [r5, #0x10]
0012a79c  udiv       sl, r6, r0
0012a7a0  cmp.w      sl, #0
0012a7a4  beq        #0x12a810
0012a7a6  mov.w      fp, #0
0012a7aa  b          #0x12a80c
0012a7ac  mov        r1, r4
0012a7ae  mov        r0, r8
0012a7b0  bl         #0x126d58
0012a7b4  str        r0, [r4, #0x14]
0012a7b6  ldr        r1, [r5, #0x1c]
0012a7b8  ldr        r0, [r4, #0x14]
0012a7ba  subs       r0, r0, #2
0012a7bc  ldrh       r2, [r5, #0x10]
0012a7be  mla        r0, r0, r2, r1
0012a7c2  ldr        r1, [r5, #4]
0012a7c4  add        r0, r1
0012a7c6  str        r0, [sp, #0x10]
0012a7c8  str.w      r8, [sp]
0012a7cc  ldrh       r2, [r5, #0x10]
0012a7ce  mla        r0, fp, r2, r7
0012a7d2  ldr        r3, [sp, #0x18]
0012a7d4  add.w      r1, r3, r0, lsl #9
0012a7d8  movs       r3, #1
0012a7da  ldr.w      ip, [pc, #0xc8]
0012a7de  ldr        r0, [sp, #0x10]
0012a7e0  ldr.w      ip, [ip]
0012a7e4  blx        ip
0012a7e6  ldrh       r0, [r5, #0x10]
0012a7e8  ldr        r1, [r4, #0x1c]
0012a7ea  add.w      r0, r1, r0, lsl #9
0012a7ee  str        r0, [r4, #0x1c]
0012a7f0  ldrh       r0, [r5, #0x10]
0012a7f2  lsls       r0, r0, #9
0012a7f4  str        r0, [r4, #0x18]
0012a7f6  ldr        r1, [r4, #8]
0012a7f8  ldr        r0, [r4, #0x1c]
0012a7fa  cmp        r0, r1
0012a7fc  bls        #0x12a808
0012a7fe  ldrh       r0, [r5, #0x10]
0012a800  ldr        r1, [r4, #8]
0012a802  add.w      r0, r1, r0, lsl #9
0012a806  str        r0, [r4, #8]
0012a808  add.w      fp, fp, #1
0012a80c  cmp        fp, sl
0012a80e  blo        #0x12a7ac
0012a810  ldrh       r0, [r5, #0x10]
0012a812  udiv       r1, r6, r0
0012a816  mls        r6, r0, r1, r6
0012a81a  cbnz       r6, #0x12a820
0012a81c  movs       r0, #1
0012a81e  b          #0x12a766
0012a820  ldrh       r0, [r5, #0x10]
0012a822  ldr        r1, [r4, #0x18]
0012a824  cmp.w      r1, r0, lsl #9
0012a828  bne        #0x12a83c
0012a82a  mov        r1, r4
0012a82c  mov        r0, r8
0012a82e  bl         #0x126d58
0012a832  str        r0, [r4, #0x14]
0012a834  ldr        r0, [r4, #0x14]
0012a836  cbnz       r0, #0x12a83c
0012a838  movs       r0, #0
0012a83a  b          #0x12a766
0012a83c  ldr        r1, [r5, #0x1c]
0012a83e  ldr        r0, [r4, #0x14]
0012a840  subs       r0, r0, #2
0012a842  ldrh       r2, [r5, #0x10]
0012a844  mla        r0, r0, r2, r1
0012a848  ldr        r1, [r5, #4]
0012a84a  add        r0, r1
0012a84c  str        r0, [sp, #0x10]
0012a84e  str.w      r8, [sp]
0012a852  ldrh       r0, [r5, #0x10]
0012a854  mla        r0, sl, r0, r7
0012a858  ldr        r2, [sp, #0x18]
0012a85a  add.w      r1, r2, r0, lsl #9
0012a85e  movs       r3, #1
0012a860  mov        r2, r6
0012a862  ldr.w      ip, [pc, #0x40]
0012a866  ldr        r0, [sp, #0x10]
0012a868  ldr.w      ip, [ip]
0012a86c  blx        ip
0012a86e  ldr        r0, [r4, #0x1c]
0012a870  add.w      r0, r0, r6, lsl #9
0012a874  str        r0, [r4, #0x1c]
0012a876  ldr        r0, [r4, #0x18]
0012a878  add.w      r0, r0, r6, lsl #9
0012a87c  str        r0, [r4, #0x18]
0012a87e  ldrh       r1, [r5, #0x10]
0012a880  lsls       r1, r1, #9
0012a882  ldr        r0, [r4, #0x18]
0012a884  udiv       r2, r0, r1
0012a888  mls        r0, r1, r2, r0
0012a88c  str        r0, [r4, #0x18]
0012a88e  ldr        r1, [r4, #8]
0012a890  ldr        r0, [r4, #0x1c]
0012a892  cmp        r0, r1
0012a894  bls        #0x12a89e
0012a896  ldr        r0, [r4, #8]
0012a898  add.w      r0, r0, r6, lsl #9
0012a89c  str        r0, [r4, #8]
0012a89e  movs       r0, #1
0012a8a0  b          #0x12a766
0012a8a2  movs       r0, r0
0012a8a4  stm        r0!, {r3, r4, r5}
0012a8a6  movs       r2, r2
0012a8a8  cbnz       r0, #0x12a8e0
0012a8aa  movs       r2, r2
0012a8ac  lsls       r0, r0, #4
0012a8ae  lsls       r2, r0, #0xc
0012a8b0  lsls       r4, r0, #0x14
0012a8b2  lsls       r6, r0, #0x1c
0012a8b4  lsrs       r0, r1, #4
0012a8b6  lsrs       r2, r1, #0xc
0012a8b8  lsrs       r4, r1, #0x14
0012a8ba  lsrs       r6, r1, #0x1c
0012a8bc  asrs       r0, r2, #4
0012a8be  asrs       r2, r2, #0xc
0012a8c0  asrs       r4, r2, #0x14
0012a8c2  asrs       r6, r2, #0x1c
0012a8c4  adds       r0, r3, r4
0012a8c6  subs       r2, r3, r4
0012a8c8  adds       r4, r3, #4
0012a8ca  subs       r6, r3, #4
0012a8cc  movs       r1, #0x20
0012a8ce  movs       r3, #0x22
0012a8d0  movs       r5, #0x24
0012a8d2  movs       r7, #0x26
0012a8d4  cmp        r1, #0x28
0012a8d6  cmp        r3, #0x2a
0012a8d8  cmp        r5, #0x2c
0012a8da  cmp        r7, #0x2e
0012a8dc  adds       r1, #0x30
0012a8de  adds       r3, #0x32
0012a8e0  adds       r5, #0x34
0012a8e2  adds       r7, #0x36
0012a8e4  subs       r1, #0x38
0012a8e6  subs       r3, #0x3a
0012a8e8  subs       r5, #0x3c
0012a8ea  subs       r7, #0x3e
0012a8ec  str        r0, [r0, #0x14]
0012a8ee  str        r2, [r4, #0x34]
0012a8f0  str        r4, [r4, #0x54]
0012a8f2  str        r6, [r4, #0x74]
0012a8f4  ldr        r0, [r5, #0x14]
0012a8f6  ldr        r2, [r5, #0x34]
0012a8f8  ldr        r4, [r5, #0x54]
0012a8fa  ldr        r6, [r5, #0x74]
0012a8fc  strb       r0, [r6, #5]
0012a8fe  strb       r2, [r6, #0xd]
0012a900  strb       r4, [r6, #0x15]
0012a902  strb       r6, [r6, #0x1d]
0012a904  ldrb       r0, [r7, #5]
0012a906  ldrh       r2, [r7, r5]
0012a908  ldrb       r4, [r3, r5]
0012a90a  ldrsh      r6, [r3, r5]
0012a90c  str        r0, [r4, #0x14]
0012a90e  str        r2, [r4, #0x34]
0012a910  str        r4, [r4, #0x54]
0012a912  str        r6, [r4, #0x74]
0012a914  ldr        r0, [r5, #0x14]
0012a916  ldr        r2, [r5, #0x34]
0012a918  ldr        r4, [r5, #0x54]
0012a91a  ldr        r6, [r5, #0x74]
0012a91c  strb       r0, [r6, #5]
0012a91e  strb       r2, [r6, #0xd]
0012a920  strb       r4, [r6, #0x15]
0012a922  strb       r6, [r6, #0x1d]
0012a924  ldrb       r0, [r7, #5]
0012a926  ldrb       r2, [r7, #0xd]
0012a928  ldrb       r4, [r7, #0x15]
0012a92a  ldrb       r6, [r7, #0x1d]
0012a92c  movs       r0, r0
0012a92e  movs       r0, r0
0012a930  movs       r0, r0
0012a932  movs       r0, r0
0012a934  movs       r0, r0
0012a936  movs       r0, r0
0012a938  movs       r0, r0
0012a93a  movs       r0, r0
0012a93c  movs       r0, r0
0012a93e  movs       r0, r0
0012a940  movs       r0, r0
0012a942  movs       r0, r0
0012a944  movs       r0, r0
0012a946  movs       r0, r0
0012a948  movs       r0, r0
0012a94a  movs       r0, r0
0012a94c  movs       r0, r0
0012a94e  movs       r0, r0
0012a950  movs       r0, r0
0012a952  movs       r0, r0
0012a954  movs       r0, r0
0012a956  movs       r0, r0
0012a958  movs       r0, r0
0012a95a  movs       r0, r0
0012a95c  movs       r0, r0
0012a95e  movs       r0, r0
0012a960  movs       r0, r0
0012a962  movs       r0, r0
0012a964  movs       r0, r0
0012a966  movs       r0, r0
0012a968  movs       r0, r0
0012a96a  movs       r0, r0
0012a96c  movs       r0, r0
0012a96e  movs       r0, r0
0012a970  movs       r0, r0
0012a972  movs       r0, r0
0012a974  movs       r0, r0
0012a976  movs       r0, r0
0012a978  movs       r0, r0
0012a97a  movs       r0, r0
0012a97c  movs       r0, r0
0012a97e  movs       r0, r0
0012a980  movs       r0, r0
0012a982  movs       r0, r0
0012a984  movs       r0, r0
0012a986  movs       r0, r0
0012a988  movs       r0, r0
0012a98a  movs       r0, r0
0012a98c  movs       r0, r0
0012a98e  movs       r0, r0
0012a990  movs       r0, r0
0012a992  movs       r0, r0
0012a994  movs       r0, r0
0012a996  movs       r0, r0
0012a998  movs       r0, r0
0012a99a  movs       r0, r0
0012a99c  movs       r0, r0
0012a99e  movs       r0, r0
0012a9a0  movs       r0, r0
0012a9a2  movs       r0, r0
0012a9a4  movs       r0, r0
0012a9a6  movs       r0, r0
0012a9a8  movs       r0, r0
0012a9aa  movs       r0, r0
0012a9ac  lsls       r0, r0, #4
0012a9ae  lsls       r2, r0, #0xc
0012a9b0  lsls       r4, r0, #0x14
0012a9b2  lsls       r6, r0, #0x1c
0012a9b4  lsrs       r0, r1, #4
0012a9b6  lsrs       r2, r1, #0xc
0012a9b8  lsrs       r4, r1, #0x14
0012a9ba  lsrs       r6, r1, #0x1c
0012a9bc  asrs       r0, r2, #4
0012a9be  asrs       r2, r2, #0xc
0012a9c0  asrs       r4, r2, #0x14
0012a9c2  asrs       r6, r2, #0x1c
0012a9c4  adds       r0, r3, r4
0012a9c6  subs       r2, r3, r4
0012a9c8  adds       r4, r3, #4
0012a9ca  subs       r6, r3, #4
0012a9cc  movs       r1, #0x20
0012a9ce  movs       r3, #0x22
0012a9d0  movs       r5, #0x24
0012a9d2  movs       r7, #0x26
0012a9d4  cmp        r1, #0x28
0012a9d6  cmp        r3, #0x2a
0012a9d8  cmp        r5, #0x2c
0012a9da  cmp        r7, #0x2e
0012a9dc  adds       r1, #0x30
0012a9de  adds       r3, #0x32
0012a9e0  adds       r5, #0x34
0012a9e2  adds       r7, #0x36
0012a9e4  subs       r1, #0x38
0012a9e6  subs       r3, #0x3a
0012a9e8  subs       r5, #0x3c
0012a9ea  subs       r7, #0x3e
0012a9ec  adcs       r0, r0
0012a9ee  muls       r2, r0, r2
0012a9f0  cmp        r4, r8
0012a9f2  bxns       r8
0012a9f4  ldr        r1, [pc, #0x120]
0012a9f6  ldr        r3, [pc, #0x128]
0012a9f8  ldr        r5, [pc, #0x130]
0012a9fa  ldr        r7, [pc, #0x138]
0012a9fc  str        r0, [r2, r5]
0012a9fe  strh       r2, [r2, r5]
0012aa00  strb       r4, [r2, r5]
0012aa02  ldrsb      r6, [r2, r5]
0012aa04  ldr        r0, [r3, r5]
0012aa06  ldrh       r2, [r3, r5]
0012aa08  ldrb       r4, [r3, r5]
0012aa0a  ldrsh      r6, [r3, r5]
0012aa0c  adcs       r0, r4
0012aa0e  muls       r2, r0, r2
0012aa10  cmp        r4, r8
0012aa12  bxns       r8
0012aa14  ldr        r1, [pc, #0x120]
0012aa16  ldr        r3, [pc, #0x128]
0012aa18  ldr        r5, [pc, #0x130]
0012aa1a  ldr        r7, [pc, #0x138]
0012aa1c  str        r0, [r2, r5]
0012aa1e  strh       r2, [r2, r5]
0012aa20  strb       r4, [r2, r5]
0012aa22  ldrsb      r6, [r2, r5]
0012aa24  ldr        r0, [r3, r5]
0012aa26  ldrb       r2, [r3, #0xd]
0012aa28  ldrb       r4, [r7, #0x15]
0012aa2a  ldrb       r6, [r7, #0x1d]
0012aa2c  movs       r0, r0
0012aa2e  movs       r0, r0
0012aa30  movs       r0, r0
0012aa32  movs       r0, r0
0012aa34  movs       r0, r0
0012aa36  movs       r0, r0
0012aa38  movs       r0, r0
0012aa3a  movs       r0, r0
0012aa3c  movs       r0, r0
0012aa3e  movs       r0, r0
0012aa40  movs       r0, r0
0012aa42  movs       r0, r0
0012aa44  movs       r0, r0
0012aa46  movs       r0, r0
0012aa48  movs       r0, r0
0012aa4a  movs       r0, r0
0012aa4c  movs       r0, r0
0012aa4e  movs       r0, r0
0012aa50  movs       r0, r0
0012aa52  movs       r0, r0
0012aa54  movs       r0, r0
0012aa56  movs       r0, r0
0012aa58  movs       r0, r0
0012aa5a  movs       r0, r0
0012aa5c  movs       r0, r0
0012aa5e  movs       r0, r0
0012aa60  movs       r0, r0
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
0012aaac  lsls       r0, r0, #2
0012aaae  movs       r0, r0
0012aab0  movs       r0, r0
0012aab2  movs       r0, r0
0012aab4  movs       r0, r0
0012aab6  movs       r0, r0
0012aab8  lsls       r7, r7, #1
0012aaba  movs       r0, r0
0012aabc  movs       r0, r0
0012aabe  movs       r0, r0
0012aac0  lsls       r0, r4, #3
0012aac2  movs       r0, r0
0012aac4  lsls       r0, r0, #3
0012aac6  movs       r0, r0
0012aac8  movs       r6, r0
0012aaca  movs       r0, r0
0012aacc  lsls       r7, r7, #0x1f
0012aace  movs       r0, r0
0012aad0  lsls       r0, r0, #2
0012aad2  movs       r0, r0
0012aad4  lsls       r0, r6, #3
0012aad6  movs       r0, r0
0012aad8  lsls       r0, r4, #3
0012aada  movs       r0, r0
0012aadc  movs       r4, r1
0012aade  movs       r0, r0
0012aae0  .data      ; ffff
0012aae2  movs       r0, r0
0012aae4  lsrs       r0, r0, #0x20
0012aae6  movs       r0, r0
0012aae8  lsls       r0, r7, #3
0012aaea  movs       r0, r0
0012aaec  lsls       r0, r6, #3
0012aaee  movs       r0, r0
0012aaf0  movs       r2, r2
0012aaf2  movs       r0, r0
0012aaf4  vshr.u32   d16, d15, #1
0012aaf8  movs       r0, r0
0012aafa  movs       r1, r0
0012aafc  lsls       r4, r7, #3
0012aafe  movs       r0, r0
0012ab00  lsls       r0, r7, #3
0012ab02  movs       r0, r0
0012ab04  movs       r0, r3
0012ab06  movs       r0, r0
0012ab08  .data      ; ffff
0012ab0a  lsls       r7, r7, #0xf
0012ab0c  movs       r0, r0
0012ab0e  movs       r0, r4
0012ab10  lsls       r6, r7, #3
0012ab12  movs       r0, r0
0012ab14  lsls       r4, r7, #3
0012ab16  movs       r0, r0
0012ab18  movs       r6, r3
0012ab1a  movs       r0, r0
0012ab1c  .data      ; ffff
0012ab1e  ldrb       r7, [r7, #0x1f]
0012ab20  movs       r0, r0
0012ab22  lsls       r0, r0, #0x10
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
0012ab38  ldr        r5, [r6, #0x4c]
0012ab3a  movs       r2, r2
0012ab3c  strb       r5, [r0, #2]
0012ab3e  movs       r2, r2
0012ab40  str        r3, [r6, #0x30]
0012ab42  movs       r2, r2
0012ab44  str        r1, [r6, r6]
0012ab46  movs       r2, r2
0012ab48  strh       r1, [r3, #0x1e]
0012ab4a  movs       r2, r2
0012ab4c  ldr        r1, [r4, r2]
0012ab4e  movs       r2, r2
0012ab50  ldr        r6, [pc, #0x1b4]
0012ab52  movs       r2, r2
0012ab54  ldr        r4, [pc, #0x1b4]
0012ab56  movs       r2, r2
0012ab58  strh       r1, [r4, r4]
0012ab5a  movs       r2, r2
0012ab5c  strb       r1, [r5, r7]
0012ab5e  movs       r2, r2
0012ab60  str        r5, [r1, #0x4c]
0012ab62  movs       r2, r2
0012ab64  str        r0, [sp, #0x2d4]
0012ab66  movs       r2, r2
0012ab68  str        r5, [r2, #8]
0012ab6a  movs       r2, r2
0012ab6c  ldrh       r1, [r2, r1]
0012ab6e  movs       r2, r2
0012ab70  str        r5, [r4, #8]
0012ab72  movs       r2, r2
0012ab74  str        r1, [r4, #0x44]
0012ab76  movs       r2, r2
0012ab78  str        r5, [r5, #0x30]
0012ab7a  movs       r2, r2
0012ab7c  str        r5, [r4, r5]
0012ab7e  movs       r2, r2
0012ab80  str        r5, [r3, r5]
0012ab82  movs       r2, r2
0012ab84  ldr        r3, [pc, #0x194]
0012ab86  movs       r2, r2
0012ab88  ldrh       r5, [r3, r7]
0012ab8a  movs       r2, r2
0012ab8c  ldr        r0, [pc, #0x134]
0012ab8e  movs       r2, r2
0012ab90  strh       r3, [r3, #0x36]
0012ab92  movs       r2, r2
0012ab94  strh       r3, [r2, #0x36]
0012ab96  movs       r2, r2
0012ab98  add        r1, sb
0012ab9a  movs       r2, r2
0012ab9c  ldr        r1, [r7, r0]
0012ab9e  movs       r2, r2
0012aba0  ldr        r2, [pc, #0x27c]
0012aba2  movs       r2, r2
0012aba4  ldr        r7, [r4, #0x14]
0012aba6  movs       r2, r2
0012aba8  ldr        r2, [pc, #0x204]
0012abaa  movs       r2, r2
0012abac  strb       r1, [r2, r2]
0012abae  movs       r2, r2
0012abb0  ldrsb      r1, [r7, r1]
0012abb2  movs       r2, r2
0012abb4  str        r5, [r1, r1]
0012abb6  movs       r3, r6
0012abb8  ldr        r5, [pc, #0x15c]
0012abba  lsls       r1, r0, #1
0012abbc  adcs       r7, r2
0012abbe  lsls       r6, r2, #1
0012abc0  adcs       r1, r0
0012abc2  lsls       r3, r0, #1
0012abc4  ldr        r4, [pc, #0x118]
0012abc6  muls       r1, r0, r1
0012abc8  str        r1, [r0, r1]
0012abca  lsls       r5, r0, #1
0012abcc  ldrsb      r1, [r0, r1]
0012abce  lsls       r1, r1, #1
0012abd0  ldr        r4, [r2, r1]
0012abd2  lsls       r4, r2, #1
0012abd4  str        r2, [r1, r1]
0012abd6  lsls       r7, r0, #1
0012abd8  str        r2, [r1, r1]
0012abda  bxns       r8
0012abdc  ldr        r5, [pc, #0x108]
0012abde  lsls       r0, r2, #1
0012abe0  ldr        r1, [pc, #0x11c]
0012abe2  lsls       r6, r0, #1
0012abe4  strh       r4, [r1, r1]
0012abe6  lsls       r3, r0, #1
0012abe8  strh       r1, [r0, r5]
0012abea  lsls       r6, r0, #1
0012abec  bxns       sb
0012abee  lsls       r7, r0, #1
0012abf0  ldr        r5, [pc, #0x15c]
0012abf2  lsls       r6, r2, #1
0012abf4  ldr        r5, [pc, #0x104]
0012abf6  lsls       r6, r2, #1
0012abf8  adcs       r1, r0
0012abfa  lsls       r0, r3, #1
0012abfc  adcs       r1, r0
0012abfe  movs       r0, r0
0012ac00  str        r5, [r1, r1]
0012ac02  movs       r1, r6
0012ac04  str        r5, [r1, r1]
0012ac06  movs       r2, r6
0012ac08  adds       r4, #0x4d
0012ac0a  lsls       r1, r0, #1
0012ac0c  ldr        r7, [pc, #0x140]
0012ac0e  lsls       r3, r2, #1
0012ac10  muls       r1, r0, r1
0012ac12  lsls       r4, r2, #1
0012ac14  adds       r3, #0x4d
0012ac16  lsls       r5, r2, #1
0012ac18  cmp        r2, #0x2a
0012ac1a  movs       r0, r4
0012ac1c  cmp        r2, #0x2a
0012ac1e  movs       r0, r0
0012ac20  cmp        r2, #0x2a
0012ac22  movs       r0, r4
0012ac24  cmp        r2, #0x2a
0012ac26  movs       r0, r0
0012ac28  str        r2, [r5, #0x60]
0012ac2a  movs       r0, r0
0012ac2c  str        r2, [r5, #0x40]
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
0012ac68  movs       r0, r0
0012ac6a  movs       r0, r0
0012ac6c  movs       r0, r0
0012ac6e  movs       r0, r0
0012ac70  movs       r0, r0
0012ac72  movs       r0, r0
0012ac74  movs       r0, r0
0012ac76  movs       r0, r0
0012ac78  movs       r0, r0
0012ac7a  movs       r0, r0
0012ac7c  movs       r0, r0
0012ac7e  movs       r0, r0
0012ac80  movs       r0, r0
0012ac82  movs       r0, r0
0012ac84  movs       r0, r0
0012ac86  movs       r0, r0
0012ac88  movs       r0, r0
0012ac8a  movs       r0, r0
0012ac8c  movs       r0, r0
0012ac8e  movs       r0, r0
0012ac90  movs       r0, r0
0012ac92  movs       r0, r0
0012ac94  movs       r0, r0
0012ac96  movs       r0, r0
0012ac98  movs       r0, r0
0012ac9a  movs       r0, r0
0012ac9c  movs       r0, r0
0012ac9e  movs       r0, r0
0012aca0  movs       r0, r0
0012aca2  movs       r0, r0
0012aca4  movs       r0, r0
0012aca6  movs       r0, r0
0012aca8  movs       r0, r0
0012acaa  movs       r0, r0
0012acac  movs       r0, r0
0012acae  movs       r0, r0
0012acb0  movs       r0, r0
0012acb2  movs       r0, r0
0012acb4  movs       r0, r0
0012acb6  movs       r0, r0
0012acb8  movs       r0, r0
0012acba  movs       r0, r0
0012acbc  movs       r0, r0
0012acbe  movs       r0, r0
0012acc0  movs       r0, r0
0012acc2  movs       r0, r0
0012acc4  movs       r0, r0
0012acc6  movs       r0, r0
0012acc8  movs       r0, r0
0012acca  movs       r0, r0
0012accc  movs       r0, r0
0012acce  movs       r0, r0
0012acd0  movs       r0, r0
0012acd2  movs       r0, r0
0012acd4  movs       r0, r0
0012acd6  movs       r0, r0
0012acd8  movs       r0, r0
0012acda  movs       r0, r0
0012acdc  movs       r0, r0
0012acde  movs       r0, r0
0012ace0  movs       r0, r0
0012ace2  movs       r0, r0
0012ace4  movs       r0, r0
0012ace6  movs       r0, r0
0012ace8  movs       r0, r0
0012acea  movs       r0, r0
0012acec  movs       r0, r0
0012acee  movs       r0, r0
0012acf0  movs       r0, r0
0012acf2  movs       r0, r0
0012acf4  movs       r0, r0
0012acf6  movs       r0, r0
0012acf8  movs       r0, r0
0012acfa  movs       r0, r0
0012acfc  movs       r0, r0
0012acfe  movs       r0, r0
0012ad00  movs       r0, r0
0012ad02  movs       r0, r0
0012ad04  movs       r0, r0
0012ad06  movs       r0, r0
0012ad08  movs       r0, r0
0012ad0a  movs       r0, r0
0012ad0c  movs       r0, r0
0012ad0e  movs       r0, r0
0012ad10  movs       r0, r0
0012ad12  movs       r0, r0
0012ad14  movs       r0, r0
0012ad16  movs       r0, r0
0012ad18  movs       r0, r0
0012ad1a  movs       r0, r0
0012ad1c  movs       r0, r0
0012ad1e  movs       r0, r0
0012ad20  movs       r0, r0
0012ad22  movs       r0, r0
0012ad24  movs       r0, r0
0012ad26  movs       r0, r0
0012ad28  movs       r0, r0
0012ad2a  movs       r0, r0
0012ad2c  movs       r0, r0
0012ad2e  movs       r0, r0
0012ad30  movs       r0, r0
0012ad32  movs       r0, r0
0012ad34  movs       r0, r0
0012ad36  movs       r0, r0
0012ad38  movs       r0, r0
0012ad3a  movs       r0, r0
0012ad3c  movs       r0, r0
0012ad3e  movs       r0, r0
0012ad40  movs       r0, r0
0012ad42  movs       r0, r0
0012ad44  movs       r0, r0
0012ad46  movs       r0, r0
0012ad48  movs       r0, r0
0012ad4a  movs       r0, r0
0012ad4c  movs       r0, r0
0012ad4e  movs       r0, r0
0012ad50  movs       r0, r0
0012ad52  movs       r0, r0
0012ad54  movs       r0, r0
0012ad56  movs       r0, r0
0012ad58  movs       r0, r0
0012ad5a  movs       r0, r0
0012ad5c  movs       r0, r0
0012ad5e  movs       r0, r0
0012ad60  movs       r0, r0
0012ad62  movs       r0, r0
0012ad64  movs       r0, r0
0012ad66  movs       r0, r0
0012ad68  movs       r0, r0
0012ad6a  movs       r0, r0
0012ad6c  movs       r0, r0
0012ad6e  movs       r0, r0
0012ad70  movs       r0, r0
0012ad72  movs       r0, r0
0012ad74  movs       r0, r0
0012ad76  movs       r0, r0
0012ad78  movs       r0, r0
0012ad7a  movs       r0, r0
0012ad7c  movs       r0, r0
0012ad7e  movs       r0, r0
0012ad80  movs       r0, r0
0012ad82  movs       r0, r0
0012ad84  movs       r0, r0
0012ad86  movs       r0, r0
0012ad88  movs       r0, r0
0012ad8a  movs       r0, r0
0012ad8c  movs       r0, r0
0012ad8e  movs       r0, r0
0012ad90  movs       r0, r0
0012ad92  movs       r0, r0
0012ad94  movs       r0, r0
0012ad96  movs       r0, r0
0012ad98  movs       r0, r0
0012ad9a  movs       r0, r0
0012ad9c  movs       r0, r0
0012ad9e  movs       r0, r0
0012ada0  movs       r0, r0
0012ada2  movs       r0, r0
0012ada4  movs       r0, r0
0012ada6  movs       r0, r0
0012ada8  movs       r0, r0
0012adaa  movs       r0, r0
0012adac  movs       r0, r0
0012adae  movs       r0, r0
0012adb0  movs       r0, r0
0012adb2  movs       r0, r0
0012adb4  movs       r0, r0
0012adb6  movs       r0, r0
0012adb8  movs       r0, r0
0012adba  movs       r0, r0
0012adbc  movs       r0, r0
0012adbe  movs       r0, r0
0012adc0  movs       r0, r0
0012adc2  movs       r0, r0
0012adc4  movs       r0, r0
0012adc6  movs       r0, r0
0012adc8  movs       r0, r0
0012adca  movs       r0, r0
0012adcc  movs       r0, r0
0012adce  movs       r0, r0
0012add0  movs       r0, r0
0012add2  movs       r0, r0
0012add4  movs       r0, r0
0012add6  movs       r0, r0
0012add8  movs       r0, r0
0012adda  movs       r0, r0
0012addc  movs       r0, r0
0012adde  movs       r0, r0
0012ade0  movs       r0, r0
0012ade2  movs       r0, r0
0012ade4  movs       r0, r0
0012ade6  movs       r0, r0
0012ade8  movs       r0, r0
0012adea  movs       r0, r0
0012adec  movs       r0, r0
0012adee  movs       r0, r0
0012adf0  movs       r0, r0
0012adf2  movs       r0, r0
0012adf4  movs       r0, r0
0012adf6  movs       r0, r0
0012adf8  movs       r0, r0
0012adfa  movs       r0, r0
0012adfc  movs       r0, r0
0012adfe  movs       r0, r0
0012ae00  movs       r0, r0
0012ae02  movs       r0, r0
0012ae04  movs       r0, r0
0012ae06  movs       r0, r0
0012ae08  movs       r0, r0
0012ae0a  movs       r0, r0
0012ae0c  movs       r0, r0
0012ae0e  movs       r0, r0
0012ae10  movs       r0, r0
0012ae12  movs       r0, r0
0012ae14  movs       r0, r0
0012ae16  movs       r0, r0
0012ae18  movs       r0, r0
0012ae1a  movs       r0, r0
0012ae1c  movs       r0, r0
0012ae1e  movs       r0, r0
0012ae20  movs       r0, r0
0012ae22  movs       r0, r0
0012ae24  movs       r0, r0
0012ae26  movs       r0, r0
0012ae28  movs       r0, r0
0012ae2a  movs       r0, r0
0012ae2c  movs       r0, r0
0012ae2e  movs       r0, r0
0012ae30  movs       r0, r0
0012ae32  movs       r0, r0
0012ae34  movs       r0, r0
0012ae36  movs       r0, r0
0012ae38  movs       r0, r0
0012ae3a  movs       r0, r0
0012ae3c  movs       r0, r0
0012ae3e  movs       r0, r0
0012ae40  movs       r0, r0
0012ae42  movs       r0, r0
0012ae44  movs       r0, r0
0012ae46  movs       r0, r0
0012ae48  movs       r0, r0
0012ae4a  movs       r0, r0
0012ae4c  movs       r0, r0
0012ae4e  movs       r0, r0
0012ae50  movs       r0, r0
0012ae52  movs       r0, r0
0012ae54  movs       r0, r0
0012ae56  movs       r0, r0
0012ae58  movs       r0, r0
0012ae5a  movs       r0, r0
0012ae5c  movs       r0, r0
0012ae5e  movs       r0, r0
0012ae60  movs       r0, r0
0012ae62  movs       r0, r0
0012ae64  movs       r0, r0
0012ae66  movs       r0, r0
0012ae68  movs       r0, r0
0012ae6a  movs       r0, r0
0012ae6c  movs       r0, r0
0012ae6e  movs       r0, r0
0012ae70  movs       r0, r0
0012ae72  movs       r0, r0
0012ae74  movs       r0, r0
0012ae76  movs       r0, r0
0012ae78  movs       r0, r0
0012ae7a  movs       r0, r0
0012ae7c  movs       r0, r0
0012ae7e  movs       r0, r0
0012ae80  movs       r0, r0
0012ae82  movs       r0, r0
0012ae84  movs       r0, r0
0012ae86  movs       r0, r0
0012ae88  movs       r0, r0
0012ae8a  movs       r0, r0
0012ae8c  movs       r0, r0
0012ae8e  movs       r0, r0
0012ae90  movs       r0, r0
0012ae92  movs       r0, r0
0012ae94  movs       r0, r0
0012ae96  movs       r0, r0
0012ae98  movs       r0, r0
0012ae9a  movs       r0, r0
0012ae9c  movs       r0, r0
0012ae9e  movs       r0, r0
0012aea0  movs       r0, r0
0012aea2  movs       r0, r0
0012aea4  movs       r0, r0
0012aea6  movs       r0, r0
0012aea8  movs       r0, r0
0012aeaa  movs       r0, r0
0012aeac  movs       r0, r0
0012aeae  movs       r0, r0
0012aeb0  movs       r0, r0
0012aeb2  movs       r0, r0
0012aeb4  movs       r0, r0
0012aeb6  movs       r0, r0
0012aeb8  movs       r0, r0
0012aeba  movs       r0, r0
0012aebc  movs       r0, r0
0012aebe  movs       r0, r0
0012aec0  movs       r0, r0
0012aec2  movs       r0, r0
0012aec4  movs       r0, r0
0012aec6  movs       r0, r0
0012aec8  movs       r0, r0
0012aeca  movs       r0, r0
0012aecc  movs       r0, r0
0012aece  movs       r0, r0
0012aed0  movs       r0, r0
0012aed2  movs       r0, r0
0012aed4  movs       r0, r0
0012aed6  movs       r0, r0
0012aed8  movs       r0, r0
0012aeda  movs       r0, r0
0012aedc  movs       r0, r0
0012aede  movs       r0, r0
0012aee0  movs       r0, r0
0012aee2  movs       r0, r0
0012aee4  movs       r0, r0
0012aee6  movs       r0, r0
0012aee8  movs       r0, r0
0012aeea  movs       r0, r0
0012aeec  movs       r0, r0
0012aeee  movs       r0, r0
0012aef0  movs       r0, r0
0012aef2  movs       r0, r0
0012aef4  movs       r0, r0
0012aef6  movs       r0, r0
0012aef8  movs       r0, r0
0012aefa  movs       r0, r0
0012aefc  movs       r0, r0
0012aefe  movs       r0, r0
0012af00  movs       r0, r0
0012af02  movs       r0, r0
0012af04  movs       r0, r0
0012af06  movs       r0, r0
0012af08  movs       r0, r0
0012af0a  movs       r0, r0
0012af0c  movs       r0, r0
0012af0e  movs       r0, r0
0012af10  movs       r0, r0
0012af12  movs       r0, r0
0012af14  movs       r0, r0
0012af16  movs       r0, r0
0012af18  movs       r0, r0
0012af1a  movs       r0, r0
0012af1c  movs       r0, r0
0012af1e  movs       r0, r0
0012af20  movs       r0, r0
0012af22  movs       r0, r0
0012af24  movs       r0, r0
0012af26  movs       r0, r0
0012af28  movs       r0, r0
0012af2a  movs       r0, r0
0012af2c  movs       r0, r0
0012af2e  movs       r0, r0
0012af30  movs       r0, r0
0012af32  movs       r0, r0
0012af34  movs       r0, r0
0012af36  movs       r0, r0
0012af38  movs       r0, r0
0012af3a  movs       r0, r0
0012af3c  movs       r0, r0
0012af3e  movs       r0, r0
0012af40  movs       r0, r0
0012af42  movs       r0, r0
0012af44  movs       r0, r0
0012af46  movs       r0, r0
0012af48  movs       r0, r0
0012af4a  movs       r0, r0
0012af4c  movs       r0, r0
0012af4e  movs       r0, r0
0012af50  movs       r0, r0
0012af52  movs       r0, r0
0012af54  movs       r0, r0
0012af56  movs       r0, r0
0012af58  movs       r0, r0
0012af5a  movs       r0, r0
0012af5c  movs       r0, r0
0012af5e  movs       r0, r0
0012af60  movs       r0, r0
0012af62  movs       r0, r0
0012af64  movs       r0, r0
0012af66  movs       r0, r0
0012af68  movs       r0, r0
0012af6a  movs       r0, r0
0012af6c  movs       r0, r0
0012af6e  movs       r0, r0
0012af70  movs       r0, r0
0012af72  movs       r0, r0
0012af74  movs       r0, r0
0012af76  movs       r0, r0
0012af78  movs       r0, r0
0012af7a  movs       r0, r0
0012af7c  movs       r0, r0
0012af7e  movs       r0, r0
0012af80  movs       r0, r0
0012af82  movs       r0, r0
0012af84  movs       r0, r0
0012af86  movs       r0, r0
0012af88  movs       r0, r0
0012af8a  movs       r0, r0
0012af8c  movs       r0, r0
0012af8e  movs       r0, r0
0012af90  movs       r0, r0
0012af92  movs       r0, r0
0012af94  movs       r0, r0
0012af96  movs       r0, r0
0012af98  movs       r0, r0
0012af9a  movs       r0, r0
0012af9c  movs       r0, r0
0012af9e  movs       r0, r0
0012afa0  movs       r0, r0
0012afa2  movs       r0, r0
0012afa4  movs       r0, r0
0012afa6  movs       r0, r0
0012afa8  movs       r0, r0
0012afaa  movs       r0, r0
0012afac  movs       r0, r0
0012afae  movs       r0, r0
0012afb0  movs       r0, r0
0012afb2  movs       r0, r0
0012afb4  movs       r0, r0
0012afb6  movs       r0, r0
0012afb8  movs       r0, r0
0012afba  movs       r0, r0
0012afbc  movs       r0, r0
0012afbe  movs       r0, r0
0012afc0  movs       r0, r0
0012afc2  movs       r0, r0
0012afc4  movs       r0, r0
0012afc6  movs       r0, r0
0012afc8  movs       r0, r0
0012afca  movs       r0, r0
0012afcc  movs       r0, r0
0012afce  movs       r0, r0
0012afd0  movs       r0, r0
0012afd2  movs       r0, r0
0012afd4  movs       r0, r0
0012afd6  movs       r0, r0
0012afd8  movs       r0, r0
0012afda  movs       r0, r0
0012afdc  movs       r0, r0
0012afde  movs       r0, r0
0012afe0  movs       r0, r0
0012afe2  movs       r0, r0
0012afe4  movs       r0, r0
0012afe6  movs       r0, r0
0012afe8  movs       r0, r0
0012afea  movs       r0, r0
0012afec  movs       r0, r0
0012afee  movs       r0, r0
0012aff0  movs       r0, r0
0012aff2  movs       r0, r0
0012aff4  movs       r0, r0
0012aff6  movs       r0, r0
0012aff8  movs       r0, r0
0012affa  movs       r0, r0
0012affc  movs       r0, r0
0012affe  movs       r0, r0
0012b000  movs       r0, r0
0012b002  movs       r0, r0
0012b004  movs       r0, r0
0012b006  movs       r0, r0
0012b008  movs       r0, r0
0012b00a  movs       r0, r0
0012b00c  movs       r0, r0
0012b00e  movs       r0, r0
0012b010  movs       r0, r0
0012b012  movs       r0, r0
0012b014  movs       r0, r0
0012b016  movs       r0, r0
0012b018  movs       r0, r0
0012b01a  movs       r0, r0
0012b01c  movs       r0, r0
0012b01e  movs       r0, r0
0012b020  movs       r0, r0
0012b022  movs       r0, r0
0012b024  movs       r0, r0
0012b026  movs       r0, r0
0012b028  movs       r0, r0
0012b02a  movs       r0, r0
0012b02c  movs       r0, r0
0012b02e  movs       r0, r0
