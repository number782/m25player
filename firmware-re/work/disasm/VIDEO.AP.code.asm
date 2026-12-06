; VIDEO.AP  code seg file=0x2800..0x30ac runtime=0x110000..0x1108ac mode=arm32 insns=970 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x110462
00110010  sxtb       r4, r0
00110012  adds       r0, r4, #1
00110014  cbnz       r0, #0x11001c
00110016  mov.w      r0, #-1
0011001a  pop        {r1, r2, r3, r4, r5, pc}
0011001c  ldr        r0, [pc, #0x48]
0011001e  str        r0, [sp]
00110020  str        r5, [sp, #4]
00110022  ldr        r0, [pc, #0x48]
00110024  ldr        r0, [r0]
00110026  str        r0, [sp, #8]
00110028  movs       r3, #0x33
0011002a  movs       r2, #0
0011002c  mov        r1, r2
0011002e  mov        r0, r2
00110030  bl         #0x11044c
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x110462
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x110462
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x11044c
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  lsls       r0, r2, #2
0011006e  movs       r0, r4
00110070  lsls       r4, r2, #2
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x110820
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x110462
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push.w     {r4, r5, r6, r7, r8, sb, lr}
00110098  sub        sp, #0x24
0011009a  movs       r6, #0
0011009c  movs       r0, #0
0011009e  str        r0, [sp, #8]
001100a0  mov.w      r8, #1
001100a4  movs       r7, #0
001100a6  movs       r4, #0
001100a8  b          #0x11024e
001100aa  ldr        r0, [pc, #0x1c4]
001100ac  ldrb       r0, [r0]
001100ae  and        r0, r0, #2
001100b2  cbz        r0, #0x1100ca
001100b4  bl         #0x11082a
001100b8  cmp        r0, #1
001100ba  bne        #0x1100c0
001100bc  mov        r8, r0
001100be  b          #0x1100ca
001100c0  movw       r4, #0x8705
001100c4  movs       r0, #0
001100c6  str        r0, [sp, #8]
001100c8  b          #0x110250
001100ca  cmp.w      r8, #1
001100ce  bne        #0x110182
001100d0  mov.w      r8, #0
001100d4  movs       r3, #0x12
001100d6  movs       r2, #0
001100d8  mov        r1, r2
001100da  mov        r0, r2
001100dc  bl         #0x110454
001100e0  movs       r0, #0
001100e2  ldr        r1, [pc, #0x190]
001100e4  strb       r0, [r1]
001100e6  ldr        r0, [pc, #0x190]
001100e8  ldrh.w     r0, [r0, #0x68]
001100ec  ldr        r1, [pc, #0x18c]
001100ee  strh       r0, [r1]
001100f0  add        r0, sp, #8
001100f2  bl         #0x110834
001100f6  mov        r5, r0
001100f8  cbnz       r5, #0x110122
001100fa  movs       r0, #2
001100fc  movs       r3, #0
001100fe  movs       r2, #0x1a
00110100  ldr        r1, [pc, #0x17c]
00110102  str        r0, [sp]
00110104  ldr        r0, [pc, #0x17c]
00110106  ldr        r0, [r0]
00110108  bl         #0x110452
0011010c  movs       r1, #0x34
0011010e  ldr        r0, [pc, #0x170]
00110110  bl         #0x11083e
00110114  movs       r0, #0
00110116  ldr        r1, [pc, #0x170]
00110118  strh       r0, [r1]
0011011a  movs       r0, #2
0011011c  ldr        r1, [pc, #0x16c]
0011011e  strb       r0, [r1]
00110120  b          #0x110182
00110122  bl         #0x110414
00110126  mov        r4, r0
00110128  movw       r0, #0x861e
0011012c  cmp        r4, r0
0011012e  bne        #0x110132
00110130  b          #0x110250
00110132  cmp        r5, #3
00110134  bne        #0x11017c
00110136  movw       r2, #0x8019
0011013a  movs       r1, #2
0011013c  movw       r0, #0x8001
00110140  bl         #0x110848
00110144  ldr        r0, [pc, #0x140]
00110146  ldrh       r0, [r0]
00110148  ldr        r1, [pc, #0x130]
0011014a  ldrh       r1, [r1]
0011014c  cmp        r0, r1
0011014e  blt        #0x110156
00110150  movw       r4, #0x8705
00110154  b          #0x110250
00110156  ldr        r0, [pc, #0x120]
00110158  ldrb       r0, [r0, #3]
0011015a  cmp        r0, #1
0011015c  bne        #0x110164
0011015e  movw       r4, #0x8705
00110162  b          #0x110250
00110164  ldr        r0, [pc, #0x120]
00110166  ldrh       r0, [r0]
00110168  adds       r0, r0, #1
0011016a  ldr        r1, [pc, #0x11c]
0011016c  strh       r0, [r1]
0011016e  ldr        r0, [pc, #0x100]
00110170  ldrb       r0, [r0]
00110172  orr        r0, r0, #2
00110176  ldr        r1, [pc, #0xf8]
00110178  strb       r0, [r1]
0011017a  b          #0x11024e
0011017c  movw       r4, #0x8705
00110180  b          #0x110250
00110182  bl         #0x110350
00110186  add        r0, sp, #0x1c
00110188  bl         #0x1104b8
0011018c  mov        r6, r0
0011018e  cmp        r6, #1
00110190  bne        #0x11019c
00110192  add        r0, sp, #0x1c
00110194  bl         #0x110852
00110198  mov        r4, r0
0011019a  b          #0x1101be
0011019c  add        r0, sp, #0xc
0011019e  bl         #0x110478
001101a2  mov        r6, r0
001101a4  cmp        r6, #1
001101a6  bne        #0x1101be
001101a8  add        r0, sp, #0xc
001101aa  bl         #0x11085c
001101ae  mov        r4, r0
001101b0  movs       r3, #2
001101b2  movs       r2, #0
001101b4  mov        r1, r2
001101b6  ldr        r0, [pc, #0xd8]
001101b8  ldrb       r0, [r0]
001101ba  bl         #0x110464
001101be  cbz        r4, #0x1101c8
001101c0  movw       r0, #0x8014
001101c4  cmp        r4, r0
001101c6  bne        #0x1101d2
001101c8  bl         #0x110570
001101cc  mov        r4, r0
001101ce  cbz        r4, #0x1101d4
001101d0  b          #0x110250
001101d2  b          #0x110250
001101d4  bl         #0x110298
001101d8  ldr        r0, [pc, #0xb0]
001101da  ldrb       r0, [r0]
001101dc  cbz        r0, #0x110206
001101de  ldr        r0, [pc, #0xac]
001101e0  ldrb       r0, [r0]
001101e2  cmp        r0, #1
001101e4  bne        #0x1101ee
001101e6  movs       r0, #0
001101e8  bl         #0x110866
001101ec  b          #0x110200
001101ee  ldr        r0, [pc, #0xa4]
001101f0  ldr        r0, [r0]
001101f2  orr        r0, r0, #0x3f
001101f6  ldr        r1, [pc, #0x9c]
001101f8  str        r0, [r1]
001101fa  movs       r0, #1
001101fc  bl         #0x110866
00110200  movs       r0, #0
00110202  ldr        r1, [pc, #0x88]
00110204  strb       r0, [r1]
00110206  movs       r3, #0x31
00110208  movs       r2, #0
0011020a  mov        r1, r2
0011020c  movs       r0, #1
0011020e  bl         #0x11044c
00110212  adds       r7, r7, #1
00110214  cmp        r7, #0x14
00110216  ble        #0x11024c
00110218  movs       r3, #5
0011021a  movs       r2, #0
0011021c  mov        r1, r2
0011021e  movs       r0, #1
00110220  bl         #0x110466
00110224  and        sb, r0, #0xff
00110228  cmp.w      sb, #0
0011022c  beq        #0x11023c
0011022e  movs       r3, #5
00110230  movs       r2, #0
00110232  mov        r1, r2
00110234  movs       r0, #8
00110236  bl         #0x110466
0011023a  b          #0x110248
0011023c  movs       r3, #5
0011023e  movs       r2, #0
00110240  mov        r1, r2
00110242  movs       r0, #7
00110244  bl         #0x110466
00110248  movs       r7, #0
0011024a  nop        
0011024c  nop        
0011024e  b          #0x1100aa
00110250  ldrb.w     r0, [sp, #8]
00110254  cmp        r0, #1
00110256  bne        #0x11025c
00110258  bl         #0x110870
0011025c  movs       r3, #9
0011025e  movs       r2, #0
00110260  mov        r1, r2
00110262  mov        r0, r2
00110264  bl         #0x110464
00110268  mov        r0, r4
0011026a  add        sp, #0x24
0011026c  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00110270  lsls       r2, r0, #2
00110272  movs       r0, r4
00110274  lsls       r4, r3, #1
00110276  movs       r0, r4
00110278  lsls       r4, r2, #6
0011027a  movs       r0, r4
0011027c  lsls       r2, r1, #2
0011027e  movs       r0, r4
00110280  lsls       r4, r7, #0xa
00110282  movs       r0, r4
00110284  lsls       r4, r0, #1
00110286  movs       r0, r4
00110288  lsls       r4, r1, #2
0011028a  movs       r0, r4
0011028c  lsls       r0, r4, #1
0011028e  movs       r0, r4
00110290  lsls       r3, r0, #2
00110292  movs       r0, r4
00110294  lsls       r0, r2, #1
00110296  movs       r0, r4
00110298  push       {r4, lr}
0011029a  ldr        r0, [pc, #0x9c]
0011029c  ldrb       r0, [r0]
0011029e  ldr        r1, [pc, #0x9c]
001102a0  ldrb       r1, [r1]
001102a2  cmp        r0, r1
001102a4  beq        #0x110334
001102a6  ldr        r0, [pc, #0x90]
001102a8  ldrb       r0, [r0]
001102aa  cmp        r0, #1
001102ac  bne        #0x1102e2
001102ae  ldr        r2, [pc, #0x90]
001102b0  movs       r1, #4
001102b2  ldr        r0, [pc, #0x90]
001102b4  ldr        r0, [r0]
001102b6  bl         #0x11045a
001102ba  ldr        r0, [pc, #0x8c]
001102bc  ldrb       r0, [r0]
001102be  orr        r0, r0, #2
001102c2  ldr        r1, [pc, #0x84]
001102c4  strb       r0, [r1]
001102c6  mov        r0, r1
001102c8  ldrb       r0, [r0]
001102ca  orr        r0, r0, #4
001102ce  strb       r0, [r1]
001102d0  mov        r0, r1
001102d2  ldrb       r0, [r0]
001102d4  orr        r0, r0, #1
001102d8  strb       r0, [r1]
001102da  movs       r0, #2
001102dc  ldr        r1, [pc, #0x6c]
001102de  strb       r0, [r1]
001102e0  b          #0x11032c
001102e2  ldr        r0, [pc, #0x54]
001102e4  ldrb       r0, [r0]
001102e6  cbnz       r0, #0x110320
001102e8  ldr        r2, [pc, #0x54]
001102ea  movs       r1, #5
001102ec  ldr        r0, [pc, #0x54]
001102ee  ldr        r0, [r0]
001102f0  bl         #0x11045a
001102f4  ldr        r0, [pc, #0x44]
001102f6  ldrb       r0, [r0]
001102f8  cmp        r0, #1
001102fa  bne        #0x110308
001102fc  ldr        r0, [pc, #0x48]
001102fe  ldrb       r0, [r0]
00110300  orr        r0, r0, #1
00110304  ldr        r1, [pc, #0x40]
00110306  strb       r0, [r1]
00110308  ldr        r0, [pc, #0x3c]
0011030a  ldrb       r0, [r0]
0011030c  orr        r0, r0, #0x10
00110310  ldr        r1, [pc, #0x34]
00110312  strb       r0, [r1]
00110314  mov        r0, r1
00110316  ldrb       r0, [r0]
00110318  orr        r0, r0, #0x20
0011031c  strb       r0, [r1]
0011031e  b          #0x11032c
00110320  ldr        r2, [pc, #0x1c]
00110322  movs       r1, #6
00110324  ldr        r0, [pc, #0x1c]
00110326  ldr        r0, [r0]
00110328  bl         #0x11045a
0011032c  ldr        r0, [pc, #8]
0011032e  ldrb       r0, [r0]
00110330  ldr        r1, [pc, #8]
00110332  strb       r0, [r1]
00110334  pop        {r4, pc}
00110336  movs       r0, r0
00110338  lsls       r6, r3, #1
0011033a  movs       r0, r4
0011033c  lsls       r7, r3, #1
0011033e  movs       r0, r4
00110340  lsls       r4, r0, #0xa
00110342  movs       r0, r4
00110344  lsls       r0, r3, #1
00110346  movs       r0, r4
00110348  lsls       r7, r1, #1
0011034a  movs       r0, r4
0011034c  lsls       r0, r4, #1
0011034e  movs       r0, r4
00110350  push       {r3, r4, r5, lr}
00110352  ldr        r0, [pc, #0x7c]
00110354  ldrsb.w    r0, [r0]
00110358  strb.w     r0, [sp]
0011035c  ldr        r0, [pc, #0x74]
0011035e  ldrsb.w    r0, [r0]
00110362  strb.w     r0, [sp, #1]
00110366  ldr        r0, [pc, #0x70]
00110368  ldrsb.w    r0, [r0]
0011036c  strb.w     r0, [sp, #2]
00110370  movs       r4, #0
00110372  b          #0x11039a
00110374  movs       r0, #1
00110376  lsls       r0, r4
00110378  ldr        r1, [pc, #0x60]
0011037a  ldrb       r1, [r1]
0011037c  ands       r0, r1
0011037e  cbz        r0, #0x110396
00110380  ldrsb.w    r0, [sp, r4]
00110384  bl         #0x11087a
00110388  movs       r0, #1
0011038a  lsls       r0, r4
0011038c  ldr        r1, [pc, #0x4c]
0011038e  ldrb       r1, [r1]
00110390  bics       r1, r0
00110392  ldr        r0, [pc, #0x48]
00110394  strb       r1, [r0]
00110396  adds       r0, r4, #1
00110398  uxtb       r4, r0
0011039a  cmp        r4, #3
0011039c  blt        #0x110374
0011039e  movs       r4, #3
001103a0  b          #0x1103ca
001103a2  movs       r0, #1
001103a4  lsls       r0, r4
001103a6  ldr        r1, [pc, #0x34]
001103a8  ldrb       r1, [r1]
001103aa  ands       r0, r1
001103ac  cbz        r0, #0x1103c6
001103ae  subs       r1, r4, #3
001103b0  ldrsb.w    r0, [sp, r1]
001103b4  bl         #0x110884
001103b8  movs       r0, #1
001103ba  lsls       r0, r4
001103bc  ldr        r1, [pc, #0x1c]
001103be  ldrb       r1, [r1]
001103c0  bics       r1, r0
001103c2  ldr        r0, [pc, #0x18]
001103c4  strb       r1, [r0]
001103c6  adds       r0, r4, #1
001103c8  uxtb       r4, r0
001103ca  cmp        r4, #6
001103cc  blt        #0x1103a2
001103ce  pop        {r3, r4, r5, pc}
001103d0  lsls       r6, r1, #1
001103d2  movs       r0, r4
001103d4  lsls       r5, r1, #1
001103d6  movs       r0, r4
001103d8  lsls       r4, r1, #1
001103da  movs       r0, r4
001103dc  lsls       r7, r1, #1
001103de  movs       r0, r4
001103e0  ldr        r0, [pc, #0x20]
001103e2  ldrb       r0, [r0]
001103e4  cmp        r0, #1
001103e6  bne        #0x110402
001103e8  ldr        r0, [pc, #0x1c]
001103ea  ldrb       r0, [r0]
001103ec  cmp        r0, #1
001103ee  bne        #0x110402
001103f0  ldr        r0, [pc, #0x18]
001103f2  ldr        r0, [r0]
001103f4  orr        r0, r0, #4
001103f8  ldr        r1, [pc, #0x10]
001103fa  str        r0, [r1]
001103fc  movs       r0, #1
001103fe  ldr        r1, [pc, #0x10]
00110400  strb       r0, [r1]
00110402  bx         lr
00110404  lsls       r6, r3, #1
00110406  movs       r0, r4
00110408  lsls       r6, r0, #2
0011040a  movs       r0, r4
0011040c  lsls       r0, r2, #1
0011040e  movs       r0, r4
00110410  lsls       r0, r4, #1
00110412  movs       r0, r4
00110414  push       {r4, lr}
00110416  movs       r4, #0
00110418  ldr        r0, [pc, #0x2c]
0011041a  ldrb       r0, [r0, #0xc]
0011041c  cmp        r0, #0x10
0011041e  bne        #0x110442
00110420  movs       r3, #7
00110422  movs       r2, #0
00110424  mov        r1, r2
00110426  movs       r0, #1
00110428  bl         #0x11044c
0011042c  adds       r0, r0, #1
0011042e  cbnz       r0, #0x110442
00110430  movw       r2, #0x800c
00110434  movs       r1, #2
00110436  movw       r0, #0x8001
0011043a  bl         #0x110848
0011043e  movw       r4, #0x861e
00110442  mov        r0, r4
00110444  pop        {r4, pc}
00110446  movs       r0, r0
00110448  lsls       r4, r2, #6
0011044a  movs       r0, r4
0011044c  svc        #0xf
0011044e  svc        #0xb
00110450  svc        #0x41
00110452  svc        #0x11
00110454  svc        #6
00110456  svc        #2
00110458  svc        #0x41
0011045a  svc        #0x40
0011045c  svc        #0x40
0011045e  svc        #0x42
00110460  svc        #0x40
00110462  svc        #0x10
00110464  svc        #7
00110466  svc        #9
00110468  svc        #0xa
0011046a  svc        #8
0011046c  svc        #1
0011046e  svc        #0x41
00110470  svc        #0x43
00110472  svc        #0x45
00110474  svc        #0
00110476  movs       r0, r0
00110478  push       {r3, r4, r5, lr}
0011047a  mov        r4, r0
0011047c  bl         #0x110768
00110480  ldr        r0, [pc, #0x30]
00110482  ldr        r0, [r0]
00110484  ldrb       r0, [r0, #2]
00110486  cmp        r0, #1
00110488  bne        #0x110492
0011048a  mov        r0, sp
0011048c  bl         #0x110740
00110490  nop        
00110492  ldr        r1, [pc, #0x20]
00110494  ldr        r1, [r1]
00110496  ldrb       r0, [r1, #3]
00110498  movs       r3, #0x19
0011049a  movs       r2, #0
0011049c  mov        r1, r4
0011049e  bl         #0x11044c
001104a2  cbnz       r0, #0x1104ae
001104a4  mov        r0, r4
001104a6  bl         #0x11088e
001104aa  movs       r0, #1
001104ac  pop        {r3, r4, r5, pc}
001104ae  movs       r0, #0
001104b0  b          #0x1104ac
001104b2  movs       r0, r0
001104b4  lsls       r4, r2, #4
001104b6  movs       r0, r4
001104b8  push       {r3, r4, r5, lr}
001104ba  mov        r4, r0
001104bc  movs       r3, #0x19
001104be  movs       r2, #0
001104c0  mov        r1, sp
001104c2  movs       r0, #4
001104c4  bl         #0x11044c
001104c8  cbnz       r0, #0x1104e2
001104ca  ldr        r0, [sp]
001104cc  strb       r0, [r4]
001104ce  ldr        r0, [sp]
001104d0  lsrs       r0, r0, #8
001104d2  strb       r0, [r4, #2]
001104d4  ldr        r0, [sp]
001104d6  lsrs       r1, r0, #0x10
001104d8  strh       r1, [r4, #4]
001104da  mov        r0, r4
001104dc  bl         #0x110898
001104e0  pop        {r3, r4, r5, pc}
001104e2  movs       r0, #0
001104e4  b          #0x1104e0
001104e6  movs       r0, r0
001104e8  ldr        r0, [pc, #0x6c]
001104ea  ldr        r0, [r0]
001104ec  orr        r0, r0, #0x32
001104f0  ldr        r1, [pc, #0x64]
001104f2  str        r0, [r1]
001104f4  movs       r0, #1
001104f6  ldr        r1, [pc, #0x64]
001104f8  strb       r0, [r1]
001104fa  ldr        r0, [pc, #0x64]
001104fc  ldrb       r0, [r0]
001104fe  cmp        r0, #3
00110500  beq        #0x11050a
00110502  ldr        r0, [pc, #0x5c]
00110504  ldrb       r0, [r0]
00110506  cmp        r0, #2
00110508  bne        #0x11054a
0011050a  ldr        r0, [pc, #0x58]
0011050c  ldrb       r0, [r0]
0011050e  adds       r0, r0, #1
00110510  ldr        r1, [pc, #0x50]
00110512  strb       r0, [r1]
00110514  mov        r0, r1
00110516  ldrb       r0, [r0]
00110518  cmp        r0, #5
0011051a  bne        #0x110530
0011051c  movs       r0, #2
0011051e  ldr        r1, [pc, #0x48]
00110520  strb       r0, [r1]
00110522  ldr        r0, [pc, #0x34]
00110524  ldr        r0, [r0]
00110526  orr        r0, r0, #0x200
0011052a  ldr        r1, [pc, #0x2c]
0011052c  str        r0, [r1]
0011052e  b          #0x11054a
00110530  ldr        r0, [pc, #0x30]
00110532  ldrb       r0, [r0]
00110534  cmp        r0, #9
00110536  bne        #0x11054a
00110538  movs       r0, #3
0011053a  ldr        r1, [pc, #0x2c]
0011053c  strb       r0, [r1]
0011053e  ldr        r0, [pc, #0x18]
00110540  ldr        r0, [r0]
00110542  orr        r0, r0, #0x200
00110546  ldr        r1, [pc, #0x10]
00110548  str        r0, [r1]
0011054a  ldr        r0, [pc, #0x20]
0011054c  ldrb       r0, [r0]
0011054e  adds       r0, r0, #1
00110550  ldr        r1, [pc, #0x18]
00110552  strb       r0, [r1]
00110554  bx         lr
00110556  movs       r0, r0
00110558  lsls       r0, r2, #1
0011055a  movs       r0, r4
0011055c  lsls       r0, r4, #1
0011055e  movs       r0, r4
00110560  lsls       r4, r3, #1
00110562  movs       r0, r4
00110564  lsls       r5, r0, #2
00110566  movs       r0, r4
00110568  lsls       r4, r0, #2
0011056a  movs       r0, r4
0011056c  lsls       r7, r7, #4
0011056e  movs       r0, r4
00110570  push       {r4, r5, r6, lr}
00110572  movs       r5, #0
00110574  ldr        r0, [pc, #0xf0]
00110576  ldrb       r0, [r0]
00110578  lsls       r0, r0, #0x1a
0011057a  lsrs       r6, r0, #0x18
0011057c  ldr        r0, [pc, #0xec]
0011057e  ldrb       r0, [r0]
00110580  cmp        r0, #1
00110582  bne        #0x110588
00110584  movs       r0, #0
00110586  pop        {r4, r5, r6, pc}
00110588  ldr        r0, [pc, #0xe4]
0011058a  ldrb       r0, [r0]
0011058c  cbz        r0, #0x110598
0011058e  cmp        r0, #2
00110590  beq        #0x1105a8
00110592  cmp        r0, #3
00110594  bne        #0x1105c8
00110596  b          #0x1105b8
00110598  movs       r2, #0
0011059a  movs       r1, #8
0011059c  ldr        r0, [pc, #0xd4]
0011059e  ldr        r0, [r0]
001105a0  bl         #0x11045a
001105a4  mov        r4, r0
001105a6  b          #0x1105cc
001105a8  mov        r2, r6
001105aa  movs       r1, #0xb
001105ac  ldr        r0, [pc, #0xc4]
001105ae  ldr        r0, [r0]
001105b0  bl         #0x11045a
001105b4  mov        r4, r0
001105b6  b          #0x1105cc
001105b8  mov        r2, r6
001105ba  movs       r1, #0xc
001105bc  ldr        r0, [pc, #0xb4]
001105be  ldr        r0, [r0]
001105c0  bl         #0x11045a
001105c4  mov        r4, r0
001105c6  b          #0x1105cc
001105c8  movs       r4, #0
001105ca  nop        
001105cc  nop        
001105ce  cbz        r4, #0x11062a
001105d0  bl         #0x110414
001105d4  mov        r5, r0
001105d6  movw       r0, #0x861e
001105da  cmp        r5, r0
001105dc  bne        #0x1105e2
001105de  mov        r0, r5
001105e0  b          #0x110586
001105e2  cmp        r4, #1
001105e4  beq        #0x1105f0
001105e6  cmp        r4, #2
001105e8  beq        #0x1105f8
001105ea  cmp        r4, #3
001105ec  bne        #0x110626
001105ee  b          #0x110600
001105f0  movs       r0, #2
001105f2  ldr        r1, [pc, #0x84]
001105f4  strb       r0, [r1]
001105f6  b          #0x110628
001105f8  movs       r0, #1
001105fa  ldr        r1, [pc, #0x70]
001105fc  strb       r0, [r1]
001105fe  b          #0x110628
00110600  ldr        r0, [pc, #0x74]
00110602  ldrb       r0, [r0]
00110604  orr        r0, r0, #2
00110608  ldr        r1, [pc, #0x6c]
0011060a  strb       r0, [r1]
0011060c  movw       r2, #0x8019
00110610  movs       r1, #2
00110612  movw       r0, #0x8001
00110616  bl         #0x110848
0011061a  ldr        r0, [pc, #0x60]
0011061c  ldrh       r0, [r0]
0011061e  adds       r0, r0, #1
00110620  ldr        r1, [pc, #0x58]
00110622  strh       r0, [r1]
00110624  b          #0x110628
00110626  nop        
00110628  nop        
0011062a  ldr        r0, [pc, #0x44]
0011062c  ldrb       r0, [r0]
0011062e  cmp        r0, #2
00110630  beq        #0x11063a
00110632  ldr        r0, [pc, #0x3c]
00110634  ldrb       r0, [r0]
00110636  cmp        r0, #3
00110638  bne        #0x110662
0011063a  ldr        r0, [pc, #0x44]
0011063c  ldr.w      r0, [r0, #0xac]
00110640  mov.w      r1, #0x3e8
00110644  udiv       r0, r0, r1
00110648  ldr        r1, [pc, #0x38]
0011064a  ldr        r1, [r1]
0011064c  cmp        r0, r1
0011064e  beq        #0x110662
00110650  movs       r0, #1
00110652  ldr        r1, [pc, #0x34]
00110654  strb       r0, [r1]
00110656  ldr        r0, [pc, #0x34]
00110658  ldr        r0, [r0]
0011065a  orr        r0, r0, #0x30
0011065e  ldr        r1, [pc, #0x2c]
00110660  str        r0, [r1]
00110662  mov        r0, r5
00110664  b          #0x110586
00110666  movs       r0, r0
00110668  lsls       r4, r0, #2
0011066a  movs       r0, r4
0011066c  lsls       r7, r1, #2
0011066e  movs       r0, r4
00110670  lsls       r4, r3, #1
00110672  movs       r0, r4
00110674  lsls       r0, r3, #1
00110676  movs       r0, r4
00110678  lsls       r2, r0, #2
0011067a  movs       r0, r4
0011067c  lsls       r4, r1, #2
0011067e  movs       r0, r4
00110680  lsls       r4, r2, #6
00110682  movs       r0, r4
00110684  movs       r0, r7
00110686  movs       r0, r4
00110688  lsls       r0, r4, #1
0011068a  movs       r0, r4
0011068c  lsls       r0, r2, #1
0011068e  movs       r0, r4
00110690  push       {r4, lr}
00110692  ldr        r0, [pc, #0x80]
00110694  ldrb       r0, [r0]
00110696  orr        r0, r0, #8
0011069a  ldr        r1, [pc, #0x78]
0011069c  strb       r0, [r1]
0011069e  ldr        r0, [pc, #0x78]
001106a0  ldrb       r0, [r0]
001106a2  cmp        r0, #1
001106a4  bne        #0x1106d2
001106a6  ldr        r0, [pc, #0x74]
001106a8  ldrb       r0, [r0]
001106aa  cmp        r0, #0
001106ac  bne        #0x110710
001106ae  movs       r0, #1
001106b0  ldr        r1, [pc, #0x68]
001106b2  strb       r0, [r1]
001106b4  movs       r0, #2
001106b6  ldr        r1, [pc, #0x68]
001106b8  strb       r0, [r1]
001106ba  ldr        r0, [pc, #0x58]
001106bc  ldrb       r0, [r0]
001106be  orr        r0, r0, #2
001106c2  ldr        r1, [pc, #0x50]
001106c4  strb       r0, [r1]
001106c6  mov        r0, r1
001106c8  ldrb       r0, [r0]
001106ca  orr        r0, r0, #4
001106ce  strb       r0, [r1]
001106d0  b          #0x110710
001106d2  movs       r3, #0xb
001106d4  movs       r2, #0
001106d6  mov        r1, r2
001106d8  adr        r0, #0x48
001106da  bl         #0x110462
001106de  movs       r0, #2
001106e0  ldr        r1, [pc, #0x38]
001106e2  strb       r0, [r1]
001106e4  movs       r0, #0
001106e6  ldr        r1, [pc, #0x54]
001106e8  str        r0, [r1]
001106ea  mov        r0, r1
001106ec  ldr        r0, [r0]
001106ee  orr        r0, r0, #1
001106f2  str        r0, [r1]
001106f4  movs       r0, #1
001106f6  ldr        r1, [pc, #0x28]
001106f8  strb       r0, [r1]
001106fa  ldr        r0, [pc, #0x18]
001106fc  ldrb       r0, [r0]
001106fe  orr        r0, r0, #0x10
00110702  ldr        r1, [pc, #0x10]
00110704  strb       r0, [r1]
00110706  mov        r0, r1
00110708  ldrb       r0, [r0]
0011070a  orr        r0, r0, #0x20
0011070e  strb       r0, [r1]
00110710  pop        {r4, pc}
00110712  movs       r0, r0
00110714  lsls       r7, r1, #1
00110716  movs       r0, r4
00110718  lsls       r4, r3, #1
0011071a  movs       r0, r4
0011071c  lsls       r6, r3, #1
0011071e  movs       r0, r4
00110720  lsls       r0, r4, #1
00110722  movs       r0, r4
00110724  strb       r3, [r4, #0x15]
00110726  ldrsh      r2, [r6, r5]
00110728  ldr        r7, [r6, #0x14]
0011072a  str        r6, [r5, #0x44]
0011072c  strb       r7, [r5, #0x1d]
0011072e  subs       r5, #0x20
00110730  mov        r0, r4
00110732  ldr        r4, [pc, #0x154]
00110734  strh       r4, [r1, r5]
00110736  strh       r3, [r0, r1]
00110738  cmp        r5, r8
0011073a  lsls       r6, r1, #1
0011073c  lsls       r0, r2, #1
0011073e  movs       r0, r4
00110740  push       {r2, r3, r4, lr}
00110742  mov        r4, r0
00110744  movs       r0, #0
00110746  strh       r0, [r4]
00110748  movs       r3, #0x19
0011074a  movs       r2, #0
0011074c  mov        r1, r4
0011074e  movs       r0, #3
00110750  bl         #0x11044c
00110754  cbnz       r0, #0x110762
00110756  ldrh       r0, [r4]
00110758  str        r0, [sp]
0011075a  mov        r0, sp
0011075c  bl         #0x1108a2
00110760  pop        {r2, r3, r4, pc}
00110762  movs       r0, #0
00110764  b          #0x110760
00110766  movs       r0, r0
00110768  push       {r4, r5, r6, lr}
0011076a  movs       r6, #0
0011076c  b          #0x110804
0011076e  ldr        r0, [pc, #0xa0]
00110770  ldr        r0, [r0]
00110772  add.w      r4, r0, r6, lsl #4
00110776  ldrb       r0, [r4, #1]
00110778  cmp        r0, #1
0011077a  beq        #0x110784
0011077c  ldr        r0, [pc, #0x94]
0011077e  ldrb       r0, [r0, #8]
00110780  cmp        r0, #2
00110782  beq        #0x110800
00110784  ldrb       r0, [r4, #5]
00110786  ldr        r1, [pc, #0x90]
00110788  ldrb       r1, [r1]
0011078a  cmp        r0, r1
0011078c  beq        #0x110794
0011078e  ldrb       r0, [r4, #5]
00110790  cmp        r0, #0xff
00110792  bne        #0x110800
00110794  movs       r3, #0x1c
00110796  movs       r2, #0
00110798  mov        r1, r2
0011079a  mov        r0, r2
0011079c  bl         #0x11044c
001107a0  mov        r5, r0
001107a2  ldr        r0, [r4, #8]
001107a4  cmp        r0, r5
001107a6  bhi        #0x1107e4
001107a8  ldrb       r0, [r4]
001107aa  cbnz       r0, #0x1107e4
001107ac  ldr        r0, [r4, #0xc]
001107ae  cbz        r0, #0x1107e4
001107b0  ldrh       r0, [r4, #2]
001107b2  ldr        r1, [r4, #8]
001107b4  subs       r1, r5, r1
001107b6  cmp        r0, r1
001107b8  bls        #0x1107c4
001107ba  ldrh       r1, [r4, #2]
001107bc  ldr        r0, [r4, #8]
001107be  add        r0, r1
001107c0  str        r0, [r4, #8]
001107c2  b          #0x1107d6
001107c4  movs       r3, #0x1c
001107c6  movs       r2, #0
001107c8  mov        r1, r2
001107ca  mov        r0, r2
001107cc  bl         #0x11044c
001107d0  ldrh       r1, [r4, #2]
001107d2  add        r0, r1
001107d4  str        r0, [r4, #8]
001107d6  ldrb       r0, [r4, #4]
001107d8  cmp        r0, #1
001107da  bne        #0x1107e0
001107dc  movs       r0, #2
001107de  strb       r0, [r4]
001107e0  ldr        r0, [r4, #0xc]
001107e2  blx        r0
001107e4  ldrh       r1, [r4, #2]
001107e6  ldr        r0, [r4, #8]
001107e8  subs       r0, r0, r1
001107ea  cmp        r0, r5
001107ec  blo        #0x110800
001107ee  movs       r3, #0x1c
001107f0  movs       r2, #0
001107f2  mov        r1, r2
001107f4  mov        r0, r2
001107f6  bl         #0x11044c
001107fa  ldrh       r1, [r4, #2]
001107fc  add        r0, r1
001107fe  str        r0, [r4, #8]
00110800  adds       r0, r6, #1
00110802  sxtb       r6, r0
00110804  ldr        r0, [pc, #0x14]
00110806  ldrb       r0, [r0]
00110808  cmp        r6, r0
0011080a  blt        #0x11076e
0011080c  pop        {r4, r5, r6, pc}
0011080e  movs       r0, r0
00110810  lsls       r0, r3, #4
00110812  movs       r0, r4
00110814  cmp        r7, #0xbc
00110816  movs       r0, r4
00110818  lsls       r5, r3, #4
0011081a  movs       r0, r4
0011081c  lsls       r4, r3, #4
0011081e  movs       r0, r4
00110820  movw       ip, #0x1001
00110824  movt       ip, #0x1802
00110828  bx         ip
0011082a  movw       ip, #0x1801
0011082e  movt       ip, #0x1882
00110832  bx         ip
00110834  movw       ip, #0x1901
00110838  movt       ip, #0x1882
0011083c  bx         ip
0011083e  movw       ip, #0x1299
00110842  movt       ip, #0x1806
00110846  bx         ip
00110848  movw       ip, #0x1b4d
0011084c  movt       ip, #0x18d6
00110850  bx         ip
00110852  movw       ip, #0x1001
00110856  movt       ip, #0x1804
0011085a  bx         ip
0011085c  movw       ip, #0x1855
00110860  movt       ip, #0x1882
00110864  bx         ip
00110866  movw       ip, #0x1181
0011086a  movt       ip, #0x1804
0011086e  bx         ip
00110870  movw       ip, #0x19d1
00110874  movt       ip, #0x1882
00110878  bx         ip
0011087a  movw       ip, #0x1b25
0011087e  movt       ip, #0x18a2
00110882  bx         ip
00110884  movw       ip, #0x1acd
00110888  movt       ip, #0x18a2
0011088c  bx         ip
0011088e  movw       ip, #0x1c25
00110892  movt       ip, #0x18b4
00110896  bx         ip
00110898  movw       ip, #0x1a01
0011089c  movt       ip, #0x18b4
001108a0  bx         ip
001108a2  movw       ip, #0x1a6d
001108a6  movt       ip, #0x18a4
001108aa  bx         ip
