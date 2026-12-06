; MMM_VP.AL  code seg file=0x1000..0x34fc runtime=0x120000..0x1224fc mode=arm32 insns=3889 skipped=34
00120000  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00120004  ldr        r6, [pc, #0x3fc]
00120006  sub        sp, #0x8c
00120008  mov        r5, r2
0012000a  movs       r4, r0
0012000c  beq        #0x1200f6
0012000e  add.w      r0, r4, #0x30
00120012  str        r0, [sp, #0x7c]
00120014  adds       r0, #0x24
00120016  str        r0, [sp, #0x84]
00120018  movs       r7, #0
0012001a  subs       r0, #0x18
0012001c  ldr.w      fp, [pc, #0x3e8]
00120020  ldr.w      sl, [pc, #0x3e8]
00120024  mov        r8, r7
00120026  mov.w      sb, #1
0012002a  str        r0, [sp, #0x80]
0012002c  cmp        r1, #0x10
0012002e  bhs        #0x120058
00120030  tbb        [pc, r1]
00120034  bl         #0x712048
00120038  cdp        p13, #0xe, c14, c15, c13, #7
0012003c  .data      ; eceb
0012003e  ands.w     r2, r2, sb, asr #7
00120042  b          #0x120016
00120044  cbz        r5, #0x120056
00120046  movs       r2, #0
00120048  movs       r3, #0x50
0012004a  mov        r1, r2
0012004c  add        r0, sp, #0x88
0012004e  bl         #0x1220c4
00120052  cbnz       r0, #0x12009e
00120054  b          #0x12005a
00120056  movs       r7, #3
00120058  b          #0x1205c6
0012005a  ldr        r0, [sp, #0x88]
0012005c  sub.w      r1, r0, #0x800
00120060  subs       r1, #0x6b
00120062  beq        #0x12009e
00120064  strb.w     r8, [sl]
00120068  ldr        r0, [r4]
0012006a  mov        fp, r8
0012006c  cbz        r0, #0x120076
0012006e  ldr        r2, [r4, #4]
00120070  ldr        r1, [r0, #0x14]
00120072  mov        r0, r2
00120074  blx        r1
00120076  ldr        r1, [pc, #0x398]
00120078  ldr        r0, [r5, #0x1c]
0012007a  str        r0, [r1]
0012007c  ldr        r1, [pc, #0x394]
0012007e  ldr        r0, [r5, #0x20]
00120080  str        r0, [r1]
00120082  ldrd       r2, r1, [r5]
00120086  ldr        r3, [r4, #0x30]
00120088  ldr        r0, [sp, #0x7c]
0012008a  blx        r3
0012008c  ldr        r0, [r5]
0012008e  str        r0, [r4, #0x6c]
00120090  ldr        r1, [r5, #4]
00120092  cbz        r1, #0x1200a8
00120094  movs       r2, #0x18
00120096  ldr        r0, [sp, #0x84]
00120098  bl         #0x12107a
0012009c  b          #0x1200ac
0012009e  movs       r3, #0xb
001200a0  movs       r2, #0
001200a2  mov        r1, r2
001200a4  adr        r0, #0x370
001200a6  b          #0x1200f2
001200a8  strb.w     fp, [r4, #0x54]
001200ac  ldr        r0, [sp, #0x80]
001200ae  ldr        r3, [r4, #0x3c]
001200b0  mov.w      r2, #0x200
001200b4  mov        r1, r6
001200b6  mov        sl, r0
001200b8  blx        r3
001200ba  ldrb       r0, [r6, #8]
001200bc  cmp        r0, #0x41
001200be  bne        #0x1200ea
001200c0  ldrb       r0, [r6, #9]
001200c2  cmp        r0, #0x4d
001200c4  beq        #0x1200cc
001200c6  cmp        r0, #0x56
001200c8  beq        #0x1200de
001200ca  b          #0x1200ea
001200cc  ldrb       r0, [r6, #0xa]
001200ce  cmp        r0, #0x56
001200d0  bne        #0x1200ea
001200d2  ldrb       r0, [r6, #0xb]
001200d4  cmp        r0, #0x20
001200d6  bne        #0x1200ea
001200d8  strb.w     fp, [r4, #0x9c]
001200dc  b          #0x12011c
001200de  ldrb       r0, [r6, #0xa]
001200e0  cmp        r0, #0x49
001200e2  bne        #0x1200ea
001200e4  ldrb       r0, [r6, #0xb]
001200e6  cmp        r0, #0x20
001200e8  beq        #0x1200f8
001200ea  movs       r2, #0
001200ec  movs       r3, #0xb
001200ee  mov        r1, r2
001200f0  adr        r0, #0x338
001200f2  bl         #0x1220da
001200f6  b          #0x120296
001200f8  strb.w     sb, [r4, #0x9c]
001200fc  ldrb.w     r0, [r6, #0x156]
00120100  cmp        r0, #0x41
00120102  bne        #0x1201fe
00120104  ldrb.w     r0, [r6, #0x157]
00120108  cmp        r0, #0x56
0012010a  bne        #0x1201fe
0012010c  ldrb.w     r0, [r6, #0x158]
00120110  cmp        r0, #0x49
00120112  bne        #0x1201fe
00120114  ldrb.w     r0, [r6, #0x159]
00120118  cmp        r0, #0x31
0012011a  bne        #0x1201fe
0012011c  movs       r2, #2
0012011e  ldr        r3, [r4, #0x40]
00120120  movs       r1, #0
00120122  mov        r0, sl
00120124  blx        r3
00120126  ldr        r1, [r4, #0x44]
00120128  mov        r0, sl
0012012a  blx        r1
0012012c  str.w      r0, [r4, #0xb0]
00120130  movs       r2, #0
00120132  ldr        r3, [r4, #0x40]
00120134  mov        r1, r2
00120136  mov        r0, sl
00120138  blx        r3
0012013a  bl         #0x120fbe
0012013e  mov        r6, r0
00120140  bl         #0x12085c
00120144  mov        sb, r0
00120146  bl         #0x1220b4
0012014a  mov        r8, r0
0012014c  cmp        r6, #0
0012014e  beq        #0x1201fe
00120150  cmp.w      sb, #0
00120154  beq        #0x1201fe
00120156  cmp.w      r8, #0
0012015a  beq        #0x1201fe
0012015c  str        r6, [r4], #0x30
00120160  ldr        r2, [r6, #8]
00120162  add        r1, sp, #0x44
00120164  mov        r0, sl
00120166  blx        r2
00120168  str        r0, [r4, #-0x2c]
0012016c  ldr        r0, [sp, #0x78]
0012016e  str        r0, [r4, #0x68]
00120170  ldr        r0, [sp, #0x50]
00120172  str        r0, [r4, #0x78]
00120174  ldr        r0, [sp, #0x54]
00120176  str        r0, [r4, #0x7c]!
0012017a  ldr        r0, [sp, #0x4c]
0012017c  str        r0, [r4, #-0x8]
00120180  ldr        r0, [sp, #0x5c]
00120182  str        r0, [r4, #-0xc]
00120186  sub.w      r0, r4, #0x32
0012018a  movs       r2, #8
0012018c  subs       r4, #0xac
0012018e  ldr        r1, [r5, #0x10]
00120190  bl         #0x12107a
00120194  movs       r2, #8
00120196  add.w      r0, r4, #0x82
0012019a  ldr        r1, [r5, #0x10]
0012019c  bl         #0x12107a
001201a0  str        r5, [r4, #0x74]
001201a2  ldr        r0, [r5, #0xc]
001201a4  str        r0, [r4, #0x70]
001201a6  cbz        r0, #0x120200
001201a8  strb.w     fp, [sp, #0x30]
001201ac  ldr        r0, [r5, #0xc]
001201ae  add        r1, sp, #0x30
001201b0  ldr        r0, [r0]
001201b2  str        r0, [sp, #0x34]
001201b4  ldr        r0, [r5, #0xc]
001201b6  ldr        r0, [r0, #4]
001201b8  str        r0, [sp, #0x38]
001201ba  ldr        r0, [r5, #0xc]
001201bc  ldr        r0, [r0, #8]
001201be  str        r0, [sp, #0x3c]
001201c0  ldr        r0, [r4, #0x28]
001201c2  str        r0, [sp, #0x40]
001201c4  ldr        r2, [r6, #0xc]
001201c6  ldr        r0, [r4, #4]
001201c8  blx        r2
001201ca  str.w      sb, [r4, #0xc]
001201ce  ldr.w      r0, [sb, #8]
001201d2  adds       r4, #0x4c
001201d4  blx        r0
001201d6  str        r0, [r4, #-0x3c]
001201da  str        r8, [r4, #-0x34]
001201de  ldr.w      r0, [r8, #8]
001201e2  blx        r0
001201e4  str        r0, [r4, #-0x30]
001201e8  ldrh       r0, [r4, #0x36]
001201ea  strh.w     r0, [sp, #0x7c]
001201ee  ldrh       r0, [r4, #0x38]
001201f0  strh.w     r0, [sp, #0x7e]
001201f4  ldrh       r0, [r4, #0x3a]
001201f6  strh.w     r0, [sp, #0x80]
001201fa  ldrh       r0, [r4, #0x3c]
001201fc  b          #0x12021a
001201fe  b          #0x120296
00120200  b          #0x120268
00120202  b          #0x1203b2
00120204  b          #0x1203b8
00120206  b          #0x1204ee
00120208  b          #0x1204a6
0012020a  b          #0x120472
0012020c  b          #0x120272
0012020e  b          #0x1205b6
00120210  b          #0x12057a
00120212  b          #0x120542
00120214  b          #0x120498
00120216  b          #0x1203d2
00120218  b          #0x1203aa
0012021a  strh.w     r0, [sp, #0x82]
0012021e  ldrd       r1, r2, [r4, #0x5c]
00120222  add        r0, sp, #0x7c
00120224  bl         #0x120630
00120228  ldrh       r0, [r4, #0x3a]
0012022a  ldrh.w     r1, [sp, #0x80]
0012022e  subs       r0, r0, r1
00120230  ldrh.w     r1, [sp, #0x7c]
00120234  add.w      r0, r0, r0, lsr #31
00120238  add.w      r0, r1, r0, asr #1
0012023c  strh       r0, [r4, #0x36]
0012023e  ldrh       r0, [r4, #0x3c]
00120240  ldrh.w     r1, [sp, #0x82]
00120244  subs       r0, r0, r1
00120246  add.w      r0, r0, r0, lsr #31
0012024a  asrs       r0, r0, #1
0012024c  str        r0, [r4, #0x48]
0012024e  strh       r0, [r4, #0x38]
00120250  str.w      fp, [r4, #0x40]
00120254  ldrh.w     r0, [sp, #0x80]
00120258  strh       r0, [r4, #0x3a]
0012025a  ldrh.w     r0, [sp, #0x82]
0012025e  strh       r0, [r4, #0x3c]
00120260  ldrh.w     r0, [sp, #0x82]
00120264  str        r0, [r4, #0x44]
00120266  b          #0x1205c6
00120268  movs       r3, #0xb
0012026a  movs       r2, #0
0012026c  mov        r1, r2
0012026e  adr        r0, #0x1d4
00120270  b          #0x1200f2
00120272  add.w      r0, r4, #0x82
00120276  bl         #0x1219cc
0012027a  ldrd       r1, r0, [r4]
0012027e  ldr        r2, [r1, #0x10]
00120280  add.w      r1, r4, #0x20
00120284  blx        r2
00120286  sxtb       r5, r0
00120288  cbz        r5, #0x1202a6
0012028a  cmn.w      r5, #3
0012028e  beq        #0x12029e
00120290  cmn.w      r5, #2
00120294  beq        #0x1202a2
00120296  movs       r0, #3
00120298  add        sp, #0x8c
0012029a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0012029e  movs       r0, #1
001202a0  b          #0x120298
001202a2  movs       r0, #2
001202a4  b          #0x120298
001202a6  ldr.w      fp, [r4, #0x18]
001202aa  ldr        r7, [r4, #0xc]
001202ac  ldr        r0, [r4, #0x28]
001202ae  str        r0, [sp]
001202b0  ldr        r0, [r4, #0x2c]
001202b2  str        r0, [sp, #4]
001202b4  ldr.w      r0, [r4, #0xa8]
001202b8  str        r0, [sp, #0x18]
001202ba  ldr.w      r0, [r4, #0xac]
001202be  str        r0, [sp, #0x1c]
001202c0  ldrh.w     r0, [r4, #0x86]
001202c4  str        r0, [sp, #0x28]
001202c6  ldrh.w     r0, [r4, #0x88]
001202ca  str        r0, [sp, #0x2c]
001202cc  ldr.w      r0, [r4, #0x8c]
001202d0  str        r0, [sp, #0x20]
001202d2  ldr.w      r0, [r4, #0x90]
001202d6  str        r0, [sp, #0x24]
001202d8  ldrb.w     r0, [r4, #0x20]
001202dc  cbnz       r0, #0x120346
001202de  ldrb.w     r0, [r4, #0x9c]
001202e2  movs       r6, #0
001202e4  cbz        r0, #0x120350
001202e6  ldr        r0, [sp, #4]
001202e8  ldr        r3, [r4, #0x3c]
001202ea  rsbs       r0, r0, #0
001202ec  and        r6, r0, #3
001202f0  ldr        r1, [sp]
001202f2  movw       r2, #0x26f
001202f6  add.w      r0, r4, #0x3c
001202fa  blx        r3
001202fc  ldr        r0, [sp, #4]
001202fe  strb.w     sb, [sp, #0x14]
00120302  subw       r0, r0, #0x26f
00120306  str        r0, [sp, #4]
00120308  ldr        r0, [r4, #0x48]
0012030a  str        r0, [sp, #0xc]
0012030c  ldr        r0, [r4, #0x4c]
0012030e  str        r0, [sp, #0x10]
00120310  ldr        r0, [r4, #0x3c]
00120312  str        r0, [sp, #8]
00120314  ldr        r2, [r7, #0xc]
00120316  ldr        r0, [r4, #0x10]
00120318  mov        r1, sp
0012031a  blx        r2
0012031c  sxtb       r5, r0
0012031e  cbz        r6, #0x12032c
00120320  ldr        r3, [r4, #0x3c]
00120322  ldr        r1, [sp]
00120324  mov        r2, r6
00120326  add.w      r0, r4, #0x3c
0012032a  blx        r3
0012032c  ldr        r0, [r4, #0x70]
0012032e  ldr        r1, [r0, #4]
00120330  adds       r1, r1, #1
00120332  str        r1, [r0, #4]
00120334  ldr        r1, [r4, #0x44]
00120336  add.w      r0, r4, #0x3c
0012033a  blx        r1
0012033c  ldr        r1, [r4, #0x70]
0012033e  str        r0, [r1]
00120340  ldr        r1, [r4, #0x70]
00120342  ldr        r0, [r4, #0x24]
00120344  str        r0, [r1, #8]
00120346  ldrb.w     r0, [r4, #0x20]
0012034a  cmp        r0, #1
0012034c  beq        #0x12036a
0012034e  b          #0x120388
00120350  b          #0x120352
00120352  strb.w     r8, [sp, #0x14]
00120356  ldr        r3, [r4, #0x3c]
00120358  ldr        r1, [sp]
0012035a  movs       r2, #2
0012035c  add.w      r0, r4, #0x3c
00120360  blx        r3
00120362  ldr        r0, [sp, #4]
00120364  subs       r0, r0, #2
00120366  str        r0, [sp, #4]
00120368  b          #0x120308
0012036a  ldrb.w     r0, [sl]
0012036e  cbnz       r0, #0x120388
00120370  ldrb.w     r0, [r4, #0x9c]
00120374  cmp        r0, #1
00120376  bne        #0x12037c
00120378  strb.w     sb, [sp, #0x14]
0012037c  ldr.w      r2, [fp, #0xc]
00120380  ldr        r0, [r4, #0x1c]
00120382  mov        r1, sp
00120384  blx        r2
00120386  sxtb       r5, r0
00120388  cmn.w      r5, #4
0012038c  beq        #0x1203a6
0012038e  cmn.w      r5, #3
00120392  beq        #0x1203a2
00120394  cmp.w      r5, #-1
00120398  beq        #0x1203a6
0012039a  movs       r7, #0
0012039c  strb.w     r8, [sl]
001203a0  b          #0x1205c6
001203a2  movs       r7, #1
001203a4  b          #0x12039c
001203a6  movs       r7, #3
001203a8  b          #0x12039c
001203aa  movs       r0, #0
001203ac  bl         #0x1205cc
001203b0  str        r0, [r4]
001203b2  strb.w     r8, [fp]
001203b6  b          #0x1205c6
001203b8  cmp        r5, #0
001203ba  beq.w      #0x120056
001203be  ldr        r0, [pc, #0x98]
001203c0  strb.w     sb, [fp]
001203c4  ldr        r1, [r5]
001203c6  str        r1, [r0]
001203c8  ldr        r1, [r5, #4]
001203ca  str        r1, [r0, #4]
001203cc  ldr        r1, [r2, #8]
001203ce  str        r1, [r0, #8]
001203d0  b          #0x1205c6
001203d2  ldr        r6, [r4, #0x18]
001203d4  ldr        r5, [r4]
001203d6  ldr        r0, [r4, #0xc]
001203d8  cbz        r0, #0x1203e2
001203da  ldr        r2, [r4, #0x10]
001203dc  ldr        r1, [r0, #0x10]
001203de  mov        r0, r2
001203e0  blx        r1
001203e2  cbz        r6, #0x1203ea
001203e4  ldr        r1, [r6, #0x10]
001203e6  ldr        r0, [r4, #0x1c]
001203e8  blx        r1
001203ea  cbz        r5, #0x1203f2
001203ec  ldr        r1, [r5, #0x14]
001203ee  ldr        r0, [r4, #4]
001203f0  blx        r1
001203f2  ldr        r1, [r4, #0x34]
001203f4  ldr        r0, [sp, #0x7c]
001203f6  blx        r1
001203f8  ldr.w      r0, [r4, #0xb4]
001203fc  adds       r1, r0, #1
001203fe  beq        #0x120464
00120400  movs       r3, #0x3e
00120402  b          #0x12045c
00120404  subs       r6, #0
00120406  movs       r0, r6
00120408  cmp        r0, #0
0012040a  movs       r2, r2
0012040c  cmp        r0, #0x10
0012040e  movs       r2, r2
00120410  cmp        r0, #0x60
00120412  movs       r2, r2
00120414  cmp        r0, #0x64
00120416  movs       r2, r2
00120418  ldr        r6, [r5, #0x74]
0012041a  movs       r0, #0x74
0012041c  strb       r3, [r6, #0x15]
0012041e  strb       r0, [r6, #1]
00120420  strb       r7, [r5, #9]
00120422  movs       r0, #0x74
00120424  ldr        r6, [r6, #0x14]
00120426  str        r4, [r4, #0x54]
00120428  movs       r1, #0x6f
0012042a  movs       r0, r0
0012042c  ldr        r6, [r6, #0x14]
0012042e  str        r4, [r4, #0x54]
00120430  movs       r0, #0x6f
00120432  ldr        r6, [r4, #0x74]
00120434  ldr        r2, [r6, #0x54]
00120436  strb       r1, [r4, #0x11]
00120438  ldr        r0, [r4, #0x10]
0012043a  strb       r6, [r5, #0x19]
0012043c  ldr        r1, [r4, #0x44]
0012043e  str        r1, [r5, #0x44]
00120440  movs       r1, r4
00120442  movs       r0, r0
00120444  strb       r0, [r6, #0x19]
00120446  strb       r2, [r4, #1]
00120448  ldr        r1, [r5, #0x64]
0012044a  ldr        r6, [r4, #0x74]
0012044c  ldr        r0, [r4, #0x10]
0012044e  movs       r0, #0x73
00120450  strb       r6, [r1, r5]
00120452  ldr        r4, [pc, #0x130]
00120454  movs       r1, r4
00120456  movs       r0, r0
00120458  cmp        r0, #0x68
0012045a  movs       r2, r2
0012045c  movs       r2, #0
0012045e  mov        r1, r2
00120460  bl         #0x1220c4
00120464  ldr        r0, [r4, #0x28]
00120466  bl         #0x1212ca
0012046a  mov        r0, r4
0012046c  bl         #0x1212ca
00120470  b          #0x1205c6
00120472  ldrd       r5, r0, [r4]
00120476  ldr        r1, [r5, #0x14]
00120478  blx        r1
0012047a  ldr        r0, [sp, #0x7c]
0012047c  ldr        r1, [r4, #0x34]
0012047e  mov        r6, r0
00120480  blx        r1
00120482  ldr        r3, [r4, #0x30]
00120484  ldr        r2, [r4, #0x6c]
00120486  mov        r0, r6
00120488  ldr        r1, [sp, #0x84]
0012048a  blx        r3
0012048c  ldr        r2, [r5, #8]
0012048e  add        r1, sp, #0x44
00120490  ldr        r0, [sp, #0x80]
00120492  blx        r2
00120494  str        r0, [r4, #4]
00120496  b          #0x1205c6
00120498  movs       r2, #0x18
0012049a  add.w      r1, r4, #0x9c
0012049e  mov        r0, r5
001204a0  bl         #0x12107a
001204a4  b          #0x1205c6
001204a6  ldr.w      fp, [r4]
001204aa  strb.w     sb, [sp, #0x30]
001204ae  str        r5, [sp, #0x38]
001204b0  ldr.w      r0, [r4, #0x98]
001204b4  cmp        r0, #1
001204b6  beq        #0x1204c0
001204b8  ldrb.w     r0, [r4, #0x9c]
001204bc  cmp        r0, #1
001204be  bne        #0x1204c2
001204c0  movs       r5, #1
001204c2  movs       r6, #0
001204c4  b          #0x1204d8
001204c6  ldr.w      r2, [fp, #0xc]
001204ca  ldr        r0, [r4, #4]
001204cc  add        r1, sp, #0x30
001204ce  blx        r2
001204d0  sxtb       r0, r0
001204d2  adds       r0, r0, #3
001204d4  beq        #0x1204e0
001204d6  adds       r6, r6, #1
001204d8  cmp        r6, r5
001204da  blt        #0x1204c6
001204dc  cbz        r7, #0x1204e4
001204de  b          #0x1205c6
001204e0  movs       r7, #1
001204e2  b          #0x1205c6
001204e4  ldr        r0, [r4, #0x70]
001204e6  ldr        r2, [sp, #0x38]
001204e8  ldr        r1, [r0, #4]
001204ea  add        r1, r2
001204ec  b          #0x12053a
001204ee  movs       r0, #2
001204f0  ldr.w      fp, [r4]
001204f4  strb.w     r0, [sp, #0x30]
001204f8  ldr        r0, [r4, #0x28]
001204fa  str        r5, [sp, #0x38]
001204fc  str        r0, [sp, #0x40]
001204fe  ldr.w      r0, [r4, #0x98]
00120502  cmp        r0, #1
00120504  beq        #0x12050e
00120506  ldrb.w     r0, [r4, #0x9c]
0012050a  cmp        r0, #1
0012050c  bne        #0x120510
0012050e  movs       r5, #1
00120510  movs       r6, #0
00120512  b          #0x120526
00120514  ldr.w      r2, [fp, #0xc]
00120518  ldr        r0, [r4, #4]
0012051a  add        r1, sp, #0x30
0012051c  blx        r2
0012051e  sxtb       r0, r0
00120520  adds       r0, r0, #2
00120522  beq        #0x12052e
00120524  adds       r6, r6, #1
00120526  cmp        r6, r5
00120528  blt        #0x120514
0012052a  cbz        r7, #0x120532
0012052c  b          #0x1205c6
0012052e  movs       r7, #2
00120530  b          #0x1205c6
00120532  ldr        r0, [r4, #0x70]
00120534  ldr        r2, [sp, #0x38]
00120536  ldr        r1, [r0, #4]
00120538  subs       r1, r1, r2
0012053a  str        r1, [r0, #4]
0012053c  strb.w     sb, [sl]
00120540  b          #0x120272
00120542  ldr        r0, [r4, #0x74]
00120544  ldr        r0, [r0, #0x14]
00120546  ldrh       r1, [r0, #2]
00120548  ldr.w      r0, [r4, #0x94]
0012054c  cmp        r1, r0
0012054e  ble        #0x120566
00120550  strh.w     r1, [r4, #0x84]
00120554  ldr        r0, [r4, #0x74]
00120556  ldr.w      r1, [r4, #0x94]
0012055a  ldr        r0, [r0, #0x14]
0012055c  ldrh       r0, [r0, #2]
0012055e  subs       r0, r0, r1
00120560  str.w      r0, [r4, #0x8c]
00120564  b          #0x12056e
00120566  strh.w     r0, [r4, #0x84]
0012056a  str.w      r8, [r4, #0x8c]
0012056e  ldr        r0, [r4, #0x74]
00120570  ldr        r0, [r0, #0x14]
00120572  ldrh       r0, [r0, #6]
00120574  str.w      r0, [r4, #0x90]
00120578  b          #0x1205c6
0012057a  ldr        r0, [r4, #0x74]
0012057c  ldr        r0, [r0, #0x18]
0012057e  ldrh       r1, [r0, #2]
00120580  ldr.w      r0, [r4, #0x94]
00120584  cmp        r1, r0
00120586  ble        #0x12059e
00120588  strh.w     r1, [r4, #0x84]
0012058c  ldr        r0, [r4, #0x74]
0012058e  ldr.w      r1, [r4, #0x94]
00120592  ldr        r0, [r0, #0x18]
00120594  ldrh       r0, [r0, #2]
00120596  subs       r0, r0, r1
00120598  str.w      r0, [r4, #0x8c]
0012059c  b          #0x1205a6
0012059e  strh.w     r0, [r4, #0x84]
001205a2  str.w      r8, [r4, #0x8c]
001205a6  ldr        r0, [r4, #0x74]!
001205aa  ldr        r1, [r4, #0x20]
001205ac  ldr        r0, [r0, #0x18]
001205ae  ldrh       r0, [r0, #6]
001205b0  subs       r0, r0, r1
001205b2  str        r0, [r4, #0x1c]
001205b4  b          #0x1205c6
001205b6  ldrh.w     r0, [r4, #0x94]
001205ba  strh       r0, [r4, #0x84]!
001205be  str.w      r8, [r4, #8]
001205c2  ldrh       r0, [r4, #4]
001205c4  str        r0, [r4, #0xc]
001205c6  mov        r0, r7
001205c8  b          #0x120298
001205ca  movs       r0, r0
001205cc  push       {r4, lr}
001205ce  movs       r0, #0xc0
001205d0  bl         #0x12124e
001205d4  movs       r4, r0
001205d6  beq        #0x120610
001205d8  movs       r2, #0xc0
001205da  movs       r1, #0
001205dc  bl         #0x121326
001205e0  mov.w      r0, #0x800
001205e4  bl         #0x12124e
001205e8  str        r0, [r4, #0x28]
001205ea  cbz        r0, #0x12061a
001205ec  add.w      r0, r4, #0x30
001205f0  bl         #0x121302
001205f4  add.w      r0, r4, #0x3c
001205f8  bl         #0x121310
001205fc  movs       r2, #0
001205fe  movs       r3, #0x3e
00120600  mov        r1, r2
00120602  movs       r0, #0xd
00120604  bl         #0x1220c4
00120608  str.w      r0, [r4, #0xb4]
0012060c  mov        r0, r4
0012060e  pop        {r4, pc}
00120610  movs       r3, #0xb
00120612  movs       r2, #0
00120614  mov        r1, r2
00120616  adr        r0, #0x9c
00120618  b          #0x120622
0012061a  movs       r2, #0
0012061c  movs       r3, #0xb
0012061e  mov        r1, r2
00120620  adr        r0, #0xa8
00120622  bl         #0x1220da
00120626  mov        r0, r4
00120628  bl         #0x1212ca
0012062c  movs       r0, #0
0012062e  pop        {r4, pc}
00120630  push       {r4, r5, r6, r7, lr}
00120632  cmp        r1, #0
00120634  beq        #0x12066e
00120636  cmp        r2, #0
00120638  beq        #0x12066e
0012063a  add.w      r4, r1, r1, lsl #4
0012063e  movs       r3, #0xa
00120640  sdiv       r5, r4, r3
00120644  add.w      r4, r2, r2, lsl #4
00120648  sdiv       r6, r4, r3
0012064c  ldrh       r3, [r0, #4]
0012064e  ldrh       r4, [r0, #6]
00120650  movs       r7, #0x64
00120652  cmp        r3, r5
00120654  bge        #0x12065a
00120656  cmp        r4, r6
00120658  blt        #0x12068c
0012065a  cmp        r3, r5
0012065c  bge        #0x120670
0012065e  muls       r2, r3, r2
00120660  movs       r3, #0x64
00120662  muls       r2, r3, r2
00120664  sdiv       r1, r2, r1
00120668  sdiv       r1, r1, r7
0012066c  strh       r1, [r0, #6]
0012066e  pop        {r4, r5, r6, r7, pc}
00120670  cmp        r4, r6
00120672  bge        #0x120686
00120674  muls       r1, r4, r1
00120676  movs       r3, #0x64
00120678  muls       r1, r3, r1
0012067a  sdiv       r1, r1, r2
0012067e  sdiv       r1, r1, r7
00120682  strh       r1, [r0, #4]
00120684  pop        {r4, r5, r6, r7, pc}
00120686  strh       r5, [r0, #4]
00120688  strh       r6, [r0, #6]
0012068a  pop        {r4, r5, r6, r7, pc}
0012068c  mul        r5, r1, r4
00120690  mul        r6, r3, r2
00120694  cmp        r5, r6
00120696  bge        #0x1206ae
00120698  mov.w      r1, #0x64
0012069c  mul        r5, r5, r1
001206a0  sdiv       r1, r5, r2
001206a4  sdiv       r1, r1, r7
001206a8  strh       r1, [r0, #4]
001206aa  strh       r4, [r0, #6]
001206ac  pop        {r4, r5, r6, r7, pc}
001206ae  strh       r3, [r0, #4]
001206b0  bgt        #0x12065e
001206b2  b          #0x1206aa
001206b4  str        r5, [r5, #0x14]
001206b6  ldr        r4, [r5, #0x44]
001206b8  str        r7, [r5, #0x34]
001206ba  strb       r0, [r4, #0x18]
001206bc  movs       r0, #0x70
001206be  str        r0, [r5, #0x14]
001206c0  str        r6, [r5, #0x44]
001206c2  str        r4, [r5, #0x54]
001206c4  str        r0, [r4, #0x60]
001206c6  ldr        r1, [r4, #0x14]
001206c8  movs       r1, #0x6c
001206ca  movs       r0, r0
001206cc  str        r5, [r5, #0x14]
001206ce  ldr        r4, [r5, #0x44]
001206d0  str        r7, [r5, #0x34]
001206d2  strb       r0, [r4]
001206d4  strb       r3, [r5, #0x11]
001206d6  str        r0, [r4, #0x20]
001206d8  str        r5, [r6, #0x64]
001206da  str        r0, [r4, #0x60]
001206dc  ldr        r1, [r4, #0x14]
001206de  movs       r1, #0x6c
001206e0  movs       r0, r0
001206e2  movs       r0, r0
001206e4  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001206e8  ldrb       r4, [r3, #2]
001206ea  ldr.w      lr, [pc, #0xc8]
001206ee  mov        sb, r2
001206f0  mov        sl, r3
001206f2  ldrsh.w    r2, [r3]
001206f6  ldr.w      r6, [lr, r4, lsl #2]
001206fa  mov.w      ip, #0
001206fe  b          #0x1207a0
00120700  ldr        r3, [sp, #0x24]
00120702  cbz        r3, #0x12071a
00120704  cmp.w      ip, #0
00120708  beq        #0x120710
0012070a  ubfx       r3, r5, #4, #4
0012070e  b          #0x120724
00120710  ldrsb      r5, [r0], #1
00120714  and        r3, r5, #0xf
00120718  b          #0x120740
0012071a  cmp.w      ip, #0
0012071e  beq        #0x120738
00120720  and        r3, r5, #0xf
00120724  mov.w      ip, #0
00120728  ldr        r7, [pc, #0x88]
0012072a  subs       r7, #0x40
0012072c  ldr.w      r7, [r7, r3, lsl #2]
00120730  adds       r4, r7, r4
00120732  bpl        #0x120746
00120734  movs       r4, #0
00120736  b          #0x12074c
00120738  ldrsb      r5, [r0], #1
0012073c  ubfx       r3, r5, #4, #4
00120740  mov.w      ip, #1
00120744  b          #0x120728
00120746  cmp        r4, #0x58
00120748  ble        #0x12074c
0012074a  movs       r4, #0x58
0012074c  and        fp, r3, #8
00120750  and        r7, r3, #7
00120754  asrs       r3, r6, #3
00120756  lsls.w     r8, r7, #0x1d
0012075a  bpl        #0x12075e
0012075c  add        r3, r6
0012075e  lsls.w     r8, r7, #0x1e
00120762  bpl        #0x120768
00120764  add.w      r3, r3, r6, asr #1
00120768  lsls       r7, r7, #0x1f
0012076a  beq        #0x120770
0012076c  add.w      r3, r3, r6, asr #2
00120770  cmp.w      fp, #0
00120774  beq        #0x12077a
00120776  subs       r2, r2, r3
00120778  b          #0x12077c
0012077a  add        r2, r3
0012077c  cmp.w      r2, #0x8000
00120780  blt        #0x120788
00120782  movw       r2, #0x7fff
00120786  b          #0x120790
00120788  ldr        r3, [pc, #0x2c]
0012078a  cmp        r2, r3
0012078c  bge        #0x120790
0012078e  mov        r2, r3
00120790  mov        r3, r2
00120792  ldr.w      r6, [lr, r4, lsl #2]
00120796  bfi        r3, r2, #0x10, #0x10
0012079a  stm        r1!, {r3}
0012079c  sub.w      sb, sb, #1
001207a0  cmp.w      sb, #0
001207a4  bgt        #0x120700
001207a6  strh.w     r2, [sl]
001207aa  strb.w     r4, [sl, #2]
001207ae  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001207b2  movs       r0, r0
001207b4  movs       r1, #0x30
001207b6  movs       r2, r2
001207b8  strh       r0, [r0]
001207ba  .data      ; ffff
001207bc  push       {r4, r5, r6, lr}
001207be  mov.w      r5, #0x13c
001207c2  mov        r0, r5
001207c4  bl         #0x12124e
001207c8  movs       r4, r0
001207ca  beq        #0x1207ee
001207cc  mov        r2, r5
001207ce  movs       r1, #0
001207d0  bl         #0x121326
001207d4  mov        r0, r4
001207d6  bl         #0x121f7e
001207da  ldr        r0, [pc, #0x84]
001207dc  str.w      r0, [r4, #0x11c]
001207e0  movs       r0, #0
001207e2  strb       r0, [r4, #0x14]
001207e4  mov        r0, r4
001207e6  bl         #0x1215e0
001207ea  mov        r0, r4
001207ec  pop        {r4, r5, r6, pc}
001207ee  movs       r0, #0
001207f0  pop        {r4, r5, r6, pc}
001207f2  push       {r4, r5, r6, lr}
001207f4  movs       r5, #0
001207f6  cbz        r0, #0x12084a
001207f8  cbz        r1, #0x12084a
001207fa  mov        r4, r0
001207fc  ldr        r0, [r1]
001207fe  str        r0, [r4, #0xc]
00120800  ldr        r0, [r1, #4]
00120802  str        r0, [r4, #0x10]
00120804  ldr        r0, [r1, #8]
00120806  str        r0, [r4]
00120808  ldr        r0, [r1, #0xc]
0012080a  str        r0, [r4, #4]
0012080c  ldr        r0, [r1, #0x10]
0012080e  str        r0, [r4, #8]
00120810  ldr        r0, [r1, #0x28]
00120812  str        r0, [r4, #0x18]
00120814  ldr        r0, [r1, #0x2c]
00120816  str        r0, [r4, #0x1c]
00120818  ldr        r0, [r1, #0x18]
0012081a  str        r0, [r4, #0x20]
0012081c  ldr        r0, [r1, #0x1c]
0012081e  str        r0, [r4, #0x24]
00120820  ldr        r0, [r1, #0x20]
00120822  str        r0, [r4, #0x40]
00120824  ldr        r0, [r1, #0x24]
00120826  str        r0, [r4, #0x44]
00120828  mov        r0, r4
0012082a  bl         #0x121f28
0012082e  mov        r0, r4
00120830  bl         #0x121fbe
00120834  mov        r0, r4
00120836  bl         #0x1217d2
0012083a  mov        r6, r0
0012083c  mov        r0, r4
0012083e  bl         #0x121f7e
00120842  cbz        r6, #0x120846
00120844  subs       r5, r5, #4
00120846  mov        r0, r5
00120848  pop        {r4, r5, r6, pc}
0012084a  mov.w      r0, #-1
0012084e  pop        {r4, r5, r6, pc}
00120850  push       {r4, lr}
00120852  cbz        r0, #0x120858
00120854  bl         #0x1212ca
00120858  movs       r0, #0
0012085a  pop        {r4, pc}
0012085c  ldr        r0, [pc, #4]
0012085e  bx         lr
00120860  movs       r0, r0
00120862  stm        r0!, {r0, r3}
00120864  cmp        r0, #0x14
00120866  movs       r2, r2
00120868  push       {r2, r3, r4, lr}
0012086a  movs       r2, #4
0012086c  mov        r1, sp
0012086e  bl         #0x120c98
00120872  cmp        r0, #4
00120874  beq        #0x12087c
00120876  movs       r0, #0
00120878  strd       r0, r0, [sp]
0012087c  ldr        r0, [sp]
0012087e  pop        {r2, r3, r4, pc}
00120880  push       {r4, r5, r6, lr}
00120882  mov        r4, r2
00120884  mov        r5, r0
00120886  cmp        r1, r4
00120888  beq        #0x12088e
0012088a  mov        r0, r1
0012088c  pop        {r4, r5, r6, pc}
0012088e  bl         #0x120868
00120892  mov        r1, r0
00120894  mov        r0, r5
00120896  bl         #0x120c9c
0012089a  mov        r0, r5
0012089c  bl         #0x120868
001208a0  mov        r1, r0
001208a2  mov        r2, r4
001208a4  mov        r0, r5
001208a6  pop.w      {r4, r5, r6, lr}
001208aa  b          #0x120880
001208ac  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001208b0  sub        sp, #0x7c
001208b2  cbz        r0, #0x12090a
001208b4  mov        r4, r0
001208b6  ldr        r0, [r0]
001208b8  movs       r1, #8
001208ba  str        r0, [sp, #4]
001208bc  bl         #0x120c9c
001208c0  ldr        r0, [sp, #4]
001208c2  bl         #0x120868
001208c6  ldr        r1, [pc, #0x3a4]
001208c8  ldr        r6, [pc, #0x3a4]
001208ca  mvn        sl, #1
001208ce  cmp        r0, r1
001208d0  beq        #0x1208d6
001208d2  cmp        r0, r6
001208d4  bne        #0x1209ca
001208d6  mov        r5, r0
001208d8  cmp        r0, r6
001208da  bne        #0x1208e0
001208dc  movs       r0, #1
001208de  str        r0, [r4, #0x28]
001208e0  movs       r1, #0xc
001208e2  ldr        r0, [sp, #4]
001208e4  bl         #0x120c9c
001208e8  ldr        r0, [sp, #4]
001208ea  bl         #0x120868
001208ee  movs       r1, #4
001208f0  ldr        r0, [sp, #4]
001208f2  bl         #0x120c9c
001208f6  movs       r2, #0x38
001208f8  add        r1, sp, #0x40
001208fa  ldr        r0, [sp, #4]
001208fc  bl         #0x120c98
00120900  mvn        fp, #2
00120904  cmp        r0, #0x38
00120906  bne        #0x1209ea
00120908  b          #0x120914
0012090a  mov.w      r0, #-1
0012090e  add        sp, #0x7c
00120910  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00120914  ldr        r0, [r4, #0x28]
00120916  cbz        r0, #0x120948
00120918  ldr        r0, [sp, #0x74]
0012091a  ldr        r2, [sp, #0x68]
0012091c  ubfx       r1, r0, #8, #8
00120920  uxtb       r3, r0
00120922  rsb        r1, r1, r1, lsl #4
00120926  add.w      r1, r3, r1, lsl #2
0012092a  ubfx       r0, r0, #0x10, #8
0012092e  rsb        r3, r0, r0, lsl #5
00120932  rsb        r0, r3, r0, lsl #8
00120936  add.w      r0, r1, r0, lsl #4
0012093a  muls       r0, r2, r0
0012093c  str        r0, [r4, #0x18]
0012093e  ldr        r0, [sp, #0x6c]
00120940  str        r0, [r4, #0x1c]
00120942  ldr        r0, [sp, #0x68]
00120944  str        r0, [r4, #0x20]
00120946  b          #0x12094c
00120948  ldr        r0, [sp, #0x50]
0012094a  str        r0, [r4, #0x18]
0012094c  ldr        r0, [sp, #0x4c]
0012094e  str        r0, [r4, #8]
00120950  ldr        r0, [sp, #0x60]
00120952  str        r0, [r4, #0x38]
00120954  ldr        r0, [sp, #0x64]
00120956  ldr.w      sb, [pc, #0x31c]
0012095a  ldr.w      r8, [pc, #0x31c]
0012095e  mov.w      r7, #0x3e8
00120962  str        r0, [r4, #0x3c]
00120964  ldr        r0, [sp, #4]
00120966  bl         #0x120868
0012096a  mov        r1, r0
0012096c  ldr        r2, [pc, #0x30c]
0012096e  ldr        r0, [sp, #4]
00120970  bl         #0x120880
00120974  cmp        r0, sb
00120976  bne        #0x12099c
00120978  ldr        r0, [sp, #4]
0012097a  bl         #0x120868
0012097e  str        r0, [sp]
00120980  ldr        r0, [sp, #4]
00120982  bl         #0x120868
00120986  ldr        r1, [pc, #0x2f8]
00120988  cmp        r0, r1
0012098a  ldr        r0, [sp, #4]
0012098c  bne        #0x1209a0
0012098e  bl         #0x120cca
00120992  str        r0, [r4, #0x14]
00120994  ldr        r1, [sp]
00120996  subs       r1, r1, #4
00120998  add        r0, r1
0012099a  str        r0, [r4, #4]
0012099c  movs       r0, #0
0012099e  b          #0x12090e
001209a0  bl         #0x120868
001209a4  ldr        r1, [pc, #0x2dc]
001209a6  cmp        r0, r1
001209a8  bne        #0x1209e6
001209aa  ldr        r0, [sp, #4]
001209ac  bl         #0x120868
001209b0  str        r0, [sp]
001209b2  movs       r2, #0x38
001209b4  movs       r1, #0
001209b6  add        r0, sp, #8
001209b8  bl         #0x121326
001209bc  cmp        r5, r6
001209be  bne        #0x1209cc
001209c0  ldrd       r1, r0, [sp]
001209c4  bl         #0x120c9c
001209c8  b          #0x1209da
001209ca  b          #0x1209e6
001209cc  movs       r2, #0x38
001209ce  add        r1, sp, #8
001209d0  ldr        r0, [sp, #4]
001209d2  bl         #0x120c98
001209d6  cmp        r0, #0x38
001209d8  bne        #0x120a60
001209da  ldr        r0, [sp, #4]
001209dc  bl         #0x120868
001209e0  ldr        r1, [pc, #0x2a4]
001209e2  cmp        r0, r1
001209e4  beq        #0x1209ec
001209e6  mov        r0, sl
001209e8  b          #0x12090e
001209ea  b          #0x120a60
001209ec  ldr        r0, [sp, #4]
001209ee  bl         #0x120868
001209f2  mov        r1, r0
001209f4  cmp        r5, r6
001209f6  bne        #0x120a28
001209f8  cmp        r1, #0x14
001209fa  bne        #0x120a20
001209fc  movs       r2, #0x14
001209fe  add.w      r1, r4, #0x70
00120a02  ldr        r0, [sp, #4]
00120a04  bl         #0x120c98
00120a08  cmp        r0, #0x14
00120a0a  bne        #0x120a60
00120a0c  ldr        r0, [r4, #0x74]
00120a0e  str        r0, [r4, #0x2c]
00120a10  ldrsh.w    r1, [r4, #0x72]
00120a14  str        r1, [r4, #0x30]
00120a16  udiv       r1, r0, r7
00120a1a  str.w      r1, [r8]
00120a1e  b          #0x120964
00120a20  ldr        r0, [sp, #4]
00120a22  bl         #0x120c9c
00120a26  b          #0x120964
00120a28  ldr        r1, [pc, #0x260]
00120a2a  ldr        r0, [sp, #8]
00120a2c  cmp        r0, r1
00120a2e  bne        #0x120a48
00120a30  ldr        r0, [sp, #0x1c]
00120a32  str        r0, [r4, #0x1c]
00120a34  ldr        r0, [sp, #0x20]
00120a36  str        r0, [r4, #0x20]
00120a38  movs       r2, #0x28
00120a3a  add.w      r1, r4, #0x34
00120a3e  ldr        r0, [sp, #4]
00120a40  bl         #0x120c98
00120a44  cmp        r0, #0x28
00120a46  bne        #0x120a60
00120a48  ldr        r1, [pc, #0x244]
00120a4a  ldr        r0, [sp, #8]
00120a4c  cmp        r0, r1
00120a4e  bne        #0x120964
00120a50  movs       r2, #0x12
00120a52  add.w      r1, r4, #0x5c
00120a56  ldr        r0, [sp, #4]
00120a58  bl         #0x120c98
00120a5c  cmp        r0, #0x12
00120a5e  beq        #0x120a64
00120a60  mov        r0, fp
00120a62  b          #0x12090e
00120a64  ldr        r0, [r4, #0x60]
00120a66  str        r0, [r4, #0x2c]
00120a68  ldrsh.w    r1, [r4, #0x5e]
00120a6c  str        r1, [r4, #0x30]
00120a6e  udiv       r1, r0, r7
00120a72  str.w      r1, [r8]
00120a76  ldrsh.w    r1, [r4, #0x6c]
00120a7a  b          #0x120a20
00120a7c  push       {r4, r5, r6, lr}
00120a7e  mov        r4, r1
00120a80  cbz        r0, #0x120aa8
00120a82  cbz        r4, #0x120aa8
00120a84  ldr        r6, [r0]
00120a86  mov        r5, r0
00120a88  mov        r0, r6
00120a8a  bl         #0x120868
00120a8e  cbz        r0, #0x120aae
00120a90  lsrs       r1, r0, #0x10
00120a92  sub.w      r1, r1, #0x264
00120a96  subs.w     r1, r1, #0x6000
00120a9a  beq        #0x120ab4
00120a9c  cmp        r1, #0x13
00120a9e  beq        #0x120ab8
00120aa0  cmp.w      r1, #0x100
00120aa4  bne        #0x120aba
00120aa6  b          #0x120ab4
00120aa8  mov.w      r0, #-1
00120aac  pop        {r4, r5, r6, pc}
00120aae  mvn        r0, #2
00120ab2  pop        {r4, r5, r6, pc}
00120ab4  ldr        r0, [pc, #0x1d4]
00120ab6  b          #0x120aba
00120ab8  ldr        r0, [pc, #0x1d4]
00120aba  str        r0, [r4]
00120abc  mov        r0, r6
00120abe  bl         #0x120868
00120ac2  str        r0, [r4, #0xc]
00120ac4  ldr        r0, [r5, #0x24]
00120ac6  movw       r1, #0x2710
00120aca  muls       r0, r1, r0
00120acc  ldr        r1, [r5, #0xc]
00120ace  udiv       r0, r0, r1
00120ad2  movs       r1, #0xa
00120ad4  udiv       r0, r0, r1
00120ad8  str        r0, [r4, #4]
00120ada  movs       r0, #0
00120adc  pop        {r4, r5, r6, pc}
00120ade  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00120ae2  sub        sp, #0xa4
00120ae4  mov        fp, r1
00120ae6  cbz        r0, #0x120b3e
00120ae8  mov        r2, r1
00120aea  cmp.w      fp, #0
00120aee  beq        #0x120b3e
00120af0  mov        sb, r0
00120af2  ldr        r0, [r0]
00120af4  mov.w      sl, #0
00120af8  str        r0, [sp, #0xa0]
00120afa  mov        r0, sl
00120afc  bfi        r1, r0, #0, #8
00120b00  bfi        r1, r0, #8, #8
00120b04  bfi        r1, sl, #0x10, #8
00120b08  ldr        r7, [r2, #8]
00120b0a  mov        r6, sl
00120b0c  mov        r8, r1
00120b0e  ldr        r0, [sp, #0xa0]
00120b10  bl         #0x120cca
00120b14  ldr.w      r1, [sb, #0x14]
00120b18  cmp        r1, r0
00120b1a  bhs        #0x120ba8
00120b1c  subs       r5, r0, r1
00120b1e  movw       r4, #0x7fd
00120b22  cmp        r5, r4
00120b24  ble        #0x120b46
00120b26  rsbs       r1, r4, #0
00120b28  ldr        r0, [sp, #0xa0]
00120b2a  bl         #0x120cb2
00120b2e  mov        r2, r4
00120b30  mov        r1, r7
00120b32  ldr        r0, [sp, #0xa0]
00120b34  bl         #0x120c98
00120b38  mov        r5, r4
00120b3a  rsbs       r1, r4, #0
00120b3c  b          #0x120b60
00120b3e  mov.w      r0, #-1
00120b42  add        sp, #0xa4
00120b44  b          #0x120910
00120b46  rsbs       r1, r5, #0
00120b48  mov        r4, r1
00120b4a  ldr        r0, [sp, #0xa0]
00120b4c  bl         #0x120cb2
00120b50  mov        r2, r5
00120b52  mov        r1, r7
00120b54  ldr        r0, [sp, #0xa0]
00120b56  bl         #0x120c98
00120b5a  mov.w      sl, #1
00120b5e  mov        r1, r4
00120b60  ldr        r0, [sp, #0xa0]
00120b62  bl         #0x120cb2
00120b66  strb.w     r8, [r7, r5]
00120b6a  adds       r0, r7, r5
00120b6c  lsr.w      r1, r8, #8
00120b70  strb       r1, [r0, #1]
00120b72  lsr.w      r1, r8, #0x10
00120b76  strb       r1, [r0, #2]
00120b78  mov        r4, r7
00120b7a  adds       r5, r5, #3
00120b7c  cmp        r5, #3
00120b7e  bgt        #0x120bae
00120b80  ldrb       r1, [r7]
00120b82  mov        r0, r8
00120b84  bfi        r0, r1, #0, #8
00120b88  ldrb       r1, [r7, #1]
00120b8a  bfi        r0, r1, #8, #8
00120b8e  ldrb       r1, [r7, #2]
00120b90  bfi        r0, r1, #0x10, #8
00120b94  mov        r8, r0
00120b96  cbz        r6, #0x120ba2
00120b98  cmp        r6, #0
00120b9a  ble        #0x120c66
00120b9c  movs       r0, #0
00120b9e  mov        r1, sp
00120ba0  b          #0x120c32
00120ba2  cmp.w      sl, #0
00120ba6  beq        #0x120b0e
00120ba8  mvn        r0, #3
00120bac  b          #0x120b42
00120bae  ldrb       r0, [r4]
00120bb0  cmp        r0, #0x30
00120bb2  bne        #0x120c12
00120bb4  ldrb       r1, [r4, #1]
00120bb6  ldrb       r2, [r4, #3]
00120bb8  add.w      r0, r0, r1, lsl #8
00120bbc  ldrb       r1, [r4, #2]
00120bbe  lsls       r1, r1, #0x10
00120bc0  add.w      r1, r1, r2, lsl #24
00120bc4  add        r0, r1
00120bc6  ldr        r1, [pc, #0xcc]
00120bc8  cmn        r0, r1
00120bca  bne        #0x120c12
00120bcc  ldr        r0, [sp, #0xa0]
00120bce  bl         #0x120cca
00120bd2  subs       r1, r4, r7
00120bd4  add        r0, r1
00120bd6  mov        r1, sp
00120bd8  asrs       r2, r0, #0x1f
00120bda  add.w      r1, r1, r6, lsl #4
00120bde  cmp        r6, #0xa
00120be0  strd       r0, r2, [r1, #8]
00120be4  bge        #0x120c66
00120be6  adds       r6, r6, #1
00120be8  cmp        r5, #7
00120bea  ble        #0x120c1c
00120bec  ldrb       r0, [r4, #4]
00120bee  ldrb       r1, [r4, #5]
00120bf0  ldrb       r2, [r4, #7]
00120bf2  add.w      r0, r0, r1, lsl #8
00120bf6  ldrb       r1, [r4, #6]
00120bf8  lsls       r1, r1, #0x10
00120bfa  add.w      r1, r1, r2, lsl #24
00120bfe  add        r0, r1
00120c00  sub.w      r1, r5, #8
00120c04  cmp        r1, r0
00120c06  blt        #0x120c18
00120c08  add        r4, r0
00120c0a  subs       r5, r5, r0
00120c0c  adds       r4, #8
00120c0e  subs       r5, #8
00120c10  b          #0x120b7c
00120c12  adds       r4, r4, #1
00120c14  subs       r5, r5, #1
00120c16  b          #0x120b7c
00120c18  movs       r5, #0
00120c1a  b          #0x120b7c
00120c1c  adds       r4, r4, #4
00120c1e  subs       r5, r5, #4
00120c20  b          #0x120b7c
00120c22  ldr.w      r2, [sb, #0x24]
00120c26  subs       r3, r6, r0
00120c28  subs       r2, r2, r3
00120c2a  add.w      r3, r1, r0, lsl #4
00120c2e  adds       r0, r0, #1
00120c30  str        r2, [r3]
00120c32  cmp        r0, r6
00120c34  blt        #0x120c22
00120c36  add.w      r0, r1, r6, lsl #4
00120c3a  ldr        r2, [r0, #-0x10]!
00120c3e  str.w      r2, [sb, #0x24]
00120c42  ldr        r1, [r0, #8]
00120c44  ldr        r0, [sp, #0xa0]
00120c46  bl         #0x120cbe
00120c4a  ldr.w      r0, [sb, #0x24]
00120c4e  movw       r1, #0x2710
00120c52  muls       r0, r1, r0
00120c54  ldr.w      r1, [sb, #0xc]
00120c58  udiv       r0, r0, r1
00120c5c  movs       r1, #0xa
00120c5e  udiv       r1, r0, r1
00120c62  str.w      r1, [fp, #4]
00120c66  movs       r0, #0
00120c68  b          #0x120b42
00120c6a  movs       r0, r0
00120c6c  ldrsb      r1, [r0, r1]
00120c6e  movs       r0, #0x49
00120c70  ldr        r5, [pc, #0x104]
00120c72  movs       r0, #0x56
00120c74  ldr        r1, [pc, #0x130]
00120c76  strb       r3, [r2, r1]
00120c78  cmp        r0, #0x28
00120c7a  movs       r2, r2
00120c7c  strb       r2, [r1, r5]
00120c7e  ldr        r3, [pc, #0x138]
00120c80  ldr        r5, [r5, #0x74]
00120c82  ldr        r6, [r6, #0x14]
00120c84  strb       r3, [r6, #0x11]
00120c86  ldr        r2, [r6, #4]
00120c88  strb       r3, [r6, #0x11]
00120c8a  str        r2, [r6, #0x64]
00120c8c  ldr        r6, [r6, #0x14]
00120c8e  strb       r4, [r4, #0xd]
00120c90  strb       r1, [r4, #0x15]
00120c92  strb       r4, [r4, #0xd]
00120c94  ldm        r7, {r4, r6, r7}
00120c96  ldr        r4, [sp, #0x26c]
00120c98  ldr        r3, [r0]
00120c9a  bx         r3
00120c9c  push       {r4, lr}
00120c9e  ldr        r3, [r0, #4]
00120ca0  movs       r2, #1
00120ca2  blx        r3
00120ca4  movs       r0, #0
00120ca6  pop        {r4, pc}
00120ca8  push       {r4, lr}
00120caa  ldr        r3, [r0, #4]
00120cac  blx        r3
00120cae  movs       r0, #0
00120cb0  pop        {r4, pc}
00120cb2  push       {r4, lr}
00120cb4  ldr        r3, [r0, #4]
00120cb6  movs       r2, #1
00120cb8  blx        r3
00120cba  movs       r0, #0
00120cbc  pop        {r4, pc}
00120cbe  push       {r4, lr}
00120cc0  ldr        r3, [r0, #4]
00120cc2  movs       r2, #0
00120cc4  blx        r3
00120cc6  movs       r0, #0
00120cc8  pop        {r4, pc}
00120cca  ldr        r1, [r0, #8]
00120ccc  bx         r1
00120cce  cbz        r0, #0x120d04
00120cd0  cbz        r1, #0x120d04
00120cd2  ldr        r2, [r0, #0x38]
00120cd4  str        r2, [r1, #0xc]
00120cd6  ldr        r2, [r0, #0x3c]
00120cd8  str        r2, [r1, #0x10]
00120cda  ldr        r2, [r0, #8]
00120cdc  str        r2, [r1, #0x34]
00120cde  ldr        r2, [r0, #0x1c]
00120ce0  cbz        r2, #0x120d0a
00120ce2  ldr        r3, [r0, #0x20]
00120ce4  udiv       r2, r3, r2
00120ce8  str        r2, [r1, #8]
00120cea  str        r2, [r0, #0xc]
00120cec  ldr        r0, [r0, #0x18]
00120cee  movw       r3, #0x2710
00120cf2  muls       r0, r3, r0
00120cf4  udiv       r0, r0, r2
00120cf8  movs       r2, #0xa
00120cfa  udiv       r0, r0, r2
00120cfe  str        r0, [r1, #0x18]
00120d00  movs       r0, #0
00120d02  bx         lr
00120d04  mov.w      r0, #-1
00120d08  bx         lr
00120d0a  movs       r2, #0xf
00120d0c  b          #0x120ce8
00120d0e  push       {r4, r5, r6, lr}
00120d10  mov        r6, r0
00120d12  mov        r5, r1
00120d14  movs       r0, #0x84
00120d16  bl         #0x12124e
00120d1a  movs       r4, r0
00120d1c  beq        #0x120d36
00120d1e  movs       r2, #0x84
00120d20  movs       r1, #0
00120d22  bl         #0x121326
00120d26  mov        r0, r4
00120d28  str        r6, [r4]
00120d2a  bl         #0x1208ac
00120d2e  cbz        r0, #0x120d3a
00120d30  mov        r0, r4
00120d32  bl         #0x1212ca
00120d36  movs       r0, #0
00120d38  pop        {r4, r5, r6, pc}
00120d3a  mov        r1, r5
00120d3c  mov        r0, r4
00120d3e  bl         #0x120cce
00120d42  mov        r0, r4
00120d44  pop        {r4, r5, r6, pc}
00120d46  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
00120d4a  mov        r5, r1
00120d4c  movs       r4, r0
00120d4e  mov.w      r7, #-1
00120d52  beq        #0x120db4
00120d54  cbz        r5, #0x120db4
00120d56  ldr        r0, [r5, #8]
00120d58  cbz        r0, #0x120db4
00120d5a  str        r0, [sp, #8]
00120d5c  mov        r1, sp
00120d5e  mov        r0, r4
00120d60  bl         #0x120a7c
00120d64  adds       r1, r0, #1
00120d66  beq        #0x120db4
00120d68  ldr        r1, [sp, #0xc]
00120d6a  mvn        r8, #2
00120d6e  cmp        r1, #0
00120d70  beq        #0x120e0c
00120d72  adds       r0, r0, #3
00120d74  beq        #0x120e0c
00120d76  movs       r0, #2
00120d78  strb       r0, [r5]
00120d7a  ldr        r1, [pc, #0x248]
00120d7c  ldr        r0, [sp]
00120d7e  cmp        r0, r1
00120d80  bne        #0x120d8c
00120d82  movs       r0, #0
00120d84  strb       r0, [r5]
00120d86  ldr        r0, [r4, #0x24]
00120d88  adds       r0, r0, #1
00120d8a  str        r0, [r4, #0x24]
00120d8c  ldr        r1, [pc, #0x238]
00120d8e  ldr        r0, [sp]
00120d90  cmp        r0, r1
00120d92  bne        #0x120d98
00120d94  movs       r0, #1
00120d96  strb       r0, [r5]
00120d98  ldr        r1, [pc, #0x230]
00120d9a  ldr        r0, [sp]
00120d9c  cmp        r0, r1
00120d9e  beq        #0x120e0c
00120da0  ldr        r1, [pc, #0x22c]
00120da2  cmp        r0, r1
00120da4  beq        #0x120e0c
00120da6  ldrb       r0, [r5]
00120da8  cmp        r0, #2
00120daa  beq        #0x120db4
00120dac  ldr        r1, [r4, #0x28]
00120dae  cbz        r1, #0x120dbc
00120db0  movs       r6, #0
00120db2  b          #0x120dc4
00120db4  mov        r0, r7
00120db6  add        sp, #0x10
00120db8  pop.w      {r4, r5, r6, r7, r8, pc}
00120dbc  ldr        r1, [sp, #0xc]
00120dbe  rsbs       r1, r1, #0
00120dc0  and        r6, r1, #3
00120dc4  cmp        r0, #1
00120dc6  bne        #0x120e50
00120dc8  ldr        r1, [sp, #0xc]
00120dca  add.w      r0, r6, #8
00120dce  add        r0, r1
00120dd0  cmp.w      r0, #0x800
00120dd4  bls        #0x120de4
00120dd6  movs       r2, #0
00120dd8  movs       r3, #0xb
00120dda  mov        r1, r2
00120ddc  adr        r0, #0x1f4
00120dde  bl         #0x1220da
00120de2  b          #0x120db4
00120de4  ldr        r0, [sp, #8]
00120de6  ldr        r1, [r4, #0x2c]
00120de8  str        r1, [r0]
00120dea  ldr        r1, [r4, #0x30]
00120dec  str        r1, [r0, #4]
00120dee  ldr        r0, [sp, #8]
00120df0  adds       r0, #8
00120df2  str        r0, [sp, #8]
00120df4  ldr        r0, [r4, #0x28]
00120df6  cbz        r0, #0x120e10
00120df8  ldr        r0, [sp, #0xc]
00120dfa  ldr        r1, [sp, #8]
00120dfc  adds       r2, r0, r6
00120dfe  ldr        r0, [r4]
00120e00  bl         #0x120c98
00120e04  ldr        r1, [sp, #0xc]
00120e06  add        r1, r6
00120e08  cmp        r1, r0
00120e0a  beq        #0x120e50
00120e0c  mov        r0, r8
00120e0e  b          #0x120db6
00120e10  ldr        r1, [sp, #8]
00120e12  movs       r2, #4
00120e14  ldr        r0, [r4]
00120e16  bl         #0x120c98
00120e1a  cmp        r0, #4
00120e1c  bne        #0x120e0c
00120e1e  ldr        r0, [sp, #8]
00120e20  subs       r6, r6, #4
00120e22  adds       r0, r0, #4
00120e24  str        r0, [sp, #8]
00120e26  ldr        r0, [sp, #0xc]
00120e28  ldr        r1, [sp, #8]
00120e2a  lsls       r0, r0, #1
00120e2c  subs       r0, #8
00120e2e  str        r0, [r1]
00120e30  ldr        r0, [sp, #8]
00120e32  adds       r0, r0, #4
00120e34  str        r0, [sp, #8]
00120e36  ldr        r0, [sp, #0xc]
00120e38  ldr        r1, [sp, #8]
00120e3a  adds       r2, r0, r6
00120e3c  ldr        r0, [r4]
00120e3e  bl         #0x120c98
00120e42  ldr        r1, [sp, #0xc]
00120e44  add        r1, r6
00120e46  cmp        r1, r0
00120e48  bne        #0x120e0c
00120e4a  ldr        r0, [sp, #0xc]
00120e4c  adds       r0, r0, #4
00120e4e  str        r0, [sp, #0xc]
00120e50  ldr        r0, [sp, #4]
00120e52  str        r0, [r5, #4]
00120e54  ldrb       r0, [r5]
00120e56  cmp        r0, #1
00120e58  ldr        r0, [sp, #0xc]
00120e5a  bne        #0x120e60
00120e5c  adds       r0, #8
00120e5e  str        r0, [sp, #0xc]
00120e60  str        r0, [r5, #0xc]
00120e62  movs       r0, #0
00120e64  b          #0x120db6
00120e66  push       {r4, lr}
00120e68  cbz        r0, #0x120e6e
00120e6a  bl         #0x1212ca
00120e6e  movs       r0, #0
00120e70  pop        {r4, pc}
00120e72  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
00120e76  mov        r5, r1
00120e78  mov.w      r1, #-1
00120e7c  cbz        r0, #0x120e94
00120e7e  cbz        r5, #0x120e94
00120e80  mov        r4, r0
00120e82  ldrb       r0, [r5]
00120e84  cbz        r0, #0x120e98
00120e86  movs       r2, #8
00120e88  movs       r7, #0xa
00120e8a  cmp        r0, #1
00120e8c  beq        #0x120eac
00120e8e  cmp        r0, #2
00120e90  bne        #0x120eaa
00120e92  b          #0x120f50
00120e94  mov        r0, r1
00120e96  b          #0x120db6
00120e98  ldr        r0, [r5, #8]
00120e9a  str        r0, [r4, #0x24]
00120e9c  ldr        r1, [r5, #4]
00120e9e  cmp        r1, #0
00120ea0  beq        #0x120eaa
00120ea2  movs       r2, #0
00120ea4  ldr        r0, [r4]
00120ea6  bl         #0x120ca8
00120eaa  b          #0x120fb4
00120eac  ldr        r0, [r4, #8]
00120eae  mvn        r6, #2
00120eb2  cbnz       r0, #0x120ed4
00120eb4  ldr        r0, [r4, #0x28]
00120eb6  cbz        r0, #0x120ed4
00120eb8  movs       r0, #0
00120eba  ldr        r5, [pc, #0x108]
00120ebc  str        r1, [sp]
00120ebe  str        r0, [sp, #0xc]
00120ec0  mov        r1, sp
00120ec2  mov        r0, r4
00120ec4  bl         #0x120a7c
00120ec8  adds       r0, r0, #3
00120eca  beq        #0x120fba
00120ecc  ldr        r0, [r4, #0x28]
00120ece  cbz        r0, #0x120f0a
00120ed0  movs       r0, #0
00120ed2  b          #0x120f12
00120ed4  ldr        r0, [r5, #8]
00120ed6  ldr        r1, [r4, #0x24]
00120ed8  add        r0, r1
00120eda  ldr        r1, [r4, #0x18]
00120edc  cmp        r0, r1
00120ede  bhs        #0x120fba
00120ee0  ldr        r1, [r4, #4]
00120ee2  add.w      r0, r2, r0, lsl #5
00120ee6  add        r1, r0
00120ee8  adds       r1, #8
00120eea  ldr        r0, [r4]
00120eec  bl         #0x120cbe
00120ef0  ldr        r0, [r4]
00120ef2  bl         #0x120868
00120ef6  ldr        r1, [r4, #0x14]
00120ef8  add        r1, r0
00120efa  subs       r1, r1, #4
00120efc  ldr        r0, [r4]
00120efe  bl         #0x120cbe
00120f02  ldr        r0, [r4, #0x24]
00120f04  ldr        r1, [r5, #8]
00120f06  add        r0, r1
00120f08  b          #0x120fa0
00120f0a  ldr        r0, [sp, #0xc]
00120f0c  rsbs       r0, r0, #0
00120f0e  and        r0, r0, #3
00120f12  ldr        r1, [sp, #0xc]
00120f14  add        r1, r0
00120f16  ldr        r0, [r4]
00120f18  bl         #0x120c9c
00120f1c  ldr        r0, [sp]
00120f1e  cmp        r0, r5
00120f20  bne        #0x120ec0
00120f22  ldr        r0, [r4, #0x24]
00120f24  mov        r1, sp
00120f26  adds       r0, r0, #1
00120f28  str        r0, [r4, #0x24]
00120f2a  mov        r0, r4
00120f2c  bl         #0x120a7c
00120f30  adds       r0, r0, #3
00120f32  beq        #0x120fba
00120f34  ldr        r0, [r4, #0x28]
00120f36  cbz        r0, #0x120f3c
00120f38  movs       r0, #0
00120f3a  b          #0x120f44
00120f3c  ldr        r0, [sp, #0xc]
00120f3e  rsbs       r0, r0, #0
00120f40  and        r0, r0, #3
00120f44  ldr        r1, [sp, #0xc]
00120f46  add        r1, r0
00120f48  ldr        r0, [r4]
00120f4a  bl         #0x120c9c
00120f4e  b          #0x120fb4
00120f50  ldr        r0, [r4, #8]
00120f52  mvn        r6, #1
00120f56  cbnz       r0, #0x120f6e
00120f58  ldr        r0, [r4, #0x28]
00120f5a  cbz        r0, #0x120f6e
00120f5c  ldr        r0, [r5, #0x10]
00120f5e  str        r0, [sp, #8]
00120f60  mov        r1, sp
00120f62  mov        r0, r4
00120f64  bl         #0x120ade
00120f68  adds       r0, r0, #4
00120f6a  beq        #0x120fba
00120f6c  b          #0x120fb4
00120f6e  ldr        r0, [r4, #0x24]
00120f70  ldr        r1, [r5, #8]
00120f72  cmp        r0, r1
00120f74  bls        #0x120fba
00120f76  subs       r0, r0, r1
00120f78  ldr        r1, [r4, #4]
00120f7a  add.w      r0, r2, r0, lsl #5
00120f7e  add        r1, r0
00120f80  adds       r1, #8
00120f82  ldr        r0, [r4]
00120f84  bl         #0x120cbe
00120f88  ldr        r0, [r4]
00120f8a  bl         #0x120868
00120f8e  ldr        r1, [r4, #0x14]
00120f90  add        r1, r0
00120f92  subs       r1, r1, #4
00120f94  ldr        r0, [r4]
00120f96  bl         #0x120cbe
00120f9a  ldr        r0, [r4, #0x24]
00120f9c  ldr        r1, [r5, #8]
00120f9e  subs       r0, r0, r1
00120fa0  movw       r1, #0x2710
00120fa4  str        r0, [r4, #0x24]
00120fa6  muls       r0, r1, r0
00120fa8  ldr        r1, [r4, #0xc]
00120faa  udiv       r0, r0, r1
00120fae  udiv       r0, r0, r7
00120fb2  str        r0, [sp, #4]
00120fb4  movs       r0, #0
00120fb6  b          #0x120db6
00120fb8  b          #0x120fba
00120fba  mov        r0, r6
00120fbc  b          #0x120db6
00120fbe  ldr        r0, [pc, #0x28]
00120fc0  bx         lr
00120fc2  movs       r0, r0
00120fc4  ldr        r6, [r6, #0x14]
00120fc6  strb       r4, [r4, #0xd]
00120fc8  strb       r1, [r4, #0x15]
00120fca  strb       r4, [r4, #0xd]
00120fcc  str        r1, [r5, #0x44]
00120fce  adds       r1, #0x78
00120fd0  ldr        r5, [pc, #0x104]
00120fd2  ldrsh      r6, [r2, r5]
00120fd4  strb       r1, [r4, #0x15]
00120fd6  ldr        r4, [r4, #0x14]
00120fd8  movs       r0, #0x6f
00120fda  ldr        r0, [r6, #0x34]
00120fdc  movs       r0, #0x74
00120fde  ldr        r4, [r6, #0x74]
00120fe0  movs       r0, #0x6f
00120fe2  ldr        r4, [r5, #0x74]
00120fe4  str        r6, [r5, #0x74]
00120fe6  movs       r1, r4
00120fe8  cmp        r0, #0x2c
00120fea  movs       r2, r2
00120fec  push       {r3, r4, r5, lr}
00120fee  mov        r5, r0
00120ff0  ldr        r0, [pc, #0x344]
00120ff2  ldrb       r2, [r0]
00120ff4  ldrd       r3, r0, [r0, #8]
00120ff8  cmp        r2, #1
00120ffa  beq        #0x12100a
00120ffc  movs       r2, #0xd
00120ffe  str        r2, [sp]
00121000  mov        r2, r1
00121002  mov        r1, r5
00121004  bl         #0x1220ca
00121008  pop        {r3, r4, r5, pc}
0012100a  ldr        r2, [pc, #0x330]
0012100c  ldr        r4, [r2]
0012100e  mov        r2, r1
00121010  add        sp, #4
00121012  mov        r1, r5
00121014  mov        ip, r4
00121016  pop.w      {r4, r5, lr}
0012101a  bx         ip
0012101c  push       {r3, r4, r5, lr}
0012101e  mov        r5, r0
00121020  ldr        r0, [pc, #0x314]
00121022  ldrb       r2, [r0]
00121024  ldrd       r3, r0, [r0, #8]
00121028  cmp        r2, #1
0012102a  beq        #0x12103c
0012102c  movs       r2, #0xb
0012102e  str        r2, [sp]
00121030  mov        r2, r1
00121032  mov        r1, r5
00121034  bl         #0x1220ca
00121038  uxtb       r0, r0
0012103a  pop        {r3, r4, r5, pc}
0012103c  ldr        r2, [pc, #0x2fc]
0012103e  ldr        r4, [r2, #4]
00121040  mov        r2, r1
00121042  add        sp, #4
00121044  mov        r1, r5
00121046  mov        ip, r4
00121048  pop.w      {r4, r5, lr}
0012104c  bx         ip
0012104e  push       {r2, r3, r4, lr}
00121050  movs       r0, #0
00121052  str        r0, [sp, #4]
00121054  ldr        r0, [pc, #0x2e0]
00121056  ldrb       r1, [r0]
00121058  ldrd       r2, r0, [r0, #8]
0012105c  cmp        r1, #1
0012105e  beq        #0x121070
00121060  movs       r1, #0xc
00121062  str        r1, [sp]
00121064  movs       r3, #0
00121066  add        r1, sp, #4
00121068  bl         #0x1220ca
0012106c  ldr        r0, [sp, #4]
0012106e  pop        {r2, r3, r4, pc}
00121070  ldr        r1, [pc, #0x2c8]
00121072  ldr        r3, [r1, #8]
00121074  add        r1, sp, #4
00121076  blx        r3
00121078  b          #0x12106c
0012107a  push       {r4, lr}
0012107c  orr.w      r4, r2, r0
00121080  movs       r3, #0
00121082  orrs       r4, r1
00121084  lsls       r4, r4, #0x1e
00121086  bne        #0x1210a8
00121088  asrs       r4, r2, #0x1f
0012108a  add.w      r2, r2, r4, lsr #30
0012108e  b          #0x12109a
00121090  ldr.w      r4, [r1, r3, lsl #2]
00121094  str.w      r4, [r0, r3, lsl #2]
00121098  adds       r3, r3, #1
0012109a  cmp.w      r3, r2, asr #2
0012109e  blt        #0x121090
001210a0  pop        {r4, pc}
001210a2  ldrb       r4, [r1, r3]
001210a4  strb       r4, [r0, r3]
001210a6  adds       r3, r3, #1
001210a8  cmp        r3, r2
001210aa  blt        #0x1210a2
001210ac  pop        {r4, pc}
001210ae  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001210b2  mov        sb, r1
001210b4  ldr        r1, [pc, #0x280]
001210b6  mov        r0, r2
001210b8  movs       r5, #0
001210ba  ldr        r1, [r1, #8]
001210bc  cbz        r1, #0x1210f8
001210be  cmp        r0, #0
001210c0  beq        #0x1210f4
001210c2  ldr        r7, [pc, #0x278]
001210c4  mov        r4, r2
001210c6  mov.w      r8, #0x200
001210ca  adds       r7, #0xc
001210cc  mov.w      sl, #1
001210d0  ldr        r2, [r7, #8]
001210d2  cmp        r2, r4
001210d4  blo        #0x1210fe
001210d6  ldrd       r0, r1, [r7]
001210da  add        r1, r0
001210dc  add.w      r0, sb, r5
001210e0  mov        r2, r4
001210e2  bl         #0x12107a
001210e6  ldr        r0, [r7, #4]
001210e8  add        r0, r4
001210ea  str        r0, [r7, #4]
001210ec  ldr        r0, [r7, #8]
001210ee  subs       r0, r0, r4
001210f0  str        r0, [r7, #8]
001210f2  adds       r0, r5, r4
001210f4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
001210f8  mov.w      r0, #-1
001210fc  b          #0x1210f4
001210fe  ldr        r0, [r7, #0xc]
00121100  cbz        r0, #0x121106
00121102  mov        r4, r2
00121104  b          #0x1210d0
00121106  ldrd       r0, r1, [r7]
0012110a  add        r1, r0
0012110c  mov        r0, sb
0012110e  bl         #0x12107a
00121112  ldr        r0, [r7, #8]
00121114  subs       r4, r4, r0
00121116  add        r5, r0
00121118  movs       r0, #0
0012111a  str        r0, [r7, #4]
0012111c  str        r0, [r7, #8]
0012111e  str        r0, [r7, #0xc]
00121120  b          #0x121160
00121122  add.w      r6, sb, r5
00121126  lsls       r0, r6, #0x1e
00121128  beq        #0x121144
0012112a  mov        r1, r8
0012112c  ldr        r0, [r7]
0012112e  bl         #0x120fec
00121132  str        r0, [r7, #8]
00121134  cmp        r0, r8
00121136  bne        #0x121150
00121138  mov        r0, r6
0012113a  mov        r2, r8
0012113c  ldr        r1, [r7]
0012113e  bl         #0x12107a
00121142  b          #0x121158
00121144  mov        r0, r6
00121146  mov        r1, r8
00121148  bl         #0x120fec
0012114c  cmp        r0, r8
0012114e  beq        #0x121158
00121150  movs       r4, #0
00121152  str.w      sl, [r7, #0xc]
00121156  b          #0x1210d0
00121158  sub.w      r4, r4, #0x200
0012115c  add.w      r5, r5, #0x200
00121160  cmp        r4, r8
00121162  bhi        #0x121122
00121164  mov        r6, r8
00121166  mov        r1, r8
00121168  ldr        r0, [r7]
0012116a  bl         #0x120fec
0012116e  str        r0, [r7, #8]
00121170  cmp        r0, r6
00121172  bhs        #0x1210d0
00121174  str.w      sl, [r7, #0xc]
00121178  b          #0x1210d0
0012117a  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012117e  ldr        r0, [pc, #0x1b8]
00121180  mov        r8, r1
00121182  mov.w      sl, #0
00121186  ldr        r0, [r0, #8]
00121188  mov.w      r4, #-1
0012118c  cbz        r0, #0x1211e6
0012118e  ldr        r5, [pc, #0x1ac]
00121190  movs       r6, #0
00121192  mov.w      sb, #1
00121196  mov.w      r7, #0x200
0012119a  adds       r5, #0xc
0012119c  cbz        r2, #0x1211a8
0012119e  cmp        r2, #1
001211a0  beq        #0x1211d8
001211a2  cmp        r2, #2
001211a4  bne        #0x1211c4
001211a6  b          #0x1211c8
001211a8  lsrs       r0, r1, #9
001211aa  ubfx       r4, r8, #0, #9
001211ae  lsls       r0, r0, #9
001211b0  b          #0x1211f2
001211b2  mov        r0, r7
001211b4  b          #0x1211ba
001211b6  strd       r0, sb, [r5, #8]
001211ba  cmp        r0, r4
001211bc  blo        #0x121210
001211be  subs       r0, r0, r4
001211c0  strd       r4, r0, [r5, #4]
001211c4  mov        r0, sl
001211c6  b          #0x1210f4
001211c8  movs       r1, #2
001211ca  movs       r0, #0
001211cc  bl         #0x12101c
001211d0  bl         #0x12104e
001211d4  add        r0, r8
001211d6  b          #0x1211ea
001211d8  bl         #0x12104e
001211dc  ldr        r1, [r5, #8]
001211de  subs       r0, r0, r1
001211e0  adds.w     r0, r0, r8
001211e4  bpl        #0x1211ea
001211e6  mov        r0, r4
001211e8  b          #0x1210f4
001211ea  ubfx       r4, r0, #0, #9
001211ee  bfc        r0, #0, #9
001211f2  movs       r1, #0
001211f4  bl         #0x12101c
001211f8  str        r6, [r5, #4]
001211fa  str        r6, [r5, #8]
001211fc  mov        sl, r0
001211fe  str        r6, [r5, #0xc]
00121200  mov        r1, r7
00121202  ldr        r0, [r5]
00121204  bl         #0x120fec
00121208  str        r7, [r5, #8]
0012120a  cmp        r0, r7
0012120c  bne        #0x1211b6
0012120e  b          #0x1211b2
00121210  mov        r4, r0
00121212  b          #0x1211be
00121214  ldr        r0, [pc, #0x124]
00121216  adds       r0, #0xc
00121218  ldr        r0, [r0, #4]
0012121a  bx         lr
0012121c  push       {r2, r3, r4, lr}
0012121e  movs       r0, #0
00121220  str        r0, [sp, #4]
00121222  ldr        r0, [pc, #0x114]
00121224  ldr        r2, [r0, #8]
00121226  cbz        r2, #0x121248
00121228  movs       r1, #0xc
0012122a  str        r1, [sp]
0012122c  movs       r3, #0
0012122e  add        r1, sp, #4
00121230  ldr        r0, [r0, #0xc]
00121232  bl         #0x1220ca
00121236  ldr        r0, [sp, #4]
00121238  cmp        r0, #0
0012123a  ble        #0x121246
0012123c  ldr        r1, [pc, #0xfc]
0012123e  adds       r1, #0xc
00121240  ldr        r1, [r1, #8]
00121242  subs       r0, r0, r1
00121244  str        r0, [sp, #4]
00121246  pop        {r2, r3, r4, pc}
00121248  mov.w      r0, #-1
0012124c  pop        {r2, r3, r4, pc}
0012124e  push       {r4, lr}
00121250  ldr        r4, [pc, #0xe4]
00121252  mov        r3, r0
00121254  ldr        r0, [r4, #4]
00121256  add.w      r2, r0, #0x108000
0012125a  add        r0, r3
0012125c  str        r0, [r4, #4]
0012125e  mov        r0, r2
00121260  pop        {r4, pc}
00121262  push       {r3, r4, r5, r6, r7, lr}
00121264  ldr        r4, [pc, #0xd0]
00121266  mov        r5, r0
00121268  mov        r0, r2
0012126a  str        r2, [r4, #0xc]
0012126c  movs       r2, #5
0012126e  str        r2, [sp]
00121270  movs       r3, #0
00121272  movs       r2, #1
00121274  bl         #0x1220ca
00121278  str        r0, [r4, #8]
0012127a  cbz        r0, #0x12129a
0012127c  movs       r6, #0xb
0012127e  mov        r3, r0
00121280  str        r6, [sp]
00121282  movs       r2, #2
00121284  movs       r1, #0
00121286  ldr        r0, [r4, #0xc]
00121288  bl         #0x1220ca
0012128c  str        r6, [sp]
0012128e  ldrd       r3, r0, [r4, #8]
00121292  movs       r2, #0
00121294  mov        r1, r2
00121296  bl         #0x1220ca
0012129a  ldr        r0, [r4, #8]
0012129c  str        r0, [r5, #8]
0012129e  mov.w      r0, #0x200
001212a2  bl         #0x12124e
001212a6  ldr        r1, [pc, #0x94]
001212a8  adds       r1, #0xc
001212aa  movs       r2, #0
001212ac  strd       r0, r2, [r1]
001212b0  str        r2, [r1, #8]
001212b2  str        r2, [r1, #0xc]
001212b4  cbz        r0, #0x1212ba
001212b6  ldr        r0, [r4, #8]
001212b8  pop        {r3, r4, r5, r6, r7, pc}
001212ba  movs       r2, #0
001212bc  movs       r3, #0xb
001212be  mov        r1, r2
001212c0  adr        r0, #0x7c
001212c2  bl         #0x1220da
001212c6  movs       r0, #0
001212c8  pop        {r3, r4, r5, r6, r7, pc}
001212ca  bx         lr
001212cc  push       {r3, r4, r5, r6, r7, lr}
001212ce  ldr        r1, [pc, #0x6c]
001212d0  mov        r6, r0
001212d2  adds       r1, #0xc
001212d4  movs       r4, #0
001212d6  ldr        r0, [r1]
001212d8  cbz        r0, #0x1212e2
001212da  str        r4, [r1]
001212dc  str        r4, [r1, #4]
001212de  str        r4, [r1, #8]
001212e0  str        r4, [r1, #0xc]
001212e2  ldr        r0, [r6, #8]
001212e4  cmp        r0, #0
001212e6  beq        #0x121300
001212e8  ldr        r5, [pc, #0x4c]
001212ea  movs       r0, #7
001212ec  str        r0, [sp]
001212ee  ldrd       r1, r0, [r5, #8]
001212f2  movs       r3, #0
001212f4  mov        r2, r3
001212f6  bl         #0x1220ca
001212fa  str        r4, [r6, #8]
001212fc  movs       r0, #0
001212fe  str        r4, [r5, #8]
00121300  pop        {r3, r4, r5, r6, r7, pc}
00121302  ldr        r1, [pc, #0x54]
00121304  str        r1, [r0]
00121306  ldr        r1, [pc, #0x54]
00121308  str        r1, [r0, #4]
0012130a  movs       r1, #0
0012130c  str        r1, [r0, #8]
0012130e  bx         lr
00121310  ldr        r1, [pc, #0x4c]
00121312  str        r1, [r0]
00121314  ldr        r1, [pc, #0x4c]
00121316  str        r1, [r0, #4]
00121318  ldr        r1, [pc, #0x4c]
0012131a  str        r1, [r0, #8]
0012131c  ldr        r1, [pc, #0x4c]
0012131e  str        r1, [r0, #0xc]
00121320  ldr        r1, [pc, #0x4c]
00121322  str        r1, [r0, #0x10]
00121324  bx         lr
00121326  movs       r3, #0
00121328  uxtb       r1, r1
0012132a  b          #0x121330
0012132c  strb       r1, [r0, r3]
0012132e  adds       r3, r3, #1
00121330  cmp        r3, r2
00121332  blt        #0x12132c
00121334  bx         lr
00121336  movs       r0, r0
00121338  cmp        r0, #0
0012133a  movs       r2, r2
0012133c  cmp        r0, #0x68
0012133e  movs       r2, r2
00121340  strb       r6, [r6, #1]
00121342  ldr        r0, [r4, #0x50]
00121344  ldr        r1, [r4, #0x44]
00121346  ldr        r4, [r5, #0x74]
00121348  movs       r0, #0x63
0012134a  ldr        r1, [r5, #0x74]
0012134c  strb       r2, [r4, #0x15]
0012134e  movs       r0, #0x66
00121350  str        r6, [r4, #0x14]
00121352  ldr        r1, [r5, #0x44]
00121354  movs       r1, r4
00121356  movs       r0, r0
00121358  asrs       r3, r4, #9
0012135a  movs       r2, r2
0012135c  asrs       r5, r1, #0xb
0012135e  movs       r2, r2
00121360  asrs       r7, r5, #2
00121362  movs       r2, r2
00121364  asrs       r3, r7, #5
00121366  movs       r2, r2
00121368  asrs       r5, r3, #8
0012136a  movs       r2, r2
0012136c  asrs       r5, r2, #8
0012136e  movs       r2, r2
00121370  lsrs       r5, r5, #0x1f
00121372  movs       r2, r2
00121374  ldr        r2, [pc, #0x238]
00121376  ldr        r3, [r2, #0x28]
00121378  cmp        r1, #1
0012137a  bic        r3, r3, #0x70000
0012137e  orr        r3, r3, #0x20000000
00121382  orr.w      r0, r3, r0, lsl #10
00121386  orr        r0, r0, #0x3bc
0012138a  orr        r0, r0, #3
0012138e  bne        #0x121394
00121390  orr        r0, r0, #0x40
00121394  str        r0, [r2, #0x28]
00121396  ldr        r0, [r2, #0x2c]
00121398  orr        r0, r0, #0x800
0012139c  orr        r0, r0, #8
001213a0  str        r0, [r2, #0x2c]
001213a2  bx         lr
001213a4  push       {r4, r5, r6, lr}
001213a6  mov        r4, r0
001213a8  mov.w      r0, #-0x40000000
001213ac  ldr        r1, [r0, #4]
001213ae  bic        r1, r1, #4
001213b2  str        r1, [r0, #4]
001213b4  movs       r1, #0
001213b6  adds       r1, r1, #1
001213b8  cmp        r1, #0x14
001213ba  blo        #0x1213b6
001213bc  ldr        r1, [r0, #4]
001213be  orr        r1, r1, #4
001213c2  str        r1, [r0, #4]
001213c4  ldr        r5, [pc, #0x1ec]
001213c6  ldr        r0, [r5, #0xc]!
001213ca  orr        r0, r0, #4
001213ce  str        r0, [r5]
001213d0  ldr        r0, [r5]
001213d2  orr        r0, r0, #0x800
001213d6  str        r0, [r5]
001213d8  mov        r0, r4
001213da  bl         #0x12152a
001213de  ldr        r0, [r5, #0x7c]
001213e0  orr        r0, r0, #0x400
001213e4  str        r0, [r5, #0x7c]
001213e6  cmp        r4, #0x60
001213e8  beq        #0x121434
001213ea  movs       r0, #2
001213ec  bl         #0x121596
001213f0  ldr        r0, [pc, #0x1bc]
001213f2  ldr        r1, [r0, #4]
001213f4  bic        r1, r1, #1
001213f8  orr        r1, r1, #0x12
001213fc  str        r1, [r0, #4]
001213fe  ldr        r1, [r0, #4]
00121400  orr        r1, r1, #1
00121404  str        r1, [r0, #4]
00121406  ldr        r1, [r0, #4]
00121408  orr        r1, r1, #0x80
0012140c  str        r1, [r0, #4]
0012140e  ldr        r1, [r0]
00121410  orr        r1, r1, #0x10
00121414  str        r1, [r0]
00121416  ldr        r1, [pc, #0x1a0]
00121418  ldr        r1, [r1]
0012141a  cmp        r1, #0xff
0012141c  bhi        #0x121438
0012141e  ldr        r2, [r0, #0x14]
00121420  bic        r2, r2, #0xff
00121424  orrs       r2, r1
00121426  str        r2, [r0, #0x14]
00121428  ldr        r2, [r0, #0x18]
0012142a  bic        r2, r2, #0xff
0012142e  orrs       r2, r1
00121430  str        r2, [r0, #0x18]
00121432  b          #0x121442
00121434  movs       r0, #1
00121436  b          #0x1213ec
00121438  movs       r3, #0xb
0012143a  movs       r2, #2
0012143c  adr        r0, #0x17c
0012143e  bl         #0x1220da
00121442  ldr        r0, [pc, #0x18c]
00121444  ldr        r0, [r0]
00121446  cbz        r0, #0x121452
00121448  movs       r1, #1
0012144a  pop.w      {r4, r5, r6, lr}
0012144e  movs       r0, #1
00121450  b          #0x121374
00121452  movs       r1, #0
00121454  b          #0x12144a
00121456  ldr        r0, [pc, #0x158]
00121458  ldr        r1, [r0, #4]
0012145a  bic        r1, r1, #1
0012145e  str        r1, [r0, #4]
00121460  ldr        r1, [r0]
00121462  bic        r1, r1, #2
00121466  str        r1, [r0]
00121468  ldr        r1, [r0]
0012146a  bic        r1, r1, #1
0012146e  str        r1, [r0]
00121470  ldr        r1, [r0]
00121472  bic        r1, r1, #0x10
00121476  str        r1, [r0]
00121478  movs       r0, #0
0012147a  bx         lr
0012147c  ldr        r0, [pc, #0x134]
0012147e  ldr        r1, [r0, #8]
00121480  orr        r1, r1, #1
00121484  str        r1, [r0, #8]
00121486  mov.w      r0, #-0x40000000
0012148a  ldr        r1, [r0]
0012148c  orr        r1, r1, #1
00121490  str        r1, [r0]
00121492  ldr        r0, [pc, #0x11c]
00121494  ldr        r1, [r0, #4]
00121496  bic        r1, r1, #1
0012149a  str        r1, [r0, #4]
0012149c  ldr        r0, [pc, #0x134]
0012149e  ldr        r0, [r0]
001214a0  b          #0x1213a4
001214a2  ldr        r2, [pc, #0x134]
001214a4  push       {r4, lr}
001214a6  movs       r3, #0
001214a8  str.w      r3, [r2, #0x100]
001214ac  ldr.w      r4, [r2, #0x100]
001214b0  orr        r4, r4, #0x100000
001214b4  str.w      r4, [r2, #0x100]
001214b8  ldr.w      r4, [r2, #0x100]
001214bc  orr        r4, r4, #0x8b00
001214c0  str.w      r4, [r2, #0x100]
001214c4  str.w      r0, [r2, #0x108]
001214c8  str.w      r3, [r2, #0x10c]
001214cc  ldr        r0, [pc, #0xe0]
001214ce  ldr        r3, [r0, #4]
001214d0  bic        r3, r3, #0x30
001214d4  str        r3, [r0, #4]
001214d6  ldr        r3, [r0, #4]
001214d8  orr        r3, r3, #0x10
001214dc  str        r3, [r0, #4]
001214de  ldr        r3, [r0, #4]
001214e0  orr        r3, r3, #0x80
001214e4  str        r3, [r0, #4]
001214e6  str.w      r1, [r2, #0x118]
001214ea  ldr        r1, [r2, #4]!
001214ee  bic        r1, r1, #0x10001
001214f2  str        r1, [r2], #0x98
001214f6  mov.w      r1, #0x10001
001214fa  str        r1, [r2, #-0x9c]
001214fe  ldr        r1, [r0, #4]
00121500  orr        r1, r1, #1
00121504  str        r1, [r0, #4]
00121506  ldr        r1, [r0, #4]
00121508  orr        r1, r1, #2
0012150c  str        r1, [r0, #4]
0012150e  pop        {r4, pc}
00121510  ldr        r0, [pc, #0xc4]
00121512  ldr.w      r1, [r0, #0x104]
00121516  orr        r1, r1, #1
0012151a  str.w      r1, [r0, #0x104]
0012151e  bx         lr
00121520  ldr        r0, [pc, #0xb4]
00121522  ldr        r1, [r0]
00121524  lsls       r1, r1, #0x1f
00121526  beq        #0x121522
00121528  b          #0x121456
0012152a  movs       r1, #0xb
0012152c  udiv       r2, r0, r1
00121530  push       {r4, r5, lr}
00121532  mls        r1, r1, r2, r0
00121536  cbz        r1, #0x121578
00121538  movs       r4, #0
0012153a  movs       r3, #0
0012153c  mov        r1, r3
0012153e  cbz        r4, #0x12157c
00121540  movs       r2, #0xb0
00121542  udiv       r0, r2, r0
00121546  ldr        r2, [pc, #0x94]
00121548  ldrb       r5, [r2, r1]
0012154a  cmp        r5, r0
0012154c  beq        #0x121556
0012154e  adds       r1, r1, #1
00121550  uxtb       r1, r1
00121552  cmp        r1, #8
00121554  blo        #0x121548
00121556  cmp        r1, #8
00121558  beq        #0x121590
0012155a  ldr        r0, [pc, #0x58]
0012155c  ldr        r2, [r0, #0x88]!
00121560  bic        r2, r2, #0x57
00121564  str        r2, [r0]
00121566  ldr        r2, [r0]
00121568  orr.w      r1, r1, r3, lsl #4
0012156c  orr.w      r2, r2, r4, lsl #6
00121570  orrs       r2, r1
00121572  str        r2, [r0]
00121574  movs       r0, #0
00121576  pop        {r4, r5, pc}
00121578  movs       r4, #1
0012157a  b          #0x12153a
0012157c  movs       r2, #0xc0
0012157e  udiv       r0, r2, r0
00121582  cmp        r0, #0x10
00121584  beq        #0x12158a
00121586  cmp        r0, #0x18
00121588  bne        #0x121546
0012158a  lsrs       r0, r0, #1
0012158c  movs       r3, #1
0012158e  b          #0x121546
00121590  mov.w      r0, #-1
00121594  pop        {r4, r5, pc}
00121596  ldr        r2, [pc, #0x18]
00121598  ldr        r1, [r2]
0012159a  bic        r1, r1, #0xc
0012159e  orr        r1, r1, #0x100
001215a2  orr.w      r0, r1, r0, lsl #2
001215a6  orr        r0, r0, #3
001215aa  str        r0, [r2]
001215ac  bx         lr
001215ae  movs       r0, r0
001215b0  movs       r0, r0
001215b2  stm        r0!, {r3, r4}
001215b4  asrs       r0, r0, #0x20
001215b6  .data      ; 00c0
001215b8  cmp        r0, #0x60
001215ba  movs       r2, r2
001215bc  ldr        r6, [r6, #0x14]
001215be  str        r4, [r4, #0x54]
001215c0  movs       r0, #0x6f
001215c2  ldr        r1, [r5, #0x64]
001215c4  strb       r1, [r5, #0x11]
001215c6  strb       r0, [r4, #0x18]
001215c8  ldr        r7, [r5, #0x44]
001215ca  str        r0, [r4, #0x50]
001215cc  strb       r2, [r6, #9]
001215ce  movs       r1, r4
001215d0  cmp        r0, #0x64
001215d2  movs       r2, r2
001215d4  cmp        r0, #0x28
001215d6  movs       r2, r2
001215d8  movs       r0, r0
001215da  stm        r0!, {r0, r1, r2}
001215dc  movs       r2, #0x94
001215de  movs       r2, r2
001215e0  push       {r4, lr}
001215e2  mov        r4, r0
001215e4  movs       r2, #0x10
001215e6  ldr        r1, [pc, #0x68]
001215e8  adds       r0, #0xb4
001215ea  bl         #0x12107a
001215ee  ldr        r1, [pc, #0x60]
001215f0  movs       r2, #0x10
001215f2  adds       r1, #0x11
001215f4  add.w      r0, r4, #0xc4
001215f8  bl         #0x12107a
001215fc  ldr        r1, [pc, #0x50]
001215fe  movs       r2, #0x10
00121600  adds       r1, #0x22
00121602  add.w      r0, r4, #0xd4
00121606  bl         #0x12107a
0012160a  ldr        r1, [pc, #0x44]
0012160c  movs       r2, #0x10
0012160e  adds       r1, #0x33
00121610  add.w      r0, r4, #0xe4
00121614  bl         #0x12107a
00121618  movs       r0, #2
0012161a  strb.w     r0, [r4, #0xa8]
0012161e  movs       r0, #3
00121620  str        r0, [r4, #0x54]
00121622  movs       r0, #0
00121624  movs       r1, #1
00121626  strd       r0, r1, [r4, #0x78]
0012162a  str.w      r1, [r4, #0x80]
0012162e  strd       r0, r1, [r4, #0x6c]
00121632  str        r1, [r4, #0x74]
00121634  ldr        r1, [pc, #0x18]
00121636  movs       r2, #0xc0
00121638  adds       r1, #0x43
0012163a  ldr        r0, [pc, #0x18]
0012163c  bl         #0x12107a
00121640  mov.w      r2, #0x15c
00121644  ldr        r1, [pc, #0x10]
00121646  ldr        r0, [pc, #0x14]
00121648  bl         #0x12107a
0012164c  movs       r0, #0
0012164e  pop        {r4, pc}
00121650  movs       r2, #0x9d
00121652  movs       r2, r2
00121654  mcr2       p0, #0, r0, c0, c5, #0
00121658  movs       r3, #0xa0
0012165a  movs       r2, r2
0012165c  .data      ; 00fc
0012165e  movs       r5, r2
00121660  push.w     {r4, r5, r6, r7, r8, lr}
00121664  ldr.w      r1, [r0, #0x11c]
00121668  mov        r3, r0
0012166a  ldr        r2, [r1, #0x58]
0012166c  lsls       r0, r2, #0x1d
0012166e  bmi        #0x121676
00121670  mov.w      r0, #0x158000
00121674  b          #0x12167a
00121676  mov.w      r0, #0x15c000
0012167a  ldr        r4, [r1, #0x1c]
0012167c  ubfx       r6, r2, #3, #1
00121680  ldr        r2, [r1, #8]
00121682  ldr        r7, [r1, #8]
00121684  ubfx       r5, r2, #7, #1
00121688  ubfx       r2, r2, #8, #1
0012168c  cbz        r6, #0x12169a
0012168e  movw       r5, #0x1ef0
00121692  addw       r2, r0, #0xf78
00121696  adds       r7, r0, r5
00121698  b          #0x1216ba
0012169a  cbz        r5, #0x1216a6
0012169c  add.w      r2, r0, #0x1400
001216a0  add.w      r7, r0, #0x1900
001216a4  b          #0x1216ba
001216a6  cbz        r2, #0x1216b2
001216a8  add.w      r2, r0, #0x2640
001216ac  add.w      r7, r0, #0x4c80
001216b0  b          #0x1216ba
001216b2  add.w      r2, r0, #0x1680
001216b6  add.w      r7, r0, #0x2d00
001216ba  ldr        r1, [r1, #0x20]
001216bc  ubfx       r5, r1, #0, #9
001216c0  ldr        r1, [r3, #0x40]
001216c2  cmp        r1, r4
001216c4  blo        #0x1216cc
001216c6  subs       r0, r1, r4
001216c8  str        r0, [r3, #0x40]
001216ca  b          #0x121702
001216cc  ldr        r6, [r3, #0x44]
001216ce  cmp        r6, #0
001216d0  ble        #0x121702
001216d2  mla        ip, r1, r5, r2
001216d6  mla        r0, r1, r5, r0
001216da  mla        r2, r1, r5, r7
001216de  subs       r4, r4, r1
001216e0  movs       r1, #0
001216e2  str        r1, [r3, #0x40]
001216e4  cmp        r6, r4
001216e6  blo        #0x1216ec
001216e8  subs       r1, r6, r4
001216ea  b          #0x1216ee
001216ec  mov        r4, r6
001216ee  str        r1, [r3, #0x44]
001216f0  cbz        r4, #0x121702
001216f2  mov        r1, ip
001216f4  bl         #0x1219a0
001216f8  mul        r0, r5, r4
001216fc  mov        r1, r5
001216fe  bl         #0x1219a6
00121702  movs       r0, #0
00121704  pop.w      {r4, r5, r6, r7, r8, pc}
00121708  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
0012170c  ldr        r6, [pc, #0x27c]
0012170e  mov        r4, r0
00121710  mov        r8, r3
00121712  ldr        r0, [r6]
00121714  mov        r5, r2
00121716  mov        r7, r1
00121718  cmp        r0, #0
0012171a  beq        #0x12176a
0012171c  ldr        r1, [r4, #4]
0012171e  mov        r0, r4
00121720  blx        r1
00121722  mov.w      sl, #0
00121726  str.w      r0, [r8]
0012172a  cmp.w      r0, #0x200
0012172e  beq        #0x121748
00121730  ldr        r3, [r6]
00121732  rsb.w      r2, r0, #0x200
00121736  cmp        r2, r3
00121738  bhs        #0x121782
0012173a  subs       r1, r3, r2
0012173c  str        r1, [r6]
0012173e  adds       r1, r0, r7
00121740  ldr        r0, [r4]
00121742  pop.w      {r4, r5, r6, r7, r8, sb, sl, lr}
00121746  bx         r0
00121748  ldr.w      sb, [r6]
0012174c  mov.w      r8, #1
00121750  cmp        sb, r5
00121752  bhs        #0x12176e
00121754  str.w      sl, [r6]
00121758  ldr        r0, [r4]
0012175a  mov        r2, sb
0012175c  mov        r1, r7
0012175e  mov        r3, r0
00121760  blx        r3
00121762  cmp        r0, sb
00121764  beq        #0x12176a
00121766  str.w      r8, [r4, #0xb0]
0012176a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0012176e  sub.w      r0, sb, r5
00121772  str        r0, [r6]
00121774  ldr        r2, [r4, #8]
00121776  mov        r1, r5
00121778  mov        r0, r7
0012177a  blx        r2
0012177c  cmp        r0, r5
0012177e  bne        #0x121766
00121780  b          #0x12176a
00121782  adds       r1, r0, r7
00121784  ldr        r0, [r4]
00121786  mov        r2, r3
00121788  blx        r0
0012178a  str.w      sl, [r6]
0012178e  b          #0x12176a
00121790  push.w     {r4, r5, r6, r7, r8, lr}
00121794  mov        r5, r0
00121796  ldr        r0, [pc, #0x1f4]
00121798  mov        r6, r2
0012179a  mov        r3, r1
0012179c  ldr        r4, [r0]
0012179e  cbz        r4, #0x1217bc
001217a0  movs       r7, #1
001217a2  cmp        r4, r6
001217a4  bhs        #0x1217c0
001217a6  movs       r1, #0
001217a8  str        r1, [r0]
001217aa  ldr        r0, [r5]
001217ac  mov        r2, r4
001217ae  mov        r1, r3
001217b0  blx        r0
001217b2  cmp        r0, r4
001217b4  beq        #0x121704
001217b6  str.w      r7, [r5, #0xb0]
001217ba  b          #0x121704
001217bc  movs       r0, #0
001217be  b          #0x121704
001217c0  subs       r1, r4, r6
001217c2  str        r1, [r0]
001217c4  ldr        r2, [r5, #8]
001217c6  mov        r1, r6
001217c8  mov        r0, r3
001217ca  blx        r2
001217cc  cmp        r0, r6
001217ce  bne        #0x1217b6
001217d0  b          #0x121704
001217d2  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001217d6  mov.w      r8, #0
001217da  mov        r7, r0
001217dc  str.w      r8, [sp]
001217e0  mov        r5, r8
001217e2  str.w      r8, [sp, #4]
001217e6  str.w      r8, [sp, #8]
001217ea  bl         #0x1219c0
001217ee  ldr        r1, [pc, #0x19c]
001217f0  ldr        r0, [r7, #0x10]
001217f2  ldr.w      sl, [pc, #0x19c]
001217f6  str        r0, [r1]
001217f8  mov        r1, sl
001217fa  ldr        r0, [r1, #0xb8]!
001217fe  ldr        r2, [pc, #0x194]
00121800  ands       r0, r2
00121802  orr        r0, r0, #0x15e000
00121806  str        r0, [r1]
00121808  ldr        r6, [pc, #0x184]
0012180a  ldr        r4, [pc, #0x18c]
0012180c  adds       r6, #0xb8
0012180e  ldr        r0, [r6]
00121810  bic        r0, r0, #0x2000
00121814  str        r0, [r6]
00121816  ldr        r1, [r7, #4]
00121818  mov        r0, r7
0012181a  blx        r1
0012181c  str        r0, [sp, #8]
0012181e  add        r3, sp, #8
00121820  mov.w      r2, #0x200
00121824  mov        r1, r4
00121826  mov        r0, r7
00121828  bl         #0x121708
0012182c  str.w      r0, [r7, #0xac]
00121830  cbz        r0, #0x121834
00121832  movs       r5, #1
00121834  ldr        r0, [r6]
00121836  orr        r0, r0, #0x2000
0012183a  str        r0, [r6]
0012183c  ldr        r0, [sp, #8]
0012183e  ldr.w      r4, [r7, #0x11c]
00121842  and        r1, r0, #3
00121846  asrs       r0, r0, #2
00121848  str        r0, [sp, #8]
0012184a  lsls       r0, r0, #0xe
0012184c  orr.w      r0, r0, r1, lsl #3
00121850  movw       r1, #0x3fe0
00121854  orrs       r0, r1
00121856  str        r0, [r4, #0xc]
00121858  ldr        r0, [r4, #0x58]
0012185a  bic        r0, r0, #1
0012185e  str        r0, [r4, #0x58]
00121860  movs       r0, #4
00121862  str        r0, [sp]
00121864  ldr        r0, [r4]
00121866  orr        r0, r0, #3
0012186a  str        r0, [r4]
0012186c  ldr.w      fp, [pc, #0x12c]
00121870  ldr        r0, [r6]
00121872  mov        r1, fp
00121874  bic        r0, r0, #0x4000
00121878  str        r0, [r6]
0012187a  mov.w      r2, #0x200
0012187e  mov        r0, r7
00121880  bl         #0x121790
00121884  str.w      r0, [r7, #0xac]
00121888  cbz        r0, #0x12188e
0012188a  orr        r5, r5, #2
0012188e  ldr.w      sb, [pc, #0x100]
00121892  add.w      sb, sb, #0xb8
00121896  b          #0x12193e
00121898  str        r0, [sp]
0012189a  ldr        r0, [r4, #4]
0012189c  cmp        r0, #0
0012189e  ldr        r0, [r4, #4]
001218a0  beq        #0x121898
001218a2  ldr        r0, [r4, #4]
001218a4  str        r0, [sp]
001218a6  lsls       r0, r0, #0x1a
001218a8  bmi        #0x121946
001218aa  ldr        r0, [sp]
001218ac  lsls       r0, r0, #0x1c
001218ae  bmi        #0x121946
001218b0  ldr        r0, [sp]
001218b2  lsls       r0, r0, #0x1b
001218b4  bpl        #0x1218f2
001218b6  ldr        r0, [r4, #0x58]
001218b8  mov        r6, sl
001218ba  str        r0, [sp, #4]
001218bc  ldr        r0, [r6, #0xb8]!
001218c0  bic        r0, r0, #0x3f0000
001218c4  orr        r0, r0, #0x2a0000
001218c8  str        r0, [r6]
001218ca  mov        r0, r7
001218cc  bl         #0x121660
001218d0  ldr        r0, [r6]
001218d2  bic        r0, r0, #0x3f0000
001218d6  orr        r0, r0, #0x150000
001218da  str        r0, [r6]
001218dc  ldr        r0, [sp]
001218de  lsls       r0, r0, #0x1e
001218e0  bpl        #0x1218ec
001218e2  str.w      r8, [r4, #4]
001218e6  movs       r0, #0
001218e8  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001218ec  str.w      r8, [r4, #4]
001218f0  b          #0x12189a
001218f2  ldr        r0, [sp]
001218f4  lsls       r0, r0, #0x1e
001218f6  bmi        #0x1218e2
001218f8  ldr        r0, [sp]
001218fa  lsls       r0, r0, #0x1d
001218fc  bpl        #0x12189a
001218fe  cbz        r5, #0x121946
00121900  ldr        r0, [r4, #0x58]
00121902  str        r0, [sp, #4]
00121904  lsls       r0, r0, #0x1f
00121906  ldr        r0, [sp, #4]
00121908  beq        #0x12194c
0012190a  bic        r0, r0, #1
0012190e  str        r0, [sp, #4]
00121910  str        r0, [r4, #0x58]
00121912  str.w      r8, [r4, #4]
00121916  ldr.w      r0, [sb]
0012191a  mov        r1, fp
0012191c  bic        r5, r5, #2
00121920  mov        r6, sb
00121922  bic        r0, r0, #0x4000
00121926  str.w      r0, [sb]
0012192a  mov.w      r2, #0x200
0012192e  mov        r0, r7
00121930  bl         #0x121790
00121934  str.w      r0, [r7, #0xac]
00121938  cbz        r0, #0x12193e
0012193a  orr        r5, r5, #2
0012193e  ldr        r0, [r6]
00121940  orr        r0, r0, #0x4000
00121944  b          #0x121986
00121946  mov.w      r0, #-1
0012194a  b          #0x1218e8
0012194c  orr        r0, r0, #1
00121950  str        r0, [sp, #4]
00121952  str        r0, [r4, #0x58]
00121954  str.w      r8, [r4, #4]
00121958  ldr        r1, [pc, #0x3c]
0012195a  ldr.w      r0, [sb]
0012195e  bic        r5, r5, #1
00121962  mov        r6, sb
00121964  bic        r0, r0, #0x2000
00121968  str.w      r0, [sb]
0012196c  mov.w      r2, #0x200
00121970  mov        r0, r7
00121972  bl         #0x121790
00121976  str.w      r0, [r7, #0xac]
0012197a  cbz        r0, #0x121980
0012197c  orr        r5, r5, #1
00121980  ldr        r0, [r6]
00121982  orr        r0, r0, #0x2000
00121986  str        r0, [r6]
00121988  b          #0x12189a
0012198a  movs       r0, r0
0012198c  cmp        r0, #0x44
0012198e  movs       r2, r2
00121990  asrs       r0, r0, #0x20
00121992  .data      ; 00c0
00121994  subs       r7, r7, #7
00121996  .data      ; c0ff
00121998  strb.w     r0, [r0, r5, lsl #1]
0012199c  .data      ; 00fa
0012199e  movs       r5, r2
001219a0  movs       r3, #0xc
001219a2  b.w        #0x1220dc
001219a6  push       {r4, lr}
001219a8  movs       r3, #0xa
001219aa  movs       r2, #0
001219ac  bl         #0x1220dc
001219b0  movs       r2, #0
001219b2  movs       r3, #0xb
001219b4  pop.w      {r4, lr}
001219b8  mov        r1, r2
001219ba  movs       r0, #2
001219bc  b.w        #0x1220dc
001219c0  movs       r2, #0
001219c2  movs       r3, #9
001219c4  mov        r1, r2
001219c6  movs       r0, #1
001219c8  b.w        #0x1220dc
001219cc  movs       r3, #0
001219ce  mov        r2, r3
001219d0  mov        r1, r3
001219d2  b.w        #0x1220dc
001219d6  push       {r4, r5, r6, r7, lr}
001219d8  cmp        r0, #0
001219da  beq        #0x121a1a
001219dc  cmp        r1, #0
001219de  beq        #0x121a1a
001219e0  add.w      r5, r0, r0, lsl #4
001219e4  movs       r4, #0xa
001219e6  sdiv       r6, r5, r4
001219ea  add.w      r5, r1, r1, lsl #4
001219ee  sdiv       r7, r5, r4
001219f2  ldr        r4, [r2]
001219f4  ldr        r5, [r3]
001219f6  mov.w      ip, #0x64
001219fa  cmp        r4, r6
001219fc  bge        #0x121a02
001219fe  cmp        r5, r7
00121a00  blt        #0x121a22
00121a02  cmp        r4, r6
00121a04  blt        #0x121a46
00121a06  cmp        r5, r7
00121a08  bge        #0x121a1c
00121a0a  muls       r0, r5, r0
00121a0c  movs       r3, #0x64
00121a0e  muls       r0, r3, r0
00121a10  sdiv       r0, r0, r1
00121a14  sdiv       r0, r0, ip
00121a18  str        r0, [r2]
00121a1a  pop        {r4, r5, r6, r7, pc}
00121a1c  str        r6, [r2]
00121a1e  str        r7, [r3]
00121a20  pop        {r4, r5, r6, r7, pc}
00121a22  mul        r6, r0, r5
00121a26  mul        r7, r4, r1
00121a2a  cmp        r6, r7
00121a2c  bge        #0x121a44
00121a2e  mov.w      r0, #0x64
00121a32  mul        r6, r6, r0
00121a36  sdiv       r0, r6, r1
00121a3a  sdiv       r0, r0, ip
00121a3e  str        r0, [r2]
00121a40  str        r5, [r3]
00121a42  pop        {r4, r5, r6, r7, pc}
00121a44  ble        #0x121a42
00121a46  mul        r1, r1, r4
00121a4a  mov.w      r2, #0x64
00121a4e  mul        r1, r1, r2
00121a52  sdiv       r0, r1, r0
00121a56  sdiv       r0, r0, ip
00121a5a  str        r0, [r3]
00121a5c  pop        {r4, r5, r6, r7, pc}
00121a5e  movs       r0, r0
00121a60  push       {r4, r5, lr}
00121a62  movs       r2, #0
00121a64  add.w      r4, r0, #0xd4
00121a68  mov        r3, r2
00121a6a  mov        r1, r2
00121a6c  ldrb       r5, [r4, r1]
00121a6e  lsls       r5, r2
00121a70  add        r2, r1
00121a72  orrs       r3, r5
00121a74  adds       r1, r1, #1
00121a76  adds       r2, r2, #2
00121a78  cmp        r1, #6
00121a7a  blt        #0x121a6c
00121a7c  ldr.w      r0, [r0, #0x11c]
00121a80  str        r3, [r0, #0x2c]
00121a82  pop        {r4, r5, pc}
00121a84  push       {r4, r5, lr}
00121a86  movs       r2, #0
00121a88  add.w      r5, r0, #0xd4
00121a8c  mov        r3, r2
00121a8e  movs       r1, #6
00121a90  ldrb       r4, [r5, r1]
00121a92  lsls       r4, r2
00121a94  orrs       r3, r4
00121a96  adds       r1, r1, #1
00121a98  adds       r2, #8
00121a9a  cmp        r1, #0xa
00121a9c  blt        #0x121a90
00121a9e  ldr.w      r0, [r0, #0x11c]
00121aa2  str        r3, [r0, #0x30]
00121aa4  pop        {r4, r5, pc}
00121aa6  push       {r4, r5, lr}
00121aa8  movs       r2, #0
00121aaa  add.w      r5, r0, #0xd4
00121aae  mov        r3, r2
00121ab0  movs       r1, #0xa
00121ab2  ldrb       r4, [r5, r1]
00121ab4  lsls       r4, r2
00121ab6  orrs       r3, r4
00121ab8  adds       r1, r1, #1
00121aba  adds       r2, #8
00121abc  cmp        r1, #0xe
00121abe  blt        #0x121ab2
00121ac0  ldr.w      r0, [r0, #0x11c]
00121ac4  str        r3, [r0, #0x34]
00121ac6  pop        {r4, r5, pc}
00121ac8  push       {r4, r5, r6, lr}
00121aca  movs       r1, #0
00121acc  add.w      r6, r0, #0xd4
00121ad0  add.w      r5, r0, #0xe4
00121ad4  mov        r3, r1
00121ad6  movs       r2, #0xe
00121ad8  ldrb       r4, [r6, r2]
00121ada  lsls       r4, r1
00121adc  orrs       r3, r4
00121ade  adds       r1, #8
00121ae0  adds       r2, r2, #1
00121ae2  cmp        r2, #0x10
00121ae4  blt        #0x121ad8
00121ae6  movs       r2, #0
00121ae8  ldrb       r4, [r5, r2]
00121aea  lsls       r4, r1
00121aec  add        r1, r2
00121aee  orrs       r3, r4
00121af0  adds       r1, r1, #2
00121af2  adds       r2, r2, #1
00121af4  cmp        r2, #4
00121af6  blt        #0x121ae8
00121af8  ldr.w      r0, [r0, #0x11c]
00121afc  str        r3, [r0, #0x38]
00121afe  pop        {r4, r5, r6, pc}
00121b00  push       {r4, r5, lr}
00121b02  movs       r2, #0
00121b04  add.w      r5, r0, #0xe4
00121b08  mov        r3, r2
00121b0a  movs       r1, #4
00121b0c  ldrb       r4, [r5, r1]
00121b0e  lsls       r4, r2
00121b10  orrs       r3, r4
00121b12  cmp        r1, #6
00121b14  beq        #0x121b28
00121b16  add        r2, r1
00121b18  adds       r2, r2, #2
00121b1a  adds       r1, r1, #1
00121b1c  cmp        r1, #8
00121b1e  blt        #0x121b0c
00121b20  ldr.w      r0, [r0, #0x11c]
00121b24  str        r3, [r0, #0x3c]
00121b26  pop        {r4, r5, pc}
00121b28  adds       r2, #8
00121b2a  b          #0x121b1a
00121b2c  push       {r4, r5, lr}
00121b2e  movs       r2, #0
00121b30  add.w      r5, r0, #0xe4
00121b34  mov        r3, r2
00121b36  movs       r1, #8
00121b38  ldrb       r4, [r5, r1]
00121b3a  lsls       r4, r2
00121b3c  orrs       r3, r4
00121b3e  adds       r1, r1, #1
00121b40  adds       r2, #8
00121b42  cmp        r1, #0xc
00121b44  blt        #0x121b38
00121b46  ldr.w      r0, [r0, #0x11c]
00121b4a  str        r3, [r0, #0x40]
00121b4c  pop        {r4, r5, pc}
00121b4e  push       {r4, r5, lr}
00121b50  movs       r2, #0
00121b52  add.w      r5, r0, #0xe4
00121b56  mov        r3, r2
00121b58  movs       r1, #0xc
00121b5a  ldrb       r4, [r5, r1]
00121b5c  lsls       r4, r2
00121b5e  orrs       r3, r4
00121b60  adds       r1, r1, #1
00121b62  adds       r2, #8
00121b64  cmp        r1, #0x10
00121b66  blt        #0x121b5a
00121b68  ldr.w      r0, [r0, #0x11c]
00121b6c  str        r3, [r0, #0x44]
00121b6e  pop        {r4, r5, pc}
00121b70  push       {r4, r5, lr}
00121b72  movs       r2, #0
00121b74  add.w      r5, r0, #0xb4
00121b78  mov        r3, r2
00121b7a  mov        r1, r2
00121b7c  ldrb       r4, [r5, r1]
00121b7e  lsls       r4, r2
00121b80  orrs       r3, r4
00121b82  cmp        r1, #2
00121b84  bge        #0x121b8c
00121b86  add        r2, r1
00121b88  adds       r2, r2, #2
00121b8a  b          #0x121b8e
00121b8c  adds       r2, r2, #4
00121b8e  adds       r1, r1, #1
00121b90  cmp        r1, #8
00121b92  blt        #0x121b7c
00121b94  ldr.w      r0, [r0, #0x11c]
00121b98  str        r3, [r0, #0x48]
00121b9a  pop        {r4, r5, pc}
00121b9c  push       {r4, r5, lr}
00121b9e  movs       r2, #0
00121ba0  add.w      r5, r0, #0xb4
00121ba4  mov        r3, r2
00121ba6  movs       r1, #8
00121ba8  ldrb       r4, [r5, r1]
00121baa  lsls       r4, r2
00121bac  orrs       r3, r4
00121bae  adds       r1, r1, #1
00121bb0  adds       r2, r2, #4
00121bb2  cmp        r1, #0x10
00121bb4  blt        #0x121ba8
00121bb6  ldr.w      r0, [r0, #0x11c]
00121bba  str        r3, [r0, #0x4c]
00121bbc  pop        {r4, r5, pc}
00121bbe  push       {r4, r5, lr}
00121bc0  movs       r2, #0
00121bc2  add.w      r5, r0, #0xc4
00121bc6  mov        r3, r2
00121bc8  mov        r1, r2
00121bca  ldrb       r4, [r5, r1]
00121bcc  lsls       r4, r2
00121bce  orrs       r3, r4
00121bd0  cmp        r1, #2
00121bd2  bge        #0x121bda
00121bd4  add        r2, r1
00121bd6  adds       r2, r2, #2
00121bd8  b          #0x121bdc
00121bda  adds       r2, r2, #4
00121bdc  adds       r1, r1, #1
00121bde  cmp        r1, #8
00121be0  blt        #0x121bca
00121be2  ldr.w      r0, [r0, #0x11c]
00121be6  str        r3, [r0, #0x50]
00121be8  pop        {r4, r5, pc}
00121bea  push       {r4, r5, lr}
00121bec  movs       r2, #0
00121bee  add.w      r5, r0, #0xc4
00121bf2  mov        r3, r2
00121bf4  movs       r1, #8
00121bf6  ldrb       r4, [r5, r1]
00121bf8  lsls       r4, r2
00121bfa  orrs       r3, r4
00121bfc  adds       r1, r1, #1
00121bfe  adds       r2, r2, #4
00121c00  cmp        r1, #0x10
00121c02  blt        #0x121bf6
00121c04  ldr.w      r0, [r0, #0x11c]
00121c08  str        r3, [r0, #0x54]
00121c0a  pop        {r4, r5, pc}
00121c0c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00121c10  mov        r5, r0
00121c12  movs       r0, #0
00121c14  sub        sp, #0x68
00121c16  ldr.w      fp, [r5, #0x11c]
00121c1a  mov        r7, r0
00121c1c  mov        r6, r0
00121c1e  mov        r1, r0
00121c20  mov        r2, sp
00121c22  str        r0, [sp, #0x60]
00121c24  str.w      r1, [r2, r0, lsl #2]
00121c28  adds       r0, r0, #1
00121c2a  mov        lr, r2
00121c2c  cmp        r0, #0x18
00121c2e  blt        #0x121c24
00121c30  ldr        r1, [r5, #0x20]
00121c32  mov.w      sb, #0
00121c36  add.w      r0, r1, #0xf
00121c3a  bic        ip, r0, #0xf
00121c3e  str.w      ip, [r5, #0x28]
00121c42  ldr        r2, [r5, #0x24]
00121c44  add.w      r0, r2, #0xf
00121c48  bic        r0, r0, #0xf
00121c4c  str        r0, [r5, #0x2c]
00121c4e  str        r0, [sp, #0x64]
00121c50  ldrd       r4, r3, [r5, #0x18]
00121c54  ldrb.w     sl, [r5, #0x14]
00121c58  ldrb.w     r0, [r5, #0xa8]
00121c5c  cbz        r0, #0x121c66
00121c5e  cmp        r0, #1
00121c60  beq        #0x121c66
00121c62  cmp        r0, #4
00121c64  bne        #0x121c7a
00121c66  lsls.w     r8, r1, #0x1c
00121c6a  beq        #0x121c7a
00121c6c  and        r8, r1, #0xf
00121c70  cmp.w      r8, #8
00121c74  bhi        #0x121c7a
00121c76  mov.w      sb, #1
00121c7a  asr.w      ip, ip, #4
00121c7e  lsl.w      r8, ip, #0x17
00121c82  ldr.w      ip, [sp, #0x64]
00121c86  cmp        r2, r3
00121c88  asr.w      ip, ip, #4
00121c8c  orr.w      r8, r8, ip, lsl #14
00121c90  orr.w      ip, r8, sl, lsl #7
00121c94  ldr.w      r8, [r5, #0x54]
00121c98  orr.w      ip, ip, r8, lsl #5
00121c9c  orr.w      ip, ip, r0, lsl #2
00121ca0  orr.w      r0, ip, sb, lsl #1
00121ca4  str        r0, [sp, #8]
00121ca6  bge        #0x121cae
00121ca8  orr        r0, r0, #0x100
00121cac  str        r0, [sp, #8]
00121cae  ldr.w      r0, [fp, #0x14]
00121cb2  lsrs       r0, r0, #0x1a
00121cb4  cmp        r0, #0x1f
00121cb6  bls        #0x121cba
00121cb8  subs       r0, #0x20
00121cba  movw       ip, #0x3fe0
00121cbe  orr.w      r0, r0, ip
00121cc2  str        r0, [sp, #0xc]
00121cc4  movs       r0, #0
00121cc6  mov        sb, r3
00121cc8  movw       ip, #0xfffe
00121ccc  cmp.w      r1, r4, lsl #6
00121cd0  bgt        #0x121d66
00121cd2  cmp.w      r1, r4, lsl #5
00121cd6  ble        #0x121cea
00121cd8  movs       r0, #7
00121cda  str        r0, [sp, #0x10]
00121cdc  and.w      r0, ip, r1, asr #4
00121ce0  lsls       r7, r0, #0xd
00121ce2  sdiv       r0, r7, r4
00121ce6  movs       r7, #4
00121ce8  b          #0x121d66
00121cea  cmp.w      r1, r4, lsl #4
00121cee  ble        #0x121d02
00121cf0  movs       r0, #5
00121cf2  str        r0, [sp, #0x10]
00121cf4  and.w      r0, ip, r1, asr #3
00121cf8  lsls       r7, r0, #0xd
00121cfa  sdiv       r0, r7, r4
00121cfe  movs       r7, #3
00121d00  b          #0x121d66
00121d02  cmp.w      r1, r4, lsl #3
00121d06  ble        #0x121d1a
00121d08  movs       r0, #3
00121d0a  str        r0, [sp, #0x10]
00121d0c  and.w      r0, ip, r1, asr #2
00121d10  lsls       r7, r0, #0xd
00121d12  sdiv       r0, r7, r4
00121d16  movs       r7, #2
00121d18  b          #0x121d66
00121d1a  cmp.w      r1, r4, lsl #2
00121d1e  ble        #0x121d32
00121d20  movs       r0, #1
00121d22  str        r0, [sp, #0x10]
00121d24  and.w      r0, ip, r1, asr #1
00121d28  lsls       r7, r0, #0xd
00121d2a  sdiv       r0, r7, r4
00121d2e  movs       r7, #1
00121d30  b          #0x121d66
00121d32  cmp        r1, r4
00121d34  ble        #0x121d42
00121d36  and.w      r0, r1, ip
00121d3a  lsls       r7, r0, #0xd
00121d3c  sdiv       r0, r7, r4
00121d40  b          #0x121d54
00121d42  cmp.w      r4, r1, lsl #1
00121d46  bge        #0x121d58
00121d48  and.w      r0, r1, ip
00121d4c  lsls       r7, r0, #0xd
00121d4e  sdiv       r0, r7, r4
00121d52  str        r0, [sp, #0x14]
00121d54  movs       r7, #0
00121d56  b          #0x121d66
00121d58  mov.w      r0, #0x1000
00121d5c  movs       r7, #0
00121d5e  and.w      r4, r1, ip
00121d62  lsls       r4, r4, #1
00121d64  str        r0, [sp, #0x14]
00121d66  cmp.w      r2, r3, lsl #6
00121d6a  bgt        #0x121e38
00121d6c  cmp.w      r2, r3, lsl #5
00121d70  ble        #0x121d8e
00121d72  ldr        r6, [sp, #0x10]
00121d74  orr        r6, r6, #0x38
00121d78  str        r6, [sp, #0x10]
00121d7a  and.w      r6, ip, r2, asr #4
00121d7e  lsls       r6, r6, #0xd
00121d80  sdiv       r6, r6, r3
00121d84  orr.w      r0, r0, r6, lsl #16
00121d88  movs       r6, #4
00121d8a  str        r0, [sp, #0x14]
00121d8c  b          #0x121e38
00121d8e  cmp.w      r2, r3, lsl #4
00121d92  ble        #0x121db0
00121d94  ldr        r6, [sp, #0x10]
00121d96  orr        r6, r6, #0x28
00121d9a  str        r6, [sp, #0x10]
00121d9c  and.w      r6, ip, r2, asr #3
00121da0  lsls       r6, r6, #0xd
00121da2  sdiv       r6, r6, r3
00121da6  orr.w      r0, r0, r6, lsl #16
00121daa  movs       r6, #3
00121dac  str        r0, [sp, #0x14]
00121dae  b          #0x121e38
00121db0  cmp.w      r2, r3, lsl #3
00121db4  ble        #0x121dd2
00121db6  ldr        r6, [sp, #0x10]
00121db8  orr        r6, r6, #0x18
00121dbc  str        r6, [sp, #0x10]
00121dbe  and.w      r6, ip, r2, asr #2
00121dc2  lsls       r6, r6, #0xd
00121dc4  sdiv       r6, r6, r3
00121dc8  orr.w      r0, r0, r6, lsl #16
00121dcc  movs       r6, #2
00121dce  str        r0, [sp, #0x14]
00121dd0  b          #0x121e38
00121dd2  cmp.w      r2, r3, lsl #2
00121dd6  ble        #0x121df4
00121dd8  ldr        r6, [sp, #0x10]
00121dda  orr        r6, r6, #8
00121dde  str        r6, [sp, #0x10]
00121de0  and.w      r6, ip, r2, asr #1
00121de4  lsls       r6, r6, #0xd
00121de6  sdiv       r6, r6, r3
00121dea  orr.w      r0, r0, r6, lsl #16
00121dee  movs       r6, #1
00121df0  str        r0, [sp, #0x14]
00121df2  b          #0x121e38
00121df4  cmp        r2, r3
00121df6  bgt        #0x121e06
00121df8  add.w      r6, r2, r2, lsl #4
00121dfc  add.w      r8, r3, r3, lsl #2
00121e00  cmp.w      r6, r8, lsl #1
00121e04  ble        #0x121e1a
00121e06  and.w      r6, r2, ip
00121e0a  lsls       r6, r6, #0xd
00121e0c  sdiv       r6, r6, r3
00121e10  orr.w      r0, r0, r6, lsl #16
00121e14  movs       r6, #0
00121e16  str        r0, [sp, #0x14]
00121e18  b          #0x121e38
00121e1a  ldr        r6, [pc, #0x1ac]
00121e1c  ldr        r0, [sp, #0x14]
00121e1e  mov.w      r8, #0xa
00121e22  orrs       r0, r6
00121e24  str        r0, [sp, #0x14]
00121e26  and.w      r0, r2, ip
00121e2a  add.w      r0, r0, r0, lsl #4
00121e2e  udiv       r0, r0, r8
00121e32  movs       r6, #0
00121e34  and.w      sb, r0, ip
00121e38  movs       r0, #2
00121e3a  cmp.w      r2, r3, lsl #5
00121e3e  ble        #0x121e44
00121e40  str        r0, [sp, #0x18]
00121e42  b          #0x121e48
00121e44  movs       r3, #1
00121e46  str        r3, [sp, #0x18]
00121e48  cmp.w      sl, #1
00121e4c  bne        #0x121e5e
00121e4e  asr.w      r4, r1, r7
00121e52  asr.w      r3, r2, r6
00121e56  and.w      r4, r4, ip
00121e5a  and.w      sb, r3, ip
00121e5e  orr.w      r3, r4, sb, lsl #9
00121e62  orr.w      r2, r1, r2, lsl #13
00121e66  strd       r3, r2, [sp, #0x20]
00121e6a  ldr.w      r3, [r5, #0x80]
00121e6e  ldr        r2, [r5, #0x70]
00121e70  ldr        r4, [r5, #0x74]
00121e72  orr.w      r2, r2, r3, lsl #3
00121e76  ldr        r3, [r5, #0x7c]
00121e78  lsls       r3, r3, #2
00121e7a  orr.w      r3, r3, r4, lsl #1
00121e7e  orrs       r2, r3
00121e80  str        r2, [sp, #0x28]
00121e82  cmp.w      r1, #0x140
00121e86  ble        #0x121e8a
00121e88  str        r0, [sp, #0x58]
00121e8a  cmp.w      sl, #1
00121e8e  bne        #0x121e98
00121e90  ldr        r0, [sp, #0x58]
00121e92  orr        r0, r0, #4
00121e96  str        r0, [sp, #0x58]
00121e98  ldr        r0, [sp, #0x60]
00121e9a  cbz        r0, #0x121ea4
00121e9c  ldr        r0, [sp, #0x58]
00121e9e  orr        r0, r0, #8
00121ea2  str        r0, [sp, #0x58]
00121ea4  movs       r0, #0
00121ea6  mov        r1, lr
00121ea8  ldr.w      r3, [r1, r0, lsl #2]
00121eac  str.w      r3, [fp, r0, lsl #2]
00121eb0  adds       r0, r0, #1
00121eb2  cmp        r0, #0x18
00121eb4  blt        #0x121ea8
00121eb6  mov        r0, r5
00121eb8  bl         #0x121a60
00121ebc  mov        r0, r5
00121ebe  bl         #0x121a84
00121ec2  mov        r0, r5
00121ec4  bl         #0x121aa6
00121ec8  mov        r0, r5
00121eca  bl         #0x121ac8
00121ece  mov        r0, r5
00121ed0  bl         #0x121b00
00121ed4  mov        r0, r5
00121ed6  bl         #0x121b2c
00121eda  mov        r0, r5
00121edc  bl         #0x121b4e
00121ee0  mov        r0, r5
00121ee2  bl         #0x121b70
00121ee6  mov        r0, r5
00121ee8  bl         #0x121b9c
00121eec  mov        r0, r5
00121eee  bl         #0x121bbe
00121ef2  mov        r0, r5
00121ef4  bl         #0x121bea
00121ef8  add        sp, #0x68
00121efa  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00121efe  ldr        r1, [pc, #0xcc]
00121f00  cmp        r0, #0x5a
00121f02  bgt        #0x121f0a
00121f04  mov.w      r0, #0x200
00121f08  b          #0x121f12
00121f0a  cmp        r0, #0xb5
00121f0c  bgt        #0x121f16
00121f0e  movw       r0, #0x201
00121f12  str        r0, [r1]
00121f14  bx         lr
00121f16  cmp.w      r0, #0x16c
00121f1a  bge        #0x121f22
00121f1c  movw       r0, #0x202
00121f20  b          #0x121f12
00121f22  movw       r0, #0x203
00121f26  b          #0x121f12
00121f28  push       {r4, r5, r6, lr}
00121f2a  mov        r5, r0
00121f2c  mov.w      r0, #-0x40000000
00121f30  movs       r4, #0
00121f32  ldr        r1, [r0]
00121f34  orr        r1, r1, #0x1000
00121f38  str        r1, [r0]
00121f3a  movs       r3, #0x46
00121f3c  mov        r2, r4
00121f3e  mov        r1, r4
00121f40  add.w      r0, r5, #0x120
00121f44  bl         #0x1220c4
00121f48  movs       r3, #0x47
00121f4a  movs       r2, #0
00121f4c  mov        r1, r2
00121f4e  subw       r0, pc, #0x51
00121f52  bl         #0x1220c4
00121f56  str.w      r0, [r5, #0x138]
00121f5a  ldr.w      r0, [r5, #0x134]
00121f5e  bl         #0x121efe
00121f62  ldr        r0, [pc, #0x68]
00121f64  subs       r0, #0x28
00121f66  ldr        r1, [r0]
00121f68  orr        r1, r1, #0x1000
00121f6c  str        r1, [r0]
00121f6e  ldr        r0, [pc, #0x60]
00121f70  movs       r1, #0
00121f72  str.w      r1, [r0, r4, lsl #2]
00121f76  adds       r4, r4, #1
00121f78  cmp        r4, #0x18
00121f7a  blt        #0x121f72
00121f7c  pop        {r4, r5, r6, pc}
00121f7e  movs       r1, #0
00121f80  ldr        r2, [pc, #0x4c]
00121f82  mov        r3, r1
00121f84  str.w      r3, [r2, r1, lsl #2]
00121f88  adds       r1, r1, #1
00121f8a  cmp        r1, #0x18
00121f8c  blt        #0x121f84
00121f8e  ldr        r1, [pc, #0x3c]
00121f90  adds       r1, #0x88
00121f92  ldr        r2, [r1]
00121f94  ldr        r3, [pc, #0x3c]
00121f96  ands       r2, r3
00121f98  str        r2, [r1]
00121f9a  ldr        r1, [pc, #0x30]
00121f9c  subs       r1, #0x28
00121f9e  ldr        r2, [r1]
00121fa0  bic        r2, r2, #0x1000
00121fa4  str        r2, [r1]
00121fa6  lsls       r1, r3, #0x1e
00121fa8  ldr        r2, [r1]
00121faa  bic        r2, r2, #0x1000
00121fae  str        r2, [r1]
00121fb0  movs       r3, #0x48
00121fb2  movs       r2, #0
00121fb4  ldr.w      r0, [r0, #0x138]
00121fb8  mov        r1, r2
00121fba  b.w        #0x1220c4
00121fbe  push       {lr}
00121fc0  bl         #0x121c0c
00121fc4  movs       r0, #0
00121fc6  pop        {pc}
00121fc8  movs       r0, r0
00121fca  asrs       r2, r2, #0xb
00121fcc  asrs       r0, r6, #0x20
00121fce  .data      ; 00c0
00121fd0  movs       r0, r0
00121fd2  stm        r0!, {r0, r3}
00121fd4  subs       r7, r7, #7
00121fd6  vmvn.i16   d20, #0x88
00121fda  push       {r4, lr}
00121fdc  movs       r1, #1
00121fde  strb       r1, [r0]
00121fe0  strb       r1, [r0, #1]
00121fe2  movs       r0, #0xc
00121fe4  bl         #0x12124e
00121fe8  mov        r4, r0
00121fea  bl         #0x12147c
00121fee  mov        r0, r4
00121ff0  pop        {r4, pc}
00121ff2  ldr        r0, [pc, #0xcc]
00121ff4  ldr        r1, [r0]
00121ff6  lsls       r1, r1, #0xf
00121ff8  bpl        #0x121ff4
00121ffa  bx         lr
00121ffc  ldr        r0, [pc, #0xc0]
00121ffe  ldr        r1, [r0]
00122000  lsls       r1, r1, #0x1f
00122002  beq        #0x121ffe
00122004  bx         lr
00122006  push.w     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr}
0012200a  movs       r5, #0
0012200c  mov        r4, r1
0012200e  mov.w      r8, #-1
00122012  str        r5, [sp, #4]
00122014  cbz        r0, #0x122060
00122016  cbz        r4, #0x122060
00122018  ldr        r7, [r4]
0012201a  mov        r6, r0
0012201c  movs       r2, #8
0012201e  mov        r1, r7
00122020  bl         #0x12107a
00122024  adds       r7, #8
00122026  add.w      r0, r6, #8
0012202a  movs       r2, #4
0012202c  mov        r1, r7
0012202e  mov        sb, r0
00122030  bl         #0x12107a
00122034  adds       r7, r7, #4
00122036  movs       r2, #4
00122038  mov        r1, r7
0012203a  add        r0, sp, #4
0012203c  bl         #0x12107a
00122040  adds       r0, r7, #4
00122042  ldr        r7, [pc, #0x78]
00122044  ldrb       r1, [r7, #1]
00122046  cbz        r1, #0x12204e
00122048  mov.w      r6, #0x128000
0012204c  b          #0x122052
0012204e  mov.w      r6, #0x12c000
00122052  rsb.w      r1, r1, #1
00122056  strb       r1, [r7, #1]
00122058  ldr        r2, [sp, #4]
0012205a  cmp.w      r2, #0x2000
0012205e  ble        #0x122066
00122060  mov        r0, r8
00122062  pop.w      {r2, r3, r4, r5, r6, r7, r8, sb, sl, pc}
00122066  ldrb       r1, [r4, #0x14]
00122068  cmp        r1, #1
0012206a  beq        #0x12207c
0012206c  str        r5, [sp]
0012206e  mov        r3, sb
00122070  mov        r1, r6
00122072  bl         #0x1206e4
00122076  ldrb       r0, [r7]
00122078  cbz        r0, #0x122082
0012207a  b          #0x122086
0012207c  movs       r1, #1
0012207e  str        r1, [sp]
00122080  b          #0x12206e
00122082  bl         #0x121ffc
00122086  ldr        r0, [sp, #4]
00122088  lsls       r1, r0, #2
0012208a  mov        r0, r6
0012208c  bl         #0x1214a2
00122090  bl         #0x121510
00122094  strb       r5, [r7]
00122096  movs       r0, #0
00122098  b          #0x122062
0012209a  ldr        r1, [pc, #0x20]
0012209c  push       {r4, lr}
0012209e  ldrb       r1, [r1]
001220a0  mov        r4, r0
001220a2  cbnz       r1, #0x1220a8
001220a4  bl         #0x121520
001220a8  cbz        r4, #0x1220b0
001220aa  mov        r0, r4
001220ac  bl         #0x1212ca
001220b0  movs       r0, #0
001220b2  pop        {r4, pc}
001220b4  ldr        r0, [pc, #4]
001220b6  adds       r0, r0, #4
001220b8  bx         lr
001220ba  movs       r0, r0
001220bc  cmp        r0, #0x48
001220be  movs       r2, r2
001220c0  movs       r0, r0
001220c2  stm        r0!, {r0, r1, r2}
001220c4  svc        #0xf
001220c6  svc        #0xb
001220c8  svc        #0x41
001220ca  svc        #0x11
001220cc  svc        #6
001220ce  svc        #2
001220d0  svc        #0x41
001220d2  svc        #0x40
001220d4  svc        #0x40
001220d6  svc        #0x42
001220d8  svc        #0x40
001220da  svc        #0x10
001220dc  svc        #7
001220de  svc        #9
001220e0  svc        #0xa
001220e2  svc        #8
001220e4  svc        #1
001220e6  svc        #0x41
001220e8  svc        #0x43
001220ea  svc        #0x45
001220ec  svc        #0
001220ee  movs       r0, r0
001220f0  .data      ; ffff
001220f2  .data      ; ffff
001220f4  .data      ; ffff
001220f6  .data      ; ffff
001220f8  .data      ; ffff
001220fa  .data      ; ffff
001220fc  .data      ; ffff
001220fe  .data      ; ffff
00122100  movs       r2, r0
00122102  movs       r0, r0
00122104  movs       r4, r0
00122106  movs       r0, r0
00122108  movs       r6, r0
0012210a  movs       r0, r0
0012210c  movs       r0, r1
0012210e  movs       r0, r0
00122110  .data      ; ffff
00122112  .data      ; ffff
00122114  .data      ; ffff
00122116  .data      ; ffff
00122118  .data      ; ffff
0012211a  .data      ; ffff
0012211c  .data      ; ffff
0012211e  .data      ; ffff
00122120  movs       r2, r0
00122122  movs       r0, r0
00122124  movs       r4, r0
00122126  movs       r0, r0
00122128  movs       r6, r0
0012212a  movs       r0, r0
0012212c  movs       r0, r1
0012212e  movs       r0, r0
00122130  movs       r7, r0
00122132  movs       r0, r0
00122134  movs       r0, r1
00122136  movs       r0, r0
00122138  movs       r1, r1
0012213a  movs       r0, r0
0012213c  movs       r2, r1
0012213e  movs       r0, r0
00122140  movs       r3, r1
00122142  movs       r0, r0
00122144  movs       r4, r1
00122146  movs       r0, r0
00122148  movs       r5, r1
0012214a  movs       r0, r0
0012214c  movs       r6, r1
0012214e  movs       r0, r0
00122150  movs       r0, r2
00122152  movs       r0, r0
00122154  movs       r1, r2
00122156  movs       r0, r0
00122158  movs       r3, r2
0012215a  movs       r0, r0
0012215c  movs       r5, r2
0012215e  movs       r0, r0
00122160  movs       r7, r2
00122162  movs       r0, r0
00122164  movs       r1, r3
00122166  movs       r0, r0
00122168  movs       r4, r3
0012216a  movs       r0, r0
0012216c  movs       r7, r3
0012216e  movs       r0, r0
00122170  movs       r2, r4
00122172  movs       r0, r0
00122174  movs       r5, r4
00122176  movs       r0, r0
00122178  movs       r1, r5
0012217a  movs       r0, r0
0012217c  movs       r5, r5
0012217e  movs       r0, r0
00122180  movs       r2, r6
00122182  movs       r0, r0
00122184  movs       r7, r6
00122186  movs       r0, r0
00122188  movs       r4, r7
0012218a  movs       r0, r0
0012218c  lsls       r2, r0, #1
0012218e  movs       r0, r0
00122190  lsls       r1, r1, #1
00122192  movs       r0, r0
00122194  lsls       r0, r2, #1
00122196  movs       r0, r0
00122198  lsls       r0, r3, #1
0012219a  movs       r0, r0
0012219c  lsls       r1, r4, #1
0012219e  movs       r0, r0
001221a0  lsls       r3, r5, #1
001221a2  movs       r0, r0
001221a4  lsls       r6, r6, #1
001221a6  movs       r0, r0
001221a8  lsls       r2, r0, #2
001221aa  movs       r0, r0
001221ac  lsls       r7, r1, #2
001221ae  movs       r0, r0
001221b0  lsls       r5, r3, #2
001221b2  movs       r0, r0
001221b4  lsls       r5, r5, #2
001221b6  movs       r0, r0
001221b8  lsls       r6, r7, #2
001221ba  movs       r0, r0
001221bc  lsls       r1, r2, #3
001221be  movs       r0, r0
001221c0  lsls       r6, r4, #3
001221c2  movs       r0, r0
001221c4  lsls       r5, r7, #3
001221c6  movs       r0, r0
001221c8  lsls       r7, r2, #4
001221ca  movs       r0, r0
001221cc  lsls       r3, r6, #4
001221ce  movs       r0, r0
001221d0  lsls       r1, r2, #5
001221d2  movs       r0, r0
001221d4  lsls       r3, r6, #5
001221d6  movs       r0, r0
001221d8  lsls       r0, r3, #6
001221da  movs       r0, r0
001221dc  lsls       r1, r0, #7
001221de  movs       r0, r0
001221e0  lsls       r6, r5, #7
001221e2  movs       r0, r0
001221e4  lsls       r0, r4, #8
001221e6  movs       r0, r0
001221e8  lsls       r6, r2, #9
001221ea  movs       r0, r0
001221ec  lsls       r2, r2, #0xa
001221ee  movs       r0, r0
001221f0  lsls       r4, r2, #0xb
001221f2  movs       r0, r0
001221f4  lsls       r4, r3, #0xc
001221f6  movs       r0, r0
001221f8  lsls       r4, r5, #0xd
001221fa  movs       r0, r0
001221fc  lsls       r3, r0, #0xf
001221fe  movs       r0, r0
00122200  lsls       r4, r4, #0x10
00122202  movs       r0, r0
00122204  lsls       r6, r1, #0x12
00122206  movs       r0, r0
00122208  lsls       r2, r0, #0x14
0012220a  movs       r0, r0
0012220c  lsls       r3, r0, #0x16
0012220e  movs       r0, r0
00122210  lsls       r0, r2, #0x18
00122212  movs       r0, r0
00122214  lsls       r3, r5, #0x1a
00122216  movs       r0, r0
00122218  lsls       r6, r2, #0x1d
0012221a  movs       r0, r0
0012221c  lsrs       r2, r2, #0x20
0012221e  movs       r0, r0
00122220  lsrs       r0, r4, #3
00122222  movs       r0, r0
00122224  lsrs       r3, r0, #7
00122226  movs       r0, r0
00122228  lsrs       r5, r7, #0xa
0012222a  movs       r0, r0
0012222c  lsrs       r0, r2, #0xf
0012222e  movs       r0, r0
00122230  lsrs       r7, r7, #0x13
00122232  movs       r0, r0
00122234  lsrs       r4, r1, #0x19
00122236  movs       r0, r0
00122238  lsrs       r2, r7, #0x1e
0012223a  movs       r0, r0
0012223c  asrs       r4, r1, #5
0012223e  movs       r0, r0
00122240  asrs       r7, r0, #0xc
00122242  movs       r0, r0
00122244  asrs       r6, r5, #0x13
00122246  movs       r0, r0
00122248  asrs       r6, r0, #0x1c
0012224a  movs       r0, r0
0012224c  adds       r4, r2, r5
0012224e  movs       r0, r0
00122250  subs       r4, r3, r7
00122252  movs       r0, r0
00122254  subs       r5, r4, #2
00122256  movs       r0, r0
00122258  movs       r1, #0xb6
0012225a  movs       r0, r0
0012225c  movs       r5, #0x15
0012225e  movs       r0, r0
00122260  cmp        r0, #0xca
00122262  movs       r0, r0
00122264  cmp        r4, #0xdf
00122266  movs       r0, r0
00122268  adds       r1, #0x5b
0012226a  movs       r0, r0
0012226c  adds       r6, #0x4b
0012226e  movs       r0, r0
00122270  subs       r3, #0xb9
00122272  movs       r0, r0
00122274  sbcs       r2, r6
00122276  movs       r0, r0
00122278  ldr        r0, [pc, #0x110]
0012227a  movs       r0, r0
0012227c  ldr        r7, [pc, #0x1f8]
0012227e  movs       r0, r0
00122280  ldrsb      r1, [r6, r5]
00122282  movs       r0, r0
00122284  str        r7, [r5]
00122286  movs       r0, r0
00122288  ldr        r6, [r1, #0x1c]
0012228a  movs       r0, r0
0012228c  strb       r2, [r4, #0x11]
0012228e  movs       r0, r0
00122290  ldrb       r7, [r7, #0x1f]
00122292  movs       r0, r0
00122294  lsls       r1, r0, #8
00122296  lsls       r3, r0, #0x10
00122298  lsrs       r6, r0, #0x20
0012229a  movs       r4, r1
0012229c  movs       r0, r0
0012229e  lsls       r1, r0, #0x14
001222a0  lsls       r1, r0, #4
001222a2  lsls       r1, r0, #4
001222a4  lsls       r1, r0, #4
001222a6  movs       r0, r0
001222a8  movs       r0, r0
001222aa  movs       r0, r0
001222ac  movs       r0, r0
001222ae  lsls       r0, r0, #0xc
001222b0  lsls       r1, r0, #4
001222b2  lsls       r1, r0, #4
001222b4  lsls       r1, r0, #4
001222b6  lsls       r1, r0, #4
001222b8  movs       r1, r0
001222ba  movs       r0, r0
001222bc  movs       r0, r0
001222be  movs       r0, r0
001222c0  lsls       r2, r0, #4
001222c2  lsls       r3, r0, #0xc
001222c4  lsls       r2, r0, #0x10
001222c6  lsls       r3, r0, #0x14
001222c8  lsls       r5, r0, #0x10
001222ca  movs       r4, r0
001222cc  lsls       r0, r0, #4
001222ce  lsls       r5, r7, #1
001222d0  lsls       r0, r0, #8
001222d2  lsls       r1, r0, #8
001222d4  lsls       r4, r0, #0x10
001222d6  lsls       r3, r0, #0x10
001222d8  lsls       r7, r0, #0x14
001222da  lsls       r4, r0, #0x10
001222dc  lsls       r0, r0, #4
001222de  strb       r2, [r0, #0x1c]
001222e0  lsls       r0, r1, #0x18
001222e2  lsrs       r5, r0, #0x20
001222e4  asrs       r4, r1, #0x10
001222e6  subs       r2, r3, #4
001222e8  lsls       r6, r0, #0x18
001222ea  lsrs       r7, r0, #8
001222ec  adds       r5, r1, #4
001222ee  adds       r6, r3, #0
001222f0  lsls       r7, r0, #0x1c
001222f2  lsrs       r0, r1, #0x10
001222f4  adds       r4, r2, #4
001222f6  adds       r3, r4, #0
001222f8  lsrs       r7, r0, #4
001222fa  lsrs       r3, r1, #0x1c
001222fc  cmp        r4, #0x1a
001222fe  subs       r0, r5, #4
00122300  lsrs       r1, r1, #0xc
00122302  adds       r3, r2, #0
00122304  adds       r7, #0x22
00122306  movs       r7, #0x34
00122308  asrs       r4, r1, #8
0012230a  movs       r0, #0x1c
0012230c  adds       r4, #0x29
0012230e  cmp        r6, #0x39
00122310  movs       r0, #0x19
00122312  cmp        r4, #0x27
00122314  subs       r5, #0x34
00122316  adds       r3, #0x3c
00122318  cmp        r6, #0x24
0012231a  adds       r1, #0x30
0012231c  adds       r2, #0x38
0012231e  adds       r2, #0x34
00122320  lsrs       r1, r1, #4
00122322  adds       r4, r1, r0
00122324  adds       r2, #0x32
00122326  adds       r2, #0x32
00122328  lsrs       r1, r1, #0xc
0012232a  movs       r1, #0xd
0012232c  adds       r2, #0x32
0012232e  adds       r2, #0x32
00122330  lsrs       r4, r1, #0x14
00122332  adds       r2, #0x1c
00122334  adds       r2, #0x32
00122336  adds       r2, #0x32
00122338  movs       r1, #0x18
0012233a  adds       r2, #0x32
0012233c  adds       r2, #0x32
0012233e  adds       r2, #0x32
00122340  adds       r2, #0x32
00122342  adds       r2, #0x32
00122344  adds       r2, #0x32
00122346  adds       r2, #0x32
00122348  adds       r2, #0x32
0012234a  adds       r2, #0x32
0012234c  adds       r2, #0x32
0012234e  adds       r2, #0x32
00122350  adds       r2, #0x32
00122352  adds       r2, #0x32
00122354  adds       r2, #0x32
00122356  adds       r2, #0x32
00122358  adds       r2, #0x32
0012235a  adds       r2, #0x32
0012235c  adds       r2, #0x32
0012235e  adds       r2, #0x32
00122360  lsrs       r1, r1, #4
00122362  adds       r4, r1, r0
00122364  adds       r2, #0x32
00122366  adds       r2, #0x32
00122368  lsrs       r1, r1, #0xc
0012236a  movs       r1, #0xd
0012236c  adds       r2, #0x32
0012236e  adds       r2, #0x32
00122370  lsrs       r4, r1, #0x14
00122372  adds       r2, #0x1c
00122374  adds       r2, #0x32
00122376  adds       r2, #0x32
00122378  movs       r1, #0x18
0012237a  adds       r2, #0x32
0012237c  adds       r2, #0x32
0012237e  adds       r2, #0x32
00122380  adds       r2, #0x32
00122382  adds       r2, #0x32
00122384  adds       r2, #0x32
00122386  adds       r2, #0x32
00122388  adds       r2, #0x32
0012238a  adds       r2, #0x32
0012238c  adds       r2, #0x32
0012238e  adds       r2, #0x32
00122390  adds       r2, #0x32
00122392  adds       r2, #0x32
00122394  adds       r2, #0x32
00122396  adds       r2, #0x32
00122398  adds       r2, #0x32
0012239a  adds       r2, #0x32
0012239c  adds       r2, #0x32
0012239e  adds       r2, #0x32
001223a0  lsls       r1, r0, #8
001223a2  movs       r3, r0
001223a4  asrs       r4, r0, #4
001223a6  asrs       r5, r0, #8
001223a8  adds       r1, #0x21
001223aa  lsls       r1, r0, #0x19
001223ac  str        r3, [r2, r4]
001223ae  lsls       r1, r4, #0x1d
001223b0  strb       r2, [r4, #4]
001223b2  adds       r2, #0x14
001223b4  str        r1, [sp, #0x204]
001223b6  lsrs       r1, r4, #2
001223b8  tst        r3, r4
001223ba  stm        r1!, {r0, r4, r5, r7}
001223bc  strh       r5, [r2, r0]
001223be  .data      ; d1f0
001223c0  adds       r3, #0x24
001223c2  strb       r2, [r4, #9]
001223c4  lsrs       r2, r0, #6
001223c6  asrs       r2, r1, #0x18
001223c8  adds       r7, r2, r0
001223ca  subs       r1, r3, r0
001223cc  movs       r6, #0x25
001223ce  cmp        r0, #0x27
001223d0  cmp        r2, #0x29
001223d2  adds       r5, #0x34
001223d4  adds       r7, #0x36
001223d6  subs       r1, #0x38
001223d8  orrs       r2, r7
001223da  cmp        r4, r8
001223dc  bxns       r8
001223de  ldr        r1, [pc, #0x120]
001223e0  strh       r2, [r1, r5]
001223e2  strb       r4, [r2, r5]
001223e4  ldrsb      r6, [r2, r5]
001223e6  ldr        r0, [r3, r5]
001223e8  str        r2, [r3, #0x34]
001223ea  str        r4, [r4, #0x54]
001223ec  str        r6, [r4, #0x74]
001223ee  ldr        r0, [r5, #0x14]
001223f0  strb       r2, [r5, #0xd]
001223f2  strb       r4, [r6, #0x15]
001223f4  strb       r6, [r6, #0x1d]
001223f6  ldrb       r0, [r7, #5]
001223f8  strh       r2, [r7, #0x1a]
001223fa  strh       r4, [r0, #0x2c]
001223fc  strh       r6, [r0, #0x3c]
001223fe  ldrh       r0, [r1, #0xc]
00122400  str        r2, [sp, #0x228]
00122402  str        r4, [sp, #0x24c]
00122404  str        r6, [sp, #0x254]
00122406  ldr        r0, [sp, #0x25c]
00122408  ldr        r2, [sp, #0x264]
0012240a  adr        r3, #0x288
0012240c  adr        r5, #0x290
0012240e  adr        r7, #0x298
00122410  add        r1, sp, #0x2a0
00122412  uxth       r2, r5
00122414  push       {r0, r1, r4, r5, r7}
00122416  .data      ; b5b6
00122418  .data      ; b7b8
0012241a  .data      ; b9ba
0012241c  stm        r3!, {r1, r6, r7}
0012241e  stm        r5!, {r2, r6, r7}
00122420  stm        r7!, {r1, r2, r6, r7}
00122422  ldm        r1!, {r3, r6, r7}
00122424  bhs        #0x1223bc
00122426  bmi        #0x1223d0
00122428  bvs        #0x1223d6
0012242a  bhi        #0x1223dc
0012242c  bge        #0x1223e2
0012242e  b          #0x1229f4
00122430  b          #0x121dfa
00122432  b          #0x122200
00122434  strd       lr, sl, [r7], #0x3a4
00122438  bl         #0x813e22
0012243c  bl         #0x1762e
00122440  .data      ; f9fa
00122442  lsls       r0, r0, #4
00122444  lsls       r2, r0, #0xc
00122446  lsls       r1, r2, #0x10
00122448  movs       r1, #5
0012244a  lsls       r1, r6, #0x18
0012244c  asrs       r2, r2
0012244e  lsls       r1, r2, #0x1d
00122450  strb       r1, [r4, #5]
00122452  movs       r2, #0x13
00122454  strh       r2, [r6, #8]
00122456  asrs       r0, r1, #0x10
00122458  str        r1, [sp, #0x108]
0012245a  cbz        r1, #0x122486
0012245c  lsrs       r1, r0, #7
0012245e  adds       r3, #0x23
00122460  orrs       r2, r2, #0x9500000
00122464  bne        #0x12254c
00122466  asrs       r2, r1, #0x18
00122468  adds       r4, #0x24
0012246a  movs       r5, #0xe1
0012246c  asrs       r1, r6, #0x1f
0012246e  adds       r0, r3, r4
00122470  movs       r6, #0x1a
00122472  cmp        r0, #0x27
00122474  cmp        r2, #0x29
00122476  adds       r6, #0x35
00122478  subs       r0, #0x37
0012247a  subs       r2, #0x39
0012247c  add        r3, r8
0012247e  mov        r5, r8
00122480  ldr        r0, [pc, #0x11c]
00122482  ldr        r2, [pc, #0x124]
00122484  strb       r3, [r2, r1]
00122486  ldrsb      r5, [r2, r1]
00122488  ldr        r7, [r2, r1]
0012248a  ldrh       r1, [r3, r1]
0012248c  str        r3, [r4, #0x44]
0012248e  str        r5, [r4, #0x64]
00122490  ldr        r7, [r4, #4]
00122492  ldr        r1, [r5, #0x24]
00122494  strb       r3, [r6, #0x11]
00122496  strb       r5, [r6, #0x19]
00122498  ldrb       r7, [r6, #1]
0012249a  ldrb       r1, [r7, #9]
0012249c  strh       r2, [r0, #0x1c]
0012249e  strh       r4, [r0, #0x2c]
001224a0  strh       r6, [r0, #0x3c]
001224a2  ldrh       r0, [r1, #0xc]
001224a4  str        r2, [sp, #0x228]
001224a6  str        r4, [sp, #0x24c]
001224a8  str        r6, [sp, #0x254]
001224aa  ldr        r0, [sp, #0x25c]
001224ac  ldr        r2, [sp, #0x264]
001224ae  adr        r3, #0x288
001224b0  adr        r5, #0x290
001224b2  adr        r7, #0x298
001224b4  add        r1, sp, #0x2a0
001224b6  uxth       r2, r5
001224b8  push       {r0, r1, r4, r5, r7}
001224ba  .data      ; b5b6
001224bc  .data      ; b7b8
001224be  .data      ; b9ba
001224c0  stm        r3!, {r1, r6, r7}
001224c2  stm        r5!, {r2, r6, r7}
001224c4  stm        r7!, {r1, r2, r6, r7}
001224c6  ldm        r1!, {r3, r6, r7}
001224c8  bhs        #0x122460
001224ca  bmi        #0x122474
001224cc  bvs        #0x12247a
001224ce  bhi        #0x122480
001224d0  bge        #0x122486
001224d2  b          #0x122c9a
001224d4  b          #0x1220a0
001224d6  b          #0x1224a6
001224d8  strd       pc, r2, [r8, #0x3a8]!
001224dc  bl         #0xffa162ca
001224e0  .data      ; f7f8
001224e2  .data      ; f9fa
001224e4  lsls       r0, r0, #4
001224e6  lsls       r2, r0, #0xc
001224e8  lsls       r4, r0, #0x14
001224ea  lsls       r6, r0, #0x1c
001224ec  lsrs       r0, r1, #4
001224ee  lsrs       r2, r1, #0xc
001224f0  lsls       r0, r0, #4
001224f2  lsls       r2, r0, #0xc
001224f4  lsls       r4, r0, #0x14
001224f6  lsls       r6, r0, #0x1c
001224f8  lsrs       r0, r1, #4
001224fa  lsrs       r2, r1, #0xc
