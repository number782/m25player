; PLAYLIST.AP  code seg file=0x2800..0x2df8 runtime=0x110000..0x1105f8 mode=arm32 insns=691 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x11032a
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
00110030  bl         #0x110314
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x11032a
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x11032a
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110314
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r0, r0
0011006e  movs       r0, r4
00110070  movs       r4, r0
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x1105ac
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x11032a
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r4, r5, r6, lr}
00110096  mov        r5, r0
00110098  mov        r4, r1
0011009a  ldr        r0, [pc, #0x10]
0011009c  str        r5, [r0]
0011009e  cmp        r4, #1
001100a0  bne        #0x1100a8
001100a2  mov        r0, r5
001100a4  bl         #0x1100bc
001100a8  movs       r0, #1
001100aa  pop        {r4, r5, r6, pc}
001100ac  lsls       r4, r6, #0x17
001100ae  movs       r1, r2
001100b0  ldr        r1, [pc, #4]
001100b2  strb       r0, [r1, #0xc]
001100b4  bx         lr
001100b6  movs       r0, r0
001100b8  cmp        r7, #0xbc
001100ba  movs       r0, r4
001100bc  push       {r3, r4, r5, lr}
001100be  mov        r4, r0
001100c0  movs       r0, #0
001100c2  ldr        r1, [pc, #0x24]
001100c4  strb       r0, [r1]
001100c6  ldr        r1, [pc, #0x24]
001100c8  strh       r0, [r1]
001100ca  ldr        r1, [pc, #0x24]
001100cc  str        r0, [r1]
001100ce  ldr        r0, [pc, #0x24]
001100d0  str        r4, [r0]
001100d2  movs       r0, #0
001100d4  mov        r3, r0
001100d6  mov        r2, r0
001100d8  movs       r1, #0x3a
001100da  str        r0, [sp]
001100dc  ldr        r0, [pc, #0x18]
001100de  ldr        r0, [r0]
001100e0  bl         #0x11031a
001100e4  movs       r0, #1
001100e6  pop        {r3, r4, r5, pc}
001100e8  lsls       r4, r5, #0x17
001100ea  movs       r1, r2
001100ec  lsls       r6, r5, #0x17
001100ee  movs       r1, r2
001100f0  lsls       r0, r6, #0x17
001100f2  movs       r1, r2
001100f4  lsls       r4, r6, #0x17
001100f6  movs       r1, r2
001100f8  movs       r4, r1
001100fa  movs       r0, r4
001100fc  push       {r4, lr}
001100fe  sub        sp, #0x18
00110100  movs       r4, #0
00110102  mov        r0, sp
00110104  bl         #0x110380
00110108  cmp        r0, #1
0011010a  bne        #0x110128
0011010c  ldrb.w     r0, [sp]
00110110  cbnz       r0, #0x110128
00110112  ldrb.w     r0, [sp, #2]
00110116  cmp        r0, #0xc
00110118  beq        #0x110122
0011011a  ldrb.w     r0, [sp, #2]
0011011e  cmp        r0, #0xd
00110120  bne        #0x110128
00110122  movs       r0, #1
00110124  bl         #0x1105b6
00110128  movs       r0, #0x64
0011012a  ldr        r1, [pc, #0x54]
0011012c  strh       r0, [r1, #6]
0011012e  add        r0, sp, #8
00110130  bl         #0x110340
00110134  cmp        r0, #1
00110136  bne        #0x110152
00110138  ldr        r0, [sp, #8]
0011013a  cmp        r0, #0xf0
0011013c  bne        #0x110146
0011013e  movs       r0, #1
00110140  bl         #0x1100b0
00110144  b          #0x110152
00110146  ldr        r0, [sp, #8]
00110148  cmp        r0, #0xf1
0011014a  bne        #0x110152
0011014c  movs       r0, #0
0011014e  bl         #0x1100b0
00110152  ldr        r0, [pc, #0x30]
00110154  ldrb       r0, [r0]
00110156  adds       r0, r0, #1
00110158  ldr        r1, [pc, #0x28]
0011015a  strb       r0, [r1]
0011015c  mov        r0, r1
0011015e  ldrb       r0, [r0]
00110160  movs       r1, #5
00110162  sdiv       r2, r0, r1
00110166  mls        r0, r1, r2, r0
0011016a  cbnz       r0, #0x110178
0011016c  movs       r3, #0x31
0011016e  movs       r2, #0
00110170  mov        r1, r2
00110172  movs       r0, #1
00110174  bl         #0x110314
00110178  mov        r0, r4
0011017a  add        sp, #0x18
0011017c  pop        {r4, pc}
0011017e  movs       r0, r0
00110180  cmp        r7, #0xde
00110182  movs       r0, r4
00110184  lsls       r3, r1, #2
00110186  movs       r0, r4
00110188  push       {r3, r4, r5, r6, r7, lr}
0011018a  mov        r4, r0
0011018c  mov        r7, r1
0011018e  subs       r0, r7, #1
00110190  lsrs       r0, r0, #9
00110192  adds       r0, r0, #1
00110194  uxth       r5, r0
00110196  movs       r6, #0
00110198  b          #0x1101be
0011019a  movs       r0, #0xe
0011019c  str        r0, [sp]
0011019e  ldr        r0, [pc, #0x30]
001101a0  mov.w      r2, #0x200
001101a4  mov        r1, r4
001101a6  ldr        r3, [r0]
001101a8  ldr        r0, [pc, #0x28]
001101aa  ldr        r0, [r0]
001101ac  bl         #0x11031a
001101b0  cbnz       r0, #0x1101b6
001101b2  movs       r0, #0
001101b4  pop        {r3, r4, r5, r6, r7, pc}
001101b6  add.w      r4, r4, #0x200
001101ba  adds       r0, r6, #1
001101bc  uxth       r6, r0
001101be  cmp        r6, r5
001101c0  blt        #0x11019a
001101c2  ldr        r0, [pc, #0x14]
001101c4  ldrh       r0, [r0]
001101c6  add        r0, r5
001101c8  ldr        r1, [pc, #0xc]
001101ca  strh       r0, [r1]
001101cc  movs       r0, #1
001101ce  b          #0x1101b4
001101d0  movs       r0, r1
001101d2  movs       r0, r4
001101d4  movs       r4, r1
001101d6  movs       r0, r4
001101d8  movs       r6, r0
001101da  movs       r0, r4
001101dc  push       {r2, r3, r4, lr}
001101de  mov        r4, r0
001101e0  movs       r0, #0
001101e2  strh       r0, [r4]
001101e4  movs       r3, #0x19
001101e6  movs       r2, #0
001101e8  mov        r1, r4
001101ea  movs       r0, #3
001101ec  bl         #0x110314
001101f0  cbnz       r0, #0x1101fe
001101f2  ldrh       r0, [r4]
001101f4  str        r0, [sp]
001101f6  mov        r0, sp
001101f8  bl         #0x1105c0
001101fc  pop        {r2, r3, r4, pc}
001101fe  movs       r0, #0
00110200  b          #0x1101fc
00110202  movs       r0, r0
00110204  push       {r4, r5, r6, lr}
00110206  movs       r6, #0
00110208  b          #0x1102a0
0011020a  ldr        r0, [pc, #0xa0]
0011020c  ldr        r0, [r0]
0011020e  add.w      r4, r0, r6, lsl #4
00110212  ldrb       r0, [r4, #1]
00110214  cmp        r0, #1
00110216  beq        #0x110220
00110218  ldr        r0, [pc, #0x94]
0011021a  ldrb       r0, [r0, #8]
0011021c  cmp        r0, #2
0011021e  beq        #0x11029c
00110220  ldrb       r0, [r4, #5]
00110222  ldr        r1, [pc, #0x90]
00110224  ldrb       r1, [r1]
00110226  cmp        r0, r1
00110228  beq        #0x110230
0011022a  ldrb       r0, [r4, #5]
0011022c  cmp        r0, #0xff
0011022e  bne        #0x11029c
00110230  movs       r3, #0x1c
00110232  movs       r2, #0
00110234  mov        r1, r2
00110236  mov        r0, r2
00110238  bl         #0x110314
0011023c  mov        r5, r0
0011023e  ldr        r0, [r4, #8]
00110240  cmp        r0, r5
00110242  bhi        #0x110280
00110244  ldrb       r0, [r4]
00110246  cbnz       r0, #0x110280
00110248  ldr        r0, [r4, #0xc]
0011024a  cbz        r0, #0x110280
0011024c  ldrh       r0, [r4, #2]
0011024e  ldr        r1, [r4, #8]
00110250  subs       r1, r5, r1
00110252  cmp        r0, r1
00110254  bls        #0x110260
00110256  ldrh       r1, [r4, #2]
00110258  ldr        r0, [r4, #8]
0011025a  add        r0, r1
0011025c  str        r0, [r4, #8]
0011025e  b          #0x110272
00110260  movs       r3, #0x1c
00110262  movs       r2, #0
00110264  mov        r1, r2
00110266  mov        r0, r2
00110268  bl         #0x110314
0011026c  ldrh       r1, [r4, #2]
0011026e  add        r0, r1
00110270  str        r0, [r4, #8]
00110272  ldrb       r0, [r4, #4]
00110274  cmp        r0, #1
00110276  bne        #0x11027c
00110278  movs       r0, #2
0011027a  strb       r0, [r4]
0011027c  ldr        r0, [r4, #0xc]
0011027e  blx        r0
00110280  ldrh       r1, [r4, #2]
00110282  ldr        r0, [r4, #8]
00110284  subs       r0, r0, r1
00110286  cmp        r0, r5
00110288  blo        #0x11029c
0011028a  movs       r3, #0x1c
0011028c  movs       r2, #0
0011028e  mov        r1, r2
00110290  mov        r0, r2
00110292  bl         #0x110314
00110296  ldrh       r1, [r4, #2]
00110298  add        r0, r1
0011029a  str        r0, [r4, #8]
0011029c  adds       r0, r6, #1
0011029e  sxtb       r6, r0
001102a0  ldr        r0, [pc, #0x14]
001102a2  ldrb       r0, [r0]
001102a4  cmp        r6, r0
001102a6  blt        #0x11020a
001102a8  pop        {r4, r5, r6, pc}
001102aa  movs       r0, r0
001102ac  lsls       r4, r2, #5
001102ae  movs       r0, r4
001102b0  cmp        r7, #0xbc
001102b2  movs       r0, r4
001102b4  lsls       r1, r3, #5
001102b6  movs       r0, r4
001102b8  lsls       r0, r3, #5
001102ba  movs       r0, r4
001102bc  push       {r3, r4, r5, lr}
001102be  mov        r5, r0
001102c0  ldr        r0, [pc, #0x40]
001102c2  ldrh       r0, [r0]
001102c4  cbnz       r0, #0x1102ca
001102c6  movs       r4, #0x82
001102c8  b          #0x1102cc
001102ca  movs       r4, #0x80
001102cc  movs       r0, #1
001102ce  str        r0, [sp]
001102d0  ldr        r0, [pc, #0x34]
001102d2  movs       r2, #0
001102d4  mov        r1, r4
001102d6  ldr        r3, [r0]
001102d8  ldr        r0, [pc, #0x30]
001102da  ldr        r0, [r0]
001102dc  bl         #0x11031a
001102e0  ldr        r1, [pc, #0x2c]
001102e2  str        r0, [r1]
001102e4  mov        r0, r1
001102e6  ldr        r0, [r0]
001102e8  cbz        r0, #0x1102fe
001102ea  ldr        r0, [pc, #0x18]
001102ec  ldrh       r0, [r0]
001102ee  adds       r0, r0, #1
001102f0  ldr        r1, [pc, #0x10]
001102f2  strh       r0, [r1]
001102f4  ldr        r0, [pc, #0x18]
001102f6  ldr        r0, [r0]
001102f8  str        r0, [r5]
001102fa  movs       r0, #1
001102fc  pop        {r3, r4, r5, pc}
001102fe  movs       r0, #0
00110300  b          #0x1102fc
00110302  movs       r0, r0
00110304  lsls       r6, r5, #0x17
00110306  movs       r1, r2
00110308  lsls       r4, r6, #0x17
0011030a  movs       r1, r2
0011030c  movs       r4, r1
0011030e  movs       r0, r4
00110310  lsls       r0, r6, #0x17
00110312  movs       r1, r2
00110314  svc        #0xf
00110316  svc        #0xb
00110318  svc        #0x41
0011031a  svc        #0x11
0011031c  svc        #6
0011031e  svc        #2
00110320  svc        #0x41
00110322  svc        #0x40
00110324  svc        #0x40
00110326  svc        #0x42
00110328  svc        #0x40
0011032a  svc        #0x10
0011032c  svc        #7
0011032e  svc        #9
00110330  svc        #0xa
00110332  svc        #8
00110334  svc        #1
00110336  svc        #0x41
00110338  svc        #0x43
0011033a  svc        #0x45
0011033c  svc        #0
0011033e  movs       r0, r0
00110340  push       {r3, r4, r5, lr}
00110342  mov        r4, r0
00110344  bl         #0x110204
00110348  ldr        r0, [pc, #0x30]
0011034a  ldr        r0, [r0]
0011034c  ldrb       r0, [r0, #2]
0011034e  cmp        r0, #1
00110350  bne        #0x11035a
00110352  mov        r0, sp
00110354  bl         #0x1101dc
00110358  nop        
0011035a  ldr        r1, [pc, #0x20]
0011035c  ldr        r1, [r1]
0011035e  ldrb       r0, [r1, #3]
00110360  movs       r3, #0x19
00110362  movs       r2, #0
00110364  mov        r1, r4
00110366  bl         #0x110314
0011036a  cbnz       r0, #0x110376
0011036c  mov        r0, r4
0011036e  bl         #0x1105ca
00110372  movs       r0, #1
00110374  pop        {r3, r4, r5, pc}
00110376  movs       r0, #0
00110378  b          #0x110374
0011037a  movs       r0, r0
0011037c  lsls       r0, r2, #5
0011037e  movs       r0, r4
00110380  push       {r3, r4, r5, lr}
00110382  mov        r4, r0
00110384  movs       r3, #0x19
00110386  movs       r2, #0
00110388  mov        r1, sp
0011038a  movs       r0, #4
0011038c  bl         #0x110314
00110390  cbnz       r0, #0x1103aa
00110392  ldr        r0, [sp]
00110394  strb       r0, [r4]
00110396  ldr        r0, [sp]
00110398  lsrs       r0, r0, #8
0011039a  strb       r0, [r4, #2]
0011039c  ldr        r0, [sp]
0011039e  lsrs       r1, r0, #0x10
001103a0  strh       r1, [r4, #4]
001103a2  mov        r0, r4
001103a4  bl         #0x1105d4
001103a8  pop        {r3, r4, r5, pc}
001103aa  movs       r0, #0
001103ac  b          #0x1103a8
001103ae  cmp        r0, r1
001103b0  bne        #0x1103b4
001103b2  movs       r1, #0
001103b4  bx         lr
001103b6  movs       r0, r0
001103b8  push.w     {r4, r5, r6, r7, r8, lr}
001103bc  sub        sp, #0x28
001103be  ldr        r0, [pc, #0xa4]
001103c0  ldrb       r0, [r0]
001103c2  cbnz       r0, #0x1103ce
001103c4  ldr        r0, [pc, #0xa0]
001103c6  ldrb       r0, [r0]
001103c8  and        r0, r0, #1
001103cc  cbz        r0, #0x1103d6
001103ce  movs       r0, #0
001103d0  add        sp, #0x28
001103d2  pop.w      {r4, r5, r6, r7, r8, pc}
001103d6  movs       r0, #2
001103d8  movs       r3, #0
001103da  movs       r2, #0x10
001103dc  add        r1, sp, #8
001103de  str        r0, [sp]
001103e0  ldr        r0, [pc, #0x88]
001103e2  ldr        r0, [r0]
001103e4  bl         #0x11031a
001103e8  uxth       r4, r0
001103ea  cmp        r4, #0xb
001103ec  bne        #0x110400
001103ee  ldrb.w     r0, [sp, #8]
001103f2  cmp        r0, #0xff
001103f4  beq        #0x110400
001103f6  add.w      r8, sp, #8
001103fa  movs       r4, #8
001103fc  movs       r6, #1
001103fe  b          #0x11041a
00110400  cmp        r4, #8
00110402  bne        #0x110416
00110404  ldrb.w     r0, [sp, #8]
00110408  cmp        r0, #0xff
0011040a  bne        #0x110416
0011040c  add.w      r8, sp, #0xa
00110410  movs       r4, #6
00110412  movs       r6, #2
00110414  b          #0x11041a
00110416  movs       r0, #0
00110418  b          #0x1103d0
0011041a  movs       r7, #0
0011041c  movs       r5, #0
0011041e  b          #0x110438
00110420  ldr        r0, [pc, #0x4c]
00110422  ldrb       r0, [r0, r5]
00110424  ldrb.w     r1, [r8, r7]
00110428  cmp        r0, r1
0011042a  beq        #0x110430
0011042c  movs       r0, #0
0011042e  b          #0x1103d0
00110430  adds       r0, r7, r6
00110432  uxtb       r7, r0
00110434  adds       r0, r5, #1
00110436  uxtb       r5, r0
00110438  cmp        r5, r4
0011043a  blt        #0x110420
0011043c  ldr        r0, [pc, #0x28]
0011043e  ldrb       r0, [r0]
00110440  orr        r0, r0, #1
00110444  ldr        r1, [pc, #0x20]
00110446  strb       r0, [r1]
00110448  movs       r0, #1
0011044a  mov        r3, r0
0011044c  movs       r2, #0
0011044e  movs       r1, #0x80
00110450  str        r0, [sp]
00110452  ldr        r0, [pc, #0x18]
00110454  ldr        r0, [r0]
00110456  bl         #0x11031a
0011045a  cbz        r0, #0x110460
0011045c  movs       r0, #0
0011045e  b          #0x1103d0
00110460  movs       r0, #1
00110462  b          #0x1103d0
00110464  lsls       r4, r5, #0x17
00110466  movs       r1, r2
00110468  lsls       r6, r1, #2
0011046a  movs       r0, r4
0011046c  movs       r4, r1
0011046e  movs       r0, r4
00110470  lsls       r6, r3, #0x17
00110472  movs       r1, r2
00110474  push       {r3, r4, r5, lr}
00110476  mov        r4, r0
00110478  mov        r0, r4
0011047a  bl         #0x1102bc
0011047e  cmp        r0, #0
00110480  bne        #0x11055c
00110482  nop        
00110484  ldr        r0, [pc, #0xd8]
00110486  ldrb       r0, [r0]
00110488  cmp        r0, #8
0011048a  blt        #0x11048e
0011048c  b          #0x1104e2
0011048e  movs       r0, #1
00110490  mov        r3, r0
00110492  movs       r2, #0
00110494  movs       r1, #0x82
00110496  str        r0, [sp]
00110498  ldr        r0, [pc, #0xc8]
0011049a  ldr        r0, [r0]
0011049c  bl         #0x11031a
001104a0  cbz        r0, #0x1104e0
001104a2  bl         #0x1103b8
001104a6  cbnz       r0, #0x1104e0
001104a8  movs       r0, #0
001104aa  mov        r3, r0
001104ac  mov        r2, r0
001104ae  movs       r1, #0x2f
001104b0  str        r0, [sp]
001104b2  ldr        r0, [pc, #0xb0]
001104b4  ldr        r0, [r0]
001104b6  bl         #0x11031a
001104ba  uxtb       r0, r0
001104bc  cbz        r0, #0x1104dc
001104be  ldr        r0, [pc, #0xa0]
001104c0  ldrb       r0, [r0]
001104c2  adds       r0, r0, #1
001104c4  ldr        r1, [pc, #0x98]
001104c6  strb       r0, [r1]
001104c8  movs       r0, #0
001104ca  ldr        r1, [pc, #0x9c]
001104cc  strh       r0, [r1]
001104ce  mov        r0, r4
001104d0  bl         #0x1102bc
001104d4  cbz        r0, #0x1104da
001104d6  movs       r0, #1
001104d8  pop        {r3, r4, r5, pc}
001104da  b          #0x110484
001104dc  movs       r0, #0
001104de  b          #0x1104d8
001104e0  nop        
001104e2  ldr        r0, [pc, #0x7c]
001104e4  ldrb       r0, [r0]
001104e6  cbnz       r0, #0x1104ec
001104e8  movs       r0, #0
001104ea  b          #0x1104d8
001104ec  movs       r0, #0
001104ee  mov        r3, r0
001104f0  mov        r2, r0
001104f2  movs       r1, #0x7c
001104f4  str        r0, [sp]
001104f6  ldr        r0, [pc, #0x6c]
001104f8  ldr        r0, [r0]
001104fa  bl         #0x11031a
001104fe  uxtb       r0, r0
00110500  cbz        r0, #0x110558
00110502  ldr        r0, [pc, #0x5c]
00110504  ldrb       r0, [r0]
00110506  subs       r0, r0, #1
00110508  ldr        r1, [pc, #0x54]
0011050a  strb       r0, [r1]
0011050c  movs       r0, #1
0011050e  mov        r3, r0
00110510  movs       r2, #0
00110512  movs       r1, #0x80
00110514  str        r0, [sp]
00110516  ldr        r0, [pc, #0x4c]
00110518  ldr        r0, [r0]
0011051a  bl         #0x11031a
0011051e  cbz        r0, #0x110556
00110520  bl         #0x1103b8
00110524  cbnz       r0, #0x110556
00110526  movs       r0, #0
00110528  mov        r3, r0
0011052a  mov        r2, r0
0011052c  movs       r1, #0x2f
0011052e  str        r0, [sp]
00110530  ldr        r0, [pc, #0x30]
00110532  ldr        r0, [r0]
00110534  bl         #0x11031a
00110538  ldr        r0, [pc, #0x24]
0011053a  ldrb       r0, [r0]
0011053c  adds       r0, r0, #1
0011053e  ldr        r1, [pc, #0x20]
00110540  strb       r0, [r1]
00110542  movs       r0, #0
00110544  ldr        r1, [pc, #0x20]
00110546  strh       r0, [r1]
00110548  mov        r0, r4
0011054a  bl         #0x1102bc
0011054e  cbz        r0, #0x110554
00110550  movs       r0, #1
00110552  b          #0x1104d8
00110554  b          #0x110484
00110556  b          #0x1104e2
00110558  movs       r0, #0
0011055a  b          #0x1104d8
0011055c  movs       r0, #1
0011055e  b          #0x1104d8
00110560  lsls       r4, r5, #0x17
00110562  movs       r1, r2
00110564  movs       r4, r1
00110566  movs       r0, r4
00110568  lsls       r6, r5, #0x17
0011056a  movs       r1, r2
0011056c  push       {r4, r5, r6, lr}
0011056e  mov        r5, r0
00110570  mov        r6, r1
00110572  mov        r4, r2
00110574  subs       r0, r4, #1
00110576  movs       r1, #1
00110578  add.w      r4, r1, r0, lsr #9
0011057c  lsls       r2, r4, #9
0011057e  movs       r3, #0x12
00110580  mov        r1, r6
00110582  mov        r0, r5
00110584  bl         #0x110314
00110588  movs       r0, #1
0011058a  pop        {r4, r5, r6, pc}
0011058c  push       {r4, r5, r6, lr}
0011058e  mov        r5, r0
00110590  mov        r6, r1
00110592  mov        r4, r2
00110594  subs       r0, r4, #1
00110596  movs       r1, #1
00110598  add.w      r4, r1, r0, lsr #9
0011059c  lsls       r2, r4, #9
0011059e  movs       r3, #0x3f
001105a0  mov        r1, r5
001105a2  mov        r0, r6
001105a4  bl         #0x110314
001105a8  movs       r0, #1
001105aa  pop        {r4, r5, r6, pc}
001105ac  movw       ip, #0x1001
001105b0  movt       ip, #0x1802
001105b4  bx         ip
001105b6  movw       ip, #0x1a01
001105ba  movt       ip, #0x18c8
001105be  bx         ip
001105c0  movw       ip, #0x1a3d
001105c4  movt       ip, #0x18a4
001105c8  bx         ip
001105ca  movw       ip, #0x1bb1
001105ce  movt       ip, #0x18b4
001105d2  bx         ip
001105d4  movw       ip, #0x1a01
001105d8  movt       ip, #0x18b4
001105dc  bx         ip
001105de  cmp        r2, sl
001105e0  ldr        r7, [pc, #0x10c]
001105e2  add        r2, sl
001105e4  movs       r0, #0x20
001105e6  ldr        r5, [pc, #0]
001105e8  strb       r3, [r6, r4]
001105ea  movs       r0, r0
001105ec  movs       r0, r0
001105ee  movs       r0, r0
001105f0  movs       r0, r0
001105f2  movs       r0, r0
001105f4  movs       r0, r0
001105f6  movs       r0, r0
