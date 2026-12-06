; RECORD.AP  code seg file=0x2800..0x2f18 runtime=0x110000..0x110718 mode=arm32 insns=763 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x110476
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
00110030  bl         #0x110460
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x110476
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x110476
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110460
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
0011007c  bl         #0x11066a
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x110476
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r4, r5, lr}
00110096  sub        sp, #0x1c
00110098  movs       r5, #0
0011009a  add        r0, sp, #0x14
0011009c  bl         #0x1104cc
001100a0  mov        r4, r0
001100a2  cmp        r4, #1
001100a4  bne        #0x1100c0
001100a6  ldr        r2, [pc, #0x34]
001100a8  add        r1, sp, #0x10
001100aa  add        r0, sp, #0x14
001100ac  bl         #0x110674
001100b0  cmp        r0, #1
001100b2  bne        #0x1100d4
001100b4  ldrh.w     r0, [sp, #0x10]
001100b8  bl         #0x1101a0
001100bc  mov        r5, r0
001100be  b          #0x1100d4
001100c0  mov        r0, sp
001100c2  bl         #0x11048c
001100c6  mov        r4, r0
001100c8  cmp        r4, #1
001100ca  bne        #0x1100d4
001100cc  mov        r0, sp
001100ce  bl         #0x1100e0
001100d2  mov        r5, r0
001100d4  mov        r0, r5
001100d6  add        sp, #0x1c
001100d8  pop        {r4, r5, pc}
001100da  movs       r0, r0
001100dc  lsls       r0, r0, #0x1c
001100de  movs       r1, r2
001100e0  push       {r2, r3, r4, r5, r6, lr}
001100e2  mov        r4, r0
001100e4  movs       r0, #0xd7
001100e6  str        r0, [sp]
001100e8  movs       r5, #0
001100ea  ldr        r0, [r4]
001100ec  cmp        r0, #0xb1
001100ee  beq        #0x110140
001100f0  cmp        r0, #0xf0
001100f2  beq        #0x110100
001100f4  cmp        r0, #0xf1
001100f6  beq        #0x110128
001100f8  cmp.w      r0, #0x102
001100fc  bne        #0x11017c
001100fe  b          #0x11013a
00110100  ldr        r0, [pc, #0x8c]
00110102  ldrb       r0, [r0]
00110104  cbz        r0, #0x110108
00110106  b          #0x110188
00110108  movs       r0, #1
0011010a  ldr        r1, [pc, #0x84]
0011010c  strb       r0, [r1]
0011010e  movs       r2, #0
00110110  mov        r1, r2
00110112  bl         #0x11067e
00110116  ldr        r1, [pc, #0x7c]
00110118  ldrb.w     r0, [r1, #0x24]
0011011c  movs       r3, #0x11
0011011e  movs       r2, #0
00110120  movs       r1, #0xc7
00110122  bl         #0x110462
00110126  b          #0x110188
00110128  movs       r0, #0
0011012a  ldr        r1, [pc, #0x64]
0011012c  strb       r0, [r1]
0011012e  movs       r2, #0
00110130  movs       r1, #1
00110132  mov        r0, r1
00110134  bl         #0x11067e
00110138  b          #0x110188
0011013a  movw       r5, #0x8015
0011013e  b          #0x110188
00110140  ldr        r0, [pc, #0x54]
00110142  ldrb       r0, [r0]
00110144  cmp        r0, #1
00110146  bne        #0x11017a
00110148  ldr        r0, [pc, #0x48]
0011014a  ldrb.w     r0, [r0, #0x2c]
0011014e  cmp        r0, #0x10
00110150  bne        #0x11017a
00110152  ldr        r0, [pc, #0x48]
00110154  ldrb       r0, [r0]
00110156  cbnz       r0, #0x11017a
00110158  movs       r1, #7
0011015a  ldr        r0, [pc, #0x38]
0011015c  strb.w     r1, [r0, #0x2c]
00110160  bl         #0x110688
00110164  movs       r0, #1
00110166  ldr        r1, [pc, #0x34]
00110168  strb       r0, [r1]
0011016a  movw       r2, #0x800c
0011016e  movs       r1, #2
00110170  lsls       r0, r0, #0xf
00110172  bl         #0x110692
00110176  movw       r5, #0x8802
0011017a  b          #0x110188
0011017c  ldrh       r1, [r4]
0011017e  uxth       r0, r1
00110180  bl         #0x11069c
00110184  mov        r5, r0
00110186  nop        
00110188  nop        
0011018a  mov        r0, r5
0011018c  pop        {r2, r3, r4, r5, r6, pc}
0011018e  movs       r0, r0
00110190  movs       r3, r6
00110192  movs       r0, r4
00110194  lsls       r4, r0, #7
00110196  movs       r0, r4
00110198  lsls       r0, r6, #0xb
0011019a  movs       r0, r4
0011019c  movs       r6, r3
0011019e  movs       r0, r4
001101a0  push       {r4, r5, r6, lr}
001101a2  mov        r4, r0
001101a4  movs       r5, #0
001101a6  cmp        r4, #0x29
001101a8  beq        #0x1101ea
001101aa  sub.w      r0, r4, #0x2200
001101ae  subs       r0, #6
001101b0  cbz        r0, #0x1101bc
001101b2  cmp        r0, #1
001101b4  beq        #0x1101c4
001101b6  cmp        r0, #2
001101b8  bne        #0x1101f8
001101ba  b          #0x1101e0
001101bc  bl         #0x11021c
001101c0  mov        r5, r0
001101c2  b          #0x110202
001101c4  nop        
001101c6  ldr        r0, [pc, #0x40]
001101c8  ldrb       r0, [r0, #9]
001101ca  cmp        r0, #1
001101cc  bne        #0x1101d6
001101ce  movw       r0, #0x107
001101d2  bl         #0x11069c
001101d6  movs       r0, #0
001101d8  bl         #0x1102cc
001101dc  mov        r5, r0
001101de  b          #0x110202
001101e0  movs       r0, #1
001101e2  bl         #0x1102cc
001101e6  mov        r5, r0
001101e8  b          #0x110202
001101ea  movs       r3, #0xb
001101ec  movs       r2, #0
001101ee  mov        r1, r2
001101f0  adr        r0, #0x18
001101f2  bl         #0x110476
001101f6  nop        
001101f8  mov        r0, r4
001101fa  bl         #0x11069c
001101fe  mov        r5, r0
00110200  nop        
00110202  nop        
00110204  mov        r0, r5
00110206  pop        {r4, r5, r6, pc}
00110208  cmp        r7, #0xbc
0011020a  movs       r0, r4
0011020c  str        r2, [r6, #0x54]
0011020e  ldr        r3, [r4, #0x74]
00110210  str        r2, [r6, #0x44]
00110212  str        r7, [r3, #0x54]
00110214  str        r5, [r4, #0x54]
00110216  movs       r0, r0
00110218  nop        
0011021a  bx         lr
0011021c  push       {r4, r5, r6, lr}
0011021e  movs       r4, #0
00110220  ldr        r1, [pc, #0xa0]
00110222  add.w      r2, r1, #0x44
00110226  ldr        r0, [r1]
00110228  movs       r1, #0xb
0011022a  bl         #0x110470
0011022e  mov        r5, r0
00110230  cmp        r5, #0
00110232  bge        #0x11023a
00110234  movw       r0, #0x801c
00110238  pop        {r4, r5, r6, pc}
0011023a  ldr        r0, [pc, #0x88]
0011023c  ldr        r0, [r0, #0x48]
0011023e  cmp        r0, #3
00110240  bne        #0x11025e
00110242  ldr        r0, [pc, #0x84]
00110244  ldrb       r0, [r0, #1]
00110246  cbnz       r0, #0x11025e
00110248  bl         #0x1106a6
0011024c  bl         #0x1106b0
00110250  movw       r0, #0x861b
00110254  ldr        r1, [pc, #0x70]
00110256  strh       r0, [r1, #0x16]
00110258  movw       r0, #0x801c
0011025c  b          #0x110238
0011025e  ldr        r0, [pc, #0x64]
00110260  ldr        r0, [r0, #0x48]
00110262  cmp        r0, #2
00110264  bne        #0x11027a
00110266  bl         #0x1106ba
0011026a  mov        r4, r0
0011026c  ldr        r0, [pc, #0x58]
0011026e  ldrb       r0, [r0, #0x10]
00110270  and        r0, r0, #4
00110274  ldr        r1, [pc, #0x50]
00110276  str        r0, [r1, #0x10]
00110278  b          #0x1102b8
0011027a  ldr        r0, [pc, #0x48]
0011027c  ldr        r0, [r0, #0x48]
0011027e  cmp        r0, #1
00110280  bne        #0x110296
00110282  ldr        r0, [pc, #0x44]
00110284  ldr        r0, [r0, #0x10]
00110286  orr        r0, r0, #4
0011028a  ldr        r1, [pc, #0x3c]
0011028c  str        r0, [r1, #0x10]
0011028e  bl         #0x1106c4
00110292  mov        r4, r0
00110294  b          #0x1102b8
00110296  ldr        r0, [pc, #0x2c]
00110298  ldr        r0, [r0, #0x48]
0011029a  cbnz       r0, #0x1102b8
0011029c  ldr        r0, [pc, #0x28]
0011029e  ldr        r0, [r0, #0x10]
001102a0  bic        r0, r0, #4
001102a4  ldr        r1, [pc, #0x20]
001102a6  str        r0, [r1, #0x10]
001102a8  mov        r0, r1
001102aa  ldr        r0, [r0, #0x10]
001102ac  orr        r0, r0, #0x400
001102b0  str        r0, [r1, #0x10]
001102b2  bl         #0x1106ce
001102b6  mov        r4, r0
001102b8  movs       r0, #1
001102ba  ldr        r1, [pc, #0xc]
001102bc  strb       r0, [r1, #0xa]
001102be  mov        r0, r4
001102c0  b          #0x110238
001102c2  movs       r0, r0
001102c4  lsls       r4, r2, #0xa
001102c6  movs       r0, r4
001102c8  lsls       r0, r6, #0xb
001102ca  movs       r0, r4
001102cc  push       {r3, r4, r5, r6, r7, lr}
001102ce  mov        r5, r0
001102d0  movs       r3, #0xb
001102d2  movs       r2, #0
001102d4  mov        r1, r2
001102d6  adr        r0, #0x154
001102d8  bl         #0x110476
001102dc  movw       r7, #0x8306
001102e0  cbz        r5, #0x1102ee
001102e2  movs       r2, #1
001102e4  movs       r1, #0
001102e6  movs       r0, #0x3e
001102e8  bl         #0x1104fa
001102ec  mov        r7, r0
001102ee  movw       r0, #0x8306
001102f2  cmp        r7, r0
001102f4  beq        #0x1102fc
001102f6  movw       r0, #0x8014
001102fa  pop        {r3, r4, r5, r6, r7, pc}
001102fc  movs       r4, #0
001102fe  movs       r6, #1
00110300  ldr        r0, [pc, #0x12c]
00110302  ldrb       r0, [r0, #1]
00110304  cmp        r0, #1
00110306  beq        #0x11030e
00110308  bl         #0x1106ce
0011030c  b          #0x110310
0011030e  movs       r6, #0
00110310  movw       r4, #0x8306
00110314  mov        r0, r4
00110316  cmp        r4, r0
00110318  bne        #0x110380
0011031a  bl         #0x1106a6
0011031e  movs       r3, #0xb
00110320  movs       r2, #0
00110322  mov        r1, r2
00110324  adr        r0, #0x10c
00110326  bl         #0x110476
0011032a  movs       r2, #0x13
0011032c  movs       r1, #2
0011032e  lsls       r0, r1, #0xe
00110330  bl         #0x110692
00110334  movs       r3, #0xb
00110336  movs       r2, #0
00110338  mov        r1, r2
0011033a  adr        r0, #0xfc
0011033c  bl         #0x110476
00110340  bl         #0x1106b0
00110344  mov        r4, r0
00110346  ldr        r0, [pc, #0xf4]
00110348  ldrh       r0, [r0]
0011034a  adds       r0, r0, #1
0011034c  ldr        r1, [pc, #0xec]
0011034e  strh       r0, [r1]
00110350  movs       r0, #1
00110352  ldr        r1, [pc, #0xec]
00110354  strb       r0, [r1, #0x18]
00110356  movw       r0, #0x8006
0011035a  cmp        r4, r0
0011035c  bne        #0x11036e
0011035e  movs       r3, #0xb
00110360  movs       r2, #0
00110362  mov        r1, r2
00110364  adr        r0, #0xdc
00110366  bl         #0x110476
0011036a  mov        r0, r4
0011036c  b          #0x1102fa
0011036e  movs       r3, #0xb
00110370  movs       r2, #0
00110372  mov        r1, r2
00110374  adr        r0, #0xd0
00110376  bl         #0x110476
0011037a  movw       r4, #0x8024
0011037e  b          #0x110414
00110380  movw       r0, #0x8307
00110384  cmp        r4, r0
00110386  bne        #0x1103ec
00110388  bl         #0x1106a6
0011038c  movs       r0, #8
0011038e  ldr        r1, [pc, #0xbc]
00110390  str        r0, [sp]
00110392  movs       r3, #0
00110394  movs       r2, #1
00110396  ldr        r0, [r1]
00110398  adds       r1, #0xc
0011039a  bl         #0x110466
0011039e  bl         #0x1106b0
001103a2  mov        r4, r0
001103a4  ldr        r0, [pc, #0xa8]
001103a6  ldrb       r0, [r0]
001103a8  cmp        r0, #1
001103aa  bne        #0x1103bc
001103ac  ldr        r0, [pc, #0xa4]
001103ae  ldrh       r0, [r0]
001103b0  subs       r0, r0, #1
001103b2  ldr        r1, [pc, #0xa0]
001103b4  strh       r0, [r1]
001103b6  movw       r4, #0x8802
001103ba  b          #0x110414
001103bc  ldr        r0, [pc, #0x90]
001103be  ldrb       r0, [r0]
001103c0  cmp        r0, #0x16
001103c2  bne        #0x1103d4
001103c4  ldr        r0, [pc, #0x8c]
001103c6  ldrh       r0, [r0]
001103c8  subs       r0, r0, #1
001103ca  ldr        r1, [pc, #0x88]
001103cc  strh       r0, [r1]
001103ce  movw       r4, #0x800c
001103d2  b          #0x110414
001103d4  ldr        r0, [pc, #0x78]
001103d6  ldrb       r0, [r0]
001103d8  cmp        r0, #0xa
001103da  bne        #0x110414
001103dc  ldr        r0, [pc, #0x78]
001103de  ldrh       r0, [r0]
001103e0  subs       r0, r0, #1
001103e2  ldr        r1, [pc, #0x74]
001103e4  strh       r0, [r1]
001103e6  movw       r4, #0x8604
001103ea  b          #0x110414
001103ec  movw       r0, #0x8014
001103f0  cmp        r4, r0
001103f2  bne        #0x110414
001103f4  ldr        r0, [pc, #0x38]
001103f6  ldr        r0, [r0, #0x10]
001103f8  orr        r0, r0, #0x3f
001103fc  orr        r0, r0, #0x200
00110400  ldr        r1, [pc, #0x2c]
00110402  str        r0, [r1, #0x10]
00110404  cmp        r6, #1
00110406  bne        #0x110414
00110408  bl         #0x1106c4
0011040c  mov        r4, r0
0011040e  cbnz       r4, #0x110414
00110410  movw       r4, #0x8014
00110414  movw       r0, #0x8604
00110418  cmp        r4, r0
0011041a  bne        #0x110426
0011041c  ldr        r0, [pc, #0x3c]
0011041e  ldrb       r0, [r0]
00110420  cbz        r0, #0x110426
00110422  movw       r4, #0x8c0b
00110426  mov        r0, r4
00110428  b          #0x1102fa
0011042a  movs       r0, r0
0011042c  str        r1, [r4, #0x14]
0011042e  lsls       r1, r4, #1
00110430  lsls       r0, r6, #0xb
00110432  movs       r0, r4
00110434  str        r2, [r4, #0x24]
00110436  lsls       r2, r4, #1
00110438  str        r3, [r4, #0x34]
0011043a  lsls       r3, r4, #1
0011043c  movs       r0, r6
0011043e  movs       r0, r4
00110440  lsls       r0, r2, #6
00110442  movs       r0, r4
00110444  str        r4, [r4, #0x44]
00110446  lsls       r4, r4, #1
00110448  str        r5, [r4, #0x54]
0011044a  lsls       r5, r4, #1
0011044c  lsls       r0, r1, #0xc
0011044e  movs       r0, r4
00110450  movs       r1, r2
00110452  movs       r0, r4
00110454  movs       r2, r5
00110456  movs       r0, r4
00110458  movs       r4, r5
0011045a  movs       r0, r4
0011045c  movs       r7, r3
0011045e  movs       r0, r4
00110460  svc        #0xf
00110462  svc        #0xb
00110464  svc        #0x41
00110466  svc        #0x11
00110468  svc        #6
0011046a  svc        #2
0011046c  svc        #0x41
0011046e  svc        #0x40
00110470  svc        #0x40
00110472  svc        #0x42
00110474  svc        #0x40
00110476  svc        #0x10
00110478  svc        #7
0011047a  svc        #9
0011047c  svc        #0xa
0011047e  svc        #8
00110480  svc        #1
00110482  svc        #0x41
00110484  svc        #0x43
00110486  svc        #0x45
00110488  svc        #0
0011048a  movs       r0, r0
0011048c  push       {r3, r4, r5, lr}
0011048e  mov        r4, r0
00110490  bl         #0x110574
00110494  ldr        r0, [pc, #0x30]
00110496  ldr        r0, [r0]
00110498  ldrb       r0, [r0, #2]
0011049a  cmp        r0, #1
0011049c  bne        #0x1104a6
0011049e  mov        r0, sp
001104a0  bl         #0x11054e
001104a4  nop        
001104a6  ldr        r1, [pc, #0x20]
001104a8  ldr        r1, [r1]
001104aa  ldrb       r0, [r1, #3]
001104ac  movs       r3, #0x19
001104ae  movs       r2, #0
001104b0  mov        r1, r4
001104b2  bl         #0x110460
001104b6  cbnz       r0, #0x1104c2
001104b8  mov        r0, r4
001104ba  bl         #0x1106d8
001104be  movs       r0, #1
001104c0  pop        {r3, r4, r5, pc}
001104c2  movs       r0, #0
001104c4  b          #0x1104c0
001104c6  movs       r0, r0
001104c8  lsls       r4, r7, #2
001104ca  movs       r0, r4
001104cc  push       {r3, r4, r5, lr}
001104ce  mov        r4, r0
001104d0  movs       r3, #0x19
001104d2  movs       r2, #0
001104d4  mov        r1, sp
001104d6  movs       r0, #4
001104d8  bl         #0x110460
001104dc  cbnz       r0, #0x1104f6
001104de  ldr        r0, [sp]
001104e0  strb       r0, [r4]
001104e2  ldr        r0, [sp]
001104e4  lsrs       r0, r0, #8
001104e6  strb       r0, [r4, #2]
001104e8  ldr        r0, [sp]
001104ea  lsrs       r1, r0, #0x10
001104ec  strh       r1, [r4, #4]
001104ee  mov        r0, r4
001104f0  bl         #0x1106e2
001104f4  pop        {r3, r4, r5, pc}
001104f6  movs       r0, #0
001104f8  b          #0x1104f4
001104fa  push.w     {r4, r5, r6, r7, r8, lr}
001104fe  sub        sp, #0x18
00110500  mov        r6, r0
00110502  mov        r4, r1
00110504  mov        r7, r2
00110506  strh.w     r6, [sp, #0xc]
0011050a  movs       r0, #0x7e
0011050c  strb.w     r0, [sp, #0x10]
00110510  strb.w     r4, [sp]
00110514  cbz        r4, #0x110522
00110516  movs       r0, #5
00110518  strb.w     r0, [sp, #1]
0011051c  mov.w      r5, #0x8000
00110520  b          #0x110530
00110522  movs       r0, #3
00110524  strb.w     r0, [sp, #1]
00110528  strb.w     r7, [sp, #8]
0011052c  movw       r5, #0x8002
00110530  movw       r0, #0xffff
00110534  strh.w     r0, [sp, #2]
00110538  add        r0, sp, #0xc
0011053a  str        r0, [sp, #4]
0011053c  mov        r1, sp
0011053e  mov        r0, r5
00110540  bl         #0x1106ec
00110544  mov        r8, r0
00110546  mov        r0, r8
00110548  add        sp, #0x18
0011054a  pop.w      {r4, r5, r6, r7, r8, pc}
0011054e  push       {r2, r3, r4, lr}
00110550  mov        r4, r0
00110552  movs       r0, #0
00110554  strh       r0, [r4]
00110556  movs       r3, #0x19
00110558  movs       r2, #0
0011055a  mov        r1, r4
0011055c  movs       r0, #3
0011055e  bl         #0x110460
00110562  cbnz       r0, #0x110570
00110564  ldrh       r0, [r4]
00110566  str        r0, [sp]
00110568  mov        r0, sp
0011056a  bl         #0x1106f6
0011056e  pop        {r2, r3, r4, pc}
00110570  movs       r0, #0
00110572  b          #0x11056e
00110574  push       {r4, r5, r6, lr}
00110576  movs       r6, #0
00110578  b          #0x110610
0011057a  ldr        r0, [pc, #0xa0]
0011057c  ldr        r0, [r0]
0011057e  add.w      r4, r0, r6, lsl #4
00110582  ldrb       r0, [r4, #1]
00110584  cmp        r0, #1
00110586  beq        #0x110590
00110588  ldr        r0, [pc, #0x94]
0011058a  ldrb       r0, [r0, #8]
0011058c  cmp        r0, #2
0011058e  beq        #0x11060c
00110590  ldrb       r0, [r4, #5]
00110592  ldr        r1, [pc, #0x90]
00110594  ldrb       r1, [r1]
00110596  cmp        r0, r1
00110598  beq        #0x1105a0
0011059a  ldrb       r0, [r4, #5]
0011059c  cmp        r0, #0xff
0011059e  bne        #0x11060c
001105a0  movs       r3, #0x1c
001105a2  movs       r2, #0
001105a4  mov        r1, r2
001105a6  mov        r0, r2
001105a8  bl         #0x110460
001105ac  mov        r5, r0
001105ae  ldr        r0, [r4, #8]
001105b0  cmp        r0, r5
001105b2  bhi        #0x1105f0
001105b4  ldrb       r0, [r4]
001105b6  cbnz       r0, #0x1105f0
001105b8  ldr        r0, [r4, #0xc]
001105ba  cbz        r0, #0x1105f0
001105bc  ldrh       r0, [r4, #2]
001105be  ldr        r1, [r4, #8]
001105c0  subs       r1, r5, r1
001105c2  cmp        r0, r1
001105c4  bls        #0x1105d0
001105c6  ldrh       r1, [r4, #2]
001105c8  ldr        r0, [r4, #8]
001105ca  add        r0, r1
001105cc  str        r0, [r4, #8]
001105ce  b          #0x1105e2
001105d0  movs       r3, #0x1c
001105d2  movs       r2, #0
001105d4  mov        r1, r2
001105d6  mov        r0, r2
001105d8  bl         #0x110460
001105dc  ldrh       r1, [r4, #2]
001105de  add        r0, r1
001105e0  str        r0, [r4, #8]
001105e2  ldrb       r0, [r4, #4]
001105e4  cmp        r0, #1
001105e6  bne        #0x1105ec
001105e8  movs       r0, #2
001105ea  strb       r0, [r4]
001105ec  ldr        r0, [r4, #0xc]
001105ee  blx        r0
001105f0  ldrh       r1, [r4, #2]
001105f2  ldr        r0, [r4, #8]
001105f4  subs       r0, r0, r1
001105f6  cmp        r0, r5
001105f8  blo        #0x11060c
001105fa  movs       r3, #0x1c
001105fc  movs       r2, #0
001105fe  mov        r1, r2
00110600  mov        r0, r2
00110602  bl         #0x110460
00110606  ldrh       r1, [r4, #2]
00110608  add        r0, r1
0011060a  str        r0, [r4, #8]
0011060c  adds       r0, r6, #1
0011060e  sxtb       r6, r0
00110610  ldr        r0, [pc, #0x14]
00110612  ldrb       r0, [r0]
00110614  cmp        r6, r0
00110616  blt        #0x11057a
00110618  pop        {r4, r5, r6, pc}
0011061a  movs       r0, r0
0011061c  lsls       r0, r0, #3
0011061e  movs       r0, r4
00110620  cmp        r7, #0xbc
00110622  movs       r0, r4
00110624  lsls       r5, r0, #3
00110626  movs       r0, r4
00110628  lsls       r4, r0, #3
0011062a  movs       r0, r4
0011062c  push       {r4, lr}
0011062e  sub        sp, #0x18
00110630  movs       r0, #0x3e
00110632  strh.w     r0, [sp]
00110636  movs       r0, #0x7e
00110638  strb.w     r0, [sp, #4]
0011063c  movs       r0, #0
0011063e  strb.w     r0, [sp, #0xc]
00110642  strb.w     r0, [sp, #0x14]
00110646  movs       r0, #2
00110648  strb.w     r0, [sp, #0xd]
0011064c  str.w      sp, [sp, #0x10]
00110650  movw       r0, #0xffff
00110654  strh.w     r0, [sp, #0xe]
00110658  add        r1, sp, #0xc
0011065a  movw       r0, #0x8002
0011065e  bl         #0x1106ec
00110662  mov        r4, r0
00110664  mov        r0, r4
00110666  add        sp, #0x18
00110668  pop        {r4, pc}
0011066a  movw       ip, #0x1001
0011066e  movt       ip, #0x1802
00110672  bx         ip
00110674  movw       ip, #0x1a01
00110678  movt       ip, #0x18aa
0011067c  bx         ip
0011067e  movw       ip, #0x1a01
00110682  movt       ip, #0x18b6
00110686  bx         ip
00110688  movw       ip, #0x21d1
0011068c  movt       ip, #0x1c00
00110690  bx         ip
00110692  movw       ip, #0x1c5d
00110696  movt       ip, #0x18d6
0011069a  bx         ip
0011069c  movw       ip, #0x1a01
001106a0  movt       ip, #0x18de
001106a4  bx         ip
001106a6  movw       ip, #0x1ce5
001106aa  movt       ip, #0x1882
001106ae  bx         ip
001106b0  movw       ip, #0x1ba5
001106b4  movt       ip, #0x1882
001106b8  bx         ip
001106ba  movw       ip, #0x1925
001106be  movt       ip, #0x1882
001106c2  bx         ip
001106c4  movw       ip, #0x1ca5
001106c8  movt       ip, #0x1882
001106cc  bx         ip
001106ce  movw       ip, #0x1c5d
001106d2  movt       ip, #0x1882
001106d6  bx         ip
001106d8  movw       ip, #0x1c25
001106dc  movt       ip, #0x18b4
001106e0  bx         ip
001106e2  movw       ip, #0x1a01
001106e6  movt       ip, #0x18b4
001106ea  bx         ip
001106ec  movw       ip, #0x1b11
001106f0  movt       ip, #0x18d6
001106f4  bx         ip
001106f6  movw       ip, #0x1bcd
001106fa  movt       ip, #0x18a4
001106fe  bx         ip
00110700  movs       r5, r0
00110702  lsls       r0, r0, #0x10
00110704  movs       r2, #6
00110706  movs       r7, r1
00110708  movs       r0, #0
0011070a  movs       r2, #7
0011070c  movs       r2, r1
0011070e  lsls       r0, r0, #0x10
00110710  movs       r2, #8
00110712  movs       r0, r0
00110714  movs       r0, r0
00110716  movs       r0, r0
