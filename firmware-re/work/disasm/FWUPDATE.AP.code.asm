; FWUPDATE.AP  code seg file=0x2800..0x2e1c runtime=0x110000..0x11061c mode=arm32 insns=686 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x1102b2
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
00110030  bl         #0x11029c
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x1102b2
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x1102b2
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x11029c
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r4, r7
0011006e  movs       r0, r4
00110070  lsls       r0, r0, #1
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
0011008a  bl         #0x1102b2
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r1, r2, r3, r4, r5, r6, r7, lr}
00110096  mov        r6, r0
00110098  mov        r4, r1
0011009a  mov        r7, r2
0011009c  ubfx       r0, r4, #0, #9
001100a0  cbz        r0, #0x1100a6
001100a2  movs       r0, #0
001100a4  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
001100a6  lsrs       r0, r4, #9
001100a8  str        r0, [sp]
001100aa  addw       r0, r7, #0x1ff
001100ae  lsrs       r0, r0, #9
001100b0  str        r0, [sp, #4]
001100b2  str        r6, [sp, #8]
001100b4  movs       r3, #0xa
001100b6  ldrd       r2, r1, [sp, #4]
001100ba  ldr        r0, [sp]
001100bc  bl         #0x1102c4
001100c0  mov        r5, r0
001100c2  adds       r0, r5, #1
001100c4  cbnz       r0, #0x1100ca
001100c6  movs       r0, #0
001100c8  b          #0x1100a4
001100ca  ldr        r1, [pc, #0x10]
001100cc  ldr        r0, [sp, #4]
001100ce  ldr        r1, [r1]
001100d0  add        r0, r1
001100d2  ldr        r1, [pc, #8]
001100d4  str        r0, [r1]
001100d6  movs       r0, #1
001100d8  b          #0x1100a4
001100da  movs       r0, r0
001100dc  movs       r0, r5
001100de  movs       r0, r4
001100e0  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001100e4  mov        r4, r0
001100e6  mov        r8, r1
001100e8  ldr        r0, [pc, #0x54]
001100ea  ldr        r7, [r0]
001100ec  addw       r0, r4, #0x7ff
001100f0  ubfx       sb, r0, #0xb, #8
001100f4  bl         #0x110420
001100f8  movs       r6, #0
001100fa  b          #0x110136
001100fc  cmp.w      r4, #0x800
00110100  blo        #0x110108
00110102  mov.w      r5, #0x800
00110106  b          #0x11010a
00110108  mov        r5, r4
0011010a  mov        r3, r5
0011010c  ldr        r2, [pc, #0x34]
0011010e  mov        r1, r8
00110110  movs       r0, #1
00110112  bl         #0x1103c8
00110116  mov        r5, r0
00110118  cbnz       r5, #0x110120
0011011a  movs       r0, #0
0011011c  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00110120  subs       r4, r4, r5
00110122  ldr        r0, [pc, #0x20]
00110124  movs       r3, #0
00110126  mov        r2, r5
00110128  ldr        r1, [r0]
0011012a  mov        r0, r7
0011012c  bl         #0x1102b2
00110130  add        r7, r5
00110132  adds       r0, r6, #1
00110134  uxtb       r6, r0
00110136  cmp        r6, sb
00110138  blt        #0x1100fc
0011013a  movs       r0, #1
0011013c  b          #0x11011c
0011013e  movs       r0, r0
00110140  movs       r4, r0
00110142  movs       r0, r4
00110144  lsls       r4, r0, #5
00110146  movs       r0, r4
00110148  push       {r4, r5, r6, lr}
0011014a  mov        r4, r0
0011014c  ldr        r0, [pc, #0x38]
0011014e  ldr        r6, [r0]
00110150  bl         #0x110420
00110154  mov.w      r0, #0x4800
00110158  ldr        r1, [pc, #0x30]
0011015a  str        r0, [r1, #4]
0011015c  mov        r0, r1
0011015e  mov        r2, r0
00110160  mov        r1, r4
00110162  ldr        r3, [r0, #4]
00110164  movs       r0, #0
00110166  bl         #0x1103c8
0011016a  mov        r5, r0
0011016c  cbnz       r5, #0x110172
0011016e  movs       r0, #0
00110170  pop        {r4, r5, r6, pc}
00110172  ldr        r0, [pc, #0x18]
00110174  movs       r3, #0
00110176  mov.w      r2, #0x4800
0011017a  ldr        r1, [r0]
0011017c  mov        r0, r6
0011017e  bl         #0x1102b2
00110182  movs       r0, #1
00110184  b          #0x110170
00110186  movs       r0, r0
00110188  movs       r4, r0
0011018a  movs       r0, r4
0011018c  lsls       r4, r0, #5
0011018e  movs       r0, r4
00110190  push       {r4, r5, r6, lr}
00110192  ldr        r0, [pc, #0x68]
00110194  ldrb       r5, [r0]
00110196  ldr        r0, [pc, #0x68]
00110198  ldrb       r0, [r0]
0011019a  cbnz       r0, #0x1101be
0011019c  ldr        r0, [pc, #0x64]
0011019e  ldr        r0, [r0]
001101a0  ldr        r1, [pc, #0x64]
001101a2  ldr        r1, [r1]
001101a4  add        r0, r1
001101a6  lsrs       r4, r0, #9
001101a8  cbnz       r4, #0x1101ac
001101aa  pop        {r4, r5, r6, pc}
001101ac  ldr        r0, [pc, #0x5c]
001101ae  ldr        r0, [r0]
001101b0  add.w      r0, r0, r0, lsl #3
001101b4  udiv       r0, r0, r4
001101b8  ldr        r1, [pc, #0x40]
001101ba  strb       r0, [r1]
001101bc  b          #0x1101da
001101be  ldr        r0, [pc, #0x50]
001101c0  ldr        r0, [r0]
001101c2  cbnz       r0, #0x1101c6
001101c4  b          #0x1101aa
001101c6  ldr        r0, [pc, #0x4c]
001101c8  ldr        r0, [r0]
001101ca  add.w      r0, r0, r0, lsl #3
001101ce  ldr        r1, [pc, #0x40]
001101d0  ldr        r1, [r1]
001101d2  udiv       r0, r0, r1
001101d6  ldr        r1, [pc, #0x24]
001101d8  strb       r0, [r1]
001101da  ldr        r0, [pc, #0x20]
001101dc  ldrb       r0, [r0]
001101de  cbnz       r0, #0x1101e6
001101e0  movs       r0, #1
001101e2  ldr        r1, [pc, #0x18]
001101e4  strb       r0, [r1]
001101e6  ldr        r0, [pc, #0x14]
001101e8  ldrb       r0, [r0]
001101ea  cmp        r5, r0
001101ec  beq        #0x1101f6
001101ee  ldr        r0, [pc, #0xc]
001101f0  ldrb       r0, [r0]
001101f2  bl         #0x110308
001101f6  nop        
001101f8  b          #0x1101aa
001101fa  movs       r0, r0
001101fc  movs       r4, r4
001101fe  movs       r0, r4
00110200  movs       r5, r5
00110202  movs       r0, r4
00110204  movs       r4, r1
00110206  movs       r0, r4
00110208  movs       r0, r3
0011020a  movs       r0, r4
0011020c  movs       r0, r5
0011020e  movs       r0, r4
00110210  movs       r0, r6
00110212  movs       r0, r4
00110214  movs       r4, r6
00110216  movs       r0, r4
00110218  push       {r1, r2, r3, r4, r5, r6, r7, lr}
0011021a  mov        r6, r0
0011021c  mov        r4, r1
0011021e  mov        r7, r2
00110220  ubfx       r0, r4, #0, #9
00110224  cbz        r0, #0x11022a
00110226  movs       r0, #0
00110228  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
0011022a  lsrs       r0, r4, #9
0011022c  str        r0, [sp]
0011022e  addw       r0, r7, #0x1ff
00110232  lsrs       r0, r0, #9
00110234  str        r0, [sp, #4]
00110236  str        r6, [sp, #8]
00110238  movs       r3, #9
0011023a  ldrd       r2, r1, [sp, #4]
0011023e  ldr        r0, [sp]
00110240  bl         #0x1102c4
00110244  mov        r5, r0
00110246  adds       r0, r5, #1
00110248  cbnz       r0, #0x11024e
0011024a  movs       r0, #0
0011024c  b          #0x110228
0011024e  ldr        r1, [pc, #0x10]
00110250  ldr        r0, [sp, #4]
00110252  ldr        r1, [r1]
00110254  add        r0, r1
00110256  ldr        r1, [pc, #8]
00110258  str        r0, [r1]
0011025a  movs       r0, #1
0011025c  b          #0x110228
0011025e  movs       r0, r0
00110260  movs       r0, r5
00110262  movs       r0, r4
00110264  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00110268  mov        r5, r0
0011026a  mov        r6, r1
0011026c  mov        r7, r2
0011026e  mov        r8, r3
00110270  ldr.w      sb, [sp, #0x20]
00110274  movs       r4, #0
00110276  b          #0x110292
00110278  add.w      r1, r4, sb
0011027c  adds       r0, r1, r5
0011027e  movs       r3, #2
00110280  mov        r2, r8
00110282  mov        r1, r7
00110284  bl         #0x1102b2
00110288  cbnz       r0, #0x110290
0011028a  adds       r0, r5, r4
0011028c  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00110290  adds       r4, #0x20
00110292  cmp        r4, r6
00110294  blo        #0x110278
00110296  movs       r0, #0
00110298  b          #0x11028c
0011029a  movs       r0, r0
0011029c  svc        #0xf
0011029e  svc        #0xb
001102a0  svc        #0x41
001102a2  svc        #0x11
001102a4  svc        #6
001102a6  svc        #2
001102a8  svc        #0x41
001102aa  svc        #0x40
001102ac  svc        #0x40
001102ae  svc        #0x42
001102b0  svc        #0x40
001102b2  svc        #0x10
001102b4  svc        #7
001102b6  svc        #9
001102b8  svc        #0xa
001102ba  svc        #8
001102bc  svc        #1
001102be  svc        #0x41
001102c0  svc        #0x43
001102c2  svc        #0x45
001102c4  svc        #0
001102c6  movs       r0, r0
001102c8  push       {r3, r4, r5, lr}
001102ca  mov        r4, r0
001102cc  bl         #0x1104f8
001102d0  ldr        r0, [pc, #0x30]
001102d2  ldr        r0, [r0]
001102d4  ldrb       r0, [r0, #2]
001102d6  cmp        r0, #1
001102d8  bne        #0x1102e2
001102da  mov        r0, sp
001102dc  bl         #0x1104d0
001102e0  nop        
001102e2  ldr        r1, [pc, #0x20]
001102e4  ldr        r1, [r1]
001102e6  ldrb       r0, [r1, #3]
001102e8  movs       r3, #0x19
001102ea  movs       r2, #0
001102ec  mov        r1, r4
001102ee  bl         #0x11029c
001102f2  cbnz       r0, #0x1102fe
001102f4  mov        r0, r4
001102f6  bl         #0x1105ba
001102fa  movs       r0, #1
001102fc  pop        {r3, r4, r5, pc}
001102fe  movs       r0, #0
00110300  b          #0x1102fc
00110302  movs       r0, r0
00110304  lsls       r0, r1, #1
00110306  movs       r0, r4
00110308  push       {r4, lr}
0011030a  sub        sp, #0x18
0011030c  mov        r4, r0
0011030e  movs       r0, #0
00110310  strb.w     r0, [sp, #0x16]
00110314  mov.w      r0, #0x2000
00110318  strh.w     r0, [sp, #0x14]
0011031c  movs       r0, #0x7b
0011031e  strb.w     r0, [sp, #2]
00110322  add.w      r0, r4, r4, lsl #2
00110326  ldr        r1, [pc, #0x34]
00110328  add        r0, r1
0011032a  str        r0, [sp, #4]
0011032c  movs       r3, #3
0011032e  movs       r2, #1
00110330  mov        r1, sp
00110332  add        r0, sp, #0x14
00110334  bl         #0x1102a4
00110338  mov.w      r0, #0x5000
0011033c  strh.w     r0, [sp, #0x14]
00110340  movs       r0, #0x78
00110342  str        r0, [sp, #0x10]
00110344  add.w      r0, r4, r4, lsl #1
00110348  lsls       r0, r0, #2
0011034a  str        r0, [sp, #0xc]
0011034c  movs       r3, #6
0011034e  movs       r2, #1
00110350  add        r1, sp, #0xc
00110352  add        r0, sp, #0x14
00110354  bl         #0x1102a4
00110358  add        sp, #0x18
0011035a  pop        {r4, pc}
0011035c  lsls       r2, r4, #0x17
0011035e  movs       r1, r2
00110360  push       {r3, r4, r5, lr}
00110362  mov        r4, r0
00110364  movs       r3, #0x19
00110366  movs       r2, #0
00110368  mov        r1, sp
0011036a  movs       r0, #4
0011036c  bl         #0x11029c
00110370  cbnz       r0, #0x11038a
00110372  ldr        r0, [sp]
00110374  strb       r0, [r4]
00110376  ldr        r0, [sp]
00110378  lsrs       r0, r0, #8
0011037a  strb       r0, [r4, #2]
0011037c  ldr        r0, [sp]
0011037e  lsrs       r1, r0, #0x10
00110380  strh       r1, [r4, #4]
00110382  mov        r0, r4
00110384  bl         #0x1105c4
00110388  pop        {r3, r4, r5, pc}
0011038a  movs       r0, #0
0011038c  b          #0x110388
0011038e  push       {r1, r2, r3, r4, r5, r6, r7, lr}
00110390  mov        r6, r0
00110392  mov        r4, r1
00110394  mov        r7, r2
00110396  ubfx       r0, r4, #0, #9
0011039a  cbz        r0, #0x1103a0
0011039c  movs       r0, #0
0011039e  pop        {r1, r2, r3, r4, r5, r6, r7, pc}
001103a0  lsrs       r0, r4, #9
001103a2  str        r0, [sp]
001103a4  addw       r0, r7, #0x1ff
001103a8  lsrs       r0, r0, #9
001103aa  str        r0, [sp, #4]
001103ac  str        r6, [sp, #8]
001103ae  movs       r3, #0xb
001103b0  ldrd       r2, r1, [sp, #4]
001103b4  ldr        r0, [sp]
001103b6  bl         #0x1102c4
001103ba  mov        r5, r0
001103bc  adds       r0, r5, #1
001103be  cbnz       r0, #0x1103c4
001103c0  movs       r0, #0
001103c2  b          #0x11039e
001103c4  movs       r0, #1
001103c6  b          #0x11039e
001103c8  push.w     {r3, r4, r5, r6, r7, r8, sb, lr}
001103cc  mov        r6, r0
001103ce  mov        r7, r1
001103d0  mov        r4, r2
001103d2  mov        r5, r3
001103d4  mov.w      r8, #0
001103d8  movs       r0, #0xd
001103da  str        r0, [sp]
001103dc  mov        r3, r7
001103de  mov        r2, r5
001103e0  ldr        r0, [pc, #0x38]
001103e2  ldr        r1, [r4]
001103e4  ldr        r0, [r0]
001103e6  bl         #0x1102a2
001103ea  mov        r5, r0
001103ec  cbnz       r6, #0x1103fe
001103ee  movs       r3, #0
001103f0  mov        r2, r3
001103f2  mov        r1, r3
001103f4  mov        r0, r4
001103f6  bl         #0x11029e
001103fa  mov        r8, r0
001103fc  b          #0x11040a
001103fe  movs       r3, #1
00110400  mov        r1, r5
00110402  ldr        r2, [r4, #0xc]
00110404  ldr        r0, [r4]
00110406  bl         #0x11029e
0011040a  cmp.w      r8, #0
0011040e  beq        #0x110416
00110410  movs       r0, #0
00110412  pop.w      {r3, r4, r5, r6, r7, r8, sb, pc}
00110416  mov        r0, r5
00110418  b          #0x110412
0011041a  movs       r0, r0
0011041c  movs       r0, r0
0011041e  movs       r0, r4
00110420  push       {r4, lr}
00110422  sub        sp, #0x18
00110424  movs       r4, #0
00110426  mov        r0, sp
00110428  bl         #0x110360
0011042c  cmp        r0, #1
0011042e  bne        #0x11044c
00110430  ldrb.w     r0, [sp]
00110434  cbnz       r0, #0x11044c
00110436  ldrb.w     r0, [sp, #2]
0011043a  cmp        r0, #0xc
0011043c  beq        #0x110446
0011043e  ldrb.w     r0, [sp, #2]
00110442  cmp        r0, #0xd
00110444  bne        #0x11044c
00110446  movs       r0, #1
00110448  bl         #0x1105ce
0011044c  movs       r0, #0x64
0011044e  ldr        r1, [pc, #0x68]
00110450  strh       r0, [r1, #6]
00110452  add        r0, sp, #8
00110454  bl         #0x1102c8
00110458  cmp        r0, #1
0011045a  bne        #0x11048e
0011045c  ldr        r0, [sp, #8]
0011045e  cmp        r0, #0xf0
00110460  bne        #0x11046a
00110462  movs       r0, #1
00110464  bl         #0x1104c4
00110468  b          #0x11048e
0011046a  ldr        r0, [sp, #8]
0011046c  cmp        r0, #0xf1
0011046e  bne        #0x110478
00110470  movs       r0, #0
00110472  bl         #0x1104c4
00110476  b          #0x11048e
00110478  ldr        r0, [sp, #8]
0011047a  cmp        r0, #0xb1
0011047c  bne        #0x11048e
0011047e  ldr        r0, [pc, #0x3c]
00110480  ldrb       r0, [r0]
00110482  cmp        r0, #0x80
00110484  bne        #0x11048e
00110486  movw       r0, #0x801c
0011048a  add        sp, #0x18
0011048c  pop        {r4, pc}
0011048e  ldr        r0, [pc, #0x30]
00110490  ldrb       r0, [r0]
00110492  adds       r0, r0, #1
00110494  ldr        r1, [pc, #0x28]
00110496  strb       r0, [r1]
00110498  mov        r0, r1
0011049a  ldrb       r0, [r0]
0011049c  movs       r1, #5
0011049e  sdiv       r2, r0, r1
001104a2  mls        r0, r1, r2, r0
001104a6  cbnz       r0, #0x1104b4
001104a8  movs       r3, #0x31
001104aa  movs       r2, #0
001104ac  mov        r1, r2
001104ae  movs       r0, #1
001104b0  bl         #0x11029c
001104b4  mov        r0, r4
001104b6  b          #0x11048a
001104b8  cmp        r7, #0xde
001104ba  movs       r0, r4
001104bc  movs       r0, r7
001104be  movs       r0, r4
001104c0  movs       r6, r4
001104c2  movs       r0, r4
001104c4  ldr        r1, [pc, #4]
001104c6  strb       r0, [r1, #0xc]
001104c8  bx         lr
001104ca  movs       r0, r0
001104cc  cmp        r7, #0xbc
001104ce  movs       r0, r4
001104d0  push       {r2, r3, r4, lr}
001104d2  mov        r4, r0
001104d4  movs       r0, #0
001104d6  strh       r0, [r4]
001104d8  movs       r3, #0x19
001104da  movs       r2, #0
001104dc  mov        r1, r4
001104de  movs       r0, #3
001104e0  bl         #0x11029c
001104e4  cbnz       r0, #0x1104f2
001104e6  ldrh       r0, [r4]
001104e8  str        r0, [sp]
001104ea  mov        r0, sp
001104ec  bl         #0x1105d8
001104f0  pop        {r2, r3, r4, pc}
001104f2  movs       r0, #0
001104f4  b          #0x1104f0
001104f6  movs       r0, r0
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
0011052c  bl         #0x11029c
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
0011055c  bl         #0x11029c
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
00110586  bl         #0x11029c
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
001105a0  lsls       r4, r1, #1
001105a2  movs       r0, r4
001105a4  cmp        r7, #0xbc
001105a6  movs       r0, r4
001105a8  lsls       r1, r2, #1
001105aa  movs       r0, r4
001105ac  lsls       r0, r2, #1
001105ae  movs       r0, r4
001105b0  movw       ip, #0x1001
001105b4  movt       ip, #0x1802
001105b8  bx         ip
001105ba  movw       ip, #0x1bb1
001105be  movt       ip, #0x18b4
001105c2  bx         ip
001105c4  movw       ip, #0x1a01
001105c8  movt       ip, #0x18b4
001105cc  bx         ip
001105ce  movw       ip, #0x1a01
001105d2  movt       ip, #0x18c8
001105d6  bx         ip
001105d8  movw       ip, #0x1bcd
001105dc  movt       ip, #0x18a4
001105e0  bx         ip
001105e2  movs       r5, #0x30
001105e4  movs       r0, r0
001105e6  adds       r1, #0
001105e8  movs       r5, #0x30
001105ea  movs       r0, r0
001105ec  adds       r0, #0x32
001105ee  movs       r5, r4
001105f0  adds       r3, #0
001105f2  movs       r5, #0x30
001105f4  movs       r0, r0
001105f6  adds       r0, #0x34
001105f8  movs       r5, r4
001105fa  adds       r5, #0
001105fc  movs       r5, #0x30
001105fe  movs       r0, r0
00110600  adds       r0, #0x36
00110602  movs       r5, r4
00110604  adds       r7, #0
00110606  movs       r5, #0x30
00110608  movs       r0, r0
0011060a  adds       r0, #0x38
0011060c  movs       r5, r4
0011060e  subs       r1, #0
00110610  movs       r5, #0x30
00110612  movs       r0, r0
00110614  adds       r0, #0x31
00110616  movs       r5, #0x30
00110618  movs       r0, r0
0011061a  movs       r0, r0
