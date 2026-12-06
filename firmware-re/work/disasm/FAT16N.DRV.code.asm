; FAT16N.DRV  code seg file=0x800..0x2a6c runtime=0x301200..0x30346c mode=arm32 insns=3746 skipped=2
; export=0x302f74 init=0xa0004e9 exit=0xa0004d9 data=0x202f00..0x202f44 extra(file off,size)=0x3800,0x4c00
00301200  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00301204  mov        r5, r1
00301206  sub        sp, #0x20
00301208  mov        r6, r0
0030120a  mov        r1, r2
0030120c  ldr        r4, [r6, #8]
0030120e  mov.w      r8, #0
00301212  strb.w     r8, [r4, #1]
00301216  movs       r7, #7
00301218  cmp        r5, #0x2f
0030121a  beq        #0x3012ae
0030121c  cmp        r5, #0x3a
0030121e  beq        #0x301234
00301220  cmp        r5, #0x5c
00301222  beq        #0x30123a
00301224  cmp        r5, #0x7c
00301226  beq        #0x30124c
00301228  movs       r0, #0x15
0030122a  strb       r0, [r4, #1]
0030122c  ldrb       r0, [r4, #1]
0030122e  cmp        r0, #0
00301230  beq        #0x301326
00301232  b          #0x3013b4
00301234  strb.w     r8, [r4, #0x78]
00301238  b          #0x30122c
0030123a  ldrb.w     r0, [r4, #0x78]
0030123e  cbz        r0, #0x301248
00301240  subs       r0, r0, #1
00301242  strb.w     r0, [r4, #0x78]
00301246  b          #0x30122c
00301248  strb       r7, [r4, #1]
0030124a  b          #0x30122c
0030124c  ldrb.w     r0, [r4, #0x78]
00301250  cbz        r0, #0x3012aa
00301252  subs       r0, r0, #1
00301254  uxtb       r0, r0
00301256  strb.w     r0, [r4, #0x78]
0030125a  add.w      r0, r4, r0, lsl #3
0030125e  ldrh       r2, [r4, #0x10]
00301260  ldr        r1, [r0, #0x34]
00301262  lsls       r2, r2, #9
00301264  udiv       r2, r1, r2
00301268  ldr        r1, [r0, #0x30]
0030126a  mov        r0, r6
0030126c  bl         #0x30241c
00301270  cbz        r0, #0x3012a0
00301272  str        r0, [r4, #0x7c]
00301274  ldrb.w     r0, [r4, #0x78]
00301278  ldrh       r1, [r4, #0x10]
0030127a  add.w      r0, r4, r0, lsl #3
0030127e  lsls       r1, r1, #9
00301280  ldr        r0, [r0, #0x34]
00301282  udiv       r2, r0, r1
00301286  mls        r0, r1, r2, r0
0030128a  str.w      r0, [r4, #0x80]
0030128e  movs       r0, #0x6e
00301290  strb.w     r0, [r4, #0x85]
00301294  strb.w     r8, [r4, #0x84]
00301298  movs       r0, #1
0030129a  add        sp, #0x20
0030129c  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003012a0  ldrb       r0, [r4, #1]
003012a2  cbnz       r0, #0x3012a6
003012a4  strb       r7, [r4, #1]
003012a6  movs       r0, #0
003012a8  b          #0x30129a
003012aa  strb       r7, [r4, #1]
003012ac  b          #0x30122c
003012ae  ldrb.w     r0, [r4, #0x78]
003012b2  cmp        r0, #8
003012b4  bhs        #0x301382
003012b6  mov.w      sb, #9
003012ba  cbz        r1, #0x3012d8
003012bc  movs       r3, #0x10
003012be  mov        r2, sp
003012c0  mov        r0, r6
003012c2  bl         #0x302f24
003012c6  mov        r7, r0
003012c8  movs       r2, #0
003012ca  movs       r3, #0x2d
003012cc  mov        r1, r2
003012ce  mov        r0, r2
003012d0  bl         #0x30204c
003012d4  mov        sl, r0
003012d6  b          #0x3012f6
003012d8  ldrb.w     r0, [r4, #0x85]
003012dc  cmp        r0, #0x69
003012de  beq        #0x301328
003012e0  movs       r2, #0
003012e2  movs       r3, #0x2d
003012e4  mov        r1, r2
003012e6  mov        r0, r2
003012e8  bl         #0x30204c
003012ec  mov        sl, r0
003012ee  mov        r0, r6
003012f0  bl         #0x302360
003012f4  mov        r7, r0
003012f6  cbz        r7, #0x301330
003012f8  ldrb       r1, [r6, #1]
003012fa  mov        r0, r7
003012fc  bl         #0x3029aa
00301300  lsls       r0, r0, #0x1b
00301302  bpl        #0x301370
00301304  ldrb.w     r0, [r4, #0x78]
00301308  adds       r0, r0, #1
0030130a  uxtb       r0, r0
0030130c  strb.w     r0, [r4, #0x78]
00301310  ldrb       r1, [r6, #1]
00301312  cmp        r1, #2
00301314  beq        #0x301344
00301316  ldrh       r1, [r7, #0x1a]
00301318  ldrh       r2, [r7, #0x14]
0030131a  add.w      r0, r4, r0, lsl #3
0030131e  add.w      r1, r1, r2, lsl #16
00301322  str        r1, [r0, #0x30]
00301324  b          #0x301374
00301326  b          #0x301386
00301328  strb.w     sb, [r4, #1]
0030132c  movs       r0, #0
0030132e  b          #0x30129a
00301330  strb.w     sb, [r4, #1]
00301334  movs       r2, #0
00301336  movs       r3, #0x2e
00301338  mov        r1, r2
0030133a  mov        r0, sl
0030133c  bl         #0x30204c
00301340  movs       r0, #0
00301342  b          #0x30129a
00301344  movs       r1, #0x6e
00301346  mov        r0, r6
00301348  bl         #0x302094
0030134c  cbz        r0, #0x30135c
0030134e  ldrb.w     r1, [r4, #0x78]
00301352  ldr        r0, [r0, #0x14]
00301354  add.w      r1, r4, r1, lsl #3
00301358  str        r0, [r1, #0x30]
0030135a  b          #0x301374
0030135c  strb.w     sb, [r4, #1]
00301360  movs       r2, #0
00301362  movs       r3, #0x2e
00301364  mov        r1, r2
00301366  mov        r0, sl
00301368  bl         #0x30204c
0030136c  movs       r0, #0
0030136e  b          #0x30129a
00301370  movs       r0, #0x14
00301372  strb       r0, [r4, #1]
00301374  movs       r2, #0
00301376  movs       r3, #0x2e
00301378  mov        r1, r2
0030137a  mov        r0, sl
0030137c  bl         #0x30204c
00301380  b          #0x30122c
00301382  strb       r7, [r4, #1]
00301384  b          #0x30122c
00301386  cmp        r5, #0x7c
00301388  beq        #0x3013b4
0030138a  ldrb.w     r0, [r4, #0x78]
0030138e  add.w      r0, r4, r0, lsl #3
00301392  str.w      r8, [r0, #0x34]
00301396  movs       r0, #0xe0
00301398  adds       r4, #0x78
0030139a  strb       r0, [r4, #0xc]
0030139c  movs       r0, #0x69
0030139e  strb       r0, [r4, #0xd]
003013a0  str.w      r8, [r4, #8]
003013a4  ldrb       r0, [r4], #-0x78
003013a8  add.w      r0, r4, r0, lsl #3
003013ac  ldr        r0, [r0, #0x30]
003013ae  str        r0, [r4, #0x7c]
003013b0  movs       r0, #1
003013b2  b          #0x30129a
003013b4  movs       r0, #0
003013b6  b          #0x30129a
003013b8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
003013bc  mov        r6, r0
003013be  mov        sb, r2
003013c0  mov        sl, r3
003013c2  ldr        r4, [r6, #8]
003013c4  movs       r5, #0
003013c6  strb       r5, [r4, #1]
003013c8  subs       r1, #0x80
003013ca  movs       r7, #7
003013cc  cmp        r1, #5
003013ce  bhs        #0x301450
003013d0  tbb        [pc, r1]
003013d4  subs       r3, r0, r4
003013d6  movs       r6, #0xd
003013d8  movs       r0, r6
003013da  ldrb.w     r0, [r4, #0x85]
003013de  cmp        r0, #0x70
003013e0  beq        #0x3013e6
003013e2  movs       r5, #0x6e
003013e4  b          #0x3014c8
003013e6  strb       r7, [r4, #1]
003013e8  movs       r0, #0
003013ea  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
003013ee  ldrb.w     r0, [r4, #0x78]
003013f2  add.w      r0, r4, r0, lsl #3
003013f6  ldr        r1, [r0, #0x30]
003013f8  str        r1, [r4, #0x7c]
003013fa  str.w      r5, [r4, #0x80]
003013fe  str        r5, [r0, #0x34]
00301400  movs       r0, #0xe0
00301402  strb.w     r0, [r4, #0x84]
00301406  movs       r5, #0x6e
00301408  b          #0x3014c8
0030140a  ldrb.w     r0, [r4, #0x78]
0030140e  add.w      r0, r4, r0, lsl #3
00301412  ldr        r0, [r0, #0x34]
00301414  cbz        r0, #0x30141a
00301416  movs       r5, #0x70
00301418  b          #0x3014c8
0030141a  strb       r7, [r4, #1]
0030141c  movs       r0, #0
0030141e  b          #0x3013ea
00301420  mov        r0, r6
00301422  bl         #0x3029b8
00301426  cbz        r0, #0x301430
00301428  strb.w     r5, [r4, #0x84]
0030142c  movs       r5, #0x70
0030142e  b          #0x3014c8
00301430  movs       r0, #0
00301432  b          #0x3013ea
00301434  movs       r3, #0
00301436  movs       r2, #0x7c
00301438  mov        r1, sb
0030143a  ldr        r0, [pc, #0xa8]
0030143c  bl         #0x302062
00301440  movs       r2, #0
00301442  movs       r3, #0xb
00301444  mov        r1, r2
00301446  adr        r0, #0xa0
00301448  bl         #0x302062
0030144c  movs       r0, #0
0030144e  b          #0x3013ea
00301450  movs       r0, #0x15
00301452  strb       r0, [r4, #1]
00301454  movs       r0, #0
00301456  b          #0x3013ea
00301458  movs       r0, #9
0030145a  strb       r0, [r4, #1]
0030145c  movs       r2, #0
0030145e  movs       r3, #0x2e
00301460  mov        r1, r2
00301462  mov        r0, r8
00301464  bl         #0x30204c
00301468  b          #0x3014b8
0030146a  ldrb       r1, [r0]
0030146c  cbnz       r1, #0x301472
0030146e  cmp        r5, #0x6e
00301470  beq        #0x3014a4
00301472  ldrb       r2, [r6, #1]
00301474  movs       r1, #0
00301476  bl         #0x302388
0030147a  cbz        r0, #0x3014bc
0030147c  mov        r2, sl
0030147e  mov        r1, sb
00301480  mov        r0, r6
00301482  bl         #0x301c6c
00301486  mov        fp, r0
00301488  cmp.w      fp, #0
0030148c  beq        #0x3014bc
0030148e  movs       r0, #0x6e
00301490  strb.w     r0, [r4, #0x85]
00301494  movs       r2, #0
00301496  movs       r3, #0x2e
00301498  mov        r1, r2
0030149a  mov        r0, r8
0030149c  bl         #0x30204c
003014a0  mov        r0, fp
003014a2  b          #0x3013ea
003014a4  movs       r0, #0x70
003014a6  strb.w     r0, [r4, #0x85]
003014aa  strb       r7, [r4, #1]
003014ac  movs       r2, #0
003014ae  movs       r3, #0x2e
003014b0  mov        r1, r2
003014b2  mov        r0, r8
003014b4  bl         #0x30204c
003014b8  movs       r0, #0
003014ba  b          #0x3013ea
003014bc  movs       r2, #0
003014be  movs       r3, #0x2e
003014c0  mov        r1, r2
003014c2  mov        r0, r8
003014c4  bl         #0x30204c
003014c8  movs       r2, #0
003014ca  movs       r3, #0x2d
003014cc  mov        r1, r2
003014ce  mov        r0, r2
003014d0  bl         #0x30204c
003014d4  mov        r8, r0
003014d6  mov        r1, r5
003014d8  mov        r0, r6
003014da  bl         #0x302094
003014de  cmp        r0, #0
003014e0  bne        #0x30146a
003014e2  b          #0x301458
003014e4  cmp        r7, #0xf0
003014e6  movs       r0, r6
003014e8  ldr        r2, [r6, #0x74]
003014ea  ldrsh      r5, [r5, r5]
003014ec  ldrb       r5, [r4, #1]
003014ee  ldrsh      r4, [r6, r5]
003014f0  str        r6, [r5, #0x14]
003014f2  str        r5, [r5, #0x54]
003014f4  movs       r2, r1
003014f6  movs       r0, r0
003014f8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
003014fc  mov        sl, r0
003014fe  mov        sb, r1
00301500  mov        r4, r3
00301502  ldr.w      r8, [sl, #8]
00301506  movs       r0, #0
00301508  strb.w     r0, [r8, #1]
0030150c  movs       r5, #0
0030150e  ldr        r0, [r4, #0x1c]
00301510  ldr        r1, [r4, #8]
00301512  adds       r3, r0, r2
00301514  cmp        r3, r1
00301516  bls        #0x30151a
00301518  subs       r2, r1, r0
0030151a  mov        r7, r2
0030151c  ldrh       r0, [r4, #0x18]
0030151e  ubfx       r6, r0, #0, #9
00301522  cbz        r6, #0x301586
00301524  adds       r0, r6, r2
00301526  cmp.w      r0, #0x200
0030152a  bls        #0x301534
0030152c  rsb.w      r5, r6, #0x200
00301530  subs       r7, r2, r5
00301532  b          #0x301538
00301534  mov        r5, r2
00301536  movs       r7, #0
00301538  movs       r2, #0
0030153a  movs       r3, #0x2d
0030153c  mov        r1, r2
0030153e  mov        r0, r2
00301540  bl         #0x30204c
00301544  mov        fp, r0
00301546  movs       r3, #1
00301548  mov        r2, r4
0030154a  ldr        r1, [pc, #0x134]
0030154c  mov        r0, sl
0030154e  bl         #0x301d18
00301552  cbz        r0, #0x301588
00301554  ldr        r0, [pc, #0x128]
00301556  movs       r3, #0
00301558  adds       r1, r0, r6
0030155a  mov        r2, r5
0030155c  mov        r0, sb
0030155e  bl         #0x302062
00301562  movs       r2, #0
00301564  movs       r3, #0x2e
00301566  mov        r1, r2
00301568  mov        r0, fp
0030156a  bl         #0x30204c
0030156e  ldr        r0, [r4, #0x1c]
00301570  add        r0, r5
00301572  str        r0, [r4, #0x1c]
00301574  ldrh.w     r1, [r8, #0x10]
00301578  lsls       r1, r1, #9
0030157a  udiv       r2, r0, r1
0030157e  mls        r0, r1, r2, r0
00301582  str        r0, [r4, #0x18]
00301584  cbz        r0, #0x30159a
00301586  b          #0x3015a4
00301588  movs       r2, #0
0030158a  movs       r3, #0x2e
0030158c  mov        r1, r2
0030158e  mov        r0, fp
00301590  bl         #0x30204c
00301594  movs       r0, #0
00301596  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0030159a  mov        r1, r4
0030159c  mov        r0, sl
0030159e  bl         #0x302178
003015a2  str        r0, [r4, #0x14]
003015a4  cbz        r7, #0x3015d8
003015a6  ubfx       r6, r7, #9, #8
003015aa  cbz        r6, #0x3015ea
003015ac  add.w      r1, sb, r5
003015b0  mov        r3, r6
003015b2  mov        r2, r4
003015b4  mov        r0, sl
003015b6  bl         #0x301d18
003015ba  cbz        r0, #0x3015dc
003015bc  ldr        r0, [r4, #0x1c]
003015be  add.w      r0, r0, r6, lsl #9
003015c2  str        r0, [r4, #0x1c]
003015c4  ldrh.w     r1, [r8, #0x10]
003015c8  lsls       r1, r1, #9
003015ca  udiv       r2, r0, r1
003015ce  mls        r0, r1, r2, r0
003015d2  str        r0, [r4, #0x18]
003015d4  cbz        r0, #0x3015e0
003015d6  b          #0x3015ea
003015d8  mov        r0, r5
003015da  b          #0x301596
003015dc  movs       r0, #0
003015de  b          #0x301596
003015e0  mov        r1, r4
003015e2  mov        r0, sl
003015e4  bl         #0x302178
003015e8  str        r0, [r4, #0x14]
003015ea  ubfx       r7, r7, #0, #9
003015ee  cbz        r7, #0x301654
003015f0  movs       r2, #0
003015f2  movs       r3, #0x2d
003015f4  mov        r1, r2
003015f6  mov        r0, r2
003015f8  bl         #0x30204c
003015fc  mov        fp, r0
003015fe  movs       r3, #1
00301600  mov        r2, r4
00301602  ldr        r1, [pc, #0x7c]
00301604  mov        r0, sl
00301606  bl         #0x301d18
0030160a  cbz        r0, #0x30165c
0030160c  add.w      r0, sb, r5
00301610  add.w      r0, r0, r6, lsl #9
00301614  movs       r3, #0
00301616  mov        r2, r7
00301618  ldr        r1, [pc, #0x64]
0030161a  bl         #0x302062
0030161e  movs       r2, #0
00301620  movs       r3, #0x2e
00301622  mov        r1, r2
00301624  mov        r0, fp
00301626  bl         #0x30204c
0030162a  ldr        r0, [r4, #0x1c]
0030162c  add        r0, r7
0030162e  str        r0, [r4, #0x1c]
00301630  ldrh.w     r1, [r8, #0x10]
00301634  lsls       r1, r1, #9
00301636  udiv       r2, r0, r1
0030163a  mls        r1, r1, r2, r0
0030163e  str        r1, [r4, #0x18]
00301640  ldrh.w     r1, [r8, #0x10]
00301644  lsls       r1, r1, #9
00301646  udiv       r2, r0, r1
0030164a  mls        r0, r1, r2, r0
0030164e  str        r0, [r4, #0x18]
00301650  cbz        r0, #0x30166c
00301652  b          #0x301676
00301654  b          #0x301656
00301656  add.w      r0, r5, r6, lsl #9
0030165a  b          #0x301596
0030165c  movs       r2, #0
0030165e  movs       r3, #0x2e
00301660  mov        r1, r2
00301662  mov        r0, fp
00301664  bl         #0x30204c
00301668  movs       r0, #0
0030166a  b          #0x301596
0030166c  mov        r1, r4
0030166e  mov        r0, sl
00301670  bl         #0x302178
00301674  str        r0, [r4, #0x14]
00301676  add.w      r0, r5, r6, lsl #9
0030167a  add        r0, r7
0030167c  b          #0x301596
0030167e  movs       r0, r0
00301680  asrs       r0, r2, #0xf
00301682  movs       r0, r4
00301684  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00301688  mov        r8, r0
0030168a  mov        r4, r3
0030168c  ldr.w      r5, [r8, #8]
00301690  movs       r0, #0
00301692  strb       r0, [r5, #1]
00301694  movs       r0, #0x19
00301696  cmp        r2, #0
00301698  beq        #0x3016aa
0030169a  cmp        r2, #1
0030169c  beq        #0x3016b8
0030169e  cmp        r2, #2
003016a0  beq        #0x3016d0
003016a2  strb       r0, [r5, #1]
003016a4  movs       r0, #0
003016a6  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003016aa  cmp        r1, #0
003016ac  bge        #0x3016b4
003016ae  strb       r0, [r5, #1]
003016b0  movs       r0, #0
003016b2  b          #0x3016a6
003016b4  mov        r6, r1
003016b6  b          #0x3016de
003016b8  cmp        r1, #0
003016ba  bgt        #0x3016ca
003016bc  ldr        r2, [r4, #0x1c]
003016be  rsbs       r3, r1, #0
003016c0  cmp        r2, r3
003016c2  bhs        #0x3016ca
003016c4  strb       r0, [r5, #1]
003016c6  movs       r0, #0
003016c8  b          #0x3016a6
003016ca  ldr        r0, [r4, #0x1c]
003016cc  adds       r6, r0, r1
003016ce  b          #0x3016de
003016d0  cmp        r1, #0
003016d2  ble        #0x3016da
003016d4  strb       r0, [r5, #1]
003016d6  movs       r0, #0
003016d8  b          #0x3016a6
003016da  ldr        r0, [r4, #8]
003016dc  adds       r6, r0, r1
003016de  ldr        r0, [r4, #8]
003016e0  cmp        r0, r6
003016e2  bhs        #0x3016ec
003016e4  movs       r0, #6
003016e6  strb       r0, [r5, #1]
003016e8  movs       r0, #0
003016ea  b          #0x3016a6
003016ec  ldrh       r0, [r5, #0x10]
003016ee  lsls       r0, r0, #9
003016f0  udiv       r7, r6, r0
003016f4  ldr        r0, [r4, #4]
003016f6  str        r0, [r4, #0x14]
003016f8  ldr        r0, [r4, #0x24]
003016fa  cbz        r0, #0x301742
003016fc  ldrb       r1, [r4]
003016fe  mov.w      sl, #1
00301702  and        r1, r1, #0x7f
00301706  cmp        r1, #1
00301708  bne        #0x301712
0030170a  str.w      sl, [r0, #8]
0030170e  strb.w     sl, [r0, #0xd]
00301712  ldrb       r0, [r4]
00301714  and        r0, r0, #0x7f
00301718  cmp        r0, #2
0030171a  bne        #0x301752
0030171c  ldr.w      sb, [r4, #0x24]
00301720  mov        r1, r4
00301722  mov        r0, r8
00301724  bl         #0x302f2e
00301728  ldr.w      r0, [sb]
0030172c  cbz        r0, #0x301734
0030172e  str.w      sl, [sb, #4]
00301732  b          #0x301752
00301734  ldrh       r0, [r5, #0x10]
00301736  add.w      r1, r6, r0, lsl #9
0030173a  subs       r1, r1, #1
0030173c  lsls       r0, r0, #9
0030173e  udiv       r7, r1, r0
00301742  b          #0x301752
00301744  mov        r1, r4
00301746  mov        r0, r8
00301748  bl         #0x302178
0030174c  cbz        r0, #0x30176a
0030174e  str        r0, [r4, #0x14]
00301750  subs       r7, r7, #1
00301752  cmp        r7, #0
00301754  bne        #0x301744
00301756  ldrh       r0, [r5, #0x10]
00301758  lsls       r0, r0, #9
0030175a  udiv       r1, r6, r0
0030175e  mls        r0, r0, r1, r6
00301762  str        r0, [r4, #0x18]
00301764  str        r6, [r4, #0x1c]
00301766  movs       r0, #1
00301768  b          #0x3016a6
0030176a  ldrb       r0, [r5, #1]
0030176c  cmp        r0, #0
0030176e  beq        #0x301756
00301770  movs       r0, #0
00301772  b          #0x3016a6
00301774  ldr        r0, [r0, #8]
00301776  movs       r3, #0
00301778  strb       r3, [r0, #1]
0030177a  ldr        r0, [r2, #0x1c]
0030177c  str        r0, [r1]
0030177e  movs       r0, #1
00301780  bx         lr
00301782  ldr        r0, [r0, #8]
00301784  ldrb       r0, [r0, #1]
00301786  bx         lr
00301788  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0030178c  mov        r7, r0
0030178e  mov        r5, r1
00301790  mov        r6, r2
00301792  ldr        r4, [r7, #8]
00301794  mov.w      r8, #0
00301798  strb.w     r8, [r4, #1]
0030179c  ldrb.w     r0, [r4, #0x85]
003017a0  cmp        r0, #0x69
003017a2  beq        #0x30183e
003017a4  cmp        r6, #1
003017a6  beq        #0x30183e
003017a8  cmp        r6, #2
003017aa  beq        #0x30183e
003017ac  movs       r2, #0
003017ae  movs       r3, #0x2d
003017b0  mov        r1, r2
003017b2  mov        r0, r2
003017b4  bl         #0x30204c
003017b8  str        r0, [sp, #0xc]
003017ba  mov        r0, r7
003017bc  bl         #0x302360
003017c0  mov        r1, r0
003017c2  cbz        r1, #0x30183a
003017c4  cbz        r6, #0x30183c
003017c6  ldr.w      sl, [r4, #0x7c]
003017ca  ldr.w      sb, [r4, #0x80]
003017ce  ldrb.w     r0, [r4, #0x78]
003017d2  add.w      r0, r4, r0, lsl #3
003017d6  ldr.w      fp, [r0, #0x34]
003017da  ldrb       r0, [r7, #1]
003017dc  cmp        r0, #2
003017de  beq        #0x3017ea
003017e0  movs       r3, #0
003017e2  movs       r2, #0xb
003017e4  mov        r0, sp
003017e6  bl         #0x302062
003017ea  subs       r6, r6, #2
003017ec  uxth       r2, r6
003017ee  adds       r1, r5, #2
003017f0  mov        r0, r7
003017f2  bl         #0x302f38
003017f6  mov        r6, r0
003017f8  str.w      sl, [r4, #0x7c]
003017fc  str.w      sb, [r4, #0x80]
00301800  ldrb.w     r0, [r4, #0x78]
00301804  add.w      r0, r4, r0, lsl #3
00301808  str.w      fp, [r0, #0x34]
0030180c  movs       r0, r6
0030180e  beq        #0x30188e
00301810  add.w      r0, r5, r6, lsl #1
00301814  strb.w     r8, [r0, #2]
00301818  strb.w     r8, [r0, #3]
0030181c  movs       r0, #0xff
0030181e  strb       r0, [r5]
00301820  movs       r0, #0xfe
00301822  strb       r0, [r5, #1]
00301824  movs       r2, #0
00301826  movs       r3, #0x2e
00301828  mov        r1, r2
0030182a  ldr        r0, [sp, #0xc]
0030182c  bl         #0x30204c
00301830  adds       r6, r6, #2
00301832  uxth       r0, r6
00301834  add        sp, #0x10
00301836  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0030183a  b          #0x301846
0030183c  b          #0x301856
0030183e  movs       r0, #0x19
00301840  strb       r0, [r4, #1]
00301842  movs       r0, #0
00301844  b          #0x301834
00301846  movs       r2, #0
00301848  movs       r3, #0x2e
0030184a  mov        r1, r2
0030184c  ldr        r0, [sp, #0xc]
0030184e  bl         #0x30204c
00301852  movs       r0, #0
00301854  b          #0x301834
00301856  ldrb       r0, [r7, #1]
00301858  cmp        r0, #2
0030185a  beq        #0x301880
0030185c  ldrb       r0, [r1, #8]
0030185e  strb       r0, [r5]
00301860  ldrb       r0, [r1, #9]
00301862  strb       r0, [r5, #1]
00301864  ldrb       r0, [r1, #0xa]
00301866  strb       r0, [r5, #2]
00301868  ldr        r0, [r5]
0030186a  bic        r0, r0, #0xff000000
0030186e  str        r0, [r5]
00301870  movs       r2, #0
00301872  movs       r3, #0x2e
00301874  mov        r1, r2
00301876  ldr        r0, [sp, #0xc]
00301878  bl         #0x30204c
0030187c  movs       r0, #3
0030187e  b          #0x301834
00301880  ldrb       r2, [r1, #1]
00301882  movs       r1, #0
00301884  mov        r0, r7
00301886  bl         #0x302ab0
0030188a  str        r0, [r5]
0030188c  b          #0x301868
0030188e  ldrb       r0, [r7, #1]
00301890  cmp        r0, #2
00301892  beq        #0x3018a6
00301894  movs       r3, #0
00301896  movs       r2, #0xb
00301898  mov        r1, sp
0030189a  mov        r0, r5
0030189c  bl         #0x302062
003018a0  strb.w     r8, [r5, #0xb]
003018a4  movs       r6, #0xb
003018a6  movs       r2, #0
003018a8  movs       r3, #0x2e
003018aa  mov        r1, r2
003018ac  ldr        r0, [sp, #0xc]
003018ae  bl         #0x30204c
003018b2  mov        r0, r6
003018b4  b          #0x301834
003018b6  movs       r0, r0
003018b8  push       {r4, lr}
003018ba  ldr        r0, [pc, #0x34]
003018bc  ldr        r0, [r0]
003018be  adds       r0, r0, #1
003018c0  ldr        r1, [pc, #0x2c]
003018c2  str        r0, [r1]
003018c4  mov        r0, r1
003018c6  ldrb       r0, [r0]
003018c8  cbnz       r0, #0x3018ee
003018ca  ldr        r0, [pc, #0x28]
003018cc  ldrb       r0, [r0]
003018ce  ldr        r2, [pc, #0x28]
003018d0  add.w      r2, r2, r0, lsl #11
003018d4  mov        r0, r1
003018d6  ldr        r0, [r0]
003018d8  lsrs       r0, r0, #8
003018da  add.w      r1, r2, r0, lsl #5
003018de  movs       r3, #0x12
003018e0  movs       r2, #0x20
003018e2  ldr        r0, [pc, #0x18]
003018e4  bl         #0x30204c
003018e8  movs       r0, #0
003018ea  ldr        r1, [pc, #0x14]
003018ec  strb       r0, [r1]
003018ee  pop        {r4, pc}
003018f0  cmp        r7, #4
003018f2  movs       r0, r4
003018f4  cmp        r7, #0x32
003018f6  movs       r0, r4
003018f8  lsls       r0, r0, #8
003018fa  lsls       r0, r4, #2
003018fc  adds       r0, r2, r7
003018fe  movs       r0, r4
00301900  cmp        r7, #0x31
00301902  movs       r0, r4
00301904  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00301908  mov        sl, r0
0030190a  mov        r8, r2
0030190c  ldr.w      r0, [sl, #8]
00301910  str        r0, [sp]
00301912  ldr.w      fp, [pc, #0x15c]
00301916  and        r0, r8, #0x80000000
0030191a  cbz        r0, #0x30191e
0030191c  mov        fp, r8
0030191e  add        r1, sp, #4
00301920  ldr        r0, [sp]
00301922  bl         #0x302400
00301926  mov        r0, sl
00301928  bl         #0x302360
0030192c  mov        r6, r0
0030192e  cbnz       r6, #0x301938
00301930  movs       r0, #0
00301932  add        sp, #0x10
00301934  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00301938  ldrb.w     r1, [sl, #1]
0030193c  mov        r0, r6
0030193e  bl         #0x3029aa
00301942  mov        sb, r0
00301944  ldr        r5, [r6, #8]
00301946  ldr        r0, [pc, #0x12c]
00301948  ldrb       r0, [r0]
0030194a  and        r0, r0, #1
0030194e  cbnz       r0, #0x301994
00301950  ldrb       r0, [r6]
00301952  cmp        r0, #0x2e
00301954  bne        #0x301962
00301956  add        r1, sp, #4
00301958  ldr        r0, [sp]
0030195a  bl         #0x302076
0030195e  movs       r0, #0
00301960  b          #0x301932
00301962  ldr        r0, [sp, #0xc]
00301964  cbz        r0, #0x301994
00301966  movs       r1, #0x70
00301968  mov        r0, sl
0030196a  bl         #0x302094
0030196e  mov        r6, r0
00301970  cbnz       r6, #0x30197e
00301972  add        r1, sp, #4
00301974  ldr        r0, [sp]
00301976  bl         #0x302076
0030197a  movs       r0, #0
0030197c  b          #0x301932
0030197e  ldrb       r0, [r6, #1]
00301980  cmp        r0, #0x2e
00301982  bne        #0x301994
00301984  ldrb       r0, [r6, #2]
00301986  cbnz       r0, #0x301994
00301988  add        r1, sp, #4
0030198a  ldr        r0, [sp]
0030198c  bl         #0x302076
00301990  movs       r0, #0
00301992  b          #0x301932
00301994  add        r1, sp, #4
00301996  ldr        r0, [sp]
00301998  bl         #0x302076
0030199c  and        r0, sb, #0x10
003019a0  cmp        r0, #0x10
003019a2  bne        #0x3019b2
003019a4  cmp.w      r8, #1
003019a8  bne        #0x3019ae
003019aa  ldr        r0, [pc, #0xcc]
003019ac  b          #0x301932
003019ae  movs       r0, #0
003019b0  b          #0x301932
003019b2  cbnz       r5, #0x3019b8
003019b4  movs       r0, #0
003019b6  b          #0x301932
003019b8  bic        r5, r5, #0xff000000
003019bc  and        r0, r8, #0x80000000
003019c0  cbz        r0, #0x3019e6
003019c2  movs       r4, #0
003019c4  b          #0x3019de
003019c6  ldrb.w     r1, [fp, r4]
003019ca  lsls       r0, r4, #3
003019cc  lsr.w      r0, r5, r0
003019d0  uxtb       r0, r0
003019d2  cmp        r1, r0
003019d4  beq        #0x3019da
003019d6  movs       r0, #0
003019d8  b          #0x301932
003019da  adds       r0, r4, #1
003019dc  uxtb       r4, r0
003019de  cmp        r4, #4
003019e0  blt        #0x3019c6
003019e2  mov        r0, r5
003019e4  b          #0x301932
003019e6  movs       r4, #1
003019e8  b          #0x301a68
003019ea  lsl.w      r0, r8, r4
003019ee  and        r0, r0, #0x80000000
003019f2  cbz        r0, #0x301a5a
003019f4  subs       r0, r4, #1
003019f6  ldr.w      r0, [fp, r0, lsl #2]
003019fa  bic        r7, r0, #0xff000000
003019fe  cbnz       r7, #0x301a04
00301a00  movs       r0, #0
00301a02  b          #0x301932
00301a04  movw       r0, #0x2a2a
00301a08  cmp        r7, r0
00301a0a  bne        #0x301a10
00301a0c  mov        r0, r5
00301a0e  b          #0x301932
00301a10  movw       r0, #0x642a
00301a14  cmp        r7, r0
00301a16  bne        #0x301a24
00301a18  and        r0, sb, #0x10
00301a1c  cmp        r0, #0x10
00301a1e  bne        #0x301a24
00301a20  mov        r0, r7
00301a22  b          #0x301932
00301a24  movw       r0, #0x662a
00301a28  cmp        r7, r0
00301a2a  bne        #0x301a40
00301a2c  and        r0, sb, #0x10
00301a30  cmp        r0, #0x10
00301a32  beq        #0x301a40
00301a34  and        r0, sb, #8
00301a38  cmp        r0, #8
00301a3a  beq        #0x301a40
00301a3c  mov        r0, r5
00301a3e  b          #0x301932
00301a40  movw       r0, #0x4141
00301a44  cmp        r7, r0
00301a46  bne        #0x301a5c
00301a48  ldr        r0, [pc, #0x30]
00301a4a  cmp        r5, r0
00301a4c  beq        #0x301a54
00301a4e  mov        r0, r7
00301a50  cmp        r5, r0
00301a52  bne        #0x301a5c
00301a54  orr        r0, r5, #0x200000
00301a58  b          #0x301932
00301a5a  b          #0x301a64
00301a5c  cmp        r7, r5
00301a5e  bne        #0x301a64
00301a60  mov        r0, r5
00301a62  b          #0x301932
00301a64  adds       r0, r4, #1
00301a66  uxtb       r4, r0
00301a68  cmp        r4, #0x20
00301a6a  blt        #0x3019ea
00301a6c  movs       r0, #0
00301a6e  b          #0x301932
00301a70  cmp        r7, #0xf0
00301a72  movs       r0, r6
00301a74  cmp        r7, #0x33
00301a76  movs       r0, r4
00301a78  movs       r0, #0x20
00301a7a  movs       r0, r4
00301a7c  adcs       r1, r0
00301a7e  movs       r0, r4
00301a80  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301a84  sub        sp, #0xc
00301a86  mov        r7, r1
00301a88  mov        r4, r3
00301a8a  movs       r0, #0
00301a8c  str        r0, [sp, #4]
00301a8e  ldr        r0, [sp, #0xc]
00301a90  ldr        r6, [r0, #8]
00301a92  movs       r0, #0
00301a94  strb       r0, [r6, #1]
00301a96  ldr        r0, [sp, #0x14]
00301a98  cbz        r0, #0x301aa4
00301a9a  cmp        r0, #1
00301a9c  beq        #0x301ab8
00301a9e  cmp        r0, #2
00301aa0  bne        #0x301b0c
00301aa2  b          #0x301aee
00301aa4  cmp        r7, #0
00301aa6  bge        #0x301ab4
00301aa8  movs       r0, #0x19
00301aaa  strb       r0, [r6, #1]
00301aac  movs       r0, #0
00301aae  add        sp, #0x1c
00301ab0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301ab4  mov        r8, r7
00301ab6  b          #0x301b14
00301ab8  cmp        r7, #0
00301aba  ble        #0x301ad4
00301abc  ldr        r0, [r4, #0x1c]
00301abe  add        r0, r7
00301ac0  adds       r0, r0, #1
00301ac2  cbnz       r0, #0x301acc
00301ac4  movs       r0, #0x19
00301ac6  strb       r0, [r6, #1]
00301ac8  movs       r0, #0
00301aca  b          #0x301aae
00301acc  ldr        r0, [r4, #0x1c]
00301ace  add.w      r8, r0, r7
00301ad2  b          #0x301aec
00301ad4  rsbs       r1, r7, #0
00301ad6  ldr        r0, [r4, #0x1c]
00301ad8  cmp        r0, r1
00301ada  bhs        #0x301ae4
00301adc  movs       r0, #0x19
00301ade  strb       r0, [r6, #1]
00301ae0  movs       r0, #0
00301ae2  b          #0x301aae
00301ae4  rsbs       r1, r7, #0
00301ae6  ldr        r0, [r4, #0x1c]
00301ae8  sub.w      r8, r0, r1
00301aec  b          #0x301b14
00301aee  cmp        r7, #0
00301af0  bgt        #0x301afa
00301af2  rsbs       r1, r7, #0
00301af4  ldr        r0, [r4, #8]
00301af6  cmp        r0, r1
00301af8  bhs        #0x301b02
00301afa  movs       r0, #0x19
00301afc  strb       r0, [r6, #1]
00301afe  movs       r0, #0
00301b00  b          #0x301aae
00301b02  rsbs       r1, r7, #0
00301b04  ldr        r0, [r4, #8]
00301b06  sub.w      r8, r0, r1
00301b0a  b          #0x301b14
00301b0c  movs       r0, #0x19
00301b0e  strb       r0, [r6, #1]
00301b10  movs       r0, #0
00301b12  b          #0x301aae
00301b14  nop        
00301b16  ldr        r0, [r4, #8]
00301b18  cmp        r0, r8
00301b1a  bhs        #0x301b24
00301b1c  movs       r0, #6
00301b1e  strb       r0, [r6, #1]
00301b20  movs       r0, #0
00301b22  b          #0x301aae
00301b24  ldrh       r0, [r6, #0x10]
00301b26  lsls       r0, r0, #9
00301b28  udiv       sb, r8, r0
00301b2c  ldr        r0, [r4, #4]
00301b2e  str        r0, [r4, #0x14]
00301b30  ldr        r0, [r4, #0x24]
00301b32  cmp        r0, #0
00301b34  beq        #0x301bf6
00301b36  ldrb       r0, [r4]
00301b38  cmp        r0, #1
00301b3a  bne        #0x301bc6
00301b3c  cmp.w      sb, #0
00301b40  beq        #0x301bc6
00301b42  ldr        r5, [r4, #0x24]
00301b44  strb       r0, [r5, #0xd]
00301b46  b          #0x301bb4
00301b48  ldrb       r1, [r5, #0xd]
00301b4a  ldr        r0, [r5]
00301b4c  ldr.w      r0, [r0, r1, lsl #2]
00301b50  and        r0, r0, #0x80000000
00301b54  cbz        r0, #0x301b94
00301b56  ldrb       r1, [r5, #0xd]
00301b58  ldr        r0, [r5]
00301b5a  ldr.w      r0, [r0, r1, lsl #2]
00301b5e  bic        sl, r0, #0x80000000
00301b62  cmp        sb, sl
00301b64  bls        #0x301b80
00301b66  sub.w      sb, sb, sl
00301b6a  ldrb       r0, [r5, #0xd]
00301b6c  subs       r0, r0, #1
00301b6e  ldr        r1, [r5]
00301b70  ldr.w      r0, [r1, r0, lsl #2]
00301b74  add        r0, sl
00301b76  str        r0, [r4, #0x14]
00301b78  ldrb       r0, [r5, #0xd]
00301b7a  adds       r0, r0, #1
00301b7c  strb       r0, [r5, #0xd]
00301b7e  b          #0x301bb4
00301b80  ldrb       r0, [r5, #0xd]
00301b82  subs       r0, r0, #1
00301b84  ldr        r1, [r5]
00301b86  ldr.w      r0, [r1, r0, lsl #2]
00301b8a  add        r0, sb
00301b8c  str        r0, [r4, #0x14]
00301b8e  movs       r0, #1
00301b90  str        r0, [sp, #4]
00301b92  b          #0x301bc4
00301b94  sub.w      sb, sb, #1
00301b98  ldrb       r1, [r5, #0xd]
00301b9a  ldr        r0, [r5]
00301b9c  ldr.w      r0, [r0, r1, lsl #2]
00301ba0  str        r0, [r4, #0x14]
00301ba2  cmp.w      sb, #0
00301ba6  bne        #0x301bae
00301ba8  movs       r0, #1
00301baa  str        r0, [sp, #4]
00301bac  b          #0x301bc4
00301bae  ldrb       r0, [r5, #0xd]
00301bb0  adds       r0, r0, #1
00301bb2  strb       r0, [r5, #0xd]
00301bb4  ldrb       r1, [r5, #0xd]
00301bb6  ldr        r0, [r5]
00301bb8  ldr.w      r0, [r0, r1, lsl #2]
00301bbc  cbz        r0, #0x301bc4
00301bbe  ldrb       r0, [r5, #0xd]
00301bc0  cmp        r0, #0x80
00301bc2  blt        #0x301b48
00301bc4  nop        
00301bc6  ldrb       r0, [r4]
00301bc8  cmp        r0, #2
00301bca  bne        #0x301bf6
00301bcc  ldr.w      fp, [r4, #0x24]
00301bd0  mov        r1, r4
00301bd2  ldr        r0, [sp, #0xc]
00301bd4  bl         #0x302f2e
00301bd8  ldr.w      r0, [fp]
00301bdc  cbnz       r0, #0x301bf0
00301bde  ldrh       r0, [r6, #0x10]
00301be0  add.w      r0, r8, r0, lsl #9
00301be4  subs       r0, r0, #1
00301be6  ldrh       r1, [r6, #0x10]
00301be8  lsls       r1, r1, #9
00301bea  udiv       sb, r0, r1
00301bee  b          #0x301bf6
00301bf0  movs       r0, #1
00301bf2  str.w      r0, [fp, #4]
00301bf6  ldr        r0, [sp, #4]
00301bf8  cmp        r0, #0
00301bfa  ble        #0x301c16
00301bfc  movs       r0, #0xff
00301bfe  strb       r0, [r5, #0xd]
00301c00  ldrh       r0, [r6, #0x10]
00301c02  lsls       r0, r0, #9
00301c04  udiv       r1, r8, r0
00301c08  mls        r0, r0, r1, r8
00301c0c  str        r0, [r4, #0x18]
00301c0e  str.w      r8, [r4, #0x1c]
00301c12  movs       r0, #1
00301c14  b          #0x301aae
00301c16  ldr        r0, [r4, #0x14]
00301c18  str        r0, [sp, #8]
00301c1a  b          #0x301c3e
00301c1c  mov        r1, r4
00301c1e  ldr        r0, [sp, #0xc]
00301c20  bl         #0x302178
00301c24  str        r0, [sp, #8]
00301c26  ldr        r0, [sp, #8]
00301c28  cbz        r0, #0x301c34
00301c2a  ldr        r0, [sp, #8]
00301c2c  str        r0, [r4, #0x14]
00301c2e  sub.w      sb, sb, #1
00301c32  b          #0x301c3e
00301c34  ldrb       r0, [r6, #1]
00301c36  cbnz       r0, #0x301c3a
00301c38  b          #0x301c44
00301c3a  movs       r0, #0
00301c3c  b          #0x301aae
00301c3e  cmp.w      sb, #0
00301c42  bne        #0x301c1c
00301c44  nop        
00301c46  ldrb       r0, [r4]
00301c48  cmp        r0, #1
00301c4a  bne        #0x301c56
00301c4c  ldr        r0, [r4, #0x24]
00301c4e  cbz        r0, #0x301c56
00301c50  ldr        r5, [r4, #0x24]
00301c52  movs       r0, #0xff
00301c54  strb       r0, [r5, #0xd]
00301c56  ldrh       r0, [r6, #0x10]
00301c58  lsls       r0, r0, #9
00301c5a  udiv       r1, r8, r0
00301c5e  mls        r0, r0, r1, r8
00301c62  str        r0, [r4, #0x18]
00301c64  str.w      r8, [r4, #0x1c]
00301c68  movs       r0, #1
00301c6a  b          #0x301aae
00301c6c  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301c70  mov        sb, r0
00301c72  mov        r5, r1
00301c74  mov        sl, r2
00301c76  mov.w      r8, #0
00301c7a  movs       r3, #1
00301c7c  movs       r2, #8
00301c7e  movs       r1, #0x20
00301c80  mov        r0, sp
00301c82  bl         #0x302062
00301c86  cbnz       r5, #0x301c96
00301c88  mov        r2, sl
00301c8a  mov        r1, r5
00301c8c  mov        r0, sb
00301c8e  bl         #0x301904
00301c92  mov        r8, r0
00301c94  b          #0x301d10
00301c96  ldrh       r0, [r5]
00301c98  movw       r1, #0xfeff
00301c9c  cmp        r0, r1
00301c9e  beq        #0x301cee
00301ca0  mov        r0, sb
00301ca2  bl         #0x302360
00301ca6  mov        r6, r0
00301ca8  cbnz       r6, #0x301cb0
00301caa  movs       r0, #0
00301cac  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301cb0  movs       r4, #0
00301cb2  b          #0x301cd6
00301cb4  ldrb       r0, [r5, r4]
00301cb6  cmp        r0, #0x61
00301cb8  ble        #0x301ccc
00301cba  ldrb       r0, [r5, r4]
00301cbc  cmp        r0, #0x7a
00301cbe  bge        #0x301ccc
00301cc0  ldrb       r0, [r5, r4]
00301cc2  subs       r0, #0x20
00301cc4  uxtb       r0, r0
00301cc6  strb.w     r0, [sp, r4]
00301cca  b          #0x301cd2
00301ccc  ldrb       r0, [r5, r4]
00301cce  strb.w     r0, [sp, r4]
00301cd2  adds       r0, r4, #1
00301cd4  uxtb       r4, r0
00301cd6  cmp        r4, #8
00301cd8  bge        #0x301ce0
00301cda  ldrb       r0, [r5, r4]
00301cdc  cmp        r0, #0
00301cde  bne        #0x301cb4
00301ce0  mov        r2, sl
00301ce2  mov        r1, sp
00301ce4  mov        r0, r6
00301ce6  bl         #0x302f42
00301cea  mov        r8, r0
00301cec  b          #0x301d10
00301cee  mov        r2, sl
00301cf0  mov        r1, r5
00301cf2  mov        r0, sb
00301cf4  bl         #0x301904
00301cf8  mov        r8, r0
00301cfa  cmp.w      r8, #0
00301cfe  beq        #0x301d10
00301d00  adds       r1, r5, #2
00301d02  mov        r0, sb
00301d04  bl         #0x3025b8
00301d08  mov        r7, r0
00301d0a  cbnz       r7, #0x301d10
00301d0c  mov.w      r8, #0
00301d10  bic        r0, r8, #0xff000000
00301d14  b          #0x301cac
00301d16  movs       r0, r0
00301d18  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301d1c  sub        sp, #0x14
00301d1e  mov        r5, r2
00301d20  mov        r8, r3
00301d22  ldr        r0, [sp, #0x14]
00301d24  ldr        r4, [r0, #8]
00301d26  ldr        r1, [pc, #0x1c8]
00301d28  ldr        r0, [sp, #0x18]
00301d2a  cmp        r0, r1
00301d2c  bne        #0x301d34
00301d2e  movs       r0, #0
00301d30  ldr        r1, [pc, #0x1c0]
00301d32  str        r0, [r1]
00301d34  ldr        r0, [r5, #0x1c]
00301d36  lsrs       r0, r0, #9
00301d38  ldrh       r1, [r4, #0x10]
00301d3a  udiv       r2, r0, r1
00301d3e  mls        r1, r1, r2, r0
00301d42  ldr        r0, [r5, #0x14]
00301d44  subs       r0, r0, #2
00301d46  ldrh       r2, [r4, #0x10]
00301d48  mla        r0, r0, r2, r1
00301d4c  str        r0, [sp, #0x10]
00301d4e  ldr        r0, [sp, #0x10]
00301d50  add        r0, r8
00301d52  ldr        r1, [r4, #0x24]
00301d54  cmp        r0, r1
00301d56  bls        #0x301d60
00301d58  movs       r0, #0
00301d5a  add        sp, #0x24
00301d5c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301d60  ldr        r1, [r4, #0x1c]
00301d62  ldr        r0, [sp, #0x10]
00301d64  add        r0, r1
00301d66  ldr        r1, [r4, #4]
00301d68  adds       r6, r0, r1
00301d6a  ldr        r0, [pc, #0x18c]
00301d6c  ldr        r0, [r0]
00301d6e  cmp        r6, r0
00301d70  blo        #0x301d78
00301d72  ldr        r0, [pc, #0x188]
00301d74  ldr        r0, [r0]
00301d76  add        r6, r0
00301d78  movs       r7, #0
00301d7a  str.w      r8, [sp, #0xc]
00301d7e  ldr        r0, [r5, #0x1c]
00301d80  lsrs       r0, r0, #9
00301d82  ldrh       r1, [r4, #0x10]
00301d84  udiv       r2, r0, r1
00301d88  mls        fp, r1, r2, r0
00301d8c  cmp.w      fp, #0
00301d90  beq        #0x301dd0
00301d92  add.w      r0, fp, r8
00301d96  ldrh       r1, [r4, #0x10]
00301d98  cmp        r0, r1
00301d9a  bls        #0x301daa
00301d9c  ldrh       r0, [r4, #0x10]
00301d9e  sub.w      r7, r0, fp
00301da2  sub.w      r0, r8, r7
00301da6  str        r0, [sp, #0xc]
00301da8  b          #0x301db0
00301daa  mov        r7, r8
00301dac  movs       r0, #0
00301dae  str        r0, [sp, #0xc]
00301db0  ldr        r0, [sp, #0x14]
00301db2  movs       r3, #0
00301db4  mov        r2, r7
00301db6  str        r0, [sp]
00301db8  mov        r0, r6
00301dba  ldr.w      ip, [pc, #0x144]
00301dbe  ldr        r1, [sp, #0x18]
00301dc0  ldr.w      ip, [ip]
00301dc4  blx        ip
00301dc6  cbz        r0, #0x301dd0
00301dc8  movs       r0, #2
00301dca  strb       r0, [r4, #1]
00301dcc  movs       r0, #0
00301dce  b          #0x301d5a
00301dd0  ldrh       r1, [r4, #0x10]
00301dd2  ldr        r0, [sp, #0xc]
00301dd4  udiv       sb, r0, r1
00301dd8  cmp.w      sb, #0
00301ddc  beq        #0x301e64
00301dde  cbz        r7, #0x301df2
00301de0  mov        r1, r5
00301de2  ldr        r0, [sp, #0x14]
00301de4  bl         #0x302178
00301de8  str        r0, [r5, #0x14]
00301dea  ldr        r0, [r5, #0x14]
00301dec  cbnz       r0, #0x301df2
00301dee  movs       r0, #0
00301df0  b          #0x301d5a
00301df2  mov.w      sl, #0
00301df6  b          #0x301e60
00301df8  ldr        r1, [r4, #0x1c]
00301dfa  ldr        r0, [r5, #0x14]
00301dfc  subs       r0, r0, #2
00301dfe  ldrh       r2, [r4, #0x10]
00301e00  mla        r0, r0, r2, r1
00301e04  ldr        r1, [r4, #4]
00301e06  adds       r6, r0, r1
00301e08  ldr        r0, [pc, #0xec]
00301e0a  ldr        r0, [r0]
00301e0c  cmp        r6, r0
00301e0e  blo        #0x301e16
00301e10  ldr        r0, [pc, #0xe8]
00301e12  ldr        r0, [r0]
00301e14  add        r6, r0
00301e16  ldr        r0, [sp, #0x14]
00301e18  str        r0, [sp]
00301e1a  ldrh       r2, [r4, #0x10]
00301e1c  mla        r0, sl, r2, r7
00301e20  ldr        r3, [sp, #0x18]
00301e22  add.w      r1, r3, r0, lsl #9
00301e26  movs       r3, #0
00301e28  mov        r0, r6
00301e2a  ldr.w      ip, [pc, #0xd4]
00301e2e  ldr.w      ip, [ip]
00301e32  blx        ip
00301e34  str        r0, [sp, #8]
00301e36  ldr        r0, [sp, #8]
00301e38  cbz        r0, #0x301e42
00301e3a  movs       r0, #2
00301e3c  strb       r0, [r4, #1]
00301e3e  movs       r0, #0
00301e40  b          #0x301d5a
00301e42  sub.w      r0, sb, #1
00301e46  cmp        r0, sl
00301e48  beq        #0x301e5c
00301e4a  mov        r1, r5
00301e4c  ldr        r0, [sp, #0x14]
00301e4e  bl         #0x302178
00301e52  str        r0, [r5, #0x14]
00301e54  ldr        r0, [r5, #0x14]
00301e56  cbnz       r0, #0x301e5c
00301e58  movs       r0, #0
00301e5a  b          #0x301d5a
00301e5c  add.w      sl, sl, #1
00301e60  cmp        sl, sb
00301e62  blo        #0x301df8
00301e64  ldrh       r1, [r4, #0x10]
00301e66  ldr        r0, [sp, #0xc]
00301e68  udiv       r2, r0, r1
00301e6c  mls        r0, r1, r2, r0
00301e70  str        r0, [sp, #0xc]
00301e72  ldr        r0, [sp, #0xc]
00301e74  cbnz       r0, #0x301e7a
00301e76  movs       r0, #1
00301e78  b          #0x301d5a
00301e7a  cmp.w      sb, #0
00301e7e  beq        #0x301e82
00301e80  cbz        r7, #0x301e8c
00301e82  add.w      r0, fp, r7
00301e86  ldrh       r1, [r4, #0x10]
00301e88  cmp        r0, r1
00301e8a  blo        #0x301e9e
00301e8c  mov        r1, r5
00301e8e  ldr        r0, [sp, #0x14]
00301e90  bl         #0x302178
00301e94  str        r0, [r5, #0x14]
00301e96  ldr        r0, [r5, #0x14]
00301e98  cbnz       r0, #0x301e9e
00301e9a  movs       r0, #0
00301e9c  b          #0x301d5a
00301e9e  ldr        r1, [r4, #0x1c]
00301ea0  ldr        r0, [r5, #0x14]
00301ea2  subs       r0, r0, #2
00301ea4  ldrh       r2, [r4, #0x10]
00301ea6  mla        r0, r0, r2, r1
00301eaa  ldr        r1, [r4, #4]
00301eac  adds       r6, r0, r1
00301eae  ldr        r0, [pc, #0x48]
00301eb0  ldr        r0, [r0]
00301eb2  cmp        r6, r0
00301eb4  blo        #0x301ebc
00301eb6  ldr        r0, [pc, #0x44]
00301eb8  ldr        r0, [r0]
00301eba  add        r6, r0
00301ebc  ldr        r0, [sp, #0x14]
00301ebe  str        r0, [sp]
00301ec0  ldrh       r0, [r4, #0x10]
00301ec2  mla        r0, sb, r0, r7
00301ec6  ldr        r2, [sp, #0x18]
00301ec8  add.w      r1, r2, r0, lsl #9
00301ecc  movs       r3, #0
00301ece  mov        r0, r6
00301ed0  ldr.w      ip, [pc, #0x2c]
00301ed4  ldr        r2, [sp, #0xc]
00301ed6  ldr.w      ip, [ip]
00301eda  blx        ip
00301edc  str        r0, [sp, #8]
00301ede  ldr        r0, [sp, #8]
00301ee0  cbz        r0, #0x301eea
00301ee2  movs       r0, #2
00301ee4  strb       r0, [r4, #1]
00301ee6  movs       r0, #0
00301ee8  b          #0x301d5a
00301eea  movs       r0, #1
00301eec  b          #0x301d5a
00301eee  movs       r0, r0
00301ef0  asrs       r0, r2, #0xf
00301ef2  movs       r0, r4
00301ef4  cmp        r7, #0x28
00301ef6  movs       r0, r4
00301ef8  cmp        r7, #0x14
00301efa  movs       r0, r4
00301efc  cmp        r7, #0x18
00301efe  movs       r0, r4
00301f00  cmp        r7, #0x38
00301f02  movs       r0, r4
00301f04  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00301f08  sub        sp, #0x10
00301f0a  mov        sb, r0
00301f0c  mov        r8, r2
00301f0e  ldr.w      r0, [sb, #8]
00301f12  str        r0, [sp]
00301f14  cmp.w      r8, #0
00301f18  bne        #0x301f22
00301f1a  movs       r0, #0
00301f1c  add        sp, #0x1c
00301f1e  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00301f22  ldr.w      fp, [pc, #0x11c]
00301f26  and        r0, r8, #0x80000000
00301f2a  cbz        r0, #0x301f2e
00301f2c  mov        fp, r8
00301f2e  add        r1, sp, #4
00301f30  ldr        r0, [sp]
00301f32  bl         #0x302400
00301f36  mov        r0, sb
00301f38  bl         #0x302360
00301f3c  mov        r4, r0
00301f3e  cbnz       r4, #0x301f44
00301f40  movs       r0, #0
00301f42  b          #0x301f1c
00301f44  ldrb.w     r1, [sb, #1]
00301f48  mov        r0, r4
00301f4a  bl         #0x3029aa
00301f4e  mov        sl, r0
00301f50  ldrb.w     r0, [sb, #1]
00301f54  cmp        r0, #2
00301f56  bne        #0x301f68
00301f58  ldrb       r7, [r4, #1]
00301f5a  mov        r2, r7
00301f5c  mov        r0, sb
00301f5e  ldr        r1, [sp, #0x14]
00301f60  bl         #0x302ab0
00301f64  mov        r5, r0
00301f66  b          #0x301fac
00301f68  ldr        r5, [r4, #8]
00301f6a  ldr        r0, [pc, #0xd8]
00301f6c  ldrb       r0, [r0]
00301f6e  and        r0, r0, #1
00301f72  cbnz       r0, #0x301fac
00301f74  ldrb       r0, [r4]
00301f76  cmp        r0, #0x2e
00301f78  bne        #0x301f86
00301f7a  add        r1, sp, #4
00301f7c  ldr        r0, [sp]
00301f7e  bl         #0x302076
00301f82  movs       r0, #0
00301f84  b          #0x301f1c
00301f86  ldr        r0, [sp, #0xc]
00301f88  cbz        r0, #0x301fac
00301f8a  movs       r1, #0x70
00301f8c  mov        r0, sb
00301f8e  bl         #0x302094
00301f92  mov        r4, r0
00301f94  cbz        r4, #0x301fa0
00301f96  ldrb       r0, [r4, #1]
00301f98  cmp        r0, #0x2e
00301f9a  bne        #0x301fac
00301f9c  ldrb       r0, [r4, #2]
00301f9e  cbnz       r0, #0x301fac
00301fa0  add        r1, sp, #4
00301fa2  ldr        r0, [sp]
00301fa4  bl         #0x302076
00301fa8  movs       r0, #0
00301faa  b          #0x301f1c
00301fac  add        r1, sp, #4
00301fae  ldr        r0, [sp]
00301fb0  bl         #0x302076
00301fb4  cbnz       r5, #0x301fba
00301fb6  movs       r0, #0
00301fb8  b          #0x301f1c
00301fba  bic        r5, r5, #0xff000000
00301fbe  movs       r7, #0
00301fc0  b          #0x302038
00301fc2  lsl.w      r0, r8, r7
00301fc6  and        r0, r0, #0x80000000
00301fca  cbz        r0, #0x30202a
00301fcc  subs       r0, r7, #1
00301fce  ldr.w      r0, [fp, r0, lsl #2]
00301fd2  bic        r6, r0, #0xff000000
00301fd6  cbnz       r6, #0x301fdc
00301fd8  movs       r0, #0
00301fda  b          #0x301f1c
00301fdc  movw       r0, #0x2a2a
00301fe0  cmp        r6, r0
00301fe2  bne        #0x301fe8
00301fe4  mov        r0, r5
00301fe6  b          #0x301f1c
00301fe8  movw       r0, #0x642a
00301fec  cmp        r6, r0
00301fee  bne        #0x301ffc
00301ff0  and        r0, sl, #0x10
00301ff4  cmp        r0, #0x10
00301ff6  bne        #0x301ffc
00301ff8  mov        r0, r6
00301ffa  b          #0x301f1c
00301ffc  movw       r0, #0x662a
00302000  cmp        r6, r0
00302002  bne        #0x302010
00302004  and        r0, sl, #0x20
00302008  cmp        r0, #0x20
0030200a  bne        #0x302010
0030200c  mov        r0, r5
0030200e  b          #0x301f1c
00302010  movw       r0, #0x4141
00302014  cmp        r6, r0
00302016  bne        #0x30202c
00302018  ldr        r0, [pc, #0x2c]
0030201a  cmp        r5, r0
0030201c  beq        #0x302024
0030201e  mov        r0, r6
00302020  cmp        r5, r0
00302022  bne        #0x30202c
00302024  orr        r0, r5, #0x200000
00302028  b          #0x301f1c
0030202a  b          #0x302034
0030202c  cmp        r6, r5
0030202e  bne        #0x302034
00302030  mov        r0, r5
00302032  b          #0x301f1c
00302034  adds       r0, r7, #1
00302036  uxtb       r7, r0
00302038  cmp        r7, #0x20
0030203a  blt        #0x301fc2
0030203c  movs       r0, #0
0030203e  b          #0x301f1c
00302040  cmp        r7, #0xf0
00302042  movs       r0, r6
00302044  cmp        r7, #0x33
00302046  movs       r0, r4
00302048  adcs       r1, r0
0030204a  movs       r0, r4
0030204c  svc        #0xf
0030204e  svc        #0xb
00302050  svc        #0x41
00302052  svc        #0x11
00302054  svc        #6
00302056  svc        #2
00302058  svc        #0x41
0030205a  svc        #0x40
0030205c  svc        #0x40
0030205e  svc        #0x42
00302060  svc        #0x40
00302062  svc        #0x10
00302064  svc        #7
00302066  svc        #9
00302068  svc        #0xa
0030206a  svc        #8
0030206c  svc        #1
0030206e  svc        #0x41
00302070  svc        #0x43
00302072  svc        #0x45
00302074  svc        #0
00302076  push       {r4, lr}
00302078  ldr        r2, [r1]
0030207a  str        r2, [r0, #0x7c]
0030207c  ldr        r2, [r1, #4]
0030207e  str.w      r2, [r0, #0x80]
00302082  ldrb.w     r4, [r0, #0x78]
00302086  add.w      r2, r0, #0x30
0030208a  add.w      r2, r2, r4, lsl #3
0030208e  ldr        r3, [r1, #8]
00302090  str        r3, [r2, #4]
00302092  pop        {r4, pc}
00302094  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302098  mov        sl, r0
0030209a  mov        sb, r1
0030209c  ldr.w      r4, [sl, #8]
003020a0  ldrb.w     r1, [r4, #0x78]
003020a4  add.w      r0, r4, #0x30
003020a8  ldr.w      r0, [r0, r1, lsl #3]
003020ac  cmp        r0, #1
003020ae  bne        #0x3020b6
003020b0  ldrh.w     r8, [r4, #0x20]
003020b4  b          #0x3020ba
003020b6  ldrh.w     r8, [r4, #0x10]
003020ba  cmp.w      sb, #0x6e
003020be  bne        #0x3020c6
003020c0  movs       r5, #0x20
003020c2  movs       r7, #1
003020c4  b          #0x3020cc
003020c6  mvn        r5, #0x1f
003020ca  movs       r7, #0
003020cc  mul        r1, r5, r7
003020d0  mul        r0, r7, r8
003020d4  rsb        r0, r1, r0, lsl #9
003020d8  ldr.w      r1, [r4, #0x80]
003020dc  cmp        r0, r1
003020de  bne        #0x30213c
003020e0  cmp.w      sb, #0x6e
003020e4  bne        #0x302114
003020e6  mov        r0, sl
003020e8  ldr        r1, [r4, #0x7c]
003020ea  bl         #0x302448
003020ee  mov        r6, r0
003020f0  ldrb.w     r1, [r4, #0x78]
003020f4  add.w      r0, r4, #0x30
003020f8  add.w      r0, r0, r1, lsl #3
003020fc  ldr        r0, [r0, #4]
003020fe  adds       r1, r0, r5
00302100  ldrb.w     r2, [r4, #0x78]
00302104  add.w      r0, r4, #0x30
00302108  add.w      r0, r0, r2, lsl #3
0030210c  str        r1, [r0, #4]
0030210e  movs       r5, #0
00302110  movs       r7, #0
00302112  b          #0x302124
00302114  mov        r0, sl
00302116  ldr        r1, [r4, #0x7c]
00302118  bl         #0x302ee4
0030211c  mov        r6, r0
0030211e  mvn        r5, #0x1f
00302122  movs       r7, #1
00302124  cbnz       r6, #0x30212c
00302126  movs       r0, #0
00302128  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0030212c  str        r6, [r4, #0x7c]
0030212e  mul        r0, r7, r8
00302132  add.w      r0, r5, r0, lsl #9
00302136  str.w      r0, [r4, #0x80]
0030213a  b          #0x30214c
0030213c  adds       r4, #0x80
0030213e  ldrb       r0, [r4, #4]
00302140  add        r0, r5
00302142  sxtb       r5, r0
00302144  ldr        r0, [r4]
00302146  add        r0, r5
00302148  str        r0, [r4], #-0x80
0030214c  ldrb.w     r1, [r4, #0x78]
00302150  add.w      r0, r4, #0x30
00302154  add.w      r0, r0, r1, lsl #3
00302158  ldr        r0, [r0, #4]
0030215a  adds       r1, r0, r5
0030215c  ldrb.w     r2, [r4, #0x78]
00302160  add.w      r0, r4, #0x30
00302164  add.w      r0, r0, r2, lsl #3
00302168  str        r1, [r0, #4]
0030216a  movs       r0, #0
0030216c  strb.w     r0, [r4, #0x84]
00302170  mov        r0, sl
00302172  bl         #0x302360
00302176  b          #0x302128
00302178  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0030217c  mov        sl, r0
0030217e  mov        r8, r1
00302180  ldrb.w     r0, [r8]
00302184  cmp        r0, #2
00302186  bne        #0x3021bc
00302188  ldr.w      r7, [r8, #0x24]
0030218c  ldrd       r1, r0, [r7]
00302190  cmp        r0, r1
00302192  bhs        #0x3021a8
00302194  mov        r0, sl
00302196  ldr.w      r1, [r8, #0x14]
0030219a  bl         #0x302448
0030219e  mov        r5, r0
003021a0  ldr        r0, [r7, #4]
003021a2  adds       r0, r0, #1
003021a4  str        r0, [r7, #4]
003021a6  b          #0x3021b6
003021a8  mov        r0, sl
003021aa  bl         #0x302f4c
003021ae  mov        r5, r0
003021b0  ldr        r0, [r7, #4]
003021b2  adds       r0, r0, #1
003021b4  str        r0, [r7, #4]
003021b6  mov        r0, r5
003021b8  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
003021bc  ldr.w      r4, [r8, #0x24]
003021c0  mov.w      sb, #0
003021c4  cbz        r4, #0x3021ec
003021c6  ldrb       r0, [r4, #0xd]
003021c8  cmp        r0, #0xff
003021ca  beq        #0x3021ec
003021cc  ldrb       r1, [r4, #0xd]
003021ce  ldr        r0, [r4]
003021d0  ldr.w      r5, [r0, r1, lsl #2]
003021d4  cbnz       r5, #0x3021dc
003021d6  mov.w      sb, #1
003021da  b          #0x3021f0
003021dc  and        r0, r5, #0x80000000
003021e0  cbz        r0, #0x3021e8
003021e2  mov.w      sb, #2
003021e6  b          #0x3021f0
003021e8  mov        r0, r5
003021ea  b          #0x3021b8
003021ec  mov.w      sb, #0
003021f0  mov        r0, sl
003021f2  ldr.w      r1, [r8, #0x14]
003021f6  bl         #0x302448
003021fa  mov        r6, r0
003021fc  cbnz       r6, #0x302202
003021fe  movs       r0, #0
00302200  b          #0x3021b8
00302202  cbz        r4, #0x30220a
00302204  ldr        r0, [r4, #8]
00302206  adds       r0, r0, #1
00302208  str        r0, [r4, #8]
0030220a  cmp.w      sb, #0
0030220e  bne        #0x302214
00302210  mov        r0, r6
00302212  b          #0x3021b8
00302214  cmp.w      sb, #1
00302218  bne        #0x302244
0030221a  ldrb       r0, [r4, #0xd]
0030221c  subs       r0, r0, #1
0030221e  ldr        r1, [r4]
00302220  ldr.w      r0, [r1, r0, lsl #2]
00302224  adds       r0, r0, #1
00302226  cmp        r0, r6
00302228  bne        #0x302236
0030222a  ldr        r0, [pc, #0x70]
0030222c  ldrb       r2, [r4, #0xd]
0030222e  ldr        r1, [r4]
00302230  str.w      r0, [r1, r2, lsl #2]
00302234  b          #0x302244
00302236  ldrb       r1, [r4, #0xd]
00302238  ldr        r0, [r4]
0030223a  str.w      r6, [r0, r1, lsl #2]
0030223e  ldrb       r0, [r4, #0xd]
00302240  adds       r0, r0, #1
00302242  strb       r0, [r4, #0xd]
00302244  cmp.w      sb, #2
00302248  bne        #0x302276
0030224a  ldrb       r0, [r4, #0xd]
0030224c  subs       r0, r0, #1
0030224e  ldr        r1, [r4]
00302250  ldr.w      r0, [r1, r0, lsl #2]
00302254  adds       r0, r0, #1
00302256  bic        r1, r5, #0x80000000
0030225a  add        r0, r1
0030225c  cmp        r0, r6
0030225e  bne        #0x302270
00302260  adds       r0, r5, #1
00302262  ldrb       r2, [r4, #0xd]
00302264  ldr        r1, [r4]
00302266  str.w      r0, [r1, r2, lsl #2]
0030226a  mov.w      sb, #0
0030226e  b          #0x302276
00302270  ldrb       r0, [r4, #0xd]
00302272  adds       r0, r0, #1
00302274  strb       r0, [r4, #0xd]
00302276  ldrb       r0, [r4, #0xd]
00302278  cmp        r0, #0x80
0030227a  bne        #0x302282
0030227c  movs       r0, #0xff
0030227e  strb       r0, [r4, #0xd]
00302280  b          #0x302296
00302282  cmp.w      sb, #2
00302286  bne        #0x302296
00302288  ldrb       r1, [r4, #0xd]
0030228a  ldr        r0, [r4]
0030228c  str.w      r6, [r0, r1, lsl #2]
00302290  ldrb       r0, [r4, #0xd]
00302292  adds       r0, r0, #1
00302294  strb       r0, [r4, #0xd]
00302296  mov        r0, r6
00302298  b          #0x3021b8
0030229a  movs       r0, r0
0030229c  movs       r1, r0
0030229e  strh       r0, [r0]
003022a0  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
003022a4  mov        r7, r0
003022a6  mov        r8, r1
003022a8  ldr        r4, [r7, #8]
003022aa  ldr        r0, [r4, #0x7c]
003022ac  cmp        r0, #1
003022ae  bne        #0x3022b8
003022b0  ldrh       r1, [r4, #0x20]
003022b2  ldr        r0, [r4, #0x1c]
003022b4  subs       r6, r0, r1
003022b6  b          #0x3022c4
003022b8  ldr        r0, [r4, #0x7c]
003022ba  subs       r0, r0, #2
003022bc  ldrh       r2, [r4, #0x10]
003022be  ldr        r1, [r4, #0x1c]
003022c0  mla        r6, r0, r2, r1
003022c4  ldr.w      r0, [r4, #0x80]
003022c8  add.w      r6, r6, r0, lsr #9
003022cc  ldr        r0, [r4, #4]
003022ce  adds       r5, r0, r6
003022d0  ldr        r0, [pc, #0x78]
003022d2  ldr        r0, [r0]
003022d4  cmp        r5, r0
003022d6  blo        #0x3022de
003022d8  ldr        r0, [pc, #0x74]
003022da  ldr        r0, [r0]
003022dc  add        r5, r0
003022de  cmp.w      r8, #1
003022e2  bne        #0x3022ea
003022e4  movs       r0, #0
003022e6  ldr        r1, [pc, #0x6c]
003022e8  str        r0, [r1]
003022ea  movs       r3, #0x2d
003022ec  movs       r2, #0
003022ee  mov        r1, r2
003022f0  mov        r0, r2
003022f2  bl         #0x30204c
003022f6  mov        sl, r0
003022f8  ldr        r0, [pc, #0x58]
003022fa  ldr        r0, [r0]
003022fc  cmp        r0, r5
003022fe  beq        #0x30233c
00302300  mov        r3, r8
00302302  movs       r2, #1
00302304  ldr        r1, [pc, #0x50]
00302306  mov        r0, r5
00302308  ldr.w      ip, [pc, #0x50]
0030230c  str        r7, [sp]
0030230e  ldr.w      ip, [ip]
00302312  blx        ip
00302314  mov        sb, r0
00302316  cmp.w      sb, #0
0030231a  beq        #0x302338
0030231c  movs       r0, #2
0030231e  strb       r0, [r4, #1]
00302320  movs       r0, #0
00302322  ldr        r1, [pc, #0x30]
00302324  str        r0, [r1]
00302326  movs       r3, #0x2e
00302328  movs       r2, #0
0030232a  mov        r1, r2
0030232c  mov        r0, sl
0030232e  bl         #0x30204c
00302332  movs       r0, #0
00302334  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302338  ldr        r0, [pc, #0x18]
0030233a  str        r5, [r0]
0030233c  movs       r3, #0x2e
0030233e  movs       r2, #0
00302340  mov        r1, r2
00302342  mov        r0, sl
00302344  bl         #0x30204c
00302348  movs       r0, #1
0030234a  b          #0x302334
0030234c  cmp        r7, #0x14
0030234e  movs       r0, r4
00302350  cmp        r7, #0x18
00302352  movs       r0, r4
00302354  cmp        r7, #0x28
00302356  movs       r0, r4
00302358  asrs       r0, r2, #0xf
0030235a  movs       r0, r4
0030235c  cmp        r7, #0x38
0030235e  movs       r0, r4
00302360  push       {r4, r5, r6, lr}
00302362  mov        r4, r0
00302364  ldr        r5, [r4, #8]
00302366  movs       r1, #0
00302368  mov        r0, r4
0030236a  bl         #0x3022a0
0030236e  cmp        r0, #0
00302370  ble        #0x302380
00302372  ldrh.w     r0, [r5, #0x80]
00302376  ubfx       r0, r0, #0, #9
0030237a  ldr        r1, [pc, #8]
0030237c  add        r0, r1
0030237e  pop        {r4, r5, r6, pc}
00302380  movs       r0, #0
00302382  b          #0x30237e
00302384  asrs       r0, r2, #0xf
00302386  movs       r0, r4
00302388  mov        r3, r0
0030238a  cmp        r2, #2
0030238c  bne        #0x3023b0
0030238e  ldrb       r0, [r3]
00302390  cmp        r0, #0x85
00302392  bne        #0x3023ac
00302394  ldr        r0, [pc, #0x64]
00302396  ldrb       r0, [r0]
00302398  and        r0, r0, #2
0030239c  cbnz       r0, #0x3023a8
0030239e  ldrb       r0, [r3, #4]
003023a0  and        r0, r0, #2
003023a4  cmp        r0, #2
003023a6  beq        #0x3023ac
003023a8  movs       r0, #1
003023aa  bx         lr
003023ac  movs       r0, #0
003023ae  b          #0x3023aa
003023b0  ldrb       r0, [r3]
003023b2  cbnz       r0, #0x3023b8
003023b4  movs       r0, #0
003023b6  b          #0x3023aa
003023b8  ldrb       r0, [r3]
003023ba  cmp        r0, #0xe5
003023bc  beq        #0x3023f6
003023be  ldrb       r0, [r3]
003023c0  cmp        r0, #0x2e
003023c2  beq        #0x3023f6
003023c4  ldrb       r0, [r3, #0xb]
003023c6  cmp        r0, #8
003023c8  beq        #0x3023f6
003023ca  cmp        r1, #1
003023cc  beq        #0x3023d4
003023ce  ldrb       r0, [r3, #0xb]
003023d0  cmp        r0, #0xf
003023d2  beq        #0x3023f2
003023d4  ldr        r0, [pc, #0x24]
003023d6  ldrb       r0, [r0]
003023d8  and        r0, r0, #2
003023dc  cbnz       r0, #0x3023ee
003023de  ldrb       r0, [r3, #0xb]
003023e0  cmp        r0, #0xf
003023e2  beq        #0x3023ee
003023e4  ldrb       r0, [r3, #0xb]
003023e6  and        r0, r0, #2
003023ea  cmp        r0, #2
003023ec  beq        #0x3023f2
003023ee  movs       r0, #1
003023f0  b          #0x3023aa
003023f2  movs       r0, #0
003023f4  b          #0x3023aa
003023f6  movs       r0, #0
003023f8  b          #0x3023aa
003023fa  movs       r0, r0
003023fc  cmp        r7, #0x33
003023fe  movs       r0, r4
00302400  ldr        r2, [r0, #0x7c]
00302402  str        r2, [r1]
00302404  ldr.w      r2, [r0, #0x80]
00302408  str        r2, [r1, #4]
0030240a  ldrb.w     r3, [r0, #0x78]
0030240e  add.w      r2, r0, #0x30
00302412  add.w      r2, r2, r3, lsl #3
00302416  ldr        r2, [r2, #4]
00302418  str        r2, [r1, #8]
0030241a  bx         lr
0030241c  push.w     {r4, r5, r6, r7, r8, lr}
00302420  mov        r8, r0
00302422  mov        r5, r1
00302424  mov        r6, r2
00302426  mov        r4, r5
00302428  movs       r7, #0
0030242a  b          #0x302440
0030242c  mov        r1, r4
0030242e  mov        r0, r8
00302430  bl         #0x302448
00302434  mov        r4, r0
00302436  cbnz       r4, #0x30243e
00302438  movs       r0, #0
0030243a  pop.w      {r4, r5, r6, r7, r8, pc}
0030243e  adds       r7, r7, #1
00302440  cmp        r7, r6
00302442  blo        #0x30242c
00302444  mov        r0, r4
00302446  b          #0x30243a
00302448  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030244c  sub        sp, #0x14
0030244e  mov        r6, r0
00302450  mov        r4, r1
00302452  ldr        r7, [r6, #8]
00302454  cmp        r4, #2
00302456  bhs        #0x302460
00302458  movs       r0, #0
0030245a  add        sp, #0x14
0030245c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302460  ldrb       r0, [r6, #1]
00302462  cmp        r0, #2
00302464  bne        #0x30247e
00302466  ldrb       r0, [r7]
00302468  and        r0, r0, #0x80
0030246c  cbz        r0, #0x30247e
0030246e  ldr        r0, [r7, #0x18]
00302470  cmp        r0, r4
00302472  beq        #0x302478
00302474  adds       r5, r4, #1
00302476  b          #0x30247a
00302478  movs       r5, #0
0030247a  mov        r0, r5
0030247c  b          #0x30245a
0030247e  ldrb       r0, [r6, #1]
00302480  cmp        r0, #1
00302482  beq        #0x302492
00302484  lsl.w      sl, r4, #2
00302488  movs       r0, #0x10
0030248a  str        r0, [sp, #4]
0030248c  mvn        sb, #0xf0000000
00302490  b          #0x30249e
00302492  lsl.w      sl, r4, #1
00302496  movs       r0, #0
00302498  str        r0, [sp, #4]
0030249a  movw       sb, #0xffff
0030249e  ldr        r0, [r7, #0x14]
003024a0  add.w      r0, r0, sl, lsr #9
003024a4  str        r0, [sp, #0xc]
003024a6  ubfx       fp, sl, #0, #9
003024aa  movs       r3, #0x2d
003024ac  movs       r2, #0
003024ae  mov        r1, r2
003024b0  mov        r0, r2
003024b2  bl         #0x30204c
003024b6  str        r0, [sp, #0x10]
003024b8  ldr        r1, [r7, #4]
003024ba  ldr        r0, [sp, #0xc]
003024bc  add.w      r8, r1, r0
003024c0  ldr        r0, [pc, #0x74]
003024c2  ldr        r0, [r0]
003024c4  cmp        r0, r8
003024c6  beq        #0x302502
003024c8  movs       r3, #0
003024ca  movs       r2, #1
003024cc  ldr        r1, [pc, #0x6c]
003024ce  mov        r0, r8
003024d0  ldr.w      ip, [pc, #0x6c]
003024d4  str        r6, [sp]
003024d6  ldr.w      ip, [ip]
003024da  blx        ip
003024dc  str        r0, [sp, #8]
003024de  ldr        r0, [sp, #8]
003024e0  cbz        r0, #0x3024fc
003024e2  movs       r0, #2
003024e4  strb       r0, [r7, #1]
003024e6  movs       r0, #0
003024e8  ldr        r1, [pc, #0x4c]
003024ea  str        r0, [r1]
003024ec  movs       r3, #0x2e
003024ee  movs       r2, #0
003024f0  mov        r1, r2
003024f2  ldr        r0, [sp, #0x10]
003024f4  bl         #0x30204c
003024f8  movs       r0, #0
003024fa  b          #0x30245a
003024fc  ldr        r0, [pc, #0x38]
003024fe  str.w      r8, [r0]
00302502  ldr        r0, [pc, #0x38]
00302504  add        r0, fp
00302506  ldrh       r5, [r0, #2]
00302508  ldr        r0, [sp, #4]
0030250a  lsl.w      r0, r5, r0
0030250e  bfc        r0, #0, #0x10
00302512  ldr        r1, [pc, #0x28]
00302514  ldrh.w     r1, [r1, fp]
00302518  adds       r5, r0, r1
0030251a  and.w      r5, r5, sb
0030251e  movs       r3, #0x2e
00302520  movs       r2, #0
00302522  mov        r1, r2
00302524  ldr        r0, [sp, #0x10]
00302526  bl         #0x30204c
0030252a  bic        r0, sb, #7
0030252e  cmp        r0, r5
00302530  bhi        #0x302534
00302532  movs       r5, #0
00302534  mov        r0, r5
00302536  b          #0x30245a
00302538  cmp        r7, #0x2c
0030253a  movs       r0, r4
0030253c  adds       r0, #0x6c
0030253e  movs       r0, r6
00302540  cmp        r7, #0x38
00302542  movs       r0, r4
00302544  push       {r4, r5, r6, r7, lr}
00302546  mov        r3, r0
00302548  mov        r5, r1
0030254a  movs       r1, #0
0030254c  movs       r2, #0
0030254e  b          #0x302590
00302550  ldr        r0, [pc, #0x60]
00302552  lsls       r0, r2
00302554  and        r0, r0, #0x80000000
00302558  cbz        r0, #0x30258c
0030255a  adds       r0, r2, #1
0030255c  ldr        r7, [pc, #0x54]
0030255e  lsls       r7, r0
00302560  and        r0, r7, #0x80000000
00302564  cbz        r0, #0x30258c
00302566  ldrh       r0, [r5, r1]
00302568  sxth       r4, r0
0030256a  cbnz       r4, #0x30256e
0030256c  b          #0x302594
0030256e  adds       r0, r2, #1
00302570  ldrb       r6, [r3, r0]
00302572  ldrb       r0, [r3, r2]
00302574  add.w      r0, r0, r6, lsl #8
00302578  sxth       r6, r0
0030257a  cmp        r4, r6
0030257c  bne        #0x302584
0030257e  adds       r0, r1, #2
00302580  uxtb       r1, r0
00302582  b          #0x302588
00302584  movs       r0, #0
00302586  pop        {r4, r5, r6, r7, pc}
00302588  adds       r0, r2, #1
0030258a  uxtb       r2, r0
0030258c  adds       r0, r2, #1
0030258e  uxtb       r2, r0
00302590  cmp        r2, #0x20
00302592  blt        #0x302550
00302594  nop        
00302596  mov        r7, r1
00302598  add.w      r0, r1, r7, lsr #31
0030259c  asrs       r0, r0, #1
0030259e  sub.w      r0, r1, r0, lsl #1
003025a2  cbnz       r0, #0x3025ae
003025a4  mov        ip, r1
003025a6  add.w      r0, ip, ip, lsr #31
003025aa  asrs       r0, r0, #1
003025ac  b          #0x3025b0
003025ae  movs       r0, #0
003025b0  uxtb       r0, r0
003025b2  b          #0x302586
003025b4  .data      ; cfff
003025b6  ldrb       r3, [r4, #0x1f]
003025b8  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
003025bc  mov        r8, r0
003025be  mov        r7, r1
003025c0  ldr.w      sl, [r8, #8]
003025c4  mov        r1, sp
003025c6  mov        r0, sl
003025c8  bl         #0x302400
003025cc  mov.w      sb, #0
003025d0  movs       r4, #0
003025d2  movs       r3, #0x2d
003025d4  movs       r2, #0
003025d6  mov        r1, r2
003025d8  mov        r0, r2
003025da  bl         #0x30204c
003025de  mov        fp, r0
003025e0  b          #0x302638
003025e2  movs       r1, #0x70
003025e4  mov        r0, r8
003025e6  bl         #0x302094
003025ea  mov        r6, r0
003025ec  cbz        r6, #0x3025fa
003025ee  ldrb       r0, [r6, #0xb]
003025f0  cmp        r0, #0xf
003025f2  bne        #0x3025fa
003025f4  ldrb       r0, [r6]
003025f6  cmp        r0, #0xe5
003025f8  bne        #0x302608
003025fa  ldrh.w     r0, [r7, r4, lsl #1]
003025fe  cbnz       r0, #0x302604
00302600  movs       r5, #1
00302602  b          #0x302606
00302604  movs       r5, #0
00302606  b          #0x30263a
00302608  add.w      r1, r7, r4, lsl #1
0030260c  mov        r0, r6
0030260e  bl         #0x302f56
00302612  mov        sb, r0
00302614  cmp.w      sb, #0
00302618  bne        #0x30261e
0030261a  movs       r5, #0
0030261c  b          #0x30263a
0030261e  cmp.w      sb, #0xd
00302622  bne        #0x302634
00302624  add.w      r0, r4, #0xd
00302628  uxth       r4, r0
0030262a  ldrh.w     r0, [r7, r4, lsl #1]
0030262e  cbnz       r0, #0x302638
00302630  movs       r5, #1
00302632  b          #0x30263a
00302634  movs       r5, #1
00302636  b          #0x30263a
00302638  b          #0x3025e2
0030263a  nop        
0030263c  mov        r1, sp
0030263e  mov        r0, sl
00302640  bl         #0x302076
00302644  movs       r3, #0x2e
00302646  movs       r2, #0
00302648  mov        r1, r2
0030264a  mov        r0, fp
0030264c  bl         #0x30204c
00302650  mov        r0, r5
00302652  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302656  mov        r2, r0
00302658  movs       r1, #0
0030265a  b          #0x30266c
0030265c  adds       r0, r1, #1
0030265e  ldrh.w     r0, [r2, r0, lsl #1]
00302662  cbnz       r0, #0x302668
00302664  mov        r0, r1
00302666  bx         lr
00302668  adds       r0, r1, #1
0030266a  uxth       r1, r0
0030266c  cmp        r1, #0xff
0030266e  ble        #0x30265c
00302670  movs       r0, #0
00302672  b          #0x302666
00302674  push.w     {r4, r5, r6, r7, r8, lr}
00302678  ldrb       r2, [r1]
0030267a  ldr        r4, [r1, #0x24]
0030267c  and        r2, r2, #0x7f
00302680  cmp        r2, #2
00302682  beq        #0x30269a
00302684  movs       r5, #0
00302686  cbz        r4, #0x3026be
00302688  ldrd       r3, r2, [r4, #4]
0030268c  cmp        r2, r3
0030268e  bhs        #0x3026be
00302690  mov        r0, r4
00302692  pop.w      {r4, r5, r6, r7, r8, lr}
00302696  b.w        #0x302f60
0030269a  ldrd       r3, r2, [r4]
0030269e  cmp        r2, r3
003026a0  bhs        #0x3026b2
003026a2  ldr        r1, [r1, #0x14]
003026a4  bl         #0x302448
003026a8  ldr        r1, [r4, #4]
003026aa  adds       r1, r1, #1
003026ac  str        r1, [r4, #4]
003026ae  pop.w      {r4, r5, r6, r7, r8, pc}
003026b2  bl         #0x302f4c
003026b6  ldr        r1, [r4, #4]
003026b8  adds       r1, r1, #1
003026ba  str        r1, [r4, #4]
003026bc  b          #0x3026ae
003026be  cbz        r4, #0x3026dc
003026c0  ldrb       r2, [r4, #0xd]
003026c2  cmp        r2, #0xff
003026c4  beq        #0x3026dc
003026c6  ldr        r3, [r4]
003026c8  ldr.w      r6, [r3, r2, lsl #2]
003026cc  cmp        r6, #0
003026ce  beq        #0x3026d8
003026d0  bge        #0x3026f6
003026d2  mov.w      r5, #2
003026d6  b          #0x3026dc
003026d8  mov.w      r5, #1
003026dc  ldr        r1, [r1, #0x14]
003026de  bl         #0x302448
003026e2  cbz        r0, #0x3026fa
003026e4  cbz        r4, #0x3026ec
003026e6  ldr        r1, [r4, #8]
003026e8  adds       r1, r1, #1
003026ea  str        r1, [r4, #8]
003026ec  cmp        r5, #0
003026ee  beq        #0x3026ae
003026f0  cmp        r5, #1
003026f2  beq        #0x3026fe
003026f4  b          #0x302720
003026f6  mov        r0, r6
003026f8  b          #0x3026ae
003026fa  movs       r0, #0
003026fc  b          #0x3026ae
003026fe  ldrb       r1, [r4, #0xd]
00302700  ldr        r2, [r4]
00302702  subs       r3, r1, #1
00302704  ldr.w      r3, [r2, r3, lsl #2]
00302708  adds       r3, r3, #1
0030270a  cmp        r3, r0
0030270c  bne        #0x302716
0030270e  ldr        r3, [pc, #0x58]
00302710  str.w      r3, [r2, r1, lsl #2]
00302714  b          #0x302720
00302716  str.w      r0, [r2, r1, lsl #2]
0030271a  ldrb       r1, [r4, #0xd]
0030271c  adds       r1, r1, #1
0030271e  strb       r1, [r4, #0xd]
00302720  cmp        r5, #2
00302722  bne        #0x302748
00302724  ldrb       r1, [r4, #0xd]
00302726  ldr        r2, [r4]
00302728  subs       r3, r1, #1
0030272a  ldr.w      r7, [r2, r3, lsl #2]
0030272e  bic        r3, r6, #0x80000000
00302732  adds       r3, r3, #1
00302734  add        r3, r7
00302736  cmp        r3, r0
00302738  bne        #0x302744
0030273a  adds       r6, r6, #1
0030273c  str.w      r6, [r2, r1, lsl #2]
00302740  movs       r5, #0
00302742  b          #0x302748
00302744  adds       r1, r1, #1
00302746  strb       r1, [r4, #0xd]
00302748  ldrb       r1, [r4, #0xd]
0030274a  cmp        r1, #0x80
0030274c  beq        #0x302754
0030274e  cmp        r5, #2
00302750  beq        #0x30275a
00302752  b          #0x302760
00302754  movs       r1, #0xff
00302756  strb       r1, [r4, #0xd]
00302758  b          #0x302760
0030275a  ldr        r2, [r4]
0030275c  str.w      r0, [r2, r1, lsl #2]
00302760  ldr        r1, [r4, #4]
00302762  adds       r1, r1, #1
00302764  str        r1, [r4, #4]
00302766  b          #0x3026ae
00302768  movs       r1, r0
0030276a  strh       r0, [r0]
0030276c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302770  sub        sp, #0xc
00302772  mov        r8, r0
00302774  mov        r5, r1
00302776  mov        r7, r3
00302778  ldr.w      r6, [r8, #8]
0030277c  ldrb.w     r1, [r6, #0x78]
00302780  add.w      r0, r6, #0x30
00302784  ldr.w      r0, [r0, r1, lsl #3]
00302788  str        r0, [r6, #0x7c]
0030278a  movs       r1, #0
0030278c  ldrb.w     r2, [r6, #0x78]
00302790  add.w      r0, r6, #0x30
00302794  add.w      r0, r0, r2, lsl #3
00302798  str        r1, [r0, #4]
0030279a  movs       r0, #0
0030279c  str.w      r0, [r6, #0x80]
003027a0  cbnz       r5, #0x3027a8
003027a2  add        sp, #0x1c
003027a4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003027a8  movs       r0, #0xe0
003027aa  strb.w     r0, [r6, #0x84]
003027ae  ldrh       r0, [r5]
003027b0  movw       r1, #0xfeff
003027b4  cmp        r0, r1
003027b6  beq        #0x3027c6
003027b8  cmp        r7, #0x20
003027ba  bne        #0x3027c0
003027bc  movs       r0, #0xb
003027be  b          #0x3027c2
003027c0  movs       r0, #8
003027c2  mov        fp, r0
003027c4  b          #0x3027ce
003027c6  mov        r0, r5
003027c8  bl         #0x302656
003027cc  mov        fp, r0
003027ce  b          #0x3028ae
003027d0  movs       r3, #0x2d
003027d2  movs       r2, #0
003027d4  mov        r1, r2
003027d6  mov        r0, r2
003027d8  bl         #0x30204c
003027dc  str        r0, [sp, #8]
003027de  movs       r1, #0x6e
003027e0  mov        r0, r8
003027e2  bl         #0x302094
003027e6  mov        r4, r0
003027e8  cbnz       r4, #0x3027ec
003027ea  b          #0x3028b0
003027ec  ldrb       r0, [r4]
003027ee  cbnz       r0, #0x3027f4
003027f0  movs       r4, #0
003027f2  b          #0x3028b0
003027f4  ldrb.w     r2, [r8, #1]
003027f8  movs       r1, #1
003027fa  mov        r0, r4
003027fc  bl         #0x302388
00302800  cmp        r0, #0
00302802  ble        #0x3028a2
00302804  ldrb.w     r0, [r8, #1]
00302808  cmp        r0, #2
0030280a  bne        #0x302830
0030280c  ldrb       r0, [r4, #1]
0030280e  str        r0, [sp, #4]
00302810  ldrb       r0, [r4, #4]
00302812  str        r0, [sp]
00302814  mov        r1, r5
00302816  mov        r0, r8
00302818  ldr        r2, [sp, #4]
0030281a  bl         #0x302ab0
0030281e  mov        sl, r0
00302820  cmp.w      sl, #0
00302824  beq        #0x3028a2
00302826  ldr        r0, [sp]
00302828  ands       r0, r7
0030282a  cmp        r0, r7
0030282c  bne        #0x3028a2
0030282e  b          #0x3028b0
00302830  ldrh       r0, [r5]
00302832  movw       r1, #0xfeff
00302836  cmp        r0, r1
00302838  beq        #0x302856
0030283a  ldrb       r0, [r4, #0xb]
0030283c  cmp        r0, #0xf
0030283e  beq        #0x302856
00302840  movs       r3, #2
00302842  mov        r2, fp
00302844  mov        r1, r5
00302846  mov        r0, r4
00302848  bl         #0x302062
0030284c  cbnz       r0, #0x302856
0030284e  ldrb       r0, [r4, #0xb]
00302850  cmp        r0, r7
00302852  bne        #0x302856
00302854  b          #0x3028b0
00302856  ldrh       r0, [r5]
00302858  movw       r1, #0xfeff
0030285c  cmp        r0, r1
0030285e  bne        #0x3028a2
00302860  ldrb       r0, [r4, #0xb]
00302862  cmp        r0, #0xf
00302864  bne        #0x3028a2
00302866  adds       r1, r5, #2
00302868  mov        r0, r4
0030286a  bl         #0x302f56
0030286e  mov        sb, r0
00302870  cmp.w      sb, #0
00302874  ble        #0x3028a2
00302876  cmp.w      sb, #0xd
0030287a  bne        #0x302896
0030287c  add.w      r1, r5, #0x1c
00302880  mov        r0, r8
00302882  bl         #0x3025b8
00302886  cmp        r0, #1
00302888  bne        #0x3028a2
0030288a  movs       r1, #0x6e
0030288c  mov        r0, r8
0030288e  bl         #0x302094
00302892  mov        r4, r0
00302894  b          #0x3028b0
00302896  movs       r1, #0x6e
00302898  mov        r0, r8
0030289a  bl         #0x302094
0030289e  mov        r4, r0
003028a0  b          #0x3028b0
003028a2  movs       r3, #0x2e
003028a4  movs       r2, #0
003028a6  mov        r1, r2
003028a8  ldr        r0, [sp, #8]
003028aa  bl         #0x30204c
003028ae  b          #0x3027d0
003028b0  nop        
003028b2  cbnz       r4, #0x3028c4
003028b4  movs       r3, #0x2e
003028b6  movs       r2, #0
003028b8  mov        r1, r2
003028ba  ldr        r0, [sp, #8]
003028bc  bl         #0x30204c
003028c0  movs       r0, #0
003028c2  b          #0x3027a2
003028c4  mov        r0, r8
003028c6  bl         #0x302360
003028ca  mov        r4, r0
003028cc  movs       r3, #0
003028ce  movs       r2, #0x20
003028d0  mov        r1, r4
003028d2  ldr        r0, [sp, #0x14]
003028d4  bl         #0x302062
003028d8  movs       r3, #0x2e
003028da  movs       r2, #0
003028dc  mov        r1, r2
003028de  ldr        r0, [sp, #8]
003028e0  bl         #0x30204c
003028e4  ldr        r0, [sp, #0x14]
003028e6  b          #0x3027a2
003028e8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
003028ec  mov        sl, r0
003028ee  mov        r6, r1
003028f0  ldr.w      r4, [sl, #8]
003028f4  mov.w      r8, #0
003028f8  movs       r5, #2
003028fa  movs       r0, #0
003028fc  strb.w     r0, [r4, #0x84]
00302900  ldrb.w     r0, [r4, #0x78]
00302904  add.w      r0, r4, r0, lsl #3
00302908  ldr.w      sb, [r0, #0x34]
0030290c  b          #0x302954
0030290e  add.w      r0, r6, r8
00302912  lsrs       r7, r0, #1
00302914  movs       r2, #0
00302916  movs       r3, #0x2d
00302918  mov        r1, r2
0030291a  mov        r0, r2
0030291c  bl         #0x30204c
00302920  mov        fp, r0
00302922  lsls       r0, r7, #9
00302924  str.w      r0, [r4, #0x80]
00302928  ldrb.w     r1, [r4, #0x78]
0030292c  add        r0, sb
0030292e  add.w      r1, r4, r1, lsl #3
00302932  str        r0, [r1, #0x34]
00302934  movs       r1, #0x70
00302936  mov        r0, sl
00302938  bl         #0x302094
0030293c  cbz        r0, #0x302974
0030293e  ldr        r0, [r0]
00302940  cbz        r0, #0x302984
00302942  cbz        r5, #0x30299c
00302944  movs       r5, #1
00302946  mov        r8, r7
00302948  movs       r2, #0
0030294a  movs       r3, #0x2e
0030294c  mov        r1, r2
0030294e  mov        r0, fp
00302950  bl         #0x30204c
00302954  add.w      r0, r8, #1
00302958  cmp        r0, r6
0030295a  blo        #0x30290e
0030295c  lsls       r0, r6, #9
0030295e  str.w      r0, [r4, #0x80]
00302962  ldrb.w     r1, [r4, #0x78]
00302966  add        r0, sb
00302968  add.w      r1, r4, r1, lsl #3
0030296c  str        r0, [r1, #0x34]
0030296e  movs       r0, #1
00302970  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00302974  movs       r2, #0
00302976  movs       r3, #0x2e
00302978  mov        r1, r2
0030297a  mov        r0, fp
0030297c  bl         #0x30204c
00302980  movs       r0, #0
00302982  b          #0x302970
00302984  mov        r6, r7
00302986  cmp        r5, #1
00302988  beq        #0x30298e
0030298a  movs       r5, #0
0030298c  b          #0x302948
0030298e  movs       r2, #0
00302990  movs       r3, #0x2e
00302992  mov        r1, r2
00302994  mov        r0, fp
00302996  bl         #0x30204c
0030299a  b          #0x30295c
0030299c  movs       r2, #0
0030299e  movs       r3, #0x2e
003029a0  mov        r1, r2
003029a2  mov        r0, fp
003029a4  bl         #0x30204c
003029a8  b          #0x30295c
003029aa  mov        r2, r0
003029ac  cmp        r1, #2
003029ae  bne        #0x3029b4
003029b0  ldrb       r0, [r2, #4]
003029b2  bx         lr
003029b4  ldrb       r0, [r2, #0xb]
003029b6  b          #0x3029b2
003029b8  push.w     {r4, r5, r6, r7, r8, lr}
003029bc  mov        r7, r0
003029be  ldr        r4, [r7, #8]
003029c0  ldr        r6, [r4, #0x7c]
003029c2  movs       r5, #0
003029c4  mov        r1, r6
003029c6  mov        r0, r7
003029c8  bl         #0x302448
003029cc  cbz        r0, #0x3029d4
003029ce  adds       r5, r5, #1
003029d0  mov        r6, r0
003029d2  b          #0x3029c4
003029d4  ldrb       r0, [r4, #1]
003029d6  cbz        r0, #0x3029de
003029d8  movs       r0, #0
003029da  pop.w      {r4, r5, r6, r7, r8, pc}
003029de  cmp        r6, #1
003029e0  beq        #0x302a12
003029e2  ldrh       r1, [r4, #0x10]
003029e4  ldrb.w     r0, [r4, #0x78]
003029e8  add.w      r0, r4, r0, lsl #3
003029ec  ldr        r0, [r0, #0x34]
003029ee  lsls       r2, r1, #9
003029f0  udiv       r0, r0, r2
003029f4  add        r0, r5
003029f6  muls       r0, r1, r0
003029f8  lsls       r0, r0, #9
003029fa  str        r6, [r4, #0x7c]
003029fc  ldrb.w     r2, [r4, #0x78]
00302a00  add.w      r2, r4, r2, lsl #3
00302a04  str        r0, [r2, #0x34]
00302a06  mov        r0, r7
00302a08  bl         #0x302f6a
00302a0c  cbz        r0, #0x302a18
00302a0e  mov        r0, r6
00302a10  b          #0x3029da
00302a12  ldrh       r1, [r4, #0x20]
00302a14  movs       r0, #0
00302a16  b          #0x3029fa
00302a18  movs       r0, #0
00302a1a  b          #0x3029da
00302a1c  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00302a20  mov        r7, r0
00302a22  mov        r4, r1
00302a24  mov        sb, r2
00302a26  mov.w      r8, #0
00302a2a  cbz        r4, #0x302a32
00302a2c  ldrb       r0, [r7, #1]
00302a2e  cmp        r0, #2
00302a30  bne        #0x302a40
00302a32  mov        r2, sb
00302a34  mov        r1, r4
00302a36  mov        r0, r7
00302a38  bl         #0x301904
00302a3c  mov        r8, r0
00302a3e  b          #0x302aa6
00302a40  ldrh       r0, [r4]
00302a42  movw       r1, #0xfeff
00302a46  cmp        r0, r1
00302a48  beq        #0x302a84
00302a4a  mov        r0, r7
00302a4c  bl         #0x302360
00302a50  mov        r5, r0
00302a52  cbnz       r5, #0x302a5a
00302a54  movs       r0, #0
00302a56  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00302a5a  movs       r3, #2
00302a5c  movs       r2, #0xb
00302a5e  mov        r1, r4
00302a60  mov        r0, r5
00302a62  bl         #0x302062
00302a66  cbnz       r0, #0x302aa6
00302a68  ldr        r0, [pc, #0x40]
00302a6a  ldrb       r0, [r0]
00302a6c  and        r0, r0, #1
00302a70  cbnz       r0, #0x302a78
00302a72  ldrb       r0, [r5]
00302a74  cmp        r0, #0x2e
00302a76  beq        #0x302a7e
00302a78  ldr.w      r8, [r4, #8]
00302a7c  b          #0x302aa6
00302a7e  mov.w      r8, #0
00302a82  b          #0x302aa6
00302a84  mov        r2, sb
00302a86  mov        r1, r4
00302a88  mov        r0, r7
00302a8a  bl         #0x301904
00302a8e  mov        r8, r0
00302a90  cmp.w      r8, #0
00302a94  beq        #0x302aa6
00302a96  adds       r1, r4, #2
00302a98  mov        r0, r7
00302a9a  bl         #0x3025b8
00302a9e  mov        r6, r0
00302aa0  cbnz       r6, #0x302aa6
00302aa2  mov.w      r8, #0
00302aa6  bic        r0, r8, #0xff000000
00302aaa  b          #0x302a56
00302aac  cmp        r7, #0x33
00302aae  movs       r0, r4
00302ab0  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302ab4  sub        sp, #0x3c
00302ab6  mov        fp, r0
00302ab8  mov        r7, r1
00302aba  mov        r8, r2
00302abc  movs       r3, #1
00302abe  movs       r2, #0x24
00302ac0  movs       r1, #0
00302ac2  add        r0, sp, #8
00302ac4  bl         #0x302062
00302ac8  movs       r0, #0
00302aca  str        r0, [sp]
00302acc  mov        sb, r0
00302ace  ldr.w      r0, [fp, #8]
00302ad2  str        r0, [sp, #0x38]
00302ad4  add        r1, sp, #0x2c
00302ad6  ldr        r0, [sp, #0x38]
00302ad8  bl         #0x302400
00302adc  movs       r1, #0
00302ade  ldr        r0, [sp, #0x38]
00302ae0  strb.w     r1, [r0, #0x84]
00302ae4  movs       r4, #0
00302ae6  b          #0x302b8e
00302ae8  movs       r1, #0x6e
00302aea  mov        r0, fp
00302aec  bl         #0x302094
00302af0  mov        r6, r0
00302af2  cbz        r6, #0x302b0e
00302af4  ldrb       r0, [r6]
00302af6  cmp        r0, #0xc0
00302af8  blt        #0x302b0e
00302afa  cmp        r4, #1
00302afc  bne        #0x302b1e
00302afe  ldr        r0, [pc, #0x128]
00302b00  ldrb       r0, [r0]
00302b02  and        r0, r0, #1
00302b06  cbnz       r0, #0x302b1e
00302b08  ldrh       r0, [r6, #2]
00302b0a  cmp        r0, #0x2e
00302b0c  bne        #0x302b1e
00302b0e  add        r1, sp, #0x2c
00302b10  ldr        r0, [sp, #0x38]
00302b12  bl         #0x302076
00302b16  movs       r0, #0
00302b18  add        sp, #0x3c
00302b1a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302b1e  cbz        r7, #0x302b6e
00302b20  ldrb       r0, [r6]
00302b22  cmp        r0, #0xc1
00302b24  bne        #0x302b6e
00302b26  ldr        r0, [sp]
00302b28  cbnz       r0, #0x302b6e
00302b2a  movs       r5, #0
00302b2c  b          #0x302b68
00302b2e  add.w      r0, sb, #1
00302b32  ldrh.w     r0, [r7, r0, lsl #1]
00302b36  cbnz       r0, #0x302b3e
00302b38  movs       r0, #1
00302b3a  str        r0, [sp]
00302b3c  b          #0x302b6c
00302b3e  add.w      r0, sb, #1
00302b42  ldrh.w     r1, [r7, r0, lsl #1]
00302b46  adds       r0, r5, #1
00302b48  ldrh.w     r0, [r6, r0, lsl #1]
00302b4c  cmp        r1, r0
00302b4e  beq        #0x302b5c
00302b50  add        r1, sp, #0x2c
00302b52  ldr        r0, [sp, #0x38]
00302b54  bl         #0x302076
00302b58  movs       r0, #0
00302b5a  b          #0x302b18
00302b5c  adds       r0, r5, #1
00302b5e  uxtb       r5, r0
00302b60  add.w      r0, sb, #1
00302b64  uxth.w     sb, r0
00302b68  cmp        r5, #0xf
00302b6a  blt        #0x302b2e
00302b6c  nop        
00302b6e  sub.w      r0, r8, #2
00302b72  cmp        r0, r4
00302b74  bne        #0x302b8a
00302b76  cmp.w      r8, #2
00302b7a  ble        #0x302b8a
00302b7c  movs       r3, #0
00302b7e  movs       r2, #6
00302b80  add.w      r1, r6, #0x1a
00302b84  add        r0, sp, #8
00302b86  bl         #0x302062
00302b8a  adds       r0, r4, #1
00302b8c  sxth       r4, r0
00302b8e  cmp        r4, r8
00302b90  blt        #0x302ae8
00302b92  movs       r3, #0
00302b94  movs       r2, #0x1e
00302b96  adds       r1, r6, #2
00302b98  add.w      r0, sp, #0xe
00302b9c  bl         #0x302062
00302ba0  mov.w      sl, #0
00302ba4  movs       r4, #0x11
00302ba6  b          #0x302bc8
00302ba8  add        r0, sp, #8
00302baa  ldrh.w     r0, [r0, r4, lsl #1]
00302bae  cbz        r0, #0x302bb8
00302bb0  add.w      r0, sl, #1
00302bb4  and        sl, r0, #0xff
00302bb8  add        r0, sp, #8
00302bba  ldrh.w     r0, [r0, r4, lsl #1]
00302bbe  cmp        r0, #0x2e
00302bc0  bne        #0x302bc4
00302bc2  b          #0x302bcc
00302bc4  subs       r0, r4, #1
00302bc6  sxth       r4, r0
00302bc8  cmp        r4, #0
00302bca  bge        #0x302ba8
00302bcc  nop        
00302bce  cmp        r4, #0
00302bd0  blt        #0x302c0e
00302bd2  cmp.w      sl, #4
00302bd6  bgt        #0x302c0e
00302bd8  movs       r5, #0
00302bda  b          #0x302c08
00302bdc  adds       r0, r4, #1
00302bde  add        r1, sp, #8
00302be0  ldrb.w     r0, [r1, r0, lsl #1]
00302be4  add        r1, sp, #4
00302be6  strb       r0, [r1, r5]
00302be8  add        r0, sp, #4
00302bea  ldrb       r0, [r0, r5]
00302bec  cmp        r0, #0x61
00302bee  blt        #0x302c00
00302bf0  add        r0, sp, #4
00302bf2  ldrb       r0, [r0, r5]
00302bf4  cmp        r0, #0x7a
00302bf6  bgt        #0x302c00
00302bf8  add        r0, sp, #4
00302bfa  ldrb       r0, [r0, r5]
00302bfc  subs       r0, #0x20
00302bfe  strb       r0, [r1, r5]
00302c00  adds       r0, r5, #1
00302c02  uxtb       r5, r0
00302c04  adds       r0, r4, #1
00302c06  sxth       r4, r0
00302c08  cmp        r5, #3
00302c0a  blt        #0x302bdc
00302c0c  b          #0x302c1c
00302c0e  movs       r0, #0x20
00302c10  strb.w     r0, [sp, #4]
00302c14  strb.w     r0, [sp, #5]
00302c18  strb.w     r0, [sp, #6]
00302c1c  add        r1, sp, #0x2c
00302c1e  ldr        r0, [sp, #0x38]
00302c20  bl         #0x302076
00302c24  ldr        r0, [sp, #4]
00302c26  b          #0x302b18
00302c28  cmp        r7, #0x33
00302c2a  movs       r0, r4
00302c2c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302c30  sub        sp, #0x14
00302c32  mov        sb, r0
00302c34  mov        r5, r2
00302c36  mov        r7, r3
00302c38  ldr.w      r4, [sb, #8]
00302c3c  ldr        r1, [pc, #0x19c]
00302c3e  ldr        r0, [sp, #0x18]
00302c40  cmp        r0, r1
00302c42  bne        #0x302c4a
00302c44  movs       r0, #0
00302c46  ldr        r1, [pc, #0x198]
00302c48  str        r0, [r1]
00302c4a  ldr        r0, [r5, #0x1c]
00302c4c  lsrs       r0, r0, #9
00302c4e  ldrh       r1, [r4, #0x10]
00302c50  udiv       r2, r0, r1
00302c54  mls        r1, r1, r2, r0
00302c58  ldr        r0, [r5, #0x14]
00302c5a  subs       r0, r0, #2
00302c5c  ldrh       r2, [r4, #0x10]
00302c5e  mla        r0, r0, r2, r1
00302c62  str        r0, [sp, #0xc]
00302c64  ldr        r0, [sp, #0xc]
00302c66  add        r0, r7
00302c68  ldr        r1, [r4, #0x24]
00302c6a  cmp        r0, r1
00302c6c  bls        #0x302c76
00302c6e  movs       r0, #0
00302c70  add        sp, #0x24
00302c72  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302c76  ldr        r1, [r4, #0x1c]
00302c78  ldr        r0, [sp, #0xc]
00302c7a  add        r0, r1
00302c7c  ldr        r1, [r4, #4]
00302c7e  adds       r6, r0, r1
00302c80  ldr        r0, [pc, #0x160]
00302c82  ldr        r0, [r0]
00302c84  cmp        r6, r0
00302c86  blo        #0x302c8e
00302c88  ldr        r0, [pc, #0x15c]
00302c8a  ldr        r0, [r0]
00302c8c  add        r6, r0
00302c8e  mov.w      r8, #0
00302c92  mov        fp, r7
00302c94  ldr        r0, [r5, #0x1c]
00302c96  lsrs       r0, r0, #9
00302c98  ldrh       r1, [r4, #0x10]
00302c9a  udiv       r2, r0, r1
00302c9e  mls        sl, r1, r2, r0
00302ca2  cmp.w      sl, #0
00302ca6  beq        #0x302ce4
00302ca8  add.w      r0, sl, r7
00302cac  ldrh       r1, [r4, #0x10]
00302cae  cmp        r0, r1
00302cb0  bls        #0x302cbe
00302cb2  ldrh       r0, [r4, #0x10]
00302cb4  sub.w      r8, r0, sl
00302cb8  sub.w      fp, r7, r8
00302cbc  b          #0x302cc4
00302cbe  mov        r8, r7
00302cc0  mov.w      fp, #0
00302cc4  movs       r3, #0
00302cc6  mov        r2, r8
00302cc8  str.w      sb, [sp]
00302ccc  mov        r0, r6
00302cce  ldr.w      ip, [pc, #0x11c]
00302cd2  ldr        r1, [sp, #0x18]
00302cd4  ldr.w      ip, [ip]
00302cd8  blx        ip
00302cda  cbz        r0, #0x302ce4
00302cdc  movs       r0, #2
00302cde  strb       r0, [r4, #1]
00302ce0  movs       r0, #0
00302ce2  b          #0x302c70
00302ce4  ldrh       r0, [r4, #0x10]
00302ce6  udiv       r0, fp, r0
00302cea  str        r0, [sp, #8]
00302cec  ldr        r0, [sp, #8]
00302cee  cbz        r0, #0x302d5a
00302cf0  movs       r0, #0
00302cf2  str        r0, [sp, #0x10]
00302cf4  b          #0x302d52
00302cf6  ldr        r1, [r4, #0x1c]
00302cf8  ldr        r0, [r5, #0x14]
00302cfa  subs       r0, r0, #2
00302cfc  ldrh       r2, [r4, #0x10]
00302cfe  mla        r0, r0, r2, r1
00302d02  ldr        r1, [r4, #4]
00302d04  adds       r6, r0, r1
00302d06  ldr        r0, [pc, #0xdc]
00302d08  ldr        r0, [r0]
00302d0a  cmp        r6, r0
00302d0c  blo        #0x302d14
00302d0e  ldr        r0, [pc, #0xd8]
00302d10  ldr        r0, [r0]
00302d12  add        r6, r0
00302d14  str.w      sb, [sp]
00302d18  ldrh       r2, [r4, #0x10]
00302d1a  ldr        r0, [sp, #0x10]
00302d1c  mla        r0, r0, r2, r8
00302d20  ldr        r3, [sp, #0x18]
00302d22  add.w      r1, r3, r0, lsl #9
00302d26  movs       r3, #0
00302d28  mov        r0, r6
00302d2a  ldr.w      ip, [pc, #0xc0]
00302d2e  ldr.w      ip, [ip]
00302d32  blx        ip
00302d34  str        r0, [sp, #4]
00302d36  ldr        r0, [sp, #4]
00302d38  cbz        r0, #0x302d42
00302d3a  movs       r0, #2
00302d3c  strb       r0, [r4, #1]
00302d3e  movs       r0, #0
00302d40  b          #0x302c70
00302d42  mov        r0, sb
00302d44  ldr        r1, [r5, #0x14]
00302d46  bl         #0x302448
00302d4a  str        r0, [r5, #0x14]
00302d4c  ldr        r0, [sp, #0x10]
00302d4e  adds       r0, r0, #1
00302d50  str        r0, [sp, #0x10]
00302d52  ldr        r1, [sp, #8]
00302d54  ldr        r0, [sp, #0x10]
00302d56  cmp        r0, r1
00302d58  blo        #0x302cf6
00302d5a  ldrh       r0, [r4, #0x10]
00302d5c  udiv       r1, fp, r0
00302d60  mls        fp, r0, r1, fp
00302d64  cmp.w      fp, #0
00302d68  bne        #0x302d6e
00302d6a  movs       r0, #1
00302d6c  b          #0x302c70
00302d6e  add.w      r0, sl, r8
00302d72  ldrh       r1, [r4, #0x10]
00302d74  cmp        r0, r1
00302d76  blo        #0x302d8a
00302d78  mov        r1, r5
00302d7a  mov        r0, sb
00302d7c  bl         #0x302178
00302d80  str        r0, [r5, #0x14]
00302d82  ldr        r0, [r5, #0x14]
00302d84  cbnz       r0, #0x302d8a
00302d86  movs       r0, #0
00302d88  b          #0x302c70
00302d8a  ldr        r1, [r4, #0x1c]
00302d8c  ldr        r0, [r5, #0x14]
00302d8e  subs       r0, r0, #2
00302d90  ldrh       r2, [r4, #0x10]
00302d92  mla        r0, r0, r2, r1
00302d96  ldr        r1, [r4, #4]
00302d98  adds       r6, r0, r1
00302d9a  ldr        r0, [pc, #0x48]
00302d9c  ldr        r0, [r0]
00302d9e  cmp        r6, r0
00302da0  blo        #0x302da8
00302da2  ldr        r0, [pc, #0x44]
00302da4  ldr        r0, [r0]
00302da6  add        r6, r0
00302da8  str.w      sb, [sp]
00302dac  ldrh       r2, [r4, #0x10]
00302dae  ldr        r0, [sp, #8]
00302db0  mla        r0, r0, r2, r8
00302db4  ldr        r2, [sp, #0x18]
00302db6  add.w      r1, r2, r0, lsl #9
00302dba  movs       r3, #0
00302dbc  mov        r2, fp
00302dbe  mov        r0, r6
00302dc0  ldr.w      ip, [pc, #0x28]
00302dc4  ldr.w      ip, [ip]
00302dc8  blx        ip
00302dca  str        r0, [sp, #4]
00302dcc  ldr        r0, [sp, #4]
00302dce  cbz        r0, #0x302dd8
00302dd0  movs       r0, #2
00302dd2  strb       r0, [r4, #1]
00302dd4  movs       r0, #0
00302dd6  b          #0x302c70
00302dd8  movs       r0, #1
00302dda  b          #0x302c70
00302ddc  asrs       r0, r2, #0xf
00302dde  movs       r0, r4
00302de0  cmp        r7, #0x28
00302de2  movs       r0, r4
00302de4  cmp        r7, #0x14
00302de6  movs       r0, r4
00302de8  cmp        r7, #0x18
00302dea  movs       r0, r4
00302dec  cmp        r7, #0x38
00302dee  movs       r0, r4
00302df0  push       {r4, r5, r6, r7, lr}
00302df2  mov        r6, r0
00302df4  movs       r0, #0
00302df6  ldrh       r4, [r2]
00302df8  cmp        r4, #0
00302dfa  beq        #0x302e3c
00302dfc  movs       r4, #0
00302dfe  lsls.w     r5, r3, r4
00302e02  bpl        #0x302e32
00302e04  adds       r5, r4, #1
00302e06  lsls.w     r7, r3, r5
00302e0a  bpl        #0x302e32
00302e0c  adds       r7, r6, r4
00302e0e  ldrb       r7, [r7, #1]
00302e10  ldrb       r4, [r6, r4]
00302e12  add.w      r4, r4, r7, lsl #8
00302e16  sxth       r4, r4
00302e18  cmp        r4, #0
00302e1a  beq        #0x302e3a
00302e1c  strh.w     r4, [r1, r0, lsl #1]
00302e20  adds       r0, r0, #1
00302e22  uxtb       r0, r0
00302e24  ldrh       r4, [r2]
00302e26  subs       r4, r4, #1
00302e28  uxth       r4, r4
00302e2a  strh       r4, [r2]
00302e2c  cmp        r4, #0
00302e2e  beq        #0x302e3a
00302e30  uxtb       r4, r5
00302e32  adds       r4, r4, #1
00302e34  uxtb       r4, r4
00302e36  cmp        r4, #0x20
00302e38  blo        #0x302dfe
00302e3a  pop        {r4, r5, r6, r7, pc}
00302e3c  movs       r0, #0
00302e3e  pop        {r4, r5, r6, r7, pc}
00302e40  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00302e44  mov        r7, r0
00302e46  mov        sl, r1
00302e48  movs       r4, #0
00302e4a  movs       r6, #0
00302e4c  str        r2, [sp]
00302e4e  ldrb       r0, [r7, #1]
00302e50  cmp        r0, #2
00302e52  beq        #0x302e60
00302e54  mov.w      sb, #0x70
00302e58  movs       r5, #0xd
00302e5a  ldr.w      r8, [pc, #0x84]
00302e5e  b          #0x302ec2
00302e60  mov.w      sb, #0x6e
00302e64  movs       r5, #0xf
00302e66  mvn        r8, #0xc0000000
00302e6a  b          #0x302ec2
00302e6c  muls       r4, r5, r4
00302e6e  uxth       r0, r4
00302e70  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00302e74  ldrb       r1, [r7, #1]
00302e76  cmp        r1, #2
00302e78  beq        #0x302e86
00302e7a  ldrb       r2, [r0, #0xb]
00302e7c  cmp        r2, #0xf
00302e7e  beq        #0x302e86
00302e80  muls       r4, r5, r4
00302e82  uxth       r0, r4
00302e84  b          #0x302e70
00302e86  cmp        r1, #2
00302e88  bne        #0x302e9a
00302e8a  ldrb       r3, [r0]
00302e8c  add.w      r2, r6, #0xc0
00302e90  cmp        r3, r2
00302e92  beq        #0x302e9a
00302e94  muls       r4, r5, r4
00302e96  uxth       r0, r4
00302e98  b          #0x302e70
00302e9a  cmp        r1, #2
00302e9c  bne        #0x302ea4
00302e9e  ldrb       r1, [r0]
00302ea0  cmp        r1, #0xc0
00302ea2  beq        #0x302ec0
00302ea4  mul        r1, r4, r5
00302ea8  add.w      r1, sl, r1, lsl #1
00302eac  mov        r3, r8
00302eae  mov        r2, sp
00302eb0  bl         #0x302df0
00302eb4  cbz        r0, #0x302ed0
00302eb6  cmp        r0, r5
00302eb8  bne        #0x302ed6
00302eba  adds       r4, r4, #1
00302ebc  uxth       r4, r4
00302ebe  b          #0x302ec2
00302ec0  movs       r6, #1
00302ec2  mov        r1, sb
00302ec4  mov        r0, r7
00302ec6  bl         #0x302094
00302eca  cmp        r0, #0
00302ecc  bne        #0x302e74
00302ece  b          #0x302e6c
00302ed0  muls       r4, r5, r4
00302ed2  uxth       r0, r4
00302ed4  b          #0x302e70
00302ed6  mla        r0, r4, r5, r0
00302eda  uxth       r0, r0
00302edc  b          #0x302e70
00302ede  movs       r0, r0
00302ee0  .data      ; cfff
00302ee2  ldrb       r3, [r4, #0x1f]
00302ee4  push.w     {r4, r5, r6, r7, r8, lr}
00302ee8  mov        r7, r0
00302eea  mov        r5, r1
00302eec  ldr.w      r8, [r7, #8]
00302ef0  ldrb.w     r1, [r8, #0x78]
00302ef4  add.w      r0, r8, #0x30
00302ef8  ldr.w      r6, [r0, r1, lsl #3]
00302efc  cmp        r6, r5
00302efe  bne        #0x302f06
00302f00  movs       r0, #0
00302f02  pop.w      {r4, r5, r6, r7, r8, pc}
00302f06  b          #0x302f22
00302f08  mov        r1, r6
00302f0a  mov        r0, r7
00302f0c  bl         #0x302448
00302f10  mov        r4, r0
00302f12  cbnz       r4, #0x302f18
00302f14  movs       r0, #0
00302f16  b          #0x302f02
00302f18  cmp        r4, r5
00302f1a  bne        #0x302f20
00302f1c  mov        r0, r6
00302f1e  b          #0x302f02
00302f20  mov        r6, r4
00302f22  b          #0x302f08
00302f24  movw       ip, #0x95
00302f28  movt       ip, #0x1204
00302f2c  bx         ip
00302f2e  movw       ip, #0x1b9
00302f32  movt       ip, #0x1200
00302f36  bx         ip
00302f38  movw       ip, #0x27d
00302f3c  movt       ip, #0x1200
00302f40  bx         ip
00302f42  movw       ip, #1
00302f46  movt       ip, #0x1204
00302f4a  bx         ip
00302f4c  movw       ip, #0xe1
00302f50  movt       ip, #0x1206
00302f54  bx         ip
00302f56  movw       ip, #0x261
00302f5a  movt       ip, #0x1204
00302f5e  bx         ip
00302f60  movw       ip, #0x8ad
00302f64  movt       ip, #0xa10
00302f68  bx         ip
00302f6a  movw       ip, #1
00302f6e  movt       ip, #0x1200
00302f72  bx         ip
00302f74  lsls       r5, r2, #5
00302f76  asrs       r0, r0, #8
00302f78  asrs       r1, r7, #0xe
00302f7a  movs       r0, r6
00302f7c  asrs       r1, r1, #0x1e
00302f7e  movs       r0, r6
00302f80  lsls       r1, r0, #0x10
00302f82  lsrs       r2, r0, #8
00302f84  lsrs       r5, r1, #2
00302f86  lsrs       r0, r1, #8
00302f88  lsls       r5, r4, #0x16
00302f8a  lsrs       r6, r0, #8
00302f8c  lsls       r5, r6, #0x12
00302f8e  lsrs       r0, r1, #8
00302f90  lsls       r5, r6, #0x18
00302f92  lsrs       r2, r2, #8
00302f94  lsls       r1, r6, #0x15
00302f96  lsrs       r2, r0, #8
00302f98  lsls       r1, r4, #0x1b
00302f9a  lsrs       r2, r0, #8
00302f9c  lsls       r1, r2, #0x1a
00302f9e  lsrs       r4, r0, #8
00302fa0  subs       r1, r0, r2
00302fa2  movs       r0, r6
00302fa4  asrs       r5, r6, #0x1d
00302fa6  movs       r0, r6
00302fa8  asrs       r1, r7, #0x13
00302faa  movs       r0, r6
00302fac  lsls       r1, r1, #0x10
00302fae  lsrs       r4, r0, #8
00302fb0  lsrs       r5, r4, #0x20
00302fb2  lsrs       r6, r0, #8
00302fb4  asrs       r3, r0, #0x1e
00302fb6  movs       r0, r6
00302fb8  lsls       r7, r2, #0x15
00302fba  lsrs       r6, r0, #8
00302fbc  lsls       r1, r0, #0x10
00302fbe  lsrs       r4, r0, #8
00302fc0  lsls       r1, r2, #0x11
00302fc2  lsrs       r6, r0, #8
00302fc4  lsls       r1, r6, #0x1d
00302fc6  lsrs       r2, r0, #8
00302fc8  lsls       r1, r0, #0x10
00302fca  lsrs       r2, r2, #8
00302fcc  lsls       r1, r1, #0x1d
00302fce  lsrs       r4, r0, #8
00302fd0  lsrs       r1, r4, #2
00302fd2  lsrs       r0, r0, #8
00302fd4  lsls       r5, r3, #0x12
00302fd6  lsrs       r0, r0, #8
00302fd8  lsls       r5, r2, #0x1e
00302fda  lsrs       r0, r2, #8
00302fdc  lsls       r1, r0, #0x10
00302fde  lsrs       r4, r2, #8
00302fe0  lsls       r7, r6, #0x12
00302fe2  lsrs       r4, r2, #8
00302fe4  lsls       r1, r4, #0x12
00302fe6  lsrs       r6, r2, #8
00302fe8  lsls       r7, r7, #0x12
00302fea  lsrs       r6, r2, #8
00302fec  lsls       r1, r3, #0x18
00302fee  lsrs       r6, r2, #8
00302ff0  str        r5, [r1, r1]
00302ff2  movs       r3, r6
00302ff4  ldr        r5, [pc, #0x15c]
00302ff6  lsls       r1, r0, #1
00302ff8  adcs       r7, r2
00302ffa  lsls       r6, r2, #1
00302ffc  adcs       r1, r0
00302ffe  lsls       r3, r0, #1
00303000  ldr        r4, [pc, #0x118]
00303002  muls       r1, r0, r1
00303004  str        r1, [r0, r1]
00303006  lsls       r5, r0, #1
00303008  ldrsb      r1, [r0, r1]
0030300a  lsls       r1, r1, #1
0030300c  ldr        r4, [r2, r1]
0030300e  lsls       r4, r2, #1
00303010  str        r2, [r1, r1]
00303012  lsls       r7, r0, #1
00303014  str        r2, [r1, r1]
00303016  bxns       r8
00303018  ldr        r5, [pc, #0x108]
0030301a  lsls       r0, r2, #1
0030301c  ldr        r1, [pc, #0x11c]
0030301e  lsls       r6, r0, #1
00303020  strh       r4, [r1, r1]
00303022  lsls       r3, r0, #1
00303024  strh       r1, [r0, r5]
00303026  lsls       r6, r0, #1
00303028  bxns       sb
0030302a  lsls       r7, r0, #1
0030302c  ldr        r5, [pc, #0x15c]
0030302e  lsls       r6, r2, #1
00303030  ldr        r5, [pc, #0x104]
00303032  lsls       r6, r2, #1
00303034  adcs       r1, r0
00303036  lsls       r0, r3, #1
00303038  adcs       r1, r0
0030303a  movs       r0, r0
0030303c  str        r5, [r1, r1]
0030303e  movs       r1, r6
00303040  str        r5, [r1, r1]
00303042  movs       r2, r6
00303044  adds       r4, #0x4d
00303046  lsls       r1, r0, #1
00303048  ldr        r7, [pc, #0x140]
0030304a  lsls       r3, r2, #1
0030304c  muls       r1, r0, r1
0030304e  lsls       r4, r2, #1
00303050  adds       r3, #0x4d
00303052  lsls       r5, r2, #1
00303054  cmp        r2, #0x2a
00303056  movs       r0, r4
00303058  cmp        r2, #0x2a
0030305a  movs       r0, r0
0030305c  cmp        r2, #0x2a
0030305e  movs       r0, r4
00303060  cmp        r2, #0x2a
00303062  movs       r0, r0
00303064  str        r2, [r5, #0x60]
00303066  movs       r0, r0
00303068  str        r2, [r5, #0x40]
0030306a  movs       r0, r0
0030306c  movs       r0, r0
0030306e  movs       r0, r0
00303070  movs       r0, r0
00303072  movs       r0, r0
00303074  movs       r0, r0
00303076  movs       r0, r0
00303078  movs       r0, r0
0030307a  movs       r0, r0
0030307c  movs       r0, r0
0030307e  movs       r0, r0
00303080  movs       r0, r0
00303082  movs       r0, r0
00303084  movs       r0, r0
00303086  movs       r0, r0
00303088  movs       r0, r0
0030308a  movs       r0, r0
0030308c  movs       r0, r0
0030308e  movs       r0, r0
00303090  movs       r0, r0
00303092  movs       r0, r0
00303094  movs       r0, r0
00303096  movs       r0, r0
00303098  movs       r0, r0
0030309a  movs       r0, r0
0030309c  movs       r0, r0
0030309e  movs       r0, r0
003030a0  movs       r0, r0
003030a2  movs       r0, r0
003030a4  movs       r0, r0
003030a6  movs       r0, r0
003030a8  movs       r0, r0
003030aa  movs       r0, r0
003030ac  movs       r0, r0
003030ae  movs       r0, r0
003030b0  movs       r0, r0
003030b2  movs       r0, r0
003030b4  movs       r0, r0
003030b6  movs       r0, r0
003030b8  movs       r0, r0
003030ba  movs       r0, r0
003030bc  movs       r0, r0
003030be  movs       r0, r0
003030c0  movs       r0, r0
003030c2  movs       r0, r0
003030c4  movs       r0, r0
003030c6  movs       r0, r0
003030c8  movs       r0, r0
003030ca  movs       r0, r0
003030cc  movs       r0, r0
003030ce  movs       r0, r0
003030d0  movs       r0, r0
003030d2  movs       r0, r0
003030d4  movs       r0, r0
003030d6  movs       r0, r0
003030d8  movs       r0, r0
003030da  movs       r0, r0
003030dc  movs       r0, r0
003030de  movs       r0, r0
003030e0  movs       r0, r0
003030e2  movs       r0, r0
003030e4  movs       r0, r0
003030e6  movs       r0, r0
003030e8  movs       r0, r0
003030ea  movs       r0, r0
003030ec  movs       r0, r0
003030ee  movs       r0, r0
003030f0  movs       r0, r0
003030f2  movs       r0, r0
003030f4  movs       r0, r0
003030f6  movs       r0, r0
003030f8  movs       r0, r0
003030fa  movs       r0, r0
003030fc  movs       r0, r0
003030fe  movs       r0, r0
00303100  movs       r0, r0
00303102  movs       r0, r0
00303104  movs       r0, r0
00303106  movs       r0, r0
00303108  movs       r0, r0
0030310a  movs       r0, r0
0030310c  movs       r0, r0
0030310e  movs       r0, r0
00303110  movs       r0, r0
00303112  movs       r0, r0
00303114  movs       r0, r0
00303116  movs       r0, r0
00303118  movs       r0, r0
0030311a  movs       r0, r0
0030311c  movs       r0, r0
0030311e  movs       r0, r0
00303120  movs       r0, r0
00303122  movs       r0, r0
00303124  movs       r0, r0
00303126  movs       r0, r0
00303128  movs       r0, r0
0030312a  movs       r0, r0
0030312c  movs       r0, r0
0030312e  movs       r0, r0
00303130  movs       r0, r0
00303132  movs       r0, r0
00303134  movs       r0, r0
00303136  movs       r0, r0
00303138  movs       r0, r0
0030313a  movs       r0, r0
0030313c  movs       r0, r0
0030313e  movs       r0, r0
00303140  movs       r0, r0
00303142  movs       r0, r0
00303144  movs       r0, r0
00303146  movs       r0, r0
00303148  movs       r0, r0
0030314a  movs       r0, r0
0030314c  movs       r0, r0
0030314e  movs       r0, r0
00303150  movs       r0, r0
00303152  movs       r0, r0
00303154  movs       r0, r0
00303156  movs       r0, r0
00303158  movs       r0, r0
0030315a  movs       r0, r0
0030315c  movs       r0, r0
0030315e  movs       r0, r0
00303160  movs       r0, r0
00303162  movs       r0, r0
00303164  movs       r0, r0
00303166  movs       r0, r0
00303168  movs       r0, r0
0030316a  movs       r0, r0
0030316c  movs       r0, r0
0030316e  movs       r0, r0
00303170  movs       r0, r0
00303172  movs       r0, r0
00303174  movs       r0, r0
00303176  movs       r0, r0
00303178  movs       r0, r0
0030317a  movs       r0, r0
0030317c  movs       r0, r0
0030317e  movs       r0, r0
00303180  movs       r0, r0
00303182  movs       r0, r0
00303184  movs       r0, r0
00303186  movs       r0, r0
00303188  movs       r0, r0
0030318a  movs       r0, r0
0030318c  movs       r0, r0
0030318e  movs       r0, r0
00303190  movs       r0, r0
00303192  movs       r0, r0
00303194  movs       r0, r0
00303196  movs       r0, r0
00303198  movs       r0, r0
0030319a  movs       r0, r0
0030319c  movs       r0, r0
0030319e  movs       r0, r0
003031a0  movs       r0, r0
003031a2  movs       r0, r0
003031a4  movs       r0, r0
003031a6  movs       r0, r0
003031a8  movs       r0, r0
003031aa  movs       r0, r0
003031ac  movs       r0, r0
003031ae  movs       r0, r0
003031b0  movs       r0, r0
003031b2  movs       r0, r0
003031b4  movs       r0, r0
003031b6  movs       r0, r0
003031b8  movs       r0, r0
003031ba  movs       r0, r0
003031bc  movs       r0, r0
003031be  movs       r0, r0
003031c0  movs       r0, r0
003031c2  movs       r0, r0
003031c4  movs       r0, r0
003031c6  movs       r0, r0
003031c8  movs       r0, r0
003031ca  movs       r0, r0
003031cc  movs       r0, r0
003031ce  movs       r0, r0
003031d0  movs       r0, r0
003031d2  movs       r0, r0
003031d4  movs       r0, r0
003031d6  movs       r0, r0
003031d8  movs       r0, r0
003031da  movs       r0, r0
003031dc  movs       r0, r0
003031de  movs       r0, r0
003031e0  movs       r0, r0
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
003033e8  movs       r0, r0
003033ea  movs       r0, r0
003033ec  movs       r0, r0
003033ee  movs       r0, r0
003033f0  movs       r0, r0
003033f2  movs       r0, r0
003033f4  movs       r0, r0
003033f6  movs       r0, r0
003033f8  movs       r0, r0
003033fa  movs       r0, r0
003033fc  movs       r0, r0
003033fe  movs       r0, r0
00303400  movs       r0, r0
00303402  movs       r0, r0
00303404  movs       r0, r0
00303406  movs       r0, r0
00303408  movs       r0, r0
0030340a  movs       r0, r0
0030340c  movs       r0, r0
0030340e  movs       r0, r0
00303410  movs       r0, r0
00303412  movs       r0, r0
00303414  movs       r0, r0
00303416  movs       r0, r0
00303418  movs       r0, r0
0030341a  movs       r0, r0
0030341c  movs       r0, r0
0030341e  movs       r0, r0
00303420  movs       r0, r0
00303422  movs       r0, r0
00303424  movs       r0, r0
00303426  movs       r0, r0
00303428  movs       r0, r0
0030342a  movs       r0, r0
0030342c  movs       r0, r0
0030342e  movs       r0, r0
00303430  movs       r0, r0
00303432  movs       r0, r0
00303434  movs       r0, r0
00303436  movs       r0, r0
00303438  movs       r0, r0
0030343a  movs       r0, r0
0030343c  movs       r0, r0
0030343e  movs       r0, r0
00303440  movs       r0, r0
00303442  movs       r0, r0
00303444  movs       r0, r0
00303446  movs       r0, r0
00303448  movs       r0, r0
0030344a  movs       r0, r0
0030344c  movs       r0, r0
0030344e  movs       r0, r0
00303450  movs       r0, r0
00303452  movs       r0, r0
00303454  movs       r0, r0
00303456  movs       r0, r0
00303458  movs       r0, r0
0030345a  movs       r0, r0
0030345c  movs       r0, r0
0030345e  movs       r0, r0
00303460  movs       r0, r0
00303462  movs       r0, r0
00303464  movs       r0, r0
00303466  movs       r0, r0
00303468  movs       r0, r0
0030346a  movs       r0, r0
