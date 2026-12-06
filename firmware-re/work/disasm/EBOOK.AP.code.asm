; EBOOK.AP  code seg file=0x2800..0x2eec runtime=0x110000..0x1106ec mode=arm32 insns=775 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x11036a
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
00110030  bl         #0x110354
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x11036a
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x11036a
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110354
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r0, r3
0011006e  movs       r0, r4
00110070  movs       r4, r3
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x110668
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x11036a
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r1, r2, r3, lr}
00110096  movs       r0, #1
00110098  ldr        r1, [pc, #0x154]
0011009a  strb       r0, [r1]
0011009c  ldr        r0, [pc, #0x154]
0011009e  ldr        r0, [r0]
001100a0  ldr        r1, [pc, #0x154]
001100a2  str        r0, [r1, #0xc]
001100a4  str        r0, [sp, #4]
001100a6  ldr        r0, [pc, #0x14c]
001100a8  ldr        r0, [r0]
001100aa  ldr        r1, [pc, #0x150]
001100ac  str        r0, [r1, #0x28]
001100ae  add        r2, sp, #8
001100b0  ldr        r1, [pc, #0x144]
001100b2  ldr        r0, [pc, #0x14c]
001100b4  bl         #0x110672
001100b8  ldr        r0, [sp, #8]
001100ba  adds       r0, r0, #1
001100bc  cbnz       r0, #0x1100c8
001100be  mov.w      r0, #-1
001100c2  ldr        r1, [pc, #0x130]
001100c4  str        r0, [r1]
001100c6  b          #0x1100e8
001100c8  ldr        r0, [pc, #0x128]
001100ca  ldr        r0, [r0]
001100cc  ldr        r1, [sp, #8]
001100ce  add        r0, r1
001100d0  ldr        r1, [pc, #0x120]
001100d2  str        r0, [r1]
001100d4  ldr        r0, [pc, #0x12c]
001100d6  ldrh       r0, [r0]
001100d8  adds       r0, r0, #1
001100da  ldr        r1, [pc, #0x128]
001100dc  strh       r0, [r1]
001100de  ldr        r0, [pc, #0x128]
001100e0  ldr        r0, [r0]
001100e2  adds       r0, r0, #1
001100e4  ldr        r1, [pc, #0x120]
001100e6  str        r0, [r1]
001100e8  ldr        r0, [pc, #0x120]
001100ea  ldrb       r0, [r0, #0x10]
001100ec  cmp        r0, #7
001100ee  bne        #0x1100f6
001100f0  bl         #0x11067c
001100f4  pop        {r1, r2, r3, pc}
001100f6  ldr        r0, [pc, #0x100]
001100f8  ldr        r0, [r0, #8]
001100fa  ldr        r1, [pc, #0xf8]
001100fc  ldr        r1, [r1]
001100fe  cmp        r0, r1
00110100  bhi        #0x110182
00110102  ldr        r2, [pc, #0x100]
00110104  ldrh       r2, [r2]
00110106  lsls       r1, r2, #2
00110108  ldr        r2, [pc, #0xfc]
0011010a  ldr        r2, [r2]
0011010c  ldr        r3, [pc, #0xf4]
0011010e  ldrh       r3, [r3]
00110110  subs       r2, r2, r3
00110112  mov.w      r3, #0x200
00110116  add.w      r0, r3, r2, lsl #2
0011011a  ldr        r2, [pc, #0xf4]
0011011c  bl         #0x11045c
00110120  ldr        r2, [pc, #0xec]
00110122  mov.w      r1, #0x200
00110126  movs       r0, #0
00110128  bl         #0x1103f0
0011012c  ldr        r0, [pc, #0xe4]
0011012e  str        r0, [sp]
00110130  movs       r3, #0
00110132  movs       r2, #4
00110134  mov        r1, sp
00110136  ldr        r0, [pc, #0xe0]
00110138  bl         #0x11036a
0011013c  movs       r3, #0
0011013e  movs       r2, #4
00110140  ldr        r1, [pc, #0xc4]
00110142  ldr        r0, [pc, #0xd4]
00110144  adds       r0, r0, #4
00110146  bl         #0x11036a
0011014a  movs       r3, #0
0011014c  movs       r2, #4
0011014e  add        r1, sp, #4
00110150  ldr        r0, [pc, #0xc4]
00110152  adds       r0, #8
00110154  bl         #0x11036a
00110158  movs       r3, #0
0011015a  movs       r2, #4
0011015c  ldr        r1, [pc, #0x98]
0011015e  adds       r1, #8
00110160  ldr        r0, [pc, #0xb4]
00110162  adds       r0, #0xc
00110164  bl         #0x11036a
00110168  ldr        r2, [pc, #0xa4]
0011016a  mov.w      r1, #0x200
0011016e  movs       r0, #0
00110170  bl         #0x11045c
00110174  movs       r0, #0
00110176  ldr        r1, [pc, #0xa4]
00110178  strb       r0, [r1]
0011017a  subs       r0, r0, #1
0011017c  ldr        r1, [pc, #0xa0]
0011017e  str        r0, [r1]
00110180  b          #0x1100f4
00110182  ldr        r0, [pc, #0x80]
00110184  ldrh       r0, [r0]
00110186  cmp        r0, #0x81
00110188  bge        #0x1101a8
0011018a  ldr        r0, [pc, #0x78]
0011018c  ldrh       r0, [r0]
0011018e  cmp        r0, #0
00110190  ble        #0x1101a8
00110192  ldr        r1, [pc, #0x70]
00110194  ldrh       r1, [r1]
00110196  subs       r1, r1, #1
00110198  ldr        r2, [pc, #0x74]
0011019a  add.w      r0, r2, r1, lsl #2
0011019e  movs       r3, #0
001101a0  movs       r2, #4
001101a2  ldr        r1, [pc, #0x50]
001101a4  bl         #0x11036a
001101a8  ldr        r0, [pc, #0x5c]
001101aa  ldrb       r0, [r0]
001101ac  and        r0, r0, #0x7f
001101b0  cbnz       r0, #0x1101ea
001101b2  ldr        r0, [pc, #0x54]
001101b4  ldr        r0, [r0]
001101b6  ldr        r1, [pc, #0x6c]
001101b8  str        r0, [r1]
001101ba  ldr        r2, [pc, #0x48]
001101bc  ldrh       r2, [r2]
001101be  lsls       r1, r2, #2
001101c0  ldr        r2, [pc, #0x44]
001101c2  ldr        r2, [r2]
001101c4  ldr        r3, [pc, #0x3c]
001101c6  ldrh       r3, [r3]
001101c8  subs       r2, r2, r3
001101ca  mov.w      r3, #0x200
001101ce  add.w      r0, r3, r2, lsl #2
001101d2  ldr        r2, [pc, #0x3c]
001101d4  bl         #0x11045c
001101d8  movs       r0, #0
001101da  ldr        r1, [pc, #0x28]
001101dc  strh       r0, [r1]
001101de  movs       r3, #1
001101e0  lsls       r2, r3, #9
001101e2  movs       r1, #0
001101e4  ldr        r0, [pc, #0x28]
001101e6  bl         #0x11036a
001101ea  nop        
001101ec  b          #0x1100f4
001101ee  movs       r0, r0
001101f0  lsls       r0, r2, #1
001101f2  movs       r0, r4
001101f4  movs       r0, r7
001101f6  movs       r0, r4
001101f8  lsls       r4, r0, #0xa
001101fa  movs       r0, r4
001101fc  lsls       r0, r7, #8
001101fe  movs       r0, r4
00110200  asrs       r0, r0, #1
00110202  movs       r1, r2
00110204  lsls       r4, r1, #1
00110206  movs       r0, r4
00110208  movs       r0, r5
0011020a  movs       r0, r4
0011020c  lsls       r0, r0, #6
0011020e  movs       r0, r4
00110210  lsls       r0, r6, #0xb
00110212  movs       r0, r4
00110214  add        r2, sp, #0x154
00110216  strb       r2, [r5, r6]
00110218  lsls       r0, r4, #0x13
0011021a  movs       r0, r4
0011021c  lsls       r2, r2, #1
0011021e  movs       r0, r4
00110220  lsls       r0, r0, #1
00110222  movs       r0, r4
00110224  movs       r4, r7
00110226  movs       r0, r4
00110228  push       {r4, r5, r6, lr}
0011022a  sub        sp, #0x18
0011022c  mov        r4, r0
0011022e  mov        r5, r1
00110230  movs       r6, #0
00110232  add        r0, sp, #0x10
00110234  bl         #0x1103c0
00110238  cmp        r0, #1
0011023a  bne        #0x110250
0011023c  ldrb.w     r0, [sp, #0x10]
00110240  cbnz       r0, #0x11029a
00110242  mov        r2, r5
00110244  mov        r1, r4
00110246  add        r0, sp, #0x10
00110248  bl         #0x110686
0011024c  mov        r6, r0
0011024e  b          #0x11029e
00110250  mov        r0, sp
00110252  bl         #0x110380
00110256  cmp        r0, #1
00110258  bne        #0x11029c
0011025a  mov        r0, sp
0011025c  bl         #0x1102b8
00110260  mov        r6, r0
00110262  movw       r0, #0x8014
00110266  cmp        r6, r0
00110268  bne        #0x11028e
0011026a  movs       r0, #1
0011026c  ldr        r1, [pc, #0x34]
0011026e  strb       r0, [r1]
00110270  ldr        r1, [pc, #0x34]
00110272  strb       r0, [r1]
00110274  cbnz       r5, #0x11028c
00110276  ldr        r0, [pc, #0x34]
00110278  ldr        r0, [r0]
0011027a  bl         #0x1104a0
0011027e  movs       r0, #0
00110280  ldr        r1, [pc, #0x2c]
00110282  strb.w     r0, [r1, #0x235]
00110286  movs       r0, #1
00110288  ldr        r1, [pc, #0x28]
0011028a  strb       r0, [r1]
0011028c  movs       r6, #0
0011028e  ldr        r0, [sp]
00110290  cmp.w      r0, #0x106
00110294  bne        #0x11029e
00110296  movs       r0, #3
00110298  strb       r0, [r4, #0x15]
0011029a  b          #0x11029e
0011029c  movs       r6, #0
0011029e  mov        r0, r6
001102a0  add        sp, #0x18
001102a2  pop        {r4, r5, r6, pc}
001102a4  lsls       r7, r1, #1
001102a6  movs       r0, r4
001102a8  lsls       r6, r1, #1
001102aa  movs       r0, r4
001102ac  movs       r4, r4
001102ae  movs       r0, r4
001102b0  lsrs       r0, r0, #0x18
001102b2  movs       r1, r2
001102b4  lsls       r3, r2, #1
001102b6  movs       r0, r4
001102b8  push       {r4, r5, r6, lr}
001102ba  mov        r4, r0
001102bc  movs       r5, #0
001102be  ldr        r0, [r4]
001102c0  cmp        r0, #0xb1
001102c2  beq        #0x1102cc
001102c4  cmp.w      r0, #0x102
001102c8  bne        #0x110334
001102ca  b          #0x11032e
001102cc  ldr        r0, [pc, #0x78]
001102ce  ldrb       r0, [r0, #0x10]
001102d0  cmp        r0, #0x10
001102d2  bne        #0x11032c
001102d4  movs       r1, #2
001102d6  movw       r0, #0x800c
001102da  bl         #0x110690
001102de  movs       r0, #0
001102e0  bl         #0x11069a
001102e4  movs       r3, #1
001102e6  movs       r2, #0x60
001102e8  movs       r1, #0
001102ea  ldr        r0, [pc, #0x5c]
001102ec  adds       r0, #0x10
001102ee  bl         #0x11036a
001102f2  movs       r1, #7
001102f4  ldr        r0, [pc, #0x50]
001102f6  strb       r1, [r0, #0x10]
001102f8  ldr        r0, [pc, #0x50]
001102fa  ldrb       r0, [r0]
001102fc  orr        r0, r0, #2
00110300  ldr        r1, [pc, #0x48]
00110302  strb       r0, [r1]
00110304  bl         #0x1106a4
00110308  bl         #0x1106ae
0011030c  bl         #0x1106b8
00110310  ldr        r0, [pc, #0x38]
00110312  ldrb       r0, [r0]
00110314  and        r0, r0, #3
00110318  cmp        r0, #3
0011031a  bne        #0x110322
0011031c  movw       r5, #0x8006
00110320  b          #0x11032c
00110322  movs       r0, #0
00110324  ldr        r1, [pc, #0x28]
00110326  strb       r0, [r1]
00110328  movw       r5, #0x8a02
0011032c  b          #0x110340
0011032e  movw       r5, #0x8015
00110332  b          #0x110340
00110334  ldrh       r1, [r4]
00110336  uxth       r0, r1
00110338  bl         #0x1106c2
0011033c  mov        r5, r0
0011033e  nop        
00110340  nop        
00110342  mov        r0, r5
00110344  pop        {r4, r5, r6, pc}
00110346  movs       r0, r0
00110348  lsls       r0, r0, #6
0011034a  movs       r0, r4
0011034c  lsls       r6, r2, #1
0011034e  movs       r0, r4
00110350  lsls       r2, r3, #1
00110352  movs       r0, r4
00110354  svc        #0xf
00110356  svc        #0xb
00110358  svc        #0x41
0011035a  svc        #0x11
0011035c  svc        #6
0011035e  svc        #2
00110360  svc        #0x41
00110362  svc        #0x40
00110364  svc        #0x40
00110366  svc        #0x42
00110368  svc        #0x40
0011036a  svc        #0x10
0011036c  svc        #7
0011036e  svc        #9
00110370  svc        #0xa
00110372  svc        #8
00110374  svc        #1
00110376  svc        #0x41
00110378  svc        #0x43
0011037a  svc        #0x45
0011037c  svc        #0
0011037e  movs       r0, r0
00110380  push       {r3, r4, r5, lr}
00110382  mov        r4, r0
00110384  bl         #0x1105b0
00110388  ldr        r0, [pc, #0x30]
0011038a  ldr        r0, [r0]
0011038c  ldrb       r0, [r0, #2]
0011038e  cmp        r0, #1
00110390  bne        #0x11039a
00110392  mov        r0, sp
00110394  bl         #0x110588
00110398  nop        
0011039a  ldr        r1, [pc, #0x20]
0011039c  ldr        r1, [r1]
0011039e  ldrb       r0, [r1, #3]
001103a0  movs       r3, #0x19
001103a2  movs       r2, #0
001103a4  mov        r1, r4
001103a6  bl         #0x110354
001103aa  cbnz       r0, #0x1103b6
001103ac  mov        r0, r4
001103ae  bl         #0x1106cc
001103b2  movs       r0, #1
001103b4  pop        {r3, r4, r5, pc}
001103b6  movs       r0, #0
001103b8  b          #0x1103b4
001103ba  movs       r0, r0
001103bc  lsls       r0, r3, #3
001103be  movs       r0, r4
001103c0  push       {r3, r4, r5, lr}
001103c2  mov        r4, r0
001103c4  movs       r3, #0x19
001103c6  movs       r2, #0
001103c8  mov        r1, sp
001103ca  movs       r0, #4
001103cc  bl         #0x110354
001103d0  cbnz       r0, #0x1103ea
001103d2  ldr        r0, [sp]
001103d4  strb       r0, [r4]
001103d6  ldr        r0, [sp]
001103d8  lsrs       r0, r0, #8
001103da  strb       r0, [r4, #2]
001103dc  ldr        r0, [sp]
001103de  lsrs       r1, r0, #0x10
001103e0  strh       r1, [r4, #4]
001103e2  mov        r0, r4
001103e4  bl         #0x1106d6
001103e8  pop        {r3, r4, r5, pc}
001103ea  movs       r0, #0
001103ec  b          #0x1103e8
001103ee  movs       r0, r0
001103f0  push       {r3, r4, r5, r6, r7, lr}
001103f2  mov        r4, r0
001103f4  mov        r6, r1
001103f6  mov        r5, r2
001103f8  ldr        r0, [pc, #0x50]
001103fa  ldrb       r0, [r0, #0x10]
001103fc  cmp        r0, #7
001103fe  bne        #0x110418
00110400  ldr        r0, [pc, #0x4c]
00110402  ldr        r0, [r0, #8]
00110404  adds       r7, r0, r4
00110406  add.w      r1, r7, #0x980000
0011040a  movs       r3, #0x12
0011040c  mov        r2, r6
0011040e  mov        r0, r5
00110410  bl         #0x110354
00110414  movs       r0, #1
00110416  pop        {r3, r4, r5, r6, r7, pc}
00110418  movs       r0, #0xb
0011041a  str        r0, [sp]
0011041c  ldr        r0, [pc, #0x34]
0011041e  movs       r2, #0
00110420  mov        r1, r4
00110422  ldr        r3, [r0]
00110424  ldr        r0, [pc, #0x30]
00110426  ldr        r0, [r0]
00110428  bl         #0x11035a
0011042c  movs       r0, #0xd
0011042e  str        r0, [sp]
00110430  ldr        r0, [pc, #0x20]
00110432  mov        r2, r6
00110434  mov        r1, r5
00110436  ldr        r3, [r0]
00110438  ldr        r0, [pc, #0x1c]
0011043a  ldr        r0, [r0]
0011043c  bl         #0x11035a
00110440  cbnz       r0, #0x110446
00110442  movs       r0, #0
00110444  b          #0x110416
00110446  movs       r0, #1
00110448  b          #0x110416
0011044a  movs       r0, r0
0011044c  lsls       r0, r0, #6
0011044e  movs       r0, r4
00110450  lsls       r4, r5, #8
00110452  movs       r0, r4
00110454  movs       r0, r6
00110456  movs       r0, r4
00110458  movs       r4, r5
0011045a  movs       r0, r4
0011045c  push       {r3, r4, r5, r6, r7, lr}
0011045e  mov        r4, r0
00110460  mov        r5, r1
00110462  mov        r6, r2
00110464  movs       r0, #0xb
00110466  str        r0, [sp]
00110468  ldr        r0, [pc, #0x2c]
0011046a  movs       r2, #0
0011046c  mov        r1, r4
0011046e  ldr        r3, [r0]
00110470  ldr        r0, [pc, #0x28]
00110472  ldr        r0, [r0]
00110474  bl         #0x11035a
00110478  movs       r0, #0xe
0011047a  str        r0, [sp]
0011047c  ldr        r0, [pc, #0x18]
0011047e  mov        r2, r5
00110480  mov        r1, r6
00110482  ldr        r3, [r0]
00110484  ldr        r0, [pc, #0x14]
00110486  ldr        r0, [r0]
00110488  bl         #0x11035a
0011048c  cbnz       r0, #0x110492
0011048e  movs       r0, #1
00110490  pop        {r3, r4, r5, r6, r7, pc}
00110492  movs       r0, #0
00110494  b          #0x110490
00110496  movs       r0, r0
00110498  movs       r0, r6
0011049a  movs       r0, r4
0011049c  movs       r4, r5
0011049e  movs       r0, r4
001104a0  push.w     {r4, r5, r6, r7, r8, lr}
001104a4  mov        r7, r0
001104a6  ldr        r0, [pc, #0xc4]
001104a8  str        r7, [r0]
001104aa  ldr        r0, [r0]
001104ac  cbnz       r0, #0x1104b8
001104ae  movs       r0, #0
001104b0  ldr        r1, [pc, #0xbc]
001104b2  str        r0, [r1]
001104b4  pop.w      {r4, r5, r6, r7, r8, pc}
001104b8  ldr        r0, [pc, #0xb0]
001104ba  ldr        r0, [r0]
001104bc  subs       r0, r0, #1
001104be  lsrs       r5, r0, #7
001104c0  ldr        r0, [pc, #0xa8]
001104c2  ldrb       r0, [r0]
001104c4  subs       r0, r0, #1
001104c6  and        r4, r0, #0x7f
001104ca  ldr        r0, [pc, #0xa8]
001104cc  ldrb       r0, [r0]
001104ce  cbnz       r0, #0x11050e
001104d0  ldr        r0, [pc, #0xa4]
001104d2  ldr        r0, [r0]
001104d4  cmp        r5, r0
001104d6  bne        #0x1104ea
001104d8  ldr        r0, [pc, #0xa0]
001104da  add.w      r1, r0, r4, lsl #2
001104de  movs       r3, #0
001104e0  movs       r2, #4
001104e2  ldr        r0, [pc, #0x8c]
001104e4  bl         #0x11036a
001104e8  b          #0x110568
001104ea  adds       r1, r5, #1
001104ec  lsls       r0, r1, #9
001104ee  ldr        r2, [pc, #0x8c]
001104f0  mov.w      r1, #0x200
001104f4  bl         #0x1103f0
001104f8  ldr        r0, [pc, #0x80]
001104fa  add.w      r1, r0, r4, lsl #2
001104fe  movs       r3, #0
00110500  movs       r2, #4
00110502  ldr        r0, [pc, #0x6c]
00110504  bl         #0x11036a
00110508  ldr        r0, [pc, #0x6c]
0011050a  str        r5, [r0]
0011050c  b          #0x110568
0011050e  ldr        r0, [pc, #0x5c]
00110510  ldr        r0, [r0]
00110512  ldr        r1, [pc, #0x6c]
00110514  ldr        r1, [r1]
00110516  cmp        r0, r1
00110518  blo        #0x11054a
0011051a  ldr        r0, [pc, #0x68]
0011051c  ldrb       r0, [r0, #0x10]
0011051e  cmp        r0, #7
00110520  bne        #0x11052e
00110522  ldr        r0, [pc, #0x48]
00110524  ldrb       r0, [r0]
00110526  subs       r0, r0, #1
00110528  lsls       r0, r0, #0x19
0011052a  lsrs       r6, r0, #0x17
0011052c  b          #0x11053a
0011052e  ldr        r0, [pc, #0x3c]
00110530  ldr        r0, [r0]
00110532  ldr        r1, [pc, #0x4c]
00110534  ldr        r1, [r1]
00110536  subs       r0, r0, r1
00110538  lsls       r6, r0, #2
0011053a  ldr        r0, [pc, #0x40]
0011053c  adds       r1, r0, r6
0011053e  movs       r3, #0
00110540  movs       r2, #4
00110542  ldr        r0, [pc, #0x2c]
00110544  bl         #0x11036a
00110548  b          #0x110560
0011054a  ldr        r1, [pc, #0x20]
0011054c  ldr        r1, [r1]
0011054e  subs       r1, r1, #1
00110550  mov.w      r2, #0x200
00110554  add.w      r0, r2, r1, lsl #2
00110558  ldr        r2, [pc, #0x14]
0011055a  movs       r1, #4
0011055c  bl         #0x1103f0
00110560  mov.w      r0, #-1
00110564  ldr        r1, [pc, #0x10]
00110566  str        r0, [r1]
00110568  nop        
0011056a  b          #0x1104b4
0011056c  movs       r4, r4
0011056e  movs       r0, r4
00110570  movs       r4, r6
00110572  movs       r0, r4
00110574  lsls       r2, r2, #1
00110576  movs       r0, r4
00110578  lsls       r0, r0, #1
0011057a  movs       r0, r4
0011057c  lsls       r0, r6, #0xb
0011057e  movs       r0, r4
00110580  movs       r4, r7
00110582  movs       r0, r4
00110584  lsls       r0, r0, #6
00110586  movs       r0, r4
00110588  push       {r2, r3, r4, lr}
0011058a  mov        r4, r0
0011058c  movs       r0, #0
0011058e  strh       r0, [r4]
00110590  movs       r3, #0x19
00110592  movs       r2, #0
00110594  mov        r1, r4
00110596  movs       r0, #3
00110598  bl         #0x110354
0011059c  cbnz       r0, #0x1105aa
0011059e  ldrh       r0, [r4]
001105a0  str        r0, [sp]
001105a2  mov        r0, sp
001105a4  bl         #0x1106e0
001105a8  pop        {r2, r3, r4, pc}
001105aa  movs       r0, #0
001105ac  b          #0x1105a8
001105ae  movs       r0, r0
001105b0  push       {r4, r5, r6, lr}
001105b2  movs       r6, #0
001105b4  b          #0x11064c
001105b6  ldr        r0, [pc, #0xa0]
001105b8  ldr        r0, [r0]
001105ba  add.w      r4, r0, r6, lsl #4
001105be  ldrb       r0, [r4, #1]
001105c0  cmp        r0, #1
001105c2  beq        #0x1105cc
001105c4  ldr        r0, [pc, #0x94]
001105c6  ldrb       r0, [r0, #8]
001105c8  cmp        r0, #2
001105ca  beq        #0x110648
001105cc  ldrb       r0, [r4, #5]
001105ce  ldr        r1, [pc, #0x90]
001105d0  ldrb       r1, [r1]
001105d2  cmp        r0, r1
001105d4  beq        #0x1105dc
001105d6  ldrb       r0, [r4, #5]
001105d8  cmp        r0, #0xff
001105da  bne        #0x110648
001105dc  movs       r3, #0x1c
001105de  movs       r2, #0
001105e0  mov        r1, r2
001105e2  mov        r0, r2
001105e4  bl         #0x110354
001105e8  mov        r5, r0
001105ea  ldr        r0, [r4, #8]
001105ec  cmp        r0, r5
001105ee  bhi        #0x11062c
001105f0  ldrb       r0, [r4]
001105f2  cbnz       r0, #0x11062c
001105f4  ldr        r0, [r4, #0xc]
001105f6  cbz        r0, #0x11062c
001105f8  ldrh       r0, [r4, #2]
001105fa  ldr        r1, [r4, #8]
001105fc  subs       r1, r5, r1
001105fe  cmp        r0, r1
00110600  bls        #0x11060c
00110602  ldrh       r1, [r4, #2]
00110604  ldr        r0, [r4, #8]
00110606  add        r0, r1
00110608  str        r0, [r4, #8]
0011060a  b          #0x11061e
0011060c  movs       r3, #0x1c
0011060e  movs       r2, #0
00110610  mov        r1, r2
00110612  mov        r0, r2
00110614  bl         #0x110354
00110618  ldrh       r1, [r4, #2]
0011061a  add        r0, r1
0011061c  str        r0, [r4, #8]
0011061e  ldrb       r0, [r4, #4]
00110620  cmp        r0, #1
00110622  bne        #0x110628
00110624  movs       r0, #2
00110626  strb       r0, [r4]
00110628  ldr        r0, [r4, #0xc]
0011062a  blx        r0
0011062c  ldrh       r1, [r4, #2]
0011062e  ldr        r0, [r4, #8]
00110630  subs       r0, r0, r1
00110632  cmp        r0, r5
00110634  blo        #0x110648
00110636  movs       r3, #0x1c
00110638  movs       r2, #0
0011063a  mov        r1, r2
0011063c  mov        r0, r2
0011063e  bl         #0x110354
00110642  ldrh       r1, [r4, #2]
00110644  add        r0, r1
00110646  str        r0, [r4, #8]
00110648  adds       r0, r6, #1
0011064a  sxtb       r6, r0
0011064c  ldr        r0, [pc, #0x14]
0011064e  ldrb       r0, [r0]
00110650  cmp        r6, r0
00110652  blt        #0x1105b6
00110654  pop        {r4, r5, r6, pc}
00110656  movs       r0, r0
00110658  lsls       r4, r3, #3
0011065a  movs       r0, r4
0011065c  cmp        r7, #0xbc
0011065e  movs       r0, r4
00110660  lsls       r1, r4, #3
00110662  movs       r0, r4
00110664  lsls       r0, r4, #3
00110666  movs       r0, r4
00110668  movw       ip, #0x1001
0011066c  movt       ip, #0x1802
00110670  bx         ip
00110672  movw       ip, #0x1165
00110676  movt       ip, #0x180e
0011067a  bx         ip
0011067c  movw       ip, #0x143d
00110680  movt       ip, #0x1816
00110684  bx         ip
00110686  movw       ip, #0x1001
0011068a  movt       ip, #0x1810
0011068e  bx         ip
00110690  movw       ip, #0x1061
00110694  movt       ip, #0x1812
00110698  bx         ip
0011069a  movw       ip, #0x1001
0011069e  movt       ip, #0x1804
001106a2  bx         ip
001106a4  movw       ip, #0x1001
001106a8  movt       ip, #0x1812
001106ac  bx         ip
001106ae  movw       ip, #0x21d1
001106b2  movt       ip, #0x1c00
001106b6  bx         ip
001106b8  movw       ip, #0x1441
001106bc  movt       ip, #0x1802
001106c0  bx         ip
001106c2  movw       ip, #0x1a01
001106c6  movt       ip, #0x18de
001106ca  bx         ip
001106cc  movw       ip, #0x1bb1
001106d0  movt       ip, #0x18b4
001106d4  bx         ip
001106d6  movw       ip, #0x1a01
001106da  movt       ip, #0x18b4
001106de  bx         ip
001106e0  movw       ip, #0x1a6d
001106e4  movt       ip, #0x18a4
001106e8  bx         ip
001106ea  movs       r0, r0
