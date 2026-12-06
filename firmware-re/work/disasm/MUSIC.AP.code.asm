; MUSIC.AP  code seg file=0x2800..0x2e3c runtime=0x110000..0x11063c mode=arm32 insns=695 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x11023e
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
00110030  bl         #0x110228
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x11023e
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x11023e
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110228
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  lsls       r0, r2, #1
0011006e  movs       r0, r4
00110070  lsls       r4, r2, #1
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x1105ea
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x11023e
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  ldr        r0, [pc, #0x84]
00110096  ldrb       r0, [r0]
00110098  adds       r0, r0, #1
0011009a  ldr        r1, [pc, #0x80]
0011009c  strb       r0, [r1]
0011009e  movs       r0, #1
001100a0  ldr        r1, [pc, #0x7c]
001100a2  strb       r0, [r1]
001100a4  ldr        r0, [pc, #0x74]
001100a6  ldrb       r0, [r0]
001100a8  cmp        r0, #4
001100aa  bne        #0x11011a
001100ac  movs       r0, #0
001100ae  ldr        r1, [pc, #0x6c]
001100b0  strb       r0, [r1]
001100b2  ldr        r0, [pc, #0x70]
001100b4  ldr        r0, [r0]
001100b6  orr        r0, r0, #0x80
001100ba  ldr        r1, [pc, #0x68]
001100bc  str        r0, [r1]
001100be  mov        r0, r1
001100c0  ldr        r0, [r0]
001100c2  orr        r0, r0, #0x400
001100c6  str        r0, [r1]
001100c8  ldr        r0, [pc, #0x5c]
001100ca  ldrb       r0, [r0]
001100cc  cbz        r0, #0x1100e6
001100ce  ldr        r0, [pc, #0x58]
001100d0  ldrb       r0, [r0]
001100d2  cmp        r0, #1
001100d4  beq        #0x1100e6
001100d6  ldr        r0, [pc, #0x54]
001100d8  ldrb       r0, [r0]
001100da  cbz        r0, #0x1100e6
001100dc  mov        r0, r1
001100de  ldr        r0, [r0]
001100e0  orr        r0, r0, #0x10
001100e4  str        r0, [r1]
001100e6  ldr        r0, [pc, #0x40]
001100e8  ldrb       r0, [r0, #1]
001100ea  cbz        r0, #0x110108
001100ec  ldr        r0, [pc, #0x34]
001100ee  ldr        r0, [r0]
001100f0  orr        r0, r0, #0x20
001100f4  ldr        r1, [pc, #0x2c]
001100f6  str        r0, [r1]
001100f8  ldr        r0, [pc, #0x34]
001100fa  ldrb       r0, [r0]
001100fc  cbnz       r0, #0x110102
001100fe  movs       r0, #1
00110100  b          #0x110104
00110102  movs       r0, #0
00110104  ldr        r1, [pc, #0x28]
00110106  strb       r0, [r1]
00110108  ldr        r0, [pc, #0x1c]
0011010a  ldrb       r0, [r0]
0011010c  cmp        r0, #4
0011010e  bne        #0x11011a
00110110  ldr        r0, [pc, #0x20]
00110112  ldrb       r0, [r0]
00110114  adds       r0, r0, #1
00110116  ldr        r1, [pc, #0x1c]
00110118  strb       r0, [r1]
0011011a  bx         lr
0011011c  movs       r1, r5
0011011e  movs       r0, r4
00110120  movs       r0, r5
00110122  movs       r0, r4
00110124  movs       r4, r3
00110126  movs       r0, r4
00110128  movs       r4, r4
0011012a  movs       r0, r4
0011012c  movs       r6, r0
0011012e  movs       r0, r4
00110130  movs       r4, r1
00110132  movs       r0, r4
00110134  movs       r4, r7
00110136  movs       r0, r4
00110138  push       {r4, lr}
0011013a  mov        r4, r0
0011013c  movw       r2, #0x302
00110140  mov        r1, r4
00110142  movs       r0, #0
00110144  bl         #0x110294
00110148  pop        {r4, pc}
0011014a  push       {r4, lr}
0011014c  mov        r4, r0
0011014e  movw       r2, #0x32b
00110152  mov        r1, r4
00110154  movs       r0, #0
00110156  bl         #0x110294
0011015a  pop        {r4, pc}
0011015c  push       {r4, lr}
0011015e  mov        r4, r0
00110160  movw       r2, #0x32e
00110164  mov        r1, r4
00110166  movs       r0, #0
00110168  bl         #0x110294
0011016c  pop        {r4, pc}
0011016e  movs       r0, r0
00110170  push       {r4, r5, r6, lr}
00110172  ldr        r0, [pc, #0x4c]
00110174  ldrb       r0, [r0]
00110176  cmp        r0, #1
00110178  bne        #0x11019a
0011017a  ldr        r0, [pc, #0x48]
0011017c  ldrb       r0, [r0, #0xc]
0011017e  cmp        r0, #1
00110180  bne        #0x11019a
00110182  ldr        r0, [pc, #0x44]
00110184  ldrb       r0, [r0, #3]
00110186  cbnz       r0, #0x11019a
00110188  mov.w      r4, #0x328
0011018c  ldr        r0, [pc, #0x3c]
0011018e  ldr        r0, [r0]
00110190  orr        r0, r0, #4
00110194  ldr        r1, [pc, #0x34]
00110196  str        r0, [r1]
00110198  b          #0x1101ae
0011019a  movw       r4, #0x31b
0011019e  ldr        r0, [pc, #0x2c]
001101a0  ldr        r0, [r0]
001101a2  orr        r0, r0, #0xce0
001101a6  orr        r0, r0, #0xc
001101aa  ldr        r1, [pc, #0x20]
001101ac  str        r0, [r1]
001101ae  mov        r2, r4
001101b0  movs       r1, #0
001101b2  mov        r0, r1
001101b4  bl         #0x110294
001101b8  mov        r5, r0
001101ba  mov        r0, r5
001101bc  pop        {r4, r5, r6, pc}
001101be  movs       r0, r0
001101c0  movs       r3, r1
001101c2  movs       r0, r4
001101c4  lsls       r0, r2, #0x11
001101c6  movs       r0, r4
001101c8  movs       r4, r4
001101ca  movs       r0, r4
001101cc  movs       r4, r3
001101ce  movs       r0, r4
001101d0  movs       r0, #1
001101d2  ldr        r1, [pc, #4]
001101d4  strb       r0, [r1]
001101d6  bx         lr
001101d8  lsls       r0, r0, #1
001101da  movs       r0, r4
001101dc  push       {r0, r1, r2, r3, r4, lr}
001101de  movw       r4, #0x8013
001101e2  mov        r0, sp
001101e4  bl         #0x110254
001101e8  cmp        r0, #1
001101ea  bne        #0x1101f4
001101ec  mov        r0, sp
001101ee  bl         #0x1105f4
001101f2  mov        r4, r0
001101f4  mov        r0, r4
001101f6  add        sp, #0x10
001101f8  pop        {r4, pc}
001101fa  push       {r3, r4, r5, lr}
001101fc  mov        r4, r0
001101fe  movs       r3, #0x19
00110200  movs       r2, #0
00110202  mov        r1, sp
00110204  movs       r0, #4
00110206  bl         #0x110228
0011020a  cbnz       r0, #0x110224
0011020c  ldr        r0, [sp]
0011020e  strb       r0, [r4]
00110210  ldr        r0, [sp]
00110212  lsrs       r0, r0, #8
00110214  strb       r0, [r4, #2]
00110216  ldr        r0, [sp]
00110218  lsrs       r1, r0, #0x10
0011021a  strh       r1, [r4, #4]
0011021c  mov        r0, r4
0011021e  bl         #0x1105fe
00110222  pop        {r3, r4, r5, pc}
00110224  movs       r0, #0
00110226  b          #0x110222
00110228  svc        #0xf
0011022a  svc        #0xb
0011022c  svc        #0x41
0011022e  svc        #0x11
00110230  svc        #6
00110232  svc        #2
00110234  svc        #0x41
00110236  svc        #0x40
00110238  svc        #0x40
0011023a  svc        #0x42
0011023c  svc        #0x40
0011023e  svc        #0x10
00110240  svc        #7
00110242  svc        #9
00110244  svc        #0xa
00110246  svc        #8
00110248  svc        #1
0011024a  svc        #0x41
0011024c  svc        #0x43
0011024e  svc        #0x45
00110250  svc        #0
00110252  movs       r0, r0
00110254  push       {r3, r4, r5, lr}
00110256  mov        r4, r0
00110258  bl         #0x1104f0
0011025c  ldr        r0, [pc, #0x30]
0011025e  ldr        r0, [r0]
00110260  ldrb       r0, [r0, #2]
00110262  cmp        r0, #1
00110264  bne        #0x11026e
00110266  mov        r0, sp
00110268  bl         #0x1104c8
0011026c  nop        
0011026e  ldr        r1, [pc, #0x20]
00110270  ldr        r1, [r1]
00110272  ldrb       r0, [r1, #3]
00110274  movs       r3, #0x19
00110276  movs       r2, #0
00110278  mov        r1, r4
0011027a  bl         #0x110228
0011027e  cbnz       r0, #0x11028a
00110280  mov        r0, r4
00110282  bl         #0x110608
00110286  movs       r0, #1
00110288  pop        {r3, r4, r5, pc}
0011028a  movs       r0, #0
0011028c  b          #0x110288
0011028e  movs       r0, r0
00110290  lsls       r4, r5, #4
00110292  movs       r0, r4
00110294  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
00110298  mov        r4, r0
0011029a  mov        r5, r1
0011029c  mov        r6, r2
0011029e  movs       r7, #1
001102a0  str        r4, [sp, #0xc]
001102a2  str        r5, [sp, #4]
001102a4  str        r6, [sp, #8]
001102a6  movs       r3, #0
001102a8  mov        r2, sp
001102aa  add        r1, sp, #8
001102ac  movs       r0, #0x14
001102ae  bl         #0x110612
001102b2  mov        r7, r0
001102b4  ldrb.w     r0, [sp]
001102b8  cmp        r0, #2
001102ba  bne        #0x1102be
001102bc  movs       r7, #0
001102be  mov        r0, r7
001102c0  add        sp, #0x10
001102c2  pop.w      {r4, r5, r6, r7, r8, pc}
001102c6  movs       r0, r0
001102c8  push       {r4, lr}
001102ca  sub        sp, #0x18
001102cc  mov.w      r0, #0x2000
001102d0  strh.w     r0, [sp, #8]
001102d4  movs       r0, #0
001102d6  strb.w     r0, [sp, #0xa]
001102da  movw       r0, #0x1005
001102de  strh.w     r0, [sp, #4]
001102e2  movs       r0, #0
001102e4  strb.w     r0, [sp, #6]
001102e8  ldr        r0, [pc, #0x38]
001102ea  ldrb       r0, [r0, #3]
001102ec  strb.w     r0, [sp, #0xf]
001102f0  ldr        r0, [pc, #0x30]
001102f2  ldrb       r0, [r0, #1]
001102f4  strb.w     r0, [sp, #0xc]
001102f8  ldr        r0, [pc, #0x28]
001102fa  ldrb       r0, [r0, #2]
001102fc  strb.w     r0, [sp, #0xd]
00110300  ldr        r0, [pc, #0x20]
00110302  ldrb       r0, [r0]
00110304  strb.w     r0, [sp, #0xe]
00110308  add        r0, sp, #8
0011030a  str        r0, [sp, #0x10]
0011030c  add        r0, sp, #4
0011030e  str        r0, [sp, #0x14]
00110310  movs       r3, #0xf
00110312  movs       r2, #0
00110314  add        r1, sp, #0xc
00110316  ldr        r0, [pc, #0x10]
00110318  bl         #0x110230
0011031c  uxtb       r4, r0
0011031e  mov        r0, r4
00110320  add        sp, #0x18
00110322  pop        {r4, pc}
00110324  movs       r6, r2
00110326  movs       r0, r4
00110328  lsls       r0, r2, #0xa
0011032a  movs       r0, r4
0011032c  push       {r4, lr}
0011032e  ldr        r0, [pc, #0xf4]
00110330  ldrb       r0, [r0]
00110332  cmp        r0, #1
00110334  beq        #0x11033c
00110336  cmp        r0, #2
00110338  bne        #0x11041c
0011033a  b          #0x1103b2
0011033c  ldr        r0, [pc, #0xe8]
0011033e  ldrb       r0, [r0, #2]
00110340  cmp        r0, #1
00110342  bne        #0x11037a
00110344  movs       r0, #0
00110346  ldr        r1, [pc, #0xe0]
00110348  strb       r0, [r1, #2]
0011034a  ldr        r0, [pc, #0xe0]
0011034c  ldr        r0, [r0]
0011034e  ldrb       r0, [r0, #0xc]
00110350  cmp        r0, #0x17
00110352  beq        #0x11035e
00110354  ldr        r0, [pc, #0xd4]
00110356  ldr        r0, [r0]
00110358  ldrb       r0, [r0, #0xc]
0011035a  cmp        r0, #0x18
0011035c  bne        #0x11036e
0011035e  mov.w      r1, #0x3e8
00110362  ldr        r0, [pc, #0xcc]
00110364  ldrsb.w    r0, [r0]
00110368  bl         #0x11061c
0011036c  b          #0x11037a
0011036e  movs       r1, #0x50
00110370  ldr        r0, [pc, #0xbc]
00110372  ldrsb.w    r0, [r0]
00110376  bl         #0x11061c
0011037a  bl         #0x1102c8
0011037e  cbnz       r0, #0x1103aa
00110380  ldr        r0, [pc, #0xa4]
00110382  ldrb       r0, [r0, #1]
00110384  cmp        r0, #1
00110386  bne        #0x110394
00110388  movs       r0, #0
0011038a  ldr        r1, [pc, #0x9c]
0011038c  strb       r0, [r1, #1]
0011038e  movs       r0, #1
00110390  strb       r0, [r1, #3]
00110392  b          #0x1103b0
00110394  movw       r1, #0xbb8
00110398  ldr        r0, [pc, #0x94]
0011039a  ldrsb.w    r0, [r0]
0011039e  bl         #0x11061c
001103a2  movs       r0, #2
001103a4  ldr        r1, [pc, #0x7c]
001103a6  strb       r0, [r1]
001103a8  b          #0x1103b0
001103aa  movs       r0, #0
001103ac  ldr        r1, [pc, #0x78]
001103ae  strb       r0, [r1, #1]
001103b0  b          #0x11041e
001103b2  ldr        r0, [pc, #0x74]
001103b4  ldrb       r0, [r0, #3]
001103b6  cmp        r0, #1
001103b8  bne        #0x1103dc
001103ba  ldr        r0, [pc, #0x6c]
001103bc  ldrb       r0, [r0]
001103be  adds       r0, r0, #1
001103c0  ldr        r1, [pc, #0x64]
001103c2  strb       r0, [r1]
001103c4  mov        r0, r1
001103c6  ldrb       r0, [r0]
001103c8  cmp        r0, #2
001103ca  ble        #0x1103d0
001103cc  movs       r0, #0
001103ce  strb       r0, [r1]
001103d0  movs       r0, #0
001103d2  ldr        r1, [pc, #0x54]
001103d4  strb       r0, [r1, #3]
001103d6  movs       r0, #1
001103d8  strb       r0, [r1, #1]
001103da  b          #0x1103e2
001103dc  movs       r0, #1
001103de  ldr        r1, [pc, #0x48]
001103e0  strb       r0, [r1, #3]
001103e2  ldr        r0, [pc, #0x48]
001103e4  ldr        r0, [r0]
001103e6  ldrb       r0, [r0, #0xc]
001103e8  cmp        r0, #0x17
001103ea  beq        #0x1103f6
001103ec  ldr        r0, [pc, #0x3c]
001103ee  ldr        r0, [r0]
001103f0  ldrb       r0, [r0, #0xc]
001103f2  cmp        r0, #0x18
001103f4  bne        #0x110406
001103f6  mov.w      r1, #0x3e8
001103fa  ldr        r0, [pc, #0x34]
001103fc  ldrsb.w    r0, [r0]
00110400  bl         #0x11061c
00110404  b          #0x110412
00110406  movs       r1, #0x50
00110408  ldr        r0, [pc, #0x24]
0011040a  ldrsb.w    r0, [r0]
0011040e  bl         #0x11061c
00110412  movs       r0, #1
00110414  ldr        r1, [pc, #0xc]
00110416  strb       r0, [r1]
00110418  b          #0x11041e
0011041a  b          #0x11041c
0011041c  nop        
0011041e  nop        
00110420  pop        {r4, pc}
00110422  movs       r0, r0
00110424  movs       r0, r1
00110426  movs       r0, r4
00110428  movs       r6, r2
0011042a  movs       r0, r4
0011042c  cmp        r7, #0x88
0011042e  movs       r0, r4
00110430  movs       r1, r1
00110432  movs       r0, r4
00110434  push       {r4, lr}
00110436  mov        r4, r0
00110438  movw       r2, #0x32d
0011043c  mov        r1, r4
0011043e  movs       r0, #0
00110440  bl         #0x110294
00110444  pop        {r4, pc}
00110446  push       {r4, lr}
00110448  mov        r4, r0
0011044a  movw       r2, #0x32f
0011044e  mov        r1, r4
00110450  movs       r0, #0
00110452  bl         #0x110294
00110456  pop        {r4, pc}
00110458  push       {r4, lr}
0011045a  movw       r2, #0x313
0011045e  movs       r1, #0
00110460  mov        r0, r1
00110462  bl         #0x110294
00110466  pop        {r4, pc}
00110468  push       {r4, r5, r6, lr}
0011046a  ldr        r0, [pc, #0x4c]
0011046c  ldrb       r0, [r0]
0011046e  cmp        r0, #1
00110470  bne        #0x110492
00110472  ldr        r0, [pc, #0x48]
00110474  ldrb       r0, [r0, #0xc]
00110476  cmp        r0, #1
00110478  bne        #0x110492
0011047a  ldr        r0, [pc, #0x44]
0011047c  ldrb       r0, [r0, #3]
0011047e  cbnz       r0, #0x110492
00110480  movw       r4, #0x327
00110484  ldr        r0, [pc, #0x3c]
00110486  ldr        r0, [r0]
00110488  orr        r0, r0, #4
0011048c  ldr        r1, [pc, #0x34]
0011048e  str        r0, [r1]
00110490  b          #0x1104a6
00110492  movw       r4, #0x31a
00110496  ldr        r0, [pc, #0x2c]
00110498  ldr        r0, [r0]
0011049a  orr        r0, r0, #0xce0
0011049e  orr        r0, r0, #0xc
001104a2  ldr        r1, [pc, #0x20]
001104a4  str        r0, [r1]
001104a6  mov        r2, r4
001104a8  movs       r1, #0
001104aa  mov        r0, r1
001104ac  bl         #0x110294
001104b0  mov        r5, r0
001104b2  mov        r0, r5
001104b4  pop        {r4, r5, r6, pc}
001104b6  movs       r0, r0
001104b8  movs       r3, r1
001104ba  movs       r0, r4
001104bc  lsls       r0, r2, #0x11
001104be  movs       r0, r4
001104c0  movs       r4, r4
001104c2  movs       r0, r4
001104c4  movs       r4, r3
001104c6  movs       r0, r4
001104c8  push       {r2, r3, r4, lr}
001104ca  mov        r4, r0
001104cc  movs       r0, #0
001104ce  strh       r0, [r4]
001104d0  movs       r3, #0x19
001104d2  movs       r2, #0
001104d4  mov        r1, r4
001104d6  movs       r0, #3
001104d8  bl         #0x110228
001104dc  cbnz       r0, #0x1104ea
001104de  ldrh       r0, [r4]
001104e0  str        r0, [sp]
001104e2  mov        r0, sp
001104e4  bl         #0x110626
001104e8  pop        {r2, r3, r4, pc}
001104ea  movs       r0, #0
001104ec  b          #0x1104e8
001104ee  movs       r0, r0
001104f0  push       {r4, r5, r6, lr}
001104f2  movs       r6, #0
001104f4  b          #0x11058c
001104f6  ldr        r0, [pc, #0xa0]
001104f8  ldr        r0, [r0]
001104fa  add.w      r4, r0, r6, lsl #4
001104fe  ldrb       r0, [r4, #1]
00110500  cmp        r0, #1
00110502  beq        #0x11050c
00110504  ldr        r0, [pc, #0x94]
00110506  ldrb       r0, [r0, #8]
00110508  cmp        r0, #2
0011050a  beq        #0x110588
0011050c  ldrb       r0, [r4, #5]
0011050e  ldr        r1, [pc, #0x90]
00110510  ldrb       r1, [r1]
00110512  cmp        r0, r1
00110514  beq        #0x11051c
00110516  ldrb       r0, [r4, #5]
00110518  cmp        r0, #0xff
0011051a  bne        #0x110588
0011051c  movs       r3, #0x1c
0011051e  movs       r2, #0
00110520  mov        r1, r2
00110522  mov        r0, r2
00110524  bl         #0x110228
00110528  mov        r5, r0
0011052a  ldr        r0, [r4, #8]
0011052c  cmp        r0, r5
0011052e  bhi        #0x11056c
00110530  ldrb       r0, [r4]
00110532  cbnz       r0, #0x11056c
00110534  ldr        r0, [r4, #0xc]
00110536  cbz        r0, #0x11056c
00110538  ldrh       r0, [r4, #2]
0011053a  ldr        r1, [r4, #8]
0011053c  subs       r1, r5, r1
0011053e  cmp        r0, r1
00110540  bls        #0x11054c
00110542  ldrh       r1, [r4, #2]
00110544  ldr        r0, [r4, #8]
00110546  add        r0, r1
00110548  str        r0, [r4, #8]
0011054a  b          #0x11055e
0011054c  movs       r3, #0x1c
0011054e  movs       r2, #0
00110550  mov        r1, r2
00110552  mov        r0, r2
00110554  bl         #0x110228
00110558  ldrh       r1, [r4, #2]
0011055a  add        r0, r1
0011055c  str        r0, [r4, #8]
0011055e  ldrb       r0, [r4, #4]
00110560  cmp        r0, #1
00110562  bne        #0x110568
00110564  movs       r0, #2
00110566  strb       r0, [r4]
00110568  ldr        r0, [r4, #0xc]
0011056a  blx        r0
0011056c  ldrh       r1, [r4, #2]
0011056e  ldr        r0, [r4, #8]
00110570  subs       r0, r0, r1
00110572  cmp        r0, r5
00110574  blo        #0x110588
00110576  movs       r3, #0x1c
00110578  movs       r2, #0
0011057a  mov        r1, r2
0011057c  mov        r0, r2
0011057e  bl         #0x110228
00110582  ldrh       r1, [r4, #2]
00110584  add        r0, r1
00110586  str        r0, [r4, #8]
00110588  adds       r0, r6, #1
0011058a  sxtb       r6, r0
0011058c  ldr        r0, [pc, #0x14]
0011058e  ldrb       r0, [r0]
00110590  cmp        r6, r0
00110592  blt        #0x1104f6
00110594  pop        {r4, r5, r6, pc}
00110596  movs       r0, r0
00110598  lsls       r0, r6, #4
0011059a  movs       r0, r4
0011059c  cmp        r7, #0xbc
0011059e  movs       r0, r4
001105a0  lsls       r5, r6, #4
001105a2  movs       r0, r4
001105a4  lsls       r4, r6, #4
001105a6  movs       r0, r4
001105a8  push       {r4, lr}
001105aa  mov        r4, r0
001105ac  ldrb       r0, [r4, #4]
001105ae  cmp        r0, #0x10
001105b0  bne        #0x1105ca
001105b2  movs       r3, #7
001105b4  movs       r2, #0
001105b6  mov        r1, r2
001105b8  movs       r0, #1
001105ba  bl         #0x110228
001105be  adds       r0, r0, #1
001105c0  cbnz       r0, #0x1105ca
001105c2  bl         #0x110630
001105c6  movs       r0, #0
001105c8  pop        {r4, pc}
001105ca  mov.w      r2, #0x318
001105ce  movs       r1, #0
001105d0  mov        r0, r4
001105d2  bl         #0x110294
001105d6  b          #0x1105c8
001105d8  push       {r4, lr}
001105da  mov        r4, r0
001105dc  mov.w      r2, #0x330
001105e0  mov        r1, r4
001105e2  movs       r0, #0
001105e4  bl         #0x110294
001105e8  pop        {r4, pc}
001105ea  movw       ip, #0x1001
001105ee  movt       ip, #0x1802
001105f2  bx         ip
001105f4  movw       ip, #0x12e1
001105f8  movt       ip, #0x1834
001105fc  bx         ip
001105fe  movw       ip, #0x1a01
00110602  movt       ip, #0x18b4
00110606  bx         ip
00110608  movw       ip, #0x1c25
0011060c  movt       ip, #0x18b4
00110610  bx         ip
00110612  movw       ip, #0x1b3d
00110616  movt       ip, #0x18a4
0011061a  bx         ip
0011061c  movw       ip, #0x1b25
00110620  movt       ip, #0x18a2
00110624  bx         ip
00110626  movw       ip, #0x1a6d
0011062a  movt       ip, #0x18a4
0011062e  bx         ip
00110630  movw       ip, #0x1161
00110634  movt       ip, #0x1834
00110638  bx         ip
0011063a  movs       r0, r0
