; TOOLS.AP  code seg file=0x2800..0x2b4c runtime=0x110000..0x11034c mode=arm32 insns=371 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x11019e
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
00110030  bl         #0x110188
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x11019e
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x11019e
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110188
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  lsls       r4, r4, #3
0011006e  movs       r0, r4
00110070  lsls       r0, r5, #3
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x110300
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x11019e
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  ldr        r0, [pc, #0x84]
00110096  ldrb       r0, [r0]
00110098  cmp        r0, #0
0011009a  beq        #0x110118
0011009c  ldr        r0, [pc, #0x80]
0011009e  ldrb       r0, [r0]
001100a0  adds       r0, r0, #1
001100a2  ldr        r1, [pc, #0x7c]
001100a4  strb       r0, [r1]
001100a6  mov        r0, r1
001100a8  ldrb       r0, [r0]
001100aa  movs       r1, #0x64
001100ac  sdiv       r0, r0, r1
001100b0  ldr        r1, [pc, #0x6c]
001100b2  ldrb       r1, [r1, #1]
001100b4  add        r0, r1
001100b6  ldr        r1, [pc, #0x68]
001100b8  strb       r0, [r1, #1]
001100ba  mov        r0, r1
001100bc  ldrb       r0, [r0]
001100be  movs       r1, #0x64
001100c0  sdiv       r2, r0, r1
001100c4  mls        r0, r1, r2, r0
001100c8  ldr        r1, [pc, #0x54]
001100ca  strb       r0, [r1]
001100cc  mov        r0, r1
001100ce  ldrb       r0, [r0, #1]
001100d0  movs       r1, #0x3c
001100d2  sdiv       r0, r0, r1
001100d6  ldr        r1, [pc, #0x48]
001100d8  ldrb       r1, [r1, #2]
001100da  add        r0, r1
001100dc  ldr        r1, [pc, #0x40]
001100de  strb       r0, [r1, #2]
001100e0  mov        r0, r1
001100e2  ldrb       r0, [r0, #1]
001100e4  movs       r1, #0x3c
001100e6  sdiv       r2, r0, r1
001100ea  mls        r0, r1, r2, r0
001100ee  ldr        r1, [pc, #0x30]
001100f0  strb       r0, [r1, #1]
001100f2  mov        r0, r1
001100f4  ldrb       r0, [r0, #2]
001100f6  movs       r1, #0x3c
001100f8  sdiv       r0, r0, r1
001100fc  ldr        r1, [pc, #0x20]
001100fe  ldrb       r1, [r1, #3]
00110100  add        r0, r1
00110102  ldr        r1, [pc, #0x1c]
00110104  strb       r0, [r1, #3]
00110106  mov        r0, r1
00110108  ldrb       r0, [r0, #2]
0011010a  movs       r1, #0x3c
0011010c  sdiv       r2, r0, r1
00110110  mls        r0, r1, r2, r0
00110114  ldr        r1, [pc, #8]
00110116  strb       r0, [r1, #2]
00110118  bx         lr
0011011a  movs       r0, r0
0011011c  lsls       r6, r6, #3
0011011e  movs       r0, r4
00110120  lsls       r0, r6, #3
00110122  movs       r0, r4
00110124  push       {r4, r5, r6, lr}
00110126  mov        r4, r0
00110128  movs       r5, #0
0011012a  ldr        r0, [r4]
0011012c  cmp        r0, #0xb1
0011012e  beq        #0x110138
00110130  cmp.w      r0, #0x102
00110134  bne        #0x11016c
00110136  b          #0x110166
00110138  ldr        r0, [pc, #0x44]
0011013a  ldrb       r0, [r0]
0011013c  cmp        r0, #1
0011013e  bne        #0x110164
00110140  nop        
00110142  ldr        r0, [pc, #0x40]
00110144  ldrb       r0, [r0]
00110146  cmp        r0, #1
00110148  bne        #0x11014e
0011014a  bl         #0x11030a
0011014e  movw       r2, #0x800c
00110152  movs       r1, #2
00110154  lsls       r0, r1, #0xe
00110156  bl         #0x110314
0011015a  movw       r5, #0x8006
0011015e  movs       r0, #0
00110160  ldr        r1, [pc, #0x1c]
00110162  strb       r0, [r1]
00110164  b          #0x110178
00110166  movw       r5, #0x8015
0011016a  b          #0x110178
0011016c  ldrh       r1, [r4]
0011016e  uxth       r0, r1
00110170  bl         #0x11031e
00110174  mov        r5, r0
00110176  nop        
00110178  nop        
0011017a  mov        r0, r5
0011017c  pop        {r4, r5, r6, pc}
0011017e  movs       r0, r0
00110180  lsls       r0, r7, #3
00110182  movs       r0, r4
00110184  cmp        r7, #0xbc
00110186  movs       r0, r4
00110188  svc        #0xf
0011018a  svc        #0xb
0011018c  svc        #0x41
0011018e  svc        #0x11
00110190  svc        #6
00110192  svc        #2
00110194  svc        #0x41
00110196  svc        #0x40
00110198  svc        #0x40
0011019a  svc        #0x42
0011019c  svc        #0x40
0011019e  svc        #0x10
001101a0  svc        #7
001101a2  svc        #9
001101a4  svc        #0xa
001101a6  svc        #8
001101a8  svc        #1
001101aa  svc        #0x41
001101ac  svc        #0x43
001101ae  svc        #0x45
001101b0  svc        #0
001101b2  movs       r0, r0
001101b4  push       {r3, r4, r5, lr}
001101b6  mov        r4, r0
001101b8  bl         #0x110248
001101bc  ldr        r0, [pc, #0x30]
001101be  ldr        r0, [r0]
001101c0  ldrb       r0, [r0, #2]
001101c2  cmp        r0, #1
001101c4  bne        #0x1101ce
001101c6  mov        r0, sp
001101c8  bl         #0x110222
001101cc  nop        
001101ce  ldr        r1, [pc, #0x20]
001101d0  ldr        r1, [r1]
001101d2  ldrb       r0, [r1, #3]
001101d4  movs       r3, #0x19
001101d6  movs       r2, #0
001101d8  mov        r1, r4
001101da  bl         #0x110188
001101de  cbnz       r0, #0x1101ea
001101e0  mov        r0, r4
001101e2  bl         #0x110328
001101e6  movs       r0, #1
001101e8  pop        {r3, r4, r5, pc}
001101ea  movs       r0, #0
001101ec  b          #0x1101e8
001101ee  movs       r0, r0
001101f0  lsls       r4, r3, #5
001101f2  movs       r0, r4
001101f4  push       {r3, r4, r5, lr}
001101f6  mov        r4, r0
001101f8  movs       r3, #0x19
001101fa  movs       r2, #0
001101fc  mov        r1, sp
001101fe  movs       r0, #4
00110200  bl         #0x110188
00110204  cbnz       r0, #0x11021e
00110206  ldr        r0, [sp]
00110208  strb       r0, [r4]
0011020a  ldr        r0, [sp]
0011020c  lsrs       r0, r0, #8
0011020e  strb       r0, [r4, #2]
00110210  ldr        r0, [sp]
00110212  lsrs       r1, r0, #0x10
00110214  strh       r1, [r4, #4]
00110216  mov        r0, r4
00110218  bl         #0x110332
0011021c  pop        {r3, r4, r5, pc}
0011021e  movs       r0, #0
00110220  b          #0x11021c
00110222  push       {r2, r3, r4, lr}
00110224  mov        r4, r0
00110226  movs       r0, #0
00110228  strh       r0, [r4]
0011022a  movs       r3, #0x19
0011022c  movs       r2, #0
0011022e  mov        r1, r4
00110230  movs       r0, #3
00110232  bl         #0x110188
00110236  cbnz       r0, #0x110244
00110238  ldrh       r0, [r4]
0011023a  str        r0, [sp]
0011023c  mov        r0, sp
0011023e  bl         #0x11033c
00110242  pop        {r2, r3, r4, pc}
00110244  movs       r0, #0
00110246  b          #0x110242
00110248  push       {r4, r5, r6, lr}
0011024a  movs       r6, #0
0011024c  b          #0x1102e4
0011024e  ldr        r0, [pc, #0xa0]
00110250  ldr        r0, [r0]
00110252  add.w      r4, r0, r6, lsl #4
00110256  ldrb       r0, [r4, #1]
00110258  cmp        r0, #1
0011025a  beq        #0x110264
0011025c  ldr        r0, [pc, #0x94]
0011025e  ldrb       r0, [r0, #8]
00110260  cmp        r0, #2
00110262  beq        #0x1102e0
00110264  ldrb       r0, [r4, #5]
00110266  ldr        r1, [pc, #0x90]
00110268  ldrb       r1, [r1]
0011026a  cmp        r0, r1
0011026c  beq        #0x110274
0011026e  ldrb       r0, [r4, #5]
00110270  cmp        r0, #0xff
00110272  bne        #0x1102e0
00110274  movs       r3, #0x1c
00110276  movs       r2, #0
00110278  mov        r1, r2
0011027a  mov        r0, r2
0011027c  bl         #0x110188
00110280  mov        r5, r0
00110282  ldr        r0, [r4, #8]
00110284  cmp        r0, r5
00110286  bhi        #0x1102c4
00110288  ldrb       r0, [r4]
0011028a  cbnz       r0, #0x1102c4
0011028c  ldr        r0, [r4, #0xc]
0011028e  cbz        r0, #0x1102c4
00110290  ldrh       r0, [r4, #2]
00110292  ldr        r1, [r4, #8]
00110294  subs       r1, r5, r1
00110296  cmp        r0, r1
00110298  bls        #0x1102a4
0011029a  ldrh       r1, [r4, #2]
0011029c  ldr        r0, [r4, #8]
0011029e  add        r0, r1
001102a0  str        r0, [r4, #8]
001102a2  b          #0x1102b6
001102a4  movs       r3, #0x1c
001102a6  movs       r2, #0
001102a8  mov        r1, r2
001102aa  mov        r0, r2
001102ac  bl         #0x110188
001102b0  ldrh       r1, [r4, #2]
001102b2  add        r0, r1
001102b4  str        r0, [r4, #8]
001102b6  ldrb       r0, [r4, #4]
001102b8  cmp        r0, #1
001102ba  bne        #0x1102c0
001102bc  movs       r0, #2
001102be  strb       r0, [r4]
001102c0  ldr        r0, [r4, #0xc]
001102c2  blx        r0
001102c4  ldrh       r1, [r4, #2]
001102c6  ldr        r0, [r4, #8]
001102c8  subs       r0, r0, r1
001102ca  cmp        r0, r5
001102cc  blo        #0x1102e0
001102ce  movs       r3, #0x1c
001102d0  movs       r2, #0
001102d2  mov        r1, r2
001102d4  mov        r0, r2
001102d6  bl         #0x110188
001102da  ldrh       r1, [r4, #2]
001102dc  add        r0, r1
001102de  str        r0, [r4, #8]
001102e0  adds       r0, r6, #1
001102e2  sxtb       r6, r0
001102e4  ldr        r0, [pc, #0x14]
001102e6  ldrb       r0, [r0]
001102e8  cmp        r6, r0
001102ea  blt        #0x11024e
001102ec  pop        {r4, r5, r6, pc}
001102ee  movs       r0, r0
001102f0  lsls       r0, r4, #5
001102f2  movs       r0, r4
001102f4  cmp        r7, #0xbc
001102f6  movs       r0, r4
001102f8  lsls       r5, r4, #5
001102fa  movs       r0, r4
001102fc  lsls       r4, r4, #5
001102fe  movs       r0, r4
00110300  movw       ip, #0x1001
00110304  movt       ip, #0x1802
00110308  bx         ip
0011030a  movw       ip, #0x103f
0011030e  movt       ip, #0x1804
00110312  bx         ip
00110314  movw       ip, #0x1b4d
00110318  movt       ip, #0x18d6
0011031c  bx         ip
0011031e  movw       ip, #0x1a01
00110322  movt       ip, #0x18de
00110326  bx         ip
00110328  movw       ip, #0x1c25
0011032c  movt       ip, #0x18b4
00110330  bx         ip
00110332  movw       ip, #0x1a01
00110336  movt       ip, #0x18b4
0011033a  bx         ip
0011033c  movw       ip, #0x1bcd
00110340  movt       ip, #0x18a4
00110344  bx         ip
00110346  ldr        r5, [pc, #0x104]
00110348  str        r0, [r0, r0]
0011034a  lsls       r5, r1, #1
