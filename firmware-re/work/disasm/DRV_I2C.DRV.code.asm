; DRV_I2C.DRV  code seg file=0x800..0xcd4 runtime=0x300c00..0x3010d4 mode=arm32 insns=516 skipped=0
; export=0x3010d4 init=0x15000001 exit=0x15000007 data=0x3010d4..0x3010fc extra(file off,size)=0x1800,0x0
00300c00  ldr        r1, [r0, #0x10]
00300c02  ldr        r1, [r1]
00300c04  orr        r1, r1, #0x80
00300c08  ldr        r2, [r0, #0x10]
00300c0a  str        r1, [r2]
00300c0c  bx         lr
00300c0e  ldr        r1, [r0]
00300c10  ldr        r1, [r1]
00300c12  orr        r1, r1, #0x80
00300c16  ldr        r2, [r0]
00300c18  str        r1, [r2]
00300c1a  bx         lr
00300c1c  ldr        r1, [r0]
00300c1e  ldr        r1, [r1]
00300c20  orr        r1, r1, #0x40
00300c24  ldr        r2, [r0]
00300c26  str        r1, [r2]
00300c28  bx         lr
00300c2a  ldr        r1, [r0, #0x10]
00300c2c  ldr        r1, [r1]
00300c2e  orr        r1, r1, #0x40
00300c32  ldr        r2, [r0, #0x10]
00300c34  str        r1, [r2]
00300c36  bx         lr
00300c38  ldrb       r2, [r0]
00300c3a  movs       r1, #0
00300c3c  b          #0x300c42
00300c3e  adds       r3, r1, #1
00300c40  uxtb       r1, r3
00300c42  cmp        r1, r2
00300c44  blt        #0x300c3e
00300c46  bx         lr
00300c48  push       {r4, r5, lr}
00300c4a  mov        r4, r0
00300c4c  mov        r5, r1
00300c4e  ldr        r0, [r4, #4]
00300c50  ldr        r0, [r0]
00300c52  ldr        r1, [r4, #0xc]
00300c54  orrs       r0, r1
00300c56  ldr        r1, [r4, #4]
00300c58  str        r0, [r1]
00300c5a  mov        r0, r5
00300c5c  bl         #0x300c38
00300c60  pop        {r4, r5, pc}
00300c62  push       {r4, r5, lr}
00300c64  mov        r4, r0
00300c66  mov        r5, r1
00300c68  ldr        r0, [r4, #0x14]
00300c6a  ldr        r0, [r0]
00300c6c  ldr        r1, [r4, #0x1c]
00300c6e  orrs       r0, r1
00300c70  ldr        r1, [r4, #0x14]
00300c72  str        r0, [r1]
00300c74  mov        r0, r5
00300c76  bl         #0x300c38
00300c7a  pop        {r4, r5, pc}
00300c7c  push       {r4, r5, lr}
00300c7e  mov        r4, r0
00300c80  mov        r5, r1
00300c82  mov        r1, r5
00300c84  mov        r0, r4
00300c86  bl         #0x300c62
00300c8a  mov        r1, r5
00300c8c  mov        r0, r4
00300c8e  bl         #0x300c48
00300c92  mov        r0, r4
00300c94  bl         #0x300c2a
00300c98  mov        r0, r4
00300c9a  bl         #0x300c1c
00300c9e  mov        r0, r4
00300ca0  bl         #0x300c0e
00300ca4  mov        r0, r4
00300ca6  bl         #0x300c00
00300caa  pop        {r4, r5, pc}
00300cac  ldr        r1, [r0]
00300cae  ldr        r1, [r1]
00300cb0  bic        r1, r1, #0x80
00300cb4  ldr        r2, [r0]
00300cb6  str        r1, [r2]
00300cb8  bx         lr
00300cba  ldr        r1, [r0]
00300cbc  ldr        r1, [r1]
00300cbe  bic        r1, r1, #0x40
00300cc2  ldr        r2, [r0]
00300cc4  str        r1, [r2]
00300cc6  bx         lr
00300cc8  ldr        r1, [r0, #0x10]
00300cca  ldr        r1, [r1]
00300ccc  bic        r1, r1, #0x80
00300cd0  ldr        r2, [r0, #0x10]
00300cd2  str        r1, [r2]
00300cd4  bx         lr
00300cd6  ldr        r1, [r0, #0x10]
00300cd8  ldr        r1, [r1]
00300cda  bic        r1, r1, #0x40
00300cde  ldr        r2, [r0, #0x10]
00300ce0  str        r1, [r2]
00300ce2  bx         lr
00300ce4  push       {lr}
00300ce6  mov        r3, r0
00300ce8  mov        r0, r3
00300cea  bl         #0x300cd6
00300cee  mov        r0, r3
00300cf0  bl         #0x300cc8
00300cf4  mov        r0, r3
00300cf6  bl         #0x300cba
00300cfa  mov        r0, r3
00300cfc  bl         #0x300cac
00300d00  pop        {pc}
00300d02  push       {r4, r5, lr}
00300d04  mov        r4, r0
00300d06  mov        r5, r1
00300d08  ldr        r0, [r4, #0x14]
00300d0a  ldr        r0, [r0]
00300d0c  ldr        r1, [r4, #0x1c]
00300d0e  bics       r0, r1
00300d10  ldr        r1, [r4, #0x14]
00300d12  str        r0, [r1]
00300d14  mov        r0, r5
00300d16  bl         #0x300c38
00300d1a  pop        {r4, r5, pc}
00300d1c  push       {r4, r5, lr}
00300d1e  mov        r4, r0
00300d20  mov        r5, r1
00300d22  ldr        r0, [r4, #4]
00300d24  ldr        r0, [r0]
00300d26  ldr        r1, [r4, #0xc]
00300d28  bics       r0, r1
00300d2a  ldr        r1, [r4, #4]
00300d2c  str        r0, [r1]
00300d2e  mov        r0, r5
00300d30  bl         #0x300c38
00300d34  pop        {r4, r5, pc}
00300d36  mov        r2, r0
00300d38  movs       r0, #0
00300d3a  b          #0x300d4c
00300d3c  lsr.w      r3, r2, r0
00300d40  and        r1, r3, #1
00300d44  cbz        r1, #0x300d48
00300d46  b          #0x300d50
00300d48  adds       r3, r0, #1
00300d4a  uxtb       r0, r3
00300d4c  cmp        r0, #0x20
00300d4e  blt        #0x300d3c
00300d50  nop        
00300d52  bx         lr
00300d54  push       {r4, r5, r6, lr}
00300d56  mov        r4, r0
00300d58  ldr        r0, [r4, #0x18]
00300d5a  ldr        r0, [r0]
00300d5c  ldr        r1, [r4, #0x1c]
00300d5e  and.w      r5, r0, r1
00300d62  ldr        r0, [r4, #0x1c]
00300d64  bl         #0x300d36
00300d68  mov        r6, r0
00300d6a  lsr.w      r0, r5, r6
00300d6e  and        r5, r0, #1
00300d72  mov        r6, r5
00300d74  mov        r0, r6
00300d76  pop        {r4, r5, r6, pc}
00300d78  push       {r4, r5, lr}
00300d7a  mov        r4, r0
00300d7c  mov        r5, r1
00300d7e  mov        r1, r5
00300d80  mov        r0, r4
00300d82  bl         #0x300c62
00300d86  mov        r1, r5
00300d88  mov        r0, r4
00300d8a  bl         #0x300c48
00300d8e  mov        r1, r5
00300d90  mov        r0, r4
00300d92  bl         #0x300d02
00300d96  mov        r1, r5
00300d98  mov        r0, r4
00300d9a  bl         #0x300d1c
00300d9e  pop        {r4, r5, pc}
00300da0  push       {r4, r5, lr}
00300da2  mov        r4, r0
00300da4  mov        r5, r1
00300da6  mov        r1, r5
00300da8  mov        r0, r4
00300daa  bl         #0x300d02
00300dae  mov        r1, r5
00300db0  mov        r0, r4
00300db2  bl         #0x300c48
00300db6  mov        r1, r5
00300db8  mov        r0, r4
00300dba  bl         #0x300c62
00300dbe  pop        {r4, r5, pc}
00300dc0  push       {r4, r5, r6, r7, lr}
00300dc2  mov        r6, r0
00300dc4  mov        r5, r1
00300dc6  mov        r0, r6
00300dc8  bl         #0x300cd6
00300dcc  mov        r0, r5
00300dce  bl         #0x300c38
00300dd2  mov        r1, r5
00300dd4  mov        r0, r6
00300dd6  bl         #0x300c48
00300dda  mov        r0, r6
00300ddc  bl         #0x300d54
00300de0  mov        r7, r0
00300de2  cbz        r7, #0x300de8
00300de4  movs       r4, #0
00300de6  b          #0x300dea
00300de8  movs       r4, #1
00300dea  mov        r1, r5
00300dec  mov        r0, r6
00300dee  bl         #0x300d1c
00300df2  mov        r1, r5
00300df4  mov        r0, r6
00300df6  bl         #0x300d02
00300dfa  mov        r0, r6
00300dfc  bl         #0x300c2a
00300e00  mov        r0, r5
00300e02  bl         #0x300c38
00300e06  mov        r0, r4
00300e08  pop        {r4, r5, r6, r7, pc}
00300e0a  push       {r4, r5, r6, r7, lr}
00300e0c  mov        r7, r0
00300e0e  mov        r5, r1
00300e10  mov        r6, r2
00300e12  movs       r4, #0
00300e14  b          #0x300e46
00300e16  lsl.w      r0, r7, r4
00300e1a  and        r0, r0, #0x80
00300e1e  cbz        r0, #0x300e2a
00300e20  mov        r1, r6
00300e22  mov        r0, r5
00300e24  bl         #0x300c62
00300e28  b          #0x300e32
00300e2a  mov        r1, r6
00300e2c  mov        r0, r5
00300e2e  bl         #0x300d02
00300e32  mov        r1, r6
00300e34  mov        r0, r5
00300e36  bl         #0x300c48
00300e3a  mov        r1, r6
00300e3c  mov        r0, r5
00300e3e  bl         #0x300d1c
00300e42  adds       r0, r4, #1
00300e44  uxtb       r4, r0
00300e46  cmp        r4, #8
00300e48  blt        #0x300e16
00300e4a  pop        {r4, r5, r6, r7, pc}
00300e4c  push.w     {r4, r5, r6, r7, r8, lr}
00300e50  mov        r5, r0
00300e52  mov        r4, r1
00300e54  mov        r6, r2
00300e56  mov        r7, r3
00300e58  mov        r1, r7
00300e5a  mov        r0, r6
00300e5c  bl         #0x300c7c
00300e60  mov        r1, r7
00300e62  mov        r0, r6
00300e64  bl         #0x300d78
00300e68  nop        
00300e6a  ldrb       r0, [r5]
00300e6c  mov        r2, r7
00300e6e  mov        r1, r6
00300e70  bl         #0x300e0a
00300e74  adds       r5, r5, #1
00300e76  mov        r1, r7
00300e78  mov        r0, r6
00300e7a  bl         #0x300dc0
00300e7e  cbnz       r0, #0x300e82
00300e80  b          #0x300e8a
00300e82  subs       r0, r4, #1
00300e84  uxtb       r4, r0
00300e86  cmp        r4, #0
00300e88  bne        #0x300e6a
00300e8a  nop        
00300e8c  cbnz       r4, #0x300e94
00300e8e  mov.w      r8, #1
00300e92  b          #0x300e98
00300e94  mov.w      r8, #0
00300e98  mov        r1, r7
00300e9a  mov        r0, r6
00300e9c  bl         #0x300da0
00300ea0  mov        r0, r8
00300ea2  pop.w      {r4, r5, r6, r7, r8, pc}
00300ea6  push       {r4, r5, r6, lr}
00300ea8  mov        r6, r0
00300eaa  mov        r4, r1
00300eac  mov        r5, r2
00300eae  cbz        r6, #0x300eba
00300eb0  mov        r1, r5
00300eb2  mov        r0, r4
00300eb4  bl         #0x300c62
00300eb8  b          #0x300ec2
00300eba  mov        r1, r5
00300ebc  mov        r0, r4
00300ebe  bl         #0x300d02
00300ec2  mov        r1, r5
00300ec4  mov        r0, r4
00300ec6  bl         #0x300c48
00300eca  mov        r1, r5
00300ecc  mov        r0, r4
00300ece  bl         #0x300d1c
00300ed2  pop        {r4, r5, r6, pc}
00300ed4  push.w     {r4, r5, r6, r7, r8, lr}
00300ed8  mov        r8, r0
00300eda  mov        r6, r1
00300edc  movs       r7, #8
00300ede  movs       r4, #0
00300ee0  mov        r0, r8
00300ee2  bl         #0x300cd6
00300ee6  mov        r0, r6
00300ee8  bl         #0x300c38
00300eec  nop        
00300eee  mov        r1, r6
00300ef0  mov        r0, r8
00300ef2  bl         #0x300c48
00300ef6  lsls       r0, r4, #0x19
00300ef8  lsrs       r4, r0, #0x18
00300efa  mov        r0, r8
00300efc  bl         #0x300d54
00300f00  mov        r5, r0
00300f02  cbz        r5, #0x300f08
00300f04  orr        r4, r4, #1
00300f08  mov        r1, r6
00300f0a  mov        r0, r8
00300f0c  bl         #0x300d1c
00300f10  subs       r0, r7, #1
00300f12  uxtb       r7, r0
00300f14  cmp        r7, #0
00300f16  bne        #0x300eee
00300f18  mov        r0, r8
00300f1a  bl         #0x300c2a
00300f1e  mov        r0, r6
00300f20  bl         #0x300c38
00300f24  mov        r0, r4
00300f26  pop.w      {r4, r5, r6, r7, r8, pc}
00300f2a  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00300f2e  mov        r7, r0
00300f30  mov        r8, r1
00300f32  mov        r4, r2
00300f34  mov        r5, r3
00300f36  ldr.w      sb, [sp, #0x20]
00300f3a  mov.w      sl, #0
00300f3e  mov        r6, r7
00300f40  mov        r1, sb
00300f42  mov        r0, r5
00300f44  bl         #0x300c7c
00300f48  mov        r1, sb
00300f4a  mov        r0, r5
00300f4c  bl         #0x300d78
00300f50  mov        r2, sb
00300f52  mov        r1, r5
00300f54  mov        r0, r8
00300f56  bl         #0x300e0a
00300f5a  mov        r1, sb
00300f5c  mov        r0, r5
00300f5e  bl         #0x300dc0
00300f62  cbnz       r0, #0x300f68
00300f64  nop        
00300f66  b          #0x300fa8
00300f68  b          #0x300f9e
00300f6a  cmp        r4, #1
00300f6c  bne        #0x300f84
00300f6e  mov        r1, sb
00300f70  mov        r0, r5
00300f72  bl         #0x300ed4
00300f76  strb       r0, [r6]
00300f78  mov        r2, sb
00300f7a  mov        r1, r5
00300f7c  movs       r0, #1
00300f7e  bl         #0x300ea6
00300f82  b          #0x300f98
00300f84  mov        r1, sb
00300f86  mov        r0, r5
00300f88  bl         #0x300ed4
00300f8c  strb       r0, [r6]
00300f8e  mov        r2, sb
00300f90  mov        r1, r5
00300f92  movs       r0, #0
00300f94  bl         #0x300ea6
00300f98  adds       r6, r6, #1
00300f9a  subs       r0, r4, #1
00300f9c  uxtb       r4, r0
00300f9e  cmp        r4, #0
00300fa0  bne        #0x300f6a
00300fa2  mov.w      sl, #1
00300fa6  nop        
00300fa8  mov        r1, sb
00300faa  mov        r0, r5
00300fac  bl         #0x300da0
00300fb0  mov        r0, sl
00300fb2  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00300fb6  push       {r4, r5, r6, lr}
00300fb8  mov        r4, r0
00300fba  mov        r5, r1
00300fbc  mov        r6, r2
00300fbe  mov        r1, r5
00300fc0  mov        r0, r4
00300fc2  bl         #0x300c7c
00300fc6  movs       r0, #0
00300fc8  pop        {r4, r5, r6, pc}
00300fca  push       {r4, r5, r6, lr}
00300fcc  mov        r4, r0
00300fce  mov        r5, r1
00300fd0  mov        r6, r2
00300fd2  mov        r0, r4
00300fd4  bl         #0x300ce4
00300fd8  movs       r0, #0
00300fda  pop        {r4, r5, r6, pc}
00300fdc  push       {r4, r5, r6, lr}
00300fde  mov        r4, r0
00300fe0  mov        r5, r1
00300fe2  mov        r6, r2
00300fe4  mov        r1, r5
00300fe6  mov        r0, r4
00300fe8  bl         #0x300d78
00300fec  movs       r0, #0
00300fee  pop        {r4, r5, r6, pc}
00300ff0  push       {r4, r5, r6, lr}
00300ff2  mov        r4, r0
00300ff4  mov        r5, r1
00300ff6  mov        r6, r2
00300ff8  mov        r1, r5
00300ffa  mov        r0, r4
00300ffc  bl         #0x300da0
00301000  movs       r0, #0
00301002  pop        {r4, r5, r6, pc}
00301004  push       {r4, r5, r6, lr}
00301006  mov        r4, r0
00301008  mov        r5, r1
0030100a  mov        r6, r2
0030100c  mov        r2, r6
0030100e  mov        r1, r5
00301010  mov        r0, r4
00301012  bl         #0x300ea6
00301016  movs       r0, #0
00301018  pop        {r4, r5, r6, pc}
0030101a  push.w     {r4, r5, r6, r7, r8, lr}
0030101e  mov        r4, r0
00301020  mov        r5, r1
00301022  mov        r7, r2
00301024  movs       r6, #0
00301026  mov        r1, r5
00301028  mov        r0, r4
0030102a  bl         #0x300dc0
0030102e  mov        r6, r0
00301030  mov        r0, r6
00301032  pop.w      {r4, r5, r6, r7, r8, pc}
00301036  push       {r4, r5, r6, lr}
00301038  mov        r4, r0
0030103a  mov        r5, r1
0030103c  mov        r6, r2
0030103e  mov        r2, r6
00301040  mov        r1, r5
00301042  mov        r0, r4
00301044  bl         #0x300e0a
00301048  movs       r0, #0
0030104a  pop        {r4, r5, r6, pc}
0030104c  push.w     {r4, r5, r6, r7, r8, lr}
00301050  mov        r4, r0
00301052  mov        r5, r1
00301054  mov        r7, r2
00301056  movs       r6, #0
00301058  mov        r1, r5
0030105a  mov        r0, r4
0030105c  bl         #0x300ed4
00301060  mov        r6, r0
00301062  mov        r0, r6
00301064  pop.w      {r4, r5, r6, r7, r8, pc}
00301068  push.w     {r4, r5, r6, r7, r8, lr}
0030106c  mov        r4, r0
0030106e  mov        r5, r1
00301070  mov        r6, r2
00301072  movs       r7, #0
00301074  ldrb       r1, [r4, #4]
00301076  mov        r3, r6
00301078  mov        r2, r5
0030107a  ldr        r0, [r4]
0030107c  bl         #0x300e4c
00301080  mov        r7, r0
00301082  mov        r0, r7
00301084  pop.w      {r4, r5, r6, r7, r8, pc}
00301088  push       {r3, r4, r5, r6, r7, lr}
0030108a  mov        r4, r0
0030108c  mov        r5, r1
0030108e  mov        r6, r2
00301090  movs       r7, #0
00301092  str        r6, [sp]
00301094  ldrb       r2, [r4, #4]
00301096  ldrb       r1, [r4, #5]
00301098  mov        r3, r5
0030109a  ldr        r0, [r4]
0030109c  bl         #0x300f2a
003010a0  mov        r7, r0
003010a2  mov        r0, r7
003010a4  pop        {r3, r4, r5, r6, r7, pc}
003010a6  movs       r0, r0
003010a8  svc        #0xf
003010aa  svc        #0xb
003010ac  svc        #0x41
003010ae  svc        #0x11
003010b0  svc        #6
003010b2  svc        #2
003010b4  svc        #0x41
003010b6  svc        #0x40
003010b8  svc        #0x40
003010ba  svc        #0x42
003010bc  svc        #0x40
003010be  svc        #0x10
003010c0  svc        #7
003010c2  svc        #9
003010c4  svc        #0xa
003010c6  svc        #8
003010c8  svc        #1
003010ca  svc        #0x41
003010cc  svc        #0x43
003010ce  svc        #0x45
003010d0  svc        #0
003010d2  movs       r0, r0
