; RADIO.AP  code seg file=0x2800..0x2e10 runtime=0x110000..0x110610 mode=arm32 insns=670 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x1102be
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
00110030  bl         #0x1102a8
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x1102be
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x1102be
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x1102a8
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  lsls       r0, r1, #1
0011006e  movs       r0, r4
00110070  lsls       r4, r1, #1
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x11057c
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x1102be
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r4, r5, r6, lr}
00110096  mov        r4, r0
00110098  movs       r6, #0
0011009a  ldr        r0, [r4]
0011009c  cmp.w      r0, #0x102
001100a0  beq        #0x1100aa
001100a2  subw       r0, r0, #0x103
001100a6  cbnz       r0, #0x1100e0
001100a8  b          #0x1100b0
001100aa  movw       r6, #0x8015
001100ae  b          #0x110102
001100b0  ldr        r0, [pc, #0x54]
001100b2  ldrb       r0, [r0]
001100b4  cmp        r0, #1
001100b6  bne        #0x1100c2
001100b8  bl         #0x110586
001100bc  movs       r0, #0
001100be  ldr        r1, [pc, #0x48]
001100c0  strb       r0, [r1]
001100c2  nop        
001100c4  ldr        r0, [pc, #0x44]
001100c6  ldrb       r5, [r0]
001100c8  nop        
001100ca  cmp        r5, #1
001100cc  bne        #0x1100d4
001100ce  movw       r6, #0x8007
001100d2  b          #0x1100de
001100d4  movs       r0, #0
001100d6  ldr        r1, [pc, #0x38]
001100d8  strb       r0, [r1]
001100da  movw       r6, #0x8905
001100de  b          #0x110102
001100e0  ldrh       r1, [r4]
001100e2  uxth       r0, r1
001100e4  bl         #0x110590
001100e8  mov        r6, r0
001100ea  movw       r0, #0x8c09
001100ee  cmp        r6, r0
001100f0  bne        #0x110100
001100f2  movs       r0, #1
001100f4  ldr        r1, [pc, #0x1c]
001100f6  strb       r0, [r1]
001100f8  bl         #0x11059a
001100fc  movw       r6, #0x8014
00110100  nop        
00110102  nop        
00110104  mov        r0, r6
00110106  pop        {r4, r5, r6, pc}
00110108  lsls       r4, r6, #2
0011010a  movs       r0, r4
0011010c  cmp        r7, #0xbc
0011010e  movs       r0, r4
00110110  movs       r4, r7
00110112  movs       r0, r4
00110114  lsls       r0, r0, #1
00110116  movs       r0, r4
00110118  push       {r0, r1, r2, r3, r4, r5, r6, lr}
0011011a  mov        r4, r0
0011011c  movs       r5, #1
0011011e  movs       r0, #1
00110120  bl         #0x1105a4
00110124  movw       r0, #0x406
00110128  str        r0, [sp, #8]
0011012a  uxtb       r0, r4
0011012c  strb.w     r0, [sp, #0xc]
00110130  lsrs       r1, r4, #8
00110132  strb.w     r1, [sp, #0xd]
00110136  movs       r3, #0
00110138  mov        r2, sp
0011013a  add        r1, sp, #8
0011013c  movs       r0, #0x15
0011013e  bl         #0x1105ae
00110142  mov        r5, r0
00110144  ldrb.w     r0, [sp]
00110148  cmp        r0, #2
0011014a  bne        #0x11014e
0011014c  movs       r5, #0
0011014e  movs       r0, #0
00110150  bl         #0x1105a4
00110154  mov        r0, r5
00110156  add        sp, #0x10
00110158  pop        {r4, r5, r6, pc}
0011015a  movs       r0, r0
0011015c  push       {r4, r5, lr}
0011015e  mov        r2, r0
00110160  mov        r3, r1
00110162  movs       r4, #0
00110164  b          #0x1101b6
00110166  ldr        r0, [pc, #0x5c]
00110168  ldr        r0, [r0]
0011016a  add.w      r0, r0, r2, lsl #1
0011016e  ldrh       r1, [r0, #-0x2]
00110172  ldr        r0, [pc, #0x54]
00110174  ldrb.w     r0, [r0, #0xba]
00110178  ldr        r5, [pc, #0x50]
0011017a  ldrh.w     r0, [r5, r0, lsl #1]
0011017e  cmp        r0, r1
00110180  bgt        #0x11019a
00110182  ldr        r0, [pc, #0x44]
00110184  ldrb.w     r0, [r0, #0xba]
00110188  ldr        r5, [pc, #0x44]
0011018a  ldrh.w     r0, [r5, r0, lsl #1]
0011018e  cmp        r0, r1
00110190  blt        #0x11019a
00110192  ldr        r0, [pc, #0x34]
00110194  strb.w     r2, [r0, #0xb8]
00110198  b          #0x1101b2
0011019a  cmp        r3, #0x10
0011019c  bne        #0x1101aa
0011019e  adds       r0, r2, #1
001101a0  uxtb       r2, r0
001101a2  cmp        r2, #0x1e
001101a4  ble        #0x1101b2
001101a6  movs       r2, #1
001101a8  b          #0x1101b2
001101aa  subs       r0, r2, #1
001101ac  uxtb       r2, r0
001101ae  cbnz       r2, #0x1101b2
001101b0  movs       r2, #0x1e
001101b2  adds       r0, r4, #1
001101b4  uxtb       r4, r0
001101b6  cmp        r4, #0x1e
001101b8  blt        #0x110166
001101ba  ldr        r0, [pc, #0xc]
001101bc  ldrb.w     r0, [r0, #0xb8]
001101c0  pop        {r4, r5, pc}
001101c2  movs       r0, r0
001101c4  movs       r0, r4
001101c6  movs       r0, r4
001101c8  lsls       r2, r7, #3
001101ca  movs       r0, r4
001101cc  lsls       r0, r5, #0x17
001101ce  movs       r1, r2
001101d0  lsls       r0, r4, #0x17
001101d2  movs       r1, r2
001101d4  ldr        r0, [pc, #0x40]
001101d6  ldrb.w     r0, [r0, #0xba]
001101da  cmp        r0, #3
001101dc  bne        #0x1101e6
001101de  ldr        r0, [pc, #0x3c]
001101e0  ldr        r1, [pc, #0x3c]
001101e2  str        r0, [r1]
001101e4  b          #0x110216
001101e6  ldr        r0, [pc, #0x30]
001101e8  ldrb.w     r0, [r0, #0xba]
001101ec  cmp        r0, #1
001101ee  bne        #0x1101fa
001101f0  ldr        r0, [pc, #0x24]
001101f2  adds       r0, #0x3e
001101f4  ldr        r1, [pc, #0x28]
001101f6  str        r0, [r1]
001101f8  b          #0x110216
001101fa  ldr        r0, [pc, #0x1c]
001101fc  ldrb.w     r0, [r0, #0xba]
00110200  cmp        r0, #2
00110202  bne        #0x11020e
00110204  ldr        r0, [pc, #0x10]
00110206  adds       r0, #0x7a
00110208  ldr        r1, [pc, #0x14]
0011020a  str        r0, [r1]
0011020c  b          #0x110216
0011020e  ldr        r0, [pc, #8]
00110210  adds       r0, r0, #2
00110212  ldr        r1, [pc, #0xc]
00110214  str        r0, [r1]
00110216  bx         lr
00110218  lsls       r2, r7, #3
0011021a  movs       r0, r4
0011021c  lsls       r0, r7, #6
0011021e  movs       r0, r4
00110220  movs       r0, r4
00110222  movs       r0, r4
00110224  push       {r0, r1, r2, r3, r4, lr}
00110226  movs       r4, #1
00110228  movw       r0, #0x411
0011022c  str        r0, [sp, #8]
0011022e  ldr        r0, [pc, #0x20]
00110230  str        r0, [sp, #4]
00110232  movs       r3, #0
00110234  mov        r2, sp
00110236  add        r1, sp, #8
00110238  movs       r0, #0x15
0011023a  bl         #0x1105ae
0011023e  mov        r4, r0
00110240  ldrb.w     r0, [sp]
00110244  cmp        r0, #2
00110246  bne        #0x11024a
00110248  movs       r4, #0
0011024a  mov        r0, r4
0011024c  add        sp, #0x10
0011024e  pop        {r4, pc}
00110250  movs       r6, r5
00110252  movs       r0, r4
00110254  push.w     {r4, r5, r6, r7, r8, lr}
00110258  sub        sp, #0x18
0011025a  mov        r6, r0
0011025c  mov        r4, r1
0011025e  mov        r7, r2
00110260  strh.w     r6, [sp, #0xc]
00110264  movs       r0, #0x7e
00110266  strb.w     r0, [sp, #0x10]
0011026a  strb.w     r4, [sp]
0011026e  cbz        r4, #0x11027c
00110270  movs       r0, #5
00110272  strb.w     r0, [sp, #1]
00110276  mov.w      r5, #0x8000
0011027a  b          #0x11028a
0011027c  movs       r0, #3
0011027e  strb.w     r0, [sp, #1]
00110282  strb.w     r7, [sp, #8]
00110286  movw       r5, #0x8002
0011028a  movw       r0, #0xffff
0011028e  strh.w     r0, [sp, #2]
00110292  add        r0, sp, #0xc
00110294  str        r0, [sp, #4]
00110296  mov        r1, sp
00110298  mov        r0, r5
0011029a  bl         #0x1105b8
0011029e  mov        r8, r0
001102a0  mov        r0, r8
001102a2  add        sp, #0x18
001102a4  pop.w      {r4, r5, r6, r7, r8, pc}
001102a8  svc        #0xf
001102aa  svc        #0xb
001102ac  svc        #0x41
001102ae  svc        #0x11
001102b0  svc        #6
001102b2  svc        #2
001102b4  svc        #0x41
001102b6  svc        #0x40
001102b8  svc        #0x40
001102ba  svc        #0x42
001102bc  svc        #0x40
001102be  svc        #0x10
001102c0  svc        #7
001102c2  svc        #9
001102c4  svc        #0xa
001102c6  svc        #8
001102c8  svc        #1
001102ca  svc        #0x41
001102cc  svc        #0x43
001102ce  svc        #0x45
001102d0  svc        #0
001102d2  movs       r0, r0
001102d4  push       {r3, r4, r5, lr}
001102d6  mov        r4, r0
001102d8  bl         #0x1104c4
001102dc  ldr        r0, [pc, #0x30]
001102de  ldr        r0, [r0]
001102e0  ldrb       r0, [r0, #2]
001102e2  cmp        r0, #1
001102e4  bne        #0x1102ee
001102e6  mov        r0, sp
001102e8  bl         #0x11049c
001102ec  nop        
001102ee  ldr        r1, [pc, #0x20]
001102f0  ldr        r1, [r1]
001102f2  ldrb       r0, [r1, #3]
001102f4  movs       r3, #0x19
001102f6  movs       r2, #0
001102f8  mov        r1, r4
001102fa  bl         #0x1102a8
001102fe  cbnz       r0, #0x11030a
00110300  mov        r0, r4
00110302  bl         #0x1105c2
00110306  movs       r0, #1
00110308  pop        {r3, r4, r5, pc}
0011030a  movs       r0, #0
0011030c  b          #0x110308
0011030e  movs       r0, r0
00110310  lsls       r4, r2, #1
00110312  movs       r0, r4
00110314  push       {r3, r4, r5, lr}
00110316  mov        r4, r0
00110318  movs       r3, #0x19
0011031a  movs       r2, #0
0011031c  mov        r1, sp
0011031e  movs       r0, #4
00110320  bl         #0x1102a8
00110324  cbnz       r0, #0x11033e
00110326  ldr        r0, [sp]
00110328  strb       r0, [r4]
0011032a  ldr        r0, [sp]
0011032c  lsrs       r0, r0, #8
0011032e  strb       r0, [r4, #2]
00110330  ldr        r0, [sp]
00110332  lsrs       r1, r0, #0x10
00110334  strh       r1, [r4, #4]
00110336  mov        r0, r4
00110338  bl         #0x1105cc
0011033c  pop        {r3, r4, r5, pc}
0011033e  movs       r0, #0
00110340  b          #0x11033c
00110342  push       {r0, r1, r2, r3, r4, lr}
00110344  movs       r4, #1
00110346  movw       r0, #0x40c
0011034a  str        r0, [sp, #8]
0011034c  movs       r3, #0
0011034e  mov        r2, sp
00110350  add        r1, sp, #8
00110352  movs       r0, #0x15
00110354  bl         #0x1105ae
00110358  mov        r4, r0
0011035a  ldrb.w     r0, [sp]
0011035e  cmp        r0, #2
00110360  bne        #0x110364
00110362  movs       r4, #0
00110364  mov        r0, r4
00110366  add        sp, #0x10
00110368  pop        {r4, pc}
0011036a  movs       r0, r0
0011036c  push       {r0, r1, r2, r3, r4, lr}
0011036e  movs       r4, #1
00110370  movw       r0, #0x40e
00110374  str        r0, [sp, #8]
00110376  ldr        r0, [pc, #0x2c]
00110378  str        r0, [sp, #4]
0011037a  movs       r3, #0
0011037c  mov        r2, sp
0011037e  add        r1, sp, #8
00110380  movs       r0, #0x15
00110382  bl         #0x1105ae
00110386  mov        r4, r0
00110388  ldrb.w     r0, [sp]
0011038c  cmp        r0, #2
0011038e  beq        #0x11039a
00110390  ldr        r0, [pc, #0x10]
00110392  subs       r0, r0, #7
00110394  ldrb       r0, [r0, #7]
00110396  cmp        r0, #1
00110398  bne        #0x11039c
0011039a  movs       r4, #0
0011039c  mov        r0, r4
0011039e  add        sp, #0x10
001103a0  pop        {r4, pc}
001103a2  movs       r0, r0
001103a4  movs       r5, r6
001103a6  movs       r0, r4
001103a8  push       {r0, r1, r2, r3, r4, r5, r6, lr}
001103aa  mov        r4, r0
001103ac  mov        r5, r1
001103ae  movs       r6, #1
001103b0  movw       r0, #0x40b
001103b4  str        r0, [sp, #8]
001103b6  uxtb       r0, r4
001103b8  strb.w     r0, [sp, #0xc]
001103bc  lsrs       r1, r4, #8
001103be  strb.w     r1, [sp, #0xd]
001103c2  strb.w     r5, [sp, #0xe]
001103c6  movs       r3, #0
001103c8  mov        r2, sp
001103ca  add        r1, sp, #8
001103cc  movs       r0, #0x15
001103ce  bl         #0x1105ae
001103d2  mov        r6, r0
001103d4  ldrb.w     r0, [sp]
001103d8  cmp        r0, #2
001103da  bne        #0x1103de
001103dc  movs       r6, #0
001103de  mov        r0, r6
001103e0  add        sp, #0x10
001103e2  pop        {r4, r5, r6, pc}
001103e4  push       {r0, r1, r2, r3, r4, r5, r6, lr}
001103e6  mov        r4, r0
001103e8  mov        r5, r1
001103ea  movs       r6, #1
001103ec  movw       r0, #0x40a
001103f0  str        r0, [sp, #8]
001103f2  uxtb       r0, r4
001103f4  strb.w     r0, [sp, #0xc]
001103f8  lsrs       r1, r4, #8
001103fa  strb.w     r1, [sp, #0xd]
001103fe  strb.w     r5, [sp, #0xe]
00110402  movs       r3, #0
00110404  mov        r2, sp
00110406  add        r1, sp, #8
00110408  movs       r0, #0x15
0011040a  bl         #0x1105ae
0011040e  mov        r6, r0
00110410  ldrb.w     r0, [sp]
00110414  cmp        r0, #2
00110416  bne        #0x11041a
00110418  movs       r6, #0
0011041a  mov        r0, r6
0011041c  add        sp, #0x10
0011041e  pop        {r4, r5, r6, pc}
00110420  push       {r4, r5, r6, lr}
00110422  mov        r2, r0
00110424  mov        r3, r1
00110426  mov        r5, r3
00110428  movs       r1, #0
0011042a  b          #0x11043a
0011042c  ldrh.w     r4, [r5, r1, lsl #1]
00110430  cmp        r4, r2
00110432  bne        #0x110436
00110434  b          #0x11043e
00110436  adds       r6, r1, #1
00110438  uxtb       r1, r6
0011043a  cmp        r1, #0x1e
0011043c  blt        #0x11042c
0011043e  nop        
00110440  cmp        r1, #0x1e
00110442  bne        #0x110448
00110444  movs       r0, #0xff
00110446  b          #0x11044c
00110448  adds       r6, r1, #1
0011044a  uxtb       r0, r6
0011044c  pop        {r4, r5, r6, pc}
0011044e  movs       r0, r0
00110450  push       {r4, r5, lr}
00110452  ldr        r3, [pc, #0x38]
00110454  ldr        r1, [r3]
00110456  movs       r0, #0
00110458  movs       r2, #0
0011045a  b          #0x110486
0011045c  ldrh       r3, [r1]
0011045e  ldr        r4, [pc, #0x30]
00110460  ldr        r5, [pc, #0x30]
00110462  ldrb       r5, [r5]
00110464  ldrh.w     r4, [r4, r5, lsl #1]
00110468  cmp        r3, r4
0011046a  bgt        #0x110480
0011046c  ldrh       r3, [r1]
0011046e  ldr        r4, [pc, #0x28]
00110470  ldr        r5, [pc, #0x20]
00110472  ldrb       r5, [r5]
00110474  ldrh.w     r4, [r4, r5, lsl #1]
00110478  cmp        r3, r4
0011047a  blt        #0x110480
0011047c  adds       r3, r0, #1
0011047e  uxtb       r0, r3
00110480  adds       r1, r1, #2
00110482  adds       r3, r2, #1
00110484  uxtb       r2, r3
00110486  cmp        r2, #0x1e
00110488  blt        #0x11045c
0011048a  pop        {r4, r5, pc}
0011048c  movs       r0, r4
0011048e  movs       r0, r4
00110490  lsls       r0, r4, #0x17
00110492  movs       r1, r2
00110494  movs       r6, r6
00110496  movs       r0, r4
00110498  lsls       r0, r5, #0x17
0011049a  movs       r1, r2
0011049c  push       {r2, r3, r4, lr}
0011049e  mov        r4, r0
001104a0  movs       r0, #0
001104a2  strh       r0, [r4]
001104a4  movs       r3, #0x19
001104a6  movs       r2, #0
001104a8  mov        r1, r4
001104aa  movs       r0, #3
001104ac  bl         #0x1102a8
001104b0  cbnz       r0, #0x1104be
001104b2  ldrh       r0, [r4]
001104b4  str        r0, [sp]
001104b6  mov        r0, sp
001104b8  bl         #0x1105d6
001104bc  pop        {r2, r3, r4, pc}
001104be  movs       r0, #0
001104c0  b          #0x1104bc
001104c2  movs       r0, r0
001104c4  push       {r4, r5, r6, lr}
001104c6  movs       r6, #0
001104c8  b          #0x110560
001104ca  ldr        r0, [pc, #0xa0]
001104cc  ldr        r0, [r0]
001104ce  add.w      r4, r0, r6, lsl #4
001104d2  ldrb       r0, [r4, #1]
001104d4  cmp        r0, #1
001104d6  beq        #0x1104e0
001104d8  ldr        r0, [pc, #0x94]
001104da  ldrb       r0, [r0, #8]
001104dc  cmp        r0, #2
001104de  beq        #0x11055c
001104e0  ldrb       r0, [r4, #5]
001104e2  ldr        r1, [pc, #0x90]
001104e4  ldrb       r1, [r1]
001104e6  cmp        r0, r1
001104e8  beq        #0x1104f0
001104ea  ldrb       r0, [r4, #5]
001104ec  cmp        r0, #0xff
001104ee  bne        #0x11055c
001104f0  movs       r3, #0x1c
001104f2  movs       r2, #0
001104f4  mov        r1, r2
001104f6  mov        r0, r2
001104f8  bl         #0x1102a8
001104fc  mov        r5, r0
001104fe  ldr        r0, [r4, #8]
00110500  cmp        r0, r5
00110502  bhi        #0x110540
00110504  ldrb       r0, [r4]
00110506  cbnz       r0, #0x110540
00110508  ldr        r0, [r4, #0xc]
0011050a  cbz        r0, #0x110540
0011050c  ldrh       r0, [r4, #2]
0011050e  ldr        r1, [r4, #8]
00110510  subs       r1, r5, r1
00110512  cmp        r0, r1
00110514  bls        #0x110520
00110516  ldrh       r1, [r4, #2]
00110518  ldr        r0, [r4, #8]
0011051a  add        r0, r1
0011051c  str        r0, [r4, #8]
0011051e  b          #0x110532
00110520  movs       r3, #0x1c
00110522  movs       r2, #0
00110524  mov        r1, r2
00110526  mov        r0, r2
00110528  bl         #0x1102a8
0011052c  ldrh       r1, [r4, #2]
0011052e  add        r0, r1
00110530  str        r0, [r4, #8]
00110532  ldrb       r0, [r4, #4]
00110534  cmp        r0, #1
00110536  bne        #0x11053c
00110538  movs       r0, #2
0011053a  strb       r0, [r4]
0011053c  ldr        r0, [r4, #0xc]
0011053e  blx        r0
00110540  ldrh       r1, [r4, #2]
00110542  ldr        r0, [r4, #8]
00110544  subs       r0, r0, r1
00110546  cmp        r0, r5
00110548  blo        #0x11055c
0011054a  movs       r3, #0x1c
0011054c  movs       r2, #0
0011054e  mov        r1, r2
00110550  mov        r0, r2
00110552  bl         #0x1102a8
00110556  ldrh       r1, [r4, #2]
00110558  add        r0, r1
0011055a  str        r0, [r4, #8]
0011055c  adds       r0, r6, #1
0011055e  sxtb       r6, r0
00110560  ldr        r0, [pc, #0x14]
00110562  ldrb       r0, [r0]
00110564  cmp        r6, r0
00110566  blt        #0x1104ca
00110568  pop        {r4, r5, r6, pc}
0011056a  movs       r0, r0
0011056c  lsls       r0, r3, #1
0011056e  movs       r0, r4
00110570  cmp        r7, #0xbc
00110572  movs       r0, r4
00110574  lsls       r5, r3, #1
00110576  movs       r0, r4
00110578  lsls       r4, r3, #1
0011057a  movs       r0, r4
0011057c  movw       ip, #0x1001
00110580  movt       ip, #0x1802
00110584  bx         ip
00110586  movw       ip, #0x1bb5
0011058a  movt       ip, #0x18cc
0011058e  bx         ip
00110590  movw       ip, #0x1a01
00110594  movt       ip, #0x18de
00110598  bx         ip
0011059a  movw       ip, #0x1089
0011059e  movt       ip, #0x1806
001105a2  bx         ip
001105a4  movw       ip, #0x12b1
001105a8  movt       ip, #0x1816
001105ac  bx         ip
001105ae  movw       ip, #0x1a6d
001105b2  movt       ip, #0x18a4
001105b6  bx         ip
001105b8  movw       ip, #0x1a3d
001105bc  movt       ip, #0x18d6
001105c0  bx         ip
001105c2  movw       ip, #0x1bb1
001105c6  movt       ip, #0x18b4
001105ca  bx         ip
001105cc  movw       ip, #0x1a01
001105d0  movt       ip, #0x18b4
001105d4  bx         ip
001105d6  movw       ip, #0x1bcd
001105da  movt       ip, #0x18a4
001105de  bx         ip
001105e0  adr        r5, #0x380
001105e2  ldrsh      r0, [r2, r6]
001105e4  adr        r5, #0x380
001105e6  adr        r5, #0x380
001105e8  strb       r4, [r1, r7]
001105ea  cmp        r0, #0xe0
001105ec  strb       r4, [r1, r7]
001105ee  strb       r4, [r1, r7]
001105f0  ldrh       r0, [r4, r3]
001105f2  ldrh       r0, [r2, #0x1a]
001105f4  adr        r2, #0x170
001105f6  muls       r7, r3, r7
001105f8  adds       r0, #0x48
001105fa  ldrsh      r1, [r6, r4]
001105fc  mov        r0, r0
001105fe  ldrsh      r5, [r1, r5]
00110600  strh       r5, [r2, r5]
00110602  strh       r5, [r0, r1]
00110604  ldr        r1, [pc, #0x130]
00110606  strb       r3, [r2, r1]
00110608  ldr        r4, [pc, #0xb8]
0011060a  strb       r3, [r2, r1]
0011060c  movs       r0, r0
0011060e  movs       r0, r0
