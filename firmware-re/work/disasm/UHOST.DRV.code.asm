; UHOST.DRV  code seg file=0x800..0x17f8 runtime=0xbfc36000..0xbfc36ff8 mode=arm32 insns=1807 skipped=37
; export=0xbfc36c1c init=0x12024c00 exit=0x120a4c00 data=0x9fc24400..0x9fc24694 extra(file off,size)=0x2000,0x3400
bfc36000  movs       r0, r0
bfc36002  movs       r0, r0
bfc36004  movs       r0, r0
bfc36006  movs       r0, r0
bfc36008  movs       r0, r0
bfc3600a  movs       r0, r0
bfc3600c  movs       r0, r0
bfc3600e  movs       r0, r0
bfc36010  movs       r0, r0
bfc36012  movs       r0, r0
bfc36014  movs       r0, r0
bfc36016  movs       r0, r0
bfc36018  movs       r0, r0
bfc3601a  movs       r0, r0
bfc3601c  movs       r0, r0
bfc3601e  movs       r0, r0
bfc36020  str        r0, [r7, #0x4c]
bfc36022  lsls       r4, r0, #4
bfc36024  bls        #0xbfc35f40
bfc36026  bls        #0xbfc35f84
bfc36028  bls        #0xbfc35fc8
bfc3602a  str        r7, [r0, #0x74]
bfc3602c  ldr        r1, [sp, #0x1c0]
bfc3602e  blx        #0xc08562e8
bfc36032  stm        r1!, {r5, r6}
bfc36034  ldr        r0, [r0, #0x20]
bfc36036  bls        #0xbfc360bc
bfc36038  beq.w      #0xbfc962f4
bfc3603c  cmp        r2, #4
bfc3603e  ldr        r1, [sp, #0x104]
bfc36040  ands.w     sb, r1, r7, lsl #21
bfc36044  asrs       r3, r4, #2
bfc36046  add        sp, #0x150
bfc36048  ldr        r0, [r0, #0x40]
bfc3604a  ldr        r0, [r0, #0x50]
bfc3604c  ldr        r0, [r0, #0x60]
bfc3604e  ldr        r5, [r5, #0x70]
bfc36050  sxtb       r2, r2
bfc36052  pkhbt      r8, r0, r0, lsl #0x15
bfc36056  ldr        r1, [sp, #0x138]
bfc36058  eor        r2, r0, #0xd000d00
bfc3605c  beq.w      #0xbfc96358
bfc36060  ldr        r1, [sp, #0x130]
bfc36062  orns       fp, fp, r1, lsl #8
bfc36066  strd       lr, sl, [r5], #0x40
bfc3606a  bls        #0xbfc360f4
bfc3606c  ldr        r1, [sp, #0x1b0]
bfc3606e  ldr        r1, [sp, #0x10c]
bfc36070  b          #0xbfc3670a
bfc36072  bls        #0xbfc360fe
bfc36074  beq.w      #0xbfc96370
bfc36078  ldr        r1, [sp, #0x10c]
bfc3607a  b          #0xbfc36714
bfc3607c  bls        #0xbfc36104
bfc3607e  ldr        r1, [sp, #0x1b8]
bfc36080  ldr        r1, [sp, #0x108]
bfc36082  orn        r0, r3, r5, lsl #24
bfc36086  ldr        r1, [sp, #0x138]
bfc36088  ldr        r1, [sp, #0x188]
bfc3608a  b          #0xbfc36564
bfc3608c  bls        #0xbfc3612c
bfc3608e  asrs       r4, r0, #0x20
bfc36090  ldr        r1, [sp, #0x138]
bfc36092  bls        #0xbfc3611a
bfc36094  ldr        r0, [r0, #0x20]
bfc36096  bls        #0xbfc36136
bfc36098  sxtb       r1, r0
bfc3609a  ldr        r2, [sp, #0x1a0]
bfc3609c  ldr        r1, [sp, #0x110]
bfc3609e  orn        sl, lr, r1, lsl #20
bfc360a2  str        r1, [r6, #0x10]
bfc360a4  sxth       r6, r7
bfc360a6  adr        r2, #0x170
bfc360a8  strb       r1, [r0, #8]
bfc360aa  str        r0, [r3, #0x74]
bfc360ac  ldrh       r1, [r0, r0]
bfc360ae  str        r5, [r1]
bfc360b0  cbz        r3, #0xbfc36102
bfc360b2  ldr        r0, [r0, #0x20]
bfc360b4  stm        r3!, {r2, r3, r4, r6}
bfc360b6  sxth       r2, r7
bfc360b8  ldr        r2, [sp, #0x1a0]
bfc360ba  sxth       r1, r7
bfc360bc  adr        r2, #0x174
bfc360be  str        r3, [r0, #0x78]
bfc360c0  str        r2, [r4, #0x78]
bfc360c2  ldr        r1, [r0, #0x60]
bfc360c4  sxth       r7, r6
bfc360c6  pkhbt      sb, r0, r1, lsl #0x15
bfc360ca  ldr        r1, [sp, #0x104]
bfc360cc  cmp        r2, #0x1c
bfc360ce  cbz        r4, #0xbfc3611e
bfc360d0  ldr        r1, [sp, #0x110]
bfc360d2  blt        #0xbfc36166
bfc360d4  adr        r1, #0x100
bfc360d6  strb       r1, [r0, #8]
bfc360d8  str        r0, [r3, #0x74]
bfc360da  ldrh       r1, [r0, r0]
bfc360dc  str        r7, [r0]
bfc360de  beq.w      #0xbfc963da
bfc360e2  ldr        r1, [sp, #0x108]
bfc360e4  orn        sl, lr, r1, lsl #20
bfc360e8  str        r1, [r0]
bfc360ea  asrs       r5, r1, #0x20
bfc360ec  ldr        r1, [sp, #0x110]
bfc360ee  beq.w      #0xbfc963ea
bfc360f2  str        r2, [r0, #0x78]
bfc360f4  str        r3, [r4, #0x78]
bfc360f6  ldr        r0, [r0, #0x60]
bfc360f8  sxth       r2, r5
bfc360fa  pkhbt      sb, r0, r1, lsl #0x15
bfc360fe  cbz        r0, #0xbfc3614c
bfc36100  beq.w      #0xbfc963bc
bfc36104  stm        r3!, {r0, r2, r3, r4, r6}
bfc36106  ldr        r1, [sp, #0x104]
bfc36108  movs       r2, #8
bfc3610a  cbz        r5, #0xbfc36156
bfc3610c  ldr        r0, [r0, #0x20]
bfc3610e  stm        r3!, {r2, r3, r4, r6}
bfc36110  cbz        r3, #0xbfc3615c
bfc36112  ldr        r1, [r0, #0x20]
bfc36114  orr.w      fp, fp, r8, lsl #21
bfc36118  asrs       r6, r5, #0x20
bfc3611a  ldr        r1, [sp, #0x10c]
bfc3611c  adds       r3, #0x40
bfc3611e  adds       r3, #0x64
bfc36120  sxth       r1, r4
bfc36122  b          #0xbfc367b8
bfc36124  bls        #0xbfc361b4
bfc36126  ldr        r1, [sp, #0x108]
bfc36128  adds       r2, #0x40
bfc3612a  adds       r2, #0x44
bfc3612c  bls        #0xbfc361ba
bfc3612e  adr        r1, #0x100
bfc36130  cmp        r2, #0xa
bfc36132  ldr        r1, [sp, #0x118]
bfc36134  ldr        r1, [sp, #0x1b4]
bfc36136  ldr        r1, [sp, #0x314]
bfc36138  str        r2, [r0, #0x78]
bfc3613a  str        r3, [r4, #0x78]
bfc3613c  subs       r7, r3, r0
bfc3613e  blt        #0xbfc3620e
bfc36140  str        r0, [r0, #0x50]
bfc36142  bls        #0xbfc361c8
bfc36144  asrs       r4, r1, #0x20
bfc36146  ldr        r1, [sp, #0x134]
bfc36148  ldr        r1, [sp, #0x198]
bfc3614a  ldr        r1, [sp, #0x314]
bfc3614c  str        r2, [r0, #0x78]
bfc3614e  str        r3, [r4, #0x78]
bfc36150  subs       r7, r3, r0
bfc36152  blt        #0xbfc36222
bfc36154  str        r0, [r0, #0x50]
bfc36156  bls        #0xbfc361dc
bfc36158  cbz        r1, #0xbfc361a0
bfc3615a  ldr        r1, [r0, #0x20]
bfc3615c  stm        r3!, {r2, r3, r4, r6}
bfc3615e  ldr        r1, [sp, #0x104]
bfc36160  movs       r2, #1
bfc36162  asrs       r1, r1, #0x20
bfc36164  ldr        r1, [sp, #0x1b0]
bfc36166  ldr        r1, [sp, #0x108]
bfc36168  b          #0xbfc367fe
bfc3616a  bls        #0xbfc36206
bfc3616c  ldr        r1, [sp, #0x1b4]
bfc3616e  ldr        r1, [sp, #0x114]
bfc36170  b          #0xbfc36806
bfc36172  bls        #0xbfc36210
bfc36174  asrs       r0, r6, #0x1d
bfc36176  sxth       r0, r1
bfc36178  ldr        r2, [sp, #0x100]
bfc3617a  str        r2, [r0, #0x78]
bfc3617c  ldr        r0, [r0, #0x50]
bfc3617e  ldr        r0, [r0, #0x60]
bfc36180  ldr        r6, [r5, #0x70]
bfc36182  sxth       r6, r0
bfc36184  pkhbt      sb, r0, r1, lsl #5
bfc36188  ands.w     sb, r1, r7, lsl #21
bfc3618c  ldr        r1, [sp, #0x11c]
bfc3618e  str        r1, [r7, #0x58]
bfc36190  str        r6, [r6, #0x44]
bfc36192  .data      ; a0e8
bfc36194  pop        {r2}
bfc36196  ldr        r7, [sp, #0x304]
bfc36198  ldr        r5, [r6, #0x7c]
bfc3619a  ittte      gt
bfc3619c  popgt      {r3}
bfc3619e  ldrgt      r7, [sp, #0x304]
bfc361a0  ldrgt      r1, [r2, #0x5c]
bfc361a2  ittte      gt
bfc361a4  .data      ; 00c8
bfc361a6  ldrle      r7, [sp, #0x304]
bfc361a8  str        r4, [r2, #0x4c]
bfc361aa  lsls       r4, r0, #4
bfc361ac  bls        #0xbfc360b8
bfc361ae  str        r5, [r0, #0x74]
bfc361b0  str        r6, [r4, #0x74]
bfc361b2  stm        r1!, {r2, r4, r6}
bfc361b4  stm        r1!, {r3, r4, r5, r6}
bfc361b6  ldr        r0, [r0, #0x20]
bfc361b8  stm        r1!, {r6}
bfc361ba  ldr        r0, [r0, #0x20]
bfc361bc  stm        r1!, {r0, r6}
bfc361be  sxtb       r5, r0
bfc361c0  adr        r2, #0x160
bfc361c2  stm        r1!, {r0, r1, r6}
bfc361c4  adr        r1, #0x10c
bfc361c6  ldrh       r4, [r0, r0]
bfc361c8  str        r3, [r0]
bfc361ca  adr        r1, #0x150
bfc361cc  stm        r1!, {r1, r6}
bfc361ce  asrs       r2, r0, #0x20
bfc361d0  ldr        r6, [r0, #0x20]
bfc361d2  stm        r1!, {r1, r6}
bfc361d4  ldr        r1, [sp, #0x110]
bfc361d6  adr        r1, #0x188
bfc361d8  adr        r1, #0x360
bfc361da  str        r2, [r0, #0x78]
bfc361dc  str        r3, [r4, #0x78]
bfc361de  subs       r7, r3, r0
bfc361e0  bhi        #0xbfc3615a
bfc361e2  str        r0, [r0, #0x50]
bfc361e4  stm        r1!, {r6}
bfc361e6  adr        r1, #0x100
bfc361e8  cmp        r2, #0x68
bfc361ea  adr        r1, #0x160
bfc361ec  cmp        r2, #0x3c
bfc361ee  adr        r1, #0x10c
bfc361f0  ldrh       r4, [r0, r0]
bfc361f2  str        r7, [r5, #0x10]
bfc361f4  ldr        r1, [sp, #0x210]
bfc361f6  sxth       r0, r7
bfc361f8  vmov       lr, sb, s0, s1
bfc361fc  adds       r3, #0x4a
bfc361fe  str        r3, [r0, #0x74]
bfc36200  adds       r2, #0x44
bfc36202  b          #0xbfc366d8
bfc36204  adds       r2, #0x44
bfc36206  b          #0xbfc35aa0
bfc36208  movs       r2, #0x12
bfc3620a  addw       sl, r0, #0xe00
bfc3620e  str        r2, [r0, #0x78]
bfc36210  subs       r7, r3, r0
bfc36212  bls        #0xbfc362d4
bfc36214  str        r0, [r0, #0x50]
bfc36216  stm        r1!, {r6}
bfc36218  adr        r1, #0x100
bfc3621a  cmp        r2, #0x35
bfc3621c  sxth       r7, r5
bfc3621e  addw       fp, r0, #0xe00
bfc36222  str        r2, [r0, #0x78]
bfc36224  str        r3, [r4, #0x78]
bfc36226  sxth       r6, r5
bfc36228  pkhbt      r1, r0, r0, lsl #0x11
bfc3622c  asrs       r4, r5, #0x20
bfc3622e  sxth       r3, r5
bfc36230  addw       fp, r0, #0xe00
bfc36234  str        r2, [r0, #0x78]
bfc36236  str        r3, [r4, #0x78]
bfc36238  sxth       r1, r5
bfc3623a  pkhbt      r1, r0, r0, lsl #0x11
bfc3623e  adr        r1, #0x100
bfc36240  cmp        r2, #0x22
bfc36242  addw       sl, r0, #0xe00
bfc36246  str        r2, [r0, #0x78]
bfc36248  subs       r7, r3, r0
bfc3624a  bls        #0xbfc3630c
bfc3624c  str        r0, [r0, #0x50]
bfc3624e  stm        r1!, {r6}
bfc36250  asrs       r2, r3, #0x20
bfc36252  cbz        r2, #0xbfc3629e
bfc36254  adr        r1, #0x150
bfc36256  adds       r2, #0x40
bfc36258  adds       r2, #0x44
bfc3625a  str        r3, [r0, #0x78]
bfc3625c  str        r2, [r4, #0x78]
bfc3625e  sxth       r0, r4
bfc36260  pkhbt      r1, r0, r0, lsl #0x11
bfc36264  asrs       r0, r2, #0x20
bfc36266  adr        r1, #0x10c
bfc36268  ldrh       r4, [r0, r0]
bfc3626a  str        r4, [r0, #0x10]
bfc3626c  ldr        r0, [r2, #0x20]
bfc3626e  orr.w      r1, fp, r0, lsl #17
bfc36272  asrs       r1, r1, #0x20
bfc36274  cbz        r1, #0xbfc362be
bfc36276  adr        r1, #0x150
bfc36278  adds       r2, #0x40
bfc3627a  adds       r2, #0x44
bfc3627c  str        r3, [r0, #0x78]
bfc3627e  str        r2, [r4, #0x78]
bfc36280  sxth       r0, r3
bfc36282  pkhbt      r1, r0, r0, lsl #0x11
bfc36286  adr        r1, #0x100
bfc36288  movs       r2, #0x10
bfc3628a  adr        r1, #0x100
bfc3628c  strb       r4, [r0, #0xa]
bfc3628e  str        r0, [r3, #0x74]
bfc36290  ldrh       r1, [r0, r0]
bfc36292  str        r3, [r1, #0x10]
bfc36294  adr        r1, #0x100
bfc36296  strb       r7, [r0, #0xa]
bfc36298  str        r0, [r3, #0x74]
bfc3629a  ldrh       r1, [r0, r0]
bfc3629c  str        r6, [r0, #0x10]
bfc3629e  adr        r1, #0x100
bfc362a0  strb       r0, [r0, #0xa]
bfc362a2  str        r0, [r3, #0x74]
bfc362a4  ldrh       r1, [r0, r0]
bfc362a6  str        r1, [r0, #0x10]
bfc362a8  asrs       r0, r1, #0x20
bfc362aa  adr        r1, #0x100
bfc362ac  stm        r1!, {r0, r6}
bfc362ae  sxth       r6, r1
bfc362b0  ldr        r2, [sp, #0x104]
bfc362b2  str        r2, [r0, #0x78]
bfc362b4  sxth       r5, r1
bfc362b6  pkhbt      r1, r0, r0, lsl #0x11
bfc362ba  adr        r1, #0x104
bfc362bc  movs       r2, #3
bfc362be  ldr        r0, [r7, #0x24]
bfc362c0  orr.w      r1, fp, r0, lsl #17
bfc362c4  adr        r1, #0x100
bfc362c6  str        r2, [r3, #0x50]
bfc362c8  str        r0, [r3, #0x74]
bfc362ca  str        r1, [r7, #0x58]
bfc362cc  str        r2, [r2, #0x44]
bfc362ce  .data      ; a0e8
bfc362d0  pop        {r3}
bfc362d2  ldr        r7, [sp, #0x304]
bfc362d4  add        r2, sp, #0x2ac
bfc362d6  add        r2, sp, #0x2a8
bfc362d8  .data      ; 00c8
bfc362da  ldr        r7, [sp, #0x304]
bfc362dc  str        r5, [r4, #0x58]
bfc362de  ittte      gt
bfc362e0  strgt      r1, [r0, #0x60]
bfc362e2  ittte      gt
bfc362e4  popgt      {r2, r3, r5}
bfc362e6  ldrgt      r7, [sp, #0x304]
bfc362e8  ldrle      r5, [r5, #0x64]
bfc362ea  ittte      gt
bfc362ec  strgt      r6, [r6, #0x4c]
bfc362ee  lslgt      r4, r0, #4
bfc362f0  bgt        #0xbfc36204
bfc362f2  ble        #0xbfc36248
bfc362f4  str        r6, [r0, #0x74]
bfc362f6  blx        #0xc0856588
bfc362fa  ldr        r1, [sp, #0x1a0]
bfc362fc  ldr        r1, [sp, #0x124]
bfc362fe  b          #0xbfc36994
bfc36300  rsbs       r7, r5, #0
bfc36302  uxth       r0, r3
bfc36304  ldr        r2, [sp, #0x114]
bfc36306  orn        r0, r3, r3, lsl #24
bfc3630a  ldr        r0, [r6, #0x2c]
bfc3630c  bls        #0xbfc36394
bfc3630e  asrs       r3, r4, #4
bfc36310  uxth       r5, r2
bfc36312  adr        r2, #0x180
bfc36314  ldr        r6, [r0, #0x20]
bfc36316  orn        r2, ip, r6, lsl #28
bfc3631a  str        r0, [r3, #0x74]
bfc3631c  ldrh       r1, [r0, r0]
bfc3631e  str        r3, [r0, #0x10]
bfc36320  ldr        r7, [r6, #0x2c]
bfc36322  bls        #0xbfc363aa
bfc36324  asrs       r0, r3, #4
bfc36326  uxth       r1, r2
bfc36328  pkhbt      r1, r0, r1, lsl #0x11
bfc3632c  adr        r1, #0x104
bfc3632e  movs       r2, #3
bfc36330  adr        r1, #0x104
bfc36332  bls        #0xbfc363ba
bfc36334  asrs       r0, r2, #4
bfc36336  ldr        r1, [sp, #0x124]
bfc36338  cmp        r2, #3
bfc3633a  ldr        r0, [r0, #0x20]
bfc3633c  bls        #0xbfc363c4
bfc3633e  asrs       r3, r1, #4
bfc36340  beq.w      #0xbfc965d4
bfc36344  cmp        r2, #8
bfc36346  cbz        r2, #0xbfc363ac
bfc36348  ldr        r0, [r0, #0x28]
bfc3634a  orr.w      r3, fp, ip, lsl #17
bfc3634e  cbz        r0, #0xbfc363b4
bfc36350  ldr        r0, [r5, #0x20]
bfc36352  stm        r3!, {r0, r1, r2, r3, r6}
bfc36354  asrs       r6, r0, #0x20
bfc36356  cbz        r6, #0xbfc363ba
bfc36358  ldr        r0, [r0, #0x20]
bfc3635a  stm        r3!, {r2, r3, r6}
bfc3635c  cbz        r4, #0xbfc363c0
bfc3635e  ldr        r2, [r5, #0x20]
bfc36360  stm        r3!, {r0, r1, r2, r3, r6}
bfc36362  uxth       r0, r0
bfc36364  adr        r2, #0x160
bfc36366  stm        r1!, {r6}
bfc36368  adr        r1, #0x100
bfc3636a  cmp        r2, #3
bfc3636c  ldr        r1, [r0, #0x20]
bfc3636e  bls        #0xbfc363f6
bfc36370  asrs       r2, r6, #3
bfc36372  adr        r1, #0x100
bfc36374  ldr        r1, [sp, #0x1a4]
bfc36376  adc.w      r0, r3, r3, lsl #24
bfc3637a  ldr        r0, [r6, #0x2c]
bfc3637c  bls        #0xbfc36404
bfc3637e  asrs       r3, r5, #3
bfc36380  sxtb       r4, r7
bfc36382  bls        #0xbfc36408
bfc36384  ldr        r1, [sp, #0x204]
bfc36386  adr        r1, #0x180
bfc36388  ldr        r1, [sp, #0x120]
bfc3638a  orns       fp, fp, r1, lsl #8
bfc3638e  strd       lr, sp, [r5], #0x48
bfc36392  ldr        r7, [r7, #0x2c]
bfc36394  str        r5, [r0, #0x7c]
bfc36396  cdp        p4, #4, c10, c12, c2, #2
bfc3639a  str        r2, [r4, #0x74]
bfc3639c  ldr        r0, [r0, #0x20]
bfc3639e  orn        r5, ip, sl, lsr #24
bfc363a2  str        r6, [r0, #0x74]
bfc363a4  str        r0, [r7, #0x74]
bfc363a6  orn        r4, sp, r2, lsl #17
bfc363aa  adds       r3, #0xa2
bfc363ac  ldr        r7, [r7, #0x2c]
bfc363ae  str        r3, [r0, #0x7c]
bfc363b0  cdp        p4, #4, c10, c12, c3, #2
bfc363b4  str        r2, [r4, #0x74]
bfc363b6  ldr        r0, [r0, #0x20]
bfc363b8  orn        r5, ip, sl, lsr #24
bfc363bc  str        r6, [r0, #0x74]
bfc363be  str        r0, [r7, #0x74]
bfc363c0  orn        r4, sp, r3, lsl #17
bfc363c4  adds       r3, #0xa2
bfc363c6  adds       r3, #0x62
bfc363c8  ldr        r7, [r7, #0x2c]
bfc363ca  str        r3, [r0, #0x7c]
bfc363cc  cdp        p4, #4, c10, c12, c4, #2
bfc363d0  str        r2, [r4, #0x74]
bfc363d2  ldr        r0, [r0, #0x20]
bfc363d4  orn        r5, ip, sl, lsr #24
bfc363d8  str        r6, [r0, #0x74]
bfc363da  str        r0, [r7, #0x74]
bfc363dc  orn        r4, sp, r4, lsl #17
bfc363e0  addw       r5, r0, #0xba2
bfc363e4  adr        r4, #0x114
bfc363e6  str        r2, [r4, #0x74]
bfc363e8  ldr        r0, [r0, #0x20]
bfc363ea  orn        r5, ip, sl, lsr #24
bfc363ee  str        r5, [r0, #0x74]
bfc363f0  str        r0, [r7, #0x74]
bfc363f2  orn        r4, sp, r5, lsl #17
bfc363f6  ldr        r1, [sp, #4]
bfc363f8  ldr        r1, [sp, #0x184]
bfc363fa  adr        r3, #0x208
bfc363fc  adr        r3, #0x10c
bfc363fe  adds       r2, #0x40
bfc36400  mcrr       p3, #4, sl, sp, c4
bfc36404  adds       r2, #0x40
bfc36406  adds       r2, #0x40
bfc36408  mcrr       p3, #4, sl, sp, c5
bfc3640c  addw       r2, r0, #0xb40
bfc36410  eor.w      r7, sp, r2, lsl #26
bfc36414  sxtb       r0, r3
bfc36416  pkhbt      r7, r0, r2, lsl #0x1a
bfc3641a  ldr        r7, [r7, #0x2c]
bfc3641c  str        r4, [r4, #0x78]
bfc3641e  stcl       p0, c10, [ip, #-0x108]
bfc36422  str        r2, [r4, #0x74]
bfc36424  ldr        r0, [r0, #0x20]
bfc36426  orn        r5, ip, sl, lsr #24
bfc3642a  str        r5, [r0, #0x74]
bfc3642c  str        r0, [r7, #0x74]
bfc3642e  orn        r0, sp, r2, lsl #17
bfc36432  adds       r3, #0x82
bfc36434  ldr        r7, [r7, #0x2c]
bfc36436  str        r3, [r4, #0x78]
bfc36438  stcl       p0, c10, [ip, #-0x10c]
bfc3643c  str        r2, [r4, #0x74]
bfc3643e  ldr        r0, [r0, #0x20]
bfc36440  orn        r5, ip, sl, lsr #24
bfc36444  str        r5, [r0, #0x74]
bfc36446  str        r0, [r7, #0x74]
bfc36448  orn        r0, sp, r3, lsl #17
bfc3644c  adds       r3, #0x82
bfc3644e  adds       r3, #0x62
bfc36450  ldr        r7, [r7, #0x2c]
bfc36452  str        r3, [r4, #0x78]
bfc36454  stcl       p0, c10, [ip, #-0x110]
bfc36458  str        r2, [r4, #0x74]
bfc3645a  ldr        r0, [r0, #0x20]
bfc3645c  orn        r5, ip, sl, lsr #24
bfc36460  str        r5, [r0, #0x74]
bfc36462  str        r0, [r7, #0x74]
bfc36464  orn        r0, sp, r4, lsl #17
bfc36468  addw       r4, r0, #0xb82
bfc3646c  adr        r0, #0x114
bfc3646e  str        r2, [r4, #0x74]
bfc36470  ldr        r0, [r0, #0x20]
bfc36472  orn        r5, ip, sl, lsr #24
bfc36476  str        r4, [r0, #0x74]
bfc36478  str        r0, [r7, #0x74]
bfc3647a  orn        r0, sp, r5, lsl #17
bfc3647e  ldr        r1, [sp, #0x204]
bfc36480  adr        r1, #0x180
bfc36482  ldr        r1, [sp, #0x124]
bfc36484  orns       fp, fp, r1, lsl #8
bfc36488  strd       lr, sp, [r5], #0x48
bfc3648c  str        r5, [r4, #0x74]
bfc3648e  .data      ; 31eb
bfc36490  ldr        r7, [r7, #0x2c]
bfc36492  str        r3, [r0, #0x7c]
bfc36494  cdp        p4, #4, c10, c12, c7, #2
bfc36498  str        r2, [r4, #0x74]
bfc3649a  ldr        r0, [r0, #0x20]
bfc3649c  orn        r5, ip, sl, lsr #24
bfc364a0  str        r6, [r0, #0x74]
bfc364a2  str        r0, [r7, #0x74]
bfc364a4  orn        r4, sp, r7, lsl #17
bfc364a8  str        r5, [r0, #0x74]
bfc364aa  bics.w     r2, r1, r2, lsl #13
bfc364ae  str        r2, [r4, #0x78]
bfc364b0  ldc        p4, c10, [r1, #-0x120]!
bfc364b4  str        r2, [r4, #0x74]
bfc364b6  ldr        r0, [r0, #0x20]
bfc364b8  orn        r5, ip, sl, lsr #24
bfc364bc  str        r5, [r0, #0x74]
bfc364be  str        r0, [r7, #0x74]
bfc364c0  orn        r4, sp, r8, lsl #17
bfc364c4  ldr        r1, [sp, #0x204]
bfc364c6  ldr        r1, [sp, #0x104]
bfc364c8  adr        r2, #0x19c
bfc364ca  adr        r2, #0x120
bfc364cc  adds       r2, #0x40
bfc364ce  orn        r7, sp, r2, asr #25
bfc364d2  .data      ; 31eb
bfc364d4  ldr        r7, [r7, #0x2c]
bfc364d6  orn        r5, ip, r0, lsl #13
bfc364da  ldr        r1, [sp, #0x104]
bfc364dc  adr        r2, #0x19c
bfc364de  adr        r2, #0x120
bfc364e0  adds       r2, #0x40
bfc364e2  orn        r7, sp, r2, asr #25
bfc364e6  .data      ; 31eb
bfc364e8  .data      ; 1ff7
bfc364ea  ldr        r0, [r0, #0x20]
bfc364ec  orn        r2, ip, r3, lsl #13
bfc364f0  str        r5, [r3, #0x50]
bfc364f2  str        r0, [r7, #0x74]
bfc364f4  str        r3, [r4, #0x78]
bfc364f6  stcl       p7, c6, [sp, #-0x194]
bfc364fa  .data      ; 31eb
bfc364fc  ldr        r7, [r7, #0x2c]
bfc364fe  str        r3, [r0, #0x7c]
bfc36500  cdp        p4, #4, c10, c12, c7, #2
bfc36504  str        r2, [r4, #0x74]
bfc36506  ldr        r0, [r0, #0x20]
bfc36508  orn        r5, ip, sl, lsr #24
bfc3650c  str        r6, [r0, #0x74]
bfc3650e  str        r0, [r7, #0x74]
bfc36510  orn        r4, sp, r7, lsl #17
bfc36514  str        r5, [r0, #0x74]
bfc36516  bics.w     r2, r1, r2, lsl #13
bfc3651a  str        r2, [r4, #0x78]
bfc3651c  ldc        p4, c10, [r1, #-0x120]!
bfc36520  str        r2, [r4, #0x74]
bfc36522  ldr        r0, [r0, #0x20]
bfc36524  orn        r5, ip, sl, lsr #24
bfc36528  str        r5, [r0, #0x74]
bfc3652a  str        r0, [r7, #0x74]
bfc3652c  orn        r4, sp, r8, lsl #17
bfc36530  cbz        r7, #0xbfc36576
bfc36532  ldr        r1, [sp, #0x124]
bfc36534  adds       r2, #0x40
bfc36536  adds       r2, #0x44
bfc36538  blt        #0xbfc365c0
bfc3653a  cbz        r5, #0xbfc36580
bfc3653c  sxth       r4, r1
bfc3653e  ldr        r2, [sp, #0x108]
bfc36540  blt        #0xbfc365c8
bfc36542  sxth       r3, r1
bfc36544  str        r2, [r0, #0x78]
bfc36546  ldr        r7, [r3, #0x50]
bfc36548  sxth       r4, r1
bfc3654a  .data      ; c0ea
bfc3654c  str        r2, [r3, #0x50]
bfc3654e  str        r0, [r3, #0x74]
bfc36550  str        r2, [r3, #0x50]
bfc36552  str        r0, [r3, #0x74]
bfc36554  bls        #0xbfc365dc
bfc36556  ldr        r1, [sp, #0x108]
bfc36558  str        r1, [r7, #0x58]
bfc3655a  str        r4, [r6, #0x44]
bfc3655c  .data      ; a0e8
bfc3655e  movs       r0, r0
bfc36560  pop        {r3}
bfc36562  ldr        r7, [sp, #0x304]
bfc36564  ldr        r6, [sp, #0x1e0]
bfc36566  ldr        r7, [sp, #0x304]
bfc36568  ldr        r1, [r5, #0x20]
bfc3656a  ittte      gt
bfc3656c  popgt      {r2, r3, r5}
bfc3656e  ldrgt      r7, [sp, #0x304]
bfc36570  popgt      {r0, r1, r3, r4, r5}
bfc36572  ldrle      r7, [sp, #0x304]
bfc36574  ldr        r5, [r4, #0x1c]
bfc36576  ittte      gt
bfc36578  strgt      r1, [r0, #0x60]
bfc3657a  ittte      gt
bfc3657c  strgt      r3, [r2, #0x4c]
bfc3657e  lslgt      r4, r0, #4
bfc36580  ble        #0xbfc36488
bfc36582  ldr        r1, [sp, #0x108]
bfc36584  ldr        r0, [r0, #0x40]
bfc36586  str        r2, [r4, #0x78]
bfc36588  ldr        r1, [r0, #0x60]
bfc3658a  subs       r7, r3, r0
bfc3658c  bls        #0xbfc36678
bfc3658e  str        r0, [r0, #0x50]
bfc36590  str        r2, [r3, #0x50]
bfc36592  str        r0, [r3, #0x74]
bfc36594  str        r2, [r3, #0x50]
bfc36596  str        r0, [r3, #0x74]
bfc36598  str        r2, [r3, #0x50]
bfc3659a  str        r0, [r3, #0x74]
bfc3659c  str        r1, [r7, #0x58]
bfc3659e  str        r1, [r2, #0x44]
bfc365a0  .data      ; a0e8
bfc365a2  movs       r0, r0
bfc365a4  str        r3, [r2, #0x4c]
bfc365a6  lsls       r4, r0, #4
bfc365a8  bls        #0xbfc364b0
bfc365aa  bls        #0xbfc364f4
bfc365ac  ldr        r1, [sp, #0x108]
bfc365ae  ldr        r1, [sp, #0x18c]
bfc365b0  str        r2, [r0, #0x78]
bfc365b2  str        r3, [r4, #0x78]
bfc365b4  ldr        r0, [r0, #0x60]
bfc365b6  subs       r7, r3, r0
bfc365b8  bls        #0xbfc366a4
bfc365ba  str        r0, [r0, #0x50]
bfc365bc  str        r2, [r3, #0x50]
bfc365be  str        r0, [r3, #0x74]
bfc365c0  str        r2, [r3, #0x50]
bfc365c2  str        r0, [r3, #0x74]
bfc365c4  str        r2, [r3, #0x50]
bfc365c6  str        r0, [r3, #0x74]
bfc365c8  str        r1, [r7, #0x58]
bfc365ca  str        r1, [r2, #0x44]
bfc365cc  .data      ; a0e8
bfc365ce  movs       r0, r0
bfc365d0  str        r3, [r2, #0x4c]
bfc365d2  lsls       r4, r0, #4
bfc365d4  bls        #0xbfc364dc
bfc365d6  bls        #0xbfc36520
bfc365d8  str        r6, [r0, #0x74]
bfc365da  stm        r1!, {r4, r6}
bfc365dc  ldr        r1, [sp, #0x108]
bfc365de  ldr        r1, [sp, #0x18c]
bfc365e0  adr        r1, #0x340
bfc365e2  str        r2, [r0, #0x78]
bfc365e4  str        r3, [r4, #0x78]
bfc365e6  ldr        r0, [r0, #0x70]
bfc365e8  subs       r7, r3, r0
bfc365ea  bls        #0xbfc36520
bfc365ec  str        r0, [r0, #0x50]
bfc365ee  str        r2, [r3, #0x50]
bfc365f0  str        r0, [r3, #0x74]
bfc365f2  str        r2, [r3, #0x50]
bfc365f4  str        r0, [r3, #0x74]
bfc365f6  str        r2, [r3, #0x50]
bfc365f8  str        r0, [r3, #0x74]
bfc365fa  str        r1, [r7, #0x58]
bfc365fc  str        r1, [r2, #0x44]
bfc365fe  .data      ; a0e8
bfc36600  str        r3, [r2, #0x4c]
bfc36602  lsls       r4, r0, #4
bfc36604  bls        #0xbfc3650c
bfc36606  bls        #0xbfc36550
bfc36608  ldr        r1, [sp, #0x108]
bfc3660a  ldr        r1, [sp, #0x18c]
bfc3660c  str        r2, [r0, #0x78]
bfc3660e  str        r3, [r4, #0x78]
bfc36610  ldr        r0, [r0, #0x60]
bfc36612  ldr        r1, [r0, #0x70]
bfc36614  subs       r7, r3, r0
bfc36616  bls        #0xbfc3654c
bfc36618  str        r0, [r0, #0x50]
bfc3661a  str        r2, [r3, #0x50]
bfc3661c  str        r0, [r3, #0x74]
bfc3661e  str        r2, [r3, #0x50]
bfc36620  str        r0, [r3, #0x74]
bfc36622  str        r2, [r3, #0x50]
bfc36624  str        r0, [r3, #0x74]
bfc36626  str        r1, [r7, #0x58]
bfc36628  str        r1, [r2, #0x44]
bfc3662a  .data      ; a0e8
bfc3662c  str        r1, [r2, #0x48]
bfc3662e  str        r5, [r7, #0x70]
bfc36630  push       {r1, r3}
bfc36632  sxth       r2, r1
bfc36634  ldr        r2, [sp, #0x180]
bfc36636  ldr        r2, [r0, #0x20]
bfc36638  orr.w      sl, fp, ip, asr #25
bfc3663c  bgt        #0xbfc366c0
bfc3663e  push       {r3}
bfc36640  sxth       r7, r0
bfc36642  adr        r2, #0x100
bfc36644  ldr        r2, [r0, #0x30]
bfc36646  sbc.w      sl, fp, ip, asr #25
bfc3664a  stm        r4!, {r6}
bfc3664c  cbz        r5, #0xbfc36690
bfc3664e  ldr        r0, [r0, #0x20]
bfc36650  stm        r3!, {r6}
bfc36652  str        r1, [r7, #0x58]
bfc36654  str        r1, [r2, #0x40]
bfc36656  stm.w      r0!, {r4, r6}
bfc3665a  stm        r0!, {r2, r3}
bfc3665c  lsls       r2, r1, #0x10
bfc3665e  stm        r0!, {r3}
bfc36660  lsls       r4, r1, #0x10
bfc36662  stm        r0!, {r3}
bfc36664  str        r6, [r2, #0x4c]
bfc36666  lsls       r6, r0, #4
bfc36668  bls        #0xbfc36578
bfc3666a  bls        #0xbfc365bc
bfc3666c  str        r6, [r0, #0x74]
bfc3666e  str        r7, [r4, #0x74]
bfc36670  blx        #0xc08568f4
bfc36674  blx        #0xc0856940
bfc36678  ldr        r0, [r0, #0x20]
bfc3667a  stm        r1!, {r6}
bfc3667c  ldr        r1, [r0, #0x20]
bfc3667e  stm        r1!, {r2, r6}
bfc36680  ldr        r0, [r0, #0x20]
bfc36682  bls        #0xbfc3670a
bfc36684  ldr        r0, [r0, #0x20]
bfc36686  stm        r1!, {r0, r1, r6}
bfc36688  ldr        r0, [r0, #0x20]
bfc3668a  stm        r1!, {r1, r6}
bfc3668c  uxth       r1, r0
bfc3668e  add        r2, sp, #0x188
bfc36690  ldr        r1, [sp, #0x11c]
bfc36692  orn        r0, r3, r2, lsl #24
bfc36696  ldr        r0, [r0, #0x20]
bfc36698  stm        r1!, {r2, r6}
bfc3669a  beq.w      #0xbfc96926
bfc3669e  cmp        r2, #0x37
bfc366a0  sxtb       r5, r7
bfc366a2  ldr        r1, [r4, #0x30]
bfc366a4  stm        r2!, {r5, r6}
bfc366a6  adr        r1, #0x110
bfc366a8  movs       r2, #0xc
bfc366aa  sxtb       r2, r7
bfc366ac  add        r2, sp, #0x108
bfc366ae  movs       r2, #9
bfc366b0  sxtb       r0, r7
bfc366b2  add        r2, sp, #0x188
bfc366b4  ldr        r1, [sp, #0x11c]
bfc366b6  orns       fp, fp, r1, lsl #8
bfc366ba  strd       lr, sl, [r5], #0x48
bfc366be  ldm        r1, {r0, r1, r6}
bfc366c0  asrs       r2, r0, #0x20
bfc366c2  ldr        r1, [r0, #0x20]
bfc366c4  ldm        r1, {r0, r1, r6}
bfc366c6  cbz        r5, #0xbfc36726
bfc366c8  add        r1, sp, #0x10c
bfc366ca  ldm        r3!, {r6}
bfc366cc  sxtb       r4, r6
bfc366ce  adr        r2, #0x100
bfc366d0  str        r2, [r4, #0x74]
bfc366d2  adds.w     sl, r1, r2, lsl #24
bfc366d6  orn        sl, ip, r7, lsl #8
bfc366da  push       {r0, r4, r5, r6}
bfc366dc  sxtb       r0, r6
bfc366de  adr        r2, #0x100
bfc366e0  str        r2, [r4, #0x74]
bfc366e2  ldr        r2, [r0, #0x20]
bfc366e4  orn        r4, sp, r0, lsl #17
bfc366e8  push       {r1, r2, r3, r5, r6}
bfc366ea  sxtb       r6, r5
bfc366ec  adr        r2, #0x100
bfc366ee  str        r2, [r4, #0x74]
bfc366f0  ldr        r2, [r0, #0x20]
bfc366f2  orn        r4, sp, r0, lsl #17
bfc366f6  ldr        r1, [sp, #0x198]
bfc366f8  ldr        r1, [sp, #0x39c]
bfc366fa  beq.w      #0xbfc9697e
bfc366fe  bhs        #0xbfc3670a
bfc36700  ldr        r0, [r0, #0x40]
bfc36702  ldr        r0, [r0, #0x50]
bfc36704  str        r3, [r0, #0x7c]
bfc36706  subs       r7, r3, r0
bfc36708  blt        #0xbfc36726
bfc3670a  str        r0, [r0, #0x50]
bfc3670c  asrs       r1, r3, #0x20
bfc3670e  cbz        r2, #0xbfc3676a
bfc36710  ldr        r2, [r6, #0x20]
bfc36712  stm        r3!, {r6}
bfc36714  ldr        r1, [sp, #0x198]
bfc36716  ldr        r1, [sp, #0x39c]
bfc36718  ldr        r0, [r0, #0x20]
bfc3671a  bhs        #0xbfc36726
bfc3671c  ldr        r1, [r0, #0x40]
bfc3671e  str        r3, [r4, #0x78]
bfc36720  ldr        r0, [r0, #0x60]
bfc36722  subs       r7, r3, r0
bfc36724  blt        #0xbfc36742
bfc36726  str        r0, [r0, #0x50]
bfc36728  adr        r1, #0x110
bfc3672a  cmp        r2, #0xa
bfc3672c  subs       r7, r3, r0
bfc3672e  blt        #0xbfc367d4
bfc36730  str        r0, [r0, #0x50]
bfc36732  stm        r1!, {r6}
bfc36734  adr        r1, #0x100
bfc36736  eor        sl, r0, #0x7000700
bfc3673a  cbz        r3, #0xbfc36794
bfc3673c  ldr        r0, [r0, #0x20]
bfc3673e  stm        r3!, {r6}
bfc36740  beq.w      #0xbfc969cc
bfc36744  adr        r1, #0x18c
bfc36746  str        r2, [r0, #0x78]
bfc36748  str        r3, [r4, #0x78]
bfc3674a  subs       r7, r3, r0
bfc3674c  bge        #0xbfc367ae
bfc3674e  str        r0, [r0, #0x50]
bfc36750  stm        r1!, {r6}
bfc36752  adr        r1, #0x100
bfc36754  cmp        r2, #1
bfc36756  asrs       r0, r7, #1
bfc36758  push       {r1, r4, r6}
bfc3675a  sxtb       r2, r2
bfc3675c  adr        r2, #0x100
bfc3675e  ldr        r3, [r0, #0x30]
bfc36760  sbc.w      sl, fp, ip, asr #25
bfc36764  stm        r4!, {r6}
bfc36766  adr        r1, #0x100
bfc36768  strb       r1, [r0, #0xa]
bfc3676a  str        r0, [r3, #0x74]
bfc3676c  ldrh       r1, [r0, r0]
bfc3676e  str        r4, [r5, #4]
bfc36770  sxtb       r6, r1
bfc36772  pkhtb      r0, r0, r0, asr #0x1c
bfc36776  adr        r1, #0x110
bfc36778  cmp        r2, #7
bfc3677a  sxtb       r5, r1
bfc3677c  adr        r2, #0x100
bfc3677e  str        r2, [r4, #0x74]
bfc36780  ldr        r4, [r3, #0x20]
bfc36782  orn        r1, ip, r1, lsl #17
bfc36786  asrs       r6, r0, #0x20
bfc36788  sxtb       r2, r1
bfc3678a  adr        r2, #0x100
bfc3678c  str        r2, [r4, #0x74]
bfc3678e  ldr        r4, [r3, #0x20]
bfc36790  orn        r1, ip, r1, lsl #17
bfc36794  adr        r1, #0x104
bfc36796  strb       r4, [r1, #8]
bfc36798  str        r0, [r3, #0x74]
bfc3679a  ldrh       r1, [r0, r0]
bfc3679c  str        r6, [r1]
bfc3679e  subs       r7, r3, r0
bfc367a0  bls        #0xbfc366ba
bfc367a2  str        r0, [r0, #0x50]
bfc367a4  beq.w      #0xbfc96a30
bfc367a8  rsbs       r3, r0, #0
bfc367aa  ands.w     r7, r1, r2, lsl #26
bfc367ae  sxtb       r2, r0
bfc367b0  .data      ; c0ea
bfc367b2  ldr        r4, [r7, #0x24]
bfc367b4  orr.w      r1, fp, r0, lsl #17
bfc367b8  asrs       r7, r0, #1
bfc367ba  adr        r1, #0x104
bfc367bc  strb       r4, [r2, #8]
bfc367be  str        r0, [r3, #0x74]
bfc367c0  ldrh       r1, [r0, r0]
bfc367c2  str        r4, [r0]
bfc367c4  ldr        r2, [r7, #0x24]
bfc367c6  orr.w      r1, fp, r0, lsl #17
bfc367ca  asrs       r6, r7, #0x20
bfc367cc  adr        r1, #0x108
bfc367ce  cmp        r2, #0x14
bfc367d0  adr        r1, #0x104
bfc367d2  strb       r0, [r2, #8]
bfc367d4  str        r0, [r3, #0x74]
bfc367d6  ldrh       r1, [r0, r0]
bfc367d8  str        r4, [r0]
bfc367da  and        sl, r4, #0x8000000
bfc367de  bls        #0xbfc36866
bfc367e0  asrs       r2, r0, #0x20
bfc367e2  ldr        r4, [r0, #0x20]
bfc367e4  bls        #0xbfc3686c
bfc367e6  adr        r1, #0x104
bfc367e8  strb       r4, [r3, #8]
bfc367ea  str        r0, [r3, #0x74]
bfc367ec  ldrh       r1, [r0, r0]
bfc367ee  str        r2, [r0]
bfc367f0  ldr        r1, [r0, #0x20]
bfc367f2  stm        r1!, {r0, r1, r6}
bfc367f4  ldr        r1, [r0, #0x20]
bfc367f6  stm        r1!, {r1, r6}
bfc367f8  ldr        r1, [sp, #0x108]
bfc367fa  rsbs       r7, r1, #0
bfc367fc  bls        #0xbfc36884
bfc367fe  ldr        r1, [sp, #0x108]
bfc36800  movs       r2, #0x23
bfc36802  beq.w      #0xbfc96a8e
bfc36806  strb       r1, [r0, #8]
bfc36808  str        r0, [r3, #0x74]
bfc3680a  ldrh       r1, [r0, r0]
bfc3680c  str        r3, [r0]
bfc3680e  adr        r1, #0x110
bfc36810  cmp        r2, #1
bfc36812  asrs       r2, r3, #0x20
bfc36814  beq.w      #0xbfc96aa0
bfc36818  cmp        r2, #0xf
bfc3681a  push       {r1, r5}
bfc3681c  sxth       r1, r4
bfc3681e  adr        r2, #0x100
bfc36820  str        r2, [r4, #0x74]
bfc36822  ldr        r2, [r0, #0x20]
bfc36824  orn        r4, sp, r0, lsl #17
bfc36828  push       {r0, r5}
bfc3682a  sxth       r1, r4
bfc3682c  adr        r2, #0x100
bfc3682e  str        r2, [r4, #0x74]
bfc36830  ldr        r0, [r4, #0x20]
bfc36832  orn        r4, sp, r0, lsl #17
bfc36836  asrs       r4, r0, #0x1e
bfc36838  push       {r1, r2, r3, r4}
bfc3683a  sxth       r6, r3
bfc3683c  adr        r2, #0x100
bfc3683e  str        r2, [r4, #0x74]
bfc36840  ldr        r0, [r4, #0x20]
bfc36842  orn        r4, sp, r0, lsl #17
bfc36846  asrs       r4, r7, #0x1d
bfc36848  subs       r7, r3, r0
bfc3684a  bls        #0xbfc36764
bfc3684c  str        r0, [r0, #0x50]
bfc3684e  push       {r1, r4}
bfc36850  sxth       r1, r2
bfc36852  adr        r2, #0x100
bfc36854  ldr        r1, [r4, #0x30]
bfc36856  sbc.w      sl, fp, ip, asr #25
bfc3685a  stm        r4!, {r6}
bfc3685c  adr        r1, #0x10c
bfc3685e  strb       r1, [r0, #8]
bfc36860  str        r0, [r3, #0x74]
bfc36862  ldrh       r1, [r0, r0]
bfc36864  str        r3, [r0]
bfc36866  ldr        r1, [r7, #0x24]
bfc36868  orr.w      r1, fp, r0, lsl #17
bfc3686c  adr        r1, #0x100
bfc3686e  movs       r2, #0xa
bfc36870  beq.w      #0xbfc96afc
bfc36874  adds       r2, #0x50
bfc36876  ldr        r0, [r0, #0x38]
bfc36878  sbc.w      r3, fp, sb, lsl #25
bfc3687c  ands.w     r7, r1, r2, lsl #26
bfc36880  sxth       r6, r1
bfc36882  pkhbt      r1, r0, r0, lsl #9
bfc36886  str        r2, [r3, #0x50]
bfc36888  str        r0, [r3, #0x74]
bfc3688a  str        r1, [r7, #0x58]
bfc3688c  str        r3, [r2, #0x44]
bfc3688e  .data      ; a0e8
bfc36890  pop        {r3}
bfc36892  ldr        r7, [sp, #0x304]
bfc36894  lsls       r0, r5, #6
bfc36896  stm        r0!, {r3}
bfc36898  lsls       r4, r2, #0x10
bfc3689a  stm        r0!, {r3}
bfc3689c  movs       r3, r1
bfc3689e  stm        r0!, {r3}
bfc368a0  lsls       r2, r0, #0x10
bfc368a2  stm        r0!, {r3}
bfc368a4  movs       r7, r2
bfc368a6  stm        r0!, {r3}
bfc368a8  ldr        r5, [pc, #0x254]
bfc368aa  asrs       r6, r1, #8
bfc368ac  lsls       r7, r0, #3
bfc368ae  stm        r0!, {r3}
bfc368b0  lsls       r1, r1, #3
bfc368b2  stm        r0!, {r3}
bfc368b4  ldr        r4, [pc, #4]
bfc368b6  asrs       r6, r1, #8
bfc368b8  ldr        r1, [r3, #0x6c]
bfc368ba  ittte      gt
bfc368bc  strgt      r4, [r2, #0x4c]
bfc368be  lslgt      r4, r0, #4
bfc368c0  strgt      r4, [r0, #0x74]
bfc368c2  strle      r5, [r4, #0x74]
bfc368c4  stm        r1!, {r4, r6}
bfc368c6  stm        r1!, {r2, r4, r5, r6}
bfc368c8  ldr        r0, [r0, #0x20]
bfc368ca  stm        r1!, {r6}
bfc368cc  sxth       r3, r7
bfc368ce  bls        #0xbfc36954
bfc368d0  ldr        r1, [sp, #0x104]
bfc368d2  movs       r2, #0x5f
bfc368d4  push       {r1, r3, r4, r5}
bfc368d6  sxth       r2, r7
bfc368d8  ldr        r2, [sp, #0x180]
bfc368da  ldr        r1, [r0, #0x20]
bfc368dc  orn        ip, sp, r0, lsl #21
bfc368e0  sxth       r0, r7
bfc368e2  adr        r2, #0x100
bfc368e4  str        r2, [r4, #0x74]
bfc368e6  adds.w     sl, r1, pc, lsl #24
bfc368ea  orn        r2, ip, r3, lsl #28
bfc368ee  str        r0, [r3, #0x74]
bfc368f0  ldrh       r1, [r0, r0]
bfc368f2  str        r4, [r0, #0x10]
bfc368f4  ldr        r5, [r7, #0x24]
bfc368f6  orr.w      r1, fp, r0, lsl #17
bfc368fa  asrs       r3, r1, #1
bfc368fc  adr        r1, #0x140
bfc368fe  cmp        r2, #7
bfc36900  sxth       r1, r6
bfc36902  adr        r2, #0x100
bfc36904  str        r2, [r4, #0x74]
bfc36906  adds.w     sl, r1, r2, lsl #24
bfc3690a  orn        sl, ip, sp, lsl #8
bfc3690e  adr        r1, #0x140
bfc36910  strb       r1, [r0, #8]
bfc36912  str        r0, [r3, #0x74]
bfc36914  ldrh       r1, [r0, r0]
bfc36916  str        r4, [r1]
bfc36918  sxth       r4, r5
bfc3691a  adr        r2, #0x100
bfc3691c  str        r2, [r4, #0x74]
bfc3691e  adds.w     sl, r1, r4, lsl #24
bfc36922  orn        sl, ip, r1, lsl #8
bfc36926  asrs       r4, r0, #0x20
bfc36928  ldr        r7, [r7, #0x24]
bfc3692a  orr.w      r1, fp, r0, lsl #17
bfc3692e  asrs       r1, r6, #0x20
bfc36930  adr        r1, #0x150
bfc36932  strb       r1, [r0, #8]
bfc36934  str        r0, [r3, #0x74]
bfc36936  ldrh       r1, [r0, r0]
bfc36938  str        r5, [r0]
bfc3693a  sxth       r5, r4
bfc3693c  adr        r2, #0x100
bfc3693e  ands.w     sl, r1, r1, lsl #8
bfc36942  asrs       r7, r4, #0x20
bfc36944  sxth       r3, r4
bfc36946  ldr        r2, [sp, #0x180]
bfc36948  ldr        r1, [r0, #0x20]
bfc3694a  orn        sl, ip, lr, lsr #8
bfc3694e  sxth       r2, r4
bfc36950  adr        r2, #0x100
bfc36952  str        r2, [r4, #0x74]
bfc36954  adds.w     sl, r1, r1, lsl #24
bfc36958  orn        sl, ip, r7, lsr #8
bfc3695c  adr        r1, #0x140
bfc3695e  cmp        r2, #1
bfc36960  asrs       r0, r3, #0x20
bfc36962  sxth       r6, r3
bfc36964  adr        r2, #0x100
bfc36966  str        r2, [r4, #0x74]
bfc36968  adds.w     sl, r1, r2, lsl #24
bfc3696c  orn        sl, ip, sp, lsl #8
bfc36970  sxth       r2, r3
bfc36972  adr        r2, #0x100
bfc36974  str        r2, [r4, #0x74]
bfc36976  adds.w     sl, r1, ip, lsl #24
bfc3697a  orn        r3, ip, fp, lsl #13
bfc3697e  sxth       r0, r3
bfc36980  adr        r2, #0x10c
bfc36982  orn        sl, lr, r1, lsl #20
bfc36986  str        r1, [r0]
bfc36988  asrs       r4, r0, #0x20
bfc3698a  ldr        r1, [sp, #0x104]
bfc3698c  rsbs       r7, r1, #0
bfc3698e  bls        #0xbfc36a14
bfc36990  asrs       r7, r3, #0x1e
bfc36992  ldr        r1, [sp, #0x104]
bfc36994  cmp        r2, #3
bfc36996  ldr        r0, [r0, #0x28]
bfc36998  orr.w      r1, fp, r0, lsl #17
bfc3699c  adr        r1, #0x100
bfc3699e  movs       r2, #6
bfc369a0  adr        r1, #0x140
bfc369a2  rsbs       r3, r0, #0
bfc369a4  bics.w     r7, r1, r2, lsl #26
bfc369a8  sxth       r6, r1
bfc369aa  pkhbt      r1, r0, r0, lsl #9
bfc369ae  str        r2, [r3, #0x50]
bfc369b0  str        r0, [r3, #0x74]
bfc369b2  str        r1, [r7, #0x58]
bfc369b4  str        r2, [r2, #0x44]
bfc369b6  .data      ; a0e8
bfc369b8  movs       r0, r0
bfc369ba  movs       r0, r5
bfc369bc  movs       r4, r3
bfc369be  stm        r0!, {r1, r4}
bfc369c0  lsls       r5, r7, #6
bfc369c2  stm        r0!, {r3}
bfc369c4  lsls       r4, r6, #6
bfc369c6  stm        r0!, {r3}
bfc369c8  lsls       r6, r6, #6
bfc369ca  stm        r0!, {r3}
bfc369cc  lsls       r4, r2, #0x10
bfc369ce  stm        r0!, {r3}
bfc369d0  lsls       r0, r2, #1
bfc369d2  stm        r0!, {r2, r3}
bfc369d4  lsls       r2, r1, #0x10
bfc369d6  stm        r0!, {r3}
bfc369d8  movs       r7, r2
bfc369da  stm        r0!, {r3}
bfc369dc  pop        {r3}
bfc369de  ldr        r7, [sp, #0x304]
bfc369e0  ldr        r1, [r3, #0x6c]
bfc369e2  ittte      gt
bfc369e4  strgt      r1, [r2, #0x48]
bfc369e6  strgt      r5, [r7, #0x70]
bfc369e8  bgt        #0xbfc368f0
bfc369ea  ldrle      r1, [sp, #0x188]
bfc369ec  ldr        r7, [r7, #0x2c]
bfc369ee  adc.w      r6, ip, r0, lsl #28
bfc369f2  adds       r3, #0x60
bfc369f4  ldr        r1, [sp, #0x208]
bfc369f6  .data      ; 1ff7
bfc369f8  ldr        r0, [r0, #0x20]
bfc369fa  eor.w      r2, ip, r0, lsl #13
bfc369fe  adc.w      sb, sp, r2, lsl #6
bfc36a02  sxth       r0, r1
bfc36a04  eor.w      r2, ip, r2, lsl #13
bfc36a08  adc.w      sb, sp, r2, lsl #6
bfc36a0c  sxth       r6, r0
bfc36a0e  eor.w      r6, ip, r0, lsl #28
bfc36a12  adds       r2, #0x42
bfc36a14  adc.w      r5, sp, fp, lsr #24
bfc36a18  str        r0, [r3, #0x74]
bfc36a1a  str        r1, [r7, #0x58]
bfc36a1c  str        r1, [r2, #0x40]
bfc36a1e  .data      ; a0e8
bfc36a20  movs       r0, r0
bfc36a22  lsls       r7, r7, #3
bfc36a24  movs       r0, r0
bfc36a26  vqshl.u8   d6, d2, d16
bfc36a2a  str        r5, [r7, #0x70]
bfc36a2c  ldr        r0, [r0, #0x20]
bfc36a2e  stm        r1!, {r6}
bfc36a30  sxth       r3, r5
bfc36a32  adr        r2, #0x180
bfc36a34  ldr        r2, [r0, #0x20]
bfc36a36  orn        r2, ip, r2, lsl #9
bfc36a3a  sxth       r2, r5
bfc36a3c  adr        r2, #0x100
bfc36a3e  str        r2, [r4, #0x74]
bfc36a40  adds.w     sl, r1, pc, lsl #24
bfc36a44  orn        r2, ip, r3, lsl #28
bfc36a48  str        r0, [r3, #0x74]
bfc36a4a  ldrh       r1, [r0, r0]
bfc36a4c  str        r1, [r0, #0x14]
bfc36a4e  sxth       r5, r4
bfc36a50  adr        r2, #0x100
bfc36a52  str        r2, [r4, #0x74]
bfc36a54  adds.w     sl, r1, pc, lsl #24
bfc36a58  orn        r2, ip, r2, lsl #28
bfc36a5c  str        r0, [r3, #0x74]
bfc36a5e  ldrh       r1, [r0, r0]
bfc36a60  str        r1, [r4]
bfc36a62  push       {r0, r5}
bfc36a64  sxth       r0, r4
bfc36a66  adr        r2, #0x100
bfc36a68  str        r2, [r4, #0x74]
bfc36a6a  ldr        r1, [r0, #0x20]
bfc36a6c  orn        r4, sp, r0, lsl #17
bfc36a70  ldr        r2, [r5, #0x24]
bfc36a72  orr.w      r1, fp, r1, lsl #17
bfc36a76  adr        r1, #0x104
bfc36a78  movs       r2, #0x15
bfc36a7a  sxth       r2, r3
bfc36a7c  adr        r2, #0x100
bfc36a7e  str        r2, [r4, #0x74]
bfc36a80  adds.w     sl, r1, pc, lsl #24
bfc36a84  orn        r2, ip, r3, lsl #28
bfc36a88  str        r0, [r3, #0x74]
bfc36a8a  ldrh       r1, [r0, r0]
bfc36a8c  str        r1, [r0]
bfc36a8e  asrs       r2, r1, #0x20
bfc36a90  push       {r1, r2, r4}
bfc36a92  sxth       r6, r2
bfc36a94  ldr        r2, [sp, #0x180]
bfc36a96  ldr        r1, [r0, #0x20]
bfc36a98  orn        ip, sp, r0, lsl #21
bfc36a9c  adr        r1, #0x104
bfc36a9e  rsbs       r7, r1, #0
bfc36aa0  stm        r1!, {r0, r6}
bfc36aa2  asrs       r1, r5, #0x1f
bfc36aa4  sxth       r7, r1
bfc36aa6  adr        r2, #0x100
bfc36aa8  str        r2, [r4, #0x74]
bfc36aaa  adds.w     sl, r1, pc, lsl #24
bfc36aae  orn        r2, ip, r3, lsl #28
bfc36ab2  str        r0, [r3, #0x74]
bfc36ab4  ldrh       r1, [r0, r0]
bfc36ab6  str        r4, [r1, #0x10]
bfc36ab8  ldr        r2, [r0, #0x20]
bfc36aba  stm        r1!, {r6}
bfc36abc  asrs       r1, r1, #0x20
bfc36abe  sxth       r4, r1
bfc36ac0  adr        r2, #0x100
bfc36ac2  str        r2, [r4, #0x74]
bfc36ac4  adds.w     sl, r1, r8, lsl #24
bfc36ac8  orn        sl, ip, r2, lsl #8
bfc36acc  ldr        r2, [r0, #0x20]
bfc36ace  stm        r1!, {r6}
bfc36ad0  adr        r1, #0x100
bfc36ad2  str        r2, [r3, #0x50]
bfc36ad4  str        r0, [r3, #0x74]
bfc36ad6  str        r1, [r7, #0x58]
bfc36ad8  str        r2, [r2, #0x40]
bfc36ada  .data      ; a0e8
bfc36adc  ldr        r6, [sp, #0x1e0]
bfc36ade  ldr        r7, [sp, #0x304]
bfc36ae0  lsls       r5, r7, #6
bfc36ae2  stm        r0!, {r3}
bfc36ae4  lsls       r6, r7, #6
bfc36ae6  stm        r0!, {r3}
bfc36ae8  movs       r4, r3
bfc36aea  stm        r0!, {r1, r4}
bfc36aec  lsls       r1, r3, #0x10
bfc36aee  stm        r0!, {r3}
bfc36af0  str        r4, [r2, #0x4c]
bfc36af2  lsls       r6, r0, #4
bfc36af4  bls        #0xbfc369fc
bfc36af6  bls        #0xbfc36a40
bfc36af8  bls        #0xbfc36a84
bfc36afa  ldr        r1, [sp, #0x188]
bfc36afc  ldr        r1, [sp, #0x28c]
bfc36afe  ldr        r1, [sp, #0x310]
bfc36b00  ldr        r0, [r0, #0x20]
bfc36b02  bhs        #0xbfc36b0e
bfc36b04  str        r3, [r0, #0x78]
bfc36b06  ldr        r3, [r0, #0x70]
bfc36b08  sxth       r6, r0
bfc36b0a  .data      ; c0ea
bfc36b0c  str        r2, [r3, #0x50]
bfc36b0e  str        r0, [r3, #0x74]
bfc36b10  str        r2, [r3, #0x50]
bfc36b12  str        r0, [r3, #0x74]
bfc36b14  str        r2, [r3, #0x50]
bfc36b16  str        r0, [r3, #0x74]
bfc36b18  str        r1, [r7, #0x58]
bfc36b1a  str        r1, [r2, #0x44]
bfc36b1c  .data      ; a0e8
bfc36b1e  movs       r0, r0
bfc36b20  str        r1, [r4]
bfc36b22  ittte      gt
bfc36b24  strgt      r4, [r2, #0x4c]
bfc36b26  lslgt      r6, r0, #4
bfc36b28  bgt        #0xbfc36a30
bfc36b2a  ble        #0xbfc36a74
bfc36b2c  bls        #0xbfc36ab8
bfc36b2e  ldr        r1, [sp, #0x188]
bfc36b30  ldr        r1, [sp, #0x28c]
bfc36b32  ldr        r1, [sp, #0x310]
bfc36b34  ldr        r1, [r0, #0x20]
bfc36b36  bhs        #0xbfc36b42
bfc36b38  str        r3, [r0, #0x78]
bfc36b3a  ldr        r3, [r0, #0x70]
bfc36b3c  sxth       r6, r0
bfc36b3e  .data      ; c0ea
bfc36b40  str        r2, [r3, #0x50]
bfc36b42  str        r0, [r3, #0x74]
bfc36b44  str        r2, [r3, #0x50]
bfc36b46  str        r0, [r3, #0x74]
bfc36b48  str        r2, [r3, #0x50]
bfc36b4a  str        r0, [r3, #0x74]
bfc36b4c  str        r1, [r7, #0x58]
bfc36b4e  str        r1, [r2, #0x44]
bfc36b50  .data      ; a0e8
bfc36b52  movs       r0, r0
bfc36b54  str        r1, [r4]
bfc36b56  ittte      gt
bfc36b58  strgt      r1, [r2, #0x48]
bfc36b5a  strgt      r5, [r7, #0x70]
bfc36b5c  bgt        #0xbfc36a64
bfc36b5e  ble        #0xbfc36aa8
bfc36b60  bls        #0xbfc36aec
bfc36b62  sxth       r4, r0
bfc36b64  ldr        r2, [sp, #0x114]
bfc36b66  str        r2, [r3, #0x50]
bfc36b68  str        r0, [r3, #0x74]
bfc36b6a  str        r1, [r7, #0x58]
bfc36b6c  str        r1, [r2, #0x40]
bfc36b6e  .data      ; a0e8
bfc36b70  pop        {r3}
bfc36b72  ldr        r7, [sp, #0x304]
bfc36b74  str        r1, [r2, #0x48]
bfc36b76  str        r5, [r7, #0x70]
bfc36b78  bls        #0xbfc36a80
bfc36b7a  bls        #0xbfc36ac4
bfc36b7c  bls        #0xbfc36b08
bfc36b7e  sxth       r4, r0
bfc36b80  adr        r2, #0x160
bfc36b82  str        r2, [r3, #0x50]
bfc36b84  str        r0, [r3, #0x74]
bfc36b86  str        r1, [r7, #0x58]
bfc36b88  str        r1, [r2, #0x40]
bfc36b8a  .data      ; a0e8
bfc36b8c  pop        {r3}
bfc36b8e  ldr        r7, [sp, #0x304]
bfc36b90  str        r1, [r2, #0x48]
bfc36b92  str        r5, [r7, #0x70]
bfc36b94  bls        #0xbfc36a9c
bfc36b96  bls        #0xbfc36ae0
bfc36b98  bls        #0xbfc36b24
bfc36b9a  sxth       r4, r0
bfc36b9c  adr        r2, #0x104
bfc36b9e  str        r2, [r3, #0x50]
bfc36ba0  str        r0, [r3, #0x74]
bfc36ba2  str        r1, [r7, #0x58]
bfc36ba4  str        r1, [r2, #0x40]
bfc36ba6  .data      ; a0e8
bfc36ba8  pop        {r3}
bfc36baa  ldr        r7, [sp, #0x304]
bfc36bac  str        r5, [r6, #0x4c]
bfc36bae  lsls       r4, r0, #4
bfc36bb0  bls        #0xbfc36ac0
bfc36bb2  bls        #0xbfc36b04
bfc36bb4  bls        #0xbfc36b48
bfc36bb6  ldr        r0, [r0, #0x20]
bfc36bb8  stm        r1!, {r6}
bfc36bba  add        sp, #0x54
bfc36bbc  ldr        r0, [r0, #0x40]
bfc36bbe  ldr        r0, [r0, #0x50]
bfc36bc0  ldr        r0, [r0, #0x60]
bfc36bc2  ldr        r5, [r5, #0x70]
bfc36bc4  sxth       r3, r2
bfc36bc6  pkhbt      r8, r0, r0, lsl #0x15
bfc36bca  sxth       r3, r2
bfc36bcc  adr        r2, #0x170
bfc36bce  strb       r1, [r0, #8]
bfc36bd0  str        r0, [r3, #0x74]
bfc36bd2  ldrh       r1, [r0, r0]
bfc36bd4  str        r5, [r1]
bfc36bd6  cbz        r0, #0xbfc36c1e
bfc36bd8  ldr        r0, [r0, #0x20]
bfc36bda  stm        r3!, {r2, r3, r4, r6}
bfc36bdc  sxth       r6, r1
bfc36bde  ldr        r2, [sp, #0x1a0]
bfc36be0  sxth       r5, r1
bfc36be2  adr        r2, #0x174
bfc36be4  str        r3, [r0, #0x78]
bfc36be6  str        r2, [r4, #0x78]
bfc36be8  ldr        r1, [r0, #0x60]
bfc36bea  sxth       r4, r1
bfc36bec  pkhbt      r1, r0, r0, lsl #0x11
bfc36bf0  sxth       r7, r0
bfc36bf2  ldr        r2, [sp, #0x100]
bfc36bf4  str        r2, [r0, #0x78]
bfc36bf6  ldr        r0, [r0, #0x50]
bfc36bf8  ldr        r0, [r0, #0x60]
bfc36bfa  ldr        r6, [r5, #0x70]
bfc36bfc  sxth       r5, r0
bfc36bfe  pkhbt      r1, r0, r0, lsl #9
bfc36c02  str        r2, [r3, #0x50]
bfc36c04  str        r0, [r3, #0x74]
bfc36c06  str        r1, [r7, #0x58]
bfc36c08  str        r3, [r6, #0x44]
bfc36c0a  .data      ; a0e8
bfc36c0c  pop        {r2}
bfc36c0e  ldr        r7, [sp, #0x304]
bfc36c10  ldr        r5, [r6, #0x7c]
bfc36c12  ittte      gt
bfc36c14  popgt      {r3}
bfc36c16  ldrgt      r7, [sp, #0x304]
bfc36c18  ldrgt      r1, [r2, #0x5c]
bfc36c1a  ittte      gt
bfc36c1c  ldrle      r1, [r6, #0x2c]
bfc36c1e  ittte      gt
bfc36c20  ldrgt      r5, [r4, #0x30]
bfc36c22  ittte      gt
bfc36c24  ldrgt      r5, [r5, #0x38]
bfc36c26  ittte      gt
bfc36c28  ldrgt      r1, [r3, #0x34]
bfc36c2a  ittte      gt
bfc36c2c  ldrle      r5, [r6, #0x34]
bfc36c2e  ittte      gt
bfc36c30  ldrgt      r1, [r2, #0x38]
bfc36c32  ittte      gt
bfc36c34  strgt      r2, [r2, #0x48]
bfc36c36  strgt      r5, [r7, #0x70]
bfc36c38  strle      r4, [r4, #0x74]
bfc36c3a  bls        #0xbfc36b88
bfc36c3c  bls        #0xbfc36bcc
bfc36c3e  bls        #0xbfc36c10
bfc36c40  ldr        r1, [sp, #0x120]
bfc36c42  stm        r1!, {r4, r5, r6}
bfc36c44  stm        r1!, {r6}
bfc36c46  ldr        r0, [r0, #0x20]
bfc36c48  stm        r1!, {r0, r6}
bfc36c4a  adr        r1, #0x100
bfc36c4c  strb       r1, [r0, #8]
bfc36c4e  str        r0, [r3, #0x74]
bfc36c50  ldrh       r1, [r0, r0]
bfc36c52  str        r2, [r0]
bfc36c54  sxth       r2, r6
bfc36c56  bls        #0xbfc36ce6
bfc36c58  push       {r1, r4, r5}
bfc36c5a  sxth       r2, r6
bfc36c5c  ldr        r2, [sp, #0x180]
bfc36c5e  ldr        r2, [r0, #0x20]
bfc36c60  orr.w      sl, fp, ip, asr #25
bfc36c64  bgt        #0xbfc36ce8
bfc36c66  cbz        r0, #0xbfc36cb6
bfc36c68  ldr        r4, [r0, #0x24]
bfc36c6a  blt        #0xbfc36cee
bfc36c6c  push       {r0, r1, r2, r3, r5}
bfc36c6e  sxth       r7, r5
bfc36c70  ldr        r2, [sp, #0x180]
bfc36c72  ldr        r5, [r0, #0x24]
bfc36c74  orr.w      sl, fp, ip, asr #25
bfc36c78  bgt        #0xbfc36cfc
bfc36c7a  cbz        r5, #0xbfc36cc8
bfc36c7c  ldr        r1, [sp, #0x114]
bfc36c7e  blt        #0xbfc36d02
bfc36c80  cbz        r4, #0xbfc36cce
bfc36c82  ldr        r1, [sp, #0x118]
bfc36c84  blt        #0xbfc36d08
bfc36c86  cbz        r4, #0xbfc36cd4
bfc36c88  ldr        r1, [sp, #0x11c]
bfc36c8a  blt        #0xbfc36d0e
bfc36c8c  adr        r1, #0x140
bfc36c8e  movs       r2, #6
bfc36c90  adr        r1, #0x140
bfc36c92  strb       r1, [r0, #8]
bfc36c94  str        r0, [r3, #0x74]
bfc36c96  ldrh       r1, [r0, r0]
bfc36c98  str        r1, [r0, #0x10]
bfc36c9a  asrs       r3, r1, #0x20
bfc36c9c  cbz        r7, #0xbfc36ce8
bfc36c9e  ldr        r1, [sp, #0x11c]
bfc36ca0  rsbs       r7, r1, #0
bfc36ca2  ldm        r3!, {r6}
bfc36ca4  push       {r1, r2, r5}
bfc36ca6  sxth       r6, r4
bfc36ca8  adr        r2, #0x100
bfc36caa  str        r2, [r4, #0x74]
bfc36cac  ldr        r1, [r0, #0x20]
bfc36cae  orn        r4, sp, r0, lsl #17
bfc36cb2  adr        r1, #0x140
bfc36cb4  cmp        r2, #0xf
bfc36cb6  push       {r0, r1, r5}
bfc36cb8  sxth       r2, r4
bfc36cba  adr        r2, #0x100
bfc36cbc  ldr        r0, [r2, #0x30]
bfc36cbe  sbc.w      sl, fp, ip, asr #25
bfc36cc2  str        r2, [r3, #0x50]
bfc36cc4  str        r0, [r7, #0x74]
bfc36cc6  ldr        r3, [r0, #0x20]
bfc36cc8  orn        r4, sp, r0, lsl #17
bfc36ccc  cbz        r5, #0xbfc36d14
bfc36cce  ldr        r0, [r0, #0x24]
bfc36cd0  blt        #0xbfc36d54
bfc36cd2  asrs       r0, r3, #0x20
bfc36cd4  adr        r1, #0x140
bfc36cd6  strb       r1, [r0, #8]
bfc36cd8  str        r0, [r3, #0x74]
bfc36cda  ldrh       r1, [r0, r0]
bfc36cdc  str        r0, [r2]
bfc36cde  push       {r0, r3, r4}
bfc36ce0  sxth       r0, r3
bfc36ce2  adr        r2, #0x100
bfc36ce4  ldr        r0, [r2, #0x30]
bfc36ce6  sbc.w      sl, fp, ip, asr #25
bfc36cea  str        r2, [r3, #0x50]
bfc36cec  str        r0, [r7, #0x74]
bfc36cee  ldr        r4, [r0, #0x20]
bfc36cf0  orn        r4, sp, r0, lsl #17
bfc36cf4  cbz        r3, #0xbfc36d3a
bfc36cf6  and        sl, r0, #0x800
bfc36cfa  blt        #0xbfc36d7e
bfc36cfc  asrs       r3, r0, #0x20
bfc36cfe  cbz        r1, #0xbfc36d44
bfc36d00  ldr        r0, [r0, #0x20]
bfc36d02  blt        #0xbfc36d86
bfc36d04  push       {r0, r1, r2}
bfc36d06  sxth       r7, r0
bfc36d08  ldr        r2, [sp, #0x180]
bfc36d0a  ldr        r1, [r0, #0x20]
bfc36d0c  orn        ip, sp, r0, lsl #21
bfc36d10  adr        r1, #0x104
bfc36d12  str        r2, [r3, #0x50]
bfc36d14  str        r0, [r3, #0x74]
bfc36d16  str        r1, [r7, #0x58]
bfc36d18  str        r2, [r2, #0x40]
bfc36d1a  .data      ; a0e8
bfc36d1c  movs       r0, r0
bfc36d1e  ldr        r7, [sp, #0x310]
bfc36d20  lsls       r0, r2, #1
bfc36d22  stm        r0!, {r2, r3}
bfc36d24  movs       r4, r0
bfc36d26  stm        r0!, {r2, r3}
bfc36d28  movs       r0, r1
bfc36d2a  stm        r0!, {r2, r3}
bfc36d2c  lsls       r4, r2, #1
bfc36d2e  stm        r0!, {r2, r3}
bfc36d30  lsls       r0, r4, #1
bfc36d32  stm        r0!, {r2, r3}
bfc36d34  lsls       r0, r5, #1
bfc36d36  stm        r0!, {r2, r3}
bfc36d38  lsls       r4, r3, #0x10
bfc36d3a  stm        r0!, {r3}
bfc36d3c  lsls       r2, r1, #0x10
bfc36d3e  stm        r0!, {r3}
bfc36d40  lsls       r4, r1, #0x10
bfc36d42  stm        r0!, {r3}
bfc36d44  str        r2, [r2, #0x48]
bfc36d46  str        r5, [r7, #0x70]
bfc36d48  ldr        r0, [r0, #0x20]
bfc36d4a  stm        r1!, {r6}
bfc36d4c  and        sl, r2, #0x8000000
bfc36d50  orr.w      sb, fp, r1, lsl #17
bfc36d54  add        r1, sp, #0x104
bfc36d56  movs       r2, #0x10
bfc36d58  sxth       r6, r1
bfc36d5a  ldr        r2, [sp, #0x180]
bfc36d5c  ldr        r1, [r0, #0x20]
bfc36d5e  orn        sl, ip, r1, lsl #8
bfc36d62  asrs       r2, r1, #0x20
bfc36d64  push       {r2, r3}
bfc36d66  sxth       r4, r1
bfc36d68  ldr        r2, [sp, #0x180]
bfc36d6a  ldr        r1, [r0, #0x20]
bfc36d6c  orn        ip, sp, r0, lsl #21
bfc36d70  add        r1, sp, #0x104
bfc36d72  rsbs       r7, r1, #0
bfc36d74  ldm        r1!, {r0, r6}
bfc36d76  asrs       r6, r5, #0x1f
bfc36d78  add        r1, sp, #0x104
bfc36d7a  cmp        r2, #3
bfc36d7c  ldr        r7, [r6, #0x24]
bfc36d7e  orr.w      r1, fp, r0, lsl #17
bfc36d82  adr        r1, #0x100
bfc36d84  str        r2, [r3, #0x50]
bfc36d86  str        r0, [r3, #0x74]
bfc36d88  str        r1, [r7, #0x58]
bfc36d8a  str        r2, [r2, #0x40]
bfc36d8c  .data      ; a0e8
bfc36d8e  movs       r0, r0
bfc36d90  lsls       r0, r2, #1
bfc36d92  stm        r0!, {r2, r3}
bfc36d94  movs       r4, r3
bfc36d96  stm        r0!, {r1, r4}
bfc36d98  str        r5, [r2, #0x4c]
bfc36d9a  lsls       r6, r0, #4
bfc36d9c  bls        #0xbfc36ca8
bfc36d9e  bls        #0xbfc36cec
bfc36da0  bls        #0xbfc36d30
bfc36da2  ldr        r0, [r0, #0x20]
bfc36da4  stm        r1!, {r6}
bfc36da6  ldr        r1, [sp, #0x190]
bfc36da8  ldr        r1, [sp, #0x314]
bfc36daa  ldr        r1, [sp, #0x398]
bfc36dac  ldr        r0, [r0, #0x20]
bfc36dae  bhs        #0xbfc36dba
bfc36db0  ldr        r2, [r0, #0x40]
bfc36db2  str        r3, [r4, #0x78]
bfc36db4  subs       r7, r3, r0
bfc36db6  blt        #0xbfc36dd4
bfc36db8  str        r0, [r0, #0x50]
bfc36dba  subs       r7, r3, r0
bfc36dbc  blt        #0xbfc36e62
bfc36dbe  str        r0, [r0, #0x50]
bfc36dc0  stm        r1!, {r6}
bfc36dc2  adr        r1, #0x100
bfc36dc4  str        r2, [r3, #0x50]
bfc36dc6  str        r0, [r3, #0x74]
bfc36dc8  str        r1, [r7, #0x58]
bfc36dca  str        r2, [r2, #0x44]
bfc36dcc  .data      ; a0e8
bfc36dce  str        r0, [r0, #0x50]
bfc36dd0  str        r4, [r2, #0x4c]
bfc36dd2  lsls       r4, r0, #4
bfc36dd4  bls        #0xbfc36ce0
bfc36dd6  str        r5, [r0, #0x74]
bfc36dd8  str        r6, [r4, #0x74]
bfc36dda  stm        r1!, {r2, r4, r6}
bfc36ddc  stm        r1!, {r3, r4, r5, r6}
bfc36dde  ldr        r0, [r0, #0x20]
bfc36de0  stm        r1!, {r0, r6}
bfc36de2  ldr        r0, [r1, #0x20]
bfc36de4  stm        r1!, {r6}
bfc36de6  adr        r1, #0x100
bfc36de8  movs       r2, #0x23
bfc36dea  ldr        r1, [sp, #0x110]
bfc36dec  adr        r1, #0x1d0
bfc36dee  adr        r1, #0x360
bfc36df0  str        r2, [r0, #0x78]
bfc36df2  str        r3, [r4, #0x78]
bfc36df4  subs       r7, r3, r0
bfc36df6  bhi        #0xbfc36ece
bfc36df8  str        r0, [r0, #0x50]
bfc36dfa  stm        r1!, {r0, r6}
bfc36dfc  adr        r1, #0x104
bfc36dfe  strb       r0, [r1, #0xa]
bfc36e00  str        r0, [r3, #0x74]
bfc36e02  ldrh       r1, [r0, r0]
bfc36e04  str        r1, [r0, #0x10]
bfc36e06  asrs       r4, r2, #0x20
bfc36e08  sxth       r5, r2
bfc36e0a  adr        r2, #0x134
bfc36e0c  str        r2, [r0, #0x78]
bfc36e0e  sxth       r5, r2
bfc36e10  pkhbt      r1, r0, r1, lsl #0x11
bfc36e14  adr        r1, #0x104
bfc36e16  strb       r1, [r6, #0xb]
bfc36e18  str        r0, [r3, #0x74]
bfc36e1a  ldrh       r1, [r0, r0]
bfc36e1c  str        r1, [r1, #0x10]
bfc36e1e  adr        r1, #0x104
bfc36e20  strb       r0, [r0, #0xa]
bfc36e22  str        r0, [r3, #0x74]
bfc36e24  ldrh       r1, [r0, r0]
bfc36e26  str        r4, [r0, #0x10]
bfc36e28  adr        r1, #0x100
bfc36e2a  rsbs       r7, r1, #0
bfc36e2c  stm        r1!, {r6}
bfc36e2e  asrs       r3, r3, #0x1f
bfc36e30  adr        r1, #0x104
bfc36e32  movs       r2, #8
bfc36e34  adr        r1, #0x160
bfc36e36  adds       r2, #0x40
bfc36e38  ldr        r0, [r0, #0x30]
bfc36e3a  b          #0xbfc374d0
bfc36e3c  ands.w     r7, r1, r2, lsl #26
bfc36e40  sxth       r1, r1
bfc36e42  pkhbt      r1, r0, r1, lsl #9
bfc36e46  cmp        r2, #3
bfc36e48  cbz        r0, #0xbfc36e8e
bfc36e4a  ldr        r0, [r0, #0x20]
bfc36e4c  ldm        r3!, {r0, r1, r6}
bfc36e4e  adr        r1, #0x104
bfc36e50  str        r2, [r3, #0x50]
bfc36e52  str        r0, [r3, #0x74]
bfc36e54  str        r1, [r7, #0x58]
bfc36e56  str        r2, [r2, #0x44]
bfc36e58  .data      ; a0e8
bfc36e5a  movs       r0, r0
bfc36e5c  pop        {r2, r3, r5}
bfc36e5e  ldr        r7, [sp, #0x304]
bfc36e60  str        r1, [r1, r5]
bfc36e62  movs       r2, #6
bfc36e64  ldr        r1, [r3, #0x6c]
bfc36e66  ittte      gt
bfc36e68  popgt      {r3}
bfc36e6a  ldrgt      r7, [sp, #0x304]
bfc36e6c  strgt      r4, [r2, #0x4c]
bfc36e6e  lslle      r4, r0, #4
bfc36e70  bls        #0xbfc36d7c
bfc36e72  sxth       r6, r2
bfc36e74  ldr        r2, [sp, #0x108]
bfc36e76  str        r2, [r0, #0x78]
bfc36e78  ldr        r5, [r1, #0x50]
bfc36e7a  sxth       r5, r2
bfc36e7c  pkhbt      r1, r0, r0, lsl #0x11
bfc36e80  adr        r1, #0x100
bfc36e82  cmp        r2, #0x16
bfc36e84  sxth       r1, r2
bfc36e86  ldr        r2, [sp, #0x108]
bfc36e88  bls        #0xbfc36f0e
bfc36e8a  ldr        r1, [sp, #0x104]
bfc36e8c  adr        r2, #0x130
bfc36e8e  cmp        r2, #0xd
bfc36e90  ldr        r1, [sp, #0x104]
bfc36e92  ldr        r2, [sp, #0x180]
bfc36e94  sxth       r7, r1
bfc36e96  orn        sl, lr, r1, lsl #20
bfc36e9a  str        r7, [r0]
bfc36e9c  ldr        r1, [sp, #0x104]
bfc36e9e  ldr        r2, [sp, #0x184]
bfc36ea0  ldr        r1, [sp, #0x110]
bfc36ea2  orn        sl, lr, r1, lsl #20
bfc36ea6  str        r1, [r0]
bfc36ea8  asrs       r3, r0, #0x20
bfc36eaa  ldr        r7, [r0, #0x20]
bfc36eac  orr.w      r1, fp, r0, lsl #17
bfc36eb0  adr        r1, #0x100
bfc36eb2  movs       r2, #3
bfc36eb4  ldr        r0, [r6, #0x44]
bfc36eb6  sxth       r0, r1
bfc36eb8  pkhbt      r1, r0, r0, lsl #9
bfc36ebc  str        r2, [r3, #0x50]
bfc36ebe  str        r0, [r3, #0x74]
bfc36ec0  str        r1, [r7, #0x58]
bfc36ec2  str        r2, [r2, #0x44]
bfc36ec4  .data      ; a0e8
bfc36ec6  movs       r0, r0
bfc36ec8  pop        {r3}
bfc36eca  ldr        r7, [sp, #0x304]
bfc36ecc  str        r5, [r4, #0x58]
bfc36ece  ittte      gt
bfc36ed0  strhgt     r5, [r2, r5]
bfc36ed2  strhgt     r2, [r0, r5]
bfc36ed4  ldrgt      r1, [r3, #0x6c]
bfc36ed6  ittte      gt
bfc36ed8  strle      r2, [r2, #0x48]
bfc36eda  str        r5, [r7, #0x70]
bfc36edc  str        r4, [r0, #0x74]
bfc36ede  ldm        r1!, {r3, r6}
bfc36ee0  add        r1, sp, #0x120
bfc36ee2  ldrh       r0, [r2, r0]
bfc36ee4  str        r4, [r0]
bfc36ee6  ldr        r0, [r2, #0x20]
bfc36ee8  orr.w      sb, fp, r0, lsl #17
bfc36eec  asrs       r2, r1, #0x20
bfc36eee  add        r1, sp, #0x120
bfc36ef0  add.w      sl, r0, #0x20000000
bfc36ef4  str        r4, [r0]
bfc36ef6  ldr        r1, [r6, #0x2c]
bfc36ef8  orr.w      sb, fp, r0, lsl #17
bfc36efc  asrs       r2, r0, #0x20
bfc36efe  ldr        r7, [r7, #0x2c]
bfc36f00  ldm        r1!, {r6}
bfc36f02  push       {r3, lr}
bfc36f04  sxth       r7, r0
bfc36f06  add        r2, sp, #0x10c
bfc36f08  add        r1, sp, #0x180
bfc36f0a  str        r2, [r0, #0x78]
bfc36f0c  str        r3, [r0, #0x74]
bfc36f0e  eor.w      r5, ip, sl, lsr #24
bfc36f12  add        r1, sp, #0x120
bfc36f14  str        r0, [r7, #0x74]
bfc36f16  orn        sp, sp, r3, lsl #17
bfc36f1a  str        r1, [r7, #0x58]
bfc36f1c  str        r2, [r2, #0x40]
bfc36f1e  .data      ; a0e8
bfc36f20  pop        {r3}
bfc36f22  ldr        r7, [sp, #0x304]
bfc36f24  movs       r0, r0
bfc36f26  movs       r0, r0
bfc36f28  movs       r0, r0
bfc36f2a  movs       r0, r0
bfc36f2c  movs       r0, r0
bfc36f2e  movs       r0, r0
bfc36f30  movs       r0, r0
bfc36f32  movs       r0, r0
bfc36f34  movs       r0, r0
bfc36f36  movs       r0, r0
bfc36f38  movs       r0, r0
bfc36f3a  movs       r0, r0
bfc36f3c  movs       r0, r0
bfc36f3e  movs       r0, r0
bfc36f40  movs       r0, r0
bfc36f42  movs       r0, r0
bfc36f44  movs       r0, r0
bfc36f46  movs       r0, r0
bfc36f48  movs       r0, r0
bfc36f4a  movs       r0, r0
bfc36f4c  movs       r0, r0
bfc36f4e  movs       r0, r0
bfc36f50  movs       r0, r0
bfc36f52  movs       r0, r0
bfc36f54  movs       r0, r0
bfc36f56  movs       r0, r0
bfc36f58  movs       r0, r0
bfc36f5a  movs       r0, r0
bfc36f5c  movs       r0, r0
bfc36f5e  movs       r0, r0
bfc36f60  movs       r0, r0
bfc36f62  movs       r0, r0
bfc36f64  movs       r0, r0
bfc36f66  movs       r0, r0
bfc36f68  movs       r0, r0
bfc36f6a  movs       r0, r0
bfc36f6c  movs       r0, r0
bfc36f6e  movs       r0, r0
bfc36f70  movs       r0, r0
bfc36f72  movs       r0, r0
bfc36f74  movs       r0, r0
bfc36f76  movs       r0, r0
bfc36f78  movs       r0, r0
bfc36f7a  movs       r0, r0
bfc36f7c  movs       r0, r0
bfc36f7e  movs       r0, r0
bfc36f80  movs       r0, r0
bfc36f82  movs       r0, r0
bfc36f84  movs       r0, r0
bfc36f86  movs       r0, r0
bfc36f88  movs       r0, r0
bfc36f8a  movs       r0, r0
bfc36f8c  movs       r0, r0
bfc36f8e  movs       r0, r0
bfc36f90  movs       r0, r0
bfc36f92  movs       r0, r0
bfc36f94  movs       r0, r0
bfc36f96  movs       r0, r0
bfc36f98  movs       r0, r0
bfc36f9a  movs       r0, r0
bfc36f9c  movs       r0, r0
bfc36f9e  movs       r0, r0
bfc36fa0  movs       r0, r0
bfc36fa2  movs       r0, r0
bfc36fa4  movs       r0, r0
bfc36fa6  movs       r0, r0
bfc36fa8  movs       r0, r0
bfc36faa  movs       r0, r0
bfc36fac  movs       r0, r0
bfc36fae  movs       r0, r0
bfc36fb0  movs       r0, r0
bfc36fb2  movs       r0, r0
bfc36fb4  movs       r0, r0
bfc36fb6  movs       r0, r0
bfc36fb8  movs       r0, r0
bfc36fba  movs       r0, r0
bfc36fbc  movs       r0, r0
bfc36fbe  movs       r0, r0
bfc36fc0  movs       r0, r0
bfc36fc2  movs       r0, r0
bfc36fc4  movs       r0, r0
bfc36fc6  movs       r0, r0
bfc36fc8  movs       r0, r0
bfc36fca  movs       r0, r0
bfc36fcc  movs       r0, r0
bfc36fce  movs       r0, r0
bfc36fd0  movs       r0, r0
bfc36fd2  movs       r0, r0
bfc36fd4  movs       r0, r0
bfc36fd6  movs       r0, r0
bfc36fd8  movs       r0, r0
bfc36fda  movs       r0, r0
bfc36fdc  movs       r0, r0
bfc36fde  movs       r0, r0
bfc36fe0  movs       r0, r0
bfc36fe2  movs       r0, r0
bfc36fe4  movs       r0, r0
bfc36fe6  movs       r0, r0
bfc36fe8  movs       r0, r0
bfc36fea  movs       r0, r0
bfc36fec  movs       r0, r0
bfc36fee  movs       r0, r0
bfc36ff0  ldr        r0, [r2, #0x30]
bfc36ff2  .data      ; 05e8
bfc36ff4  ldr        r7, [r1, #0x30]
bfc36ff6  .data      ; 05e8
