; PICTURE.AP  code seg file=0x2800..0x2e20 runtime=0x110000..0x110620 mode=arm32 insns=681 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x1103aa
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
00110030  bl         #0x110394
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x1103aa
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x1103aa
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110394
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r4, r0
0011006e  movs       r0, r4
00110070  movs       r0, r1
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x1105b0
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x1103aa
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r4, r5, r6, lr}
00110096  mov        r5, r0
00110098  movs       r4, #1
0011009a  movs       r0, #1
0011009c  ldr        r1, [pc, #0xd8]
0011009e  strb       r0, [r1]
001100a0  movs       r3, #0x12
001100a2  movs       r2, #0
001100a4  mov        r1, r2
001100a6  mov        r0, r2
001100a8  bl         #0x11039c
001100ac  ldr        r0, [pc, #0xcc]
001100ae  ldrb       r1, [r0]
001100b0  movs       r0, #0
001100b2  bl         #0x1105ba
001100b6  cbnz       r5, #0x110114
001100b8  movs       r0, #0
001100ba  ldr        r1, [pc, #0xc4]
001100bc  strh       r0, [r1]
001100be  strh       r0, [r1, #2]
001100c0  movs       r0, #0x80
001100c2  strh       r0, [r1, #4]
001100c4  movs       r0, #0xa0
001100c6  strh       r0, [r1, #6]
001100c8  movs       r0, #0
001100ca  ldr        r1, [pc, #0xb8]
001100cc  strb       r0, [r1]
001100ce  ldr        r1, [pc, #0xb8]
001100d0  strb       r0, [r1]
001100d2  ldr        r0, [pc, #0xb8]
001100d4  ldr        r0, [r0, #0x18]
001100d6  bic        r0, r0, #2
001100da  ldr        r1, [pc, #0xb0]
001100dc  str        r0, [r1, #0x18]
001100de  mov        r0, r1
001100e0  ldr        r0, [r0, #0x18]
001100e2  orr        r0, r0, #8
001100e6  str        r0, [r1, #0x18]
001100e8  ldr        r0, [pc, #0xa4]
001100ea  ldrb       r0, [r0, #0x12]
001100ec  add.w      r2, r0, r0, lsl #1
001100f0  rsb        r0, r2, r0, lsl #7
001100f4  movw       r2, #0xffff
001100f8  and.w      r1, r2, r0, lsl #3
001100fc  ldr        r2, [pc, #0x94]
001100fe  movs       r0, #0
00110100  bl         #0x1105c4
00110104  ldr        r1, [pc, #0x90]
00110106  strb       r0, [r1]
00110108  mov        r0, r1
0011010a  ldrsb.w    r0, [r0]
0011010e  bl         #0x1105ce
00110112  b          #0x11014c
00110114  ldr        r0, [pc, #0x64]
00110116  ldrb       r1, [r0]
00110118  movs       r0, #1
0011011a  bl         #0x1105ba
0011011e  ldr        r0, [pc, #0x6c]
00110120  ldr        r0, [r0, #0x18]
00110122  orr        r0, r0, #2
00110126  ldr        r1, [pc, #0x64]
00110128  str        r0, [r1, #0x18]
0011012a  mov        r0, r1
0011012c  ldr        r0, [r0, #0x18]
0011012e  bic        r0, r0, #8
00110132  str        r0, [r1, #0x18]
00110134  ldr        r2, [pc, #0x64]
00110136  movs       r1, #0x50
00110138  movs       r0, #0
0011013a  bl         #0x1105c4
0011013e  ldr        r1, [pc, #0x58]
00110140  strb       r0, [r1]
00110142  mov        r0, r1
00110144  ldrsb.w    r0, [r0]
00110148  bl         #0x1105ce
0011014c  ldr        r0, [pc, #0x50]
0011014e  ldrb       r1, [r0, #8]
00110150  adds       r0, #0xc
00110152  bl         #0x1105d8
00110156  mov        r4, r0
00110158  cbnz       r4, #0x110174
0011015a  ldr        r0, [pc, #0x44]
0011015c  adds       r0, #0x10
0011015e  bl         #0x1105e2
00110162  mov        r4, r0
00110164  cmp        r4, #1
00110166  bne        #0x110174
00110168  ldr        r0, [pc, #0x34]
0011016a  ldrb       r1, [r0, #8]
0011016c  adds       r0, #0xc
0011016e  bl         #0x1105ec
00110172  mov        r4, r0
00110174  mov        r0, r4
00110176  pop        {r4, r5, r6, pc}
00110178  movs       r0, r5
0011017a  movs       r0, r4
0011017c  lsls       r1, r4, #3
0011017e  movs       r0, r4
00110180  movs       r2, r1
00110182  movs       r0, r4
00110184  movs       r2, r4
00110186  movs       r0, r4
00110188  movs       r3, r4
0011018a  movs       r0, r4
0011018c  lsls       r0, r0, #8
0011018e  movs       r0, r4
00110190  lsls       r4, r1, #7
00110192  movs       r0, r4
00110194  asrs       r1, r7, #0xd
00110196  adds       r0, r1, r0
00110198  movs       r1, r4
0011019a  movs       r0, r4
0011019c  asrs       r5, r0, #0xe
0011019e  adds       r2, r1, r0
001101a0  lsls       r4, r4, #4
001101a2  movs       r0, r4
001101a4  push       {r4, lr}
001101a6  ldr        r1, [pc, #0x5c]
001101a8  ldr        r0, [pc, #0x5c]
001101aa  bl         #0x1103f0
001101ae  ldr        r0, [pc, #0x5c]
001101b0  ldrb       r0, [r0, #0x14]
001101b2  cbz        r0, #0x1101be
001101b4  cmp        r0, #1
001101b6  beq        #0x1101d0
001101b8  cmp        r0, #2
001101ba  bne        #0x1101e2
001101bc  nop        
001101be  ldr        r0, [pc, #0x4c]
001101c0  ldrb       r0, [r0, #0x1c]
001101c2  and        r0, r0, #1
001101c6  cbz        r0, #0x1101cc
001101c8  movs       r4, #1
001101ca  b          #0x1101ce
001101cc  movs       r4, #0
001101ce  b          #0x1101e6
001101d0  ldr        r0, [pc, #0x38]
001101d2  ldrb       r0, [r0, #0x1c]
001101d4  and        r0, r0, #1
001101d8  cbz        r0, #0x1101de
001101da  movs       r4, #3
001101dc  b          #0x1101e0
001101de  movs       r4, #2
001101e0  b          #0x1101e6
001101e2  movs       r4, #0
001101e4  nop        
001101e6  nop        
001101e8  movs       r3, #2
001101ea  movs       r2, #0
001101ec  mov        r1, r2
001101ee  mov        r0, r4
001101f0  bl         #0x1103ac
001101f4  movs       r3, #0
001101f6  mov        r2, r3
001101f8  mov        r1, r3
001101fa  ldr        r0, [pc, #8]
001101fc  bl         #0x1103ac
00110200  pop        {r4, pc}
00110202  movs       r0, r0
00110204  movs       r2, r2
00110206  movs       r0, r4
00110208  movs       r2, r1
0011020a  movs       r0, r4
0011020c  lsls       r0, r0, #8
0011020e  movs       r0, r4
00110210  ldr        r2, [pc, #0x24]
00110212  ldrb.w     r1, [r2, #0x20]
00110216  cmp        r1, #0xb
00110218  bne        #0x11021e
0011021a  movs       r0, #1
0011021c  b          #0x110234
0011021e  cmp        r1, #0xc
00110220  bne        #0x110232
00110222  ldr        r2, [pc, #0x18]
00110224  ldrb       r2, [r2]
00110226  orr        r2, r2, #2
0011022a  ldr        r3, [pc, #0x10]
0011022c  strb       r2, [r3]
0011022e  movs       r0, #1
00110230  b          #0x110234
00110232  movs       r0, #0
00110234  bx         lr
00110236  movs       r0, r0
00110238  lsls       r0, r0, #8
0011023a  movs       r0, r4
0011023c  movs       r2, r4
0011023e  movs       r0, r4
00110240  push.w     {r4, r5, r6, r7, r8, lr}
00110244  nop        
00110246  ldr        r0, [pc, #0xb0]
00110248  ldrb       r0, [r0]
0011024a  mov        r6, r0
0011024c  nop        
0011024e  ldr        r0, [pc, #0xa8]
00110250  ldrb       r0, [r0, #1]
00110252  mov        r7, r0
00110254  ldr        r0, [pc, #0xa4]
00110256  ldr        r0, [r0, #0x18]
00110258  bic        r0, r0, #4
0011025c  ldr        r1, [pc, #0x9c]
0011025e  str        r0, [r1, #0x18]
00110260  cmp        r6, #1
00110262  bne        #0x110274
00110264  cmp        r7, #1
00110266  bne        #0x110274
00110268  mov        r0, r1
0011026a  ldr        r0, [r0, #0x18]
0011026c  orr        r0, r0, #0x20
00110270  str        r0, [r1, #0x18]
00110272  b          #0x110280
00110274  ldr        r0, [pc, #0x84]
00110276  ldr        r0, [r0, #0x18]
00110278  bic        r0, r0, #0x20
0011027c  ldr        r1, [pc, #0x7c]
0011027e  str        r0, [r1, #0x18]
00110280  movs       r3, #0x21
00110282  movs       r2, #0
00110284  mov        r1, r2
00110286  mov        r0, r2
00110288  bl         #0x11039c
0011028c  bl         #0x110304
00110290  mov        r4, r0
00110292  cbz        r4, #0x11029a
00110294  mov        r0, r4
00110296  pop.w      {r4, r5, r6, r7, r8, pc}
0011029a  cmp        r6, #1
0011029c  bne        #0x1102e2
0011029e  cmp        r7, #1
001102a0  bne        #0x1102e2
001102a2  ldr        r0, [pc, #0x58]
001102a4  ldrb       r0, [r0, #0x14]
001102a6  cmp        r0, #2
001102a8  blt        #0x1102e2
001102aa  bl         #0x1103c0
001102ae  ldr        r1, [pc, #0x4c]
001102b0  ldrb       r0, [r1, #0x14]
001102b2  bl         #0x1105f6
001102b6  mov        r5, r0
001102b8  cbz        r5, #0x1102be
001102ba  movs       r0, #4
001102bc  b          #0x110296
001102be  ldr        r0, [pc, #0x3c]
001102c0  ldr        r0, [r0, #0x18]
001102c2  bic        r0, r0, #0x20
001102c6  ldr        r1, [pc, #0x34]
001102c8  str        r0, [r1, #0x18]
001102ca  movs       r3, #0x12
001102cc  movs       r2, #0
001102ce  mov        r1, r2
001102d0  mov        r0, r2
001102d2  bl         #0x11039c
001102d6  bl         #0x110304
001102da  mov        r4, r0
001102dc  cbz        r4, #0x1102e2
001102de  mov        r0, r4
001102e0  b          #0x110296
001102e2  bl         #0x1101a4
001102e6  movs       r2, #0
001102e8  movs       r1, #7
001102ea  ldr        r0, [pc, #0x14]
001102ec  ldr        r0, [r0]
001102ee  bl         #0x1103a8
001102f2  movs       r0, #0
001102f4  b          #0x110296
001102f6  movs       r0, r0
001102f8  cmp        r7, #0xbc
001102fa  movs       r0, r4
001102fc  lsls       r0, r0, #8
001102fe  movs       r0, r4
00110300  movs       r4, r3
00110302  movs       r0, r4
00110304  push       {r4, lr}
00110306  movs       r3, #6
00110308  movs       r2, #0
0011030a  mov        r1, r2
0011030c  movs       r0, #0x38
0011030e  bl         #0x110394
00110312  movs       r3, #6
00110314  movs       r2, #0
00110316  mov        r1, r2
00110318  movs       r0, #0x39
0011031a  bl         #0x110394
0011031e  movs       r3, #2
00110320  movs       r2, #0
00110322  mov        r1, r2
00110324  adr        r0, #0x50
00110326  bl         #0x110394
0011032a  cmp.w      r0, #-1
0011032e  bne        #0x110334
00110330  movs       r0, #1
00110332  pop        {r4, pc}
00110334  movs       r0, #0
00110336  ldr        r1, [pc, #0x4c]
00110338  strb       r0, [r1]
0011033a  movs       r2, #0
0011033c  mov        r1, r2
0011033e  ldr        r0, [pc, #0x48]
00110340  bl         #0x1103a8
00110344  mov        r4, r0
00110346  ldr        r0, [pc, #0x40]
00110348  ldr        r0, [r0]
0011034a  cbz        r0, #0x110350
0011034c  adds       r0, r4, #1
0011034e  cbnz       r0, #0x110354
00110350  movs       r0, #2
00110352  b          #0x110332
00110354  ldr        r2, [pc, #0x34]
00110356  movs       r1, #3
00110358  ldr        r0, [pc, #0x2c]
0011035a  ldr        r0, [r0]
0011035c  bl         #0x1103a8
00110360  mov        r4, r0
00110362  cbz        r4, #0x110374
00110364  ldr        r0, [pc, #0x28]
00110366  ldrb       r0, [r0]
00110368  orr        r0, r0, #2
0011036c  ldr        r1, [pc, #0x20]
0011036e  strb       r0, [r1]
00110370  movs       r0, #3
00110372  b          #0x110332
00110374  movs       r0, #0
00110376  b          #0x110332
00110378  ldr        r5, [r5, #0x54]
0011037a  ldrsh      r5, [r5, r5]
0011037c  str        r1, [r5, #0x44]
0011037e  str        r6, [r5, #0x10]
00110380  lsls       r4, r5, #1
00110382  movs       r0, r0
00110384  movs       r0, r5
00110386  movs       r0, r4
00110388  movs       r4, r3
0011038a  movs       r0, r4
0011038c  lsls       r0, r0, #8
0011038e  movs       r0, r4
00110390  movs       r2, r4
00110392  movs       r0, r4
00110394  svc        #0xf
00110396  svc        #0xb
00110398  svc        #0x41
0011039a  svc        #0x11
0011039c  svc        #6
0011039e  svc        #2
001103a0  svc        #0x41
001103a2  svc        #0x40
001103a4  svc        #0x40
001103a6  svc        #0x42
001103a8  svc        #0x40
001103aa  svc        #0x10
001103ac  svc        #7
001103ae  svc        #9
001103b0  svc        #0xa
001103b2  svc        #8
001103b4  svc        #1
001103b6  svc        #0x41
001103b8  svc        #0x43
001103ba  svc        #0x45
001103bc  svc        #0
001103be  movs       r0, r0
001103c0  push       {r4, lr}
001103c2  ldr        r0, [pc, #0x24]
001103c4  ldrb       r0, [r0]
001103c6  cbnz       r0, #0x1103e6
001103c8  movs       r2, #0
001103ca  movs       r1, #1
001103cc  ldr        r0, [pc, #0x1c]
001103ce  ldr        r0, [r0]
001103d0  bl         #0x1103a8
001103d4  movs       r3, #5
001103d6  movs       r2, #0
001103d8  mov        r1, r2
001103da  mov        r0, r2
001103dc  bl         #0x110394
001103e0  movs       r0, #1
001103e2  ldr        r1, [pc, #4]
001103e4  strb       r0, [r1]
001103e6  pop        {r4, pc}
001103e8  movs       r0, r5
001103ea  movs       r0, r4
001103ec  movs       r4, r3
001103ee  movs       r0, r4
001103f0  push       {r4, r5, r6, r7, lr}
001103f2  ldrh       r2, [r1]
001103f4  ldrh       r3, [r0, #4]
001103f6  ldrh       r4, [r0, #6]
001103f8  ldr        r5, [pc, #0x64]
001103fa  ldrb       r5, [r5, #0x1c]
001103fc  and        r5, r5, #1
00110400  cbz        r5, #0x11043e
00110402  ldrh       r5, [r1, #2]
00110404  strh       r5, [r1]
00110406  ldr        r5, [pc, #0x58]
00110408  ldrb       r5, [r5, #0x14]
0011040a  cmp        r5, #1
0011040c  bne        #0x110412
0011040e  strh       r2, [r1, #2]
00110410  b          #0x11041c
00110412  rsb.w      r5, r2, #0x80
00110416  ldrh       r6, [r0, #4]
00110418  subs       r5, r5, r6
0011041a  strh       r5, [r1, #2]
0011041c  ldrh       r6, [r1, #4]
0011041e  subs       r5, r4, r6
00110420  add.w      r6, r5, r5, lsr #31
00110424  ldrh       r7, [r1]
00110426  add.w      r6, r7, r6, asr #1
0011042a  strh       r6, [r1]
0011042c  ldrh       r6, [r1, #6]
0011042e  subs       r5, r3, r6
00110430  add.w      r6, r5, r5, lsr #31
00110434  ldrh       r7, [r1, #2]
00110436  add.w      r6, r7, r6, asr #1
0011043a  strh       r6, [r1, #2]
0011043c  b          #0x11045e
0011043e  ldrh       r6, [r1, #4]
00110440  subs       r5, r3, r6
00110442  add.w      r6, r5, r5, lsr #31
00110446  ldrh       r7, [r1]
00110448  add.w      r6, r7, r6, asr #1
0011044c  strh       r6, [r1]
0011044e  ldrh       r6, [r1, #6]
00110450  subs       r5, r4, r6
00110452  add.w      r6, r5, r5, lsr #31
00110456  ldrh       r7, [r1, #2]
00110458  add.w      r6, r7, r6, asr #1
0011045c  strh       r6, [r1, #2]
0011045e  pop        {r4, r5, r6, r7, pc}
00110460  lsls       r0, r0, #8
00110462  movs       r0, r4
00110464  push       {r3, r4, r5, lr}
00110466  mov        r4, r0
00110468  bl         #0x1104f8
0011046c  ldr        r0, [pc, #0x30]
0011046e  ldr        r0, [r0]
00110470  ldrb       r0, [r0, #2]
00110472  cmp        r0, #1
00110474  bne        #0x11047e
00110476  mov        r0, sp
00110478  bl         #0x1104d2
0011047c  nop        
0011047e  ldr        r1, [pc, #0x20]
00110480  ldr        r1, [r1]
00110482  ldrb       r0, [r1, #3]
00110484  movs       r3, #0x19
00110486  movs       r2, #0
00110488  mov        r1, r4
0011048a  bl         #0x110394
0011048e  cbnz       r0, #0x11049a
00110490  mov        r0, r4
00110492  bl         #0x110600
00110496  movs       r0, #1
00110498  pop        {r3, r4, r5, pc}
0011049a  movs       r0, #0
0011049c  b          #0x110498
0011049e  movs       r0, r0
001104a0  lsls       r0, r6, #2
001104a2  movs       r0, r4
001104a4  push       {r3, r4, r5, lr}
001104a6  mov        r4, r0
001104a8  movs       r3, #0x19
001104aa  movs       r2, #0
001104ac  mov        r1, sp
001104ae  movs       r0, #4
001104b0  bl         #0x110394
001104b4  cbnz       r0, #0x1104ce
001104b6  ldr        r0, [sp]
001104b8  strb       r0, [r4]
001104ba  ldr        r0, [sp]
001104bc  lsrs       r0, r0, #8
001104be  strb       r0, [r4, #2]
001104c0  ldr        r0, [sp]
001104c2  lsrs       r1, r0, #0x10
001104c4  strh       r1, [r4, #4]
001104c6  mov        r0, r4
001104c8  bl         #0x11060a
001104cc  pop        {r3, r4, r5, pc}
001104ce  movs       r0, #0
001104d0  b          #0x1104cc
001104d2  push       {r2, r3, r4, lr}
001104d4  mov        r4, r0
001104d6  movs       r0, #0
001104d8  strh       r0, [r4]
001104da  movs       r3, #0x19
001104dc  movs       r2, #0
001104de  mov        r1, r4
001104e0  movs       r0, #3
001104e2  bl         #0x110394
001104e6  cbnz       r0, #0x1104f4
001104e8  ldrh       r0, [r4]
001104ea  str        r0, [sp]
001104ec  mov        r0, sp
001104ee  bl         #0x110614
001104f2  pop        {r2, r3, r4, pc}
001104f4  movs       r0, #0
001104f6  b          #0x1104f2
001104f8  push       {r4, r5, r6, lr}
001104fa  movs       r6, #0
001104fc  b          #0x110594
001104fe  ldr        r0, [pc, #0xa0]
00110500  ldr        r0, [r0]
00110502  add.w      r4, r0, r6, lsl #4
00110506  ldrb       r0, [r4, #1]
00110508  cmp        r0, #1
0011050a  beq        #0x110514
0011050c  ldr        r0, [pc, #0x94]
0011050e  ldrb       r0, [r0, #8]
00110510  cmp        r0, #2
00110512  beq        #0x110590
00110514  ldrb       r0, [r4, #5]
00110516  ldr        r1, [pc, #0x90]
00110518  ldrb       r1, [r1]
0011051a  cmp        r0, r1
0011051c  beq        #0x110524
0011051e  ldrb       r0, [r4, #5]
00110520  cmp        r0, #0xff
00110522  bne        #0x110590
00110524  movs       r3, #0x1c
00110526  movs       r2, #0
00110528  mov        r1, r2
0011052a  mov        r0, r2
0011052c  bl         #0x110394
00110530  mov        r5, r0
00110532  ldr        r0, [r4, #8]
00110534  cmp        r0, r5
00110536  bhi        #0x110574
00110538  ldrb       r0, [r4]
0011053a  cbnz       r0, #0x110574
0011053c  ldr        r0, [r4, #0xc]
0011053e  cbz        r0, #0x110574
00110540  ldrh       r0, [r4, #2]
00110542  ldr        r1, [r4, #8]
00110544  subs       r1, r5, r1
00110546  cmp        r0, r1
00110548  bls        #0x110554
0011054a  ldrh       r1, [r4, #2]
0011054c  ldr        r0, [r4, #8]
0011054e  add        r0, r1
00110550  str        r0, [r4, #8]
00110552  b          #0x110566
00110554  movs       r3, #0x1c
00110556  movs       r2, #0
00110558  mov        r1, r2
0011055a  mov        r0, r2
0011055c  bl         #0x110394
00110560  ldrh       r1, [r4, #2]
00110562  add        r0, r1
00110564  str        r0, [r4, #8]
00110566  ldrb       r0, [r4, #4]
00110568  cmp        r0, #1
0011056a  bne        #0x110570
0011056c  movs       r0, #2
0011056e  strb       r0, [r4]
00110570  ldr        r0, [r4, #0xc]
00110572  blx        r0
00110574  ldrh       r1, [r4, #2]
00110576  ldr        r0, [r4, #8]
00110578  subs       r0, r0, r1
0011057a  cmp        r0, r5
0011057c  blo        #0x110590
0011057e  movs       r3, #0x1c
00110580  movs       r2, #0
00110582  mov        r1, r2
00110584  mov        r0, r2
00110586  bl         #0x110394
0011058a  ldrh       r1, [r4, #2]
0011058c  add        r0, r1
0011058e  str        r0, [r4, #8]
00110590  adds       r0, r6, #1
00110592  sxtb       r6, r0
00110594  ldr        r0, [pc, #0x14]
00110596  ldrb       r0, [r0]
00110598  cmp        r6, r0
0011059a  blt        #0x1104fe
0011059c  pop        {r4, r5, r6, pc}
0011059e  movs       r0, r0
001105a0  lsls       r4, r6, #2
001105a2  movs       r0, r4
001105a4  cmp        r7, #0xbc
001105a6  movs       r0, r4
001105a8  lsls       r1, r7, #2
001105aa  movs       r0, r4
001105ac  lsls       r0, r7, #2
001105ae  movs       r0, r4
001105b0  movw       ip, #0x1001
001105b4  movt       ip, #0x1802
001105b8  bx         ip
001105ba  movw       ip, #0x1e21
001105be  movt       ip, #0x18c2
001105c2  bx         ip
001105c4  movw       ip, #0x1b65
001105c8  movt       ip, #0x18a2
001105cc  bx         ip
001105ce  movw       ip, #0x1acd
001105d2  movt       ip, #0x18a2
001105d6  bx         ip
001105d8  movw       ip, #0x2149
001105dc  movt       ip, #0x1c02
001105e0  bx         ip
001105e2  movw       ip, #0x2001
001105e6  movt       ip, #0x1c02
001105ea  bx         ip
001105ec  movw       ip, #0x2189
001105f0  movt       ip, #0x1c02
001105f4  bx         ip
001105f6  movw       ip, #0x126d
001105fa  movt       ip, #0x180e
001105fe  bx         ip
00110600  movw       ip, #0x1c25
00110604  movt       ip, #0x18b4
00110608  bx         ip
0011060a  movw       ip, #0x1a01
0011060e  movt       ip, #0x18b4
00110612  bx         ip
00110614  movw       ip, #0x1a6d
00110618  movt       ip, #0x18a4
0011061c  bx         ip
0011061e  movs       r0, r0
