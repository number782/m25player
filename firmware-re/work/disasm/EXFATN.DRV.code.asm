; EXFATN.DRV  code seg file=0x800..0x29e8 runtime=0x301200..0x3033e8 mode=arm32 insns=3613 skipped=2
; export=0x3030ec init=0xa8004e9 exit=0xa8004d9 data=0x202f00..0x202f38 extra(file off,size)=0x3800,0x4c00
00301200  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301204  sub        sp, #0x24
00301206  mov        r6, r0
00301208  mov        r8, r1
0030120a  mov        sb, r2
0030120c  ldr        r4, [r6, #8]
0030120e  movs       r0, #0
00301210  strb       r0, [r4, #1]
00301212  cmp.w      r8, #0x2f
00301216  beq        #0x3012d6
00301218  cmp.w      r8, #0x3a
0030121c  beq        #0x30122c
0030121e  cmp.w      r8, #0x5c
00301222  beq        #0x301234
00301224  cmp.w      r8, #0x7c
00301228  bne        #0x30130e
0030122a  b          #0x30124e
0030122c  movs       r1, #0
0030122e  strb.w     r1, [r4, #0x78]
00301232  b          #0x3013d4
00301234  ldrb.w     r0, [r4, #0x78]
00301238  cmp        r0, #0
0030123a  ble        #0x301248
0030123c  ldrb.w     r0, [r4, #0x78]
00301240  subs       r0, r0, #1
00301242  strb.w     r0, [r4, #0x78]
00301246  b          #0x30124c
00301248  movs       r0, #7
0030124a  strb       r0, [r4, #1]
0030124c  b          #0x3013d4
0030124e  ldrb.w     r0, [r4, #0x78]
00301252  cmp        r0, #0
00301254  ble        #0x3012d0
00301256  ldrb.w     r0, [r4, #0x78]
0030125a  subs       r0, r0, #1
0030125c  strb.w     r0, [r4, #0x78]
00301260  ldrb.w     r1, [r4, #0x78]
00301264  add.w      r0, r4, #0x30
00301268  add.w      r0, r0, r1, lsl #3
0030126c  ldr        r0, [r0, #4]
0030126e  ldrh       r1, [r4, #0x10]
00301270  lsls       r1, r1, #9
00301272  udiv       fp, r0, r1
00301276  ldrb.w     r1, [r4, #0x78]
0030127a  add.w      r0, r4, #0x30
0030127e  ldr.w      r7, [r0, r1, lsl #3]
00301282  mov        r2, fp
00301284  mov        r1, r7
00301286  mov        r0, r6
00301288  bl         #0x30304c
0030128c  mov        r7, r0
0030128e  cbnz       r7, #0x3012a0
00301290  ldrb       r0, [r4, #1]
00301292  cbnz       r0, #0x301298
00301294  movs       r0, #7
00301296  strb       r0, [r4, #1]
00301298  movs       r0, #0
0030129a  add        sp, #0x24
0030129c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003012a0  str        r7, [r4, #0x7c]
003012a2  ldrb.w     r1, [r4, #0x78]
003012a6  add.w      r0, r4, #0x30
003012aa  add.w      r0, r0, r1, lsl #3
003012ae  ldr        r0, [r0, #4]
003012b0  ldrh       r1, [r4, #0x10]
003012b2  lsls       r1, r1, #9
003012b4  udiv       r2, r0, r1
003012b8  mls        r0, r1, r2, r0
003012bc  str.w      r0, [r4, #0x80]
003012c0  movs       r0, #0x6e
003012c2  strb.w     r0, [r4, #0x85]
003012c6  movs       r0, #0
003012c8  strb.w     r0, [r4, #0x84]
003012cc  movs       r0, #1
003012ce  b          #0x30129a
003012d0  movs       r0, #7
003012d2  strb       r0, [r4, #1]
003012d4  b          #0x3013d4
003012d6  ldrb.w     r0, [r4, #0x78]
003012da  cmp        r0, #8
003012dc  bge        #0x3013c8
003012de  cmp.w      sb, #0
003012e2  beq        #0x301310
003012e4  ldrb.w     r1, [r4, #0x78]
003012e8  add.w      r0, r4, #0x30
003012ec  ldr.w      r7, [r0, r1, lsl #3]
003012f0  movs       r3, #0x10
003012f2  mov        r2, sp
003012f4  mov        r1, sb
003012f6  mov        r0, r6
003012f8  bl         #0x302560
003012fc  mov        r5, r0
003012fe  movs       r3, #0x2d
00301300  movs       r2, #0
00301302  mov        r1, r2
00301304  mov        r0, r2
00301306  bl         #0x3021d8
0030130a  str        r0, [sp, #0x20]
0030130c  b          #0x301336
0030130e  b          #0x3013ce
00301310  ldrb.w     r0, [r4, #0x85]
00301314  cmp        r0, #0x69
00301316  bne        #0x301320
00301318  movs       r0, #9
0030131a  strb       r0, [r4, #1]
0030131c  movs       r0, #0
0030131e  b          #0x30129a
00301320  movs       r3, #0x2d
00301322  movs       r2, #0
00301324  mov        r1, r2
00301326  mov        r0, r2
00301328  bl         #0x3021d8
0030132c  str        r0, [sp, #0x20]
0030132e  mov        r0, r6
00301330  bl         #0x3023e0
00301334  mov        r5, r0
00301336  cbnz       r5, #0x30134c
00301338  movs       r0, #9
0030133a  strb       r0, [r4, #1]
0030133c  movs       r3, #0x2e
0030133e  movs       r2, #0
00301340  mov        r1, r2
00301342  ldr        r0, [sp, #0x20]
00301344  bl         #0x3021d8
00301348  movs       r0, #0
0030134a  b          #0x30129a
0030134c  ldrb       r1, [r6, #1]
0030134e  mov        r0, r5
00301350  bl         #0x302aba
00301354  mov        sl, r0
00301356  and        r0, sl, #0x10
0030135a  cmp        r0, #0x10
0030135c  bne        #0x3013b4
0030135e  ldrb.w     r0, [r4, #0x78]
00301362  adds       r0, r0, #1
00301364  strb.w     r0, [r4, #0x78]
00301368  ldrb       r0, [r6, #1]
0030136a  cmp        r0, #2
0030136c  bne        #0x30139e
0030136e  movs       r1, #0x6e
00301370  mov        r0, r6
00301372  bl         #0x302220
00301376  mov        r5, r0
00301378  cbnz       r5, #0x30138e
0030137a  movs       r0, #9
0030137c  strb       r0, [r4, #1]
0030137e  movs       r3, #0x2e
00301380  movs       r2, #0
00301382  mov        r1, r2
00301384  ldr        r0, [sp, #0x20]
00301386  bl         #0x3021d8
0030138a  movs       r0, #0
0030138c  b          #0x30129a
0030138e  ldrb.w     r2, [r4, #0x78]
00301392  add.w      r0, r4, #0x30
00301396  ldr        r1, [r5, #0x14]
00301398  str.w      r1, [r0, r2, lsl #3]
0030139c  b          #0x3013b8
0030139e  ldrh       r0, [r5, #0x1a]
003013a0  ldrh       r1, [r5, #0x14]
003013a2  add.w      r1, r0, r1, lsl #16
003013a6  ldrb.w     r2, [r4, #0x78]
003013aa  add.w      r0, r4, #0x30
003013ae  str.w      r1, [r0, r2, lsl #3]
003013b2  b          #0x3013b8
003013b4  movs       r0, #0x14
003013b6  strb       r0, [r4, #1]
003013b8  movs       r3, #0x2e
003013ba  movs       r2, #0
003013bc  mov        r1, r2
003013be  ldr        r0, [sp, #0x20]
003013c0  bl         #0x3021d8
003013c4  b          #0x3013cc
003013c6  b          #0x3013c8
003013c8  movs       r0, #7
003013ca  strb       r0, [r4, #1]
003013cc  b          #0x3013d4
003013ce  movs       r0, #0x15
003013d0  strb       r0, [r4, #1]
003013d2  nop        
003013d4  nop        
003013d6  ldrb       r0, [r4, #1]
003013d8  cbnz       r0, #0x301412
003013da  cmp.w      r8, #0x7c
003013de  beq        #0x301412
003013e0  movs       r1, #0
003013e2  ldrb.w     r2, [r4, #0x78]
003013e6  add.w      r0, r4, #0x30
003013ea  add.w      r0, r0, r2, lsl #3
003013ee  str        r1, [r0, #4]
003013f0  movs       r0, #0xe0
003013f2  adds       r4, #0x80
003013f4  strb       r0, [r4, #4]
003013f6  movs       r0, #0x69
003013f8  strb       r0, [r4, #5]
003013fa  movs       r0, #0
003013fc  str        r0, [r4], #-0x80
00301400  ldrb.w     r1, [r4, #0x78]
00301404  add.w      r0, r4, #0x30
00301408  ldr.w      r0, [r0, r1, lsl #3]
0030140c  str        r0, [r4, #0x7c]
0030140e  movs       r0, #1
00301410  b          #0x30129a
00301412  movs       r0, #0
00301414  b          #0x30129a
00301416  movs       r0, r0
00301418  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030141c  mov        r7, r0
0030141e  mov        sb, r1
00301420  mov        sl, r2
00301422  mov        fp, r3
00301424  ldr        r4, [r7, #8]
00301426  movs       r0, #0
00301428  strb       r0, [r4, #1]
0030142a  sub.w      r0, sb, #0x80
0030142e  cmp        r0, #5
00301430  bhs        #0x3014c2
00301432  tbb        [pc, r0]
00301436  movs       r5, #3
00301438  adds       r3, #0xe
0030143a  movs       r6, r7
0030143c  ldrb.w     r0, [r4, #0x85]
00301440  cmp        r0, #0x70
00301442  bne        #0x30144e
00301444  movs       r0, #7
00301446  strb       r0, [r4, #1]
00301448  movs       r0, #0
0030144a  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030144e  movs       r5, #0x6e
00301450  b          #0x3014ca
00301452  ldrb.w     r1, [r4, #0x78]
00301456  add.w      r0, r4, #0x30
0030145a  ldr.w      r0, [r0, r1, lsl #3]
0030145e  str        r0, [r4, #0x7c]
00301460  movs       r0, #0
00301462  str.w      r0, [r4, #0x80]
00301466  movs       r1, #0
00301468  ldrb.w     r2, [r4, #0x78]
0030146c  add.w      r0, r4, #0x30
00301470  add.w      r0, r0, r2, lsl #3
00301474  str        r1, [r0, #4]
00301476  movs       r0, #0xe0
00301478  strb.w     r0, [r4, #0x84]
0030147c  movs       r5, #0x6e
0030147e  b          #0x3014ca
00301480  ldrb.w     r1, [r4, #0x78]
00301484  add.w      r0, r4, #0x30
00301488  add.w      r0, r0, r1, lsl #3
0030148c  ldr        r0, [r0, #4]
0030148e  cbnz       r0, #0x301498
00301490  movs       r0, #7
00301492  strb       r0, [r4, #1]
00301494  movs       r0, #0
00301496  b          #0x30144a
00301498  movs       r5, #0x70
0030149a  b          #0x3014ca
0030149c  mov        r0, r7
0030149e  bl         #0x302ac8
003014a2  cbnz       r0, #0x3014a8
003014a4  movs       r0, #0
003014a6  b          #0x30144a
003014a8  movs       r0, #0
003014aa  strb.w     r0, [r4, #0x84]
003014ae  movs       r5, #0x70
003014b0  b          #0x3014ca
003014b2  movs       r3, #0
003014b4  movs       r2, #0x7c
003014b6  mov        r1, sl
003014b8  ldr        r0, [pc, #0xa8]
003014ba  bl         #0x3021ee
003014be  movs       r0, #0
003014c0  b          #0x30144a
003014c2  movs       r0, #0x15
003014c4  strb       r0, [r4, #1]
003014c6  movs       r0, #0
003014c8  b          #0x30144a
003014ca  nop        
003014cc  b          #0x30155c
003014ce  movs       r3, #0x2d
003014d0  movs       r2, #0
003014d2  mov        r1, r2
003014d4  mov        r0, r2
003014d6  bl         #0x3021d8
003014da  str        r0, [sp]
003014dc  mov        r1, r5
003014de  mov        r0, r7
003014e0  bl         #0x302220
003014e4  mov        r6, r0
003014e6  cbnz       r6, #0x3014fa
003014e8  movs       r0, #9
003014ea  strb       r0, [r4, #1]
003014ec  movs       r3, #0x2e
003014ee  movs       r2, #0
003014f0  mov        r1, r2
003014f2  ldr        r0, [sp]
003014f4  bl         #0x3021d8
003014f8  b          #0x30155e
003014fa  ldrb       r0, [r6]
003014fc  cbnz       r0, #0x30151a
003014fe  cmp        r5, #0x6e
00301500  bne        #0x30151a
00301502  movs       r0, #0x70
00301504  strb.w     r0, [r4, #0x85]
00301508  movs       r0, #7
0030150a  strb       r0, [r4, #1]
0030150c  movs       r3, #0x2e
0030150e  movs       r2, #0
00301510  mov        r1, r2
00301512  ldr        r0, [sp]
00301514  bl         #0x3021d8
00301518  b          #0x30155e
0030151a  ldrb       r2, [r7, #1]
0030151c  movs       r1, #0
0030151e  mov        r0, r6
00301520  bl         #0x30280c
00301524  cmp        r0, #0
00301526  ble        #0x301550
00301528  mov        r2, fp
0030152a  mov        r1, sl
0030152c  mov        r0, r7
0030152e  bl         #0x302b50
00301532  mov        r8, r0
00301534  cmp.w      r8, #0
00301538  beq        #0x301550
0030153a  movs       r0, #0x6e
0030153c  strb.w     r0, [r4, #0x85]
00301540  movs       r3, #0x2e
00301542  movs       r2, #0
00301544  mov        r1, r2
00301546  ldr        r0, [sp]
00301548  bl         #0x3021d8
0030154c  mov        r0, r8
0030154e  b          #0x30144a
00301550  movs       r3, #0x2e
00301552  movs       r2, #0
00301554  mov        r1, r2
00301556  ldr        r0, [sp]
00301558  bl         #0x3021d8
0030155c  b          #0x3014ce
0030155e  nop        
00301560  movs       r0, #0
00301562  b          #0x30144a
00301564  adds       r1, #0x68
00301566  movs       r0, r6
00301568  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030156c  sub        sp, #4
0030156e  mov        fp, r1
00301570  mov        r4, r3
00301572  movs       r7, #0
00301574  ldr        r0, [sp, #4]
00301576  ldr.w      sl, [r0, #8]
0030157a  movs       r0, #0
0030157c  strb.w     r0, [sl, #1]
00301580  movs       r6, #0
00301582  ldr        r1, [r4, #0x1c]
00301584  ldr        r0, [sp, #0xc]
00301586  add        r0, r1
00301588  ldr        r1, [r4, #8]
0030158a  cmp        r0, r1
0030158c  bls        #0x301598
0030158e  ldr        r1, [r4, #0x1c]
00301590  ldr        r0, [r4, #8]
00301592  sub.w      r8, r0, r1
00301596  b          #0x30159c
00301598  ldr.w      r8, [sp, #0xc]
0030159c  mov        r7, r8
0030159e  ldrh       r0, [r4, #0x18]
003015a0  ubfx       sb, r0, #0, #9
003015a4  cmp.w      sb, #0
003015a8  beq        #0x301634
003015aa  add.w      r0, sb, r8
003015ae  cmp.w      r0, #0x200
003015b2  bls        #0x3015be
003015b4  rsb.w      r6, sb, #0x200
003015b8  sub.w      r7, r8, r6
003015bc  b          #0x3015c2
003015be  mov        r6, r8
003015c0  movs       r7, #0
003015c2  movs       r3, #0x2d
003015c4  movs       r2, #0
003015c6  mov        r1, r2
003015c8  mov        r0, r2
003015ca  bl         #0x3021d8
003015ce  str        r0, [sp]
003015d0  movs       r3, #1
003015d2  mov        r2, r4
003015d4  ldr        r1, [pc, #0x13c]
003015d6  ldr        r0, [sp, #4]
003015d8  bl         #0x301ea4
003015dc  cbnz       r0, #0x3015f2
003015de  movs       r3, #0x2e
003015e0  movs       r2, #0
003015e2  mov        r1, r2
003015e4  ldr        r0, [sp]
003015e6  bl         #0x3021d8
003015ea  movs       r0, #0
003015ec  add        sp, #0x14
003015ee  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003015f2  ldr        r0, [pc, #0x120]
003015f4  add.w      r1, r0, sb
003015f8  movs       r3, #0
003015fa  mov        r2, r6
003015fc  mov        r0, fp
003015fe  bl         #0x3021ee
00301602  movs       r3, #0x2e
00301604  movs       r2, #0
00301606  mov        r1, r2
00301608  ldr        r0, [sp]
0030160a  bl         #0x3021d8
0030160e  ldr        r0, [r4, #0x1c]
00301610  add        r0, r6
00301612  str        r0, [r4, #0x1c]
00301614  ldrh.w     r1, [sl, #0x10]
00301618  lsls       r1, r1, #9
0030161a  ldr        r0, [r4, #0x1c]
0030161c  udiv       r2, r0, r1
00301620  mls        r0, r1, r2, r0
00301624  str        r0, [r4, #0x18]
00301626  ldr        r0, [r4, #0x18]
00301628  cbnz       r0, #0x301634
0030162a  mov        r1, r4
0030162c  ldr        r0, [sp, #4]
0030162e  bl         #0x302408
00301632  str        r0, [r4, #0x14]
00301634  cbnz       r7, #0x30163a
00301636  mov        r0, r6
00301638  b          #0x3015ec
0030163a  ubfx       r5, r7, #9, #8
0030163e  cbz        r5, #0x30167c
00301640  add.w      r1, fp, r6
00301644  mov        r3, r5
00301646  mov        r2, r4
00301648  ldr        r0, [sp, #4]
0030164a  bl         #0x301ea4
0030164e  cbnz       r0, #0x301654
00301650  movs       r0, #0
00301652  b          #0x3015ec
00301654  ldr        r0, [r4, #0x1c]
00301656  add.w      r0, r0, r5, lsl #9
0030165a  str        r0, [r4, #0x1c]
0030165c  ldrh.w     r1, [sl, #0x10]
00301660  lsls       r1, r1, #9
00301662  ldr        r0, [r4, #0x1c]
00301664  udiv       r2, r0, r1
00301668  mls        r0, r1, r2, r0
0030166c  str        r0, [r4, #0x18]
0030166e  ldr        r0, [r4, #0x18]
00301670  cbnz       r0, #0x30167c
00301672  mov        r1, r4
00301674  ldr        r0, [sp, #4]
00301676  bl         #0x302408
0030167a  str        r0, [r4, #0x14]
0030167c  ubfx       r7, r7, #0, #9
00301680  cbnz       r7, #0x301688
00301682  add.w      r0, r6, r5, lsl #9
00301686  b          #0x3015ec
00301688  movs       r3, #0x2d
0030168a  movs       r2, #0
0030168c  mov        r1, r2
0030168e  mov        r0, r2
00301690  bl         #0x3021d8
00301694  str        r0, [sp]
00301696  movs       r3, #1
00301698  mov        r2, r4
0030169a  ldr        r1, [pc, #0x78]
0030169c  ldr        r0, [sp, #4]
0030169e  bl         #0x301ea4
003016a2  cbnz       r0, #0x3016b4
003016a4  movs       r3, #0x2e
003016a6  movs       r2, #0
003016a8  mov        r1, r2
003016aa  ldr        r0, [sp]
003016ac  bl         #0x3021d8
003016b0  movs       r0, #0
003016b2  b          #0x3015ec
003016b4  add.w      r1, fp, r6
003016b8  add.w      r0, r1, r5, lsl #9
003016bc  movs       r3, #0
003016be  mov        r2, r7
003016c0  ldr        r1, [pc, #0x50]
003016c2  bl         #0x3021ee
003016c6  movs       r3, #0x2e
003016c8  movs       r2, #0
003016ca  mov        r1, r2
003016cc  ldr        r0, [sp]
003016ce  bl         #0x3021d8
003016d2  ldr        r0, [r4, #0x1c]
003016d4  add        r0, r7
003016d6  str        r0, [r4, #0x1c]
003016d8  ldrh.w     r1, [sl, #0x10]
003016dc  lsls       r1, r1, #9
003016de  ldr        r0, [r4, #0x1c]
003016e0  udiv       r2, r0, r1
003016e4  mls        r0, r1, r2, r0
003016e8  str        r0, [r4, #0x18]
003016ea  ldrh.w     r1, [sl, #0x10]
003016ee  lsls       r1, r1, #9
003016f0  ldr        r0, [r4, #0x1c]
003016f2  udiv       r2, r0, r1
003016f6  mls        r0, r1, r2, r0
003016fa  str        r0, [r4, #0x18]
003016fc  ldr        r0, [r4, #0x18]
003016fe  cbnz       r0, #0x30170a
00301700  mov        r1, r4
00301702  ldr        r0, [sp, #4]
00301704  bl         #0x302408
00301708  str        r0, [r4, #0x14]
0030170a  add.w      r0, r6, r5, lsl #9
0030170e  add        r0, r7
00301710  b          #0x3015ec
00301712  movs       r0, r0
00301714  asrs       r0, r0, #0x10
00301716  movs       r0, r4
00301718  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0030171c  mov        r6, r1
0030171e  mov        r4, r3
00301720  ldr        r0, [sp]
00301722  ldr        r5, [r0, #8]
00301724  movs       r0, #0
00301726  strb       r0, [r5, #1]
00301728  ldr        r0, [sp, #8]
0030172a  cbz        r0, #0x301736
0030172c  cmp        r0, #1
0030172e  beq        #0x30174a
00301730  cmp        r0, #2
00301732  bne        #0x301778
00301734  b          #0x301766
00301736  cmp        r6, #0
00301738  bge        #0x301746
0030173a  movs       r0, #0x19
0030173c  strb       r0, [r5, #1]
0030173e  movs       r0, #0
00301740  add        sp, #0x10
00301742  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00301746  mov        r7, r6
00301748  b          #0x301780
0030174a  cmp        r6, #0
0030174c  ble        #0x301750
0030174e  b          #0x301760
00301750  rsbs       r1, r6, #0
00301752  ldr        r0, [r4, #0x1c]
00301754  cmp        r0, r1
00301756  bhs        #0x301760
00301758  movs       r0, #0x19
0030175a  strb       r0, [r5, #1]
0030175c  movs       r0, #0
0030175e  b          #0x301740
00301760  ldr        r0, [r4, #0x1c]
00301762  adds       r7, r0, r6
00301764  b          #0x301780
00301766  cmp        r6, #0
00301768  ble        #0x301772
0030176a  movs       r0, #0x19
0030176c  strb       r0, [r5, #1]
0030176e  movs       r0, #0
00301770  b          #0x301740
00301772  ldr        r0, [r4, #8]
00301774  adds       r7, r0, r6
00301776  b          #0x301780
00301778  movs       r0, #0x19
0030177a  strb       r0, [r5, #1]
0030177c  movs       r0, #0
0030177e  b          #0x301740
00301780  nop        
00301782  ldr        r0, [r4, #8]
00301784  cmp        r0, r7
00301786  bhs        #0x301790
00301788  movs       r0, #6
0030178a  strb       r0, [r5, #1]
0030178c  movs       r0, #0
0030178e  b          #0x301740
00301790  ldrh       r0, [r5, #0x10]
00301792  lsls       r0, r0, #9
00301794  udiv       sl, r7, r0
00301798  ldr        r0, [r4, #4]
0030179a  str        r0, [r4, #0x14]
0030179c  ldr        r0, [r4, #0x24]
0030179e  cbz        r0, #0x3017e2
003017a0  ldrb       r0, [r4]
003017a2  and        r0, r0, #0x7f
003017a6  cmp        r0, #1
003017a8  bne        #0x3017b6
003017aa  ldr.w      sb, [r4, #0x24]
003017ae  str.w      r0, [sb, #8]
003017b2  strb.w     r0, [sb, #0xd]
003017b6  ldrb       r0, [r4]
003017b8  and        r0, r0, #0x7f
003017bc  cmp        r0, #2
003017be  bne        #0x3017ea
003017c0  ldr.w      r8, [r4, #0x24]
003017c4  mov        r1, r4
003017c6  ldr        r0, [sp]
003017c8  bl         #0x3030b8
003017cc  ldr.w      r0, [r8]
003017d0  cbnz       r0, #0x3017e4
003017d2  ldrh       r0, [r5, #0x10]
003017d4  add.w      r0, r7, r0, lsl #9
003017d8  subs       r0, r0, #1
003017da  ldrh       r1, [r5, #0x10]
003017dc  lsls       r1, r1, #9
003017de  udiv       sl, r0, r1
003017e2  b          #0x3017ea
003017e4  movs       r0, #1
003017e6  str.w      r0, [r8, #4]
003017ea  ldr.w      fp, [r4, #0x14]
003017ee  b          #0x301814
003017f0  mov        r1, r4
003017f2  ldr        r0, [sp]
003017f4  bl         #0x302408
003017f8  mov        fp, r0
003017fa  cmp.w      fp, #0
003017fe  beq        #0x30180a
00301800  str.w      fp, [r4, #0x14]
00301804  sub.w      sl, sl, #1
00301808  b          #0x301814
0030180a  ldrb       r0, [r5, #1]
0030180c  cbnz       r0, #0x301810
0030180e  b          #0x30181a
00301810  movs       r0, #0
00301812  b          #0x301740
00301814  cmp.w      sl, #0
00301818  bne        #0x3017f0
0030181a  nop        
0030181c  ldrh       r0, [r5, #0x10]
0030181e  lsls       r0, r0, #9
00301820  udiv       r1, r7, r0
00301824  mls        r0, r0, r1, r7
00301828  str        r0, [r4, #0x18]
0030182a  str        r7, [r4, #0x1c]
0030182c  movs       r0, #1
0030182e  b          #0x301740
00301830  push       {r4, r5, lr}
00301832  mov        r4, r0
00301834  mov        r5, r3
00301836  ldr        r3, [r4, #8]
00301838  movs       r0, #0
0030183a  strb       r0, [r3, #1]
0030183c  ldr        r0, [r2, #0x1c]
0030183e  str        r0, [r1]
00301840  movs       r0, #1
00301842  pop        {r4, r5, pc}
00301844  push       {r4, r5, lr}
00301846  mov        r4, r0
00301848  mov        r5, r1
0030184a  ldr        r1, [r4, #8]
0030184c  ldrb       r0, [r1, #1]
0030184e  pop        {r4, r5, pc}
00301850  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301854  sub        sp, #0x1c
00301856  mov        r8, r0
00301858  mov        r4, r1
0030185a  mov        sb, r2
0030185c  ldr.w      r5, [r8, #8]
00301860  movs       r0, #0
00301862  strb       r0, [r5, #1]
00301864  ldrb.w     r0, [r5, #0x85]
00301868  cmp        r0, #0x69
0030186a  beq        #0x301878
0030186c  cmp.w      sb, #1
00301870  beq        #0x301878
00301872  cmp.w      sb, #2
00301876  bne        #0x301884
00301878  movs       r0, #0x19
0030187a  strb       r0, [r5, #1]
0030187c  movs       r0, #0
0030187e  add        sp, #0x1c
00301880  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301884  movs       r3, #0x2d
00301886  movs       r2, #0
00301888  mov        r1, r2
0030188a  mov        r0, r2
0030188c  bl         #0x3021d8
00301890  str        r0, [sp, #0x10]
00301892  mov        r0, r8
00301894  bl         #0x3023e0
00301898  mov        r7, r0
0030189a  cbnz       r7, #0x3018ac
0030189c  movs       r3, #0x2e
0030189e  movs       r2, #0
003018a0  mov        r1, r2
003018a2  ldr        r0, [sp, #0x10]
003018a4  bl         #0x3021d8
003018a8  movs       r0, #0
003018aa  b          #0x30187e
003018ac  cmp.w      sb, #0
003018b0  bne        #0x3018f4
003018b2  ldrb.w     r0, [r8, #1]
003018b6  cmp        r0, #2
003018b8  bne        #0x3018d0
003018ba  ldrb       r0, [r7, #1]
003018bc  str        r0, [sp, #0xc]
003018be  movs       r1, #0
003018c0  mov        r0, r8
003018c2  ldr        r2, [sp, #0xc]
003018c4  bl         #0x301cc0
003018c8  mov        sl, r0
003018ca  str.w      sl, [r4]
003018ce  b          #0x3018dc
003018d0  ldrb       r0, [r7, #8]
003018d2  strb       r0, [r4]
003018d4  ldrb       r0, [r7, #9]
003018d6  strb       r0, [r4, #1]
003018d8  ldrb       r0, [r7, #0xa]
003018da  strb       r0, [r4, #2]
003018dc  ldr        r0, [r4]
003018de  bic        r0, r0, #0xff000000
003018e2  str        r0, [r4]
003018e4  movs       r3, #0x2e
003018e6  movs       r2, #0
003018e8  mov        r1, r2
003018ea  ldr        r0, [sp, #0x10]
003018ec  bl         #0x3021d8
003018f0  movs       r0, #3
003018f2  b          #0x30187e
003018f4  ldr        r0, [r5, #0x7c]
003018f6  str        r0, [sp, #0x18]
003018f8  ldr.w      fp, [r5, #0x80]
003018fc  ldrb.w     r1, [r5, #0x78]
00301900  add.w      r0, r5, #0x30
00301904  add.w      r0, r0, r1, lsl #3
00301908  ldr        r0, [r0, #4]
0030190a  str        r0, [sp, #0x14]
0030190c  ldrb.w     r0, [r8, #1]
00301910  cmp        r0, #2
00301912  beq        #0x301920
00301914  movs       r3, #0
00301916  movs       r2, #0xb
00301918  mov        r1, r7
0030191a  mov        r0, sp
0030191c  bl         #0x3021ee
00301920  sub.w      r0, sb, #2
00301924  uxth       r2, r0
00301926  adds       r1, r4, #2
00301928  mov        r0, r8
0030192a  bl         #0x302f88
0030192e  mov        r6, r0
00301930  ldr        r0, [sp, #0x18]
00301932  str        r0, [r5, #0x7c]
00301934  str.w      fp, [r5, #0x80]
00301938  ldrb.w     r2, [r5, #0x78]
0030193c  add.w      r1, r5, #0x30
00301940  add.w      r1, r1, r2, lsl #3
00301944  ldr        r0, [sp, #0x14]
00301946  str        r0, [r1, #4]
00301948  cbnz       r6, #0x301978
0030194a  ldrb.w     r0, [r8, #1]
0030194e  cmp        r0, #2
00301950  beq        #0x301966
00301952  movs       r3, #0
00301954  movs       r2, #0xb
00301956  mov        r1, sp
00301958  mov        r0, r4
0030195a  bl         #0x3021ee
0030195e  movs       r0, #0
00301960  strb       r0, [r4, #0xb]
00301962  movs       r6, #0xb
00301964  b          #0x301968
00301966  movs       r6, #0
00301968  movs       r3, #0x2e
0030196a  movs       r2, #0
0030196c  mov        r1, r2
0030196e  ldr        r0, [sp, #0x10]
00301970  bl         #0x3021d8
00301974  mov        r0, r6
00301976  b          #0x30187e
00301978  movs       r0, #0
0030197a  movs       r1, #2
0030197c  add.w      r1, r1, r6, lsl #1
00301980  strb       r0, [r4, r1]
00301982  movs       r1, #3
00301984  add.w      r1, r1, r6, lsl #1
00301988  strb       r0, [r4, r1]
0030198a  movs       r0, #0xff
0030198c  strb       r0, [r4]
0030198e  movs       r0, #0xfe
00301990  strb       r0, [r4, #1]
00301992  movs       r3, #0x2e
00301994  movs       r2, #0
00301996  mov        r1, r2
00301998  ldr        r0, [sp, #0x10]
0030199a  bl         #0x3021d8
0030199e  adds       r0, r6, #2
003019a0  uxth       r0, r0
003019a2  b          #0x30187e
003019a4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
003019a8  sub        sp, #0xc
003019aa  mov        r7, r1
003019ac  mov        r4, r3
003019ae  movs       r0, #0
003019b0  str        r0, [sp, #4]
003019b2  ldr        r0, [sp, #0xc]
003019b4  ldr        r6, [r0, #8]
003019b6  movs       r0, #0
003019b8  strb       r0, [r6, #1]
003019ba  ldr        r0, [sp, #0x14]
003019bc  cbz        r0, #0x3019c8
003019be  cmp        r0, #1
003019c0  beq        #0x3019dc
003019c2  cmp        r0, #2
003019c4  bne        #0x301a30
003019c6  b          #0x301a12
003019c8  cmp        r7, #0
003019ca  bge        #0x3019d8
003019cc  movs       r0, #0x19
003019ce  strb       r0, [r6, #1]
003019d0  movs       r0, #0
003019d2  add        sp, #0x1c
003019d4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003019d8  mov        r8, r7
003019da  b          #0x301a38
003019dc  cmp        r7, #0
003019de  ble        #0x3019f8
003019e0  ldr        r0, [r4, #0x1c]
003019e2  add        r0, r7
003019e4  adds       r0, r0, #1
003019e6  cbnz       r0, #0x3019f0
003019e8  movs       r0, #0x19
003019ea  strb       r0, [r6, #1]
003019ec  movs       r0, #0
003019ee  b          #0x3019d2
003019f0  ldr        r0, [r4, #0x1c]
003019f2  add.w      r8, r0, r7
003019f6  b          #0x301a10
003019f8  rsbs       r1, r7, #0
003019fa  ldr        r0, [r4, #0x1c]
003019fc  cmp        r0, r1
003019fe  bhs        #0x301a08
00301a00  movs       r0, #0x19
00301a02  strb       r0, [r6, #1]
00301a04  movs       r0, #0
00301a06  b          #0x3019d2
00301a08  rsbs       r1, r7, #0
00301a0a  ldr        r0, [r4, #0x1c]
00301a0c  sub.w      r8, r0, r1
00301a10  b          #0x301a38
00301a12  cmp        r7, #0
00301a14  bgt        #0x301a1e
00301a16  rsbs       r1, r7, #0
00301a18  ldr        r0, [r4, #8]
00301a1a  cmp        r0, r1
00301a1c  bhs        #0x301a26
00301a1e  movs       r0, #0x19
00301a20  strb       r0, [r6, #1]
00301a22  movs       r0, #0
00301a24  b          #0x3019d2
00301a26  rsbs       r1, r7, #0
00301a28  ldr        r0, [r4, #8]
00301a2a  sub.w      r8, r0, r1
00301a2e  b          #0x301a38
00301a30  movs       r0, #0x19
00301a32  strb       r0, [r6, #1]
00301a34  movs       r0, #0
00301a36  b          #0x3019d2
00301a38  nop        
00301a3a  ldr        r0, [r4, #8]
00301a3c  cmp        r0, r8
00301a3e  bhs        #0x301a48
00301a40  movs       r0, #6
00301a42  strb       r0, [r6, #1]
00301a44  movs       r0, #0
00301a46  b          #0x3019d2
00301a48  ldrh       r0, [r6, #0x10]
00301a4a  lsls       r0, r0, #9
00301a4c  udiv       sb, r8, r0
00301a50  ldr        r0, [r4, #4]
00301a52  str        r0, [r4, #0x14]
00301a54  ldr        r0, [r4, #0x24]
00301a56  cmp        r0, #0
00301a58  beq        #0x301b1e
00301a5a  ldrb       r0, [r4]
00301a5c  cmp        r0, #1
00301a5e  bne        #0x301aea
00301a60  cmp.w      sb, #0
00301a64  beq        #0x301aea
00301a66  ldr        r5, [r4, #0x24]
00301a68  strb       r0, [r5, #0xd]
00301a6a  b          #0x301ad8
00301a6c  ldrb       r1, [r5, #0xd]
00301a6e  ldr        r0, [r5]
00301a70  ldr.w      r0, [r0, r1, lsl #2]
00301a74  and        r0, r0, #0x80000000
00301a78  cbz        r0, #0x301ab8
00301a7a  ldrb       r1, [r5, #0xd]
00301a7c  ldr        r0, [r5]
00301a7e  ldr.w      r0, [r0, r1, lsl #2]
00301a82  bic        sl, r0, #0x80000000
00301a86  cmp        sb, sl
00301a88  bls        #0x301aa4
00301a8a  sub.w      sb, sb, sl
00301a8e  ldrb       r0, [r5, #0xd]
00301a90  subs       r0, r0, #1
00301a92  ldr        r1, [r5]
00301a94  ldr.w      r0, [r1, r0, lsl #2]
00301a98  add        r0, sl
00301a9a  str        r0, [r4, #0x14]
00301a9c  ldrb       r0, [r5, #0xd]
00301a9e  adds       r0, r0, #1
00301aa0  strb       r0, [r5, #0xd]
00301aa2  b          #0x301ad8
00301aa4  ldrb       r0, [r5, #0xd]
00301aa6  subs       r0, r0, #1
00301aa8  ldr        r1, [r5]
00301aaa  ldr.w      r0, [r1, r0, lsl #2]
00301aae  add        r0, sb
00301ab0  str        r0, [r4, #0x14]
00301ab2  movs       r0, #1
00301ab4  str        r0, [sp, #4]
00301ab6  b          #0x301ae8
00301ab8  sub.w      sb, sb, #1
00301abc  ldrb       r1, [r5, #0xd]
00301abe  ldr        r0, [r5]
00301ac0  ldr.w      r0, [r0, r1, lsl #2]
00301ac4  str        r0, [r4, #0x14]
00301ac6  cmp.w      sb, #0
00301aca  bne        #0x301ad2
00301acc  movs       r0, #1
00301ace  str        r0, [sp, #4]
00301ad0  b          #0x301ae8
00301ad2  ldrb       r0, [r5, #0xd]
00301ad4  adds       r0, r0, #1
00301ad6  strb       r0, [r5, #0xd]
00301ad8  ldrb       r1, [r5, #0xd]
00301ada  ldr        r0, [r5]
00301adc  ldr.w      r0, [r0, r1, lsl #2]
00301ae0  cbz        r0, #0x301ae8
00301ae2  ldrb       r0, [r5, #0xd]
00301ae4  cmp        r0, #0x80
00301ae6  blt        #0x301a6c
00301ae8  nop        
00301aea  ldrb       r0, [r4]
00301aec  and        r0, r0, #0x7f
00301af0  cmp        r0, #2
00301af2  bne        #0x301b1e
00301af4  ldr.w      fp, [r4, #0x24]
00301af8  mov        r1, r4
00301afa  ldr        r0, [sp, #0xc]
00301afc  bl         #0x3030b8
00301b00  ldr.w      r0, [fp]
00301b04  cbnz       r0, #0x301b18
00301b06  ldrh       r0, [r6, #0x10]
00301b08  add.w      r0, r8, r0, lsl #9
00301b0c  subs       r0, r0, #1
00301b0e  ldrh       r1, [r6, #0x10]
00301b10  lsls       r1, r1, #9
00301b12  udiv       sb, r0, r1
00301b16  b          #0x301b1e
00301b18  movs       r0, #1
00301b1a  str.w      r0, [fp, #4]
00301b1e  ldr        r0, [sp, #4]
00301b20  cmp        r0, #0
00301b22  ble        #0x301b3e
00301b24  movs       r0, #0xff
00301b26  strb       r0, [r5, #0xd]
00301b28  ldrh       r0, [r6, #0x10]
00301b2a  lsls       r0, r0, #9
00301b2c  udiv       r1, r8, r0
00301b30  mls        r0, r0, r1, r8
00301b34  str        r0, [r4, #0x18]
00301b36  str.w      r8, [r4, #0x1c]
00301b3a  movs       r0, #1
00301b3c  b          #0x3019d2
00301b3e  ldr        r0, [r4, #0x14]
00301b40  str        r0, [sp, #8]
00301b42  b          #0x301b66
00301b44  mov        r1, r4
00301b46  ldr        r0, [sp, #0xc]
00301b48  bl         #0x302408
00301b4c  str        r0, [sp, #8]
00301b4e  ldr        r0, [sp, #8]
00301b50  cbz        r0, #0x301b5c
00301b52  ldr        r0, [sp, #8]
00301b54  str        r0, [r4, #0x14]
00301b56  sub.w      sb, sb, #1
00301b5a  b          #0x301b66
00301b5c  ldrb       r0, [r6, #1]
00301b5e  cbnz       r0, #0x301b62
00301b60  b          #0x301b6c
00301b62  movs       r0, #0
00301b64  b          #0x3019d2
00301b66  cmp.w      sb, #0
00301b6a  bne        #0x301b44
00301b6c  nop        
00301b6e  ldrb       r0, [r4]
00301b70  cmp        r0, #1
00301b72  bne        #0x301b7e
00301b74  ldr        r0, [r4, #0x24]
00301b76  cbz        r0, #0x301b7e
00301b78  ldr        r5, [r4, #0x24]
00301b7a  movs       r0, #0xff
00301b7c  strb       r0, [r5, #0xd]
00301b7e  ldrh       r0, [r6, #0x10]
00301b80  lsls       r0, r0, #9
00301b82  udiv       r1, r8, r0
00301b86  mls        r0, r0, r1, r8
00301b8a  str        r0, [r4, #0x18]
00301b8c  str.w      r8, [r4, #0x1c]
00301b90  movs       r0, #1
00301b92  b          #0x3019d2
00301b94  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00301b98  mov        sl, r0
00301b9a  mov        r8, r1
00301b9c  ldrb.w     r0, [r8]
00301ba0  and        r0, r0, #0x7f
00301ba4  cmp        r0, #2
00301ba6  bne        #0x301bdc
00301ba8  ldr.w      r7, [r8, #0x24]
00301bac  ldrd       r1, r0, [r7]
00301bb0  cmp        r0, r1
00301bb2  bhs        #0x301bc8
00301bb4  mov        r0, sl
00301bb6  ldr.w      r1, [r8, #0x14]
00301bba  bl         #0x302464
00301bbe  mov        r5, r0
00301bc0  ldr        r0, [r7, #4]
00301bc2  adds       r0, r0, #1
00301bc4  str        r0, [r7, #4]
00301bc6  b          #0x301bd6
00301bc8  mov        r0, sl
00301bca  bl         #0x3030c2
00301bce  mov        r5, r0
00301bd0  ldr        r0, [r7, #4]
00301bd2  adds       r0, r0, #1
00301bd4  str        r0, [r7, #4]
00301bd6  mov        r0, r5
00301bd8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00301bdc  ldr.w      r4, [r8, #0x24]
00301be0  mov.w      sb, #0
00301be4  cbz        r4, #0x301c0c
00301be6  ldrb       r0, [r4, #0xd]
00301be8  cmp        r0, #0xff
00301bea  beq        #0x301c0c
00301bec  ldrb       r1, [r4, #0xd]
00301bee  ldr        r0, [r4]
00301bf0  ldr.w      r5, [r0, r1, lsl #2]
00301bf4  cbnz       r5, #0x301bfc
00301bf6  mov.w      sb, #1
00301bfa  b          #0x301c10
00301bfc  and        r0, r5, #0x80000000
00301c00  cbz        r0, #0x301c08
00301c02  mov.w      sb, #2
00301c06  b          #0x301c10
00301c08  mov        r0, r5
00301c0a  b          #0x301bd8
00301c0c  mov.w      sb, #0
00301c10  mov        r0, sl
00301c12  ldr.w      r1, [r8, #0x14]
00301c16  bl         #0x302464
00301c1a  mov        r6, r0
00301c1c  cbnz       r6, #0x301c22
00301c1e  movs       r0, #0
00301c20  b          #0x301bd8
00301c22  cbz        r4, #0x301c2a
00301c24  ldr        r0, [r4, #8]
00301c26  adds       r0, r0, #1
00301c28  str        r0, [r4, #8]
00301c2a  cmp.w      sb, #0
00301c2e  bne        #0x301c34
00301c30  mov        r0, r6
00301c32  b          #0x301bd8
00301c34  cmp.w      sb, #1
00301c38  bne        #0x301c64
00301c3a  ldrb       r0, [r4, #0xd]
00301c3c  subs       r0, r0, #1
00301c3e  ldr        r1, [r4]
00301c40  ldr.w      r0, [r1, r0, lsl #2]
00301c44  adds       r0, r0, #1
00301c46  cmp        r0, r6
00301c48  bne        #0x301c56
00301c4a  ldr        r0, [pc, #0x70]
00301c4c  ldrb       r2, [r4, #0xd]
00301c4e  ldr        r1, [r4]
00301c50  str.w      r0, [r1, r2, lsl #2]
00301c54  b          #0x301c64
00301c56  ldrb       r1, [r4, #0xd]
00301c58  ldr        r0, [r4]
00301c5a  str.w      r6, [r0, r1, lsl #2]
00301c5e  ldrb       r0, [r4, #0xd]
00301c60  adds       r0, r0, #1
00301c62  strb       r0, [r4, #0xd]
00301c64  cmp.w      sb, #2
00301c68  bne        #0x301c96
00301c6a  ldrb       r0, [r4, #0xd]
00301c6c  subs       r0, r0, #1
00301c6e  ldr        r1, [r4]
00301c70  ldr.w      r0, [r1, r0, lsl #2]
00301c74  adds       r0, r0, #1
00301c76  bic        r1, r5, #0x80000000
00301c7a  add        r0, r1
00301c7c  cmp        r0, r6
00301c7e  bne        #0x301c90
00301c80  adds       r0, r5, #1
00301c82  ldrb       r2, [r4, #0xd]
00301c84  ldr        r1, [r4]
00301c86  str.w      r0, [r1, r2, lsl #2]
00301c8a  mov.w      sb, #0
00301c8e  b          #0x301c96
00301c90  ldrb       r0, [r4, #0xd]
00301c92  adds       r0, r0, #1
00301c94  strb       r0, [r4, #0xd]
00301c96  ldrb       r0, [r4, #0xd]
00301c98  cmp        r0, #0x80
00301c9a  bne        #0x301ca2
00301c9c  movs       r0, #0xff
00301c9e  strb       r0, [r4, #0xd]
00301ca0  b          #0x301cb6
00301ca2  cmp.w      sb, #2
00301ca6  bne        #0x301cb6
00301ca8  ldrb       r1, [r4, #0xd]
00301caa  ldr        r0, [r4]
00301cac  str.w      r6, [r0, r1, lsl #2]
00301cb0  ldrb       r0, [r4, #0xd]
00301cb2  adds       r0, r0, #1
00301cb4  strb       r0, [r4, #0xd]
00301cb6  mov        r0, r6
00301cb8  b          #0x301bd8
00301cba  movs       r0, r0
00301cbc  movs       r1, r0
00301cbe  strh       r0, [r0]
00301cc0  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301cc4  sub        sp, #0x48
00301cc6  mov        sb, r1
00301cc8  mov        r7, r2
00301cca  movs       r3, #1
00301ccc  movs       r2, #0x24
00301cce  movs       r1, #0
00301cd0  add        r0, sp, #0xc
00301cd2  bl         #0x3021ee
00301cd6  movs       r0, #0
00301cd8  str        r0, [sp, #4]
00301cda  mov        fp, r0
00301cdc  movs       r3, #1
00301cde  movs       r2, #4
00301ce0  movs       r1, #0
00301ce2  add        r0, sp, #8
00301ce4  bl         #0x3021ee
00301ce8  ldr        r0, [sp, #0x48]
00301cea  ldr        r0, [r0, #8]
00301cec  str        r0, [sp, #0x44]
00301cee  add        r1, sp, #0x38
00301cf0  ldr        r0, [sp, #0x44]
00301cf2  bl         #0x3023c4
00301cf6  movs       r1, #0
00301cf8  ldr        r0, [sp, #0x44]
00301cfa  strb.w     r1, [r0, #0x84]
00301cfe  cbnz       r7, #0x301d08
00301d00  movs       r0, #0
00301d02  add        sp, #0x54
00301d04  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301d08  movs       r4, #0
00301d0a  b          #0x301dde
00301d0c  movs       r1, #0x6e
00301d0e  ldr        r0, [sp, #0x48]
00301d10  bl         #0x302220
00301d14  mov        r5, r0
00301d16  cbz        r5, #0x301d32
00301d18  ldrb       r0, [r5]
00301d1a  cmp        r0, #0xc0
00301d1c  blt        #0x301d32
00301d1e  cmp        r4, #1
00301d20  bne        #0x301d3e
00301d22  ldr        r0, [pc, #0x17c]
00301d24  ldrb       r0, [r0]
00301d26  and        r0, r0, #1
00301d2a  cbnz       r0, #0x301d3e
00301d2c  ldrh       r0, [r5, #2]
00301d2e  cmp        r0, #0x2e
00301d30  bne        #0x301d3e
00301d32  add        r1, sp, #0x38
00301d34  ldr        r0, [sp, #0x44]
00301d36  bl         #0x302202
00301d3a  movs       r0, #0
00301d3c  b          #0x301d02
00301d3e  cmp.w      sb, #0
00301d42  beq        #0x301dc2
00301d44  ldrb       r0, [r5]
00301d46  cmp        r0, #0xc1
00301d48  bne        #0x301dc2
00301d4a  ldr        r0, [sp, #4]
00301d4c  cbnz       r0, #0x301dae
00301d4e  movs       r6, #0
00301d50  b          #0x301dbc
00301d52  add.w      r0, fp, #1
00301d56  ldrh.w     sl, [sb, r0, lsl #1]
00301d5a  adds       r0, r6, #1
00301d5c  ldrh.w     r8, [r5, r0, lsl #1]
00301d60  cmp.w      sl, #0x61
00301d64  blt        #0x301d74
00301d66  cmp.w      sl, #0x7a
00301d6a  bgt        #0x301d74
00301d6c  sub.w      r0, sl, #0x20
00301d70  uxth.w     sl, r0
00301d74  cmp.w      r8, #0x61
00301d78  blt        #0x301d88
00301d7a  cmp.w      r8, #0x7a
00301d7e  bgt        #0x301d88
00301d80  sub.w      r0, r8, #0x20
00301d84  uxth.w     r8, r0
00301d88  cmp        sl, r8
00301d8a  beq        #0x301d9e
00301d8c  cmp.w      r8, #0x2e
00301d90  beq        #0x301d9e
00301d92  add        r1, sp, #0x38
00301d94  ldr        r0, [sp, #0x44]
00301d96  bl         #0x302202
00301d9a  movs       r0, #0
00301d9c  b          #0x301d02
00301d9e  add.w      r0, fp, #1
00301da2  ldrh.w     r0, [sb, r0, lsl #1]
00301da6  cbnz       r0, #0x301db0
00301da8  movs       r0, #1
00301daa  str        r0, [sp, #4]
00301dac  b          #0x301dc0
00301dae  b          #0x301dc2
00301db0  adds       r0, r6, #1
00301db2  uxtb       r6, r0
00301db4  add.w      r0, fp, #1
00301db8  uxth.w     fp, r0
00301dbc  cmp        r6, #0xf
00301dbe  blt        #0x301d52
00301dc0  nop        
00301dc2  subs       r0, r7, #2
00301dc4  cmp        r0, r4
00301dc6  bne        #0x301dda
00301dc8  cmp        r7, #2
00301dca  ble        #0x301dda
00301dcc  movs       r3, #0
00301dce  movs       r2, #8
00301dd0  add.w      r1, r5, #0x18
00301dd4  add        r0, sp, #0xc
00301dd6  bl         #0x3021ee
00301dda  adds       r0, r4, #1
00301ddc  sxth       r4, r0
00301dde  cmp        r4, r7
00301de0  blt        #0x301d0c
00301de2  ldrb       r0, [r5]
00301de4  cmp        r0, #0xc1
00301de6  beq        #0x301df4
00301de8  add        r1, sp, #0x38
00301dea  ldr        r0, [sp, #0x44]
00301dec  bl         #0x302202
00301df0  movs       r0, #0
00301df2  b          #0x301d02
00301df4  movs       r3, #0
00301df6  movs       r2, #0x1e
00301df8  adds       r1, r5, #2
00301dfa  add        r0, sp, #0x14
00301dfc  bl         #0x3021ee
00301e00  movs       r0, #0
00301e02  str        r0, [sp, #0x34]
00301e04  movs       r4, #0x12
00301e06  b          #0x301e28
00301e08  add        r0, sp, #0xc
00301e0a  ldrh.w     r0, [r0, r4, lsl #1]
00301e0e  cbz        r0, #0x301e18
00301e10  ldr        r0, [sp, #0x34]
00301e12  adds       r0, r0, #1
00301e14  uxtb       r0, r0
00301e16  str        r0, [sp, #0x34]
00301e18  add        r0, sp, #0xc
00301e1a  ldrh.w     r0, [r0, r4, lsl #1]
00301e1e  cmp        r0, #0x2e
00301e20  bne        #0x301e24
00301e22  b          #0x301e2c
00301e24  subs       r0, r4, #1
00301e26  sxth       r4, r0
00301e28  cmp        r4, #0
00301e2a  bge        #0x301e08
00301e2c  nop        
00301e2e  cmp        r4, #0
00301e30  blt        #0x301e72
00301e32  ldr        r0, [sp, #0x34]
00301e34  cmp        r0, #5
00301e36  bgt        #0x301e72
00301e38  movs       r6, #0
00301e3a  b          #0x301e68
00301e3c  adds       r0, r4, #1
00301e3e  add        r1, sp, #0xc
00301e40  ldrb.w     r0, [r1, r0, lsl #1]
00301e44  add        r1, sp, #8
00301e46  strb       r0, [r1, r6]
00301e48  add        r0, sp, #8
00301e4a  ldrb       r0, [r0, r6]
00301e4c  cmp        r0, #0x61
00301e4e  blt        #0x301e60
00301e50  add        r0, sp, #8
00301e52  ldrb       r0, [r0, r6]
00301e54  cmp        r0, #0x7a
00301e56  bgt        #0x301e60
00301e58  add        r0, sp, #8
00301e5a  ldrb       r0, [r0, r6]
00301e5c  subs       r0, #0x20
00301e5e  strb       r0, [r1, r6]
00301e60  adds       r0, r6, #1
00301e62  uxtb       r6, r0
00301e64  adds       r0, r4, #1
00301e66  sxth       r4, r0
00301e68  cmp        r6, #3
00301e6a  bge        #0x301e80
00301e6c  cmp        r4, #0x12
00301e6e  blt        #0x301e3c
00301e70  b          #0x301e80
00301e72  movs       r0, #0x20
00301e74  strb.w     r0, [sp, #8]
00301e78  strb.w     r0, [sp, #9]
00301e7c  strb.w     r0, [sp, #0xa]
00301e80  ldrb.w     r0, [sp, #0xa]
00301e84  cbnz       r0, #0x301e92
00301e86  movs       r0, #0x20
00301e88  strb.w     r0, [sp, #0xa]
00301e8c  movs       r0, #0
00301e8e  strb.w     r0, [sp, #0xb]
00301e92  add        r1, sp, #0x38
00301e94  ldr        r0, [sp, #0x44]
00301e96  bl         #0x302202
00301e9a  ldr        r0, [sp, #8]
00301e9c  b          #0x301d02
00301e9e  movs       r0, r0
00301ea0  cmp        r7, #0xb
00301ea2  movs       r0, r4
00301ea4  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301ea8  sub        sp, #0x14
00301eaa  mov        r5, r2
00301eac  mov        r8, r3
00301eae  ldr        r0, [sp, #0x14]
00301eb0  ldr        r4, [r0, #8]
00301eb2  ldr        r1, [pc, #0x1c8]
00301eb4  ldr        r0, [sp, #0x18]
00301eb6  cmp        r0, r1
00301eb8  bne        #0x301ec0
00301eba  movs       r0, #0
00301ebc  ldr        r1, [pc, #0x1c0]
00301ebe  str        r0, [r1]
00301ec0  ldr        r0, [r5, #0x1c]
00301ec2  lsrs       r0, r0, #9
00301ec4  ldrh       r1, [r4, #0x10]
00301ec6  udiv       r2, r0, r1
00301eca  mls        r1, r1, r2, r0
00301ece  ldr        r0, [r5, #0x14]
00301ed0  subs       r0, r0, #2
00301ed2  ldrh       r2, [r4, #0x10]
00301ed4  mla        r0, r0, r2, r1
00301ed8  str        r0, [sp, #0x10]
00301eda  ldr        r0, [sp, #0x10]
00301edc  add        r0, r8
00301ede  ldr        r1, [r4, #0x24]
00301ee0  cmp        r0, r1
00301ee2  bls        #0x301eec
00301ee4  movs       r0, #0
00301ee6  add        sp, #0x24
00301ee8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301eec  ldr        r1, [r4, #0x1c]
00301eee  ldr        r0, [sp, #0x10]
00301ef0  add        r0, r1
00301ef2  ldr        r1, [r4, #4]
00301ef4  adds       r6, r0, r1
00301ef6  ldr        r0, [pc, #0x18c]
00301ef8  ldr        r0, [r0]
00301efa  cmp        r6, r0
00301efc  blo        #0x301f04
00301efe  ldr        r0, [pc, #0x188]
00301f00  ldr        r0, [r0]
00301f02  add        r6, r0
00301f04  movs       r7, #0
00301f06  str.w      r8, [sp, #0xc]
00301f0a  ldr        r0, [r5, #0x1c]
00301f0c  lsrs       r0, r0, #9
00301f0e  ldrh       r1, [r4, #0x10]
00301f10  udiv       r2, r0, r1
00301f14  mls        fp, r1, r2, r0
00301f18  cmp.w      fp, #0
00301f1c  beq        #0x301f5c
00301f1e  add.w      r0, fp, r8
00301f22  ldrh       r1, [r4, #0x10]
00301f24  cmp        r0, r1
00301f26  bls        #0x301f36
00301f28  ldrh       r0, [r4, #0x10]
00301f2a  sub.w      r7, r0, fp
00301f2e  sub.w      r0, r8, r7
00301f32  str        r0, [sp, #0xc]
00301f34  b          #0x301f3c
00301f36  mov        r7, r8
00301f38  movs       r0, #0
00301f3a  str        r0, [sp, #0xc]
00301f3c  ldr        r0, [sp, #0x14]
00301f3e  movs       r3, #0
00301f40  mov        r2, r7
00301f42  str        r0, [sp]
00301f44  mov        r0, r6
00301f46  ldr.w      ip, [pc, #0x144]
00301f4a  ldr        r1, [sp, #0x18]
00301f4c  ldr.w      ip, [ip]
00301f50  blx        ip
00301f52  cbz        r0, #0x301f5c
00301f54  movs       r0, #2
00301f56  strb       r0, [r4, #1]
00301f58  movs       r0, #0
00301f5a  b          #0x301ee6
00301f5c  ldrh       r1, [r4, #0x10]
00301f5e  ldr        r0, [sp, #0xc]
00301f60  udiv       sb, r0, r1
00301f64  cmp.w      sb, #0
00301f68  beq        #0x301ff0
00301f6a  cbz        r7, #0x301f7e
00301f6c  mov        r1, r5
00301f6e  ldr        r0, [sp, #0x14]
00301f70  bl         #0x302408
00301f74  str        r0, [r5, #0x14]
00301f76  ldr        r0, [r5, #0x14]
00301f78  cbnz       r0, #0x301f7e
00301f7a  movs       r0, #0
00301f7c  b          #0x301ee6
00301f7e  mov.w      sl, #0
00301f82  b          #0x301fec
00301f84  ldr        r1, [r4, #0x1c]
00301f86  ldr        r0, [r5, #0x14]
00301f88  subs       r0, r0, #2
00301f8a  ldrh       r2, [r4, #0x10]
00301f8c  mla        r0, r0, r2, r1
00301f90  ldr        r1, [r4, #4]
00301f92  adds       r6, r0, r1
00301f94  ldr        r0, [pc, #0xec]
00301f96  ldr        r0, [r0]
00301f98  cmp        r6, r0
00301f9a  blo        #0x301fa2
00301f9c  ldr        r0, [pc, #0xe8]
00301f9e  ldr        r0, [r0]
00301fa0  add        r6, r0
00301fa2  ldr        r0, [sp, #0x14]
00301fa4  str        r0, [sp]
00301fa6  ldrh       r2, [r4, #0x10]
00301fa8  mla        r0, sl, r2, r7
00301fac  ldr        r3, [sp, #0x18]
00301fae  add.w      r1, r3, r0, lsl #9
00301fb2  movs       r3, #0
00301fb4  mov        r0, r6
00301fb6  ldr.w      ip, [pc, #0xd4]
00301fba  ldr.w      ip, [ip]
00301fbe  blx        ip
00301fc0  str        r0, [sp, #8]
00301fc2  ldr        r0, [sp, #8]
00301fc4  cbz        r0, #0x301fce
00301fc6  movs       r0, #2
00301fc8  strb       r0, [r4, #1]
00301fca  movs       r0, #0
00301fcc  b          #0x301ee6
00301fce  sub.w      r0, sb, #1
00301fd2  cmp        r0, sl
00301fd4  beq        #0x301fe8
00301fd6  mov        r1, r5
00301fd8  ldr        r0, [sp, #0x14]
00301fda  bl         #0x302408
00301fde  str        r0, [r5, #0x14]
00301fe0  ldr        r0, [r5, #0x14]
00301fe2  cbnz       r0, #0x301fe8
00301fe4  movs       r0, #0
00301fe6  b          #0x301ee6
00301fe8  add.w      sl, sl, #1
00301fec  cmp        sl, sb
00301fee  blo        #0x301f84
00301ff0  ldrh       r1, [r4, #0x10]
00301ff2  ldr        r0, [sp, #0xc]
00301ff4  udiv       r2, r0, r1
00301ff8  mls        r0, r1, r2, r0
00301ffc  str        r0, [sp, #0xc]
00301ffe  ldr        r0, [sp, #0xc]
00302000  cbnz       r0, #0x302006
00302002  movs       r0, #1
00302004  b          #0x301ee6
00302006  cmp.w      sb, #0
0030200a  beq        #0x30200e
0030200c  cbz        r7, #0x302018
0030200e  add.w      r0, fp, r7
00302012  ldrh       r1, [r4, #0x10]
00302014  cmp        r0, r1
00302016  blo        #0x30202a
00302018  mov        r1, r5
0030201a  ldr        r0, [sp, #0x14]
0030201c  bl         #0x302408
00302020  str        r0, [r5, #0x14]
00302022  ldr        r0, [r5, #0x14]
00302024  cbnz       r0, #0x30202a
00302026  movs       r0, #0
00302028  b          #0x301ee6
0030202a  ldr        r1, [r4, #0x1c]
0030202c  ldr        r0, [r5, #0x14]
0030202e  subs       r0, r0, #2
00302030  ldrh       r2, [r4, #0x10]
00302032  mla        r0, r0, r2, r1
00302036  ldr        r1, [r4, #4]
00302038  adds       r6, r0, r1
0030203a  ldr        r0, [pc, #0x48]
0030203c  ldr        r0, [r0]
0030203e  cmp        r6, r0
00302040  blo        #0x302048
00302042  ldr        r0, [pc, #0x44]
00302044  ldr        r0, [r0]
00302046  add        r6, r0
00302048  ldr        r0, [sp, #0x14]
0030204a  str        r0, [sp]
0030204c  ldrh       r0, [r4, #0x10]
0030204e  mla        r0, sb, r0, r7
00302052  ldr        r2, [sp, #0x18]
00302054  add.w      r1, r2, r0, lsl #9
00302058  movs       r3, #0
0030205a  mov        r0, r6
0030205c  ldr.w      ip, [pc, #0x2c]
00302060  ldr        r2, [sp, #0xc]
00302062  ldr.w      ip, [ip]
00302066  blx        ip
00302068  str        r0, [sp, #8]
0030206a  ldr        r0, [sp, #8]
0030206c  cbz        r0, #0x302076
0030206e  movs       r0, #2
00302070  strb       r0, [r4, #1]
00302072  movs       r0, #0
00302074  b          #0x301ee6
00302076  movs       r0, #1
00302078  b          #0x301ee6
0030207a  movs       r0, r0
0030207c  asrs       r0, r0, #0x10
0030207e  movs       r0, r4
00302080  cmp        r7, #0
00302082  movs       r0, r4
00302084  asrs       r0, r2, #8
00302086  movs       r0, r4
00302088  asrs       r4, r2, #8
0030208a  movs       r0, r4
0030208c  cmp        r7, #0x14
0030208e  movs       r0, r4
00302090  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302094  sub        sp, #0x10
00302096  mov        sb, r0
00302098  mov        r8, r2
0030209a  ldr.w      r0, [sb, #8]
0030209e  str        r0, [sp]
003020a0  cmp.w      r8, #0
003020a4  bne        #0x3020ae
003020a6  movs       r0, #0
003020a8  add        sp, #0x1c
003020aa  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003020ae  ldr.w      fp, [pc, #0x11c]
003020b2  and        r0, r8, #0x80000000
003020b6  cbz        r0, #0x3020ba
003020b8  mov        fp, r8
003020ba  add        r1, sp, #4
003020bc  ldr        r0, [sp]
003020be  bl         #0x3023c4
003020c2  mov        r0, sb
003020c4  bl         #0x3023e0
003020c8  mov        r4, r0
003020ca  cbnz       r4, #0x3020d0
003020cc  movs       r0, #0
003020ce  b          #0x3020a8
003020d0  ldrb.w     r1, [sb, #1]
003020d4  mov        r0, r4
003020d6  bl         #0x302aba
003020da  mov        sl, r0
003020dc  ldrb.w     r0, [sb, #1]
003020e0  cmp        r0, #2
003020e2  bne        #0x3020f4
003020e4  ldrb       r7, [r4, #1]
003020e6  mov        r2, r7
003020e8  mov        r0, sb
003020ea  ldr        r1, [sp, #0x14]
003020ec  bl         #0x301cc0
003020f0  mov        r5, r0
003020f2  b          #0x302138
003020f4  ldr        r5, [r4, #8]
003020f6  ldr        r0, [pc, #0xd8]
003020f8  ldrb       r0, [r0]
003020fa  and        r0, r0, #1
003020fe  cbnz       r0, #0x302138
00302100  ldrb       r0, [r4]
00302102  cmp        r0, #0x2e
00302104  bne        #0x302112
00302106  add        r1, sp, #4
00302108  ldr        r0, [sp]
0030210a  bl         #0x302202
0030210e  movs       r0, #0
00302110  b          #0x3020a8
00302112  ldr        r0, [sp, #0xc]
00302114  cbz        r0, #0x302138
00302116  movs       r1, #0x70
00302118  mov        r0, sb
0030211a  bl         #0x302220
0030211e  mov        r4, r0
00302120  cbz        r4, #0x30212c
00302122  ldrb       r0, [r4, #1]
00302124  cmp        r0, #0x2e
00302126  bne        #0x302138
00302128  ldrb       r0, [r4, #2]
0030212a  cbnz       r0, #0x302138
0030212c  add        r1, sp, #4
0030212e  ldr        r0, [sp]
00302130  bl         #0x302202
00302134  movs       r0, #0
00302136  b          #0x3020a8
00302138  add        r1, sp, #4
0030213a  ldr        r0, [sp]
0030213c  bl         #0x302202
00302140  cbnz       r5, #0x302146
00302142  movs       r0, #0
00302144  b          #0x3020a8
00302146  bic        r5, r5, #0xff000000
0030214a  movs       r7, #0
0030214c  b          #0x3021c4
0030214e  lsl.w      r0, r8, r7
00302152  and        r0, r0, #0x80000000
00302156  cbz        r0, #0x3021b6
00302158  subs       r0, r7, #1
0030215a  ldr.w      r0, [fp, r0, lsl #2]
0030215e  bic        r6, r0, #0xff000000
00302162  cbnz       r6, #0x302168
00302164  movs       r0, #0
00302166  b          #0x3020a8
00302168  movw       r0, #0x2a2a
0030216c  cmp        r6, r0
0030216e  bne        #0x302174
00302170  mov        r0, r5
00302172  b          #0x3020a8
00302174  movw       r0, #0x642a
00302178  cmp        r6, r0
0030217a  bne        #0x302188
0030217c  and        r0, sl, #0x10
00302180  cmp        r0, #0x10
00302182  bne        #0x302188
00302184  mov        r0, r6
00302186  b          #0x3020a8
00302188  movw       r0, #0x662a
0030218c  cmp        r6, r0
0030218e  bne        #0x30219c
00302190  and        r0, sl, #0x20
00302194  cmp        r0, #0x20
00302196  bne        #0x30219c
00302198  mov        r0, r5
0030219a  b          #0x3020a8
0030219c  movw       r0, #0x4141
003021a0  cmp        r6, r0
003021a2  bne        #0x3021b8
003021a4  ldr        r0, [pc, #0x2c]
003021a6  cmp        r5, r0
003021a8  beq        #0x3021b0
003021aa  mov        r0, r6
003021ac  cmp        r5, r0
003021ae  bne        #0x3021b8
003021b0  orr        r0, r5, #0x200000
003021b4  b          #0x3020a8
003021b6  b          #0x3021c0
003021b8  cmp        r6, r5
003021ba  bne        #0x3021c0
003021bc  mov        r0, r5
003021be  b          #0x3020a8
003021c0  adds       r0, r7, #1
003021c2  uxtb       r7, r0
003021c4  cmp        r7, #0x20
003021c6  blt        #0x30214e
003021c8  movs       r0, #0
003021ca  b          #0x3020a8
003021cc  adds       r1, #0x68
003021ce  movs       r0, r6
003021d0  cmp        r7, #0xb
003021d2  movs       r0, r4
003021d4  adcs       r1, r0
003021d6  movs       r0, r4
003021d8  svc        #0xf
003021da  svc        #0xb
003021dc  svc        #0x41
003021de  svc        #0x11
003021e0  svc        #6
003021e2  svc        #2
003021e4  svc        #0x41
003021e6  svc        #0x40
003021e8  svc        #0x40
003021ea  svc        #0x42
003021ec  svc        #0x40
003021ee  svc        #0x10
003021f0  svc        #7
003021f2  svc        #9
003021f4  svc        #0xa
003021f6  svc        #8
003021f8  svc        #1
003021fa  svc        #0x41
003021fc  svc        #0x43
003021fe  svc        #0x45
00302200  svc        #0
00302202  push       {r4, lr}
00302204  ldr        r2, [r1]
00302206  str        r2, [r0, #0x7c]
00302208  ldr        r2, [r1, #4]
0030220a  str.w      r2, [r0, #0x80]
0030220e  ldrb.w     r4, [r0, #0x78]
00302212  add.w      r2, r0, #0x30
00302216  add.w      r2, r2, r4, lsl #3
0030221a  ldr        r3, [r1, #8]
0030221c  str        r3, [r2, #4]
0030221e  pop        {r4, pc}
00302220  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302224  mov        sl, r0
00302226  mov        sb, r1
00302228  ldr.w      r4, [sl, #8]
0030222c  ldrb.w     r1, [r4, #0x78]
00302230  add.w      r0, r4, #0x30
00302234  ldr.w      r0, [r0, r1, lsl #3]
00302238  cmp        r0, #1
0030223a  bne        #0x302242
0030223c  ldrh.w     r8, [r4, #0x20]
00302240  b          #0x302246
00302242  ldrh.w     r8, [r4, #0x10]
00302246  cmp.w      sb, #0x6e
0030224a  bne        #0x302252
0030224c  movs       r5, #0x20
0030224e  movs       r7, #1
00302250  b          #0x302258
00302252  mvn        r5, #0x1f
00302256  movs       r7, #0
00302258  mul        r1, r5, r7
0030225c  mul        r0, r7, r8
00302260  rsb        r0, r1, r0, lsl #9
00302264  ldr.w      r1, [r4, #0x80]
00302268  cmp        r0, r1
0030226a  bne        #0x3022c8
0030226c  cmp.w      sb, #0x6e
00302270  bne        #0x3022a0
00302272  mov        r0, sl
00302274  ldr        r1, [r4, #0x7c]
00302276  bl         #0x302464
0030227a  mov        r6, r0
0030227c  ldrb.w     r1, [r4, #0x78]
00302280  add.w      r0, r4, #0x30
00302284  add.w      r0, r0, r1, lsl #3
00302288  ldr        r0, [r0, #4]
0030228a  adds       r1, r0, r5
0030228c  ldrb.w     r2, [r4, #0x78]
00302290  add.w      r0, r4, #0x30
00302294  add.w      r0, r0, r2, lsl #3
00302298  str        r1, [r0, #4]
0030229a  movs       r5, #0
0030229c  movs       r7, #0
0030229e  b          #0x3022b0
003022a0  mov        r0, sl
003022a2  ldr        r1, [r4, #0x7c]
003022a4  bl         #0x303078
003022a8  mov        r6, r0
003022aa  mvn        r5, #0x1f
003022ae  movs       r7, #1
003022b0  cbnz       r6, #0x3022b8
003022b2  movs       r0, #0
003022b4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003022b8  str        r6, [r4, #0x7c]
003022ba  mul        r0, r7, r8
003022be  add.w      r0, r5, r0, lsl #9
003022c2  str.w      r0, [r4, #0x80]
003022c6  b          #0x3022d8
003022c8  adds       r4, #0x80
003022ca  ldrb       r0, [r4, #4]
003022cc  add        r0, r5
003022ce  sxtb       r5, r0
003022d0  ldr        r0, [r4]
003022d2  add        r0, r5
003022d4  str        r0, [r4], #-0x80
003022d8  ldrb.w     r1, [r4, #0x78]
003022dc  add.w      r0, r4, #0x30
003022e0  add.w      r0, r0, r1, lsl #3
003022e4  ldr        r0, [r0, #4]
003022e6  adds       r1, r0, r5
003022e8  ldrb.w     r2, [r4, #0x78]
003022ec  add.w      r0, r4, #0x30
003022f0  add.w      r0, r0, r2, lsl #3
003022f4  str        r1, [r0, #4]
003022f6  movs       r0, #0
003022f8  strb.w     r0, [r4, #0x84]
003022fc  mov        r0, sl
003022fe  bl         #0x3023e0
00302302  b          #0x3022b4
00302304  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302308  mov        r7, r0
0030230a  mov        r8, r1
0030230c  ldr        r4, [r7, #8]
0030230e  ldr        r0, [r4, #0x7c]
00302310  cmp        r0, #1
00302312  bne        #0x30231c
00302314  ldrh       r1, [r4, #0x20]
00302316  ldr        r0, [r4, #0x1c]
00302318  subs       r6, r0, r1
0030231a  b          #0x302328
0030231c  ldr        r0, [r4, #0x7c]
0030231e  subs       r0, r0, #2
00302320  ldrh       r2, [r4, #0x10]
00302322  ldr        r1, [r4, #0x1c]
00302324  mla        r6, r0, r2, r1
00302328  ldr.w      r0, [r4, #0x80]
0030232c  add.w      r6, r6, r0, lsr #9
00302330  ldr        r0, [r4, #4]
00302332  adds       r5, r0, r6
00302334  ldr        r0, [pc, #0x78]
00302336  ldr        r0, [r0]
00302338  cmp        r5, r0
0030233a  blo        #0x302342
0030233c  ldr        r0, [pc, #0x74]
0030233e  ldr        r0, [r0]
00302340  add        r5, r0
00302342  cmp.w      r8, #1
00302346  bne        #0x30234e
00302348  movs       r0, #0
0030234a  ldr        r1, [pc, #0x6c]
0030234c  str        r0, [r1]
0030234e  movs       r3, #0x2d
00302350  movs       r2, #0
00302352  mov        r1, r2
00302354  mov        r0, r2
00302356  bl         #0x3021d8
0030235a  mov        sl, r0
0030235c  ldr        r0, [pc, #0x58]
0030235e  ldr        r0, [r0]
00302360  cmp        r0, r5
00302362  beq        #0x3023a0
00302364  mov        r3, r8
00302366  movs       r2, #1
00302368  ldr        r1, [pc, #0x50]
0030236a  mov        r0, r5
0030236c  ldr.w      ip, [pc, #0x50]
00302370  str        r7, [sp]
00302372  ldr.w      ip, [ip]
00302376  blx        ip
00302378  mov        sb, r0
0030237a  cmp.w      sb, #0
0030237e  beq        #0x30239c
00302380  movs       r0, #2
00302382  strb       r0, [r4, #1]
00302384  movs       r0, #0
00302386  ldr        r1, [pc, #0x30]
00302388  str        r0, [r1]
0030238a  movs       r3, #0x2e
0030238c  movs       r2, #0
0030238e  mov        r1, r2
00302390  mov        r0, sl
00302392  bl         #0x3021d8
00302396  movs       r0, #0
00302398  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030239c  ldr        r0, [pc, #0x18]
0030239e  str        r5, [r0]
003023a0  movs       r3, #0x2e
003023a2  movs       r2, #0
003023a4  mov        r1, r2
003023a6  mov        r0, sl
003023a8  bl         #0x3021d8
003023ac  movs       r0, #1
003023ae  b          #0x302398
003023b0  asrs       r0, r2, #8
003023b2  movs       r0, r4
003023b4  asrs       r4, r2, #8
003023b6  movs       r0, r4
003023b8  cmp        r7, #0
003023ba  movs       r0, r4
003023bc  asrs       r0, r0, #0x10
003023be  movs       r0, r4
003023c0  cmp        r7, #0x14
003023c2  movs       r0, r4
003023c4  ldr        r2, [r0, #0x7c]
003023c6  str        r2, [r1]
003023c8  ldr.w      r2, [r0, #0x80]
003023cc  str        r2, [r1, #4]
003023ce  ldrb.w     r3, [r0, #0x78]
003023d2  add.w      r2, r0, #0x30
003023d6  add.w      r2, r2, r3, lsl #3
003023da  ldr        r2, [r2, #4]
003023dc  str        r2, [r1, #8]
003023de  bx         lr
003023e0  push       {r4, r5, r6, lr}
003023e2  mov        r4, r0
003023e4  ldr        r5, [r4, #8]
003023e6  movs       r1, #0
003023e8  mov        r0, r4
003023ea  bl         #0x302304
003023ee  cmp        r0, #0
003023f0  ble        #0x302400
003023f2  ldrh.w     r0, [r5, #0x80]
003023f6  ubfx       r0, r0, #0, #9
003023fa  ldr        r1, [pc, #8]
003023fc  add        r0, r1
003023fe  pop        {r4, r5, r6, pc}
00302400  movs       r0, #0
00302402  b          #0x3023fe
00302404  asrs       r0, r0, #0x10
00302406  movs       r0, r4
00302408  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0030240c  mov        r7, r0
0030240e  mov        r5, r1
00302410  ldr        r4, [r7, #8]
00302412  ldrb.w     r8, [r4]
00302416  ldr.w      sb, [r4, #0x18]
0030241a  ldrb       r0, [r5]
0030241c  and        r0, r0, #0x80
00302420  cbz        r0, #0x302442
00302422  ldrb       r0, [r4]
00302424  orr        r0, r0, #0x80
00302428  strb       r0, [r4]
0030242a  ldrh       r0, [r4, #0x10]
0030242c  lsls       r6, r0, #9
0030242e  ldr        r0, [r5, #8]
00302430  add        r0, r6
00302432  subs       r0, r0, #1
00302434  udiv       r6, r0, r6
00302438  ldr        r0, [r5, #4]
0030243a  add        r0, r6
0030243c  subs       r0, r0, #1
0030243e  str        r0, [r4, #0x18]
00302440  b          #0x30244a
00302442  ldrb       r0, [r4]
00302444  and        r0, r0, #0x7f
00302448  strb       r0, [r4]
0030244a  mov        r1, r5
0030244c  mov        r0, r7
0030244e  bl         #0x301b94
00302452  mov        r6, r0
00302454  strb.w     r8, [r4]
00302458  str.w      sb, [r4, #0x18]
0030245c  mov        r0, r6
0030245e  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00302462  movs       r0, r0
00302464  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302468  sub        sp, #0x14
0030246a  mov        r6, r0
0030246c  mov        r4, r1
0030246e  ldr        r7, [r6, #8]
00302470  cmp        r4, #2
00302472  bhs        #0x30247c
00302474  movs       r0, #0
00302476  add        sp, #0x14
00302478  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030247c  ldrb       r0, [r6, #1]
0030247e  cmp        r0, #2
00302480  bne        #0x30249a
00302482  ldrb       r0, [r7]
00302484  and        r0, r0, #0x80
00302488  cbz        r0, #0x30249a
0030248a  ldr        r0, [r7, #0x18]
0030248c  cmp        r0, r4
0030248e  beq        #0x302494
00302490  adds       r5, r4, #1
00302492  b          #0x302496
00302494  movs       r5, #0
00302496  mov        r0, r5
00302498  b          #0x302476
0030249a  ldrb       r0, [r6, #1]
0030249c  cmp        r0, #1
0030249e  beq        #0x3024ae
003024a0  lsl.w      sl, r4, #2
003024a4  movs       r0, #0x10
003024a6  str        r0, [sp, #4]
003024a8  mvn        sb, #0xf0000000
003024ac  b          #0x3024ba
003024ae  lsl.w      sl, r4, #1
003024b2  movs       r0, #0
003024b4  str        r0, [sp, #4]
003024b6  movw       sb, #0xffff
003024ba  ldr        r0, [r7, #0x14]
003024bc  add.w      r0, r0, sl, lsr #9
003024c0  str        r0, [sp, #0xc]
003024c2  ubfx       fp, sl, #0, #9
003024c6  movs       r3, #0x2d
003024c8  movs       r2, #0
003024ca  mov        r1, r2
003024cc  mov        r0, r2
003024ce  bl         #0x3021d8
003024d2  str        r0, [sp, #0x10]
003024d4  ldr        r1, [r7, #4]
003024d6  ldr        r0, [sp, #0xc]
003024d8  add.w      r8, r1, r0
003024dc  ldr        r0, [pc, #0x74]
003024de  ldr        r0, [r0]
003024e0  cmp        r0, r8
003024e2  beq        #0x30251e
003024e4  movs       r3, #0
003024e6  movs       r2, #1
003024e8  ldr        r1, [pc, #0x6c]
003024ea  mov        r0, r8
003024ec  ldr.w      ip, [pc, #0x6c]
003024f0  str        r6, [sp]
003024f2  ldr.w      ip, [ip]
003024f6  blx        ip
003024f8  str        r0, [sp, #8]
003024fa  ldr        r0, [sp, #8]
003024fc  cbz        r0, #0x302518
003024fe  movs       r0, #2
00302500  strb       r0, [r7, #1]
00302502  movs       r0, #0
00302504  ldr        r1, [pc, #0x4c]
00302506  str        r0, [r1]
00302508  movs       r3, #0x2e
0030250a  movs       r2, #0
0030250c  mov        r1, r2
0030250e  ldr        r0, [sp, #0x10]
00302510  bl         #0x3021d8
00302514  movs       r0, #0
00302516  b          #0x302476
00302518  ldr        r0, [pc, #0x38]
0030251a  str.w      r8, [r0]
0030251e  ldr        r0, [pc, #0x38]
00302520  add        r0, fp
00302522  ldrh       r5, [r0, #2]
00302524  ldr        r0, [sp, #4]
00302526  lsl.w      r0, r5, r0
0030252a  bfc        r0, #0, #0x10
0030252e  ldr        r1, [pc, #0x28]
00302530  ldrh.w     r1, [r1, fp]
00302534  adds       r5, r0, r1
00302536  and.w      r5, r5, sb
0030253a  movs       r3, #0x2e
0030253c  movs       r2, #0
0030253e  mov        r1, r2
00302540  ldr        r0, [sp, #0x10]
00302542  bl         #0x3021d8
00302546  bic        r0, sb, #7
0030254a  cmp        r0, r5
0030254c  bhi        #0x302550
0030254e  movs       r5, #0
00302550  mov        r0, r5
00302552  b          #0x302476
00302554  cmp        r7, #4
00302556  movs       r0, r4
00302558  adds       r1, #0xe8
0030255a  movs       r0, r6
0030255c  cmp        r7, #0x14
0030255e  movs       r0, r4
00302560  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302564  sub        sp, #0xc
00302566  mov        r8, r0
00302568  mov        r5, r1
0030256a  mov        r7, r3
0030256c  ldr.w      r6, [r8, #8]
00302570  ldrb.w     r1, [r6, #0x78]
00302574  add.w      r0, r6, #0x30
00302578  ldr.w      r0, [r0, r1, lsl #3]
0030257c  str        r0, [r6, #0x7c]
0030257e  movs       r1, #0
00302580  ldrb.w     r2, [r6, #0x78]
00302584  add.w      r0, r6, #0x30
00302588  add.w      r0, r0, r2, lsl #3
0030258c  str        r1, [r0, #4]
0030258e  movs       r0, #0
00302590  str.w      r0, [r6, #0x80]
00302594  cbnz       r5, #0x30259c
00302596  add        sp, #0x1c
00302598  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030259c  movs       r0, #0xe0
0030259e  strb.w     r0, [r6, #0x84]
003025a2  ldrh       r0, [r5]
003025a4  movw       r1, #0xfeff
003025a8  cmp        r0, r1
003025aa  beq        #0x3025ba
003025ac  cmp        r7, #0x20
003025ae  bne        #0x3025b4
003025b0  movs       r0, #0xb
003025b2  b          #0x3025b6
003025b4  movs       r0, #8
003025b6  mov        fp, r0
003025b8  b          #0x3025c2
003025ba  mov        r0, r5
003025bc  bl         #0x3027ee
003025c0  mov        fp, r0
003025c2  b          #0x3026a2
003025c4  movs       r3, #0x2d
003025c6  movs       r2, #0
003025c8  mov        r1, r2
003025ca  mov        r0, r2
003025cc  bl         #0x3021d8
003025d0  str        r0, [sp, #8]
003025d2  movs       r1, #0x6e
003025d4  mov        r0, r8
003025d6  bl         #0x302220
003025da  mov        r4, r0
003025dc  cbnz       r4, #0x3025e0
003025de  b          #0x3026a4
003025e0  ldrb       r0, [r4]
003025e2  cbnz       r0, #0x3025e8
003025e4  movs       r4, #0
003025e6  b          #0x3026a4
003025e8  ldrb.w     r2, [r8, #1]
003025ec  movs       r1, #1
003025ee  mov        r0, r4
003025f0  bl         #0x30280c
003025f4  cmp        r0, #0
003025f6  ble        #0x302696
003025f8  ldrb.w     r0, [r8, #1]
003025fc  cmp        r0, #2
003025fe  bne        #0x302624
00302600  ldrb       r0, [r4, #1]
00302602  str        r0, [sp, #4]
00302604  ldrb       r0, [r4, #4]
00302606  str        r0, [sp]
00302608  mov        r1, r5
0030260a  mov        r0, r8
0030260c  ldr        r2, [sp, #4]
0030260e  bl         #0x301cc0
00302612  mov        sl, r0
00302614  cmp.w      sl, #0
00302618  beq        #0x302696
0030261a  ldr        r0, [sp]
0030261c  ands       r0, r7
0030261e  cmp        r0, r7
00302620  bne        #0x302696
00302622  b          #0x3026a4
00302624  ldrh       r0, [r5]
00302626  movw       r1, #0xfeff
0030262a  cmp        r0, r1
0030262c  beq        #0x30264a
0030262e  ldrb       r0, [r4, #0xb]
00302630  cmp        r0, #0xf
00302632  beq        #0x30264a
00302634  movs       r3, #2
00302636  mov        r2, fp
00302638  mov        r1, r5
0030263a  mov        r0, r4
0030263c  bl         #0x3021ee
00302640  cbnz       r0, #0x30264a
00302642  ldrb       r0, [r4, #0xb]
00302644  cmp        r0, r7
00302646  bne        #0x30264a
00302648  b          #0x3026a4
0030264a  ldrh       r0, [r5]
0030264c  movw       r1, #0xfeff
00302650  cmp        r0, r1
00302652  bne        #0x302696
00302654  ldrb       r0, [r4, #0xb]
00302656  cmp        r0, #0xf
00302658  bne        #0x302696
0030265a  adds       r1, r5, #2
0030265c  mov        r0, r4
0030265e  bl         #0x3026dc
00302662  mov        sb, r0
00302664  cmp.w      sb, #0
00302668  ble        #0x302696
0030266a  cmp.w      sb, #0xd
0030266e  bne        #0x30268a
00302670  add.w      r1, r5, #0x1c
00302674  mov        r0, r8
00302676  bl         #0x302750
0030267a  cmp        r0, #1
0030267c  bne        #0x302696
0030267e  movs       r1, #0x6e
00302680  mov        r0, r8
00302682  bl         #0x302220
00302686  mov        r4, r0
00302688  b          #0x3026a4
0030268a  movs       r1, #0x6e
0030268c  mov        r0, r8
0030268e  bl         #0x302220
00302692  mov        r4, r0
00302694  b          #0x3026a4
00302696  movs       r3, #0x2e
00302698  movs       r2, #0
0030269a  mov        r1, r2
0030269c  ldr        r0, [sp, #8]
0030269e  bl         #0x3021d8
003026a2  b          #0x3025c4
003026a4  nop        
003026a6  cbnz       r4, #0x3026b8
003026a8  movs       r3, #0x2e
003026aa  movs       r2, #0
003026ac  mov        r1, r2
003026ae  ldr        r0, [sp, #8]
003026b0  bl         #0x3021d8
003026b4  movs       r0, #0
003026b6  b          #0x302596
003026b8  mov        r0, r8
003026ba  bl         #0x3023e0
003026be  mov        r4, r0
003026c0  movs       r3, #0
003026c2  movs       r2, #0x20
003026c4  mov        r1, r4
003026c6  ldr        r0, [sp, #0x14]
003026c8  bl         #0x3021ee
003026cc  movs       r3, #0x2e
003026ce  movs       r2, #0
003026d0  mov        r1, r2
003026d2  ldr        r0, [sp, #8]
003026d4  bl         #0x3021d8
003026d8  ldr        r0, [sp, #0x14]
003026da  b          #0x302596
003026dc  push       {r4, r5, r6, r7, lr}
003026de  mov        r3, r0
003026e0  mov        r5, r1
003026e2  movs       r1, #0
003026e4  movs       r2, #0
003026e6  b          #0x302728
003026e8  ldr        r0, [pc, #0x60]
003026ea  lsls       r0, r2
003026ec  and        r0, r0, #0x80000000
003026f0  cbz        r0, #0x302724
003026f2  adds       r0, r2, #1
003026f4  ldr        r7, [pc, #0x54]
003026f6  lsls       r7, r0
003026f8  and        r0, r7, #0x80000000
003026fc  cbz        r0, #0x302724
003026fe  ldrh       r0, [r5, r1]
00302700  sxth       r4, r0
00302702  cbnz       r4, #0x302706
00302704  b          #0x30272c
00302706  adds       r0, r2, #1
00302708  ldrb       r6, [r3, r0]
0030270a  ldrb       r0, [r3, r2]
0030270c  add.w      r0, r0, r6, lsl #8
00302710  sxth       r6, r0
00302712  cmp        r4, r6
00302714  bne        #0x30271c
00302716  adds       r0, r1, #2
00302718  uxtb       r1, r0
0030271a  b          #0x302720
0030271c  movs       r0, #0
0030271e  pop        {r4, r5, r6, r7, pc}
00302720  adds       r0, r2, #1
00302722  uxtb       r2, r0
00302724  adds       r0, r2, #1
00302726  uxtb       r2, r0
00302728  cmp        r2, #0x20
0030272a  blt        #0x3026e8
0030272c  nop        
0030272e  mov        r7, r1
00302730  add.w      r0, r1, r7, lsr #31
00302734  asrs       r0, r0, #1
00302736  sub.w      r0, r1, r0, lsl #1
0030273a  cbnz       r0, #0x302746
0030273c  mov        ip, r1
0030273e  add.w      r0, ip, ip, lsr #31
00302742  asrs       r0, r0, #1
00302744  b          #0x302748
00302746  movs       r0, #0
00302748  uxtb       r0, r0
0030274a  b          #0x30271e
0030274c  .data      ; cfff
0030274e  ldrb       r3, [r4, #0x1f]
00302750  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302754  mov        r8, r0
00302756  mov        r7, r1
00302758  ldr.w      sl, [r8, #8]
0030275c  mov        r1, sp
0030275e  mov        r0, sl
00302760  bl         #0x3023c4
00302764  mov.w      sb, #0
00302768  movs       r4, #0
0030276a  movs       r3, #0x2d
0030276c  movs       r2, #0
0030276e  mov        r1, r2
00302770  mov        r0, r2
00302772  bl         #0x3021d8
00302776  mov        fp, r0
00302778  b          #0x3027d0
0030277a  movs       r1, #0x70
0030277c  mov        r0, r8
0030277e  bl         #0x302220
00302782  mov        r6, r0
00302784  cbz        r6, #0x302792
00302786  ldrb       r0, [r6, #0xb]
00302788  cmp        r0, #0xf
0030278a  bne        #0x302792
0030278c  ldrb       r0, [r6]
0030278e  cmp        r0, #0xe5
00302790  bne        #0x3027a0
00302792  ldrh.w     r0, [r7, r4, lsl #1]
00302796  cbnz       r0, #0x30279c
00302798  movs       r5, #1
0030279a  b          #0x30279e
0030279c  movs       r5, #0
0030279e  b          #0x3027d2
003027a0  add.w      r1, r7, r4, lsl #1
003027a4  mov        r0, r6
003027a6  bl         #0x3026dc
003027aa  mov        sb, r0
003027ac  cmp.w      sb, #0
003027b0  bne        #0x3027b6
003027b2  movs       r5, #0
003027b4  b          #0x3027d2
003027b6  cmp.w      sb, #0xd
003027ba  bne        #0x3027cc
003027bc  add.w      r0, r4, #0xd
003027c0  uxth       r4, r0
003027c2  ldrh.w     r0, [r7, r4, lsl #1]
003027c6  cbnz       r0, #0x3027d0
003027c8  movs       r5, #1
003027ca  b          #0x3027d2
003027cc  movs       r5, #1
003027ce  b          #0x3027d2
003027d0  b          #0x30277a
003027d2  nop        
003027d4  mov        r1, sp
003027d6  mov        r0, sl
003027d8  bl         #0x302202
003027dc  movs       r3, #0x2e
003027de  movs       r2, #0
003027e0  mov        r1, r2
003027e2  mov        r0, fp
003027e4  bl         #0x3021d8
003027e8  mov        r0, r5
003027ea  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
003027ee  mov        r2, r0
003027f0  movs       r1, #0
003027f2  b          #0x302804
003027f4  adds       r0, r1, #1
003027f6  ldrh.w     r0, [r2, r0, lsl #1]
003027fa  cbnz       r0, #0x302800
003027fc  mov        r0, r1
003027fe  bx         lr
00302800  adds       r0, r1, #1
00302802  uxth       r1, r0
00302804  cmp        r1, #0xff
00302806  ble        #0x3027f4
00302808  movs       r0, #0
0030280a  b          #0x3027fe
0030280c  mov        r3, r0
0030280e  cmp        r2, #2
00302810  bne        #0x302834
00302812  ldrb       r0, [r3]
00302814  cmp        r0, #0x85
00302816  bne        #0x302830
00302818  ldr        r0, [pc, #0x64]
0030281a  ldrb       r0, [r0]
0030281c  and        r0, r0, #2
00302820  cbnz       r0, #0x30282c
00302822  ldrb       r0, [r3, #4]
00302824  and        r0, r0, #2
00302828  cmp        r0, #2
0030282a  beq        #0x302830
0030282c  movs       r0, #1
0030282e  bx         lr
00302830  movs       r0, #0
00302832  b          #0x30282e
00302834  ldrb       r0, [r3]
00302836  cbnz       r0, #0x30283c
00302838  movs       r0, #0
0030283a  b          #0x30282e
0030283c  ldrb       r0, [r3]
0030283e  cmp        r0, #0xe5
00302840  beq        #0x30287a
00302842  ldrb       r0, [r3]
00302844  cmp        r0, #0x2e
00302846  beq        #0x30287a
00302848  ldrb       r0, [r3, #0xb]
0030284a  cmp        r0, #8
0030284c  beq        #0x30287a
0030284e  cmp        r1, #1
00302850  beq        #0x302858
00302852  ldrb       r0, [r3, #0xb]
00302854  cmp        r0, #0xf
00302856  beq        #0x302876
00302858  ldr        r0, [pc, #0x24]
0030285a  ldrb       r0, [r0]
0030285c  and        r0, r0, #2
00302860  cbnz       r0, #0x302872
00302862  ldrb       r0, [r3, #0xb]
00302864  cmp        r0, #0xf
00302866  beq        #0x302872
00302868  ldrb       r0, [r3, #0xb]
0030286a  and        r0, r0, #2
0030286e  cmp        r0, #2
00302870  beq        #0x302876
00302872  movs       r0, #1
00302874  b          #0x30282e
00302876  movs       r0, #0
00302878  b          #0x30282e
0030287a  movs       r0, #0
0030287c  b          #0x30282e
0030287e  movs       r0, r0
00302880  cmp        r7, #0xb
00302882  movs       r0, r4
00302884  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302888  mov        sl, r0
0030288a  mov        r8, r1
0030288c  ldrb.w     r0, [r8]
00302890  and        r0, r0, #0x7f
00302894  cmp        r0, #2
00302896  bne        #0x3028cc
00302898  ldr.w      r7, [r8, #0x24]
0030289c  ldrd       r1, r0, [r7]
003028a0  cmp        r0, r1
003028a2  bhs        #0x3028b8
003028a4  mov        r0, sl
003028a6  ldr.w      r1, [r8, #0x14]
003028aa  bl         #0x302464
003028ae  mov        r5, r0
003028b0  ldr        r0, [r7, #4]
003028b2  adds       r0, r0, #1
003028b4  str        r0, [r7, #4]
003028b6  b          #0x3028c6
003028b8  mov        r0, sl
003028ba  bl         #0x3030c2
003028be  mov        r5, r0
003028c0  ldr        r0, [r7, #4]
003028c2  adds       r0, r0, #1
003028c4  str        r0, [r7, #4]
003028c6  mov        r0, r5
003028c8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003028cc  ldr.w      r4, [r8, #0x24]
003028d0  mov.w      sb, #0
003028d4  cbz        r4, #0x3028e6
003028d6  ldrd       r1, r0, [r4, #4]
003028da  cmp        r0, r1
003028dc  bhs        #0x3028e6
003028de  mov        r0, r4
003028e0  bl         #0x3030cc
003028e4  b          #0x3028c8
003028e6  cbz        r4, #0x30290e
003028e8  ldrb       r0, [r4, #0xd]
003028ea  cmp        r0, #0xff
003028ec  beq        #0x30290e
003028ee  ldrb       r1, [r4, #0xd]
003028f0  ldr        r0, [r4]
003028f2  ldr.w      r5, [r0, r1, lsl #2]
003028f6  cbnz       r5, #0x3028fe
003028f8  mov.w      sb, #1
003028fc  b          #0x302912
003028fe  and        r0, r5, #0x80000000
00302902  cbz        r0, #0x30290a
00302904  mov.w      sb, #2
00302908  b          #0x302912
0030290a  mov        r0, r5
0030290c  b          #0x3028c8
0030290e  mov.w      sb, #0
00302912  mov        r0, sl
00302914  ldr.w      r1, [r8, #0x14]
00302918  bl         #0x302464
0030291c  mov        r6, r0
0030291e  cbnz       r6, #0x302924
00302920  movs       r0, #0
00302922  b          #0x3028c8
00302924  cbz        r4, #0x30292c
00302926  ldr        r0, [r4, #8]
00302928  adds       r0, r0, #1
0030292a  str        r0, [r4, #8]
0030292c  cmp.w      sb, #0
00302930  bne        #0x302936
00302932  mov        r0, r6
00302934  b          #0x3028c8
00302936  cmp.w      sb, #1
0030293a  bne        #0x302966
0030293c  ldrb       r0, [r4, #0xd]
0030293e  subs       r0, r0, #1
00302940  ldr        r1, [r4]
00302942  ldr.w      r0, [r1, r0, lsl #2]
00302946  adds       r0, r0, #1
00302948  cmp        r0, r6
0030294a  bne        #0x302958
0030294c  ldr        r0, [pc, #0x6c]
0030294e  ldrb       r2, [r4, #0xd]
00302950  ldr        r1, [r4]
00302952  str.w      r0, [r1, r2, lsl #2]
00302956  b          #0x302966
00302958  ldrb       r1, [r4, #0xd]
0030295a  ldr        r0, [r4]
0030295c  str.w      r6, [r0, r1, lsl #2]
00302960  ldrb       r0, [r4, #0xd]
00302962  adds       r0, r0, #1
00302964  strb       r0, [r4, #0xd]
00302966  cmp.w      sb, #2
0030296a  bne        #0x302998
0030296c  ldrb       r0, [r4, #0xd]
0030296e  subs       r0, r0, #1
00302970  ldr        r1, [r4]
00302972  ldr.w      r0, [r1, r0, lsl #2]
00302976  adds       r0, r0, #1
00302978  bic        r1, r5, #0x80000000
0030297c  add        r0, r1
0030297e  cmp        r0, r6
00302980  bne        #0x302992
00302982  adds       r0, r5, #1
00302984  ldrb       r2, [r4, #0xd]
00302986  ldr        r1, [r4]
00302988  str.w      r0, [r1, r2, lsl #2]
0030298c  mov.w      sb, #0
00302990  b          #0x302998
00302992  ldrb       r0, [r4, #0xd]
00302994  adds       r0, r0, #1
00302996  strb       r0, [r4, #0xd]
00302998  ldrb       r0, [r4, #0xd]
0030299a  cmp        r0, #0x80
0030299c  bne        #0x3029a4
0030299e  movs       r0, #0xff
003029a0  strb       r0, [r4, #0xd]
003029a2  b          #0x3029b2
003029a4  cmp.w      sb, #2
003029a8  bne        #0x3029b2
003029aa  ldrb       r1, [r4, #0xd]
003029ac  ldr        r0, [r4]
003029ae  str.w      r6, [r0, r1, lsl #2]
003029b2  ldr        r0, [r4, #4]
003029b4  adds       r0, r0, #1
003029b6  str        r0, [r4, #4]
003029b8  mov        r0, r6
003029ba  b          #0x3028c8
003029bc  movs       r1, r0
003029be  strh       r0, [r0]
003029c0  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
003029c4  mov        r8, r0
003029c6  mov        sb, r1
003029c8  ldr.w      r4, [r8, #8]
003029cc  mov.w      sl, #0
003029d0  mov        r7, sb
003029d2  movs       r0, #2
003029d4  str        r0, [sp, #4]
003029d6  movs       r0, #0
003029d8  str        r0, [sp]
003029da  strb.w     r0, [r4, #0x84]
003029de  ldrb.w     r1, [r4, #0x78]
003029e2  add.w      r0, r4, #0x30
003029e6  add.w      r0, r0, r1, lsl #3
003029ea  ldr.w      fp, [r0, #4]
003029ee  b          #0x302a90
003029f0  add.w      r0, r7, sl
003029f4  lsrs       r6, r0, #1
003029f6  movs       r3, #0x2d
003029f8  movs       r2, #0
003029fa  mov        r1, r2
003029fc  mov        r0, r2
003029fe  bl         #0x3021d8
00302a02  str        r0, [sp, #8]
00302a04  lsls       r0, r6, #9
00302a06  str.w      r0, [r4, #0x80]
00302a0a  ldr.w      r0, [r4, #0x80]
00302a0e  add.w      r1, r0, fp
00302a12  ldrb.w     r2, [r4, #0x78]
00302a16  add.w      r0, r4, #0x30
00302a1a  add.w      r0, r0, r2, lsl #3
00302a1e  str        r1, [r0, #4]
00302a20  movs       r1, #0x70
00302a22  mov        r0, r8
00302a24  bl         #0x302220
00302a28  mov        r5, r0
00302a2a  cbnz       r5, #0x302a3e
00302a2c  movs       r3, #0x2e
00302a2e  movs       r2, #0
00302a30  mov        r1, r2
00302a32  ldr        r0, [sp, #8]
00302a34  bl         #0x3021d8
00302a38  movs       r0, #0
00302a3a  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302a3e  ldr        r0, [r5]
00302a40  cbnz       r0, #0x302a64
00302a42  movs       r0, #1
00302a44  str        r0, [sp]
00302a46  mov        r7, r6
00302a48  ldrd       r1, r0, [sp]
00302a4c  cmp        r0, r1
00302a4e  bne        #0x302a5e
00302a50  movs       r3, #0x2e
00302a52  movs       r2, #0
00302a54  mov        r1, r2
00302a56  ldr        r0, [sp, #8]
00302a58  bl         #0x3021d8
00302a5c  b          #0x302a98
00302a5e  movs       r0, #0
00302a60  str        r0, [sp, #4]
00302a62  b          #0x302a84
00302a64  movs       r0, #0
00302a66  str        r0, [sp]
00302a68  ldrd       r1, r0, [sp]
00302a6c  cmp        r0, r1
00302a6e  bne        #0x302a7e
00302a70  movs       r3, #0x2e
00302a72  movs       r2, #0
00302a74  mov        r1, r2
00302a76  ldr        r0, [sp, #8]
00302a78  bl         #0x3021d8
00302a7c  b          #0x302a98
00302a7e  movs       r0, #1
00302a80  str        r0, [sp, #4]
00302a82  mov        sl, r6
00302a84  movs       r3, #0x2e
00302a86  movs       r2, #0
00302a88  mov        r1, r2
00302a8a  ldr        r0, [sp, #8]
00302a8c  bl         #0x3021d8
00302a90  add.w      r0, sl, #1
00302a94  cmp        r0, r7
00302a96  blo        #0x3029f0
00302a98  nop        
00302a9a  lsls       r0, r7, #9
00302a9c  str.w      r0, [r4, #0x80]
00302aa0  ldr.w      r0, [r4, #0x80]
00302aa4  add.w      r1, r0, fp
00302aa8  ldrb.w     r2, [r4, #0x78]
00302aac  add.w      r0, r4, #0x30
00302ab0  add.w      r0, r0, r2, lsl #3
00302ab4  str        r1, [r0, #4]
00302ab6  movs       r0, #1
00302ab8  b          #0x302a3a
00302aba  mov        r2, r0
00302abc  cmp        r1, #2
00302abe  bne        #0x302ac4
00302ac0  ldrb       r0, [r2, #4]
00302ac2  bx         lr
00302ac4  ldrb       r0, [r2, #0xb]
00302ac6  b          #0x302ac2
00302ac8  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302acc  mov        sb, r0
00302ace  ldr.w      r4, [sb, #8]
00302ad2  ldr        r7, [r4, #0x7c]
00302ad4  mov.w      sl, #0
00302ad8  b          #0x302afa
00302ada  mov        r1, r7
00302adc  mov        r0, sb
00302ade  bl         #0x302464
00302ae2  mov        r5, r0
00302ae4  cbz        r5, #0x302aee
00302ae6  add.w      sl, sl, #1
00302aea  mov        r7, r5
00302aec  b          #0x302afa
00302aee  ldrb       r0, [r4, #1]
00302af0  cbnz       r0, #0x302af4
00302af2  b          #0x302afc
00302af4  movs       r0, #0
00302af6  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00302afa  b          #0x302ada
00302afc  nop        
00302afe  cmp        r7, #1
00302b00  bne        #0x302b0a
00302b02  ldrh       r6, [r4, #0x20]
00302b04  mov.w      r8, #0
00302b08  b          #0x302b2a
00302b0a  ldrh       r6, [r4, #0x10]
00302b0c  ldrb.w     r1, [r4, #0x78]
00302b10  add.w      r0, r4, #0x30
00302b14  add.w      r0, r0, r1, lsl #3
00302b18  ldr        r5, [r0, #4]
00302b1a  lsls       r0, r6, #9
00302b1c  udiv       r5, r5, r0
00302b20  add.w      r0, r5, sl
00302b24  lsls       r1, r6, #9
00302b26  mul        r8, r0, r1
00302b2a  str        r7, [r4, #0x7c]
00302b2c  ldrb.w     r1, [r4, #0x78]
00302b30  add.w      r0, r4, #0x30
00302b34  add.w      r0, r0, r1, lsl #3
00302b38  str.w      r8, [r0, #4]
00302b3c  mov        r1, r6
00302b3e  mov        r0, sb
00302b40  bl         #0x3030d6
00302b44  cbnz       r0, #0x302b4a
00302b46  movs       r0, #0
00302b48  b          #0x302af6
00302b4a  mov        r0, r7
00302b4c  b          #0x302af6
00302b4e  movs       r0, r0
00302b50  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302b54  mov        r7, r0
00302b56  mov        r4, r1
00302b58  mov        sb, r2
00302b5a  mov.w      r8, #0
00302b5e  cbz        r4, #0x302b66
00302b60  ldrb       r0, [r7, #1]
00302b62  cmp        r0, #2
00302b64  bne        #0x302b74
00302b66  mov        r2, sb
00302b68  mov        r1, r4
00302b6a  mov        r0, r7
00302b6c  bl         #0x3030e0
00302b70  mov        r8, r0
00302b72  b          #0x302bda
00302b74  ldrh       r0, [r4]
00302b76  movw       r1, #0xfeff
00302b7a  cmp        r0, r1
00302b7c  beq        #0x302bb8
00302b7e  mov        r0, r7
00302b80  bl         #0x3023e0
00302b84  mov        r5, r0
00302b86  cbnz       r5, #0x302b8e
00302b88  movs       r0, #0
00302b8a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00302b8e  movs       r3, #2
00302b90  movs       r2, #0xb
00302b92  mov        r1, r4
00302b94  mov        r0, r5
00302b96  bl         #0x3021ee
00302b9a  cbnz       r0, #0x302bda
00302b9c  ldr        r0, [pc, #0x40]
00302b9e  ldrb       r0, [r0]
00302ba0  and        r0, r0, #1
00302ba4  cbnz       r0, #0x302bac
00302ba6  ldrb       r0, [r5]
00302ba8  cmp        r0, #0x2e
00302baa  beq        #0x302bb2
00302bac  ldr.w      r8, [r4, #8]
00302bb0  b          #0x302bda
00302bb2  mov.w      r8, #0
00302bb6  b          #0x302bda
00302bb8  mov        r2, sb
00302bba  mov        r1, r4
00302bbc  mov        r0, r7
00302bbe  bl         #0x3030e0
00302bc2  mov        r8, r0
00302bc4  cmp.w      r8, #0
00302bc8  beq        #0x302bda
00302bca  adds       r1, r4, #2
00302bcc  mov        r0, r7
00302bce  bl         #0x302750
00302bd2  mov        r6, r0
00302bd4  cbnz       r6, #0x302bda
00302bd6  mov.w      r8, #0
00302bda  bic        r0, r8, #0xff000000
00302bde  b          #0x302b8a
00302be0  cmp        r7, #0xb
00302be2  movs       r0, r4
00302be4  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302be8  sub        sp, #0x3c
00302bea  mov        fp, r0
00302bec  mov        r7, r1
00302bee  mov        r8, r2
00302bf0  movs       r3, #1
00302bf2  movs       r2, #0x24
00302bf4  movs       r1, #0
00302bf6  add        r0, sp, #8
00302bf8  bl         #0x3021ee
00302bfc  movs       r0, #0
00302bfe  str        r0, [sp]
00302c00  mov        sb, r0
00302c02  ldr.w      r0, [fp, #8]
00302c06  str        r0, [sp, #0x38]
00302c08  add        r1, sp, #0x2c
00302c0a  ldr        r0, [sp, #0x38]
00302c0c  bl         #0x3023c4
00302c10  movs       r1, #0
00302c12  ldr        r0, [sp, #0x38]
00302c14  strb.w     r1, [r0, #0x84]
00302c18  movs       r4, #0
00302c1a  b          #0x302cc2
00302c1c  movs       r1, #0x6e
00302c1e  mov        r0, fp
00302c20  bl         #0x302220
00302c24  mov        r6, r0
00302c26  cbz        r6, #0x302c42
00302c28  ldrb       r0, [r6]
00302c2a  cmp        r0, #0xc0
00302c2c  blt        #0x302c42
00302c2e  cmp        r4, #1
00302c30  bne        #0x302c52
00302c32  ldr        r0, [pc, #0x128]
00302c34  ldrb       r0, [r0]
00302c36  and        r0, r0, #1
00302c3a  cbnz       r0, #0x302c52
00302c3c  ldrh       r0, [r6, #2]
00302c3e  cmp        r0, #0x2e
00302c40  bne        #0x302c52
00302c42  add        r1, sp, #0x2c
00302c44  ldr        r0, [sp, #0x38]
00302c46  bl         #0x302202
00302c4a  movs       r0, #0
00302c4c  add        sp, #0x3c
00302c4e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302c52  cbz        r7, #0x302ca2
00302c54  ldrb       r0, [r6]
00302c56  cmp        r0, #0xc1
00302c58  bne        #0x302ca2
00302c5a  ldr        r0, [sp]
00302c5c  cbnz       r0, #0x302ca2
00302c5e  movs       r5, #0
00302c60  b          #0x302c9c
00302c62  add.w      r0, sb, #1
00302c66  ldrh.w     r0, [r7, r0, lsl #1]
00302c6a  cbnz       r0, #0x302c72
00302c6c  movs       r0, #1
00302c6e  str        r0, [sp]
00302c70  b          #0x302ca0
00302c72  add.w      r0, sb, #1
00302c76  ldrh.w     r1, [r7, r0, lsl #1]
00302c7a  adds       r0, r5, #1
00302c7c  ldrh.w     r0, [r6, r0, lsl #1]
00302c80  cmp        r1, r0
00302c82  beq        #0x302c90
00302c84  add        r1, sp, #0x2c
00302c86  ldr        r0, [sp, #0x38]
00302c88  bl         #0x302202
00302c8c  movs       r0, #0
00302c8e  b          #0x302c4c
00302c90  adds       r0, r5, #1
00302c92  uxtb       r5, r0
00302c94  add.w      r0, sb, #1
00302c98  uxth.w     sb, r0
00302c9c  cmp        r5, #0xf
00302c9e  blt        #0x302c62
00302ca0  nop        
00302ca2  sub.w      r0, r8, #2
00302ca6  cmp        r0, r4
00302ca8  bne        #0x302cbe
00302caa  cmp.w      r8, #2
00302cae  ble        #0x302cbe
00302cb0  movs       r3, #0
00302cb2  movs       r2, #6
00302cb4  add.w      r1, r6, #0x1a
00302cb8  add        r0, sp, #8
00302cba  bl         #0x3021ee
00302cbe  adds       r0, r4, #1
00302cc0  sxth       r4, r0
00302cc2  cmp        r4, r8
00302cc4  blt        #0x302c1c
00302cc6  movs       r3, #0
00302cc8  movs       r2, #0x1e
00302cca  adds       r1, r6, #2
00302ccc  add.w      r0, sp, #0xe
00302cd0  bl         #0x3021ee
00302cd4  mov.w      sl, #0
00302cd8  movs       r4, #0x11
00302cda  b          #0x302cfc
00302cdc  add        r0, sp, #8
00302cde  ldrh.w     r0, [r0, r4, lsl #1]
00302ce2  cbz        r0, #0x302cec
00302ce4  add.w      r0, sl, #1
00302ce8  and        sl, r0, #0xff
00302cec  add        r0, sp, #8
00302cee  ldrh.w     r0, [r0, r4, lsl #1]
00302cf2  cmp        r0, #0x2e
00302cf4  bne        #0x302cf8
00302cf6  b          #0x302d00
00302cf8  subs       r0, r4, #1
00302cfa  sxth       r4, r0
00302cfc  cmp        r4, #0
00302cfe  bge        #0x302cdc
00302d00  nop        
00302d02  cmp        r4, #0
00302d04  blt        #0x302d42
00302d06  cmp.w      sl, #4
00302d0a  bgt        #0x302d42
00302d0c  movs       r5, #0
00302d0e  b          #0x302d3c
00302d10  adds       r0, r4, #1
00302d12  add        r1, sp, #8
00302d14  ldrb.w     r0, [r1, r0, lsl #1]
00302d18  add        r1, sp, #4
00302d1a  strb       r0, [r1, r5]
00302d1c  add        r0, sp, #4
00302d1e  ldrb       r0, [r0, r5]
00302d20  cmp        r0, #0x61
00302d22  blt        #0x302d34
00302d24  add        r0, sp, #4
00302d26  ldrb       r0, [r0, r5]
00302d28  cmp        r0, #0x7a
00302d2a  bgt        #0x302d34
00302d2c  add        r0, sp, #4
00302d2e  ldrb       r0, [r0, r5]
00302d30  subs       r0, #0x20
00302d32  strb       r0, [r1, r5]
00302d34  adds       r0, r5, #1
00302d36  uxtb       r5, r0
00302d38  adds       r0, r4, #1
00302d3a  sxth       r4, r0
00302d3c  cmp        r5, #3
00302d3e  blt        #0x302d10
00302d40  b          #0x302d50
00302d42  movs       r0, #0x20
00302d44  strb.w     r0, [sp, #4]
00302d48  strb.w     r0, [sp, #5]
00302d4c  strb.w     r0, [sp, #6]
00302d50  add        r1, sp, #0x2c
00302d52  ldr        r0, [sp, #0x38]
00302d54  bl         #0x302202
00302d58  ldr        r0, [sp, #4]
00302d5a  b          #0x302c4c
00302d5c  cmp        r7, #0xb
00302d5e  movs       r0, r4
00302d60  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302d64  sub        sp, #0x14
00302d66  mov        sb, r0
00302d68  mov        r5, r2
00302d6a  mov        r7, r3
00302d6c  ldr.w      r4, [sb, #8]
00302d70  ldr        r1, [pc, #0x19c]
00302d72  ldr        r0, [sp, #0x18]
00302d74  cmp        r0, r1
00302d76  bne        #0x302d7e
00302d78  movs       r0, #0
00302d7a  ldr        r1, [pc, #0x198]
00302d7c  str        r0, [r1]
00302d7e  ldr        r0, [r5, #0x1c]
00302d80  lsrs       r0, r0, #9
00302d82  ldrh       r1, [r4, #0x10]
00302d84  udiv       r2, r0, r1
00302d88  mls        r1, r1, r2, r0
00302d8c  ldr        r0, [r5, #0x14]
00302d8e  subs       r0, r0, #2
00302d90  ldrh       r2, [r4, #0x10]
00302d92  mla        r0, r0, r2, r1
00302d96  str        r0, [sp, #0xc]
00302d98  ldr        r0, [sp, #0xc]
00302d9a  add        r0, r7
00302d9c  ldr        r1, [r4, #0x24]
00302d9e  cmp        r0, r1
00302da0  bls        #0x302daa
00302da2  movs       r0, #0
00302da4  add        sp, #0x24
00302da6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302daa  ldr        r1, [r4, #0x1c]
00302dac  ldr        r0, [sp, #0xc]
00302dae  add        r0, r1
00302db0  ldr        r1, [r4, #4]
00302db2  adds       r6, r0, r1
00302db4  ldr        r0, [pc, #0x160]
00302db6  ldr        r0, [r0]
00302db8  cmp        r6, r0
00302dba  blo        #0x302dc2
00302dbc  ldr        r0, [pc, #0x15c]
00302dbe  ldr        r0, [r0]
00302dc0  add        r6, r0
00302dc2  mov.w      r8, #0
00302dc6  mov        fp, r7
00302dc8  ldr        r0, [r5, #0x1c]
00302dca  lsrs       r0, r0, #9
00302dcc  ldrh       r1, [r4, #0x10]
00302dce  udiv       r2, r0, r1
00302dd2  mls        sl, r1, r2, r0
00302dd6  cmp.w      sl, #0
00302dda  beq        #0x302e18
00302ddc  add.w      r0, sl, r7
00302de0  ldrh       r1, [r4, #0x10]
00302de2  cmp        r0, r1
00302de4  bls        #0x302df2
00302de6  ldrh       r0, [r4, #0x10]
00302de8  sub.w      r8, r0, sl
00302dec  sub.w      fp, r7, r8
00302df0  b          #0x302df8
00302df2  mov        r8, r7
00302df4  mov.w      fp, #0
00302df8  movs       r3, #0
00302dfa  mov        r2, r8
00302dfc  str.w      sb, [sp]
00302e00  mov        r0, r6
00302e02  ldr.w      ip, [pc, #0x11c]
00302e06  ldr        r1, [sp, #0x18]
00302e08  ldr.w      ip, [ip]
00302e0c  blx        ip
00302e0e  cbz        r0, #0x302e18
00302e10  movs       r0, #2
00302e12  strb       r0, [r4, #1]
00302e14  movs       r0, #0
00302e16  b          #0x302da4
00302e18  ldrh       r0, [r4, #0x10]
00302e1a  udiv       r0, fp, r0
00302e1e  str        r0, [sp, #8]
00302e20  ldr        r0, [sp, #8]
00302e22  cbz        r0, #0x302e8e
00302e24  movs       r0, #0
00302e26  str        r0, [sp, #0x10]
00302e28  b          #0x302e86
00302e2a  ldr        r1, [r4, #0x1c]
00302e2c  ldr        r0, [r5, #0x14]
00302e2e  subs       r0, r0, #2
00302e30  ldrh       r2, [r4, #0x10]
00302e32  mla        r0, r0, r2, r1
00302e36  ldr        r1, [r4, #4]
00302e38  adds       r6, r0, r1
00302e3a  ldr        r0, [pc, #0xdc]
00302e3c  ldr        r0, [r0]
00302e3e  cmp        r6, r0
00302e40  blo        #0x302e48
00302e42  ldr        r0, [pc, #0xd8]
00302e44  ldr        r0, [r0]
00302e46  add        r6, r0
00302e48  str.w      sb, [sp]
00302e4c  ldrh       r2, [r4, #0x10]
00302e4e  ldr        r0, [sp, #0x10]
00302e50  mla        r0, r0, r2, r8
00302e54  ldr        r3, [sp, #0x18]
00302e56  add.w      r1, r3, r0, lsl #9
00302e5a  movs       r3, #0
00302e5c  mov        r0, r6
00302e5e  ldr.w      ip, [pc, #0xc0]
00302e62  ldr.w      ip, [ip]
00302e66  blx        ip
00302e68  str        r0, [sp, #4]
00302e6a  ldr        r0, [sp, #4]
00302e6c  cbz        r0, #0x302e76
00302e6e  movs       r0, #2
00302e70  strb       r0, [r4, #1]
00302e72  movs       r0, #0
00302e74  b          #0x302da4
00302e76  mov        r0, sb
00302e78  ldr        r1, [r5, #0x14]
00302e7a  bl         #0x302464
00302e7e  str        r0, [r5, #0x14]
00302e80  ldr        r0, [sp, #0x10]
00302e82  adds       r0, r0, #1
00302e84  str        r0, [sp, #0x10]
00302e86  ldr        r1, [sp, #8]
00302e88  ldr        r0, [sp, #0x10]
00302e8a  cmp        r0, r1
00302e8c  blo        #0x302e2a
00302e8e  ldrh       r0, [r4, #0x10]
00302e90  udiv       r1, fp, r0
00302e94  mls        fp, r0, r1, fp
00302e98  cmp.w      fp, #0
00302e9c  bne        #0x302ea2
00302e9e  movs       r0, #1
00302ea0  b          #0x302da4
00302ea2  add.w      r0, sl, r8
00302ea6  ldrh       r1, [r4, #0x10]
00302ea8  cmp        r0, r1
00302eaa  blo        #0x302ebe
00302eac  mov        r1, r5
00302eae  mov        r0, sb
00302eb0  bl         #0x302408
00302eb4  str        r0, [r5, #0x14]
00302eb6  ldr        r0, [r5, #0x14]
00302eb8  cbnz       r0, #0x302ebe
00302eba  movs       r0, #0
00302ebc  b          #0x302da4
00302ebe  ldr        r1, [r4, #0x1c]
00302ec0  ldr        r0, [r5, #0x14]
00302ec2  subs       r0, r0, #2
00302ec4  ldrh       r2, [r4, #0x10]
00302ec6  mla        r0, r0, r2, r1
00302eca  ldr        r1, [r4, #4]
00302ecc  adds       r6, r0, r1
00302ece  ldr        r0, [pc, #0x48]
00302ed0  ldr        r0, [r0]
00302ed2  cmp        r6, r0
00302ed4  blo        #0x302edc
00302ed6  ldr        r0, [pc, #0x44]
00302ed8  ldr        r0, [r0]
00302eda  add        r6, r0
00302edc  str.w      sb, [sp]
00302ee0  ldrh       r2, [r4, #0x10]
00302ee2  ldr        r0, [sp, #8]
00302ee4  mla        r0, r0, r2, r8
00302ee8  ldr        r2, [sp, #0x18]
00302eea  add.w      r1, r2, r0, lsl #9
00302eee  movs       r3, #0
00302ef0  mov        r2, fp
00302ef2  mov        r0, r6
00302ef4  ldr.w      ip, [pc, #0x28]
00302ef8  ldr.w      ip, [ip]
00302efc  blx        ip
00302efe  str        r0, [sp, #4]
00302f00  ldr        r0, [sp, #4]
00302f02  cbz        r0, #0x302f0c
00302f04  movs       r0, #2
00302f06  strb       r0, [r4, #1]
00302f08  movs       r0, #0
00302f0a  b          #0x302da4
00302f0c  movs       r0, #1
00302f0e  b          #0x302da4
00302f10  asrs       r0, r0, #0x10
00302f12  movs       r0, r4
00302f14  cmp        r7, #0
00302f16  movs       r0, r4
00302f18  asrs       r0, r2, #8
00302f1a  movs       r0, r4
00302f1c  asrs       r4, r2, #8
00302f1e  movs       r0, r4
00302f20  cmp        r7, #0x14
00302f22  movs       r0, r4
00302f24  push       {r4, r5, r6, r7, lr}
00302f26  mov        r4, r0
00302f28  mov        r7, r1
00302f2a  mov        r5, r3
00302f2c  movs       r3, #0
00302f2e  ldrh       r0, [r2]
00302f30  cbnz       r0, #0x302f36
00302f32  movs       r0, #0
00302f34  pop        {r4, r5, r6, r7, pc}
00302f36  movs       r1, #0
00302f38  b          #0x302f7c
00302f3a  lsl.w      r0, r5, r1
00302f3e  and        r0, r0, #0x80000000
00302f42  cbz        r0, #0x302f78
00302f44  adds       r0, r1, #1
00302f46  lsl.w      r0, r5, r0
00302f4a  and        r0, r0, #0x80000000
00302f4e  cbz        r0, #0x302f78
00302f50  adds       r0, r1, #1
00302f52  ldrb       r6, [r4, r0]
00302f54  ldrb       r0, [r4, r1]
00302f56  add.w      r0, r0, r6, lsl #8
00302f5a  sxth       r6, r0
00302f5c  cbnz       r6, #0x302f60
00302f5e  b          #0x302f80
00302f60  strh.w     r6, [r7, r3, lsl #1]
00302f64  adds       r0, r3, #1
00302f66  uxtb       r3, r0
00302f68  ldrh       r0, [r2]
00302f6a  subs       r0, r0, #1
00302f6c  strh       r0, [r2]
00302f6e  ldrh       r0, [r2]
00302f70  cbnz       r0, #0x302f74
00302f72  b          #0x302f80
00302f74  adds       r0, r1, #1
00302f76  uxtb       r1, r0
00302f78  adds       r0, r1, #1
00302f7a  uxtb       r1, r0
00302f7c  cmp        r1, #0x20
00302f7e  blt        #0x302f3a
00302f80  nop        
00302f82  mov        r0, r3
00302f84  b          #0x302f34
00302f86  movs       r0, r0
00302f88  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302f8c  sub        sp, #8
00302f8e  mov        r7, r0
00302f90  mov        fp, r1
00302f92  movs       r5, #0
00302f94  movs       r0, #0
00302f96  str        r0, [sp]
00302f98  ldr        r0, [sp, #0x10]
00302f9a  str        r0, [sp, #4]
00302f9c  ldrb       r0, [r7, #1]
00302f9e  cmp        r0, #2
00302fa0  bne        #0x302fae
00302fa2  mov.w      sl, #0x6e
00302fa6  movs       r4, #0xf
00302fa8  mvn        sb, #0xc0000000
00302fac  b          #0x302fb8
00302fae  mov.w      sl, #0x70
00302fb2  movs       r4, #0xd
00302fb4  ldr.w      sb, [pc, #0x90]
00302fb8  b          #0x303044
00302fba  mov        r1, sl
00302fbc  mov        r0, r7
00302fbe  bl         #0x302220
00302fc2  mov        r6, r0
00302fc4  cbnz       r6, #0x302fd2
00302fc6  mul        r0, r5, r4
00302fca  uxth       r0, r0
00302fcc  add        sp, #0x14
00302fce  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302fd2  ldrb       r0, [r7, #1]
00302fd4  cmp        r0, #2
00302fd6  beq        #0x302fe6
00302fd8  ldrb       r0, [r6, #0xb]
00302fda  cmp        r0, #0xf
00302fdc  beq        #0x302fe6
00302fde  mul        r0, r5, r4
00302fe2  uxth       r0, r0
00302fe4  b          #0x302fcc
00302fe6  ldrb       r0, [r7, #1]
00302fe8  cmp        r0, #2
00302fea  bne        #0x302ffe
00302fec  ldrb       r1, [r6]
00302fee  ldr        r0, [sp]
00302ff0  adds       r0, #0xc0
00302ff2  cmp        r1, r0
00302ff4  beq        #0x302ffe
00302ff6  mul        r0, r5, r4
00302ffa  uxth       r0, r0
00302ffc  b          #0x302fcc
00302ffe  ldrb       r0, [r7, #1]
00303000  cmp        r0, #2
00303002  bne        #0x303010
00303004  ldrb       r0, [r6]
00303006  cmp        r0, #0xc0
00303008  bne        #0x303010
0030300a  movs       r0, #1
0030300c  str        r0, [sp]
0030300e  b          #0x303044
00303010  mul        r0, r5, r4
00303014  add.w      r1, fp, r0, lsl #1
00303018  mov        r3, sb
0030301a  add        r2, sp, #4
0030301c  mov        r0, r6
0030301e  bl         #0x302f24
00303022  mov        r8, r0
00303024  cmp.w      r8, #0
00303028  bne        #0x303032
0030302a  mul        r0, r5, r4
0030302e  uxth       r0, r0
00303030  b          #0x302fcc
00303032  cmp        r8, r4
00303034  bne        #0x30303c
00303036  adds       r0, r5, #1
00303038  uxth       r5, r0
0030303a  b          #0x303044
0030303c  mla        r0, r5, r4, r8
00303040  uxth       r0, r0
00303042  b          #0x302fcc
00303044  b          #0x302fba
00303046  movs       r0, r0
00303048  .data      ; cfff
0030304a  ldrb       r3, [r4, #0x1f]
0030304c  push.w     {r4, r5, r6, r7, r8, lr}
00303050  mov        r8, r0
00303052  mov        r5, r1
00303054  mov        r6, r2
00303056  mov        r4, r5
00303058  movs       r7, #0
0030305a  b          #0x303070
0030305c  mov        r1, r4
0030305e  mov        r0, r8
00303060  bl         #0x302464
00303064  mov        r4, r0
00303066  cbnz       r4, #0x30306e
00303068  movs       r0, #0
0030306a  pop.w      {r4, r5, r6, r7, r8, pc}
0030306e  adds       r7, r7, #1
00303070  cmp        r7, r6
00303072  blo        #0x30305c
00303074  mov        r0, r4
00303076  b          #0x30306a
00303078  push.w     {r4, r5, r6, r7, r8, lr}
0030307c  mov        r7, r0
0030307e  mov        r5, r1
00303080  ldr.w      r8, [r7, #8]
00303084  ldrb.w     r1, [r8, #0x78]
00303088  add.w      r0, r8, #0x30
0030308c  ldr.w      r6, [r0, r1, lsl #3]
00303090  cmp        r6, r5
00303092  bne        #0x30309a
00303094  movs       r0, #0
00303096  pop.w      {r4, r5, r6, r7, r8, pc}
0030309a  b          #0x3030b6
0030309c  mov        r1, r6
0030309e  mov        r0, r7
003030a0  bl         #0x302464
003030a4  mov        r4, r0
003030a6  cbnz       r4, #0x3030ac
003030a8  movs       r0, #0
003030aa  b          #0x303096
003030ac  cmp        r4, r5
003030ae  bne        #0x3030b4
003030b0  mov        r0, r6
003030b2  b          #0x303096
003030b4  mov        r6, r4
003030b6  b          #0x30309c
003030b8  movw       ip, #0x549
003030bc  movt       ip, #0xa8c
003030c0  bx         ip
003030c2  movw       ip, #1
003030c6  movt       ip, #0x1282
003030ca  bx         ip
003030cc  movw       ip, #0x54b
003030d0  movt       ip, #0xa8c
003030d4  bx         ip
003030d6  movw       ip, #1
003030da  movt       ip, #0x1280
003030de  bx         ip
003030e0  movw       ip, #0x45
003030e4  movt       ip, #0x1284
003030e8  bx         ip
003030ea  movs       r0, r0
003030ec  lsls       r5, r6, #4
003030ee  asrs       r0, r0, #0xa
003030f0  asrs       r1, r3, #0x10
003030f2  movs       r0, r6
003030f4  lsls       r1, r4, #0x12
003030f6  lsrs       r4, r1, #0xa
003030f8  lsrs       r1, r4, #1
003030fa  lsrs       r0, r1, #0xa
003030fc  lsrs       r1, r3, #0xa
003030fe  lsrs       r0, r1, #0xa
00303100  lsls       r5, r1, #0x1c
00303102  lsrs       r6, r0, #0xa
00303104  lsrs       r5, r1, #0x20
00303106  lsrs       r0, r1, #0xa
00303108  lsls       r1, r5, #0x10
0030310a  lsrs       r0, r2, #0xa
0030310c  lsls       r5, r6, #0x12
0030310e  lsrs       r2, r0, #0xa
00303110  lsrs       r5, r5, #1
00303112  lsrs       r0, r2, #0xa
00303114  lsrs       r1, r0, #8
00303116  lsrs       r2, r0, #0xa
00303118  adds       r5, r4, r6
0030311a  movs       r0, r6
0030311c  adds       r1, r6, r0
0030311e  movs       r0, r6
00303120  asrs       r1, r5, #0x15
00303122  movs       r0, r6
00303124  lsls       r5, r1, #0x15
00303126  lsrs       r4, r0, #0xa
00303128  lsls       r5, r1, #0x1f
0030312a  lsrs       r4, r0, #0xa
0030312c  adds       r5, r0, r1
0030312e  movs       r0, r6
00303130  lsls       r5, r0, #0x11
00303132  lsrs       r2, r0, #0xa
00303134  lsls       r5, r0, #0x15
00303136  lsrs       r4, r0, #0xa
00303138  lsls       r1, r5, #0x10
0030313a  lsrs       r6, r0, #0xa
0030313c  lsls       r1, r7, #0x19
0030313e  lsrs       r2, r0, #0xa
00303140  lsls       r1, r0, #0x10
00303142  lsrs       r4, r0, #0xa
00303144  lsrs       r5, r7, #0x20
00303146  lsrs       r4, r0, #0xa
00303148  lsrs       r5, r6, #0xa
0030314a  lsrs       r0, r0, #0xa
0030314c  lsls       r5, r3, #0x12
0030314e  lsrs       r0, r0, #0xa
00303150  lsrs       r5, r2, #0x20
00303152  lsrs       r6, r1, #0xa
00303154  lsls       r1, r0, #0x10
00303156  lsrs       r2, r2, #0xa
00303158  lsls       r7, r6, #0x12
0030315a  lsrs       r2, r2, #0xa
0030315c  lsls       r5, r3, #0x12
0030315e  lsrs       r4, r2, #0xa
00303160  lsls       r5, r6, #0x12
00303162  lsrs       r4, r2, #0xa
00303164  lsls       r5, r2, #0x19
00303166  lsrs       r4, r2, #0xa
00303168  str        r5, [r1, r1]
0030316a  movs       r3, r6
0030316c  ldr        r5, [pc, #0x15c]
0030316e  lsls       r1, r0, #1
00303170  adcs       r7, r2
00303172  lsls       r6, r2, #1
00303174  adcs       r1, r0
00303176  lsls       r3, r0, #1
00303178  ldr        r4, [pc, #0x118]
0030317a  muls       r1, r0, r1
0030317c  str        r1, [r0, r1]
0030317e  lsls       r5, r0, #1
00303180  ldrsb      r1, [r0, r1]
00303182  lsls       r1, r1, #1
00303184  ldr        r4, [r2, r1]
00303186  lsls       r4, r2, #1
00303188  str        r2, [r1, r1]
0030318a  lsls       r7, r0, #1
0030318c  str        r2, [r1, r1]
0030318e  bxns       r8
00303190  ldr        r5, [pc, #0x108]
00303192  lsls       r0, r2, #1
00303194  ldr        r1, [pc, #0x11c]
00303196  lsls       r6, r0, #1
00303198  strh       r4, [r1, r1]
0030319a  lsls       r3, r0, #1
0030319c  strh       r1, [r0, r5]
0030319e  lsls       r6, r0, #1
003031a0  bxns       sb
003031a2  lsls       r7, r0, #1
003031a4  ldr        r5, [pc, #0x15c]
003031a6  lsls       r6, r2, #1
003031a8  ldr        r5, [pc, #0x104]
003031aa  lsls       r6, r2, #1
003031ac  adcs       r1, r0
003031ae  lsls       r0, r3, #1
003031b0  adcs       r1, r0
003031b2  movs       r0, r0
003031b4  str        r5, [r1, r1]
003031b6  movs       r1, r6
003031b8  str        r5, [r1, r1]
003031ba  movs       r2, r6
003031bc  adds       r4, #0x4d
003031be  lsls       r1, r0, #1
003031c0  ldr        r7, [pc, #0x140]
003031c2  lsls       r3, r2, #1
003031c4  muls       r1, r0, r1
003031c6  lsls       r4, r2, #1
003031c8  adds       r3, #0x4d
003031ca  lsls       r5, r2, #1
003031cc  cmp        r2, #0x2a
003031ce  movs       r0, r4
003031d0  cmp        r2, #0x2a
003031d2  movs       r0, r0
003031d4  cmp        r2, #0x2a
003031d6  movs       r0, r4
003031d8  cmp        r2, #0x2a
003031da  movs       r0, r0
003031dc  str        r2, [r5, #0x60]
003031de  movs       r0, r0
003031e0  str        r2, [r5, #0x40]
003031e2  movs       r0, r0
003031e4  movs       r0, r0
003031e6  movs       r0, r0
003031e8  movs       r0, r0
003031ea  movs       r0, r0
003031ec  movs       r0, r0
003031ee  movs       r0, r0
003031f0  movs       r0, r0
003031f2  movs       r0, r0
003031f4  movs       r0, r0
003031f6  movs       r0, r0
003031f8  movs       r0, r0
003031fa  movs       r0, r0
003031fc  movs       r0, r0
003031fe  movs       r0, r0
00303200  movs       r0, r0
00303202  movs       r0, r0
00303204  movs       r0, r0
00303206  movs       r0, r0
00303208  movs       r0, r0
0030320a  movs       r0, r0
0030320c  movs       r0, r0
0030320e  movs       r0, r0
00303210  movs       r0, r0
00303212  movs       r0, r0
00303214  movs       r0, r0
00303216  movs       r0, r0
00303218  movs       r0, r0
0030321a  movs       r0, r0
0030321c  movs       r0, r0
0030321e  movs       r0, r0
00303220  movs       r0, r0
00303222  movs       r0, r0
00303224  movs       r0, r0
00303226  movs       r0, r0
00303228  movs       r0, r0
0030322a  movs       r0, r0
0030322c  movs       r0, r0
0030322e  movs       r0, r0
00303230  movs       r0, r0
00303232  movs       r0, r0
00303234  movs       r0, r0
00303236  movs       r0, r0
00303238  movs       r0, r0
0030323a  movs       r0, r0
0030323c  movs       r0, r0
0030323e  movs       r0, r0
00303240  movs       r0, r0
00303242  movs       r0, r0
00303244  movs       r0, r0
00303246  movs       r0, r0
00303248  movs       r0, r0
0030324a  movs       r0, r0
0030324c  movs       r0, r0
0030324e  movs       r0, r0
00303250  movs       r0, r0
00303252  movs       r0, r0
00303254  movs       r0, r0
00303256  movs       r0, r0
00303258  movs       r0, r0
0030325a  movs       r0, r0
0030325c  movs       r0, r0
0030325e  movs       r0, r0
00303260  movs       r0, r0
00303262  movs       r0, r0
00303264  movs       r0, r0
00303266  movs       r0, r0
00303268  movs       r0, r0
0030326a  movs       r0, r0
0030326c  movs       r0, r0
0030326e  movs       r0, r0
00303270  movs       r0, r0
00303272  movs       r0, r0
00303274  movs       r0, r0
00303276  movs       r0, r0
00303278  movs       r0, r0
0030327a  movs       r0, r0
0030327c  movs       r0, r0
0030327e  movs       r0, r0
00303280  movs       r0, r0
00303282  movs       r0, r0
00303284  movs       r0, r0
00303286  movs       r0, r0
00303288  movs       r0, r0
0030328a  movs       r0, r0
0030328c  movs       r0, r0
0030328e  movs       r0, r0
00303290  movs       r0, r0
00303292  movs       r0, r0
00303294  movs       r0, r0
00303296  movs       r0, r0
00303298  movs       r0, r0
0030329a  movs       r0, r0
0030329c  movs       r0, r0
0030329e  movs       r0, r0
003032a0  movs       r0, r0
003032a2  movs       r0, r0
003032a4  movs       r0, r0
003032a6  movs       r0, r0
003032a8  movs       r0, r0
003032aa  movs       r0, r0
003032ac  movs       r0, r0
003032ae  movs       r0, r0
003032b0  movs       r0, r0
003032b2  movs       r0, r0
003032b4  movs       r0, r0
003032b6  movs       r0, r0
003032b8  movs       r0, r0
003032ba  movs       r0, r0
003032bc  movs       r0, r0
003032be  movs       r0, r0
003032c0  movs       r0, r0
003032c2  movs       r0, r0
003032c4  movs       r0, r0
003032c6  movs       r0, r0
003032c8  movs       r0, r0
003032ca  movs       r0, r0
003032cc  movs       r0, r0
003032ce  movs       r0, r0
003032d0  movs       r0, r0
003032d2  movs       r0, r0
003032d4  movs       r0, r0
003032d6  movs       r0, r0
003032d8  movs       r0, r0
003032da  movs       r0, r0
003032dc  movs       r0, r0
003032de  movs       r0, r0
003032e0  movs       r0, r0
003032e2  movs       r0, r0
003032e4  movs       r0, r0
003032e6  movs       r0, r0
003032e8  movs       r0, r0
003032ea  movs       r0, r0
003032ec  movs       r0, r0
003032ee  movs       r0, r0
003032f0  movs       r0, r0
003032f2  movs       r0, r0
003032f4  movs       r0, r0
003032f6  movs       r0, r0
003032f8  movs       r0, r0
003032fa  movs       r0, r0
003032fc  movs       r0, r0
003032fe  movs       r0, r0
00303300  movs       r0, r0
00303302  movs       r0, r0
00303304  movs       r0, r0
00303306  movs       r0, r0
00303308  movs       r0, r0
0030330a  movs       r0, r0
0030330c  movs       r0, r0
0030330e  movs       r0, r0
00303310  movs       r0, r0
00303312  movs       r0, r0
00303314  movs       r0, r0
00303316  movs       r0, r0
00303318  movs       r0, r0
0030331a  movs       r0, r0
0030331c  movs       r0, r0
0030331e  movs       r0, r0
00303320  movs       r0, r0
00303322  movs       r0, r0
00303324  movs       r0, r0
00303326  movs       r0, r0
00303328  movs       r0, r0
0030332a  movs       r0, r0
0030332c  movs       r0, r0
0030332e  movs       r0, r0
00303330  movs       r0, r0
00303332  movs       r0, r0
00303334  movs       r0, r0
00303336  movs       r0, r0
00303338  movs       r0, r0
0030333a  movs       r0, r0
0030333c  movs       r0, r0
0030333e  movs       r0, r0
00303340  movs       r0, r0
00303342  movs       r0, r0
00303344  movs       r0, r0
00303346  movs       r0, r0
00303348  movs       r0, r0
0030334a  movs       r0, r0
0030334c  movs       r0, r0
0030334e  movs       r0, r0
00303350  movs       r0, r0
00303352  movs       r0, r0
00303354  movs       r0, r0
00303356  movs       r0, r0
00303358  movs       r0, r0
0030335a  movs       r0, r0
0030335c  movs       r0, r0
0030335e  movs       r0, r0
00303360  movs       r0, r0
00303362  movs       r0, r0
00303364  movs       r0, r0
00303366  movs       r0, r0
00303368  movs       r0, r0
0030336a  movs       r0, r0
0030336c  movs       r0, r0
0030336e  movs       r0, r0
00303370  movs       r0, r0
00303372  movs       r0, r0
00303374  movs       r0, r0
00303376  movs       r0, r0
00303378  movs       r0, r0
0030337a  movs       r0, r0
0030337c  movs       r0, r0
0030337e  movs       r0, r0
00303380  movs       r0, r0
00303382  movs       r0, r0
00303384  movs       r0, r0
00303386  movs       r0, r0
00303388  movs       r0, r0
0030338a  movs       r0, r0
0030338c  movs       r0, r0
0030338e  movs       r0, r0
00303390  movs       r0, r0
00303392  movs       r0, r0
00303394  movs       r0, r0
00303396  movs       r0, r0
00303398  movs       r0, r0
0030339a  movs       r0, r0
0030339c  movs       r0, r0
0030339e  movs       r0, r0
003033a0  movs       r0, r0
003033a2  movs       r0, r0
003033a4  movs       r0, r0
003033a6  movs       r0, r0
003033a8  movs       r0, r0
003033aa  movs       r0, r0
003033ac  movs       r0, r0
003033ae  movs       r0, r0
003033b0  movs       r0, r0
003033b2  movs       r0, r0
003033b4  movs       r0, r0
003033b6  movs       r0, r0
003033b8  movs       r0, r0
003033ba  movs       r0, r0
003033bc  movs       r0, r0
003033be  movs       r0, r0
003033c0  movs       r0, r0
003033c2  movs       r0, r0
003033c4  movs       r0, r0
003033c6  movs       r0, r0
003033c8  movs       r0, r0
003033ca  movs       r0, r0
003033cc  movs       r0, r0
003033ce  movs       r0, r0
003033d0  movs       r0, r0
003033d2  movs       r0, r0
003033d4  movs       r0, r0
003033d6  movs       r0, r0
003033d8  movs       r0, r0
003033da  movs       r0, r0
003033dc  movs       r0, r0
003033de  movs       r0, r0
003033e0  movs       r0, r0
003033e2  movs       r0, r0
003033e4  movs       r0, r0
003033e6  movs       r0, r0
