; BTENGINE.AP  code seg file=0x2800..0x3910 runtime=0x10e800..0x10f910 mode=arm32 insns=1904 skipped=1
0010e800  push       {r1, r2, r3, r4, r5, lr}
0010e802  mov        r5, r0
0010e804  movs       r3, #0x10
0010e806  movs       r2, #0
0010e808  mov        r1, r2
0010e80a  mov        r0, r2
0010e80c  bl         #0x10f6d2
0010e810  sxtb       r4, r0
0010e812  adds       r0, r4, #1
0010e814  cbnz       r0, #0x10e81c
0010e816  mov.w      r0, #-1
0010e81a  pop        {r1, r2, r3, r4, r5, pc}
0010e81c  ldr        r0, [pc, #0x48]
0010e81e  str        r0, [sp]
0010e820  str        r5, [sp, #4]
0010e822  ldr        r0, [pc, #0x48]
0010e824  ldr        r0, [r0]
0010e826  str        r0, [sp, #8]
0010e828  movs       r3, #0x33
0010e82a  movs       r2, #0
0010e82c  mov        r1, r2
0010e82e  mov        r0, r2
0010e830  bl         #0x10f6bc
0010e834  movs       r3, #0xd
0010e836  mov        r2, r4
0010e838  ldr        r0, [pc, #0x34]
0010e83a  ldrb       r1, [r0]
0010e83c  mov        r0, sp
0010e83e  bl         #0x10f6d2
0010e842  cmp        r0, #0
0010e844  bge        #0x10e864
0010e846  movs       r3, #0x11
0010e848  movs       r2, #0
0010e84a  mov        r1, r2
0010e84c  mov        r0, r4
0010e84e  bl         #0x10f6d2
0010e852  movs       r3, #0x34
0010e854  movs       r2, #0
0010e856  mov        r1, r2
0010e858  mov        r0, r2
0010e85a  bl         #0x10f6bc
0010e85e  mov.w      r0, #-1
0010e862  b          #0x10e81a
0010e864  movs       r0, #0
0010e866  b          #0x10e81a
0010e868  ldrd       r0, r0, [r5], #-0x40
0010e86c  b          #0x10e2c8
0010e86e  movs       r0, r2
0010e870  b          #0x10e2d4
0010e872  movs       r0, r2
0010e874  push       {r4, r5, r6, lr}
0010e876  mov        r4, r0
0010e878  movs       r1, #0
0010e87a  mov        r0, r4
0010e87c  bl         #0x10f8cc
0010e880  sxtb       r5, r0
0010e882  movs       r3, #0xe
0010e884  movs       r2, #0
0010e886  mov        r1, r2
0010e888  mov        r0, r5
0010e88a  bl         #0x10f6d2
0010e88e  movs       r0, #0
0010e890  pop        {r4, r5, r6, pc}
0010e892  movs       r0, r0
0010e894  push       {r4, r5, r6, lr}
0010e896  movs       r5, #0
0010e898  b          #0x10e8ca
0010e89a  ldr        r0, [pc, #0x38]
0010e89c  ldrb       r0, [r0]
0010e89e  cbz        r0, #0x10e8a4
0010e8a0  bl         #0x10f8d6
0010e8a4  ldr        r0, [pc, #0x30]
0010e8a6  ldr        r0, [r0]
0010e8a8  ldrb       r4, [r0]
0010e8aa  cmp        r4, #0xff
0010e8ac  beq        #0x10e8b4
0010e8ae  mov        r0, r4
0010e8b0  bl         #0x10f8e0
0010e8b4  bl         #0x10e8dc
0010e8b8  mov        r5, r0
0010e8ba  cbz        r5, #0x10e8be
0010e8bc  b          #0x10e8cc
0010e8be  movs       r3, #0x31
0010e8c0  movs       r2, #0
0010e8c2  mov        r1, r2
0010e8c4  movs       r0, #1
0010e8c6  bl         #0x10f6bc
0010e8ca  b          #0x10e89a
0010e8cc  nop        
0010e8ce  mov        r0, r5
0010e8d0  pop        {r4, r5, r6, pc}
0010e8d2  movs       r0, r0
0010e8d4  b          #0x10e30c
0010e8d6  movs       r0, r2
0010e8d8  b          #0x10e2f4
0010e8da  movs       r0, r2
0010e8dc  push       {r0, r1, r2, r3, r4, r5, r6, lr}
0010e8de  movs       r5, #0
0010e8e0  mov        r0, sp
0010e8e2  bl         #0x10ea7c
0010e8e6  cmp        r0, #1
0010e8e8  bne        #0x10e8f6
0010e8ea  ldr        r4, [sp]
0010e8ec  str        r4, [sp]
0010e8ee  mov        r0, sp
0010e8f0  bl         #0x10f8ea
0010e8f4  mov        r5, r0
0010e8f6  mov        r0, r5
0010e8f8  add        sp, #0x10
0010e8fa  pop        {r4, r5, r6, pc}
0010e8fc  ldr        r0, [pc, #0x14]
0010e8fe  ldr        r0, [r0, #0x7c]
0010e900  bic        r1, r0, #0x80
0010e904  ldr        r0, [pc, #0xc]
0010e906  str        r1, [r0, #0x7c]
0010e908  ldr        r0, [r0, #0x7c]
0010e90a  orr        r1, r0, #0x40
0010e90e  ldr        r0, [pc, #4]
0010e910  str        r1, [r0, #0x7c]
0010e912  bx         lr
0010e914  movs       r4, r0
0010e916  stm        r0!, {r2, r3, r4}
0010e918  push       {r4, lr}
0010e91a  movs       r4, #0
0010e91c  ldr        r0, [pc, #0x144]
0010e91e  ldr        r0, [r0, #0xc]
0010e920  ldr        r0, [pc, #0x144]
0010e922  ldr        r0, [r0]
0010e924  ldr        r1, [pc, #0x144]
0010e926  cmp        r0, r1
0010e928  bne        #0x10e936
0010e92a  ldr        r0, [pc, #0x13c]
0010e92c  adds       r0, r0, #4
0010e92e  ldr        r0, [r0]
0010e930  ldr        r1, [pc, #0x13c]
0010e932  cmp        r0, r1
0010e934  beq        #0x10e9b6
0010e936  bl         #0x10f700
0010e93a  ldr        r0, [pc, #0x138]
0010e93c  ldr        r0, [r0, #8]
0010e93e  cmp.w      r0, #0x1c200
0010e942  bne        #0x10e952
0010e944  movs       r3, #0x1e
0010e946  movs       r2, #0
0010e948  mov        r1, r2
0010e94a  movs       r0, #0x64
0010e94c  bl         #0x10f6bc
0010e950  b          #0x10e95e
0010e952  movs       r3, #0x1e
0010e954  movs       r2, #0
0010e956  mov        r1, r2
0010e958  movs       r0, #0xa
0010e95a  bl         #0x10f6bc
0010e95e  ldr        r0, [pc, #0x118]
0010e960  ldr        r0, [r0]
0010e962  bic        r0, r0, #1
0010e966  ldr        r1, [pc, #0x110]
0010e968  str        r0, [r1]
0010e96a  b          #0x10e992
0010e96c  add.w      r0, r4, #8
0010e970  uxth       r4, r0
0010e972  ldr        r0, [pc, #0xf4]
0010e974  ldr        r0, [r0, r4]
0010e976  ldr        r1, [pc, #0xf4]
0010e978  cmp        r0, r1
0010e97a  bne        #0x10e98a
0010e97c  ldr        r0, [pc, #0xe8]
0010e97e  add        r0, r4
0010e980  ldr        r0, [r0, #4]
0010e982  ldr        r1, [pc, #0xec]
0010e984  cmp        r0, r1
0010e986  bne        #0x10e98a
0010e988  b          #0x10e994
0010e98a  cmp        r4, #0x80
0010e98c  blt        #0x10e992
0010e98e  movs       r4, #0x80
0010e990  b          #0x10e994
0010e992  b          #0x10e96c
0010e994  nop        
0010e996  mov        r0, r4
0010e998  bl         #0x10eab0
0010e99c  mov        r1, r4
0010e99e  ldr        r0, [pc, #0xc8]
0010e9a0  bl         #0x10f73c
0010e9a4  ldr        r0, [pc, #0xd0]
0010e9a6  ldr        r0, [r0]
0010e9a8  orr        r0, r0, #1
0010e9ac  ldr        r1, [pc, #0xc8]
0010e9ae  str        r0, [r1]
0010e9b0  bl         #0x10f6e8
0010e9b4  b          #0x10ea5c
0010e9b6  ldr        r0, [pc, #0xac]
0010e9b8  ldr        r0, [r0, #0xc]
0010e9ba  and        r0, r0, #0x20
0010e9be  cmp        r0, #0
0010e9c0  bne        #0x10ea5c
0010e9c2  bl         #0x10f700
0010e9c6  ldr        r0, [pc, #0xac]
0010e9c8  ldr        r0, [r0, #8]
0010e9ca  cmp.w      r0, #0x1c200
0010e9ce  bne        #0x10e9de
0010e9d0  movs       r3, #0x1e
0010e9d2  movs       r2, #0
0010e9d4  mov        r1, r2
0010e9d6  movs       r0, #0x64
0010e9d8  bl         #0x10f6bc
0010e9dc  b          #0x10e9ea
0010e9de  movs       r3, #0x1e
0010e9e0  movs       r2, #0
0010e9e2  mov        r1, r2
0010e9e4  movs       r0, #0xa
0010e9e6  bl         #0x10f6bc
0010e9ea  ldr        r0, [pc, #0x8c]
0010e9ec  ldr        r0, [r0]
0010e9ee  bic        r0, r0, #1
0010e9f2  ldr        r1, [pc, #0x84]
0010e9f4  str        r0, [r1]
0010e9f6  ldr        r0, [pc, #0x70]
0010e9f8  ldr        r0, [r0]
0010e9fa  ldr        r1, [pc, #0x70]
0010e9fc  cmp        r0, r1
0010e9fe  bne        #0x10ea0c
0010ea00  ldr        r0, [pc, #0x64]
0010ea02  adds       r0, r0, #4
0010ea04  ldr        r0, [r0]
0010ea06  ldr        r1, [pc, #0x68]
0010ea08  cmp        r0, r1
0010ea0a  beq        #0x10ea48
0010ea0c  b          #0x10ea34
0010ea0e  add.w      r0, r4, #8
0010ea12  uxth       r4, r0
0010ea14  ldr        r0, [pc, #0x50]
0010ea16  ldr        r0, [r0, r4]
0010ea18  ldr        r1, [pc, #0x50]
0010ea1a  cmp        r0, r1
0010ea1c  bne        #0x10ea2c
0010ea1e  ldr        r0, [pc, #0x48]
0010ea20  add        r0, r4
0010ea22  ldr        r0, [r0, #4]
0010ea24  ldr        r1, [pc, #0x48]
0010ea26  cmp        r0, r1
0010ea28  bne        #0x10ea2c
0010ea2a  b          #0x10ea36
0010ea2c  cmp        r4, #0x80
0010ea2e  blt        #0x10ea34
0010ea30  movs       r4, #0x80
0010ea32  b          #0x10ea36
0010ea34  b          #0x10ea0e
0010ea36  nop        
0010ea38  mov        r1, r4
0010ea3a  ldr        r0, [pc, #0x2c]
0010ea3c  bl         #0x10f624
0010ea40  mov        r1, r4
0010ea42  ldr        r0, [pc, #0x24]
0010ea44  bl         #0x10f73c
0010ea48  bl         #0x10ebbc
0010ea4c  ldr        r0, [pc, #0x28]
0010ea4e  ldr        r0, [r0]
0010ea50  orr        r0, r0, #1
0010ea54  ldr        r1, [pc, #0x20]
0010ea56  str        r0, [r1]
0010ea58  bl         #0x10f6e8
0010ea5c  bl         #0x10f59c
0010ea60  pop        {r4, pc}
0010ea62  movs       r0, r0
0010ea64  movs       r0, r0
0010ea66  stm        r0!, {r1, r2, r3}
0010ea68  b          #0x10ec6c
0010ea6a  movs       r0, r2
0010ea6c  adr        r5, #0x2e8
0010ea6e  strh       r2, [r3, #0x2c]
0010ea70  b          #0x10e668
0010ea72  stm        r5!, {r1, r3, r4, r6, r7}
0010ea74  b          #0x10e588
0010ea76  movs       r0, r2
0010ea78  lsrs       r4, r0, #4
0010ea7a  stm        r0!, {r0, r1, r2}
0010ea7c  push       {r4, lr}
0010ea7e  mov        r4, r0
0010ea80  ldr        r0, [pc, #0x24]
0010ea82  ldrb       r0, [r0]
0010ea84  cmp        r0, #0
0010ea86  ble        #0x10ea8c
0010ea88  bl         #0x10eb04
0010ea8c  ldr        r1, [pc, #0x1c]
0010ea8e  ldr        r1, [r1]
0010ea90  ldrb       r0, [r1, #3]
0010ea92  movs       r3, #0x19
0010ea94  movs       r2, #0
0010ea96  mov        r1, r4
0010ea98  bl         #0x10f6bc
0010ea9c  cbnz       r0, #0x10eaa2
0010ea9e  movs       r0, #1
0010eaa0  pop        {r4, pc}
0010eaa2  movs       r0, #0
0010eaa4  b          #0x10eaa0
0010eaa6  movs       r0, r0
0010eaa8  b          #0x10e534
0010eaaa  movs       r0, r2
0010eaac  b          #0x10e528
0010eaae  movs       r0, r2
0010eab0  push       {r4, r5, r6, lr}
0010eab2  mov        r4, r0
0010eab4  b          #0x10eacc
0010eab6  mov        r1, r4
0010eab8  ldr        r0, [pc, #0x18]
0010eaba  bl         #0x10f624
0010eabe  mov        r5, r0
0010eac0  subs       r0, r4, r5
0010eac2  uxth       r4, r0
0010eac4  cbnz       r4, #0x10eac8
0010eac6  b          #0x10ead0
0010eac8  bl         #0x10f59c
0010eacc  cmp        r4, #0
0010eace  bgt        #0x10eab6
0010ead0  nop        
0010ead2  pop        {r4, r5, r6, pc}
0010ead4  b          #0x10ecd8
0010ead6  movs       r0, r2
0010ead8  push       {r2, r3, r4, r5, r6, lr}
0010eada  mov        r4, r0
0010eadc  str        r4, [sp]
0010eade  mov        r1, sp
0010eae0  movs       r0, #0x14
0010eae2  bl         #0x10f8f4
0010eae6  mov        r5, r0
0010eae8  mov        r0, r5
0010eaea  pop        {r2, r3, r4, r5, r6, pc}
0010eaec  push       {r2, r3, r4, r5, r6, lr}
0010eaee  mov        r4, r0
0010eaf0  str        r4, [sp]
0010eaf2  movs       r3, #0
0010eaf4  mov        r2, r3
0010eaf6  mov        r1, sp
0010eaf8  movs       r0, #0x14
0010eafa  bl         #0x10f8fe
0010eafe  mov        r5, r0
0010eb00  mov        r0, r5
0010eb02  pop        {r2, r3, r4, r5, r6, pc}
0010eb04  push       {r4, r5, r6, lr}
0010eb06  movs       r6, #0
0010eb08  b          #0x10eba0
0010eb0a  ldr        r0, [pc, #0xa0]
0010eb0c  ldr        r0, [r0]
0010eb0e  add.w      r4, r0, r6, lsl #4
0010eb12  ldrb       r0, [r4, #1]
0010eb14  cmp        r0, #1
0010eb16  beq        #0x10eb20
0010eb18  ldr        r0, [pc, #0x94]
0010eb1a  ldrb       r0, [r0, #8]
0010eb1c  cmp        r0, #2
0010eb1e  beq        #0x10eb9c
0010eb20  ldrb       r0, [r4, #5]
0010eb22  ldr        r1, [pc, #0x90]
0010eb24  ldrb       r1, [r1]
0010eb26  cmp        r0, r1
0010eb28  beq        #0x10eb30
0010eb2a  ldrb       r0, [r4, #5]
0010eb2c  cmp        r0, #0xff
0010eb2e  bne        #0x10eb9c
0010eb30  movs       r3, #0x1c
0010eb32  movs       r2, #0
0010eb34  mov        r1, r2
0010eb36  mov        r0, r2
0010eb38  bl         #0x10f6bc
0010eb3c  mov        r5, r0
0010eb3e  ldr        r0, [r4, #8]
0010eb40  cmp        r0, r5
0010eb42  bhi        #0x10eb80
0010eb44  ldrb       r0, [r4]
0010eb46  cbnz       r0, #0x10eb80
0010eb48  ldr        r0, [r4, #0xc]
0010eb4a  cbz        r0, #0x10eb80
0010eb4c  ldrh       r0, [r4, #2]
0010eb4e  ldr        r1, [r4, #8]
0010eb50  subs       r1, r5, r1
0010eb52  cmp        r0, r1
0010eb54  bls        #0x10eb60
0010eb56  ldrh       r1, [r4, #2]
0010eb58  ldr        r0, [r4, #8]
0010eb5a  add        r0, r1
0010eb5c  str        r0, [r4, #8]
0010eb5e  b          #0x10eb72
0010eb60  movs       r3, #0x1c
0010eb62  movs       r2, #0
0010eb64  mov        r1, r2
0010eb66  mov        r0, r2
0010eb68  bl         #0x10f6bc
0010eb6c  ldrh       r1, [r4, #2]
0010eb6e  add        r0, r1
0010eb70  str        r0, [r4, #8]
0010eb72  ldrb       r0, [r4, #4]
0010eb74  cmp        r0, #1
0010eb76  bne        #0x10eb7c
0010eb78  movs       r0, #2
0010eb7a  strb       r0, [r4]
0010eb7c  ldr        r0, [r4, #0xc]
0010eb7e  blx        r0
0010eb80  ldrh       r1, [r4, #2]
0010eb82  ldr        r0, [r4, #8]
0010eb84  subs       r0, r0, r1
0010eb86  cmp        r0, r5
0010eb88  blo        #0x10eb9c
0010eb8a  movs       r3, #0x1c
0010eb8c  movs       r2, #0
0010eb8e  mov        r1, r2
0010eb90  mov        r0, r2
0010eb92  bl         #0x10f6bc
0010eb96  ldrh       r1, [r4, #2]
0010eb98  add        r0, r1
0010eb9a  str        r0, [r4, #8]
0010eb9c  adds       r0, r6, #1
0010eb9e  sxtb       r6, r0
0010eba0  ldr        r0, [pc, #0x14]
0010eba2  ldrb       r0, [r0]
0010eba4  cmp        r6, r0
0010eba6  blt        #0x10eb0a
0010eba8  pop        {r4, r5, r6, pc}
0010ebaa  movs       r0, r0
0010ebac  b          #0x10e630
0010ebae  movs       r0, r2
0010ebb0  cmp        r7, #0xbc
0010ebb2  movs       r0, r4
0010ebb4  b          #0x10e642
0010ebb6  movs       r0, r2
0010ebb8  b          #0x10e644
0010ebba  movs       r0, r2
0010ebbc  movs       r0, #0
0010ebbe  ldr        r1, [pc, #0x84]
0010ebc0  ldr        r1, [r1, #0xc]
0010ebc2  and        r1, r1, #0x10
0010ebc6  cbz        r1, #0x10ebd6
0010ebc8  ldr        r1, [pc, #0x78]
0010ebca  ldr        r1, [r1, #0xc]
0010ebcc  orr        r1, r1, #0x14
0010ebd0  ldr        r2, [pc, #0x70]
0010ebd2  str        r1, [r2, #0xc]
0010ebd4  bx         lr
0010ebd6  ldr        r1, [pc, #0x6c]
0010ebd8  ldr        r1, [r1]
0010ebda  bic        r1, r1, #0x1000000
0010ebde  ldr        r2, [pc, #0x64]
0010ebe0  str        r1, [r2]
0010ebe2  b          #0x10ec10
0010ebe4  ldr        r1, [pc, #0x5c]
0010ebe6  ldr        r1, [r1, #4]
0010ebe8  uxtb       r2, r1
0010ebea  ldr        r1, [pc, #0x5c]
0010ebec  ldrh       r1, [r1, #0x10]
0010ebee  add.w      r1, r1, #0x10e000
0010ebf2  strb       r2, [r1]
0010ebf4  adds       r1, r0, #1
0010ebf6  uxtb       r0, r1
0010ebf8  ldr        r1, [pc, #0x4c]
0010ebfa  ldrh       r1, [r1, #0x10]
0010ebfc  adds       r1, r1, #1
0010ebfe  uxth       r2, r1
0010ec00  ldr        r1, [pc, #0x44]
0010ec02  strh       r2, [r1, #0x10]
0010ec04  ldrh       r1, [r1, #0x10]
0010ec06  cmp        r1, #0xff
0010ec08  ble        #0x10ec10
0010ec0a  movs       r2, #0
0010ec0c  ldr        r1, [pc, #0x38]
0010ec0e  strh       r2, [r1, #0x10]
0010ec10  ldr        r1, [pc, #0x30]
0010ec12  ldr        r1, [r1, #0xc]
0010ec14  and        r1, r1, #0x20
0010ec18  cmp        r1, #0
0010ec1a  beq        #0x10ebe4
0010ec1c  ldr        r1, [pc, #0x28]
0010ec1e  ldrh       r1, [r1, #0x12]
0010ec20  add        r1, r0
0010ec22  uxth       r2, r1
0010ec24  ldr        r1, [pc, #0x20]
0010ec26  strh       r2, [r1, #0x12]
0010ec28  ldr        r1, [pc, #0x18]
0010ec2a  ldr        r1, [r1, #0xc]
0010ec2c  orr        r1, r1, #0x14
0010ec30  ldr        r2, [pc, #0x10]
0010ec32  str        r1, [r2, #0xc]
0010ec34  mov        r1, r2
0010ec36  ldr        r1, [r1]
0010ec38  orr        r1, r1, #0x1000000
0010ec3c  str        r1, [r2]
0010ec3e  nop        
0010ec40  b          #0x10ebd4
0010ec42  movs       r0, r0
0010ec44  movs       r0, r0
0010ec46  stm        r0!, {r1, r2, r3}
0010ec48  b          #0x10e75c
0010ec4a  movs       r0, r2
0010ec4c  ldr        r1, [pc, #0x10]
0010ec4e  ldrb       r0, [r1, #0x11]
0010ec50  cmp        r0, #1
0010ec52  bne        #0x10ec58
0010ec54  movs       r0, #0
0010ec56  bx         lr
0010ec58  mov.w      r0, #-1
0010ec5c  b          #0x10ec56
0010ec5e  movs       r0, r0
0010ec60  b          #0x10e818
0010ec62  movs       r0, r2
0010ec64  push       {r4, lr}
0010ec66  ldr        r4, [pc, #0x18]
0010ec68  movs       r3, #1
0010ec6a  movs       r2, #0x10
0010ec6c  movs       r1, #0
0010ec6e  mov        r0, r4
0010ec70  bl         #0x10f6d2
0010ec74  movs       r0, #0xaa
0010ec76  strb       r0, [r4]
0010ec78  movs       r0, #0
0010ec7a  strb       r0, [r4, #0x11]
0010ec7c  strb       r0, [r4, #0x12]
0010ec7e  pop        {r4, pc}
0010ec80  b          #0x10e838
0010ec82  movs       r0, r2
0010ec84  push       {r4, lr}
0010ec86  movs       r4, #0x32
0010ec88  b          #0x10ec98
0010ec8a  subs       r4, r4, #1
0010ec8c  movs       r3, #0x31
0010ec8e  movs       r2, #0
0010ec90  mov        r1, r2
0010ec92  movs       r0, #1
0010ec94  bl         #0x10f6bc
0010ec98  bl         #0x10ec4c
0010ec9c  cbz        r0, #0x10eca2
0010ec9e  cmp        r4, #0
0010eca0  bgt        #0x10ec8a
0010eca2  cbnz       r4, #0x10ecaa
0010eca4  mov.w      r0, #-1
0010eca8  pop        {r4, pc}
0010ecaa  movs       r0, #0
0010ecac  b          #0x10eca8
0010ecae  movs       r0, r0
0010ecb0  push.w     {r4, r5, r6, r7, r8, lr}
0010ecb4  mov        r5, r0
0010ecb6  mov        r6, r1
0010ecb8  mov        r4, r5
0010ecba  mov        r7, r6
0010ecbc  movs       r3, #0x33
0010ecbe  movs       r2, #0
0010ecc0  mov        r1, r2
0010ecc2  mov        r0, r2
0010ecc4  bl         #0x10f6bc
0010ecc8  ldr        r0, [pc, #0xac]
0010ecca  ldr        r0, [r0, #0xc]
0010eccc  orr        r0, r0, #8
0010ecd0  ldr        r1, [pc, #0xa4]
0010ecd2  str        r0, [r1, #0xc]
0010ecd4  ldr        r0, [pc, #0xa4]
0010ecd6  ldr        r1, [pc, #0xa8]
0010ecd8  str        r0, [r1]
0010ecda  ldr        r0, [pc, #0x9c]
0010ecdc  adds       r0, #8
0010ecde  ldr        r1, [pc, #0xa0]
0010ece0  adds       r1, #0x10
0010ece2  str        r0, [r1]
0010ece4  cmp.w      r4, #0x200000
0010ece8  blo        #0x10ecf6
0010ecea  cmp.w      r4, #0x208000
0010ecee  bhs        #0x10ecf6
0010ecf0  add.w      r4, r4, #0xfe00000
0010ecf4  b          #0x10ed20
0010ecf6  cmp.w      r4, #0x300000
0010ecfa  blo        #0x10ed0c
0010ecfc  cmp.w      r4, #0x308000
0010ed00  bhs        #0x10ed0c
0010ed02  sub.w      r0, r4, #0x300000
0010ed06  add.w      r4, r0, #0x18000000
0010ed0a  b          #0x10ed20
0010ed0c  cmp.w      r4, #0x308000
0010ed10  blo        #0x10ed20
0010ed12  cmp.w      r4, #0x20000000
0010ed16  bhi        #0x10ed20
0010ed18  ubfx       r0, r4, #0, #0x11
0010ed1c  add.w      r4, r0, #0x100000
0010ed20  ldr        r0, [pc, #0x5c]
0010ed22  adds       r0, #8
0010ed24  str        r4, [r0]
0010ed26  ldr        r0, [pc, #0x58]
0010ed28  adds       r0, #0x18
0010ed2a  str        r7, [r0]
0010ed2c  ldr        r0, [pc, #0x50]
0010ed2e  adds       r0, r0, #4
0010ed30  ldr        r0, [r0]
0010ed32  orr        r0, r0, #1
0010ed36  ldr        r1, [pc, #0x48]
0010ed38  adds       r1, r1, #4
0010ed3a  str        r0, [r1]
0010ed3c  nop        
0010ed3e  ldr        r0, [pc, #0x40]
0010ed40  adds       r0, r0, #4
0010ed42  ldr        r0, [r0]
0010ed44  and        r0, r0, #1
0010ed48  cmp        r0, #0
0010ed4a  bne        #0x10ed3e
0010ed4c  nop        
0010ed4e  ldr        r0, [pc, #0x28]
0010ed50  ldr        r0, [r0, #0xc]
0010ed52  and        r0, r0, #0x200000
0010ed56  cmp        r0, #0
0010ed58  bne        #0x10ed4e
0010ed5a  ldr        r0, [pc, #0x1c]
0010ed5c  ldr        r0, [r0, #0xc]
0010ed5e  orr        r0, r0, #8
0010ed62  ldr        r1, [pc, #0x14]
0010ed64  str        r0, [r1, #0xc]
0010ed66  movs       r3, #0x34
0010ed68  movs       r2, #0
0010ed6a  mov        r1, r2
0010ed6c  mov        r0, r2
0010ed6e  bl         #0x10f6bc
0010ed72  mov        r0, r6
0010ed74  pop.w      {r4, r5, r6, r7, r8, pc}
0010ed78  movs       r0, r0
0010ed7a  stm        r0!, {r1, r2, r3}
0010ed7c  strh       r0, [r0, #0x10]
0010ed7e  movs       r2, r4
0010ed80  lsrs       r0, r0, #8
0010ed82  stm        r0!, {r0, r1, r2}
0010ed84  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0010ed88  sub        sp, #0x30
0010ed8a  mov        r4, r0
0010ed8c  ldr.w      r8, [pc, #0x480]
0010ed90  ldrb.w     sl, [r4, #7]
0010ed94  cmp.w      sl, #0x23
0010ed98  beq        #0x10ee98
0010ed9a  bgt        #0x10edce
0010ed9c  cmp.w      sl, #5
0010eda0  beq        #0x10ee9a
0010eda2  bgt        #0x10edb4
0010eda4  cmp.w      sl, #5
0010eda8  bhs        #0x10ee9c
0010edaa  tbb        [pc, sl]
0010edae  adds       r2, #0x25
0010edb0  .data      ; 5ee8
0010edb2  lsls       r7, r4, #3
0010edb4  cmp.w      sl, #6
0010edb8  beq        #0x10ee9e
0010edba  cmp.w      sl, #0x20
0010edbe  beq        #0x10eea0
0010edc0  cmp.w      sl, #0x21
0010edc4  beq        #0x10eea2
0010edc6  cmp.w      sl, #0x22
0010edca  bne        #0x10ee9c
0010edcc  b          #0x10f280
0010edce  sub.w      r0, sl, #0x24
0010edd2  cmp        r0, #0xf
0010edd4  bhs        #0x10eda8
0010edd6  tbh        [pc, r0, lsl #1]
0010edda  lsls       r6, r4, #9
0010eddc  lsls       r0, r6, #9
0010edde  lsls       r0, r1, #0xa
0010ede0  lsls       r1, r4, #1
0010ede2  lsls       r1, r4, #1
0010ede4  lsls       r4, r6, #0xa
0010ede6  lsls       r5, r1, #0xb
0010ede8  lsls       r1, r2, #0xc
0010edea  lsls       r2, r2, #0xc
0010edec  lsls       r1, r4, #1
0010edee  lsls       r1, r4, #1
0010edf0  lsls       r1, r4, #1
0010edf2  lsls       r2, r3, #0xc
0010edf4  lsls       r2, r4, #0xc
0010edf6  lsls       r3, r4, #0xc
0010edf8  ldrb       r5, [r4, #8]
0010edfa  ldrb.w     r0, [r8, #0x10]
0010edfe  cmp        r0, r5
0010ee00  bne        #0x10ee0a
0010ee02  movs       r0, #1
0010ee04  strb.w     r0, [r8, #0x11]
0010ee08  b          #0x10ee10
0010ee0a  movs       r0, #0
0010ee0c  strb.w     r0, [r8, #0x11]
0010ee10  b          #0x10f444
0010ee12  ldrb       r5, [r4, #8]
0010ee14  sub.w      r0, r5, #0x44
0010ee18  cmp        r0, #9
0010ee1a  bhs        #0x10ee5c
0010ee1c  tbb        [pc, r0]
0010ee20  lsrs       r5, r0, #8
0010ee22  subs       r7, r1, #0
0010ee24  subs       r6, r3, #0
0010ee26  asrs       r6, r3, #0x10
0010ee28  movs       r1, r3
0010ee2a  movs       r0, #1
0010ee2c  ldr        r1, [pc, #0x3e4]
0010ee2e  ldr        r1, [r1]
0010ee30  strb       r0, [r1]
0010ee32  b          #0x10ee66
0010ee34  movs       r0, #0
0010ee36  ldr        r1, [pc, #0x3dc]
0010ee38  ldr        r1, [r1]
0010ee3a  strb       r0, [r1]
0010ee3c  b          #0x10ee66
0010ee3e  movs       r0, #2
0010ee40  ldr        r1, [pc, #0x3d0]
0010ee42  ldr        r1, [r1]
0010ee44  strb       r0, [r1]
0010ee46  b          #0x10ee66
0010ee48  movs       r0, #3
0010ee4a  ldr        r1, [pc, #0x3c8]
0010ee4c  ldr        r1, [r1]
0010ee4e  strb       r0, [r1]
0010ee50  b          #0x10ee66
0010ee52  movs       r0, #4
0010ee54  ldr        r1, [pc, #0x3bc]
0010ee56  ldr        r1, [r1]
0010ee58  strb       r0, [r1]
0010ee5a  b          #0x10ee66
0010ee5c  movs       r0, #0xff
0010ee5e  ldr        r1, [pc, #0x3b4]
0010ee60  ldr        r1, [r1]
0010ee62  strb       r0, [r1]
0010ee64  nop        
0010ee66  nop        
0010ee68  b          #0x10f444
0010ee6a  ldrb       r5, [r4, #8]
0010ee6c  movs       r3, #0
0010ee6e  movs       r2, #6
0010ee70  add.w      r1, r4, #0xa
0010ee74  add        r0, sp, #4
0010ee76  bl         #0x10f6d2
0010ee7a  cmp        r5, #6
0010ee7c  bhs        #0x10ef7a
0010ee7e  tbb        [pc, r5]
0010ee82  ldrh       r3, [r0, #0x20]
0010ee84  ldrh       r4, [r0, #0x28]
0010ee86  ldm        r1!, {r0, r3, r4, r5, r7}
0010ee88  nop        
0010ee8a  movs       r0, #0
0010ee8c  ldr        r1, [pc, #0x388]
0010ee8e  strb       r0, [r1]
0010ee90  cmp        r5, #2
0010ee92  bne        #0x10eeb6
0010ee94  ldr        r0, [pc, #0x384]
0010ee96  b          #0x10eea4
0010ee98  b          #0x10f29e
0010ee9a  b          #0x10f146
0010ee9c  b          #0x10f442
0010ee9e  b          #0x10f422
0010eea0  b          #0x10f1ec
0010eea2  b          #0x10f272
0010eea4  ldrb       r0, [r0, #0x15]
0010eea6  orr        r0, r0, #8
0010eeaa  ldr        r1, [pc, #0x370]
0010eeac  strb       r0, [r1, #0x15]
0010eeae  movs       r0, #1
0010eeb0  ldr        r1, [pc, #0x36c]
0010eeb2  strb       r0, [r1]
0010eeb4  b          #0x10ef98
0010eeb6  ldr        r0, [pc, #0x364]
0010eeb8  ldrb       r0, [r0, #0x15]
0010eeba  orr        r0, r0, #2
0010eebe  ldr        r1, [pc, #0x35c]
0010eec0  strb       r0, [r1, #0x15]
0010eec2  mov        r0, r1
0010eec4  ldrb       r0, [r0, #0x15]
0010eec6  and        r0, r0, #0xfb
0010eeca  strb       r0, [r1, #0x15]
0010eecc  ldr        r0, [pc, #0x340]
0010eece  subs       r0, #0x52
0010eed0  ldrb       r0, [r0, #0xc]
0010eed2  cmp        r0, #4
0010eed4  beq        #0x10ef98
0010eed6  movs       r0, #4
0010eed8  ldr        r1, [pc, #0x334]
0010eeda  subs       r1, #0x52
0010eedc  strb       r0, [r1, #0xc]
0010eede  movs       r0, #1
0010eee0  ldr        r1, [pc, #0x340]
0010eee2  ldr        r1, [r1]
0010eee4  strh       r0, [r1, #2]
0010eee6  movs       r3, #0
0010eee8  movs       r2, #6
0010eeea  add        r1, sp, #4
0010eeec  ldr        r0, [pc, #0x338]
0010eeee  bl         #0x10f6d2
0010eef2  ldr        r0, [pc, #0x334]
0010eef4  ldr        r1, [pc, #0x318]
0010eef6  subs       r1, #0x52
0010eef8  str        r0, [r1, #4]
0010eefa  ldr        r0, [r1, #4]
0010eefc  mov        r1, sp
0010eefe  bl         #0x10f784
0010ef02  ldr        r0, [sp]
0010ef04  cbz        r0, #0x10ef34
0010ef06  movs       r1, #2
0010ef08  ldr        r0, [sp]
0010ef0a  bl         #0x10f718
0010ef0e  movs       r3, #0
0010ef10  movs       r2, #0x1e
0010ef12  ldr        r1, [sp]
0010ef14  adds       r1, #9
0010ef16  ldr        r0, [pc, #0x310]
0010ef18  adds       r0, r0, #6
0010ef1a  bl         #0x10f6d2
0010ef1e  ldr        r0, [pc, #0x2f0]
0010ef20  subs       r0, #0x52
0010ef22  movs       r3, #0
0010ef24  movs       r2, #0x24
0010ef26  ldr        r1, [r0, #4]
0010ef28  ldr        r0, [pc, #0x2f8]
0010ef2a  ldr        r0, [r0]
0010ef2c  adds       r0, r0, #4
0010ef2e  bl         #0x10f6d2
0010ef32  b          #0x10ef98
0010ef34  movs       r3, #1
0010ef36  movs       r2, #0x1e
0010ef38  movs       r1, #0
0010ef3a  add.w      r0, sp, #0xa
0010ef3e  bl         #0x10f6d2
0010ef42  add        r1, sp, #4
0010ef44  adds       r0, r1, #6
0010ef46  bl         #0x10f56c
0010ef4a  movs       r0, #1
0010ef4c  strb.w     r0, [sp, #0x2d]
0010ef50  movs       r1, #0
0010ef52  add        r0, sp, #4
0010ef54  bl         #0x10f4e8
0010ef58  mov        r7, r0
0010ef5a  cbnz       r7, #0x10ef98
0010ef5c  mov        r1, sp
0010ef5e  add        r0, sp, #4
0010ef60  bl         #0x10f784
0010ef64  movs       r1, #2
0010ef66  ldr        r0, [sp]
0010ef68  bl         #0x10f718
0010ef6c  movs       r3, #0
0010ef6e  movs       r2, #0x1e
0010ef70  add.w      r1, sp, #0xa
0010ef74  ldr        r0, [pc, #0x2b0]
0010ef76  adds       r0, r0, #6
0010ef78  b          #0x10ef80
0010ef7a  b          #0x10f02a
0010ef7c  b          #0x10f122
0010ef7e  b          #0x10f072
0010ef80  bl         #0x10f6d2
0010ef84  ldr        r0, [pc, #0x288]
0010ef86  subs       r0, #0x52
0010ef88  movs       r3, #0
0010ef8a  movs       r2, #0x24
0010ef8c  ldr        r1, [r0, #4]
0010ef8e  ldr        r0, [pc, #0x294]
0010ef90  ldr        r0, [r0]
0010ef92  adds       r0, r0, #4
0010ef94  bl         #0x10f6d2
0010ef98  b          #0x10f02c
0010ef9a  nop        
0010ef9c  cmp        r5, #3
0010ef9e  bne        #0x10efae
0010efa0  ldr        r0, [pc, #0x278]
0010efa2  ldrb       r0, [r0, #0x15]
0010efa4  and        r0, r0, #0xf7
0010efa8  ldr        r1, [pc, #0x270]
0010efaa  strb       r0, [r1, #0x15]
0010efac  b          #0x10eff2
0010efae  ldr        r0, [pc, #0x26c]
0010efb0  ldrb       r0, [r0, #0x15]
0010efb2  and        r0, r0, #0xfd
0010efb6  ldr        r1, [pc, #0x264]
0010efb8  strb       r0, [r1, #0x15]
0010efba  movs       r0, #1
0010efbc  ldr        r1, [pc, #0x250]
0010efbe  subs       r1, #0x52
0010efc0  strb       r0, [r1, #0xc]
0010efc2  mov        r1, sp
0010efc4  ldr        r0, [pc, #0x260]
0010efc6  bl         #0x10f784
0010efca  ldr        r0, [sp]
0010efcc  cbz        r0, #0x10efde
0010efce  ldr        r0, [sp]
0010efd0  ldrb       r0, [r0, #2]
0010efd2  cmp        r0, #2
0010efd4  bne        #0x10efde
0010efd6  movs       r1, #1
0010efd8  ldr        r0, [sp]
0010efda  bl         #0x10f718
0010efde  movs       r3, #1
0010efe0  movs       r2, #0x24
0010efe2  movs       r1, #0
0010efe4  ldr        r0, [pc, #0x240]
0010efe6  bl         #0x10f6d2
0010efea  movs       r0, #0
0010efec  ldr        r1, [pc, #0x220]
0010efee  subs       r1, #0x52
0010eff0  str        r0, [r1, #4]
0010eff2  b          #0x10f02c
0010eff4  ldr        r0, [pc, #0x218]
0010eff6  subs       r0, #0x52
0010eff8  ldrb       r0, [r0, #0xc]
0010effa  cmp        r0, #3
0010effc  bne        #0x10f012
0010effe  ldr        r0, [pc, #0x21c]
0010f000  ldrb       r0, [r0, #0x15]
0010f002  and        r0, r0, #0xf1
0010f006  ldr        r1, [pc, #0x214]
0010f008  strb       r0, [r1, #0x15]
0010f00a  movs       r0, #1
0010f00c  ldr        r1, [pc, #0x200]
0010f00e  subs       r1, #0x52
0010f010  strb       r0, [r1, #0xc]
0010f012  b          #0x10f02c
0010f014  ldr        r0, [pc, #0x204]
0010f016  ldrb       r0, [r0, #0x15]
0010f018  orr        r0, r0, #4
0010f01c  ldr        r1, [pc, #0x1fc]
0010f01e  strb       r0, [r1, #0x15]
0010f020  movs       r0, #3
0010f022  ldr        r1, [pc, #0x1ec]
0010f024  subs       r1, #0x52
0010f026  strb       r0, [r1, #0xc]
0010f028  b          #0x10f02c
0010f02a  nop        
0010f02c  nop        
0010f02e  ldr        r0, [pc, #0x1fc]
0010f030  ldrb       r0, [r0]
0010f032  cmp        r0, #4
0010f034  bne        #0x10f054
0010f036  cmp        r5, #4
0010f038  bne        #0x10f042
0010f03a  movs       r0, #2
0010f03c  ldr        r1, [pc, #0x1f0]
0010f03e  strb       r0, [r1, #4]
0010f040  b          #0x10f070
0010f042  ldr        r0, [pc, #0x1d8]
0010f044  ldrb       r0, [r0, #0x15]
0010f046  and        r0, r0, #2
0010f04a  cbz        r0, #0x10f070
0010f04c  movs       r0, #3
0010f04e  ldr        r1, [pc, #0x1e0]
0010f050  strb       r0, [r1, #4]
0010f052  b          #0x10f070
0010f054  ldr        r0, [pc, #0x1d4]
0010f056  ldrb       r0, [r0]
0010f058  cmp        r0, #5
0010f05a  bne        #0x10f070
0010f05c  ldr        r0, [pc, #0x1bc]
0010f05e  ldrb       r0, [r0, #0x15]
0010f060  and        r0, r0, #2
0010f064  cbnz       r0, #0x10f070
0010f066  movs       r0, #3
0010f068  ldr        r1, [pc, #0x1c4]
0010f06a  strb       r0, [r1, #5]
0010f06c  bl         #0x10f75c
0010f070  b          #0x10f444
0010f072  ldr        r0, [pc, #0x19c]
0010f074  subs       r0, #0x52
0010f076  ldrb       r0, [r0, #0xc]
0010f078  cmp        r0, #2
0010f07a  bne        #0x10f120
0010f07c  ldrb       r1, [r4, #6]
0010f07e  ldrb       r0, [r4, #5]
0010f080  add.w      r0, r1, r0, lsl #8
0010f084  uxth       r6, r0
0010f086  movs       r3, #1
0010f088  movs       r2, #0x2c
0010f08a  movs       r1, #0
0010f08c  add        r0, sp, #4
0010f08e  bl         #0x10f6d2
0010f092  movs       r3, #0
0010f094  movs       r2, #6
0010f096  add.w      r1, r4, #8
0010f09a  add        r0, sp, #4
0010f09c  bl         #0x10f6d2
0010f0a0  ldrb       r0, [r4, #0xf]
0010f0a2  lsls       r1, r0, #0x10
0010f0a4  ldrb       r0, [r4, #0x10]
0010f0a6  add.w      r1, r1, r0, lsl #8
0010f0aa  ldrb       r0, [r4, #0x11]
0010f0ac  add        r0, r1
0010f0ae  str        r0, [sp, #0x28]
0010f0b0  sub.w      r2, r6, #0xb
0010f0b4  movs       r3, #6
0010f0b6  add.w      r1, r4, #0x12
0010f0ba  add.w      r0, sp, #0xa
0010f0be  bl         #0x10f6d2
0010f0c2  mov        r1, sp
0010f0c4  add        r0, sp, #4
0010f0c6  bl         #0x10f784
0010f0ca  ldr        r0, [sp]
0010f0cc  cbnz       r0, #0x10f0fc
0010f0ce  ldrb.w     r0, [sp, #0xa]
0010f0d2  cbnz       r0, #0x10f0f0
0010f0d4  movs       r3, #1
0010f0d6  movs       r2, #0x1e
0010f0d8  movs       r1, #0
0010f0da  add.w      r0, sp, #0xa
0010f0de  bl         #0x10f6d2
0010f0e2  add        r1, sp, #4
0010f0e4  adds       r0, r1, #6
0010f0e6  bl         #0x10f56c
0010f0ea  movs       r0, #1
0010f0ec  strb.w     r0, [sp, #0x2d]
0010f0f0  movs       r1, #0
0010f0f2  add        r0, sp, #4
0010f0f4  bl         #0x10f4e8
0010f0f8  mov        r7, r0
0010f0fa  b          #0x10f120
0010f0fc  ldr        r0, [sp]
0010f0fe  ldrb       r0, [r0, #1]
0010f100  cbz        r0, #0x10f120
0010f102  ldrb.w     r0, [sp, #0xa]
0010f106  cbz        r0, #0x10f120
0010f108  sub.w      r2, r6, #0xb
0010f10c  movs       r3, #6
0010f10e  add.w      r1, sp, #0xa
0010f112  ldr        r0, [sp]
0010f114  adds       r0, #9
0010f116  bl         #0x10f6d2
0010f11a  movs       r0, #0
0010f11c  ldr        r1, [sp]
0010f11e  strb       r0, [r1, #1]
0010f120  b          #0x10f444
0010f122  ldr        r0, [pc, #0x108]
0010f124  ldrb       r0, [r0]
0010f126  cmp        r0, #2
0010f128  bne        #0x10f144
0010f12a  movs       r0, #3
0010f12c  ldr        r1, [pc, #0x100]
0010f12e  strb       r0, [r1, #2]
0010f130  movs       r0, #1
0010f132  ldr        r1, [pc, #0xdc]
0010f134  subs       r1, #0x52
0010f136  strb       r0, [r1, #0xc]
0010f138  ldr        r0, [pc, #0xe0]
0010f13a  ldrb       r0, [r0, #0x15]
0010f13c  and        r0, r0, #0xfb
0010f140  ldr        r1, [pc, #0xd8]
0010f142  strb       r0, [r1, #0x15]
0010f144  b          #0x10f444
0010f146  ldrb       r1, [r4, #6]
0010f148  ldrb       r0, [r4, #5]
0010f14a  add.w      r0, r1, r0, lsl #8
0010f14e  uxth       r6, r0
0010f150  movs       r3, #1
0010f152  movs       r2, #0x2c
0010f154  movs       r1, #0
0010f156  add        r0, sp, #4
0010f158  bl         #0x10f6d2
0010f15c  movs       r3, #0
0010f15e  movs       r2, #6
0010f160  add.w      r1, r4, #8
0010f164  add        r0, sp, #4
0010f166  bl         #0x10f6d2
0010f16a  subs       r2, r6, #7
0010f16c  movs       r3, #6
0010f16e  add.w      r1, r4, #0xe
0010f172  add.w      r0, sp, #0xa
0010f176  bl         #0x10f6d2
0010f17a  mov        r1, sp
0010f17c  add        r0, sp, #4
0010f17e  bl         #0x10f784
0010f182  ldr        r0, [sp]
0010f184  cbz        r0, #0x10f1ea
0010f186  ldrb.w     r0, [sp, #0xa]
0010f18a  cbz        r0, #0x10f1ea
0010f18c  movs       r3, #1
0010f18e  movs       r2, #0x1f
0010f190  movs       r1, #0
0010f192  ldr        r0, [sp]
0010f194  adds       r0, #9
0010f196  bl         #0x10f6d2
0010f19a  subs       r2, r6, #7
0010f19c  movs       r3, #6
0010f19e  add.w      r1, sp, #0xa
0010f1a2  ldr        r0, [sp]
0010f1a4  adds       r0, #9
0010f1a6  bl         #0x10f6d2
0010f1aa  movs       r0, #0
0010f1ac  ldr        r1, [sp]
0010f1ae  strb       r0, [r1, #1]
0010f1b0  ldr        r0, [sp]
0010f1b2  ldrb       r0, [r0, #2]
0010f1b4  cmp        r0, #2
0010f1b6  bne        #0x10f1ea
0010f1b8  movs       r3, #1
0010f1ba  movs       r2, #0x1e
0010f1bc  movs       r1, #0
0010f1be  ldr        r0, [pc, #0x68]
0010f1c0  adds       r0, r0, #6
0010f1c2  bl         #0x10f6d2
0010f1c6  subs       r2, r6, #7
0010f1c8  movs       r3, #0
0010f1ca  add.w      r1, sp, #0xa
0010f1ce  ldr        r0, [pc, #0x58]
0010f1d0  adds       r0, r0, #6
0010f1d2  bl         #0x10f6d2
0010f1d6  ldr        r0, [pc, #0x38]
0010f1d8  subs       r0, #0x52
0010f1da  movs       r3, #0
0010f1dc  movs       r2, #0x24
0010f1de  ldr        r1, [r0, #4]
0010f1e0  ldr        r0, [pc, #0x40]
0010f1e2  ldr        r0, [r0]
0010f1e4  adds       r0, r0, #4
0010f1e6  bl         #0x10f6d2
0010f1ea  b          #0x10f444
0010f1ec  ldrb       r5, [r4, #8]
0010f1ee  movs       r0, #1
0010f1f0  ldr        r1, [pc, #0x40]
0010f1f2  strb       r0, [r1, #1]
0010f1f4  cbz        r5, #0x10f204
0010f1f6  cmp        r5, #1
0010f1f8  beq        #0x10f238
0010f1fa  cmp        r5, #2
0010f1fc  beq        #0x10f254
0010f1fe  cmp        r5, #3
0010f200  bne        #0x10f26c
0010f202  b          #0x10f260
0010f204  movs       r0, #1
0010f206  ldr        r1, [pc, #0x2c]
0010f208  strb       r0, [r1, #2]
0010f20a  mov        r0, r1
0010f20c  strb       r5, [r0, #3]
0010f20e  b          #0x10f26e
0010f210  b          #0x10edc8
0010f212  movs       r0, r2
0010f214  b          #0x10ec30
0010f216  movs       r0, r2
0010f218  b          #0x10ec50
0010f21a  movs       r0, r2
0010f21c  cmp        r7, #0xbc
0010f21e  movs       r0, r4
0010f220  b          #0x10ec76
0010f222  movs       r0, r2
0010f224  b          #0x10ec28
0010f226  movs       r0, r2
0010f228  b          #0x10f130
0010f22a  movs       r0, r2
0010f22c  b          #0x10ec50
0010f22e  movs       r0, r2
0010f230  b          #0x10ec56
0010f232  movs       r0, r2
0010f234  b          #0x10f184
0010f236  movs       r0, r2
0010f238  ldrb       r1, [r4, #0xa]
0010f23a  ldrb       r0, [r4, #9]
0010f23c  add.w      r0, r1, r0, lsl #8
0010f240  uxth.w     sb, r0
0010f244  movs       r0, #0
0010f246  ldr        r1, [pc, #0x204]
0010f248  strb       r0, [r1, #2]
0010f24a  mov        r0, r1
0010f24c  strb       r5, [r0, #3]
0010f24e  strh.w     sb, [r0, #6]
0010f252  b          #0x10f26e
0010f254  movs       r0, #0
0010f256  ldr        r1, [pc, #0x1f4]
0010f258  strb       r0, [r1, #2]
0010f25a  mov        r0, r1
0010f25c  strb       r5, [r0, #3]
0010f25e  b          #0x10f26e
0010f260  movs       r0, #0
0010f262  ldr        r1, [pc, #0x1e8]
0010f264  strb       r0, [r1, #2]
0010f266  mov        r0, r1
0010f268  strb       r5, [r0, #3]
0010f26a  b          #0x10f26e
0010f26c  nop        
0010f26e  nop        
0010f270  b          #0x10f444
0010f272  movs       r0, #1
0010f274  ldr        r1, [pc, #0x1d4]
0010f276  strb       r0, [r1, #1]
0010f278  ldrb       r5, [r4, #8]
0010f27a  mov        r0, r1
0010f27c  strb       r5, [r0, #4]
0010f27e  b          #0x10f444
0010f280  movs       r0, #1
0010f282  ldr        r1, [pc, #0x1c8]
0010f284  strb       r0, [r1, #1]
0010f286  ldrb       r5, [r4, #8]
0010f288  mov        r0, r1
0010f28a  strb       r5, [r0, #5]
0010f28c  cmp        r5, #1
0010f28e  bne        #0x10f29c
0010f290  ldrb       r1, [r4, #0xa]
0010f292  ldrb       r0, [r4, #9]
0010f294  add.w      r0, r1, r0, lsl #8
0010f298  ldr        r1, [pc, #0x1b0]
0010f29a  strh       r0, [r1, #8]
0010f29c  b          #0x10f444
0010f29e  movs       r0, #1
0010f2a0  ldr        r1, [pc, #0x1ac]
0010f2a2  strb       r0, [r1, #0xc]
0010f2a4  b          #0x10f444
0010f2a6  ldr        r0, [pc, #0x1a8]
0010f2a8  ldrb       r0, [r0]
0010f2aa  bic        r0, r0, #2
0010f2ae  adds       r0, r0, #2
0010f2b0  ldr        r1, [pc, #0x19c]
0010f2b2  strb       r0, [r1]
0010f2b4  movs       r0, #6
0010f2b6  strb       r0, [r1, #0xc]
0010f2b8  b          #0x10f444
0010f2ba  ldrb       r5, [r4, #8]
0010f2bc  cmp        r5, #0x81
0010f2be  beq        #0x10f2c4
0010f2c0  cmp        r5, #0xff
0010f2c2  bne        #0x10f2ce
0010f2c4  movs       r0, #0
0010f2c6  ldr        r1, [pc, #0x18c]
0010f2c8  ldr        r1, [r1]
0010f2ca  strb       r0, [r1, #1]
0010f2cc  b          #0x10f2e0
0010f2ce  cmp        r5, #0x80
0010f2d0  bge        #0x10f2e0
0010f2d2  movs       r0, #1
0010f2d4  ldr        r1, [pc, #0x17c]
0010f2d6  ldr        r1, [r1]
0010f2d8  strb       r0, [r1, #1]
0010f2da  ldr        r0, [pc, #0x178]
0010f2dc  ldr        r0, [r0]
0010f2de  strb       r5, [r0, #4]
0010f2e0  movs       r0, #1
0010f2e2  ldr        r1, [pc, #0x170]
0010f2e4  ldr        r1, [r1]
0010f2e6  strb       r0, [r1, #2]
0010f2e8  b          #0x10f444
0010f2ea  ldrb       r5, [r4, #8]
0010f2ec  movs       r0, #1
0010f2ee  ldr        r1, [pc, #0x164]
0010f2f0  ldr        r1, [r1]
0010f2f2  strb       r0, [r1, #1]
0010f2f4  cmp        r5, #0x80
0010f2f6  bge        #0x10f334
0010f2f8  ldr        r0, [pc, #0x158]
0010f2fa  ldr        r0, [r0]
0010f2fc  strb       r5, [r0, #4]
0010f2fe  ldr        r0, [pc, #0x158]
0010f300  ldrb       r0, [r0]
0010f302  cbz        r0, #0x10f31c
0010f304  ldr        r0, [pc, #0x14c]
0010f306  ldr        r0, [r0]
0010f308  ldrb       r0, [r0, #4]
0010f30a  cbnz       r0, #0x10f31c
0010f30c  movs       r0, #8
0010f30e  ldr        r1, [pc, #0x144]
0010f310  ldr        r1, [r1]
0010f312  strb       r0, [r1]
0010f314  movs       r0, #0
0010f316  ldr        r1, [pc, #0x140]
0010f318  strb       r0, [r1]
0010f31a  b          #0x10f334
0010f31c  ldr        r0, [pc, #0x134]
0010f31e  ldr        r0, [r0]
0010f320  ldrb       r0, [r0, #4]
0010f322  ldr        r1, [pc, #0x130]
0010f324  ldr        r1, [r1]
0010f326  ldrb       r1, [r1, #3]
0010f328  cmp        r0, r1
0010f32a  beq        #0x10f334
0010f32c  movs       r0, #5
0010f32e  ldr        r1, [pc, #0x124]
0010f330  ldr        r1, [r1]
0010f332  strb       r0, [r1]
0010f334  ldr        r0, [pc, #0x124]
0010f336  ldrb       r0, [r0, #0x15]
0010f338  and        r0, r0, #0xfb
0010f33c  ldr        r1, [pc, #0x11c]
0010f33e  strb       r0, [r1, #0x15]
0010f340  b          #0x10f444
0010f342  ldrb       r5, [r4, #8]
0010f344  cbnz       r5, #0x10f372
0010f346  ldr        r0, [pc, #0x108]
0010f348  ldrb       r0, [r0, #0xc]
0010f34a  cmp        r0, #3
0010f34c  bne        #0x10f372
0010f34e  movs       r0, #1
0010f350  ldr        r1, [pc, #0xfc]
0010f352  strb       r0, [r1, #0xc]
0010f354  ldr        r0, [pc, #0x104]
0010f356  ldrb       r0, [r0, #0x15]
0010f358  and        r0, r0, #0xf1
0010f35c  ldr        r1, [pc, #0xfc]
0010f35e  strb       r0, [r1, #0x15]
0010f360  movs       r3, #1
0010f362  movs       r2, #0x24
0010f364  movs       r1, #0
0010f366  ldr        r0, [pc, #0xf8]
0010f368  bl         #0x10f6d2
0010f36c  movs       r0, #0
0010f36e  ldr        r1, [pc, #0xe0]
0010f370  str        r0, [r1, #4]
0010f372  b          #0x10f444
0010f374  ldrb       r1, [r4, #6]
0010f376  ldrb       r0, [r4, #5]
0010f378  add.w      r0, r1, r0, lsl #8
0010f37c  uxth       r6, r0
0010f37e  movs       r3, #1
0010f380  movs       r2, #0x2c
0010f382  movs       r1, #0
0010f384  add        r0, sp, #4
0010f386  bl         #0x10f6d2
0010f38a  ldrb       r0, [r4, #8]
0010f38c  cmp        r0, #8
0010f38e  bgt        #0x10f396
0010f390  ldrb       r0, [r4, #8]
0010f392  ldr        r1, [pc, #0xd0]
0010f394  strb       r0, [r1, #2]
0010f396  movs       r3, #0
0010f398  movs       r2, #6
0010f39a  add.w      r1, r4, #0xa
0010f39e  add        r0, sp, #4
0010f3a0  bl         #0x10f6d2
0010f3a4  sub.w      r2, r6, #9
0010f3a8  movs       r3, #6
0010f3aa  add.w      r1, r4, #0x10
0010f3ae  add.w      r0, sp, #0xa
0010f3b2  bl         #0x10f6d2
0010f3b6  ldrb.w     r0, [sp, #0xa]
0010f3ba  cbnz       r0, #0x10f3d8
0010f3bc  movs       r3, #1
0010f3be  movs       r2, #0x1e
0010f3c0  movs       r1, #0
0010f3c2  add.w      r0, sp, #0xa
0010f3c6  bl         #0x10f6d2
0010f3ca  add        r1, sp, #4
0010f3cc  adds       r0, r1, #6
0010f3ce  bl         #0x10f56c
0010f3d2  movs       r0, #0
0010f3d4  strb.w     r0, [sp, #0x2d]
0010f3d8  movs       r1, #1
0010f3da  add        r0, sp, #4
0010f3dc  bl         #0x10f4e8
0010f3e0  ldr        r0, [pc, #0x80]
0010f3e2  ldrb       r0, [r0, #3]
0010f3e4  adds       r0, r0, #1
0010f3e6  ldr        r1, [pc, #0x7c]
0010f3e8  strb       r0, [r1, #3]
0010f3ea  mov        r0, r1
0010f3ec  ldrb       r0, [r0, #3]
0010f3ee  ldrb       r1, [r1, #2]
0010f3f0  cmp        r0, r1
0010f3f2  blt        #0x10f3fa
0010f3f4  movs       r0, #0
0010f3f6  ldr        r1, [pc, #0x6c]
0010f3f8  strb       r0, [r1, #1]
0010f3fa  b          #0x10f444
0010f3fc  b          #0x10f444
0010f3fe  movs       r0, #1
0010f400  ldr        r1, [pc, #0x64]
0010f402  strb       r0, [r1, #4]
0010f404  ldrb       r0, [r4, #8]
0010f406  strb       r0, [r1, #2]
0010f408  ldrb       r0, [r4, #9]
0010f40a  strb       r0, [r1, #3]
0010f40c  b          #0x10f444
0010f40e  movs       r0, #1
0010f410  ldr        r1, [pc, #0x54]
0010f412  strb       r0, [r1, #4]
0010f414  ldrb       r0, [r4, #8]
0010f416  strb       r0, [r1, #5]
0010f418  ldrb       r0, [r4, #9]
0010f41a  strb       r0, [r1, #6]
0010f41c  b          #0x10f444
0010f41e  b          #0x10f444
0010f420  b          #0x10f444
0010f422  movs       r3, #2
0010f424  movs       r2, #8
0010f426  ldr        r1, [pc, #0x44]
0010f428  add.w      r0, r4, #8
0010f42c  bl         #0x10f6d2
0010f430  cbnz       r0, #0x10f43a
0010f432  movs       r0, #1
0010f434  ldr        r1, [pc, #0x2c]
0010f436  strb       r0, [r1]
0010f438  b          #0x10f440
0010f43a  movs       r0, #0
0010f43c  ldr        r1, [pc, #0x24]
0010f43e  strb       r0, [r1]
0010f440  b          #0x10f444
0010f442  nop        
0010f444  nop        
0010f446  add        sp, #0x30
0010f448  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0010f44c  b          #0x10f39c
0010f44e  movs       r0, r2
0010f450  b          #0x10ef64
0010f452  movs       r0, r2
0010f454  b          #0x10ee70
0010f456  movs       r0, r2
0010f458  b          #0x10eeae
0010f45a  movs       r0, r2
0010f45c  cmp        r7, #0xbc
0010f45e  movs       r0, r4
0010f460  b          #0x10f368
0010f462  movs       r0, r2
0010f464  b          #0x10ee70
0010f466  movs       r0, r2
0010f468  b          #0x10eeac
0010f46a  movs       r0, r2
0010f46c  vst4.8     {d0, d1, d2, d3}, [r8:0x40], r0
0010f470  push.w     {r4, r5, r6, r7, r8, lr}
0010f474  mov        r7, r0
0010f476  mov        r5, r1
0010f478  ldr        r0, [pc, #0x68]
0010f47a  ldrh       r0, [r0, #0xe]
0010f47c  add        r0, r5
0010f47e  cmp        r0, #0xff
0010f480  bls        #0x10f48e
0010f482  ldr        r0, [pc, #0x60]
0010f484  ldrh       r0, [r0, #0xe]
0010f486  rsb.w      r4, r0, #0x100
0010f48a  subs       r6, r5, r4
0010f48c  b          #0x10f492
0010f48e  mov        r4, r5
0010f490  movs       r6, #0
0010f492  cbz        r7, #0x10f4a6
0010f494  ldr        r0, [pc, #0x4c]
0010f496  ldrh       r0, [r0, #0xe]
0010f498  add.w      r1, r0, #0x10e000
0010f49c  movs       r3, #0
0010f49e  mov        r2, r4
0010f4a0  mov        r0, r7
0010f4a2  bl         #0x10f6d2
0010f4a6  ldr        r0, [pc, #0x3c]
0010f4a8  ldrh       r0, [r0, #0xe]
0010f4aa  add        r0, r4
0010f4ac  ldr        r1, [pc, #0x34]
0010f4ae  strh       r0, [r1, #0xe]
0010f4b0  cbz        r6, #0x10f4c6
0010f4b2  cbz        r7, #0x10f4c2
0010f4b4  adds       r0, r7, r4
0010f4b6  movs       r3, #0
0010f4b8  mov        r2, r6
0010f4ba  mov.w      r1, #0x10e000
0010f4be  bl         #0x10f6d2
0010f4c2  ldr        r1, [pc, #0x20]
0010f4c4  strh       r6, [r1, #0xe]
0010f4c6  ldr        r0, [pc, #0x1c]
0010f4c8  ldrh       r0, [r0, #0x12]
0010f4ca  subs       r0, r0, r5
0010f4cc  uxth       r1, r0
0010f4ce  ldr        r0, [pc, #0x14]
0010f4d0  strh       r1, [r0, #0x12]
0010f4d2  ldrh       r0, [r0, #0xe]
0010f4d4  cmp        r0, #0xff
0010f4d6  ble        #0x10f4de
0010f4d8  movs       r0, #0
0010f4da  ldr        r1, [pc, #8]
0010f4dc  strh       r0, [r1, #0xe]
0010f4de  pop.w      {r4, r5, r6, r7, r8, pc}
0010f4e2  movs       r0, r0
0010f4e4  b          #0x10eff8
0010f4e6  movs       r0, r2
0010f4e8  push       {r4, r5, r6, lr}
0010f4ea  mov        r5, r0
0010f4ec  mov        r6, r1
0010f4ee  movs       r4, #0
0010f4f0  b          #0x10f55c
0010f4f2  add.w      r1, r4, r4, lsl #2
0010f4f6  ldr        r0, [pc, #0x70]
0010f4f8  ldrb.w     r0, [r0, r1, lsl #3]
0010f4fc  cmp        r0, #0xff
0010f4fe  bne        #0x10f55a
0010f500  adds       r0, r4, #1
0010f502  uxtb       r1, r0
0010f504  add.w      r2, r4, r4, lsl #2
0010f508  ldr        r0, [pc, #0x5c]
0010f50a  strb.w     r1, [r0, r2, lsl #3]
0010f50e  ldrb.w     r1, [r5, #0x29]
0010f512  add.w      r2, r4, r4, lsl #2
0010f516  add.w      r0, r0, r2, lsl #3
0010f51a  strb       r1, [r0, #1]
0010f51c  add.w      r2, r4, r4, lsl #2
0010f520  ldr        r1, [pc, #0x44]
0010f522  add.w      r1, r1, r2, lsl #3
0010f526  add.w      r0, r1, #9
0010f52a  movs       r3, #6
0010f52c  movs       r2, #0x1e
0010f52e  adds       r1, r5, #6
0010f530  bl         #0x10f6d2
0010f534  add.w      r2, r4, r4, lsl #2
0010f538  ldr        r1, [pc, #0x2c]
0010f53a  add.w      r1, r1, r2, lsl #3
0010f53e  adds       r0, r1, #3
0010f540  movs       r3, #0
0010f542  movs       r2, #6
0010f544  mov        r1, r5
0010f546  bl         #0x10f6d2
0010f54a  add.w      r1, r4, r4, lsl #2
0010f54e  ldr        r0, [pc, #0x18]
0010f550  add.w      r0, r0, r1, lsl #3
0010f554  strb       r6, [r0, #2]
0010f556  movs       r0, #0
0010f558  pop        {r4, r5, r6, pc}
0010f55a  adds       r4, r4, #1
0010f55c  cmp        r4, #0xa
0010f55e  blt        #0x10f4f2
0010f560  mov.w      r0, #-1
0010f564  b          #0x10f558
0010f566  movs       r0, r0
0010f568  b          #0x10f150
0010f56a  movs       r0, r2
0010f56c  push       {r4, r5, r6, lr}
0010f56e  mov        r5, r0
0010f570  mov        r6, r1
0010f572  movs       r4, #0
0010f574  b          #0x10f592
0010f576  add.w      r1, r4, r4, lsl #1
0010f57a  uxtb       r2, r1
0010f57c  ldrb       r0, [r6, r4]
0010f57e  mov        r1, r5
0010f580  bl         #0x10f89c
0010f584  movs       r1, #0x3a
0010f586  add.w      r0, r4, r4, lsl #1
0010f58a  adds       r0, r0, #2
0010f58c  strb       r1, [r5, r0]
0010f58e  adds       r0, r4, #1
0010f590  uxtb       r4, r0
0010f592  cmp        r4, #6
0010f594  blt        #0x10f576
0010f596  movs       r0, #0
0010f598  strb       r0, [r5, #0x11]
0010f59a  pop        {r4, r5, r6, pc}
0010f59c  push       {r4, r5, r6, lr}
0010f59e  ldr        r4, [pc, #0x80]
0010f5a0  movs       r6, #1
0010f5a2  b          #0x10f60e
0010f5a4  ldrb       r0, [r4]
0010f5a6  cmp        r0, #1
0010f5a8  beq        #0x10f5b4
0010f5aa  cmp        r0, #2
0010f5ac  beq        #0x10f5d0
0010f5ae  cmp        r0, #3
0010f5b0  bne        #0x10f606
0010f5b2  b          #0x10f5ea
0010f5b4  mov        r0, r4
0010f5b6  bl         #0x10f80c
0010f5ba  mov        r5, r0
0010f5bc  cmp        r5, #1
0010f5be  bne        #0x10f5c8
0010f5c0  movs       r0, #2
0010f5c2  strb       r0, [r4]
0010f5c4  strh       r0, [r4, #0x34]
0010f5c6  b          #0x10f5ce
0010f5c8  movs       r0, #1
0010f5ca  strb       r0, [r4]
0010f5cc  strh       r0, [r4, #0x34]
0010f5ce  b          #0x10f608
0010f5d0  mov        r0, r4
0010f5d2  bl         #0x10f832
0010f5d6  mov        r5, r0
0010f5d8  cmp        r5, #1
0010f5da  bne        #0x10f5e2
0010f5dc  movs       r0, #3
0010f5de  strb       r0, [r4]
0010f5e0  b          #0x10f5e8
0010f5e2  movs       r0, #1
0010f5e4  strb       r0, [r4]
0010f5e6  strh       r0, [r4, #0x34]
0010f5e8  b          #0x10f608
0010f5ea  mov        r0, r4
0010f5ec  bl         #0x10f7d8
0010f5f0  mov        r5, r0
0010f5f2  cmp        r5, #1
0010f5f4  bne        #0x10f5fe
0010f5f6  mov        r0, r4
0010f5f8  bl         #0x10ed84
0010f5fc  movs       r6, #0
0010f5fe  movs       r0, #1
0010f600  strb       r0, [r4]
0010f602  strh       r0, [r4, #0x34]
0010f604  b          #0x10f608
0010f606  nop        
0010f608  nop        
0010f60a  cbnz       r6, #0x10f60e
0010f60c  b          #0x10f61a
0010f60e  ldr        r0, [pc, #0x10]
0010f610  subs       r0, #0x1a
0010f612  ldrh       r0, [r0, #0x12]
0010f614  ldrh       r1, [r4, #0x34]
0010f616  cmp        r0, r1
0010f618  bge        #0x10f5a4
0010f61a  nop        
0010f61c  pop        {r4, r5, r6, pc}
0010f61e  movs       r0, r0
0010f620  b          #0x10f168
0010f622  movs       r0, r2
0010f624  push.w     {r4, r5, r6, r7, r8, lr}
0010f628  mov        r8, r0
0010f62a  mov        r7, r1
0010f62c  cbnz       r7, #0x10f634
0010f62e  movs       r0, #0
0010f630  pop.w      {r4, r5, r6, r7, r8, pc}
0010f634  ldr        r0, [pc, #0x80]
0010f636  ldrh       r0, [r0, #0x12]
0010f638  rsb.w      r0, r0, #0x100
0010f63c  cmp        r0, r7
0010f63e  bhs        #0x10f64a
0010f640  ldr        r0, [pc, #0x74]
0010f642  ldrh       r0, [r0, #0x12]
0010f644  rsb.w      r4, r0, #0x100
0010f648  b          #0x10f64c
0010f64a  mov        r4, r7
0010f64c  ldr        r0, [pc, #0x68]
0010f64e  ldrh       r0, [r0, #0x10]
0010f650  add        r0, r4
0010f652  cmp        r0, #0xff
0010f654  bls        #0x10f662
0010f656  ldr        r0, [pc, #0x60]
0010f658  ldrh       r0, [r0, #0x10]
0010f65a  rsb.w      r5, r0, #0x100
0010f65e  subs       r6, r4, r5
0010f660  b          #0x10f666
0010f662  mov        r5, r4
0010f664  movs       r6, #0
0010f666  ldr        r1, [pc, #0x50]
0010f668  ldrh       r1, [r1, #0x10]
0010f66a  add.w      r0, r1, #0x10e000
0010f66e  movs       r3, #0
0010f670  mov        r2, r5
0010f672  mov        r1, r8
0010f674  bl         #0x10f6d2
0010f678  ldr        r0, [pc, #0x3c]
0010f67a  ldrh       r0, [r0, #0x10]
0010f67c  add        r0, r5
0010f67e  uxth       r1, r0
0010f680  ldr        r0, [pc, #0x34]
0010f682  strh       r1, [r0, #0x10]
0010f684  cbz        r6, #0x10f69a
0010f686  add.w      r1, r8, r5
0010f68a  movs       r3, #0
0010f68c  mov        r2, r6
0010f68e  mov.w      r0, #0x10e000
0010f692  bl         #0x10f6d2
0010f696  ldr        r0, [pc, #0x20]
0010f698  strh       r6, [r0, #0x10]
0010f69a  ldr        r0, [pc, #0x1c]
0010f69c  ldrh       r0, [r0, #0x12]
0010f69e  add        r0, r4
0010f6a0  uxth       r1, r0
0010f6a2  ldr        r0, [pc, #0x14]
0010f6a4  strh       r1, [r0, #0x12]
0010f6a6  ldrh       r0, [r0, #0x10]
0010f6a8  cmp        r0, #0xff
0010f6aa  ble        #0x10f6b2
0010f6ac  movs       r1, #0
0010f6ae  ldr        r0, [pc, #8]
0010f6b0  strh       r1, [r0, #0x10]
0010f6b2  uxth       r0, r4
0010f6b4  b          #0x10f630
0010f6b6  movs       r0, r0
0010f6b8  b          #0x10f1cc
0010f6ba  movs       r0, r2
0010f6bc  svc        #0xf
0010f6be  svc        #0xb
0010f6c0  svc        #0x41
0010f6c2  svc        #0x11
0010f6c4  svc        #6
0010f6c6  svc        #2
0010f6c8  svc        #0x41
0010f6ca  svc        #0x40
0010f6cc  svc        #0x40
0010f6ce  svc        #0x42
0010f6d0  svc        #0x40
0010f6d2  svc        #0x10
0010f6d4  svc        #7
0010f6d6  svc        #9
0010f6d8  svc        #0xa
0010f6da  svc        #8
0010f6dc  svc        #1
0010f6de  svc        #0x41
0010f6e0  svc        #0x43
0010f6e2  svc        #0x45
0010f6e4  svc        #0
0010f6e6  movs       r0, r0
0010f6e8  ldr        r0, [pc, #0xc]
0010f6ea  ldr        r0, [r0]
0010f6ec  bic        r0, r0, #0x80000000
0010f6f0  ldr        r1, [pc, #8]
0010f6f2  str.w      r0, [r1, #0x200]
0010f6f6  bx         lr
0010f6f8  lsls       r0, r0, #8
0010f6fa  stm        r0!, {r2, r3, r4}
0010f6fc  movs       r0, r0
0010f6fe  stm        r0!, {r2, r3, r4}
0010f700  ldr        r0, [pc, #0xc]
0010f702  ldr        r0, [r0]
0010f704  orr        r0, r0, #0x80000000
0010f708  ldr        r1, [pc, #8]
0010f70a  str.w      r0, [r1, #0x200]
0010f70e  bx         lr
0010f710  lsls       r0, r0, #8
0010f712  stm        r0!, {r2, r3, r4}
0010f714  movs       r0, r0
0010f716  stm        r0!, {r2, r3, r4}
0010f718  push       {r4, lr}
0010f71a  mov        r2, r0
0010f71c  ldr        r0, [pc, #0x18]
0010f71e  subs       r0, r2, r0
0010f720  movs       r3, #0x28
0010f722  udiv       r4, r0, r3
0010f726  mls        r0, r3, r4, r0
0010f72a  cbz        r0, #0x10f732
0010f72c  mvn        r0, #0x15
0010f730  pop        {r4, pc}
0010f732  strb       r1, [r2, #2]
0010f734  movs       r0, #0
0010f736  b          #0x10f730
0010f738  b          #0x10f320
0010f73a  movs       r0, r2
0010f73c  movs       r2, #0
0010f73e  b          #0x10f74e
0010f740  ldr        r3, [pc, #0x10]
0010f742  str        r3, [r0]
0010f744  adds       r0, r0, #4
0010f746  ldr        r3, [pc, #0x10]
0010f748  str        r3, [r0]
0010f74a  adds       r0, r0, #4
0010f74c  adds       r2, #8
0010f74e  cmp        r2, r1
0010f750  blo        #0x10f740
0010f752  bx         lr
0010f754  adr        r5, #0x2e8
0010f756  strh       r2, [r3, #0x2c]
0010f758  b          #0x10f350
0010f75a  stm        r5!, {r1, r3, r4, r6, r7}
0010f75c  movs       r0, #0
0010f75e  ldr        r1, [pc, #0x20]
0010f760  ldr        r1, [r1]
0010f762  strb       r0, [r1, #1]
0010f764  ldr        r1, [pc, #0x18]
0010f766  ldr        r1, [r1]
0010f768  strb       r0, [r1, #2]
0010f76a  movs       r0, #0xff
0010f76c  ldr        r1, [pc, #0x10]
0010f76e  ldr        r1, [r1]
0010f770  strb       r0, [r1, #3]
0010f772  ldr        r1, [pc, #0xc]
0010f774  ldr        r1, [r1]
0010f776  strb       r0, [r1, #4]
0010f778  ldr        r1, [pc, #4]
0010f77a  ldr        r1, [r1]
0010f77c  strb       r0, [r1]
0010f77e  bx         lr
0010f780  b          #0x10f19c
0010f782  movs       r0, r2
0010f784  push       {r4, r5, r6, lr}
0010f786  mov        r6, r0
0010f788  mov        r5, r1
0010f78a  movs       r4, #0
0010f78c  b          #0x10f7c4
0010f78e  add.w      r1, r4, r4, lsl #2
0010f792  ldr        r0, [pc, #0x40]
0010f794  ldrb.w     r0, [r0, r1, lsl #3]
0010f798  cmp        r0, #0xff
0010f79a  beq        #0x10f7c2
0010f79c  add.w      r2, r4, r4, lsl #2
0010f7a0  ldr        r1, [pc, #0x30]
0010f7a2  add.w      r1, r1, r2, lsl #3
0010f7a6  adds       r0, r1, #3
0010f7a8  movs       r3, #2
0010f7aa  movs       r2, #6
0010f7ac  mov        r1, r6
0010f7ae  bl         #0x10f6d2
0010f7b2  cbnz       r0, #0x10f7c2
0010f7b4  add.w      r1, r4, r4, lsl #2
0010f7b8  ldr        r0, [pc, #0x18]
0010f7ba  add.w      r0, r0, r1, lsl #3
0010f7be  str        r0, [r5]
0010f7c0  b          #0x10f7c8
0010f7c2  adds       r4, r4, #1
0010f7c4  cmp        r4, #0xa
0010f7c6  blt        #0x10f78e
0010f7c8  nop        
0010f7ca  cmp        r4, #0xa
0010f7cc  bne        #0x10f7d2
0010f7ce  movs       r0, #0
0010f7d0  str        r0, [r5]
0010f7d2  pop        {r4, r5, r6, pc}
0010f7d4  b          #0x10f3bc
0010f7d6  movs       r0, r2
0010f7d8  push.w     {r4, r5, r6, r7, r8, lr}
0010f7dc  mov        r4, r0
0010f7de  movs       r7, #1
0010f7e0  ldrh       r1, [r4, #0x34]
0010f7e2  adds       r0, r4, #7
0010f7e4  bl         #0x10f470
0010f7e8  movs       r6, #0
0010f7ea  movs       r5, #1
0010f7ec  b          #0x10f7fa
0010f7ee  adds       r0, r4, #4
0010f7f0  ldrb       r0, [r0, r5]
0010f7f2  add        r0, r6
0010f7f4  uxtb       r6, r0
0010f7f6  adds       r0, r5, #1
0010f7f8  uxth       r5, r0
0010f7fa  ldrh       r0, [r4, #0x34]
0010f7fc  adds       r0, r0, #3
0010f7fe  cmp        r0, r5
0010f800  bgt        #0x10f7ee
0010f802  cbz        r6, #0x10f806
0010f804  movs       r7, #0
0010f806  mov        r0, r7
0010f808  pop.w      {r4, r5, r6, r7, r8, pc}
0010f80c  push       {r4, r5, r6, lr}
0010f80e  mov        r4, r0
0010f810  movs       r5, #1
0010f812  movs       r3, #1
0010f814  movs       r2, #0x30
0010f816  movs       r1, #0
0010f818  adds       r0, r4, #4
0010f81a  bl         #0x10f6d2
0010f81e  movs       r1, #1
0010f820  adds       r0, r4, #4
0010f822  bl         #0x10f470
0010f826  ldrb       r0, [r4, #4]
0010f828  cmp        r0, #0xaa
0010f82a  beq        #0x10f82e
0010f82c  movs       r5, #0
0010f82e  mov        r0, r5
0010f830  pop        {r4, r5, r6, pc}
0010f832  push       {r4, r5, r6, lr}
0010f834  mov        r4, r0
0010f836  movs       r5, #1
0010f838  ldrh       r1, [r4, #0x34]
0010f83a  adds       r0, r4, #5
0010f83c  bl         #0x10f470
0010f840  ldrb       r1, [r4, #6]
0010f842  ldrb       r0, [r4, #5]
0010f844  orr.w      r0, r1, r0, lsl #8
0010f848  strh       r0, [r4, #0x36]
0010f84a  ldrh       r0, [r4, #0x36]
0010f84c  adds       r0, r0, #1
0010f84e  strh       r0, [r4, #0x34]
0010f850  ldrh       r0, [r4, #0x34]
0010f852  cmp        r0, #0x2d
0010f854  ble        #0x10f858
0010f856  movs       r5, #0
0010f858  mov        r0, r5
0010f85a  pop        {r4, r5, r6, pc}
0010f85c  push       {r4, lr}
0010f85e  mov        r2, r0
0010f860  mov        r3, r1
0010f862  movs       r1, #0
0010f864  b          #0x10f878
0010f866  add.w      r4, r1, r1, lsl #2
0010f86a  ldr        r0, [pc, #0x2c]
0010f86c  ldrb.w     r0, [r0, r4, lsl #3]
0010f870  cmp        r0, r2
0010f872  bne        #0x10f876
0010f874  b          #0x10f87c
0010f876  adds       r1, r1, #1
0010f878  cmp        r1, #0xa
0010f87a  blt        #0x10f866
0010f87c  nop        
0010f87e  cmp        r1, #0xa
0010f880  bge        #0x10f892
0010f882  add.w      r4, r1, r1, lsl #2
0010f886  ldr        r0, [pc, #0x10]
0010f888  add.w      r0, r0, r4, lsl #3
0010f88c  str        r0, [r3]
0010f88e  movs       r0, #0
0010f890  pop        {r4, pc}
0010f892  mov.w      r0, #-1
0010f896  b          #0x10f890
0010f898  b          #0x10f480
0010f89a  movs       r0, r2
0010f89c  push       {r4, r5, r6, r7, lr}
0010f89e  mov        r5, r0
0010f8a0  asrs       r3, r5, #4
0010f8a2  and        r4, r5, #0xf
0010f8a6  cmp        r3, #0xa
0010f8a8  blt        #0x10f8b0
0010f8aa  add.w      r6, r3, #0x37
0010f8ae  b          #0x10f8b4
0010f8b0  add.w      r6, r3, #0x30
0010f8b4  strb       r6, [r1, r2]
0010f8b6  cmp        r4, #0xa
0010f8b8  blt        #0x10f8c0
0010f8ba  add.w      r6, r4, #0x37
0010f8be  b          #0x10f8c4
0010f8c0  add.w      r6, r4, #0x30
0010f8c4  uxtb       r7, r6
0010f8c6  adds       r6, r2, #1
0010f8c8  strb       r7, [r1, r6]
0010f8ca  pop        {r4, r5, r6, r7, pc}
0010f8cc  movw       ip, #0xfa01
0010f8d0  movt       ip, #0x1e82
0010f8d4  bx         ip
0010f8d6  movw       ip, #0xfa39
0010f8da  movt       ip, #0x1e8a
0010f8de  bx         ip
0010f8e0  movw       ip, #0xfa01
0010f8e4  movt       ip, #0x1e8a
0010f8e8  bx         ip
0010f8ea  movw       ip, #0xfa01
0010f8ee  movt       ip, #0x1e8e
0010f8f2  bx         ip
0010f8f4  movw       ip, #0xfb61
0010f8f8  movt       ip, #0x1ed4
0010f8fc  bx         ip
0010f8fe  movw       ip, #0xfa3d
0010f902  movt       ip, #0x1ed4
0010f906  bx         ip
0010f908  strb       r1, [r0, r1]
0010f90a  adds       r2, #0x53
0010f90c  adds       r5, #0x38
0010f90e  movs       r1, r6
