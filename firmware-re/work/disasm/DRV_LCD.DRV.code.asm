; DRV_LCD.DRV  code seg file=0x800..0xecc runtime=0x119700..0x119dcc mode=arm32 insns=717 skipped=7
; export=0x202e98 init=0x13800001 exit=0x13800041 data=0x202e80..0x202ed0 extra(file off,size)=0x1800,0x0
00119700  push       {r4, lr}
00119702  mov        r4, r0
00119704  ldr        r0, [pc, #0x188]
00119706  ldr        r0, [r0]
00119708  ldr        r1, [pc, #0x188]
0011970a  ands       r0, r1
0011970c  orr        r0, r0, #1
00119710  ldr        r1, [pc, #0x17c]
00119712  str        r0, [r1]
00119714  mov        r0, r1
00119716  str        r4, [r0, #0x14]
00119718  movs       r3, #0x1e
0011971a  movs       r2, #0
0011971c  mov        r1, r2
0011971e  movs       r0, #2
00119720  bl         #0x119d94
00119724  pop        {r4, pc}
00119726  push       {r4, r5, r6, r7, lr}
00119728  mov        r3, r0
0011972a  mov        r4, r2
0011972c  cmp        r4, #1
0011972e  bne        #0x11976a
00119730  ldr        r7, [pc, #0x15c]
00119732  ldr        r7, [r7]
00119734  ldr.w      ip, [pc, #0x160]
00119738  and.w      r7, r7, ip
0011973c  orr        r7, r7, #0x40
00119740  orr        r7, r7, #0x100000
00119744  ldr.w      ip, [pc, #0x148]
00119748  str.w      r7, [ip]
0011974c  movs       r0, #0
0011974e  b          #0x119764
00119750  movs       r7, #0
00119752  ldr.w      ip, [pc, #0x13c]
00119756  str.w      r7, [ip, #0x10]
0011975a  ldrb       r7, [r3, r0]
0011975c  str.w      r7, [ip, #0x14]
00119760  adds       r7, r0, #1
00119762  uxth       r0, r7
00119764  cmp        r0, r1
00119766  blt        #0x119750
00119768  b          #0x1197d0
0011976a  mov        r7, r1
0011976c  add.w      ip, r1, r7, lsr #31
00119770  asr.w      ip, ip, #1
00119774  sub.w      ip, r1, ip, lsl #1
00119778  cmp.w      ip, #0
0011977c  beq        #0x119780
0011977e  pop        {r4, r5, r6, r7, pc}
00119780  ldr        r7, [pc, #0x10c]
00119782  ldr        r7, [r7]
00119784  ldr.w      ip, [pc, #0x114]
00119788  and.w      r7, r7, ip
0011978c  orr        r7, r7, #0x40
00119790  ldr.w      ip, [pc, #0xfc]
00119794  str.w      r7, [ip]
00119798  movs       r0, #0
0011979a  b          #0x1197cc
0011979c  ldrb       r7, [r3, r0]
0011979e  and        r7, r7, #0xf8
001197a2  lsls       r5, r7, #0x10
001197a4  ldrb       r7, [r3, r0]
001197a6  lsls       r7, r7, #0x1d
001197a8  lsrs       r2, r7, #0x1a
001197aa  adds       r7, r0, #1
001197ac  ldrb       r7, [r3, r7]
001197ae  add.w      r2, r2, r7, lsr #5
001197b2  lsls       r2, r2, #0xa
001197b4  adds       r7, r0, #1
001197b6  ldrb       r7, [r3, r7]
001197b8  lsls       r7, r7, #0x1b
001197ba  lsrs       r6, r7, #0x18
001197bc  adds       r7, r5, r2
001197be  add        r7, r6
001197c0  ldr.w      ip, [pc, #0xcc]
001197c4  str.w      r7, [ip, #0x14]
001197c8  adds       r7, r0, #2
001197ca  uxth       r0, r7
001197cc  cmp        r0, r1
001197ce  blt        #0x11979c
001197d0  nop        
001197d2  b          #0x11977e
001197d4  push.w     {r4, r5, r6, r7, r8, lr}
001197d8  mov        r7, r0
001197da  mov        r4, r1
001197dc  mov        r8, r2
001197de  bl         #0x119b7c
001197e2  ldr        r0, [pc, #0xbc]
001197e4  ldr        r0, [r0]
001197e6  mov        r5, r0
001197e8  mov        r6, r0
001197ea  movw       r0, #0x133
001197ee  bics       r5, r0
001197f0  orr        r5, r5, #1
001197f4  ldr        r0, [pc, #0xa8]
001197f6  str        r5, [r0]
001197f8  movw       r0, #0xffff
001197fc  and.w      r1, r0, r4, lsl #1
00119800  movs       r2, #0
00119802  mov        r0, r7
00119804  bl         #0x119726
00119808  ldr        r0, [pc, #0x94]
0011980a  str        r6, [r0]
0011980c  bl         #0x119baa
00119810  pop.w      {r4, r5, r6, r7, r8, pc}
00119814  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00119818  mov        r4, r0
0011981a  mov        r6, r1
0011981c  mov        sb, r2
0011981e  bl         #0x119b7c
00119822  ldr        r0, [pc, #0x7c]
00119824  ldr        r0, [r0]
00119826  mov        r5, r0
00119828  mov        r8, r0
0011982a  movw       r0, #0x103
0011982e  bics       r5, r0
00119830  orr        r5, r5, #1
00119834  ldr        r0, [pc, #0x68]
00119836  str        r5, [r0]
00119838  movs       r0, #0x2e
0011983a  bl         #0x119700
0011983e  ldr        r0, [pc, #0x50]
00119840  ldr        r0, [r0]
00119842  ldr        r1, [pc, #0x60]
00119844  ands       r0, r1
00119846  orr        r0, r0, #0x40
0011984a  ldr        r1, [pc, #0x44]
0011984c  str        r0, [r1]
0011984e  mov        r0, r1
00119850  ldrb       r0, [r0, #0x14]
00119852  movs       r7, #0
00119854  b          #0x11987c
00119856  ldr        r0, [pc, #0x38]
00119858  ldrb       r0, [r0, #0x14]
0011985a  and        r0, r0, #0xf8
0011985e  lsls       r0, r0, #8
00119860  ldr        r1, [pc, #0x2c]
00119862  ldrb       r1, [r1, #0x14]
00119864  and        r1, r1, #0xfc
00119868  orr.w      r0, r0, r1, lsl #3
0011986c  ldr        r1, [pc, #0x20]
0011986e  ldrb       r1, [r1, #0x14]
00119870  orr.w      r0, r0, r1, lsr #3
00119874  strh       r0, [r4]
00119876  adds       r4, r4, #2
00119878  adds       r0, r7, #1
0011987a  uxth       r7, r0
0011987c  cmp        r7, r6
0011987e  blt        #0x119856
00119880  ldr        r0, [pc, #0x1c]
00119882  str.w      r8, [r0]
00119886  bl         #0x119baa
0011988a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011988e  movs       r0, r0
00119890  movs       r0, r0
00119892  stm        r0!, {r1, r3, r4}
00119894  .data      ; 3fff
00119896  b          #0x119898
00119898  .data      ; 3fff
0011989a  b          #0x11987c
0011989c  .data      ; 37ff
0011989e  b          #0x119840
001198a0  asrs       r0, r0, #0x20
001198a2  .data      ; 00c0
001198a4  .data      ; 3fff
001198a6  b          #0x119868
001198a8  ldr        r1, [pc, #0x110]
001198aa  ldr        r0, [r1, #4]
001198ac  bic        r1, r0, #0x1f
001198b0  adds       r0, r1, #2
001198b2  ldr        r1, [pc, #0x108]
001198b4  str        r0, [r1, #4]
001198b6  ldr        r0, [r1, #8]
001198b8  bic        r1, r0, #0x1f
001198bc  adds       r0, r1, #2
001198be  ldr        r1, [pc, #0xfc]
001198c0  str        r0, [r1, #8]
001198c2  ldr        r0, [r1, #0xc]
001198c4  bic        r1, r0, #0x1f
001198c8  adds       r0, r1, #2
001198ca  ldr        r1, [pc, #0xf0]
001198cc  str        r0, [r1, #0xc]
001198ce  ldr        r0, [r1, #0x10]
001198d0  bic        r1, r0, #0x1f
001198d4  adds       r0, r1, #2
001198d6  ldr        r1, [pc, #0xe4]
001198d8  str        r0, [r1, #0x10]
001198da  ldr        r0, [r1, #0x14]
001198dc  bic        r1, r0, #0x1f
001198e0  adds       r0, r1, #2
001198e2  ldr        r1, [pc, #0xd8]
001198e4  str        r0, [r1, #0x14]
001198e6  ldr        r0, [r1, #0x18]
001198e8  bic        r1, r0, #0x1f
001198ec  adds       r0, r1, #2
001198ee  ldr        r1, [pc, #0xcc]
001198f0  str        r0, [r1, #0x18]
001198f2  ldr        r0, [r1, #0x1c]
001198f4  bic        r1, r0, #0x1f
001198f8  adds       r0, r1, #2
001198fa  ldr        r1, [pc, #0xc0]
001198fc  str        r0, [r1, #0x1c]
001198fe  ldr        r0, [r1, #0x20]
00119900  bic        r1, r0, #0x1f
00119904  adds       r0, r1, #2
00119906  ldr        r1, [pc, #0xb4]
00119908  str        r0, [r1, #0x20]
0011990a  ldr        r0, [r1, #0x24]
0011990c  bic        r1, r0, #0x1f
00119910  adds       r0, r1, #2
00119912  ldr        r1, [pc, #0xa8]
00119914  str        r0, [r1, #0x24]
00119916  ldr        r0, [r1, #0x2c]
00119918  bic        r1, r0, #0x1f
0011991c  adds       r0, r1, #2
0011991e  ldr        r1, [pc, #0x9c]
00119920  str        r0, [r1, #0x2c]
00119922  ldr        r0, [r1, #0x30]
00119924  bic        r1, r0, #0x1f
00119928  adds       r0, r1, #2
0011992a  ldr        r1, [pc, #0x90]
0011992c  str        r0, [r1, #0x30]
0011992e  movs       r2, #0x40
00119930  str.w      r2, [r1, #0xb0]
00119934  bx         lr
00119936  ldr        r1, [pc, #0x88]
00119938  ldr        r1, [r1]
0011993a  bic        r1, r1, #0x10000000
0011993e  ldr        r2, [pc, #0x80]
00119940  str        r1, [r2]
00119942  ldr        r1, [pc, #0x80]
00119944  ldr        r0, [r1]
00119946  bic        r2, r0, #0x800
0011994a  str        r2, [r1]
0011994c  bx         lr
0011994e  ldr        r1, [pc, #0x70]
00119950  ldr        r1, [r1]
00119952  orr        r1, r1, #0x10000000
00119956  ldr        r2, [pc, #0x68]
00119958  str        r1, [r2]
0011995a  ldr        r1, [pc, #0x68]
0011995c  ldr        r0, [r1]
0011995e  orr        r2, r0, #0x800
00119962  str        r2, [r1]
00119964  bx         lr
00119966  push       {r4, r5, lr}
00119968  mov        r3, r0
0011996a  ldr        r4, [pc, #0x5c]
0011996c  strb       r3, [r4]
0011996e  ldr        r4, [pc, #0x50]
00119970  ldr        r0, [r4]
00119972  cbnz       r3, #0x11997a
00119974  bic        r0, r0, #0x700
00119978  b          #0x119982
0011997a  bic        r0, r0, #0x700
0011997e  orr        r0, r0, #0x400
00119982  ldr        r4, [pc, #0x48]
00119984  ands       r0, r4
00119986  ldr        r4, [pc, #0x48]
00119988  orrs       r0, r4
0011998a  ldr        r4, [pc, #0x34]
0011998c  str        r0, [r4]
0011998e  cbnz       r3, #0x1199a2
00119990  mov.w      r4, #0x9600
00119994  ldr        r5, [pc, #0x3c]
00119996  str        r4, [r5]
00119998  mov.w      r4, #0x20002
0011999c  ldr        r5, [pc, #0x38]
0011999e  str        r4, [r5]
001199a0  b          #0x1199b8
001199a2  ldr        r4, [pc, #0x38]
001199a4  ldr        r5, [pc, #0x20]
001199a6  ldrb       r5, [r5]
001199a8  ldr.w      r4, [r4, r5, lsl #2]
001199ac  ldr        r5, [pc, #0x30]
001199ae  str        r4, [r5]
001199b0  mov.w      r4, #0x4000400
001199b4  ldr        r5, [pc, #0x20]
001199b6  str        r4, [r5]
001199b8  pop        {r4, r5, pc}
001199ba  bx         lr
001199bc  movs       r0, r0
001199be  stm        r0!, {r2, r3, r4}
001199c0  movs       r0, r0
001199c2  stm        r0!, {r1, r3, r4}
001199c4  lsls       r4, r0, #8
001199c6  stm        r0!, {r2, r3, r4}
001199c8  cmp        r6, #0x8e
001199ca  movs       r0, r4
001199cc  .data      ; feff
001199ce  vext.32    d16, d31, d1, #0
001199d2  lsrs       r0, r4, #0x20
001199d4  lsls       r0, r0, #8
001199d6  stm        r0!, {r0, r1, r2}
001199d8  movs       r0, r0
001199da  stm        r0!, {r0, r1, r2}
001199dc  ldr        r5, [sp, #0x300]
001199de  movs       r1, r2
001199e0  asrs       r0, r0, #0x20
001199e2  stm        r0!, {r0, r1, r2}
001199e4  ldr        r3, [pc, #0x174]
001199e6  ldrb       r3, [r3]
001199e8  cbnz       r3, #0x119a2c
001199ea  cmp.w      r0, #0x200000
001199ee  blo        #0x1199fc
001199f0  cmp.w      r0, #0x208000
001199f4  bhs        #0x1199fc
001199f6  add.w      r0, r0, #0xfe00000
001199fa  b          #0x119a26
001199fc  cmp.w      r0, #0x300000
00119a00  blo        #0x119a12
00119a02  cmp.w      r0, #0x308000
00119a06  bhs        #0x119a12
00119a08  sub.w      r3, r0, #0x300000
00119a0c  add.w      r0, r3, #0x18000000
00119a10  b          #0x119a26
00119a12  cmp.w      r0, #0x308000
00119a16  blo        #0x119a26
00119a18  cmp.w      r0, #0x20000000
00119a1c  bhi        #0x119a26
00119a1e  ubfx       r3, r0, #0, #0x11
00119a22  add.w      r0, r3, #0x100000
00119a26  ldr        r3, [pc, #0x138]
00119a28  str        r0, [r3]
00119a2a  b          #0x119a34
00119a2c  ldr        r3, [pc, #0x134]
00119a2e  str        r0, [r3, #8]
00119a30  str        r1, [r3, #0xc]
00119a32  str        r2, [r3, #0x10]
00119a34  bx         lr
00119a36  push       {r4, r5, r6, lr}
00119a38  mov        r4, r0
00119a3a  mov        r5, r1
00119a3c  mov        r6, r2
00119a3e  movs       r3, #0x2d
00119a40  movs       r2, #0
00119a42  mov        r1, r2
00119a44  mov        r0, r2
00119a46  bl         #0x119d94
00119a4a  ldr        r1, [pc, #0x11c]
00119a4c  str        r0, [r1]
00119a4e  ldr        r0, [pc, #0x11c]
00119a50  ldr        r0, [r0]
00119a52  bic        r0, r0, #0x1c0000
00119a56  orr        r0, r0, #0x8000000
00119a5a  orr        r0, r0, #0x80
00119a5e  orr        r0, r0, #0x200000
00119a62  orr        r0, r0, #1
00119a66  ldr        r1, [pc, #0x104]
00119a68  str        r0, [r1]
00119a6a  mov        r0, r1
00119a6c  ldr        r0, [r0, #0x24]
00119a6e  orr        r0, r0, #0x80000000
00119a72  str        r0, [r1, #0x24]
00119a74  ldr        r0, [pc, #0xe4]
00119a76  ldrb       r0, [r0]
00119a78  cbnz       r0, #0x119aba
00119a7a  cbnz       r4, #0x119a88
00119a7c  movs       r2, #0
00119a7e  mov        r1, r2
00119a80  ldr        r0, [pc, #0xec]
00119a82  bl         #0x1199e4
00119a86  b          #0x119a96
00119a88  cmp        r4, #1
00119a8a  bne        #0x119a96
00119a8c  movs       r2, #0
00119a8e  mov        r1, r2
00119a90  ldr        r0, [pc, #0xe0]
00119a92  bl         #0x1199e4
00119a96  ldr        r0, [pc, #0xd4]
00119a98  adds       r0, #0x14
00119a9a  ldr        r1, [pc, #0xc4]
00119a9c  adds       r1, #8
00119a9e  str        r0, [r1]
00119aa0  mov.w      r0, #0x9600
00119aa4  ldr        r1, [pc, #0xd0]
00119aa6  str.w      r0, [r1, #0x200]
00119aaa  mov        r0, r1
00119aac  ldr.w      r0, [r0, #0x204]
00119ab0  orr        r0, r0, #1
00119ab4  str.w      r0, [r1, #0x204]
00119ab8  b          #0x119ac6
00119aba  ldr        r0, [pc, #0xa8]
00119abc  ldr        r0, [r0, #4]
00119abe  orr        r0, r0, #1
00119ac2  ldr        r1, [pc, #0xa0]
00119ac4  str        r0, [r1, #4]
00119ac6  bl         #0x119936
00119aca  ldr        r0, [pc, #0xa0]
00119acc  ldr        r0, [r0]
00119ace  orr        r0, r0, #0x1000000
00119ad2  ldr        r1, [pc, #0x98]
00119ad4  str        r0, [r1]
00119ad6  ldr        r0, [pc, #0x84]
00119ad8  ldrb       r0, [r0]
00119ada  cbnz       r0, #0x119aee
00119adc  nop        
00119ade  ldr        r0, [pc, #0x80]
00119ae0  subs       r0, r0, #4
00119ae2  ldr        r0, [r0]
00119ae4  and        r0, r0, #1
00119ae8  cmp        r0, #0
00119aea  bne        #0x119ade
00119aec  b          #0x119afc
00119aee  nop        
00119af0  ldr        r0, [pc, #0x70]
00119af2  ldr        r0, [r0, #4]
00119af4  and        r0, r0, #1
00119af8  cmp        r0, #0
00119afa  bne        #0x119af0
00119afc  nop        
00119afe  ldr        r0, [pc, #0x6c]
00119b00  ldr        r0, [r0, #0x24]
00119b02  and        r0, r0, #0x80000000
00119b06  cmp        r0, #0
00119b08  beq        #0x119afe
00119b0a  bl         #0x11994e
00119b0e  ldr        r0, [pc, #0x5c]
00119b10  ldr        r0, [r0, #0x24]
00119b12  orr        r0, r0, #0x80000000
00119b16  ldr        r1, [pc, #0x54]
00119b18  str        r0, [r1, #0x24]
00119b1a  movs       r3, #0x2e
00119b1c  movs       r2, #0
00119b1e  mov        r1, r2
00119b20  ldr        r0, [pc, #0x44]
00119b22  ldr        r0, [r0]
00119b24  bl         #0x119d94
00119b28  movs       r0, #1
00119b2a  pop        {r4, r5, r6, pc}
00119b2c  push       {r4, r5, lr}
00119b2e  mov        r3, r0
00119b30  ldr        r4, [pc, #0x28]
00119b32  ldrb       r4, [r4]
00119b34  cbnz       r4, #0x119b44
00119b36  movs       r0, #2
00119b38  mul        r4, r3, r0
00119b3c  ldr        r5, [pc, #0x20]
00119b3e  adds       r5, #0x10
00119b40  str        r4, [r5]
00119b42  b          #0x119b58
00119b44  movs       r0, #4
00119b46  mul        r4, r3, r0
00119b4a  ldr        r5, [pc, #0x18]
00119b4c  str        r4, [r5, #0x18]
00119b4e  mul        r4, r1, r0
00119b52  orr.w      r4, r4, r4, lsl #16
00119b56  str        r4, [r5, #0x14]
00119b58  pop        {r4, r5, pc}
00119b5a  movs       r0, r0
00119b5c  cmp        r6, #0x8e
00119b5e  movs       r0, r4
00119b60  lsls       r0, r1, #8
00119b62  stm        r0!, {r0, r1, r2}
00119b64  asrs       r0, r0, #0x20
00119b66  stm        r0!, {r0, r1, r2}
00119b68  cmp        r6, #0x88
00119b6a  movs       r0, r4
00119b6c  movs       r0, r0
00119b6e  stm        r0!, {r1, r3, r4}
00119b70  str        r0, [r0, #0x70]
00119b72  movs       r0, r6
00119b74  ldr        r7, [pc, #0]
00119b76  movs       r0, r6
00119b78  movs       r0, r0
00119b7a  stm        r0!, {r0, r1, r2}
00119b7c  push       {r4, lr}
00119b7e  ldr        r0, [pc, #0x200]
00119b80  ldrb       r0, [r0]
00119b82  cbnz       r0, #0x119b9c
00119b84  movs       r3, #0x2d
00119b86  movs       r2, #0
00119b88  mov        r1, r2
00119b8a  mov        r0, r2
00119b8c  bl         #0x119d94
00119b90  ldr        r1, [pc, #0x1f0]
00119b92  str        r0, [r1]
00119b94  bl         #0x1198a8
00119b98  bl         #0x119936
00119b9c  ldr        r0, [pc, #0x1e0]
00119b9e  ldrb       r0, [r0]
00119ba0  adds       r0, r0, #1
00119ba2  sxtb       r0, r0
00119ba4  ldr        r1, [pc, #0x1d8]
00119ba6  strb       r0, [r1]
00119ba8  pop        {r4, pc}
00119baa  push       {r4, lr}
00119bac  ldr        r0, [pc, #0x1d0]
00119bae  ldrb       r0, [r0]
00119bb0  subs       r0, r0, #1
00119bb2  sxtb       r0, r0
00119bb4  ldr        r1, [pc, #0x1c8]
00119bb6  strb       r0, [r1]
00119bb8  mov        r0, r1
00119bba  ldrb       r0, [r0]
00119bbc  cbnz       r0, #0x119bd2
00119bbe  bl         #0x11994e
00119bc2  movs       r3, #0x2e
00119bc4  movs       r2, #0
00119bc6  mov        r1, r2
00119bc8  ldr        r0, [pc, #0x1b8]
00119bca  ldr        r0, [r0]
00119bcc  bl         #0x119d94
00119bd0  b          #0x119be2
00119bd2  ldr        r0, [pc, #0x1ac]
00119bd4  ldrsb.w    r0, [r0]
00119bd8  cmp        r0, #0
00119bda  bge        #0x119be2
00119bdc  movs       r0, #0
00119bde  ldr        r1, [pc, #0x1a0]
00119be0  strb       r0, [r1]
00119be2  pop        {r4, pc}
00119be4  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00119be8  mov        r4, r0
00119bea  mov        sl, r1
00119bec  mov        fp, r2
00119bee  movs       r0, #0
00119bf0  str        r0, [sp]
00119bf2  mov        sb, r0
00119bf4  bl         #0x119b7c
00119bf8  ldrb       r5, [r4]
00119bfa  ldrb       r0, [r4]
00119bfc  ldrb       r1, [r4, #4]
00119bfe  add        r0, r1
00119c00  subs       r0, r0, #1
00119c02  uxtb       r6, r0
00119c04  ldrb       r7, [r4, #2]
00119c06  ldrb       r0, [r4, #2]
00119c08  ldrb       r1, [r4, #6]
00119c0a  add        r0, r1
00119c0c  subs       r0, r0, #1
00119c0e  and        r8, r0, #0xff
00119c12  ldr        r0, [pc, #0x174]
00119c14  ldrb       r0, [r0]
00119c16  cmp        r0, #3
00119c18  bne        #0x119c20
00119c1a  mov.w      sb, #1
00119c1e  b          #0x119c66
00119c20  ldr        r0, [pc, #0x164]
00119c22  ldrb       r0, [r0]
00119c24  cmp        r0, #5
00119c26  bne        #0x119c48
00119c28  ldrb       r5, [r4, #2]
00119c2a  ldrb       r0, [r4, #2]
00119c2c  ldrb       r1, [r4, #6]
00119c2e  add        r0, r1
00119c30  subs       r0, r0, #1
00119c32  uxtb       r6, r0
00119c34  ldrb       r7, [r4]
00119c36  ldrb       r0, [r4]
00119c38  ldrb       r1, [r4, #4]
00119c3a  add        r0, r1
00119c3c  subs       r0, r0, #1
00119c3e  and        r8, r0, #0xff
00119c42  mov.w      sb, #1
00119c46  b          #0x119c66
00119c48  ldr        r0, [pc, #0x13c]
00119c4a  ldrb       r0, [r0]
00119c4c  cmp        r0, #2
00119c4e  bne        #0x119c66
00119c50  ldrh       r0, [r4, #2]
00119c52  ldrh       r1, [r4, #6]
00119c54  add        r0, r1
00119c56  rsb.w      r0, r0, #0xa0
00119c5a  uxtb       r7, r0
00119c5c  ldrh       r0, [r4, #2]
00119c5e  rsb.w      r0, r0, #0x9f
00119c62  and        r8, r0, #0xff
00119c66  cmp.w      sb, #1
00119c6a  bne        #0x119c78
00119c6c  uxtb       r5, r5
00119c6e  uxtb       r6, r6
00119c70  uxtb       r7, r7
00119c72  and        r8, r8, #0xff
00119c76  b          #0x119c82
00119c78  uxtb       r5, r5
00119c7a  uxtb       r6, r6
00119c7c  uxtb       r7, r7
00119c7e  and        r8, r8, #0xff
00119c82  movs       r0, #0x2a
00119c84  bl         #0x119700
00119c88  strb.w     r5, [sp, #1]
00119c8c  strb.w     r6, [sp, #3]
00119c90  movs       r2, #1
00119c92  movs       r1, #4
00119c94  mov        r0, sp
00119c96  bl         #0x119726
00119c9a  movs       r0, #0x2b
00119c9c  bl         #0x119700
00119ca0  strb.w     r7, [sp, #1]
00119ca4  strb.w     r8, [sp, #3]
00119ca8  movs       r2, #1
00119caa  movs       r1, #4
00119cac  mov        r0, sp
00119cae  bl         #0x119726
00119cb2  movs       r0, #0x2c
00119cb4  bl         #0x119700
00119cb8  bl         #0x119baa
00119cbc  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00119cc0  push       {r3, r4, r5, r6, r7, lr}
00119cc2  mov        r4, r0
00119cc4  mov        r5, r1
00119cc6  mov        r6, r2
00119cc8  bl         #0x119b7c
00119ccc  movs       r0, #0x36
00119cce  bl         #0x119700
00119cd2  ldr        r0, [pc, #0xb8]
00119cd4  strb       r4, [r0]
00119cd6  ldrb       r0, [r0]
00119cd8  cmp        r0, #6
00119cda  bhs        #0x119d2e
00119cdc  tbb        [pc, r0]
00119ce0  asrs       r3, r0, #0x14
00119ce2  lsrs       r1, r1, #0x1c
00119ce4  movs       r1, #0x1b
00119ce6  movs       r0, #0xc8
00119ce8  str        r0, [sp]
00119cea  movs       r0, #0
00119cec  ldr        r1, [pc, #0x98]
00119cee  strb       r0, [r1]
00119cf0  b          #0x119d30
00119cf2  movs       r0, #0x48
00119cf4  str        r0, [sp]
00119cf6  movs       r0, #2
00119cf8  ldr        r1, [pc, #0x8c]
00119cfa  strb       r0, [r1]
00119cfc  b          #0x119d30
00119cfe  movs       r0, #0xe8
00119d00  str        r0, [sp]
00119d02  movs       r0, #3
00119d04  ldr        r1, [pc, #0x80]
00119d06  strb       r0, [r1]
00119d08  b          #0x119d30
00119d0a  movs       r0, #0xa8
00119d0c  str        r0, [sp]
00119d0e  movs       r0, #3
00119d10  ldr        r1, [pc, #0x74]
00119d12  strb       r0, [r1]
00119d14  b          #0x119d30
00119d16  movs       r0, #0xe8
00119d18  str        r0, [sp]
00119d1a  movs       r0, #5
00119d1c  ldr        r1, [pc, #0x68]
00119d1e  strb       r0, [r1]
00119d20  b          #0x119d30
00119d22  movs       r0, #0x88
00119d24  str        r0, [sp]
00119d26  movs       r0, #5
00119d28  ldr        r1, [pc, #0x5c]
00119d2a  strb       r0, [r1]
00119d2c  b          #0x119d30
00119d2e  nop        
00119d30  nop        
00119d32  movs       r2, #1
00119d34  mov        r1, r2
00119d36  mov        r0, sp
00119d38  bl         #0x119726
00119d3c  bl         #0x119baa
00119d40  pop        {r3, r4, r5, r6, r7, pc}
00119d42  push       {r4, lr}
00119d44  mov        r2, r0
00119d46  ldr        r3, [pc, #0x48]
00119d48  ldr        r1, [r3, #0x34]
00119d4a  movw       r3, #0x30f
00119d4e  bics       r1, r3
00119d50  movs       r0, #1
00119d52  b          #0x119d62
00119d54  sdiv       r3, r2, r0
00119d58  cmp        r3, #0x1e
00119d5a  bgt        #0x119d5e
00119d5c  b          #0x119d66
00119d5e  adds       r3, r0, #1
00119d60  uxtb       r0, r3
00119d62  cmp        r0, #0xd
00119d64  blt        #0x119d54
00119d66  nop        
00119d68  cmp        r0, #0xd
00119d6a  blt        #0x119d6e
00119d6c  movs       r0, #0xc
00119d6e  orr        r3, r1, #0x200
00119d72  subs       r4, r0, #1
00119d74  orr.w      r1, r3, r4
00119d78  ldr        r3, [pc, #0x14]
00119d7a  str        r1, [r3, #0x34]
00119d7c  pop        {r4, pc}
00119d7e  movs       r0, r0
00119d80  cmp        r6, #0x91
00119d82  movs       r0, r4
00119d84  cmp        r6, #0x88
00119d86  movs       r0, r4
00119d88  cmp        r6, #0x8c
00119d8a  movs       r0, r4
00119d8c  cmp        r6, #0x90
00119d8e  movs       r0, r4
00119d90  asrs       r0, r0, #0x20
00119d92  .data      ; 00c0
00119d94  svc        #0xf
00119d96  svc        #0xb
00119d98  svc        #0x41
00119d9a  svc        #0x11
00119d9c  svc        #6
00119d9e  svc        #2
00119da0  svc        #0x41
00119da2  svc        #0x40
00119da4  svc        #0x40
00119da6  svc        #0x42
00119da8  svc        #0x40
00119daa  svc        #0x10
00119dac  svc        #7
00119dae  svc        #9
00119db0  svc        #0xa
00119db2  svc        #8
00119db4  svc        #1
00119db6  svc        #0x41
00119db8  svc        #0x43
00119dba  svc        #0x45
00119dbc  svc        #0
00119dbe  movs       r0, r0
00119dc0  movs       r0, r0
00119dc2  movs       r0, r0
00119dc4  movs       r0, r0
00119dc6  movs       r2, r0
00119dc8  movs       r0, r0
00119dca  movs       r3, r0
