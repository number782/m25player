; DRV_FM.DRV  code seg file=0x800..0xe54 runtime=0x300000..0x300654 mode=arm32 insns=710 skipped=1
; export=0x200b30 init=0x14000001 exit=0x14000007 data=0x200b00..0x200b74 extra(file off,size)=0x1800,0x1c00
00300000  push       {r4, lr}
00300002  movs       r3, #1
00300004  movs       r2, #0
00300006  mov        r1, r2
00300008  ldr        r0, [pc, #0x3f8]
0030000a  ldr        r0, [r0]
0030000c  bl         #0x300528
00300010  pop        {r4, pc}
00300012  push.w     {r2, r3, r4, r5, r6, r7, r8, lr}
00300016  mov        r5, r0
00300018  movs       r3, #0x2d
0030001a  movs       r2, #0
0030001c  mov        r1, r2
0030001e  mov        r0, r2
00300020  bl         #0x30050c
00300024  mov        r8, r0
00300026  ldr        r0, [pc, #0x3e0]
00300028  str        r0, [sp]
0030002a  movs       r0, #0x21
0030002c  strb.w     r0, [sp, #5]
00300030  strb.w     r5, [sp, #4]
00300034  movs       r4, #0
00300036  b          #0x300052
00300038  movs       r3, #9
0030003a  ldr        r2, [pc, #0x3d0]
0030003c  ldr        r0, [pc, #0x3c4]
0030003e  ldr        r1, [r0]
00300040  mov        r0, sp
00300042  bl         #0x300528
00300046  uxtb       r6, r0
00300048  cbz        r6, #0x30004e
0030004a  movs       r7, #1
0030004c  b          #0x300056
0030004e  adds       r0, r4, #1
00300050  uxtb       r4, r0
00300052  cmp        r4, #3
00300054  blt        #0x300038
00300056  nop        
00300058  cmp        r4, #3
0030005a  bne        #0x30005e
0030005c  movs       r7, #0
0030005e  bl         #0x300000
00300062  movs       r3, #0x2e
00300064  movs       r2, #0
00300066  mov        r1, r2
00300068  mov        r0, r8
0030006a  bl         #0x30050c
0030006e  mov        r0, r7
00300070  pop.w      {r2, r3, r4, r5, r6, r7, r8, pc}
00300074  push.w     {r4, r5, r6, r7, r8, lr}
00300078  mov        r5, r0
0030007a  movs       r7, #0
0030007c  movs       r6, #0
0030007e  movs       r3, #0x1d
00300080  movs       r2, #0
00300082  mov        r1, r2
00300084  movs       r0, #0xa
00300086  bl         #0x30050c
0030008a  nop        
0030008c  movs       r0, #0xa
0030008e  bl         #0x300012
00300092  mov        r4, r0
00300094  cbz        r4, #0x3000b4
00300096  cbnz       r5, #0x3000a2
00300098  ldr        r0, [pc, #0x36c]
0030009a  ldrb       r0, [r0]
0030009c  orr        r7, r0, #0xbf
003000a0  b          #0x3000aa
003000a2  ldr        r0, [pc, #0x364]
003000a4  ldrb       r0, [r0, #3]
003000a6  orr        r7, r0, #0x7f
003000aa  cmp        r7, #0xff
003000ac  bne        #0x3000b4
003000ae  movs       r0, #1
003000b0  pop.w      {r4, r5, r6, r7, r8, pc}
003000b4  adds       r0, r6, #1
003000b6  uxtb       r6, r0
003000b8  movs       r3, #0x1d
003000ba  movs       r2, #0
003000bc  mov        r1, r2
003000be  movs       r0, #0xa
003000c0  bl         #0x30050c
003000c4  cmp        r6, #0xff
003000c6  blt        #0x30008c
003000c8  movs       r0, #0
003000ca  b          #0x3000b0
003000cc  push.w     {r2, r3, r4, r5, r6, r7, r8, lr}
003000d0  mov        r5, r0
003000d2  movs       r3, #0x2d
003000d4  movs       r2, #0
003000d6  mov        r1, r2
003000d8  mov        r0, r2
003000da  bl         #0x30050c
003000de  mov        r8, r0
003000e0  ldr        r0, [pc, #0x32c]
003000e2  str        r0, [sp]
003000e4  adds       r0, r5, #1
003000e6  uxtb       r0, r0
003000e8  strb.w     r0, [sp, #4]
003000ec  movs       r4, #0
003000ee  b          #0x30010a
003000f0  movs       r3, #8
003000f2  ldr        r2, [pc, #0x318]
003000f4  ldr        r0, [pc, #0x30c]
003000f6  ldr        r1, [r0]
003000f8  mov        r0, sp
003000fa  bl         #0x300528
003000fe  uxtb       r7, r0
00300100  cbz        r7, #0x300106
00300102  movs       r6, #1
00300104  b          #0x30010e
00300106  adds       r0, r4, #1
00300108  uxtb       r4, r0
0030010a  cmp        r4, #3
0030010c  blt        #0x3000f0
0030010e  nop        
00300110  cmp        r4, #3
00300112  bne        #0x300116
00300114  movs       r6, #0
00300116  bl         #0x300000
0030011a  movs       r3, #0x2e
0030011c  movs       r2, #0
0030011e  mov        r1, r2
00300120  mov        r0, r8
00300122  bl         #0x30050c
00300126  mov        r0, r6
00300128  pop.w      {r2, r3, r4, r5, r6, r7, r8, pc}
0030012c  push       {r4, r5, r6, lr}
0030012e  mov        r4, r0
00300130  movs       r5, #0
00300132  ldr        r0, [pc, #0x2dc]
00300134  ldrb       r0, [r0, #1]
00300136  and        r0, r0, #0xfe
0030013a  ldr        r1, [pc, #0x2d4]
0030013c  strb       r0, [r1, #1]
0030013e  mov        r0, r1
00300140  ldrb       r0, [r0, #2]
00300142  orr        r0, r0, #1
00300146  strb       r0, [r1, #2]
00300148  asrs       r0, r4, #8
0030014a  strb       r0, [r1, #3]
0030014c  mov        r0, r1
0030014e  ldrb       r0, [r0, #4]
00300150  and        r0, r0, #0x3f
00300154  strb       r0, [r1, #4]
00300156  mov        r0, r4
00300158  asrs       r1, r4, #0x1f
0030015a  add.w      r1, r4, r1, lsr #24
0030015e  asrs       r1, r1, #8
00300160  sub.w      r1, r4, r1, lsl #8
00300164  uxtb       r1, r1
00300166  ldr        r2, [pc, #0x2a8]
00300168  ldrb       r2, [r2, #4]
0030016a  orrs       r1, r2
0030016c  ldr        r2, [pc, #0x2a0]
0030016e  strb       r1, [r2, #4]
00300170  mov        r0, r2
00300172  ldrb       r0, [r0, #4]
00300174  orr        r0, r0, #0x10
00300178  mov        r1, r2
0030017a  strb       r0, [r1, #4]
0030017c  movs       r0, #4
0030017e  bl         #0x3000cc
00300182  mov        r5, r0
00300184  cbz        r5, #0x30018e
00300186  movs       r0, #0
00300188  bl         #0x300074
0030018c  mov        r5, r0
0030018e  mov        r0, r5
00300190  pop        {r4, r5, r6, pc}
00300192  push       {r4, r5, r6, r7, lr}
00300194  mov        r3, r0
00300196  mov        r2, r1
00300198  add.w      r4, r3, #0x10000
0030019c  movs       r5, #0x32
0030019e  udiv       r5, r4, r5
003001a2  uxth       r1, r5
003001a4  cbnz       r2, #0x3001bc
003001a6  mov        r5, r1
003001a8  add.w      r6, r1, r5, lsr #31
003001ac  asrs       r6, r6, #1
003001ae  subw       r6, r6, #0x366
003001b2  movs       r7, #0x10
003001b4  add.w      r6, r7, r6, lsl #6
003001b8  uxth       r0, r6
003001ba  b          #0x3001e2
003001bc  cmp        r2, #1
003001be  bne        #0x3001d6
003001c0  mov        r5, r1
003001c2  add.w      r6, r1, r5, lsr #31
003001c6  asrs       r6, r6, #1
003001c8  sub.w      r6, r6, #0x2f8
003001cc  movs       r7, #0x10
003001ce  add.w      r6, r7, r6, lsl #6
003001d2  uxth       r0, r6
003001d4  b          #0x3001e2
003001d6  subw       r5, r1, #0x6cc
003001da  movs       r6, #0x10
003001dc  add.w      r5, r6, r5, lsl #6
003001e0  uxth       r0, r5
003001e2  pop        {r4, r5, r6, r7, pc}
003001e4  push.w     {r4, r5, r6, r7, r8, lr}
003001e8  mov        r4, r0
003001ea  mov        r7, r1
003001ec  mov        r8, r2
003001ee  ldr        r0, [pc, #0x224]
003001f0  ldrb       r1, [r0]
003001f2  mov        r0, r4
003001f4  bl         #0x300192
003001f8  mov        r6, r0
003001fa  mov        r0, r6
003001fc  bl         #0x30012c
00300200  mov        r5, r0
00300202  movs       r3, #0x1d
00300204  movs       r2, #0
00300206  mov        r1, r2
00300208  movs       r0, #2
0030020a  bl         #0x30050c
0030020e  mov        r0, r5
00300210  pop.w      {r4, r5, r6, r7, r8, pc}
00300214  push       {r4, r5, lr}
00300216  mov        r2, r0
00300218  cbnz       r1, #0x300228
0030021a  addw       r4, r2, #0x366
0030021e  movw       r5, #0xffff
00300222  and.w      r0, r5, r4, lsl #1
00300226  b          #0x300240
00300228  cmp        r1, #1
0030022a  bne        #0x30023a
0030022c  add.w      r4, r2, #0x2f8
00300230  movw       r5, #0xffff
00300234  and.w      r0, r5, r4, lsl #1
00300238  b          #0x300240
0030023a  addw       r4, r2, #0x6cc
0030023e  uxth       r0, r4
00300240  movs       r4, #0x32
00300242  mul        r3, r0, r4
00300246  uxth       r0, r3
00300248  pop        {r4, r5, pc}
0030024a  ldr        r0, [pc, #0x1bc]
0030024c  ldrb       r0, [r0]
0030024e  and        r0, r0, #3
00300252  ldr        r1, [pc, #0x1c4]
00300254  strh       r0, [r1]
00300256  mov        r0, r1
00300258  ldrh       r0, [r0]
0030025a  movw       r1, #0xffff
0030025e  and.w      r0, r1, r0, lsl #8
00300262  ldr        r1, [pc, #0x1b4]
00300264  strh       r0, [r1]
00300266  ldr        r0, [pc, #0x1a0]
00300268  ldrb       r0, [r0, #1]
0030026a  ldrh       r1, [r1]
0030026c  add        r0, r1
0030026e  ldr        r1, [pc, #0x1a8]
00300270  strh       r0, [r1]
00300272  ldr        r0, [pc, #0x194]
00300274  ldrb       r0, [r0, #2]
00300276  lsrs       r0, r0, #1
00300278  ldr        r1, [pc, #0x1a0]
0030027a  strh       r0, [r1]
0030027c  ldr        r0, [pc, #0x188]
0030027e  ldrb       r0, [r0]
00300280  ubfx       r0, r0, #2, #1
00300284  ldr        r1, [pc, #0x198]
00300286  strb       r0, [r1]
00300288  mov        r0, r1
0030028a  ldrb       r0, [r0]
0030028c  rsb.w      r0, r0, #1
00300290  strb       r0, [r1]
00300292  ldr        r0, [pc, #0x174]
00300294  ldrb       r0, [r0]
00300296  ubfx       r0, r0, #6, #1
0030029a  ldr        r1, [pc, #0x188]
0030029c  strb       r0, [r1]
0030029e  bx         lr
003002a0  push.w     {r4, r5, r6, r7, r8, lr}
003002a4  mov        r7, r0
003002a6  mov        r6, r1
003002a8  mov        r8, r2
003002aa  mov        r4, r7
003002ac  cmp        r6, #1
003002ae  bne        #0x3002ba
003002b0  movs       r0, #4
003002b2  bl         #0x300012
003002b6  mov        r5, r0
003002b8  b          #0x3002c2
003002ba  movs       r0, #0
003002bc  bl         #0x300074
003002c0  mov        r5, r0
003002c2  cmp        r5, #1
003002c4  bne        #0x30031e
003002c6  bl         #0x30024a
003002ca  ldr        r0, [pc, #0x148]
003002cc  ldrb       r1, [r0]
003002ce  ldr        r0, [pc, #0x148]
003002d0  ldrh       r0, [r0]
003002d2  bl         #0x300214
003002d6  strh       r0, [r4]
003002d8  ldr        r0, [pc, #0x140]
003002da  ldrh       r0, [r0]
003002dc  strh       r0, [r4, #2]
003002de  ldr        r0, [pc, #0x134]
003002e0  ldrb       r0, [r0]
003002e2  cmp        r0, #1
003002e4  bne        #0x3002ea
003002e6  strb       r0, [r4, #5]
003002e8  b          #0x3002fa
003002ea  ldr        r0, [pc, #0x128]
003002ec  ldrb       r0, [r0]
003002ee  cmp        r0, #2
003002f0  bne        #0x3002f6
003002f2  strb       r0, [r4, #5]
003002f4  b          #0x3002fa
003002f6  movs       r0, #0
003002f8  strb       r0, [r4, #5]
003002fa  ldr        r0, [pc, #0x124]
003002fc  ldrb       r0, [r0]
003002fe  strb       r0, [r4, #4]
00300300  cmp        r6, #1
00300302  beq        #0x30030a
00300304  movs       r0, #1
00300306  ldr        r1, [pc, #0x11c]
00300308  strb       r0, [r1]
0030030a  ldr        r0, [pc, #0x118]
0030030c  ldrb       r0, [r0]
0030030e  cbnz       r0, #0x300316
00300310  movs       r0, #1
00300312  strb       r0, [r4, #7]
00300314  b          #0x30031a
00300316  movs       r0, #2
00300318  strb       r0, [r4, #7]
0030031a  movs       r5, #1
0030031c  b          #0x300320
0030031e  movs       r5, #0
00300320  mov        r0, r5
00300322  pop.w      {r4, r5, r6, r7, r8, pc}
00300326  push       {r4, r5, r6, lr}
00300328  movs       r0, #1
0030032a  bl         #0x300074
0030032e  mov        r5, r0
00300330  cbz        r5, #0x30037a
00300332  ldr        r0, [pc, #0xd4]
00300334  ldrb       r0, [r0, #2]
00300336  and        r4, r0, #1
0030033a  cbz        r4, #0x30037a
0030033c  bl         #0x30024a
00300340  ldr        r0, [pc, #0xd0]
00300342  ldrb       r0, [r0]
00300344  cbnz       r0, #0x30035a
00300346  ldr        r0, [pc, #0xd0]
00300348  ldrh       r0, [r0]
0030034a  cmp        r0, #0x59
0030034c  blt        #0x30035a
0030034e  ldr        r0, [pc, #0xc8]
00300350  ldrh       r0, [r0]
00300352  cmp        r0, #0x5b
00300354  bgt        #0x30035a
00300356  movs       r0, #0
00300358  pop        {r4, r5, r6, pc}
0030035a  ldr        r0, [pc, #0xb8]
0030035c  ldrb       r0, [r0]
0030035e  cmp        r0, #2
00300360  bne        #0x300376
00300362  ldr        r0, [pc, #0xb4]
00300364  ldrh       r0, [r0]
00300366  cmp        r0, #0xb2
00300368  blt        #0x300376
0030036a  ldr        r0, [pc, #0xac]
0030036c  ldrh       r0, [r0]
0030036e  cmp        r0, #0xb6
00300370  bgt        #0x300376
00300372  movs       r0, #0
00300374  b          #0x300358
00300376  movs       r0, #1
00300378  b          #0x300358
0030037a  movs       r0, #0
0030037c  b          #0x300358
0030037e  push.w     {r4, r5, r6, r7, r8, lr}
00300382  mov        r6, r0
00300384  mov        r4, r1
00300386  mov        r7, r2
00300388  nop        
0030038a  movs       r2, #0
0030038c  mov        r1, r2
0030038e  mov        r0, r6
00300390  bl         #0x3001e4
00300394  mov        r5, r0
00300396  cbz        r5, #0x3003a8
00300398  bl         #0x300326
0030039c  cmp        r0, #1
0030039e  bne        #0x3003a4
003003a0  movs       r5, #1
003003a2  b          #0x3003aa
003003a4  movs       r5, #0
003003a6  b          #0x3003aa
003003a8  movs       r5, #0
003003aa  mov        r0, r5
003003ac  pop.w      {r4, r5, r6, r7, r8, pc}
003003b0  push.w     {r4, r5, r6, r7, r8, lr}
003003b4  mov        r7, r0
003003b6  mov        r4, r1
003003b8  mov        r8, r2
003003ba  movs       r0, #1
003003bc  ldr        r1, [pc, #0x64]
003003be  strb       r0, [r1]
003003c0  movs       r2, #0
003003c2  mov        r1, r2
003003c4  mov        r0, r7
003003c6  bl         #0x3001e4
003003ca  mov        r5, r0
003003cc  cbz        r5, #0x300402
003003ce  and        r6, r4, #1
003003d2  cbz        r6, #0x3003e2
003003d4  ldr        r0, [pc, #0x38]
003003d6  ldrb       r0, [r0, #1]
003003d8  and        r0, r0, #0xfd
003003dc  ldr        r1, [pc, #0x30]
003003de  strb       r0, [r1, #1]
003003e0  b          #0x3003ee
003003e2  ldr        r0, [pc, #0x2c]
003003e4  ldrb       r0, [r0, #1]
003003e6  orr        r0, r0, #2
003003ea  ldr        r1, [pc, #0x24]
003003ec  strb       r0, [r1, #1]
003003ee  and        r6, r4, #2
003003f2  cbz        r6, #0x300428
003003f4  ldr        r0, [pc, #0x18]
003003f6  ldrb       r0, [r0, #2]
003003f8  orr        r0, r0, #0x80
003003fc  ldr        r1, [pc, #0x10]
003003fe  strb       r0, [r1, #2]
00300400  b          #0x300434
00300402  b          #0x30045a
00300404  lsrs       r0, r0, #0xc
00300406  movs       r0, r4
00300408  lsrs       r4, r6, #0xd
0030040a  movs       r0, r4
0030040c  lsrs       r4, r4, #0xc
0030040e  movs       r0, r4
00300410  lsrs       r6, r7, #0xd
00300412  movs       r0, r4
00300414  lsrs       r2, r5, #0xc
00300416  movs       r0, r4
00300418  lsrs       r6, r4, #0xc
0030041a  movs       r0, r4
0030041c  lsrs       r0, r5, #0xc
0030041e  movs       r0, r4
00300420  lsrs       r3, r5, #0xc
00300422  movs       r0, r4
00300424  lsrs       r4, r5, #0xc
00300426  movs       r0, r4
00300428  ldr        r0, [pc, #0xd4]
0030042a  ldrb       r0, [r0, #2]
0030042c  and        r0, r0, #0x7f
00300430  ldr        r1, [pc, #0xcc]
00300432  strb       r0, [r1, #2]
00300434  ldr        r0, [pc, #0xc8]
00300436  ldrb       r0, [r0, #2]
00300438  orr        r0, r0, #1
0030043c  ldr        r1, [pc, #0xc0]
0030043e  strb       r0, [r1, #2]
00300440  mov        r0, r1
00300442  ldrb       r0, [r0, #1]
00300444  orr        r0, r0, #1
00300448  strb       r0, [r1, #1]
0030044a  movs       r0, #2
0030044c  bl         #0x3000cc
00300450  mov        r5, r0
00300452  cbz        r5, #0x30045a
00300454  movs       r0, #0
00300456  ldr        r1, [pc, #0xac]
00300458  strb       r0, [r1]
0030045a  mov        r0, r5
0030045c  pop.w      {r4, r5, r6, r7, r8, pc}
00300460  push.w     {r4, r5, r6, r7, r8, lr}
00300464  mov        r5, r0
00300466  mov        r7, r1
00300468  mov        r8, r2
0030046a  mov        r4, r5
0030046c  movs       r0, #4
0030046e  bl         #0x300012
00300472  mov        r6, r0
00300474  cmp        r6, #1
00300476  bne        #0x3004a2
00300478  bl         #0x30024a
0030047c  ldr        r0, [pc, #0x84]
0030047e  ldrb       r0, [r0]
00300480  cmp        r0, #1
00300482  bne        #0x30049a
00300484  strb       r0, [r4]
00300486  ldr        r0, [pc, #0x80]
00300488  ldrb       r0, [r0]
0030048a  and        r0, r0, #0x20
0030048e  cbnz       r0, #0x30049e
00300490  ldrb       r0, [r4]
00300492  orr        r0, r0, #2
00300496  strb       r0, [r4]
00300498  b          #0x30049e
0030049a  movs       r0, #0
0030049c  strb       r0, [r4]
0030049e  movs       r6, #1
003004a0  b          #0x3004a8
003004a2  movs       r0, #0
003004a4  strb       r0, [r4]
003004a6  movs       r6, #0
003004a8  mov        r0, r6
003004aa  pop.w      {r4, r5, r6, r7, r8, pc}
003004ae  push.w     {r4, r5, r6, r7, r8, lr}
003004b2  mov        r5, r0
003004b4  mov        r6, r1
003004b6  mov        r7, r2
003004b8  movs       r0, #4
003004ba  bl         #0x300012
003004be  mov        r4, r0
003004c0  cmp        r4, #1
003004c2  bne        #0x3004f6
003004c4  bl         #0x30024a
003004c8  ldr        r0, [pc, #0x38]
003004ca  ldrb       r0, [r0]
003004cc  cbnz       r0, #0x3004f2
003004ce  ldr        r0, [pc, #0x30]
003004d0  ldrb       r0, [r0, #1]
003004d2  and        r0, r0, #0xfe
003004d6  ldr        r1, [pc, #0x28]
003004d8  strb       r0, [r1, #1]
003004da  movs       r0, #2
003004dc  bl         #0x3000cc
003004e0  mov        r4, r0
003004e2  cbz        r4, #0x3004ee
003004e4  movs       r0, #1
003004e6  ldr        r1, [pc, #0x1c]
003004e8  strb       r0, [r1]
003004ea  movs       r4, #1
003004ec  b          #0x3004f8
003004ee  movs       r4, #0
003004f0  b          #0x3004f8
003004f2  movs       r4, #1
003004f4  b          #0x3004f8
003004f6  movs       r4, #0
003004f8  mov        r0, r4
003004fa  pop.w      {r4, r5, r6, r7, r8, pc}
003004fe  movs       r0, r0
00300500  lsrs       r6, r7, #0xd
00300502  movs       r0, r4
00300504  lsrs       r4, r5, #0xc
00300506  movs       r0, r4
00300508  lsrs       r4, r6, #0xd
0030050a  movs       r0, r4
0030050c  svc        #0xf
0030050e  svc        #0xb
00300510  svc        #0x41
00300512  svc        #0x11
00300514  svc        #6
00300516  svc        #2
00300518  svc        #0x41
0030051a  svc        #0x40
0030051c  svc        #0x40
0030051e  svc        #0x42
00300520  svc        #0x40
00300522  svc        #0x10
00300524  svc        #7
00300526  svc        #9
00300528  svc        #0xa
0030052a  svc        #8
0030052c  svc        #1
0030052e  svc        #0x41
00300530  svc        #0x43
00300532  svc        #0x45
00300534  svc        #0
00300536  str        r4, [r0, r7]
00300538  movs       r0, r0
0030053a  movs       r4, r0
0030053c  add        r5, sp, #0x218
0030053e  lsls       r0, r0, #1
00300540  stm        r6!, {r1, r2, r4, r6}
00300542  movs       r0, r0
00300544  movs       r0, r0
00300546  movs       r0, r0
00300548  movs       r0, r0
0030054a  movs       r0, r0
0030054c  movs       r0, r0
0030054e  movs       r0, r0
00300550  movs       r0, r0
00300552  lsls       r0, r0, #0x18
00300554  adds       r0, r0, r4
00300556  asrs       r2, r5, #4
00300558  cmp        r6, #0
0030055a  adds       r0, #0x2a
0030055c  subs       r4, #0xb8
0030055e  lsls       r0, r2, #2
00300560  str        r1, [sp, #0xa8]
00300562  asrs       r4, r0, #0xa
00300564  add        r0, sp, #0
00300566  lsls       r4, r0, #3
00300568  lsls       r0, r4, #3
0030056a  adds       r0, r6, #4
0030056c  ldr        r1, [r0, #0x28]
0030056e  lsrs       r6, r0, #1
00300570  strh       r0, [r0, #0x30]
00300572  str        r6, [r0, #0x10]
00300574  movs       r0, r0
00300576  ldr        r6, [sp, #0x40]
00300578  ands       r0, r4
0030057a  lsrs       r4, r0, #0x20
0030057c  lsrs       r6, r0, #0x20
0030057e  lsls       r1, r4, #0x17
00300580  ldr        r3, [r7, #0x40]
00300582  stc        p15, c0, [fp], #-0x24
00300586  asrs       r4, r6, #0x10
00300588  str        r4, [r2, r0]
0030058a  ldr        r1, [r1, #0x50]
0030058c  str        r6, [sp, #0xb4]
0030058e  bge        #0x300594
00300590  ldrb       r2, [r5, #0xc]
00300592  movs       r1, #8
00300594  bpl        #0x3005be
00300596  str        r1, [sp, #0x120]
00300598  .data      ; 00bc
0030059a  str        r6, [sp, #0x20]
0030059c  subs       r4, #0x15
0030059e  strh       r3, [r1]
003005a0  stm        r7!, {r0, r2, r5}
003005a2  movs       r0, r0
003005a4  str        r4, [r0, r7]
003005a6  asrs       r0, r0, #0x20
003005a8  movs       r4, r0
003005aa  add        r5, sp, #0x30c
003005ac  lsls       r0, r4, #1
003005ae  subs       r6, r7, #1
003005b0  movs       r0, r0
003005b2  movs       r0, r0
003005b4  movs       r0, r0
003005b6  movs       r0, r0
003005b8  movs       r0, r0
003005ba  movs       r0, r0
003005bc  movs       r0, r0
003005be  movs       r0, r0
003005c0  movs       r0, r0
003005c2  adds       r0, r0, r4
003005c4  asrs       r2, r5, #4
003005c6  cmp        r0, r6
003005c8  asrs       r2, r5, #4
003005ca  adds       r1, #0xb8
003005cc  lsls       r0, r0, #3
003005ce  str        r1, [sp, #0xa8]
003005d0  lsls       r4, r2, #2
003005d2  add        r0, sp, #0
003005d4  lsls       r4, r0, #3
003005d6  ldm        r7, {r0, r1, r2, r4, r5, r6, r7}
003005d8  bgt        #0x300630
003005da  ldr        r0, [r0, #0x78]
003005dc  lsrs       r6, r0, #1
003005de  strh       r0, [r0, #0x30]
003005e0  str        r6, [r0, #0x10]
003005e2  movs       r0, r0
003005e4  ldr        r6, [sp, #0x40]
003005e6  ldm        r0, {r0, r1, r5}
003005e8  lsls       r4, r0, #0x18
003005ea  adds       r6, r1, #0
003005ec  str        r4, [r0, r7]
003005ee  str        r0, [sp, #0x6c]
003005f0  movs       r4, r0
003005f2  add        r5, sp, #0x218
003005f4  lsls       r0, r0, #2
003005f6  subs       r7, r3, r1
003005f8  stm        r6!, {r1, r2, r3, r4, r6}
003005fa  movs       r0, r0
003005fc  ldr        r0, [r0, #0x64]
003005fe  strh       r5, [r5]
00300600  lsls       r0, r3, #0xd
00300602  lsls       r0, r3, #0x11
00300604  lsls       r0, r3, #0x11
00300606  lsls       r0, r3, #0x11
00300608  bx         r0
0030060a  lsls       r0, r2, #2
0030060c  strh       r5, [r6, #0x3e]
0030060e  lsrs       r7, r7, #0xd
00300610  blx        #0x10046d0
00300614  b          #0x30069a
00300616  ldr        r0, [r2, #0x74]
00300618  str        r2, [sp, #0x154]
0030061a  ldrb       r0, [r0, #0x14]
0030061c  stm        r0!, {r4}
0030061e  strh       r7, [r0]
00300620  adds       r1, r0, #5
00300622  lsls       r0, r0, #0x19
00300624  ldr        r3, [sp, #0x7c]
00300626  cmp        r3, #0x4c
00300628  asrs       r1, r0, #2
0030062a  adr        r0, #0x114
0030062c  subs       r7, #0x19
0030062e  lsls       r7, r5
00300630  strh       r6, [r0, #8]
00300632  cmp        r2, #0x1b
00300634  lsls       r5, r1, #0x10
00300636  ldr        r7, [sp, #0x200]
00300638  ldrh       r7, [r2, #0x10]
0030063a  ldr        r1, [pc, #0x34c]
0030063c  tst        r1, r2
0030063e  stm        r4!, {r5, r7}
00300640  cbnz       r6, #0x300692
00300642  movs       r0, r0
00300644  lsls       r0, r3, #0x11
00300646  lsls       r0, r3, #0x11
00300648  lsls       r0, r3, #0x11
0030064a  strb       r0, [r0, #0x10]
0030064c  movs       r5, r7
0030064e  lsrs       r3, r0, #0x10
00300650  ldr        r7, [r5]
00300652  strb       r0, [r7, #0x1c]
