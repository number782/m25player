; AUD_DEV.DRV  code seg file=0x800..0x1454 runtime=0x307140..0x307d94 mode=arm32 insns=1355 skipped=2
; export=0x307cf4 init=0x15800099 exit=0x158000b5 data=0x306f00..0x306f10 extra(file off,size)=0x2000,0x3000
00307140  mov        r1, r0
00307142  nop        
00307144  ldr        r0, [pc, #0x3e4]
00307146  ldr        r0, [r0]
00307148  movs       r2, #1
0030714a  lsls       r2, r1
0030714c  ands       r0, r2
0030714e  cbz        r0, #0x307154
00307150  movs       r0, #1
00307152  bx         lr
00307154  movs       r0, #0
00307156  b          #0x307152
00307158  push.w     {r4, r5, r6, r7, r8, lr}
0030715c  mov        r6, r0
0030715e  mov        r4, r1
00307160  mov        r5, r2
00307162  ldr        r7, [r5]
00307164  cbz        r6, #0x30716c
00307166  cmp        r6, #1
00307168  bne        #0x3071d8
0030716a  b          #0x3071a2
0030716c  ldr.w      r8, [r5, #4]
00307170  ldr        r0, [pc, #0x3bc]
00307172  add.w      r0, r0, r4, lsl #8
00307176  add.w      r1, r0, #8
0030717a  mov        r0, r8
0030717c  bl         #0x30767e
00307180  nop        
00307182  ldr        r0, [r5, #8]
00307184  cbz        r0, #0x3071a0
00307186  ldr.w      r8, [r5, #8]
0030718a  ldr        r0, [pc, #0x3a4]
0030718c  add.w      r0, r0, r4, lsl #8
00307190  add.w      r1, r0, #0xc
00307194  mov        r0, r8
00307196  bl         #0x30767e
0030719a  nop        
0030719c  ldr        r0, [r5]
0030719e  lsls       r7, r0, #1
003071a0  b          #0x3071d8
003071a2  ldr.w      r8, [r5, #4]
003071a6  ldr        r0, [pc, #0x388]
003071a8  add.w      r0, r0, r4, lsl #8
003071ac  add.w      r1, r0, #0x10
003071b0  mov        r0, r8
003071b2  bl         #0x30767e
003071b6  nop        
003071b8  ldr        r0, [r5, #8]
003071ba  cbz        r0, #0x3071d6
003071bc  ldr.w      r8, [r5, #8]
003071c0  ldr        r0, [pc, #0x36c]
003071c2  add.w      r0, r0, r4, lsl #8
003071c6  add.w      r1, r0, #0x14
003071ca  mov        r0, r8
003071cc  bl         #0x30767e
003071d0  nop        
003071d2  ldr        r0, [r5]
003071d4  lsls       r7, r0, #1
003071d6  nop        
003071d8  nop        
003071da  nop        
003071dc  ldr        r0, [pc, #0x350]
003071de  add.w      r0, r0, r4, lsl #8
003071e2  add.w      r1, r0, #0x18
003071e6  mov        r0, r7
003071e8  bl         #0x30767e
003071ec  nop        
003071ee  pop.w      {r4, r5, r6, r7, r8, pc}
003071f2  push       {r4, r5, r6, lr}
003071f4  ldr        r4, [pc, #0x33c]
003071f6  movs       r5, #0
003071f8  ldrb       r0, [r4, #0x15]
003071fa  bl         #0x307140
003071fe  cbnz       r0, #0x307202
00307200  pop        {r4, r5, r6, pc}
00307202  ldrb       r0, [r4, #0x15]
00307204  bl         #0x307682
00307208  movs       r3, #0x2d
0030720a  movs       r2, #0
0030720c  mov        r1, r2
0030720e  mov        r0, r2
00307210  bl         #0x307cc0
00307214  mov        r6, r0
00307216  ldr        r0, [r4, #0x68]
00307218  cbz        r0, #0x307234
0030721a  ldr        r1, [r4, #0x68]
0030721c  ldr        r0, [r4, #0x5c]
0030721e  str        r0, [r1, #0xc]
00307220  ldr        r0, [r4, #0x68]
00307222  str        r0, [r4, #0x5c]
00307224  movs       r0, #0
00307226  str        r0, [r4, #0x68]
00307228  movs       r3, #0x16
0030722a  movs       r2, #0
0030722c  mov        r1, r2
0030722e  ldr        r0, [r4, #4]
00307230  bl         #0x307cd6
00307234  ldr        r0, [r4, #0x6c]
00307236  cbz        r0, #0x307240
00307238  ldr        r0, [r4, #0x6c]
0030723a  str        r0, [r4, #0x68]
0030723c  movs       r0, #0
0030723e  str        r0, [r4, #0x6c]
00307240  ldr        r0, [r4, #0x60]
00307242  cbnz       r0, #0x307272
00307244  ldr        r0, [r4]
00307246  adds       r0, r0, #1
00307248  str        r0, [r4]
0030724a  ldrb       r0, [r4]
0030724c  and        r0, r0, #0xf
00307250  cmp        r0, #0xf
00307252  bne        #0x307260
00307254  movs       r3, #0xb
00307256  movs       r2, #0
00307258  mov        r1, r2
0030725a  adr        r0, #0x2dc
0030725c  bl         #0x307cd6
00307260  add.w      r5, r4, #0x4c
00307264  movs       r3, #0x16
00307266  movs       r2, #0
00307268  mov        r1, r2
0030726a  ldr        r0, [r4, #4]
0030726c  bl         #0x307cd6
00307270  b          #0x30728a
00307272  movs       r0, #0
00307274  str        r0, [r4]
00307276  ldr        r0, [r4, #0x60]
00307278  str        r0, [r4, #0x6c]
0030727a  ldr        r0, [r4, #0x60]
0030727c  ldr        r0, [r0, #0xc]
0030727e  str        r0, [r4, #0x60]
00307280  ldr        r0, [r4, #0x60]
00307282  cbnz       r0, #0x307288
00307284  movs       r0, #0
00307286  str        r0, [r4, #0x64]
00307288  ldr        r5, [r4, #0x6c]
0030728a  ldrb       r1, [r4, #0x15]
0030728c  ldrb       r0, [r4, #0x16]
0030728e  mov        r2, r5
00307290  bl         #0x307158
00307294  movs       r0, #0
00307296  strb       r0, [r4, #0x18]
00307298  movs       r3, #0x2e
0030729a  movs       r2, #0
0030729c  mov        r1, r2
0030729e  mov        r0, r6
003072a0  bl         #0x307cc0
003072a4  nop        
003072a6  b          #0x307200
003072a8  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
003072ac  sub        sp, #8
003072ae  mov        r5, r1
003072b0  mov        sb, r2
003072b2  ldr        r4, [pc, #0x280]
003072b4  movs       r7, #0
003072b6  mov        r6, sb
003072b8  ldr        r0, [sp, #8]
003072ba  str        r0, [sp]
003072bc  mov        sl, r5
003072be  cbz        r5, #0x3072c6
003072c0  str        r5, [sp]
003072c2  ldr.w      sl, [sp, #8]
003072c6  cmp.w      sb, #0
003072ca  bgt        #0x3072dc
003072cc  ldr        r0, [r4, #0x70]
003072ce  cbz        r0, #0x3072d2
003072d0  b          #0x30745c
003072d2  mov.w      r0, #-1
003072d6  add        sp, #0x14
003072d8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003072dc  ldr        r0, [r4, #0x70]
003072de  cmp        r0, #0
003072e0  beq        #0x307382
003072e2  ldr        r0, [r4, #0x70]
003072e4  ldr.w      fp, [r0]
003072e8  ldr        r1, [r4, #0x70]
003072ea  ldr        r0, [r4, #0x10]
003072ec  ldr        r1, [r1]
003072ee  sub.w      r8, r0, r1
003072f2  cmp        r8, r6
003072f4  blt        #0x307344
003072f6  ldr        r0, [r4, #0x70]
003072f8  ldr        r0, [r0]
003072fa  add        r0, r6
003072fc  ldr        r1, [r4, #0x70]
003072fe  str        r0, [r1]
00307300  ldr        r1, [r4, #0x70]
00307302  ldr        r1, [r1, #4]
00307304  add.w      r0, r1, fp
00307308  movs       r3, #0
0030730a  mov        r2, r6
0030730c  ldr        r1, [sp]
0030730e  bl         #0x307cd6
00307312  cbz        r5, #0x30732c
00307314  ldr        r0, [r4, #0x70]
00307316  ldr        r0, [r0, #8]
00307318  cbz        r0, #0x30732c
0030731a  ldr        r1, [r4, #0x70]
0030731c  ldr        r1, [r1, #8]
0030731e  add.w      r0, r1, fp
00307322  movs       r3, #0
00307324  mov        r2, r6
00307326  mov        r1, sl
00307328  bl         #0x307cd6
0030732c  movs       r6, #0
0030732e  ldr        r1, [r4, #0x70]
00307330  ldr        r0, [r4, #0x10]
00307332  ldr        r1, [r1]
00307334  sub.w      r8, r0, r1
00307338  cmp.w      r8, #0
0030733c  bne        #0x307340
0030733e  b          #0x30745c
00307340  mov        r0, sb
00307342  b          #0x3072d6
00307344  ldr        r0, [r4, #0x70]
00307346  ldr        r0, [r0]
00307348  add        r0, r8
0030734a  ldr        r1, [r4, #0x70]
0030734c  str        r0, [r1]
0030734e  ldr        r1, [r4, #0x70]
00307350  ldr        r1, [r1, #4]
00307352  add.w      r0, r1, fp
00307356  movs       r3, #0
00307358  mov        r2, r8
0030735a  ldr        r1, [sp]
0030735c  bl         #0x307cd6
00307360  cbz        r5, #0x30737a
00307362  ldr        r0, [r4, #0x70]
00307364  ldr        r0, [r0, #8]
00307366  cbz        r0, #0x30737a
00307368  ldr        r1, [r4, #0x70]
0030736a  ldr        r1, [r1, #8]
0030736c  add.w      r0, r1, fp
00307370  movs       r3, #0
00307372  mov        r2, r8
00307374  mov        r1, sl
00307376  bl         #0x307cd6
0030737a  sub.w      r6, r6, r8
0030737e  add        r7, r8
00307380  b          #0x30745c
00307382  nop        
00307384  b          #0x307392
00307386  movs       r3, #0x14
00307388  movs       r2, #0
0030738a  mov        r1, r2
0030738c  ldr        r0, [r4, #4]
0030738e  bl         #0x307cd6
00307392  ldr        r0, [r4, #0x5c]
00307394  cmp        r0, #0
00307396  beq        #0x307386
00307398  movs       r3, #0x2d
0030739a  movs       r2, #0
0030739c  mov        r1, r2
0030739e  mov        r0, r2
003073a0  bl         #0x307cc0
003073a4  str        r0, [sp, #4]
003073a6  ldr        r0, [r4, #0x5c]
003073a8  cbnz       r0, #0x3073ca
003073aa  movs       r3, #0xb
003073ac  movs       r2, #0
003073ae  mov        r1, r2
003073b0  adr        r0, #0x194
003073b2  bl         #0x307cd6
003073b6  ldr        r0, [r4, #0x60]
003073b8  str        r0, [r4, #0x70]
003073ba  ldr        r0, [r4, #0x60]
003073bc  ldr        r0, [r0, #0xc]
003073be  str        r0, [r4, #0x60]
003073c0  ldr        r0, [r4, #0x60]
003073c2  cbnz       r0, #0x3073d4
003073c4  movs       r0, #0
003073c6  str        r0, [r4, #0x64]
003073c8  b          #0x3073d4
003073ca  ldr        r0, [r4, #0x5c]
003073cc  str        r0, [r4, #0x70]
003073ce  ldr        r0, [r4, #0x5c]
003073d0  ldr        r0, [r0, #0xc]
003073d2  str        r0, [r4, #0x5c]
003073d4  movs       r3, #0x2e
003073d6  movs       r2, #0
003073d8  mov        r1, r2
003073da  ldr        r0, [sp, #4]
003073dc  bl         #0x307cc0
003073e0  ldr        r0, [r4, #0x10]
003073e2  cmp        r0, r6
003073e4  bge        #0x30741e
003073e6  ldr        r1, [r4, #0x70]
003073e8  ldr        r0, [r4, #0x10]
003073ea  str        r0, [r1]
003073ec  ldr        r2, [r4, #0x10]
003073ee  ldr        r3, [sp]
003073f0  adds       r1, r3, r7
003073f2  ldr        r3, [r4, #0x70]
003073f4  ldr        r0, [r3, #4]
003073f6  movs       r3, #0
003073f8  bl         #0x307cd6
003073fc  cbz        r5, #0x307414
003073fe  ldr        r0, [r4, #0x70]
00307400  ldr        r0, [r0, #8]
00307402  cbz        r0, #0x307414
00307404  add.w      r1, sl, r7
00307408  ldr        r3, [r4, #0x70]
0030740a  ldr        r2, [r4, #0x10]
0030740c  ldr        r0, [r3, #8]
0030740e  movs       r3, #0
00307410  bl         #0x307cd6
00307414  ldr        r0, [r4, #0x10]
00307416  subs       r6, r6, r0
00307418  ldr        r0, [r4, #0x10]
0030741a  add        r7, r0
0030741c  b          #0x30744c
0030741e  ldr        r0, [r4, #0x70]
00307420  str        r6, [r0]
00307422  ldr        r2, [sp]
00307424  adds       r1, r2, r7
00307426  ldr        r2, [r4, #0x70]
00307428  movs       r3, #0
0030742a  ldr        r0, [r2, #4]
0030742c  mov        r2, r6
0030742e  bl         #0x307cd6
00307432  cbz        r5, #0x30744a
00307434  ldr        r0, [r4, #0x70]
00307436  ldr        r0, [r0, #8]
00307438  cbz        r0, #0x30744a
0030743a  add.w      r1, sl, r7
0030743e  ldr        r2, [r4, #0x70]
00307440  movs       r3, #0
00307442  ldr        r0, [r2, #8]
00307444  mov        r2, r6
00307446  bl         #0x307cd6
0030744a  movs       r6, #0
0030744c  ldr        r0, [r4, #0x70]
0030744e  ldr        r0, [r0]
00307450  ldr        r1, [r4, #0x10]
00307452  cmp        r0, r1
00307454  bge        #0x30745a
00307456  mov        r0, sb
00307458  b          #0x3072d6
0030745a  nop        
0030745c  movs       r3, #0x2d
0030745e  movs       r2, #0
00307460  mov        r1, r2
00307462  mov        r0, r2
00307464  bl         #0x307cc0
00307468  str        r0, [sp, #4]
0030746a  movs       r0, #0
0030746c  ldr        r1, [r4, #0x70]
0030746e  str        r0, [r1, #0xc]
00307470  ldr        r0, [r4, #0x60]
00307472  cbnz       r0, #0x30747c
00307474  ldr        r0, [r4, #0x70]
00307476  str        r0, [r4, #0x64]
00307478  str        r0, [r4, #0x60]
0030747a  b          #0x307486
0030747c  ldr        r1, [r4, #0x64]
0030747e  ldr        r0, [r4, #0x70]
00307480  str        r0, [r1, #0xc]
00307482  ldr        r0, [r4, #0x70]
00307484  str        r0, [r4, #0x64]
00307486  movs       r0, #0
00307488  str        r0, [r4, #0x70]
0030748a  ldrb       r0, [r4, #0x17]
0030748c  cbnz       r0, #0x3074a0
0030748e  add.w      r8, r4, #0x4c
00307492  mov        r1, r8
00307494  mov        r0, r4
00307496  bl         #0x307cea
0030749a  movs       r0, #0
0030749c  strb       r0, [r4, #0x18]
0030749e  b          #0x3074a2
003074a0  nop        
003074a2  movs       r3, #0x2e
003074a4  movs       r2, #0
003074a6  mov        r1, r2
003074a8  ldr        r0, [sp, #4]
003074aa  bl         #0x307cc0
003074ae  cmp        r6, #0
003074b0  ble        #0x3074b4
003074b2  b          #0x307384
003074b4  mov        r0, sb
003074b6  b          #0x3072d6
003074b8  push       {r4, r5, r6, lr}
003074ba  ldr        r4, [pc, #0xa0]
003074bc  movs       r5, #0
003074be  ldrb       r0, [r4, #0x15]
003074c0  bl         #0x307140
003074c4  cbnz       r0, #0x3074c8
003074c6  pop        {r4, r5, r6, pc}
003074c8  ldrb       r0, [r4, #0x15]
003074ca  bl         #0x307682
003074ce  movs       r3, #0x2d
003074d0  movs       r2, #0
003074d2  mov        r1, r2
003074d4  mov        r0, r2
003074d6  bl         #0x307cc0
003074da  mov        r6, r0
003074dc  ldr        r0, [r4, #0x68]
003074de  cbz        r0, #0x30750c
003074e0  movs       r0, #0
003074e2  ldr        r1, [r4, #0x68]
003074e4  str        r0, [r1, #0xc]
003074e6  ldr        r0, [r4, #0x64]
003074e8  cbnz       r0, #0x3074f2
003074ea  ldr        r0, [r4, #0x68]
003074ec  str        r0, [r4, #0x64]
003074ee  str        r0, [r4, #0x60]
003074f0  b          #0x3074fc
003074f2  ldrd       r1, r0, [r4, #0x64]
003074f6  str        r0, [r1, #0xc]
003074f8  ldr        r0, [r4, #0x68]
003074fa  str        r0, [r4, #0x64]
003074fc  movs       r0, #0
003074fe  str        r0, [r4, #0x68]
00307500  movs       r3, #0x16
00307502  movs       r2, #0
00307504  mov        r1, r2
00307506  ldr        r0, [r4, #4]
00307508  bl         #0x307cd6
0030750c  ldr        r0, [r4, #0x6c]
0030750e  cbz        r0, #0x307518
00307510  ldr        r0, [r4, #0x6c]
00307512  str        r0, [r4, #0x68]
00307514  movs       r0, #0
00307516  str        r0, [r4, #0x6c]
00307518  ldr        r0, [r4, #0x5c]
0030751a  cbz        r0, #0x30752a
0030751c  ldr        r0, [r4, #0x5c]
0030751e  str        r0, [r4, #0x6c]
00307520  ldr        r0, [r4, #0x5c]
00307522  ldr        r0, [r0, #0xc]
00307524  str        r0, [r4, #0x5c]
00307526  ldr        r5, [r4, #0x6c]
00307528  b          #0x307590
0030752a  b          #0x307560
0030752c  movs       r0, r0
0030752e  stm        r0!, {r0, r1, r2}
00307530  lsls       r0, r0, #4
00307532  stm        r0!, {r0, r1, r2}
00307534  ldr        r4, [r0, #0x78]
00307536  movs       r0, r6
00307538  str        r4, [r4, #0x14]
0030753a  subs       r2, #0x63
0030753c  strb       r7, [r5, #0x19]
0030753e  strb       r5, [r4, #9]
00307540  ldr        r6, [r4, #0x44]
00307542  strb       r7, [r5, #0x1d]
00307544  movs       r2, r1
00307546  movs       r0, r0
00307548  strb       r6, [r4, #9]
0030754a  str        r5, [r4, #0x54]
0030754c  strb       r2, [r0, #0x15]
0030754e  str        r6, [r4, #0x64]
00307550  strb       r5, [r4, #9]
00307552  subs       r2, #0x73
00307554  strb       r6, [r5, #0x15]
00307556  ldr        r4, [r5, #0x44]
00307558  movs       r2, r1
0030755a  movs       r0, r0
0030755c  ldr        r0, [r2, #0x70]
0030755e  movs       r0, r6
00307560  ldr        r0, [r4]
00307562  adds       r0, r0, #1
00307564  str        r0, [r4]
00307566  movs       r3, #0xb
00307568  movs       r2, #0
0030756a  mov        r1, r2
0030756c  adr        r0, #0x124
0030756e  bl         #0x307cd6
00307572  ldr        r0, [r4, #0x60]
00307574  cbz        r0, #0x30758c
00307576  ldr        r0, [r4, #0x60]
00307578  str        r0, [r4, #0x6c]
0030757a  ldr        r0, [r4, #0x60]
0030757c  ldr        r0, [r0, #0xc]
0030757e  str        r0, [r4, #0x60]
00307580  ldr        r0, [r4, #0x60]
00307582  cbnz       r0, #0x307588
00307584  movs       r0, #0
00307586  str        r0, [r4, #0x64]
00307588  ldr        r5, [r4, #0x6c]
0030758a  b          #0x307590
0030758c  add.w      r5, r4, #0x4c
00307590  ldrb       r1, [r4, #0x15]
00307592  ldrb       r0, [r4, #0x16]
00307594  mov        r2, r5
00307596  bl         #0x307158
0030759a  movs       r3, #0x2e
0030759c  movs       r2, #0
0030759e  mov        r1, r2
003075a0  mov        r0, r6
003075a2  bl         #0x307cc0
003075a6  nop        
003075a8  b          #0x3074c6
003075aa  push.w     {r4, r5, r6, r7, r8, lr}
003075ae  mov        r6, r0
003075b0  mov        r7, r1
003075b2  mov        r8, r2
003075b4  ldr        r4, [pc, #0xec]
003075b6  ldrb       r0, [r4, #0x17]
003075b8  cbnz       r0, #0x3075c0
003075ba  movs       r0, #0
003075bc  pop.w      {r4, r5, r6, r7, r8, pc}
003075c0  b          #0x3075ce
003075c2  movs       r3, #0x14
003075c4  movs       r2, #0
003075c6  mov        r1, r2
003075c8  ldr        r0, [r4, #4]
003075ca  bl         #0x307cd6
003075ce  ldr        r0, [r4, #0x60]
003075d0  cmp        r0, #0
003075d2  beq        #0x3075c2
003075d4  ldrb       r0, [r4, #0x17]
003075d6  cbnz       r0, #0x3075dc
003075d8  movs       r0, #0
003075da  b          #0x3075bc
003075dc  movs       r3, #0x2d
003075de  movs       r2, #0
003075e0  mov        r1, r2
003075e2  mov        r0, r2
003075e4  bl         #0x307cc0
003075e8  mov        r5, r0
003075ea  ldr        r0, [r4, #0x60]
003075ec  cbnz       r0, #0x3075fa
003075ee  ldr        r0, [r4, #0x5c]
003075f0  str        r0, [r4, #0x70]
003075f2  ldr        r0, [r4, #0x5c]
003075f4  ldr        r0, [r0, #0xc]
003075f6  str        r0, [r4, #0x5c]
003075f8  b          #0x30760c
003075fa  ldr        r0, [r4, #0x60]
003075fc  str        r0, [r4, #0x70]
003075fe  ldr        r0, [r4, #0x60]
00307600  ldr        r0, [r0, #0xc]
00307602  str        r0, [r4, #0x60]
00307604  ldr        r0, [r4, #0x60]
00307606  cbnz       r0, #0x30760c
00307608  movs       r0, #0
0030760a  str        r0, [r4, #0x64]
0030760c  movs       r3, #0x2e
0030760e  movs       r2, #0
00307610  mov        r1, r2
00307612  mov        r0, r5
00307614  bl         #0x307cc0
00307618  ldr        r0, [r4, #0x70]
0030761a  ldr        r0, [r0, #4]
0030761c  b          #0x3075bc
0030761e  push.w     {r4, r5, r6, r7, r8, lr}
00307622  mov        r5, r0
00307624  mov        r7, r1
00307626  mov        r8, r2
00307628  ldr        r4, [pc, #0x78]
0030762a  ldrb       r0, [r4, #0x17]
0030762c  cbnz       r0, #0x307636
0030762e  mov.w      r0, #-1
00307632  pop.w      {r4, r5, r6, r7, r8, pc}
00307636  cbnz       r5, #0x30763e
00307638  mov.w      r0, #-1
0030763c  b          #0x307632
0030763e  ldr        r0, [r4, #0x70]
00307640  ldr        r0, [r0, #4]
00307642  cmp        r0, r5
00307644  beq        #0x30764c
00307646  mov.w      r0, #-1
0030764a  b          #0x307632
0030764c  movs       r3, #0x2d
0030764e  movs       r2, #0
00307650  mov        r1, r2
00307652  mov        r0, r2
00307654  bl         #0x307cc0
00307658  mov        r6, r0
0030765a  ldr        r1, [r4, #0x70]
0030765c  ldr        r0, [r4, #0x10]
0030765e  str        r0, [r1]
00307660  ldr        r1, [r4, #0x70]
00307662  ldr        r0, [r4, #0x5c]
00307664  str        r0, [r1, #0xc]
00307666  ldr        r0, [r4, #0x70]
00307668  str        r0, [r4, #0x5c]
0030766a  movs       r0, #0
0030766c  str        r0, [r4, #0x70]
0030766e  movs       r3, #0x2e
00307670  movs       r2, #0
00307672  mov        r1, r2
00307674  mov        r0, r6
00307676  bl         #0x307cc0
0030767a  movs       r0, #0
0030767c  b          #0x307632
0030767e  str        r0, [r1]
00307680  bx         lr
00307682  push       {r4, lr}
00307684  mov        r4, r0
00307686  movs       r1, #1
00307688  lsl.w      r0, r1, r4
0030768c  ldr        r1, [pc, #0x18]
0030768e  bl         #0x30767e
00307692  pop        {r4, pc}
00307694  str        r1, [r4, #0x44]
00307696  subs       r2, #0x63
00307698  ldr        r0, [r4, #0x70]
0030769a  str        r6, [r6, #0x54]
0030769c  str        r2, [r6, #0x64]
0030769e  ldr        r4, [r5, #0x74]
003076a0  lsrs       r7, r6, #9
003076a2  movs       r0, r0
003076a4  ldr        r0, [r2, #0x70]
003076a6  movs       r0, r6
003076a8  movs       r0, r0
003076aa  stm        r0!, {r0, r1, r2}
003076ac  push       {r3, r4, r5, lr}
003076ae  lsls       r3, r0, #2
003076b0  sub.w      r3, r3, #0x40000000
003076b4  str        r3, [sp]
003076b6  ldr        r3, [sp]
003076b8  ldr        r4, [r3]
003076ba  movs       r5, #1
003076bc  lsls       r5, r1
003076be  bics       r4, r5
003076c0  str        r4, [r3]
003076c2  movs       r2, #0
003076c4  b          #0x3076c8
003076c6  adds       r2, r2, #1
003076c8  cmp        r2, #0x14
003076ca  blt        #0x3076c6
003076cc  ldr        r3, [sp]
003076ce  ldr        r4, [r3]
003076d0  movs       r5, #1
003076d2  lsls       r5, r1
003076d4  orrs       r4, r5
003076d6  str        r4, [r3]
003076d8  pop        {r3, r4, r5, pc}
003076da  movs       r0, #0
003076dc  b          #0x3076e0
003076de  adds       r0, r0, #1
003076e0  cmp        r0, #0x64
003076e2  blt        #0x3076de
003076e4  bx         lr
003076e6  mov        r1, r0
003076e8  cmp        r1, #0x80
003076ea  bne        #0x3076f0
003076ec  movs       r0, #0
003076ee  b          #0x307706
003076f0  cmp.w      r1, #0x100
003076f4  bne        #0x3076fa
003076f6  movs       r0, #1
003076f8  b          #0x307706
003076fa  cmp.w      r1, #0x200
003076fe  bne        #0x307704
00307700  movs       r0, #2
00307702  b          #0x307706
00307704  movs       r0, #3
00307706  bx         lr
00307708  mov        r1, r0
0030770a  cmp        r1, #0x82
0030770c  bne        #0x307712
0030770e  movs       r0, #0
00307710  b          #0x30772a
00307712  cmp.w      r1, #0x102
00307716  bne        #0x30771c
00307718  movs       r0, #1
0030771a  b          #0x30772a
0030771c  movw       r2, #0x202
00307720  cmp        r1, r2
00307722  bne        #0x307728
00307724  movs       r0, #2
00307726  b          #0x30772a
00307728  movs       r0, #3
0030772a  bx         lr
0030772c  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00307730  mov        sb, r0
00307732  mov        r4, r1
00307734  mov        r6, r2
00307736  mov        r7, r3
00307738  mov.w      sl, #-1
0030773c  cmp        r4, #4
0030773e  bge        #0x307748
00307740  cmp        r6, #2
00307742  bge        #0x307748
00307744  cmp        r7, #2
00307746  blt        #0x30774e
00307748  mov        r0, sl
0030774a  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0030774e  cbnz       r4, #0x307760
00307750  mov        r0, sb
00307752  bl         #0x3076e6
00307756  mov        r5, r0
00307758  cmp        r5, #3
0030775a  blt        #0x307770
0030775c  mov        r0, sl
0030775e  b          #0x30774a
00307760  mov        r0, sb
00307762  bl         #0x307708
00307766  mov        r5, r0
00307768  cmp        r5, #3
0030776a  blt        #0x307770
0030776c  mov        r0, sl
0030776e  b          #0x30774a
00307770  cmp        r4, #1
00307772  bgt        #0x30777a
00307774  mov.w      r8, #1
00307778  b          #0x30777c
0030777a  mov        r8, r4
0030777c  movs       r0, #0
0030777e  ldr        r1, [pc, #0x3f8]
00307780  str        r0, [r1, #4]
00307782  orr.w      r0, r4, r8, lsl #2
00307786  orr        r0, r0, #0xc0000000
0030778a  str        r0, [sp]
0030778c  lsls       r0, r5, #4
0030778e  orr.w      r0, r0, r7, lsl #2
00307792  orr.w      r0, r0, r6, lsl #1
00307796  adds       r0, r0, #1
00307798  str        r0, [sp, #4]
0030779a  ldr        r0, [sp]
0030779c  str        r0, [r1]
0030779e  ldr        r0, [sp, #4]
003077a0  str        r0, [r1, #4]
003077a2  movs       r0, #0
003077a4  b          #0x30774a
003077a6  push       {r4, r5, lr}
003077a8  ldr        r4, [pc, #0x3d0]
003077aa  ldr        r4, [r4]
003077ac  orr        r4, r4, #0x2000200
003077b0  ldr        r5, [pc, #0x3c8]
003077b2  str        r4, [r5]
003077b4  mov        r4, r5
003077b6  ldr        r4, [r4, #4]
003077b8  bic        r4, r4, #0x2000200
003077bc  str        r4, [r5, #4]
003077be  ldr        r4, [pc, #0x3c0]
003077c0  str        r0, [r4]
003077c2  ldr        r4, [pc, #0x3bc]
003077c4  adds       r4, #8
003077c6  str        r1, [r4]
003077c8  ldr        r4, [pc, #0x3b4]
003077ca  adds       r4, #0x10
003077cc  str        r2, [r4]
003077ce  ldr        r4, [pc, #0x3b0]
003077d0  subs       r4, #8
003077d2  str        r3, [r4]
003077d4  movs       r4, #1
003077d6  ldr        r5, [pc, #0x3a8]
003077d8  subs       r5, r5, #4
003077da  str        r4, [r5]
003077dc  pop        {r4, r5, pc}
003077de  nop        
003077e0  ldr        r0, [pc, #0x39c]
003077e2  subs       r0, r0, #4
003077e4  ldr        r0, [r0]
003077e6  cmp        r0, #0
003077e8  bne        #0x3077e0
003077ea  bx         lr
003077ec  b          #0x307810
003077ee  ldr        r2, [pc, #0x388]
003077f0  ldr        r1, [r2]
003077f2  movs       r2, #1
003077f4  and.w      r0, r2, r1, lsr #31
003077f8  cbz        r0, #0x307810
003077fa  ldr        r2, [pc, #0x37c]
003077fc  ldr        r1, [r2, #4]
003077fe  and        r0, r1, #1
00307802  cbnz       r0, #0x307810
00307804  ldr        r2, [r2]
00307806  orr        r2, r2, #0x80000000
0030780a  ldr        r3, [pc, #0x36c]
0030780c  str        r2, [r3]
0030780e  b          #0x307812
00307810  b          #0x3077ee
00307812  nop        
00307814  bx         lr
00307816  ldr        r0, [pc, #0x360]
00307818  ldr        r0, [r0]
0030781a  bic        r0, r0, #0xc
0030781e  ldr        r1, [pc, #0x358]
00307820  str        r0, [r1]
00307822  bx         lr
00307824  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00307828  mov        r6, r2
0030782a  mov        r7, r3
0030782c  ldr        r5, [sp, #0x38]
0030782e  mov.w      sl, #0
00307832  mov        fp, sl
00307834  cmp        r7, #1
00307836  bgt        #0x30783c
00307838  cmp        r5, #2
0030783a  blt        #0x307840
0030783c  pop.w      {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00307840  mov        r3, r5
00307842  mov        r2, r5
00307844  mov        r1, r7
00307846  mov        r0, r6
00307848  bl         #0x30772c
0030784c  mov        r8, r0
0030784e  cmp.w      r8, #0
00307852  beq        #0x307856
00307854  b          #0x30783c
00307856  cbnz       r5, #0x30785c
00307858  lsls       r4, r6, #1
0030785a  b          #0x30785e
0030785c  lsls       r4, r6, #2
0030785e  mov.w      sl, #0
00307862  mov.w      fp, #0x1d
00307866  orr.w      sb, sl, fp, lsl #8
0030786a  mov        r3, sb
0030786c  mov        r2, r4
0030786e  movs       r1, #0
00307870  ldr        r0, [sp]
00307872  bl         #0x3077a6
00307876  bl         #0x3077de
0030787a  cbnz       r7, #0x307886
0030787c  cbnz       r5, #0x307882
0030787e  adds       r4, r4, #4
00307880  b          #0x30788e
00307882  adds       r4, #8
00307884  b          #0x30788e
00307886  cbnz       r5, #0x30788c
00307888  subs       r4, r4, #4
0030788a  b          #0x30788e
0030788c  subs       r4, #8
0030788e  orr.w      sb, fp, sl, lsl #8
00307892  mov        r3, sb
00307894  mov        r2, r4
00307896  movs       r0, #0
00307898  ldr        r1, [sp, #4]
0030789a  bl         #0x3077a6
0030789e  bl         #0x3077ec
003078a2  bl         #0x3077de
003078a6  bl         #0x307816
003078aa  nop        
003078ac  b          #0x30783c
003078ae  push       {r4, r5, r6, lr}
003078b0  mov        r4, r0
003078b2  mov        r5, r1
003078b4  mov        r6, r2
003078b6  movs       r3, #0x3e
003078b8  movs       r2, #0
003078ba  movs       r1, #1
003078bc  movs       r0, #0xe
003078be  bl         #0x307cc0
003078c2  ldr        r1, [pc, #0x2c0]
003078c4  str        r0, [r1]
003078c6  ldr        r0, [pc, #0x2c0]
003078c8  ldr        r0, [r0, #8]
003078ca  orr        r0, r0, #1
003078ce  ldr        r1, [pc, #0x2b8]
003078d0  str        r0, [r1, #8]
003078d2  movs       r1, #0
003078d4  mov        r0, r1
003078d6  bl         #0x3076ac
003078da  ldr        r0, [pc, #0x2ac]
003078dc  ldr        r0, [r0, #0xc]
003078de  orr        r0, r0, #0x2000
003078e2  ldr        r1, [pc, #0x2a4]
003078e4  str        r0, [r1, #0xc]
003078e6  movs       r1, #0xd
003078e8  movs       r0, #1
003078ea  bl         #0x3076ac
003078ee  movw       r0, #0x103
003078f2  ldr        r1, [pc, #0x294]
003078f4  adds       r1, #0xac
003078f6  str        r0, [r1]
003078f8  pop        {r4, r5, r6, pc}
003078fa  push       {r4, r5, r6, lr}
003078fc  mov        r4, r0
003078fe  mov        r5, r1
00307900  mov        r6, r2
00307902  ldr        r0, [pc, #0x284]
00307904  ldr        r0, [r0, #0xc]
00307906  bic        r0, r0, #0x2000
0030790a  ldr        r1, [pc, #0x27c]
0030790c  str        r0, [r1, #0xc]
0030790e  mov.w      r0, #-0x40000000
00307912  ldr        r0, [r0, #4]
00307914  bic        r0, r0, #0x2000
00307918  mov.w      r1, #-0x40000000
0030791c  str        r0, [r1, #4]
0030791e  movs       r3, #0x3e
00307920  movs       r2, #0
00307922  movs       r1, #1
00307924  ldr        r0, [pc, #0x25c]
00307926  ldr        r0, [r0]
00307928  bl         #0x307cc0
0030792c  pop        {r4, r5, r6, pc}
0030792e  push       {r3, r4, r5, r6, r7, lr}
00307930  mov        r4, r0
00307932  mov        r5, r1
00307934  mov        r6, r2
00307936  movs       r0, #0
00307938  mov        r3, r0
0030793a  mov        r2, r6
0030793c  mov        r1, r5
0030793e  str        r0, [sp]
00307940  mov        r0, r4
00307942  bl         #0x307824
00307946  pop        {r3, r4, r5, r6, r7, pc}
00307948  push       {r3, r4, r5, r6, r7, lr}
0030794a  mov        r4, r0
0030794c  mov        r5, r1
0030794e  mov        r6, r2
00307950  movs       r0, #1
00307952  movs       r3, #0
00307954  mov        r2, r6
00307956  mov        r1, r5
00307958  str        r0, [sp]
0030795a  mov        r0, r4
0030795c  bl         #0x307824
00307960  pop        {r3, r4, r5, r6, r7, pc}
00307962  push       {r3, r4, r5, r6, r7, lr}
00307964  mov        r4, r0
00307966  mov        r5, r1
00307968  mov        r6, r2
0030796a  movs       r0, #0
0030796c  movs       r3, #1
0030796e  mov        r2, r6
00307970  mov        r1, r5
00307972  str        r0, [sp]
00307974  mov        r0, r4
00307976  bl         #0x307824
0030797a  pop        {r3, r4, r5, r6, r7, pc}
0030797c  push       {r3, r4, r5, r6, r7, lr}
0030797e  mov        r4, r0
00307980  mov        r5, r1
00307982  mov        r6, r2
00307984  movs       r0, #1
00307986  mov        r3, r0
00307988  mov        r2, r6
0030798a  mov        r1, r5
0030798c  str        r0, [sp]
0030798e  mov        r0, r4
00307990  bl         #0x307824
00307994  pop        {r3, r4, r5, r6, r7, pc}
00307996  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0030799a  sub        sp, #0x1c
0030799c  mov        r6, r0
0030799e  mov        sb, r1
003079a0  mov        r4, r2
003079a2  cbz        r6, #0x3079a8
003079a4  cmp        r4, #8
003079a6  blt        #0x3079ae
003079a8  add        sp, #0x1c
003079aa  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
003079ae  ldr        r0, [pc, #0x1dc]
003079b0  ldr        r1, [pc, #0x1c4]
003079b2  str        r0, [r1]
003079b4  lsls       r0, r1, #9
003079b6  orr.w      r0, r0, r4, lsl #8
003079ba  orr        r0, r0, #0x80000000
003079be  adds       r0, r0, #1
003079c0  str        r0, [r1, #0xc]
003079c2  mov        r0, r1
003079c4  str.w      sb, [r0, #0x10]
003079c8  lsl.w      r0, sb, #1
003079cc  str        r0, [sp, #0x14]
003079ce  cbnz       r4, #0x3079d4
003079d0  movs       r5, #0x50
003079d2  b          #0x307a10
003079d4  cmp        r4, #1
003079d6  bne        #0x3079dc
003079d8  movs       r5, #0xa0
003079da  b          #0x307a10
003079dc  cmp        r4, #2
003079de  bne        #0x3079e4
003079e0  movs       r5, #0xb4
003079e2  b          #0x307a10
003079e4  cmp        r4, #3
003079e6  bne        #0x3079ec
003079e8  movs       r5, #0x38
003079ea  b          #0x307a10
003079ec  cmp        r4, #4
003079ee  bne        #0x3079f6
003079f0  mov.w      r5, #0x310
003079f4  b          #0x307a10
003079f6  cmp        r4, #5
003079f8  bne        #0x307a00
003079fa  mov.w      r5, #0x188
003079fe  b          #0x307a10
00307a00  cmp        r4, #6
00307a02  bne        #0x307a08
00307a04  movs       r5, #0x88
00307a06  b          #0x307a10
00307a08  cmp        r4, #7
00307a0a  bne        #0x307a10
00307a0c  mov.w      r5, #0x140
00307a10  ldr        r0, [r6, #8]
00307a12  str        r0, [sp, #8]
00307a14  ldr        r0, [r6]
00307a16  str        r0, [sp, #4]
00307a18  ldr        r0, [r6, #4]
00307a1a  str        r0, [sp]
00307a1c  movs       r7, #0
00307a1e  mov.w      r8, #0x1d
00307a22  orr.w      r0, r7, r8, lsl #8
00307a26  str        r0, [sp, #0x18]
00307a28  ldr        r0, [pc, #0x14c]
00307a2a  ldr        r0, [r0, #0xc]
00307a2c  orr        r0, r0, #0x10
00307a30  ldr        r1, [pc, #0x144]
00307a32  str        r0, [r1, #0xc]
00307a34  mov        r2, r5
00307a36  movs       r1, #0
00307a38  ldr        r3, [sp, #0x18]
00307a3a  ldr        r0, [sp, #8]
00307a3c  bl         #0x3077a6
00307a40  bl         #0x3077de
00307a44  ldr        r0, [pc, #0x130]
00307a46  ldr        r0, [r0, #0xc]
00307a48  bic        r0, r0, #0x10
00307a4c  ldr        r1, [pc, #0x128]
00307a4e  str        r0, [r1, #0xc]
00307a50  mov        r0, r1
00307a52  ldr        r0, [r0, #0xc]
00307a54  orr        r0, r0, #0x20
00307a58  str        r0, [r1, #0xc]
00307a5a  movs       r1, #0
00307a5c  ldrd       r2, r3, [sp, #0x14]
00307a60  ldr        r0, [sp, #4]
00307a62  bl         #0x3077a6
00307a66  bl         #0x3077de
00307a6a  ldr        r0, [pc, #0x10c]
00307a6c  ldr        r0, [r0, #0xc]
00307a6e  bic        r0, r0, #0x20
00307a72  ldr        r1, [pc, #0x104]
00307a74  str        r0, [r1, #0xc]
00307a76  b          #0x307a8c
00307a78  ldr        r0, [pc, #0xfc]
00307a7a  ldr.w      sl, [r0, #0xc]
00307a7e  movs       r0, #1
00307a80  and.w      fp, r0, sl, lsr #31
00307a84  cmp.w      fp, #0
00307a88  beq        #0x307a8c
00307a8a  b          #0x307a8e
00307a8c  b          #0x307a78
00307a8e  nop        
00307a90  orr.w      r0, r8, r7, lsl #8
00307a94  str        r0, [sp, #0x18]
00307a96  mov        r2, r5
00307a98  movs       r0, #0
00307a9a  ldr        r3, [sp, #0x18]
00307a9c  ldr        r1, [sp, #8]
00307a9e  bl         #0x3077a6
00307aa2  bl         #0x3076da
00307aa6  ldr        r0, [pc, #0xd0]
00307aa8  ldr        r0, [r0, #0xc]
00307aaa  orr        r0, r0, #0x40
00307aae  ldr        r1, [pc, #0xc8]
00307ab0  str        r0, [r1, #0xc]
00307ab2  bl         #0x3077de
00307ab6  ldr        r0, [pc, #0xc0]
00307ab8  ldr        r0, [r0, #0xc]
00307aba  bic        r0, r0, #0x40
00307abe  ldr        r1, [pc, #0xb8]
00307ac0  str        r0, [r1, #0xc]
00307ac2  mov        r0, r1
00307ac4  ldr        r0, [r0, #0x10]
00307ac6  str        r0, [sp, #0xc]
00307ac8  ldr        r0, [sp, #0xc]
00307aca  ubfx       r0, r0, #0x10, #0xb
00307ace  str        r0, [sp, #0xc]
00307ad0  ldr        r0, [sp, #0xc]
00307ad2  lsls       r0, r0, #1
00307ad4  str        r0, [sp, #0x10]
00307ad6  orr.w      r0, r8, r7, lsl #8
00307ada  str        r0, [sp, #0x18]
00307adc  movs       r0, #0
00307ade  ldr        r3, [sp, #0x18]
00307ae0  ldr        r2, [sp, #0x10]
00307ae2  ldr        r1, [sp]
00307ae4  bl         #0x3077a6
00307ae8  bl         #0x3076da
00307aec  ldr        r0, [pc, #0x88]
00307aee  ldr        r0, [r0, #0xc]
00307af0  orr        r0, r0, #0x80
00307af4  ldr        r1, [pc, #0x80]
00307af6  str        r0, [r1, #0xc]
00307af8  bl         #0x3077de
00307afc  ldr        r0, [pc, #0x78]
00307afe  ldr        r0, [r0, #0xc]
00307b00  bic        r0, r0, #0x80
00307b04  ldr        r1, [pc, #0x70]
00307b06  str        r0, [r1, #0xc]
00307b08  b          #0x307b2e
00307b0a  ldr        r0, [pc, #0x6c]
00307b0c  ldr.w      sl, [r0]
00307b10  movs       r0, #1
00307b12  and.w      fp, r0, sl, lsr #31
00307b16  cmp.w      fp, #0
00307b1a  beq        #0x307b2e
00307b1c  movs       r0, #0
00307b1e  ldr        r1, [pc, #0x58]
00307b20  str        r0, [r1, #0xc]
00307b22  mov        r0, r1
00307b24  ldr        r0, [r0]
00307b26  orr        r0, r0, #0x80000000
00307b2a  str        r0, [r1]
00307b2c  b          #0x307b30
00307b2e  b          #0x307b0a
00307b30  nop        
00307b32  bl         #0x307816
00307b36  nop        
00307b38  b          #0x3079a8
00307b3a  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00307b3e  sub        sp, #0x1c
00307b40  mov        r4, r0
00307b42  cbnz       r4, #0x307b4a
00307b44  add        sp, #0x1c
00307b46  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00307b4a  ldr.w      r8, [r4, #0xc]
00307b4e  ldr        r5, [r4, #0x10]
00307b50  ldr        r0, [r4, #0x14]
00307b52  str        r0, [sp, #0x18]
00307b54  ldr        r0, [r4]
00307b56  str        r0, [sp, #8]
00307b58  ldr        r0, [r4, #4]
00307b5a  str        r0, [sp, #4]
00307b5c  ldr        r0, [r4, #8]
00307b5e  str        r0, [sp]
00307b60  ldr        r0, [pc, #0x28]
00307b62  subs       r0, r0, #5
00307b64  ldr        r1, [pc, #0x10]
00307b66  str        r0, [r1]
00307b68  mov.w      r0, #-0x20000000
00307b6c  orr.w      r0, r0, r8, lsl #16
00307b70  orr.w      r1, r0, r5, lsl #8
00307b74  ldr        r0, [sp, #0x18]
00307b76  b          #0x307b90
00307b78  movs       r0, r0
00307b7a  stm        r0!, {r5}
00307b7c  movs       r0, r0
00307b7e  stm        r0!, {r0, r1, r2}
00307b80  lsrs       r0, r1, #8
00307b82  stm        r0!, {r0, r1, r2}
00307b84  ldr        r4, [r1, #0x70]
00307b86  movs       r0, r6
00307b88  asrs       r0, r0, #0x20
00307b8a  .data      ; 00c0
00307b8c  movs       r7, r1
00307b8e  .data      ; 00c0
00307b90  orr.w      r0, r1, r0, lsl #1
00307b94  adds       r0, r0, #1
00307b96  ldr        r1, [pc, #0x124]
00307b98  str        r0, [r1, #8]
00307b9a  lsl.w      r0, r8, #2
00307b9e  str        r0, [sp, #0x14]
00307ba0  add.w      r0, r5, r5, lsl #2
00307ba4  lsl.w      sb, r0, #2
00307ba8  add.w      r0, r5, r5, lsl #1
00307bac  lsls       r0, r0, #3
00307bae  str        r0, [sp, #0x10]
00307bb0  ldr        r0, [sp, #0x10]
00307bb2  add        r0, sb
00307bb4  str        r0, [sp, #0x10]
00307bb6  movs       r6, #0
00307bb8  movs       r7, #0x1d
00307bba  mov        r0, r1
00307bbc  ldr        r0, [r0, #8]
00307bbe  orr        r0, r0, #4
00307bc2  str        r0, [r1, #8]
00307bc4  orr.w      r0, r6, r7, lsl #8
00307bc8  str        r0, [sp, #0xc]
00307bca  movs       r1, #0
00307bcc  ldrd       r3, r2, [sp, #0xc]
00307bd0  ldr        r0, [sp, #8]
00307bd2  bl         #0x3077a6
00307bd6  bl         #0x3077de
00307bda  ldr        r0, [pc, #0xe0]
00307bdc  ldr        r0, [r0, #8]
00307bde  bic        r0, r0, #4
00307be2  ldr        r1, [pc, #0xd8]
00307be4  str        r0, [r1, #8]
00307be6  mov        r0, r1
00307be8  ldr        r0, [r0, #8]
00307bea  orr        r0, r0, #8
00307bee  str        r0, [r1, #8]
00307bf0  movs       r1, #0
00307bf2  ldr        r3, [sp, #0xc]
00307bf4  ldr        r2, [sp, #0x14]
00307bf6  ldr        r0, [sp]
00307bf8  bl         #0x3077a6
00307bfc  bl         #0x3077de
00307c00  ldr        r0, [pc, #0xb8]
00307c02  ldr        r0, [r0, #8]
00307c04  bic        r0, r0, #8
00307c08  ldr        r1, [pc, #0xb0]
00307c0a  str        r0, [r1, #8]
00307c0c  b          #0x307c22
00307c0e  ldr        r0, [pc, #0xac]
00307c10  ldr.w      sl, [r0, #8]
00307c14  movs       r0, #1
00307c16  and.w      fp, r0, sl, lsr #31
00307c1a  cmp.w      fp, #0
00307c1e  beq        #0x307c22
00307c20  b          #0x307c24
00307c22  b          #0x307c0e
00307c24  nop        
00307c26  orr.w      r0, r7, r6, lsl #8
00307c2a  str        r0, [sp, #0xc]
00307c2c  mov        r2, sb
00307c2e  movs       r0, #0
00307c30  ldr        r3, [sp, #0xc]
00307c32  ldr        r1, [sp, #4]
00307c34  bl         #0x3077a6
00307c38  bl         #0x3076da
00307c3c  ldr        r0, [pc, #0x7c]
00307c3e  ldr        r0, [r0, #8]
00307c40  orr        r0, r0, #0x10
00307c44  ldr        r1, [pc, #0x74]
00307c46  str        r0, [r1, #8]
00307c48  bl         #0x3077de
00307c4c  ldr        r0, [pc, #0x6c]
00307c4e  ldr        r0, [r0, #8]
00307c50  bic        r0, r0, #0x10
00307c54  ldr        r1, [pc, #0x64]
00307c56  str        r0, [r1, #8]
00307c58  orr.w      r0, r7, r6, lsl #8
00307c5c  str        r0, [sp, #0xc]
00307c5e  movs       r0, #0
00307c60  ldr        r3, [sp, #0xc]
00307c62  ldr        r2, [sp, #0x14]
00307c64  ldr        r1, [sp]
00307c66  bl         #0x3077a6
00307c6a  bl         #0x3076da
00307c6e  ldr        r0, [pc, #0x4c]
00307c70  ldr        r0, [r0, #8]
00307c72  orr        r0, r0, #0x20
00307c76  ldr        r1, [pc, #0x44]
00307c78  str        r0, [r1, #8]
00307c7a  bl         #0x3077de
00307c7e  ldr        r0, [pc, #0x3c]
00307c80  ldr        r0, [r0, #8]
00307c82  bic        r0, r0, #0x20
00307c86  ldr        r1, [pc, #0x34]
00307c88  str        r0, [r1, #8]
00307c8a  b          #0x307cb0
00307c8c  ldr        r0, [pc, #0x2c]
00307c8e  ldr.w      sl, [r0]
00307c92  movs       r0, #1
00307c94  and.w      fp, r0, sl, lsr #31
00307c98  cmp.w      fp, #0
00307c9c  beq        #0x307cb0
00307c9e  movs       r0, #0
00307ca0  ldr        r1, [pc, #0x18]
00307ca2  str        r0, [r1, #8]
00307ca4  mov        r0, r1
00307ca6  ldr        r0, [r0]
00307ca8  orr        r0, r0, #0x80000000
00307cac  str        r0, [r1]
00307cae  b          #0x307cb2
00307cb0  b          #0x307c8c
00307cb2  nop        
00307cb4  bl         #0x307816
00307cb8  nop        
00307cba  b          #0x307b44
00307cbc  movs       r0, r0
00307cbe  stm        r0!, {r5}
00307cc0  svc        #0xf
00307cc2  svc        #0xb
00307cc4  svc        #0x41
00307cc6  svc        #0x11
00307cc8  svc        #6
00307cca  svc        #2
00307ccc  svc        #0x41
00307cce  svc        #0x40
00307cd0  svc        #0x40
00307cd2  svc        #0x42
00307cd4  svc        #0x40
00307cd6  svc        #0x10
00307cd8  svc        #7
00307cda  svc        #9
00307cdc  svc        #0xa
00307cde  svc        #8
00307ce0  svc        #1
00307ce2  svc        #0x41
00307ce4  svc        #0x43
00307ce6  svc        #0x45
00307ce8  svc        #0
00307cea  movw       ip, #0x799
00307cee  movt       ip, #0xd88
00307cf2  bx         ip
00307cf4  lsls       r1, r4, #0x11
00307cf6  lsrs       r4, r0, #0x16
00307cf8  lsls       r1, r3, #0x12
00307cfa  lsrs       r4, r0, #0x16
00307cfc  lsls       r7, r5, #0x12
00307cfe  lsrs       r4, r0, #0x16
00307d00  lsls       r1, r4, #0x14
00307d02  lsrs       r4, r0, #0x16
00307d04  lsls       r1, r2, #0x10
00307d06  lsrs       r4, r0, #0x16
00307d08  lsls       r1, r0, #0x10
00307d0a  lsrs       r4, r0, #0x16
00307d0c  lsls       r7, r0, #0x1a
00307d0e  lsrs       r4, r0, #0x16
00307d10  lsrs       r1, r3, #3
00307d12  lsrs       r0, r0, #0x16
00307d14  lsrs       r7, r1, #8
00307d16  lsrs       r0, r0, #0x16
00307d18  lsls       r1, r0, #0x14
00307d1a  lsrs       r0, r0, #0x16
00307d1c  lsls       r1, r0, #0x10
00307d1e  lsrs       r0, r0, #0x16
00307d20  lsls       r1, r6, #0x15
00307d22  lsrs       r4, r0, #0x16
00307d24  lsls       r1, r6, #0x17
00307d26  lsrs       r4, r0, #0x16
00307d28  strb       r1, [r5, #0xa]
00307d2a  movs       r0, r6
00307d2c  lsls       r7, r7, #0x17
00307d2e  lsrs       r4, r0, #0x16
00307d30  lsls       r5, r0, #3
00307d32  asrs       r4, r0, #0x16
00307d34  lsls       r5, r6, #0xb
00307d36  asrs       r4, r0, #0x16
00307d38  lsls       r3, r4, #1
00307d3a  asrs       r4, r0, #0x16
00307d3c  lsrs       r7, r1, #5
00307d3e  lsrs       r2, r0, #0x16
00307d40  lsrs       r5, r3, #3
00307d42  lsrs       r2, r0, #0x16
00307d44  lsls       r1, r0, #0x10
00307d46  lsrs       r2, r0, #0x16
00307d48  strb       r3, [r5, #0x16]
00307d4a  movs       r0, r6
00307d4c  strb       r7, [r3, #0x18]
00307d4e  movs       r0, r6
00307d50  lsls       r5, r6, #5
00307d52  asrs       r2, r0, #0x16
00307d54  lsls       r7, r0, #6
00307d56  asrs       r2, r0, #0x16
00307d58  lsls       r5, r1, #6
00307d5a  asrs       r2, r0, #0x16
00307d5c  lsls       r3, r2, #6
00307d5e  asrs       r2, r0, #0x16
00307d60  ldrb       r7, [r5, #2]
00307d62  movs       r0, r6
00307d64  ldrb       r3, [r7, #3]
00307d66  movs       r0, r6
00307d68  ldrb       r7, [r5, #4]
00307d6a  movs       r0, r6
00307d6c  ldrb       r3, [r4, #5]
00307d6e  movs       r0, r6
00307d70  ldrb       r1, [r1, #5]
00307d72  movs       r0, r6
00307d74  ldrb       r5, [r7, #5]
00307d76  movs       r0, r6
00307d78  ldrb       r7, [r2, #6]
00307d7a  movs       r0, r6
00307d7c  ldrb       r3, [r7, #0xc]
00307d7e  movs       r0, r6
00307d80  lsls       r7, r6, #0x14
00307d82  lsrs       r4, r0, #0x16
00307d84  lsls       r7, r4, #0x13
00307d86  lsrs       r4, r0, #0x16
00307d88  lsls       r7, r7, #0x12
00307d8a  lsrs       r6, r2, #0x16
00307d8c  lsls       r3, r4, #0x13
00307d8e  lsrs       r6, r2, #0x16
00307d90  lsls       r7, r5, #0x10
00307d92  lsrs       r6, r0, #0x16
