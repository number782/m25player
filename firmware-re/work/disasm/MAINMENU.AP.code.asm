; MAINMENU.AP  code seg file=0x4800..0x4c48 runtime=0x110000..0x110448 mode=arm32 insns=482 skipped=0
00110000  push       {r4, r5, r6, lr}
00110002  mov        r4, r0
00110004  movs       r5, #0
00110006  ldr        r0, [r4]
00110008  cmp        r0, #0xb1
0011000a  beq        #0x110028
0011000c  cmp.w      r0, #0x102
00110010  beq        #0x110022
00110012  cmp.w      r0, #0x106
00110016  beq        #0x110082
00110018  subw       r0, r0, #0x107
0011001c  cmp        r0, #0
0011001e  bne        #0x11009e
00110020  b          #0x110084
00110022  movw       r5, #0x8015
00110026  b          #0x1100aa
00110028  nop        
0011002a  ldr        r0, [pc, #0x84]
0011002c  ldrb       r0, [r0]
0011002e  cmp        r0, #1
00110030  bne        #0x110080
00110032  ldr        r0, [pc, #0x80]
00110034  ldrb       r0, [r0, #4]
00110036  cmp        r0, #0x10
00110038  bne        #0x110080
0011003a  bl         #0x110238
0011003e  movw       r2, #0x800c
00110042  movs       r1, #2
00110044  lsls       r0, r1, #0xe
00110046  bl         #0x1103f6
0011004a  ldr        r0, [pc, #0x6c]
0011004c  ldrh       r0, [r0]
0011004e  subs       r0, r0, #1
00110050  ldr        r1, [pc, #0x68]
00110052  ldrh       r1, [r1]
00110054  cmp        r0, r1
00110056  bne        #0x11005e
00110058  movs       r0, #0
0011005a  ldr        r1, [pc, #0x60]
0011005c  strh       r0, [r1]
0011005e  ldr        r0, [pc, #0x58]
00110060  ldrh       r0, [r0]
00110062  subs       r0, r0, #1
00110064  ldr        r1, [pc, #0x50]
00110066  strh       r0, [r1]
00110068  ldr        r0, [pc, #0x54]
0011006a  ldrsb.w    r0, [r0]
0011006e  adds       r0, r0, #1
00110070  cbz        r0, #0x11007c
00110072  ldr        r0, [pc, #0x4c]
00110074  ldrsb.w    r0, [r0]
00110078  bl         #0x110400
0011007c  movw       r5, #0x8014
00110080  b          #0x1100aa
00110082  nop        
00110084  ldr        r0, [pc, #0x3c]
00110086  ldrb       r0, [r0]
00110088  cbnz       r0, #0x11008c
0011008a  b          #0x1100aa
0011008c  ldrh       r1, [r4]
0011008e  uxth       r0, r1
00110090  bl         #0x11040a
00110094  mov        r5, r0
00110096  movs       r0, #0
00110098  ldr        r1, [pc, #0x28]
0011009a  strb       r0, [r1]
0011009c  b          #0x1100aa
0011009e  ldrh       r1, [r4]
001100a0  uxth       r0, r1
001100a2  bl         #0x11040a
001100a6  mov        r5, r0
001100a8  nop        
001100aa  nop        
001100ac  mov        r0, r5
001100ae  pop        {r4, r5, r6, pc}
001100b0  cmp        r7, #0xbc
001100b2  movs       r0, r4
001100b4  lsls       r0, r2, #0xc
001100b6  movs       r0, r4
001100b8  movs       r2, r0
001100ba  movs       r0, r4
001100bc  movs       r0, r0
001100be  movs       r0, r4
001100c0  movs       r0, r2
001100c2  movs       r0, r4
001100c4  lsls       r3, r2, #4
001100c6  movs       r0, r4
001100c8  push       {r2, r3, r4, r5, r6, lr}
001100ca  mov        r6, r0
001100cc  movs       r5, #0
001100ce  mvn        r0, #0x2c00
001100d2  add        r0, r6
001100d4  cbz        r0, #0x1100e4
001100d6  cmp        r0, #1
001100d8  beq        #0x110126
001100da  cmp        r0, #2
001100dc  beq        #0x110168
001100de  cmp        r0, #3
001100e0  bne        #0x1101ca
001100e2  b          #0x11020e
001100e4  nop        
001100e6  ldr        r0, [pc, #0x13c]
001100e8  ldrh       r0, [r0]
001100ea  adds       r0, r0, #1
001100ec  ldr        r1, [pc, #0x134]
001100ee  strh       r0, [r1]
001100f0  mov        r0, r1
001100f2  ldrh       r0, [r0]
001100f4  ldr        r1, [pc, #0x130]
001100f6  ldrh       r1, [r1]
001100f8  cmp        r0, r1
001100fa  blt        #0x110102
001100fc  movs       r0, #0
001100fe  ldr        r1, [pc, #0x124]
00110100  strh       r0, [r1]
00110102  ldr        r0, [pc, #0x128]
00110104  ldr        r1, [pc, #0x11c]
00110106  ldrh       r1, [r1]
00110108  ldrh.w     r5, [r0, r1, lsl #1]
0011010c  ldr        r0, [pc, #0x120]
0011010e  ldr        r0, [r0]
00110110  ldrb       r0, [r0, #0x12]
00110112  cmp        r0, #5
00110114  bne        #0x110120
00110116  cmp        r5, #3
00110118  beq        #0x11011e
0011011a  cmp        r5, #2
0011011c  bne        #0x110120
0011011e  b          #0x1100e6
00110120  movw       r4, #0x8501
00110124  b          #0x11021e
00110126  nop        
00110128  ldr        r0, [pc, #0xf8]
0011012a  ldrh       r0, [r0]
0011012c  cbnz       r0, #0x11013a
0011012e  ldr        r0, [pc, #0xf8]
00110130  ldrh       r0, [r0]
00110132  subs       r0, r0, #1
00110134  ldr        r1, [pc, #0xec]
00110136  strh       r0, [r1]
00110138  b          #0x110144
0011013a  ldr        r0, [pc, #0xe8]
0011013c  ldrh       r0, [r0]
0011013e  subs       r0, r0, #1
00110140  ldr        r1, [pc, #0xe0]
00110142  strh       r0, [r1]
00110144  ldr        r0, [pc, #0xe4]
00110146  ldr        r1, [pc, #0xdc]
00110148  ldrh       r1, [r1]
0011014a  ldrh.w     r5, [r0, r1, lsl #1]
0011014e  ldr        r0, [pc, #0xe0]
00110150  ldr        r0, [r0]
00110152  ldrb       r0, [r0, #0x12]
00110154  cmp        r0, #5
00110156  bne        #0x110162
00110158  cmp        r5, #3
0011015a  beq        #0x110160
0011015c  cmp        r5, #2
0011015e  bne        #0x110162
00110160  b          #0x110128
00110162  movw       r4, #0x8502
00110166  b          #0x11021e
00110168  ldr        r0, [pc, #0xc0]
0011016a  ldr        r1, [pc, #0xb8]
0011016c  ldrh       r1, [r1]
0011016e  ldrh.w     r5, [r0, r1, lsl #1]
00110172  nop        
00110174  ldr        r0, [pc, #0xbc]
00110176  ldrb       r0, [r0]
00110178  cmp        r0, #1
0011017a  bne        #0x110184
0011017c  cmp        r5, #2
0011017e  bne        #0x110184
00110180  bl         #0x110238
00110184  ldr        r0, [pc, #0xa4]
00110186  ldr        r1, [pc, #0x9c]
00110188  ldrh       r1, [r1]
0011018a  ldrh.w     r0, [r0, r1, lsl #1]
0011018e  ldr        r1, [pc, #0x9c]
00110190  subs       r1, r1, #6
00110192  strh       r0, [r1, #2]
00110194  movw       r0, #0x201
00110198  str        r0, [sp]
0011019a  nop        
0011019c  ldr        r0, [pc, #0x94]
0011019e  ldrb       r0, [r0, #1]
001101a0  cbz        r0, #0x1101ec
001101a2  ldr        r0, [pc, #0x84]
001101a4  ldrh       r0, [r0]
001101a6  subs       r0, r0, #1
001101a8  ldr        r1, [pc, #0x78]
001101aa  ldrh       r1, [r1]
001101ac  cmp        r0, r1
001101ae  bne        #0x1101ec
001101b0  movs       r0, #0xff
001101b2  ldr        r1, [pc, #0x78]
001101b4  subs       r1, r1, #6
001101b6  strh       r0, [r1, #2]
001101b8  nop        
001101ba  ldr        r0, [pc, #0x78]
001101bc  ldrb       r0, [r0]
001101be  cmp        r0, #1
001101c0  bne        #0x1101cc
001101c2  movs       r0, #0
001101c4  strb.w     r0, [sp, #4]
001101c8  b          #0x1101d2
001101ca  b          #0x110214
001101cc  movs       r0, #8
001101ce  strb.w     r0, [sp, #4]
001101d2  nop        
001101d4  ldr        r0, [pc, #0x5c]
001101d6  ldrb       r0, [r0, #1]
001101d8  cmp        r0, #1
001101da  bne        #0x1101e4
001101dc  movs       r1, #0x10
001101de  strb.w     r1, [sp, #5]
001101e2  b          #0x110200
001101e4  movs       r1, #0x11
001101e6  strb.w     r1, [sp, #5]
001101ea  b          #0x110200
001101ec  ldr        r0, [pc, #0x3c]
001101ee  ldr        r1, [pc, #0x34]
001101f0  ldrh       r1, [r1]
001101f2  ldrb.w     r0, [r0, r1, lsl #1]
001101f6  strb.w     r0, [sp, #4]
001101fa  movs       r1, #1
001101fc  strb.w     r1, [sp, #5]
00110200  mov        r1, sp
00110202  movs       r0, #0xf
00110204  bl         #0x110414
00110208  movw       r4, #0x8015
0011020c  b          #0x11021e
0011020e  movw       r4, #0x8503
00110212  b          #0x11021e
00110214  mov        r0, r6
00110216  bl         #0x11040a
0011021a  mov        r4, r0
0011021c  nop        
0011021e  nop        
00110220  mov        r0, r4
00110222  pop        {r2, r3, r4, r5, r6, pc}
00110224  movs       r0, r0
00110226  movs       r0, r4
00110228  movs       r2, r0
0011022a  movs       r0, r4
0011022c  lsls       r4, r4, #5
0011022e  movs       r0, r4
00110230  cmp        r7, #0x88
00110232  movs       r0, r4
00110234  cmp        r7, #0xbc
00110236  movs       r0, r4
00110238  push       {r2, r3, r4, lr}
0011023a  movs       r4, #1
0011023c  mov.w      r0, #0x204
00110240  str        r0, [sp]
00110242  movs       r0, #0x14
00110244  strb.w     r0, [sp, #4]
00110248  movs       r3, #0
0011024a  mov        r2, r3
0011024c  mov        r1, sp
0011024e  movs       r0, #0xf
00110250  bl         #0x11041e
00110254  mov        r4, r0
00110256  mov        r0, r4
00110258  pop        {r2, r3, r4, pc}
0011025a  movs       r0, r0
0011025c  svc        #0xf
0011025e  svc        #0xb
00110260  svc        #0x41
00110262  svc        #0x11
00110264  svc        #6
00110266  svc        #2
00110268  svc        #0x41
0011026a  svc        #0x40
0011026c  svc        #0x40
0011026e  svc        #0x42
00110270  svc        #0x40
00110272  svc        #0x10
00110274  svc        #7
00110276  svc        #9
00110278  svc        #0xa
0011027a  svc        #8
0011027c  svc        #1
0011027e  svc        #0x41
00110280  svc        #0x43
00110282  svc        #0x45
00110284  svc        #0
00110286  movs       r0, r0
00110288  push       {r3, r4, r5, lr}
0011028a  mov        r4, r0
0011028c  bl         #0x11031c
00110290  ldr        r0, [pc, #0x30]
00110292  ldr        r0, [r0]
00110294  ldrb       r0, [r0, #2]
00110296  cmp        r0, #1
00110298  bne        #0x1102a2
0011029a  mov        r0, sp
0011029c  bl         #0x1102f6
001102a0  nop        
001102a2  ldr        r1, [pc, #0x20]
001102a4  ldr        r1, [r1]
001102a6  ldrb       r0, [r1, #3]
001102a8  movs       r3, #0x19
001102aa  movs       r2, #0
001102ac  mov        r1, r4
001102ae  bl         #0x11025c
001102b2  cbnz       r0, #0x1102be
001102b4  mov        r0, r4
001102b6  bl         #0x110428
001102ba  movs       r0, #1
001102bc  pop        {r3, r4, r5, pc}
001102be  movs       r0, #0
001102c0  b          #0x1102bc
001102c2  movs       r0, r0
001102c4  lsls       r4, r4, #2
001102c6  movs       r0, r4
001102c8  push       {r3, r4, r5, lr}
001102ca  mov        r4, r0
001102cc  movs       r3, #0x19
001102ce  movs       r2, #0
001102d0  mov        r1, sp
001102d2  movs       r0, #4
001102d4  bl         #0x11025c
001102d8  cbnz       r0, #0x1102f2
001102da  ldr        r0, [sp]
001102dc  strb       r0, [r4]
001102de  ldr        r0, [sp]
001102e0  lsrs       r0, r0, #8
001102e2  strb       r0, [r4, #2]
001102e4  ldr        r0, [sp]
001102e6  lsrs       r1, r0, #0x10
001102e8  strh       r1, [r4, #4]
001102ea  mov        r0, r4
001102ec  bl         #0x110432
001102f0  pop        {r3, r4, r5, pc}
001102f2  movs       r0, #0
001102f4  b          #0x1102f0
001102f6  push       {r2, r3, r4, lr}
001102f8  mov        r4, r0
001102fa  movs       r0, #0
001102fc  strh       r0, [r4]
001102fe  movs       r3, #0x19
00110300  movs       r2, #0
00110302  mov        r1, r4
00110304  movs       r0, #3
00110306  bl         #0x11025c
0011030a  cbnz       r0, #0x110318
0011030c  ldrh       r0, [r4]
0011030e  str        r0, [sp]
00110310  mov        r0, sp
00110312  bl         #0x11043c
00110316  pop        {r2, r3, r4, pc}
00110318  movs       r0, #0
0011031a  b          #0x110316
0011031c  push       {r4, r5, r6, lr}
0011031e  movs       r6, #0
00110320  b          #0x1103b8
00110322  ldr        r0, [pc, #0xa0]
00110324  ldr        r0, [r0]
00110326  add.w      r4, r0, r6, lsl #4
0011032a  ldrb       r0, [r4, #1]
0011032c  cmp        r0, #1
0011032e  beq        #0x110338
00110330  ldr        r0, [pc, #0x94]
00110332  ldrb       r0, [r0, #8]
00110334  cmp        r0, #2
00110336  beq        #0x1103b4
00110338  ldrb       r0, [r4, #5]
0011033a  ldr        r1, [pc, #0x90]
0011033c  ldrb       r1, [r1]
0011033e  cmp        r0, r1
00110340  beq        #0x110348
00110342  ldrb       r0, [r4, #5]
00110344  cmp        r0, #0xff
00110346  bne        #0x1103b4
00110348  movs       r3, #0x1c
0011034a  movs       r2, #0
0011034c  mov        r1, r2
0011034e  mov        r0, r2
00110350  bl         #0x11025c
00110354  mov        r5, r0
00110356  ldr        r0, [r4, #8]
00110358  cmp        r0, r5
0011035a  bhi        #0x110398
0011035c  ldrb       r0, [r4]
0011035e  cbnz       r0, #0x110398
00110360  ldr        r0, [r4, #0xc]
00110362  cbz        r0, #0x110398
00110364  ldrh       r0, [r4, #2]
00110366  ldr        r1, [r4, #8]
00110368  subs       r1, r5, r1
0011036a  cmp        r0, r1
0011036c  bls        #0x110378
0011036e  ldrh       r1, [r4, #2]
00110370  ldr        r0, [r4, #8]
00110372  add        r0, r1
00110374  str        r0, [r4, #8]
00110376  b          #0x11038a
00110378  movs       r3, #0x1c
0011037a  movs       r2, #0
0011037c  mov        r1, r2
0011037e  mov        r0, r2
00110380  bl         #0x11025c
00110384  ldrh       r1, [r4, #2]
00110386  add        r0, r1
00110388  str        r0, [r4, #8]
0011038a  ldrb       r0, [r4, #4]
0011038c  cmp        r0, #1
0011038e  bne        #0x110394
00110390  movs       r0, #2
00110392  strb       r0, [r4]
00110394  ldr        r0, [r4, #0xc]
00110396  blx        r0
00110398  ldrh       r1, [r4, #2]
0011039a  ldr        r0, [r4, #8]
0011039c  subs       r0, r0, r1
0011039e  cmp        r0, r5
001103a0  blo        #0x1103b4
001103a2  movs       r3, #0x1c
001103a4  movs       r2, #0
001103a6  mov        r1, r2
001103a8  mov        r0, r2
001103aa  bl         #0x11025c
001103ae  ldrh       r1, [r4, #2]
001103b0  add        r0, r1
001103b2  str        r0, [r4, #8]
001103b4  adds       r0, r6, #1
001103b6  sxtb       r6, r0
001103b8  ldr        r0, [pc, #0x14]
001103ba  ldrb       r0, [r0]
001103bc  cmp        r6, r0
001103be  blt        #0x110322
001103c0  pop        {r4, r5, r6, pc}
001103c2  movs       r0, r0
001103c4  lsls       r0, r5, #2
001103c6  movs       r0, r4
001103c8  cmp        r7, #0xbc
001103ca  movs       r0, r4
001103cc  lsls       r5, r5, #2
001103ce  movs       r0, r4
001103d0  lsls       r4, r5, #2
001103d2  movs       r0, r4
001103d4  push       {r0, r1, r2, r3, r4, r5, r6, lr}
001103d6  mov        r4, r0
001103d8  movs       r5, #1
001103da  str        r4, [sp, #4]
001103dc  movw       r0, #0x302
001103e0  str        r0, [sp, #8]
001103e2  movs       r3, #0
001103e4  mov        r2, sp
001103e6  add        r1, sp, #8
001103e8  movs       r0, #0x14
001103ea  bl         #0x11041e
001103ee  mov        r5, r0
001103f0  mov        r0, r5
001103f2  add        sp, #0x10
001103f4  pop        {r4, r5, r6, pc}
001103f6  movw       ip, #0x1b59
001103fa  movt       ip, #0x18d6
001103fe  bx         ip
00110400  movw       ip, #0x1af9
00110404  movt       ip, #0x18a2
00110408  bx         ip
0011040a  movw       ip, #0x1a01
0011040e  movt       ip, #0x18de
00110412  bx         ip
00110414  movw       ip, #0x1b01
00110418  movt       ip, #0x18a4
0011041c  bx         ip
0011041e  movw       ip, #0x1b3d
00110422  movt       ip, #0x18a4
00110426  bx         ip
00110428  movw       ip, #0x1c25
0011042c  movt       ip, #0x18b4
00110430  bx         ip
00110432  movw       ip, #0x1a01
00110436  movt       ip, #0x18b4
0011043a  bx         ip
0011043c  movw       ip, #0x1a6d
00110440  movt       ip, #0x18a4
00110444  bx         ip
00110446  movs       r0, r0
