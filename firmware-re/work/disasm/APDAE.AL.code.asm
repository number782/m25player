; APDAE.AL  code seg file=0x1000..0x173c runtime=0x108800..0x108f3c mode=arm32 insns=673 skipped=0
00108800  movs       r1, #0
00108802  strb       r1, [r0, #4]
00108804  movw       r1, #0x3132
00108808  movt       r1, #0x5835
0010880c  str        r1, [r0]
0010880e  bx         lr
00108810  push       {r4, r5, r7, lr}
00108812  sub        sp, #8
00108814  ldrd       r5, r4, [r0]
00108818  mov        r0, sp
0010881a  movs       r1, #0
0010881c  movs       r2, #0
0010881e  movs       r3, #0x43
00108820  bl         #0x108bc0
00108824  add        r0, sp, #4
00108826  movs       r1, #0
00108828  movs       r2, #0
0010882a  movs       r3, #0x51
0010882c  bl         #0x108bc0
00108830  ldr        r1, [sp, #4]
00108832  cmp        r1, #5
00108834  bhi.w      #0x1088be
00108838  tbb        [pc, r1]
0010883c  lsrs       r3, r0, #0x18
0010883e  asrs       r6, r2
00108840  movs       r5, #0x41
00108842  cmp        r5, #5
00108844  bhi        #0x1088ba
00108846  movs       r0, #0
00108848  tbb        [pc, r5]
0010884c  movs       r5, #0x39
0010884e  adds       r7, #0x39
00108850  lsls       r1, r7, #0xc
00108852  subs.w     r0, r4, #0x10
00108856  b          #0x10887e
00108858  cmp        r5, #5
0010885a  bhi        #0x1088ba
0010885c  movs       r0, #0
0010885e  tbb        [pc, r5]
00108862  subs       r6, r5, r0
00108864  cmp        r4, #0x2c
00108866  movs       r0, #0x2e
00108868  cmp        r5, #5
0010886a  bhi        #0x1088ba
0010886c  movs       r0, #0
0010886e  tbb        [pc, r5]
00108872  asrs       r6, r4, #8
00108874  movs       r4, #0x26
00108876  lsls       r6, r4, #0xc
00108878  orr        r0, r4, #1
0010887c  subs       r0, #9
0010887e  it         ne
00108880  movne.w    r0, #-1
00108884  b          #0x1088be
00108886  cmp        r5, #5
00108888  bhi        #0x1088ba
0010888a  movs       r0, #0
0010888c  tbb        [pc, r5]
00108890  lsls       r7, r2, #0xc
00108892  asrs       r5, r2, #0x14
00108894  lsrs       r7, r2, #4
00108896  movs       r0, #0
00108898  cmp        r4, #1
0010889a  it         hi
0010889c  movhi.w    r0, #-1
001088a0  b          #0x1088be
001088a2  cmp        r4, #0x10
001088a4  bhi        #0x1088ba
001088a6  movs       r0, #1
001088a8  movw       r1, #0x300
001088ac  lsls       r0, r4
001088ae  movt       r1, #1
001088b2  tst        r0, r1
001088b4  beq        #0x1088ba
001088b6  movs       r0, #0
001088b8  b          #0x1088be
001088ba  mov.w      r0, #-1
001088be  add        sp, #8
001088c0  pop        {r4, r5, r7, pc}
001088c2  nop        
001088c4  push.w     {r4, r5, r6, r7, r8, sb, lr}
001088c8  sub        sp, #0x14
001088ca  movs       r6, #0
001088cc  cmp        r1, #0xb
001088ce  bhi.w      #0x108bb8
001088d2  mov        r8, r0
001088d4  movw       r0, #0x11a4
001088d8  mov        r5, r2
001088da  add.w      r4, r8, r0
001088de  tbh        [pc, r1, lsl #1]
001088e2  movs       r4, r1
001088e4  lsls       r3, r5, #5
001088e6  lsls       r3, r5, #5
001088e8  movs       r2, r3
001088ea  movs       r1, r6
001088ec  movs       r2, r7
001088ee  lsls       r4, r3, #1
001088f0  lsls       r3, r5, #5
001088f2  lsls       r2, r5, #1
001088f4  lsls       r3, r7, #1
001088f6  lsls       r5, r1, #2
001088f8  lsls       r2, r4, #2
001088fa  movs       r0, #0xd
001088fc  str        r0, [sp, #0xc]
001088fe  movs       r0, #4
00108900  str        r0, [sp, #8]
00108902  add        r0, sp, #8
00108904  bl         #0x108810
00108908  cmp        r0, #0
0010890a  beq.w      #0x108ae4
0010890e  movs       r0, #0
00108910  str.w      r0, [r8]
00108914  b          #0x108950
00108916  ldr.w      r0, [r8]
0010891a  movw       r1, #0xbb80
0010891e  cmp        r0, r1
00108920  bgt        #0x108950
00108922  ldrh.w     r0, [r8, #4]
00108926  cmp        r0, #0
00108928  beq.w      #0x108bb6
0010892c  ldrsh.w    r3, [r5, #0xa]
00108930  ldrd       r1, r2, [r5]
00108934  ldrsh.w    r0, [r5, #8]
00108938  str        r0, [sp]
0010893a  add.w      r0, r8, #0xc
0010893e  bl         #0x108ef4
00108942  b          #0x108bb6
00108944  ldr.w      r0, [r8]
00108948  movw       r1, #0xbb80
0010894c  cmp        r0, r1
0010894e  ble        #0x108a30
00108950  mov.w      r6, #-1
00108954  b          #0x108bb8
00108956  ldr        r0, [r5]
00108958  cmp        r0, #0x77
0010895a  beq.w      #0x108b04
0010895e  cmp        r0, #7
00108960  bne.w      #0x108b26
00108964  movw       r3, #0x7ef4
00108968  movs       r0, #1
0010896a  movs       r1, #0
0010896c  movs       r2, #0x19
0010896e  str.w      r0, [r8, #4]
00108972  adds       r0, r5, #4
00108974  movt       r3, #0x13
00108978  ldrb       r7, [r0, r1]
0010897a  add.w      r6, r8, r1, lsl #2
0010897e  adds       r1, #1
00108980  add.w      r7, r2, r7, lsl #1
00108984  uxtb       r7, r7
00108986  cmp        r7, #0x31
00108988  it         hs
0010898a  movhs      r7, #0x31
0010898c  ldr.w      r7, [r3, r7, lsl #2]
00108990  cmp        r1, #7
00108992  str        r7, [r6, #0x30]
00108994  str        r7, [r6, #0x14]
00108996  bne        #0x108978
00108998  b          #0x108bb6
0010899a  mov        r0, r5
0010899c  movs       r1, #0
0010899e  movs       r2, #0x1c
001089a0  movs       r3, #1
001089a2  movs       r6, #0
001089a4  bl         #0x108bd6
001089a8  movw       r0, #0xfd2
001089ac  str        r0, [r5, #0xc]
001089ae  movw       r0, #0x1214
001089b2  str        r0, [r5]
001089b4  b          #0x108bb8
001089b6  movw       r4, #0x11f8
001089ba  ldr.w      r2, [r8]
001089be  mov        r1, r5
001089c0  add.w      r0, r8, r4
001089c4  bl         #0x108efe
001089c8  movw       r0, #0x11f4
001089cc  movs       r1, #1
001089ce  strh.w     r1, [r8, r0]
001089d2  strb.w     r1, [r8, r4]
001089d6  b          #0x108bb6
001089d8  movw       r0, #0x11f8
001089dc  ldr.w      r2, [r8]
001089e0  mov        r1, r5
001089e2  add        r0, r8
001089e4  bl         #0x108f08
001089e8  movw       r0, #0x11f6
001089ec  movs       r1, #1
001089ee  strh.w     r1, [r8, r0]
001089f2  movw       r0, #0x11f9
001089f6  strb.w     r1, [r8, r0]
001089fa  b          #0x108bb6
001089fc  ldrh.w     r0, [r4, #0x50]
00108a00  cmp        r0, #1
00108a02  bne        #0x108aba
00108a04  ldrsh.w    r0, [r5, #8]
00108a08  ldrsh.w    r3, [r5, #0xa]
00108a0c  ldrd       r1, r2, [r5]
00108a10  ldrh       r7, [r5, #0xc]
00108a12  add.w      r6, r4, #0x54
00108a16  cmp        r7, #0x10
00108a18  bne.w      #0x108b2e
00108a1c  str        r0, [sp]
00108a1e  mov        r0, r6
00108a20  bl         #0x108d6e
00108a24  b          #0x108b36
00108a26  movw       r0, #0x11f6
00108a2a  ldrsh.w    r6, [r8, r0]
00108a2e  b          #0x108bb8
00108a30  ldrh.w     r0, [r8, #6]
00108a34  cmp        r0, #0
00108a36  beq.w      #0x108b42
00108a3a  mov.w      sb, #1
00108a3e  movs       r0, #0
00108a40  add.w      r6, r8, #0x19c
00108a44  strh.w     sb, [r4, #0x4c]
00108a48  strh.w     sb, [r5, #0x14]
00108a4c  str        r0, [r5, #0x18]
00108a4e  mov.w      r0, #0x11e0
00108a52  ldr.w      r0, [r8, r0]
00108a56  strd       r0, r0, [r5, #0xc]
00108a5a  ldrh       r0, [r5, #0xa]
00108a5c  ldrh.w     r1, [r4, #0x4e]
00108a60  ldr        r2, [r5]
00108a62  sxth       r1, r1
00108a64  sxth       r0, r0
00108a66  movs       r7, #0x40
00108a68  str        r2, [r4, #0x34]
00108a6a  add.w      r2, r2, r1, lsl #1
00108a6e  ldr        r3, [r5, #4]
00108a70  add.w      r3, r3, r1, lsl #1
00108a74  strd       r2, r3, [r4, #0x34]
00108a78  subs       r2, r0, r1
00108a7a  adds       r1, #0x40
00108a7c  cmp        r1, r0
00108a7e  it         gt
00108a80  sxthgt     r7, r2
00108a82  mov        r0, r6
00108a84  mov        r1, r7
00108a86  bl         #0x108f12
00108a8a  ldr        r0, [r4]
00108a8c  ldr        r1, [r4, #0x10]
00108a8e  cmp        r0, r1
00108a90  blt        #0x108a9c
00108a92  ldr        r1, [r4, #0x18]
00108a94  ldr        r2, [r4, #0x24]
00108a96  add        r1, r2
00108a98  cmp        r0, r1
00108a9a  bge        #0x108b6a
00108a9c  strh.w     sb, [r4, #0x4c]
00108aa0  ldrh.w     r0, [r4, #0x4e]
00108aa4  add        r0, r7
00108aa6  strh.w     r0, [r4, #0x4e]
00108aaa  sxth       r1, r0
00108aac  ldrsh.w    r0, [r5, #0xa]
00108ab0  cmp        r1, r0
00108ab2  blt        #0x108a60
00108ab4  movs       r2, #0
00108ab6  strh       r2, [r5, #0x16]
00108ab8  b          #0x108b96
00108aba  ldrh.w     r0, [r4, #0x52]
00108abe  subs       r0, #1
00108ac0  cmp        r0, #1
00108ac2  bhi        #0x108bb6
00108ac4  ldrsh.w    r7, [r5, #8]
00108ac8  ldrsh.w    r3, [r5, #0xa]
00108acc  ldrd       r1, r2, [r5]
00108ad0  ldrh       r6, [r5, #0xc]
00108ad2  movw       r0, #0x11f8
00108ad6  add        r0, r8
00108ad8  cmp        r6, #0x10
00108ada  bne        #0x108b52
00108adc  str        r7, [sp]
00108ade  bl         #0x108dfc
00108ae2  b          #0x108b58
00108ae4  ldr        r0, [r5, #8]
00108ae6  movw       r1, #0x1213
00108aea  cmp        r0, r1
00108aec  bls        #0x108af8
00108aee  ldr        r0, [r5, #0x14]
00108af0  movw       r1, #0xfd1
00108af4  cmp        r0, r1
00108af6  bhi        #0x108baa
00108af8  movs       r0, #0
00108afa  mvn        r6, #1
00108afe  str.w      r0, [r8]
00108b02  b          #0x108bb8
00108b04  ldr.w      r1, [r8]
00108b08  movw       r0, #0xbb80
00108b0c  cmp        r1, r0
00108b0e  bgt        #0x108bb6
00108b10  mov.w      r0, #0x10000
00108b14  str.w      r0, [r8, #4]
00108b18  add.w      r0, r8, #0x19c
00108b1c  ldrsb.w    r2, [r5, #4]
00108b20  bl         #0x108f1c
00108b24  b          #0x108bb6
00108b26  movs       r6, #0
00108b28  str.w      r6, [r8, #4]
00108b2c  b          #0x108bb8
00108b2e  str        r0, [sp]
00108b30  mov        r0, r6
00108b32  bl         #0x108bec
00108b36  ldrb       r0, [r6]
00108b38  cbnz       r0, #0x108bb6
00108b3a  movs       r0, #2
00108b3c  strh.w     r0, [r4, #0x50]
00108b40  b          #0x108bb6
00108b42  movs       r0, #1
00108b44  add.w      r3, r5, #0xc
00108b48  str        r0, [r5, #0x18]
00108b4a  ldm.w      r5, {r0, r1, r2}
00108b4e  stm        r3!, {r0, r1, r2}
00108b50  b          #0x108bb6
00108b52  str        r7, [sp]
00108b54  bl         #0x108c74
00108b58  movw       r0, #0x11f9
00108b5c  ldrb.w     r0, [r8, r0]
00108b60  cbnz       r0, #0x108bb6
00108b62  movs       r0, #2
00108b64  strh.w     r0, [r4, #0x52]
00108b68  b          #0x108bb6
00108b6a  movs       r0, #2
00108b6c  strh.w     r0, [r4, #0x4c]
00108b70  ldrh.w     r0, [r4, #0x4e]
00108b74  add        r0, r7
00108b76  strh.w     r0, [r4, #0x4e]
00108b7a  mov        r0, r6
00108b7c  bl         #0x108f26
00108b80  movs       r0, #3
00108b82  strh.w     r0, [r4, #0x4c]
00108b86  movw       r0, #0x11d4
00108b8a  ldr.w      r0, [r8, r0]
00108b8e  strh       r0, [r5, #0x16]
00108b90  ldrh       r0, [r5, #0xa]
00108b92  ldrh.w     r1, [r4, #0x4e]
00108b96  sxth       r0, r0
00108b98  sxth       r1, r1
00108b9a  movs       r6, #0
00108b9c  cmp        r1, r0
00108b9e  blt        #0x108bb8
00108ba0  movs       r0, #1
00108ba2  str        r0, [r5, #0x18]
00108ba4  strh.w     r6, [r4, #0x4e]
00108ba8  b          #0x108bb8
00108baa  ldr        r4, [r5, #0x24]
00108bac  mov        r0, r5
00108bae  bl         #0x108f30
00108bb2  str.w      r4, [r8]
00108bb6  movs       r6, #0
00108bb8  mov        r0, r6
00108bba  add        sp, #0x14
00108bbc  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00108bc0  svc        #0xf
00108bc2  svc        #0xb
00108bc4  svc        #0x41
00108bc6  svc        #0x11
00108bc8  svc        #6
00108bca  svc        #2
00108bcc  svc        #0x41
00108bce  svc        #0x40
00108bd0  svc        #0x40
00108bd2  svc        #0x42
00108bd4  svc        #0x40
00108bd6  svc        #0x10
00108bd8  svc        #7
00108bda  svc        #9
00108bdc  svc        #0xa
00108bde  svc        #8
00108be0  svc        #1
00108be2  svc        #0x41
00108be4  svc        #0x43
00108be6  svc        #0x45
00108be8  svc        #0
00108bea  movs       r0, r0
00108bec  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108bf0  ldr        r7, [r0, #4]
00108bf2  cbz        r7, #0x108c70
00108bf4  ldr.w      ip, [r0, #0xc]
00108bf8  cmp        r3, #1
00108bfa  blt        #0x108c6c
00108bfc  ldr.w      lr, [r0, #8]
00108c00  ldr.w      r8, [sp, #0x24]
00108c04  movs       r5, #0
00108c06  nop        
00108c08  cmp.w      r8, #1
00108c0c  beq        #0x108c2c
00108c0e  cmp.w      r8, #2
00108c12  bne        #0x108c50
00108c14  ldr        r6, [r1]
00108c16  add.w      sl, r2, r5, lsl #2
00108c1a  asr.w      sb, ip, #0x1f
00108c1e  smull      r6, r7, r6, ip
00108c22  lsrs       r6, r6, #0x1b
00108c24  orr.w      r6, r6, r7, lsl #5
00108c28  str        r6, [r1]
00108c2a  b          #0x108c32
00108c2c  asr.w      sb, ip, #0x1f
00108c30  mov        sl, r1
00108c32  ldr.w      r4, [sl]
00108c36  umull      fp, r7, ip, r4
00108c3a  asrs       r6, r4, #0x1f
00108c3c  mla        r6, ip, r6, r7
00108c40  mla        r4, sb, r4, r6
00108c44  lsr.w      r6, fp, #0x1b
00108c48  orr.w      r4, r6, r4, lsl #5
00108c4c  str.w      r4, [sl]
00108c50  ldr        r4, [r0, #4]
00108c52  subs       r4, #1
00108c54  str        r4, [r0, #4]
00108c56  beq        #0x108c64
00108c58  adds       r5, #1
00108c5a  add        ip, lr
00108c5c  adds       r1, #4
00108c5e  cmp        r5, r3
00108c60  blt        #0x108c08
00108c62  b          #0x108c6c
00108c64  mov.w      ip, #0
00108c68  strb.w     ip, [r0]
00108c6c  str.w      ip, [r0, #0xc]
00108c70  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108c74  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108c78  sub        sp, #4
00108c7a  ldr        r7, [r0, #0x10]
00108c7c  ldr.w      ip, [sp, #0x28]
00108c80  cbz        r7, #0x108cf8
00108c82  ldr.w      lr, [r0, #0x18]
00108c86  cmp        r3, #1
00108c88  str        r2, [sp]
00108c8a  blt        #0x108d26
00108c8c  ldr        r2, [r0, #0x14]
00108c8e  movs       r4, #0
00108c90  mov        r6, r1
00108c92  nop        
00108c94  cmp.w      ip, #1
00108c98  beq        #0x108cbc
00108c9a  cmp.w      ip, #2
00108c9e  bne        #0x108ce2
00108ca0  ldr        r5, [r6]
00108ca2  asr.w      sb, lr, #0x1f
00108ca6  smull      r5, r7, r5, lr
00108caa  lsrs       r5, r5, #0x1b
00108cac  orr.w      r5, r5, r7, lsl #5
00108cb0  str        r5, [r6]
00108cb2  ldr        r5, [sp]
00108cb4  add.w      sl, r5, r4, lsl #2
00108cb8  b          #0x108cc2
00108cba  nop        
00108cbc  asr.w      sb, lr, #0x1f
00108cc0  mov        sl, r6
00108cc2  ldr.w      r7, [sl]
00108cc6  umull      fp, r5, lr, r7
00108cca  asr.w      r8, r7, #0x1f
00108cce  mla        r5, lr, r8, r5
00108cd2  mla        r5, sb, r7, r5
00108cd6  lsr.w      r7, fp, #0x1b
00108cda  orr.w      r5, r7, r5, lsl #5
00108cde  str.w      r5, [sl]
00108ce2  ldr        r5, [r0, #0x10]
00108ce4  sub.w      lr, lr, r2
00108ce8  subs       r5, #1
00108cea  str        r5, [r0, #0x10]
00108cec  beq        #0x108d2a
00108cee  adds       r4, #1
00108cf0  adds       r6, #4
00108cf2  cmp        r4, r3
00108cf4  blt        #0x108c94
00108cf6  b          #0x108d30
00108cf8  cmp        r3, #1
00108cfa  blt        #0x108d68
00108cfc  movs       r0, #0
00108cfe  movs       r6, #0
00108d00  cmp.w      ip, #2
00108d04  beq        #0x108d14
00108d06  cmp.w      ip, #1
00108d0a  mov        r7, r1
00108d0c  it         eq
00108d0e  streq.w    r0, [r7, r6, lsl #2]
00108d12  b          #0x108d1e
00108d14  mov        r7, r2
00108d16  str.w      r0, [r1, r6, lsl #2]
00108d1a  str.w      r0, [r7, r6, lsl #2]
00108d1e  adds       r6, #1
00108d20  cmp        r3, r6
00108d22  bne        #0x108d00
00108d24  b          #0x108d68
00108d26  movs       r4, #0
00108d28  b          #0x108d30
00108d2a  movs       r2, #0
00108d2c  str        r2, [r0, #0x18]
00108d2e  strb       r2, [r0, #1]
00108d30  ldrb       r2, [r0, #1]
00108d32  cbz        r2, #0x108d3a
00108d34  str.w      lr, [r0, #0x18]
00108d38  b          #0x108d68
00108d3a  adds       r0, r4, #1
00108d3c  ldr        r2, [sp]
00108d3e  cmp        r0, r3
00108d40  bge        #0x108d68
00108d42  movs       r6, #0
00108d44  cmp.w      ip, #2
00108d48  beq        #0x108d58
00108d4a  cmp.w      ip, #1
00108d4e  mov        r7, r1
00108d50  it         eq
00108d52  streq.w    r6, [r7, r0, lsl #2]
00108d56  b          #0x108d62
00108d58  mov        r7, r2
00108d5a  str.w      r6, [r1, r0, lsl #2]
00108d5e  str.w      r6, [r7, r0, lsl #2]
00108d62  adds       r0, #1
00108d64  cmp        r3, r0
00108d66  bne        #0x108d44
00108d68  add        sp, #4
00108d6a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108d6e  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00108d72  ldr.w      lr, [r0, #4]
00108d76  cmp.w      lr, #0
00108d7a  it         eq
00108d7c  popeq.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00108d80  ldr.w      ip, [r0, #0xc]
00108d84  cmp        r3, #1
00108d86  blt        #0x108df4
00108d88  ldr.w      sb, [r0, #8]
00108d8c  ldr.w      r8, [sp, #0x20]
00108d90  sub.w      sl, lr, #1
00108d94  movs       r6, #0
00108d96  nop        
00108d98  cmp.w      r8, #1
00108d9c  beq        #0x108dc0
00108d9e  cmp.w      r8, #2
00108da2  bne        #0x108dd2
00108da4  ldrsh.w    r4, [r1]
00108da8  add.w      r7, r2, r6, lsl #1
00108dac  smull      r4, r5, r4, ip
00108db0  lsrs       r4, r4, #0x1b
00108db2  orr.w      r4, r4, r5, lsl #5
00108db6  strh       r4, [r1]
00108db8  ldrsh.w    r4, [r2, r6, lsl #1]
00108dbc  b          #0x108dc6
00108dbe  nop        
00108dc0  ldrsh.w    r4, [r1]
00108dc4  mov        r7, r1
00108dc6  smull      r4, r5, r4, ip
00108dca  lsrs       r4, r4, #0x1b
00108dcc  orr.w      r4, r4, r5, lsl #5
00108dd0  strh       r4, [r7]
00108dd2  cmp        sl, r6
00108dd4  beq        #0x108de8
00108dd6  adds       r6, #1
00108dd8  add        ip, sb
00108dda  adds       r1, #2
00108ddc  cmp        r6, r3
00108dde  blt        #0x108d98
00108de0  sub.w      r1, lr, r6
00108de4  str        r1, [r0, #4]
00108de6  b          #0x108df4
00108de8  mov.w      ip, #0
00108dec  strb.w     ip, [r0]
00108df0  str.w      ip, [r0, #4]
00108df4  str.w      ip, [r0, #0xc]
00108df8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00108dfc  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108e00  ldr.w      r8, [r0, #0x10]
00108e04  ldr.w      ip, [sp, #0x24]
00108e08  cmp.w      r8, #0
00108e0c  beq        #0x108e78
00108e0e  ldr.w      lr, [r0, #0x18]
00108e12  cmp        r3, #1
00108e14  blt        #0x108ea6
00108e16  ldr.w      sb, [r0, #0x14]
00108e1a  sub.w      sl, r8, #1
00108e1e  movs       r4, #0
00108e20  mov        r5, r1
00108e22  nop        
00108e24  cmp.w      ip, #1
00108e28  beq        #0x108e50
00108e2a  cmp.w      ip, #2
00108e2e  bne        #0x108e62
00108e30  ldrsh.w    r6, [r5]
00108e34  smull      r6, r7, r6, lr
00108e38  lsrs       r6, r6, #0x1b
00108e3a  orr.w      r6, r6, r7, lsl #5
00108e3e  strh       r6, [r5]
00108e40  add.w      r6, r2, r4, lsl #1
00108e44  ldrsh.w    r7, [r2, r4, lsl #1]
00108e48  smull      r7, fp, r7, lr
00108e4c  b          #0x108e5a
00108e4e  nop        
00108e50  ldrsh.w    r6, [r5]
00108e54  smull      r7, fp, r6, lr
00108e58  mov        r6, r5
00108e5a  lsrs       r7, r7, #0x1b
00108e5c  orr.w      r7, r7, fp, lsl #5
00108e60  strh       r7, [r6]
00108e62  sub.w      lr, lr, sb
00108e66  cmp        sl, r4
00108e68  beq        #0x108eaa
00108e6a  adds       r4, #1
00108e6c  adds       r5, #2
00108e6e  cmp        r4, r3
00108e70  blt        #0x108e24
00108e72  sub.w      r5, r8, r4
00108e76  b          #0x108eb0
00108e78  cmp        r3, #1
00108e7a  blt        #0x108ef0
00108e7c  movs       r0, #0
00108e7e  movs       r7, #0
00108e80  cmp.w      ip, #2
00108e84  beq        #0x108e94
00108e86  cmp.w      ip, #1
00108e8a  mov        r6, r1
00108e8c  it         eq
00108e8e  strheq.w   r0, [r6, r7, lsl #1]
00108e92  b          #0x108e9e
00108e94  mov        r6, r2
00108e96  strh.w     r0, [r1, r7, lsl #1]
00108e9a  strh.w     r0, [r6, r7, lsl #1]
00108e9e  adds       r7, #1
00108ea0  cmp        r3, r7
00108ea2  bne        #0x108e80
00108ea4  b          #0x108ef0
00108ea6  movs       r4, #0
00108ea8  b          #0x108eb2
00108eaa  movs       r5, #0
00108eac  str        r5, [r0, #0x18]
00108eae  strb       r5, [r0, #1]
00108eb0  str        r5, [r0, #0x10]
00108eb2  ldrb       r5, [r0, #1]
00108eb4  cbz        r5, #0x108ebe
00108eb6  str.w      lr, [r0, #0x18]
00108eba  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108ebe  adds       r0, r4, #1
00108ec0  cmp        r0, r3
00108ec2  it         ge
00108ec4  popge.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108ec8  movs       r7, #0
00108eca  nop        
00108ecc  cmp.w      ip, #2
00108ed0  beq        #0x108ee0
00108ed2  cmp.w      ip, #1
00108ed6  mov        r6, r1
00108ed8  it         eq
00108eda  strheq.w   r7, [r6, r0, lsl #1]
00108ede  b          #0x108eea
00108ee0  mov        r6, r2
00108ee2  strh.w     r7, [r1, r0, lsl #1]
00108ee6  strh.w     r7, [r6, r0, lsl #1]
00108eea  adds       r0, #1
00108eec  cmp        r3, r0
00108eee  bne        #0x108ecc
00108ef0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108ef4  movw       ip, #0x80dd
00108ef8  movt       ip, #0x1b80
00108efc  bx         ip
00108efe  movw       ip, #0x807b
00108f02  movt       ip, #0x1b84
00108f06  bx         ip
00108f08  movw       ip, #0x80a5
00108f0c  movt       ip, #0x1b84
00108f10  bx         ip
00108f12  movw       ip, #0x8001
00108f16  movt       ip, #0x1b82
00108f1a  bx         ip
00108f1c  movw       ip, #0x85a5
00108f20  movt       ip, #0x1b82
00108f24  bx         ip
00108f26  movw       ip, #0x8089
00108f2a  movt       ip, #0x1b82
00108f2e  bx         ip
00108f30  movw       ip, #0x8001
00108f34  movt       ip, #0x1b84
00108f38  bx         ip
00108f3a  movs       r0, r0
