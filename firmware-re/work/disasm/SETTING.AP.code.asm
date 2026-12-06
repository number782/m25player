; SETTING.AP  code seg file=0x2800..0x2a34 runtime=0x110000..0x110234 mode=arm32 insns=253 skipped=0
00110000  push       {r1, r2, r3, r4, r5, lr}
00110002  mov        r5, r0
00110004  movs       r3, #0x10
00110006  movs       r2, #0
00110008  mov        r1, r2
0011000a  mov        r0, r2
0011000c  bl         #0x11011a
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
00110030  bl         #0x110104
00110034  movs       r3, #0xd
00110036  mov        r2, r4
00110038  ldr        r0, [pc, #0x34]
0011003a  ldrb       r1, [r0]
0011003c  mov        r0, sp
0011003e  bl         #0x11011a
00110042  cmp        r0, #0
00110044  bge        #0x110064
00110046  movs       r3, #0x11
00110048  movs       r2, #0
0011004a  mov        r1, r2
0011004c  mov        r0, r4
0011004e  bl         #0x11011a
00110052  movs       r3, #0x34
00110054  movs       r2, #0
00110056  mov        r1, r2
00110058  mov        r0, r2
0011005a  bl         #0x110104
0011005e  mov.w      r0, #-1
00110062  b          #0x11001a
00110064  movs       r0, #0
00110066  b          #0x11001a
00110068  lsls       r5, r6, #1
0011006a  movs       r1, r2
0011006c  movs       r0, r5
0011006e  movs       r0, r4
00110070  movs       r4, r5
00110072  movs       r0, r4
00110074  push       {r4, r5, r6, lr}
00110076  mov        r4, r0
00110078  movs       r1, #0
0011007a  mov        r0, r4
0011007c  bl         #0x11020c
00110080  sxtb       r5, r0
00110082  movs       r3, #0xe
00110084  movs       r2, #0
00110086  mov        r1, r2
00110088  mov        r0, r5
0011008a  bl         #0x11011a
0011008e  movs       r0, #0
00110090  pop        {r4, r5, r6, pc}
00110092  movs       r0, r0
00110094  push       {r3, r4, r5, lr}
00110096  mov        r4, r0
00110098  bl         #0x110154
0011009c  ldr        r0, [pc, #0x30]
0011009e  ldr        r0, [r0]
001100a0  ldrb       r0, [r0, #2]
001100a2  cmp        r0, #1
001100a4  bne        #0x1100ae
001100a6  mov        r0, sp
001100a8  bl         #0x11012e
001100ac  nop        
001100ae  ldr        r1, [pc, #0x20]
001100b0  ldr        r1, [r1]
001100b2  ldrb       r0, [r1, #3]
001100b4  movs       r3, #0x19
001100b6  movs       r2, #0
001100b8  mov        r1, r4
001100ba  bl         #0x110104
001100be  cbnz       r0, #0x1100ca
001100c0  mov        r0, r4
001100c2  bl         #0x110216
001100c6  movs       r0, #1
001100c8  pop        {r3, r4, r5, pc}
001100ca  movs       r0, #0
001100cc  b          #0x1100c8
001100ce  movs       r0, r0
001100d0  lsls       r0, r0, #1
001100d2  movs       r0, r4
001100d4  push       {r3, r4, r5, lr}
001100d6  mov        r4, r0
001100d8  movs       r3, #0x19
001100da  movs       r2, #0
001100dc  mov        r1, sp
001100de  movs       r0, #4
001100e0  bl         #0x110104
001100e4  cbnz       r0, #0x1100fe
001100e6  ldr        r0, [sp]
001100e8  strb       r0, [r4]
001100ea  ldr        r0, [sp]
001100ec  lsrs       r0, r0, #8
001100ee  strb       r0, [r4, #2]
001100f0  ldr        r0, [sp]
001100f2  lsrs       r1, r0, #0x10
001100f4  strh       r1, [r4, #4]
001100f6  mov        r0, r4
001100f8  bl         #0x110220
001100fc  pop        {r3, r4, r5, pc}
001100fe  movs       r0, #0
00110100  b          #0x1100fc
00110102  movs       r0, r0
00110104  svc        #0xf
00110106  svc        #0xb
00110108  svc        #0x41
0011010a  svc        #0x11
0011010c  svc        #6
0011010e  svc        #2
00110110  svc        #0x41
00110112  svc        #0x40
00110114  svc        #0x40
00110116  svc        #0x42
00110118  svc        #0x40
0011011a  svc        #0x10
0011011c  svc        #7
0011011e  svc        #9
00110120  svc        #0xa
00110122  svc        #8
00110124  svc        #1
00110126  svc        #0x41
00110128  svc        #0x43
0011012a  svc        #0x45
0011012c  svc        #0
0011012e  push       {r2, r3, r4, lr}
00110130  mov        r4, r0
00110132  movs       r0, #0
00110134  strh       r0, [r4]
00110136  movs       r3, #0x19
00110138  movs       r2, #0
0011013a  mov        r1, r4
0011013c  movs       r0, #3
0011013e  bl         #0x110104
00110142  cbnz       r0, #0x110150
00110144  ldrh       r0, [r4]
00110146  str        r0, [sp]
00110148  mov        r0, sp
0011014a  bl         #0x11022a
0011014e  pop        {r2, r3, r4, pc}
00110150  movs       r0, #0
00110152  b          #0x11014e
00110154  push       {r4, r5, r6, lr}
00110156  movs       r6, #0
00110158  b          #0x1101f0
0011015a  ldr        r0, [pc, #0xa0]
0011015c  ldr        r0, [r0]
0011015e  add.w      r4, r0, r6, lsl #4
00110162  ldrb       r0, [r4, #1]
00110164  cmp        r0, #1
00110166  beq        #0x110170
00110168  ldr        r0, [pc, #0x94]
0011016a  ldrb       r0, [r0, #8]
0011016c  cmp        r0, #2
0011016e  beq        #0x1101ec
00110170  ldrb       r0, [r4, #5]
00110172  ldr        r1, [pc, #0x90]
00110174  ldrb       r1, [r1]
00110176  cmp        r0, r1
00110178  beq        #0x110180
0011017a  ldrb       r0, [r4, #5]
0011017c  cmp        r0, #0xff
0011017e  bne        #0x1101ec
00110180  movs       r3, #0x1c
00110182  movs       r2, #0
00110184  mov        r1, r2
00110186  mov        r0, r2
00110188  bl         #0x110104
0011018c  mov        r5, r0
0011018e  ldr        r0, [r4, #8]
00110190  cmp        r0, r5
00110192  bhi        #0x1101d0
00110194  ldrb       r0, [r4]
00110196  cbnz       r0, #0x1101d0
00110198  ldr        r0, [r4, #0xc]
0011019a  cbz        r0, #0x1101d0
0011019c  ldrh       r0, [r4, #2]
0011019e  ldr        r1, [r4, #8]
001101a0  subs       r1, r5, r1
001101a2  cmp        r0, r1
001101a4  bls        #0x1101b0
001101a6  ldrh       r1, [r4, #2]
001101a8  ldr        r0, [r4, #8]
001101aa  add        r0, r1
001101ac  str        r0, [r4, #8]
001101ae  b          #0x1101c2
001101b0  movs       r3, #0x1c
001101b2  movs       r2, #0
001101b4  mov        r1, r2
001101b6  mov        r0, r2
001101b8  bl         #0x110104
001101bc  ldrh       r1, [r4, #2]
001101be  add        r0, r1
001101c0  str        r0, [r4, #8]
001101c2  ldrb       r0, [r4, #4]
001101c4  cmp        r0, #1
001101c6  bne        #0x1101cc
001101c8  movs       r0, #2
001101ca  strb       r0, [r4]
001101cc  ldr        r0, [r4, #0xc]
001101ce  blx        r0
001101d0  ldrh       r1, [r4, #2]
001101d2  ldr        r0, [r4, #8]
001101d4  subs       r0, r0, r1
001101d6  cmp        r0, r5
001101d8  blo        #0x1101ec
001101da  movs       r3, #0x1c
001101dc  movs       r2, #0
001101de  mov        r1, r2
001101e0  mov        r0, r2
001101e2  bl         #0x110104
001101e6  ldrh       r1, [r4, #2]
001101e8  add        r0, r1
001101ea  str        r0, [r4, #8]
001101ec  adds       r0, r6, #1
001101ee  sxtb       r6, r0
001101f0  ldr        r0, [pc, #0x14]
001101f2  ldrb       r0, [r0]
001101f4  cmp        r6, r0
001101f6  blt        #0x11015a
001101f8  pop        {r4, r5, r6, pc}
001101fa  movs       r0, r0
001101fc  lsls       r4, r0, #1
001101fe  movs       r0, r4
00110200  cmp        r7, #0xbc
00110202  movs       r0, r4
00110204  lsls       r1, r1, #1
00110206  movs       r0, r4
00110208  lsls       r0, r1, #1
0011020a  movs       r0, r4
0011020c  movw       ip, #0x1001
00110210  movt       ip, #0x1802
00110214  bx         ip
00110216  movw       ip, #0x1c25
0011021a  movt       ip, #0x18b4
0011021e  bx         ip
00110220  movw       ip, #0x1a01
00110224  movt       ip, #0x18b4
00110228  bx         ip
0011022a  movw       ip, #0x1a6d
0011022e  movt       ip, #0x18a4
00110232  bx         ip
