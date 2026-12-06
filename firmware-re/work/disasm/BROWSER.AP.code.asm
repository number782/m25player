; BROWSER.AP  code seg file=0x2800..0x2dc4 runtime=0x110000..0x1105c4 mode=arm32 insns=622 skipped=1
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x1102da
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
00110030  bl         #0x1102c4
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x1102da
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x1102da
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x1102c4
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r4, r1
0011006e  movs       r0, r4
00110070  movs       r0, r2
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x11052c
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x1102da
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r0, r1, r2, r3, r4, r5, r6, lr}
00110096  movs       r0, #0
00110098  strb.w     r0, [sp, #6]
0011009c  str        r0, [sp, #0xc]
0011009e  strb.w     r0, [sp, #5]
001100a2  ldr        r0, [pc, #0x130]
001100a4  ldrb       r0, [r0]
001100a6  cmp        r0, #1
001100a8  bne        #0x1100b2
001100aa  movs       r0, #0
001100ac  strb.w     r0, [sp, #4]
001100b0  b          #0x110140
001100b2  ldr        r0, [pc, #0x120]
001100b4  ldrb       r0, [r0]
001100b6  cmp        r0, #9
001100b8  beq        #0x1100ca
001100ba  ldr        r0, [pc, #0x118]
001100bc  ldrb       r0, [r0]
001100be  cmp        r0, #0xa
001100c0  beq        #0x1100ca
001100c2  ldr        r0, [pc, #0x110]
001100c4  ldrb       r0, [r0]
001100c6  cmp        r0, #0x16
001100c8  bne        #0x110104
001100ca  nop        
001100cc  movs       r0, #1
001100ce  strb.w     r0, [sp, #6]
001100d2  movs       r0, #0
001100d4  strb.w     r0, [sp, #4]
001100d8  bl         #0x1101e0
001100dc  cbnz       r0, #0x1100e6
001100de  movw       r0, #0x8d04
001100e2  add        sp, #0x10
001100e4  pop        {r4, r5, r6, pc}
001100e6  movs       r0, #5
001100e8  strb.w     r0, [sp, #1]
001100ec  movs       r0, #1
001100ee  strb.w     r0, [sp]
001100f2  movs       r0, #4
001100f4  strh.w     r0, [sp, #2]
001100f8  str.w      sp, [sp, #0xc]
001100fc  movs       r0, #1
001100fe  strb.w     r0, [sp, #5]
00110102  b          #0x110140
00110104  movs       r0, #1
00110106  strb.w     r0, [sp, #4]
0011010a  ldr        r0, [pc, #0xcc]
0011010c  ldrb.w     r0, [r0, #0x9c]
00110110  cmp        r0, #9
00110112  beq        #0x11011e
00110114  ldr        r0, [pc, #0xc0]
00110116  ldrb.w     r0, [r0, #0x9c]
0011011a  cmp        r0, #0xa
0011011c  bne        #0x110140
0011011e  movs       r0, #1
00110120  strb.w     r0, [sp, #6]
00110124  movs       r0, #5
00110126  strb.w     r0, [sp, #1]
0011012a  movs       r0, #1
0011012c  strb.w     r0, [sp]
00110130  movs       r0, #4
00110132  strh.w     r0, [sp, #2]
00110136  str.w      sp, [sp, #0xc]
0011013a  movs       r0, #1
0011013c  strb.w     r0, [sp, #5]
00110140  ldr        r0, [pc, #0x98]
00110142  str        r0, [sp, #8]
00110144  ldr        r0, [pc, #0x8c]
00110146  ldrb       r0, [r0]
00110148  cmp        r0, #0x16
0011014a  bne        #0x110150
0011014c  movs       r0, #1
0011014e  b          #0x110152
00110150  movs       r0, #0
00110152  mov        r3, r0
00110154  add        r2, sp, #4
00110156  ldr        r1, [pc, #0x80]
00110158  mov.w      r0, #0x6000
0011015c  bl         #0x110536
00110160  mov        r4, r0
00110162  movw       r0, #0x8014
00110166  cmp        r4, r0
00110168  bne        #0x110186
0011016a  movs       r3, #7
0011016c  movs       r2, #0
0011016e  mov        r1, r2
00110170  movs       r0, #1
00110172  bl         #0x1102c4
00110176  adds       r0, r0, #1
00110178  cbnz       r0, #0x110180
0011017a  movw       r4, #0x8d04
0011017e  b          #0x1101d0
00110180  movw       r4, #0x8d02
00110184  b          #0x1101d0
00110186  movw       r0, #0x8102
0011018a  cmp        r4, r0
0011018c  bne        #0x1101ac
0011018e  ldr        r0, [pc, #0x48]
00110190  ldrb       r0, [r0, #4]
00110192  cmp        r0, #7
00110194  bne        #0x11019c
00110196  movw       r5, #0x8014
0011019a  b          #0x1101a0
0011019c  movw       r5, #0x800b
001101a0  mov        r2, r5
001101a2  movs       r1, #2
001101a4  lsls       r0, r1, #0xe
001101a6  bl         #0x110540
001101aa  b          #0x1101d0
001101ac  movw       r0, #0x8101
001101b0  cmp        r4, r0
001101b2  bne        #0x1101c6
001101b4  movw       r2, #0x8013
001101b8  movs       r1, #2
001101ba  lsls       r0, r1, #0xe
001101bc  bl         #0x110540
001101c0  movw       r4, #0x8d04
001101c4  b          #0x1101d0
001101c6  movw       r0, #0x8103
001101ca  cmp        r4, r0
001101cc  bne        #0x1101d0
001101ce  b          #0x1100cc
001101d0  mov        r0, r4
001101d2  b          #0x1100e2
001101d4  movs       r0, r1
001101d6  movs       r0, r4
001101d8  lsls       r4, r0, #4
001101da  movs       r0, r4
001101dc  asrs       r1, r7, #0x20
001101de  adds       r4, r0, r0
001101e0  push       {r1, r2, r3, r4, r5, lr}
001101e2  movs       r5, #1
001101e4  movs       r0, #0
001101e6  strb.w     r0, [sp, #4]
001101ea  movs       r1, #0
001101ec  movs       r0, #0x3a
001101ee  bl         #0x11054a
001101f2  ldr        r1, [pc, #0x6c]
001101f4  movs       r0, #0x2f
001101f6  bl         #0x11054a
001101fa  cmp        r0, #1
001101fc  bne        #0x110218
001101fe  mov        r2, sp
00110200  movs       r1, #0
00110202  mov        r0, r1
00110204  bl         #0x110554
00110208  ldrh.w     r0, [sp]
0011020c  ldrh.w     r1, [sp, #2]
00110210  add        r0, r1
00110212  cbnz       r0, #0x110240
00110214  movs       r5, #0
00110216  b          #0x110240
00110218  ldr        r1, [pc, #0x48]
0011021a  movs       r0, #0x2f
0011021c  bl         #0x11054a
00110220  cmp        r0, #1
00110222  bne        #0x11023e
00110224  mov        r2, sp
00110226  movs       r1, #0
00110228  mov        r0, r1
0011022a  bl         #0x110554
0011022e  ldrh.w     r0, [sp]
00110232  ldrh.w     r1, [sp, #2]
00110236  add        r0, r1
00110238  cbnz       r0, #0x110240
0011023a  movs       r5, #0
0011023c  b          #0x110240
0011023e  movs       r5, #0
00110240  cbnz       r5, #0x11025a
00110242  ldr        r0, [pc, #0x24]
00110244  ldrb       r0, [r0]
00110246  cmp        r0, #0xa
00110248  bne        #0x11024e
0011024a  movs       r4, #7
0011024c  b          #0x110250
0011024e  movs       r4, #8
00110250  mov        r2, r4
00110252  movs       r1, #2
00110254  lsls       r0, r1, #0xe
00110256  bl         #0x110540
0011025a  mov        r0, r5
0011025c  pop        {r1, r2, r3, r4, r5, pc}
0011025e  movs       r0, r0
00110260  lsls       r7, r4, #0x16
00110262  movs       r1, r2
00110264  lsls       r7, r6, #0x16
00110266  movs       r1, r2
00110268  movs       r0, r1
0011026a  movs       r0, r4
0011026c  push       {r4, r5, r6, lr}
0011026e  ldr        r0, [pc, #0x50]
00110270  ldrb       r6, [r0, #4]
00110272  mov        r0, r6
00110274  bl         #0x1102f0
00110278  mov        r5, r0
0011027a  cbnz       r5, #0x110280
0011027c  movs       r4, #0
0011027e  b          #0x1102ba
00110280  cmp        r5, #0xb
00110282  beq        #0x110288
00110284  cmp        r5, #0xc
00110286  bne        #0x1102b6
00110288  movw       r2, #0x8013
0011028c  movs       r1, #2
0011028e  lsls       r0, r1, #0xe
00110290  bl         #0x110540
00110294  movs       r3, #7
00110296  movs       r2, #0
00110298  mov        r1, r2
0011029a  movs       r0, #1
0011029c  bl         #0x1102c4
001102a0  adds       r0, r0, #1
001102a2  cbz        r0, #0x1102b0
001102a4  movs       r0, #0xff
001102a6  ldr        r1, [pc, #0x18]
001102a8  strb       r0, [r1, #4]
001102aa  movw       r4, #0x8d02
001102ae  b          #0x1102ba
001102b0  movw       r4, #0x8006
001102b4  b          #0x1102ba
001102b6  movw       r4, #0x8006
001102ba  mov        r0, r4
001102bc  pop        {r4, r5, r6, pc}
001102be  movs       r0, r0
001102c0  lsls       r4, r0, #4
001102c2  movs       r0, r4
001102c4  svc        #0xf
001102c6  svc        #0xb
001102c8  svc        #0x41
001102ca  svc        #0x11
001102cc  svc        #6
001102ce  svc        #2
001102d0  svc        #0x41
001102d2  svc        #0x40
001102d4  svc        #0x40
001102d6  svc        #0x42
001102d8  svc        #0x40
001102da  svc        #0x10
001102dc  svc        #7
001102de  svc        #9
001102e0  svc        #0xa
001102e2  svc        #8
001102e4  svc        #1
001102e6  svc        #0x41
001102e8  svc        #0x43
001102ea  svc        #0x45
001102ec  svc        #0
001102ee  movs       r0, r0
001102f0  push       {r2, r3, r4, r5, r6, lr}
001102f2  mov        r5, r0
001102f4  movs       r6, #0
001102f6  movs       r0, #0
001102f8  strb.w     r0, [sp]
001102fc  movs       r0, #6
001102fe  strb.w     r0, [sp, #1]
00110302  movs       r0, #2
00110304  strb.w     r0, [sp, #2]
00110308  strb.w     r5, [sp, #3]
0011030c  ldr        r0, [pc, #0x38]
0011030e  str        r0, [sp, #4]
00110310  movs       r4, #0
00110312  b          #0x110322
00110314  ldr        r0, [pc, #0x34]
00110316  ldrb       r0, [r0, r4]
00110318  cmp        r0, r5
0011031a  bne        #0x11031e
0011031c  b          #0x110326
0011031e  adds       r0, r4, #1
00110320  uxtb       r4, r0
00110322  cmp        r4, #3
00110324  blt        #0x110314
00110326  nop        
00110328  cmp        r4, #3
0011032a  bne        #0x110330
0011032c  movs       r6, #0xf
0011032e  b          #0x110342
00110330  movs       r1, #0
00110332  mov        r0, sp
00110334  bl         #0x11055e
00110338  ldr        r1, [pc, #0x14]
0011033a  str        r0, [r1]
0011033c  bl         #0x110568
00110340  mov        r6, r0
00110342  mov        r0, r6
00110344  pop        {r2, r3, r4, r5, r6, pc}
00110346  movs       r0, r0
00110348  ldrb       r0, [r0, #0x1a]
0011034a  ldrb       r1, [r7, #0x1f]
0011034c  lsls       r4, r4, #0x16
0011034e  movs       r1, r2
00110350  movs       r4, r0
00110352  movs       r0, r4
00110354  push       {r2, r3, r4, lr}
00110356  nop        
00110358  ldr        r0, [pc, #0x20]
0011035a  ldrb       r0, [r0]
0011035c  mov        r4, r0
0011035e  cmp        r4, #1
00110360  bne        #0x11037a
00110362  mov.w      r0, #0x204
00110366  str        r0, [sp]
00110368  movs       r0, #0x14
0011036a  strb.w     r0, [sp, #4]
0011036e  movs       r3, #0
00110370  mov        r2, r3
00110372  mov        r1, sp
00110374  movs       r0, #0xf
00110376  bl         #0x110572
0011037a  pop        {r2, r3, r4, pc}
0011037c  cmp        r7, #0xbc
0011037e  movs       r0, r4
00110380  push       {r4, r5, r6, lr}
00110382  mov        r4, r0
00110384  movs       r6, #0
00110386  ldr        r0, [r4]
00110388  cmp        r0, #0xb1
0011038a  beq        #0x110394
0011038c  cmp.w      r0, #0x102
00110390  bne        #0x1103c4
00110392  b          #0x1103be
00110394  ldr        r0, [pc, #0x40]
00110396  ldrb       r0, [r0, #4]
00110398  cmp        r0, #0x10
0011039a  bne        #0x1103bc
0011039c  nop        
0011039e  ldr        r0, [pc, #0x3c]
001103a0  ldrb       r5, [r0]
001103a2  nop        
001103a4  cmp        r5, #1
001103a6  bne        #0x1103ac
001103a8  bl         #0x110354
001103ac  movw       r2, #0x800c
001103b0  movs       r1, #2
001103b2  lsls       r0, r1, #0xe
001103b4  bl         #0x110540
001103b8  movw       r6, #0x8006
001103bc  b          #0x1103d0
001103be  movw       r6, #0x8015
001103c2  b          #0x1103d0
001103c4  ldrh       r1, [r4]
001103c6  uxth       r0, r1
001103c8  bl         #0x11057c
001103cc  mov        r6, r0
001103ce  nop        
001103d0  nop        
001103d2  mov        r0, r6
001103d4  pop        {r4, r5, r6, pc}
001103d6  movs       r0, r0
001103d8  lsls       r4, r0, #4
001103da  movs       r0, r4
001103dc  cmp        r7, #0xbc
001103de  movs       r0, r4
001103e0  push       {r3, r4, r5, lr}
001103e2  mov        r4, r0
001103e4  bl         #0x110474
001103e8  ldr        r0, [pc, #0x30]
001103ea  ldr        r0, [r0]
001103ec  ldrb       r0, [r0, #2]
001103ee  cmp        r0, #1
001103f0  bne        #0x1103fa
001103f2  mov        r0, sp
001103f4  bl         #0x11044e
001103f8  nop        
001103fa  ldr        r1, [pc, #0x20]
001103fc  ldr        r1, [r1]
001103fe  ldrb       r0, [r1, #3]
00110400  movs       r3, #0x19
00110402  movs       r2, #0
00110404  mov        r1, r4
00110406  bl         #0x1102c4
0011040a  cbnz       r0, #0x110416
0011040c  mov        r0, r4
0011040e  bl         #0x110586
00110412  movs       r0, #1
00110414  pop        {r3, r4, r5, pc}
00110416  movs       r0, #0
00110418  b          #0x110414
0011041a  movs       r0, r0
0011041c  lsls       r0, r2, #2
0011041e  movs       r0, r4
00110420  push       {r3, r4, r5, lr}
00110422  mov        r4, r0
00110424  movs       r3, #0x19
00110426  movs       r2, #0
00110428  mov        r1, sp
0011042a  movs       r0, #4
0011042c  bl         #0x1102c4
00110430  cbnz       r0, #0x11044a
00110432  ldr        r0, [sp]
00110434  strb       r0, [r4]
00110436  ldr        r0, [sp]
00110438  lsrs       r0, r0, #8
0011043a  strb       r0, [r4, #2]
0011043c  ldr        r0, [sp]
0011043e  lsrs       r1, r0, #0x10
00110440  strh       r1, [r4, #4]
00110442  mov        r0, r4
00110444  bl         #0x110590
00110448  pop        {r3, r4, r5, pc}
0011044a  movs       r0, #0
0011044c  b          #0x110448
0011044e  push       {r2, r3, r4, lr}
00110450  mov        r4, r0
00110452  movs       r0, #0
00110454  strh       r0, [r4]
00110456  movs       r3, #0x19
00110458  movs       r2, #0
0011045a  mov        r1, r4
0011045c  movs       r0, #3
0011045e  bl         #0x1102c4
00110462  cbnz       r0, #0x110470
00110464  ldrh       r0, [r4]
00110466  str        r0, [sp]
00110468  mov        r0, sp
0011046a  bl         #0x11059a
0011046e  pop        {r2, r3, r4, pc}
00110470  movs       r0, #0
00110472  b          #0x11046e
00110474  push       {r4, r5, r6, lr}
00110476  movs       r6, #0
00110478  b          #0x110510
0011047a  ldr        r0, [pc, #0xa0]
0011047c  ldr        r0, [r0]
0011047e  add.w      r4, r0, r6, lsl #4
00110482  ldrb       r0, [r4, #1]
00110484  cmp        r0, #1
00110486  beq        #0x110490
00110488  ldr        r0, [pc, #0x94]
0011048a  ldrb       r0, [r0, #8]
0011048c  cmp        r0, #2
0011048e  beq        #0x11050c
00110490  ldrb       r0, [r4, #5]
00110492  ldr        r1, [pc, #0x90]
00110494  ldrb       r1, [r1]
00110496  cmp        r0, r1
00110498  beq        #0x1104a0
0011049a  ldrb       r0, [r4, #5]
0011049c  cmp        r0, #0xff
0011049e  bne        #0x11050c
001104a0  movs       r3, #0x1c
001104a2  movs       r2, #0
001104a4  mov        r1, r2
001104a6  mov        r0, r2
001104a8  bl         #0x1102c4
001104ac  mov        r5, r0
001104ae  ldr        r0, [r4, #8]
001104b0  cmp        r0, r5
001104b2  bhi        #0x1104f0
001104b4  ldrb       r0, [r4]
001104b6  cbnz       r0, #0x1104f0
001104b8  ldr        r0, [r4, #0xc]
001104ba  cbz        r0, #0x1104f0
001104bc  ldrh       r0, [r4, #2]
001104be  ldr        r1, [r4, #8]
001104c0  subs       r1, r5, r1
001104c2  cmp        r0, r1
001104c4  bls        #0x1104d0
001104c6  ldrh       r1, [r4, #2]
001104c8  ldr        r0, [r4, #8]
001104ca  add        r0, r1
001104cc  str        r0, [r4, #8]
001104ce  b          #0x1104e2
001104d0  movs       r3, #0x1c
001104d2  movs       r2, #0
001104d4  mov        r1, r2
001104d6  mov        r0, r2
001104d8  bl         #0x1102c4
001104dc  ldrh       r1, [r4, #2]
001104de  add        r0, r1
001104e0  str        r0, [r4, #8]
001104e2  ldrb       r0, [r4, #4]
001104e4  cmp        r0, #1
001104e6  bne        #0x1104ec
001104e8  movs       r0, #2
001104ea  strb       r0, [r4]
001104ec  ldr        r0, [r4, #0xc]
001104ee  blx        r0
001104f0  ldrh       r1, [r4, #2]
001104f2  ldr        r0, [r4, #8]
001104f4  subs       r0, r0, r1
001104f6  cmp        r0, r5
001104f8  blo        #0x11050c
001104fa  movs       r3, #0x1c
001104fc  movs       r2, #0
001104fe  mov        r1, r2
00110500  mov        r0, r2
00110502  bl         #0x1102c4
00110506  ldrh       r1, [r4, #2]
00110508  add        r0, r1
0011050a  str        r0, [r4, #8]
0011050c  adds       r0, r6, #1
0011050e  sxtb       r6, r0
00110510  ldr        r0, [pc, #0x14]
00110512  ldrb       r0, [r0]
00110514  cmp        r6, r0
00110516  blt        #0x11047a
00110518  pop        {r4, r5, r6, pc}
0011051a  movs       r0, r0
0011051c  lsls       r4, r2, #2
0011051e  movs       r0, r4
00110520  cmp        r7, #0xbc
00110522  movs       r0, r4
00110524  lsls       r1, r3, #2
00110526  movs       r0, r4
00110528  lsls       r0, r3, #2
0011052a  movs       r0, r4
0011052c  movw       ip, #0x1001
00110530  movt       ip, #0x1802
00110534  bx         ip
00110536  movw       ip, #0x1201
0011053a  movt       ip, #0x1866
0011053e  bx         ip
00110540  movw       ip, #0x1b59
00110544  movt       ip, #0x18d6
00110548  bx         ip
0011054a  movw       ip, #0x21eb
0011054e  movt       ip, #0x1c02
00110552  bx         ip
00110554  movw       ip, #0x2001
00110558  movt       ip, #0x1c06
0011055c  bx         ip
0011055e  movw       ip, #0x2031
00110562  movt       ip, #0x1c00
00110566  bx         ip
00110568  movw       ip, #0x228b
0011056c  movt       ip, #0x1c00
00110570  bx         ip
00110572  movw       ip, #0x1b3d
00110576  movt       ip, #0x18a4
0011057a  bx         ip
0011057c  movw       ip, #0x1a01
00110580  movt       ip, #0x18de
00110584  bx         ip
00110586  movw       ip, #0x1c25
0011058a  movt       ip, #0x18b4
0011058e  bx         ip
00110590  movw       ip, #0x1a01
00110594  movt       ip, #0x18b4
00110598  bx         ip
0011059a  movw       ip, #0x1a6d
0011059e  movt       ip, #0x18a4
001105a2  bx         ip
001105a4  asrs       r7, r0, #0x20
001105a6  .data      ; 20ff
001105a8  strh       r6, [r7, r3]
001105aa  cmp        r0, r0
001105ac  orrs       r0, r0
001105ae  ldr        r7, [pc, #0]
001105b0  strh       r0, [r0, r0]
001105b2  add        r0, r0
001105b4  movs       r0, r0
001105b6  strh       r0, [r0, r0]
001105b8  muls       r5, r0, r5
001105ba  strh       r7, [r1, r1]
001105bc  movs       r0, #0x44
001105be  movs       r0, #0x20
001105c0  movs       r0, #0x20
001105c2  movs       r0, r0
