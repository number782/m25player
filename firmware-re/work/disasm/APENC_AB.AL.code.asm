; APENC_AB.AL  code seg file=0x1000..0x2a14 runtime=0x108000..0x109a14 mode=arm32 insns=2211 skipped=0
00108000  svc        #0xf
00108002  svc        #0xb
00108004  svc        #0x41
00108006  svc        #0x11
00108008  svc        #6
0010800a  svc        #2
0010800c  svc        #0x41
0010800e  svc        #0x40
00108010  svc        #0x40
00108012  svc        #0x42
00108014  svc        #0x40
00108016  svc        #0x10
00108018  svc        #7
0010801a  svc        #9
0010801c  svc        #0xa
0010801e  svc        #8
00108020  svc        #1
00108022  svc        #0x41
00108024  svc        #0x43
00108026  svc        #0x45
00108028  svc        #0
0010802a  movs       r0, r0
0010802c  push       {r4, r5, r7, lr}
0010802e  mov        r5, r0
00108030  movw       r0, #0xd92c
00108034  movt       r0, #0x10
00108038  ldr        r4, [r0]
0010803a  cbz        r4, #0x108050
0010803c  mov        r0, r4
0010803e  movs       r1, #0
00108040  movs       r2, #0x60
00108042  movs       r3, #1
00108044  bl         #0x108016
00108048  mov        r0, r5
0010804a  bl         #0x1098a2
0010804e  str        r0, [r4, #4]
00108050  mov        r0, r4
00108052  pop        {r4, r5, r7, pc}
00108054  cmp        r1, #0
00108056  ite        ne
00108058  udivne     r0, r0, r1
0010805c  mvneq      r0, #0x80000000
00108060  bx         lr
00108062  movs       r3, #0
00108064  cmp        r0, #0
00108066  str        r3, [r2]
00108068  beq        #0x1080ce
0010806a  push       {r4, lr}
0010806c  cmp.w      r0, #0x40000000
00108070  bls        #0x108078
00108072  lsrs       r0, r0, #1
00108074  movs       r4, #1
00108076  b          #0x10808e
00108078  movs       r4, #0
0010807a  cmp.w      r4, r0, lsr #29
0010807e  bne        #0x10808e
00108080  movs       r4, #0
00108082  nop        
00108084  lsls       r0, r0, #1
00108086  subs       r4, #1
00108088  cmp.w      r0, #0x20000000
0010808c  blo        #0x108084
0010808e  movs       r3, #0
00108090  cmp.w      r3, r1, lsr #14
00108094  bne        #0x1080a4
00108096  nop        
00108098  lsls       r1, r1, #1
0010809a  adds       r4, #1
0010809c  cmp.w      r1, #0x4000
001080a0  blo        #0x108098
001080a2  b          #0x1080c4
001080a4  mov.w      ip, #0
001080a8  cmp.w      r1, #0x8000
001080ac  bls        #0x1080c0
001080ae  mov        lr, r1
001080b0  lsr.w      r1, lr, #1
001080b4  cmp.w      lr, #0x10001
001080b8  add.w      ip, ip, #1
001080bc  mov        lr, r1
001080be  bhi        #0x1080b0
001080c0  sub.w      r4, r4, ip
001080c4  udiv       r3, r0, r1
001080c8  str        r4, [r2]
001080ca  pop.w      {r4, lr}
001080ce  mov        r0, r3
001080d0  bx         lr
001080d2  movs       r2, #0
001080d4  cmp.w      r2, r1, lsr #14
001080d8  bne        #0x1080ee
001080da  movs       r2, #0
001080dc  lsls       r1, r1, #1
001080de  adds       r2, #1
001080e0  cmp.w      r1, #0x4000
001080e4  blo        #0x1080dc
001080e6  udiv       r0, r0, r1
001080ea  lsls       r0, r2
001080ec  bx         lr
001080ee  movs       r2, #0
001080f0  cmp.w      r1, #0x8000
001080f4  bls        #0x108106
001080f6  mov        r3, r1
001080f8  lsrs       r1, r3, #1
001080fa  cmp.w      r3, #0x10001
001080fe  add.w      r2, r2, #1
00108102  mov        r3, r1
00108104  bhi        #0x1080f8
00108106  udiv       r0, r0, r1
0010810a  lsrs       r0, r2
0010810c  bx         lr
0010810e  movs       r0, r0
00108110  movs       r1, #0
00108112  strb       r1, [r0, #4]
00108114  movw       r1, #0x3132
00108118  movt       r1, #0x5835
0010811c  str        r1, [r0]
0010811e  bx         lr
00108120  push       {r4, r5, r7, lr}
00108122  sub        sp, #8
00108124  ldrd       r5, r4, [r0]
00108128  mov        r0, sp
0010812a  movs       r1, #0
0010812c  movs       r2, #0
0010812e  movs       r3, #0x43
00108130  bl         #0x108000
00108134  add        r0, sp, #4
00108136  movs       r1, #0
00108138  movs       r2, #0
0010813a  movs       r3, #0x51
0010813c  bl         #0x108000
00108140  ldr        r1, [sp, #4]
00108142  cmp        r1, #5
00108144  bhi.w      #0x1081ce
00108148  tbb        [pc, r1]
0010814c  lsrs       r3, r0, #0x18
0010814e  asrs       r6, r2
00108150  movs       r5, #0x41
00108152  cmp        r5, #5
00108154  bhi        #0x1081ca
00108156  movs       r0, #0
00108158  tbb        [pc, r5]
0010815c  movs       r5, #0x39
0010815e  adds       r7, #0x39
00108160  lsls       r1, r7, #0xc
00108162  subs.w     r0, r4, #0x10
00108166  b          #0x10818e
00108168  cmp        r5, #5
0010816a  bhi        #0x1081ca
0010816c  movs       r0, #0
0010816e  tbb        [pc, r5]
00108172  subs       r6, r5, r0
00108174  cmp        r4, #0x2c
00108176  movs       r0, #0x2e
00108178  cmp        r5, #5
0010817a  bhi        #0x1081ca
0010817c  movs       r0, #0
0010817e  tbb        [pc, r5]
00108182  asrs       r6, r4, #8
00108184  movs       r4, #0x26
00108186  lsls       r6, r4, #0xc
00108188  orr        r0, r4, #1
0010818c  subs       r0, #9
0010818e  it         ne
00108190  movne.w    r0, #-1
00108194  b          #0x1081ce
00108196  cmp        r5, #5
00108198  bhi        #0x1081ca
0010819a  movs       r0, #0
0010819c  tbb        [pc, r5]
001081a0  lsls       r7, r2, #0xc
001081a2  asrs       r5, r2, #0x14
001081a4  lsrs       r7, r2, #4
001081a6  movs       r0, #0
001081a8  cmp        r4, #1
001081aa  it         hi
001081ac  movhi.w    r0, #-1
001081b0  b          #0x1081ce
001081b2  cmp        r4, #0x10
001081b4  bhi        #0x1081ca
001081b6  movs       r0, #1
001081b8  movw       r1, #0x300
001081bc  lsls       r0, r4
001081be  movt       r1, #1
001081c2  tst        r0, r1
001081c4  beq        #0x1081ca
001081c6  movs       r0, #0
001081c8  b          #0x1081ce
001081ca  mov.w      r0, #-1
001081ce  add        sp, #8
001081d0  pop        {r4, r5, r7, pc}
001081d2  movw       r0, #0xbf6c
001081d6  movt       r0, #0x10
001081da  ldr        r1, [r0, #4]
001081dc  movw       r0, #0x2af8
001081e0  cmp        r1, r0
001081e2  bge        #0x1081ee
001081e4  movw       ip, #0xb07c
001081e8  movt       ip, #0x10
001081ec  b          #0x108270
001081ee  movw       r0, #0x2ee0
001081f2  cmp        r1, r0
001081f4  bge        #0x108200
001081f6  movw       ip, #0xb2dc
001081fa  movt       ip, #0x10
001081fe  b          #0x108270
00108200  cmp.w      r1, #0x3e80
00108204  bge        #0x108210
00108206  movw       ip, #0xbcbc
0010820a  movt       ip, #0x10
0010820e  b          #0x108270
00108210  movw       r0, #0x55f0
00108214  cmp        r1, r0
00108216  bge        #0x108222
00108218  movw       ip, #0xbd1c
0010821c  movt       ip, #0x10
00108220  b          #0x108270
00108222  movw       r0, #0x5dc0
00108226  cmp        r1, r0
00108228  bge        #0x108234
0010822a  movw       ip, #0xbd7c
0010822e  movt       ip, #0x10
00108232  b          #0x108270
00108234  cmp.w      r1, #0x7d00
00108238  bge        #0x108244
0010823a  movw       ip, #0xbddc
0010823e  movt       ip, #0x10
00108242  b          #0x108270
00108244  movw       r0, #0xabe0
00108248  cmp        r1, r0
0010824a  bge        #0x108256
0010824c  movw       ip, #0xbe3c
00108250  movt       ip, #0x10
00108254  b          #0x108270
00108256  movw       ip, #0xbefc
0010825a  movw       r3, #0xbe9c
0010825e  movw       r2, #0xbb80
00108262  movt       ip, #0x10
00108266  movt       r3, #0x10
0010826a  cmp        r1, r2
0010826c  it         lt
0010826e  movlt      ip, r3
00108270  push       {r7, lr}
00108272  movw       r1, #0xd944
00108276  movw       r2, #0xbb3c
0010827a  movw       lr, #0xcc94
0010827e  movt       r1, #0x10
00108282  movt       r2, #0x10
00108286  movt       lr, #0x10
0010828a  ldr        r1, [r1]
0010828c  add.w      r1, r2, r1, lsl #2
00108290  movs       r2, #0
00108292  ldr.w      r1, [r1, #0xc0]
00108296  nop        
00108298  ldr.w      r0, [ip, r2, lsl #2]
0010829c  smull      r0, r3, r0, r1
001082a0  lsrs       r0, r0, #0x10
001082a2  orr.w      r0, r0, r3, lsl #16
001082a6  str.w      r0, [lr, r2, lsl #2]
001082aa  adds       r2, #1
001082ac  cmp        r2, #0x18
001082ae  bne        #0x108298
001082b0  pop        {r7, pc}
001082b2  push       {r4, r5, r6, r7, lr}
001082b4  sub        sp, #0xc
001082b6  movw       r6, #0xd92c
001082ba  movw       r1, #0xc05c
001082be  movw       r7, #0xd930
001082c2  mov        r4, r0
001082c4  ldr        r0, [r0, #4]
001082c6  add        r2, sp, #4
001082c8  movt       r6, #0x10
001082cc  movt       r1, #0x10
001082d0  movt       r7, #0x10
001082d4  str        r1, [r6]
001082d6  movw       r1, #0xc0bc
001082da  movt       r1, #0x10
001082de  str        r1, [r7]
001082e0  movw       r1, #0xbf6c
001082e4  movt       r1, #0x10
001082e8  str        r0, [r1, #4]
001082ea  str        r1, [sp, #4]
001082ec  movs       r0, #0
001082ee  movs       r1, #0
001082f0  bl         #0x108fa0
001082f4  cbnz       r0, #0x10832c
001082f6  ldr        r5, [sp, #8]
001082f8  movs       r1, #4
001082fa  movs       r2, #1
001082fc  mov        r0, r5
001082fe  bl         #0x108fa0
00108302  movw       r0, #0xd934
00108306  add        r2, sp, #4
00108308  movs       r1, #0
0010830a  movt       r0, #0x10
0010830e  str        r5, [r0]
00108310  movw       r0, #0xccf8
00108314  movt       r0, #0x10
00108318  str        r0, [r6]
0010831a  movw       r0, #0xcd58
0010831e  movt       r0, #0x10
00108322  str        r0, [r7]
00108324  movs       r0, #0
00108326  bl         #0x108fa0
0010832a  cbz        r0, #0x108334
0010832c  mov.w      r0, #-1
00108330  add        sp, #0xc
00108332  pop        {r4, r5, r6, r7, pc}
00108334  ldr        r5, [sp, #8]
00108336  movs       r1, #4
00108338  movs       r2, #1
0010833a  mov        r0, r5
0010833c  bl         #0x108fa0
00108340  movw       r0, #0xd93c
00108344  movw       r2, #0xd948
00108348  movt       r0, #0x10
0010834c  movt       r2, #0x10
00108350  str        r5, [r0]
00108352  ldr        r0, [r4, #0x1c]
00108354  ldr        r1, [r0, #0x3c]
00108356  ubfx       r0, r1, #8, #8
0010835a  str        r0, [r2]
0010835c  movw       r0, #0xd944
00108360  sxtb       r2, r1
00108362  movt       r0, #0x10
00108366  str        r2, [r0]
00108368  mov.w      r2, #0x30000000
0010836c  add.w      r1, r2, r1, lsl #24
00108370  cmp.w      r1, #0x5f000000
00108374  itt        hi
00108376  movhi      r1, #0
00108378  strhi      r1, [r0]
0010837a  bl         #0x1081d2
0010837e  movs       r0, #0
00108380  b          #0x108330
00108382  push       {r4, r5, r6, r7, lr}
00108384  sub        sp, #0xc
00108386  mov        r4, r2
00108388  mov        r5, r0
0010838a  movs       r6, #0
0010838c  cbz        r1, #0x1083b0
0010838e  cmp        r1, #4
00108390  beq        #0x1083ec
00108392  cmp        r1, #6
00108394  bne        #0x108482
00108396  add.w      r0, r4, #0x24
0010839a  movs       r1, #0
0010839c  movs       r2, #0x1c
0010839e  movs       r3, #1
001083a0  movs       r6, #0
001083a2  bl         #0x108016
001083a6  movw       r0, #0x2018
001083aa  str        r6, [r4, #0x30]
001083ac  str        r0, [r4, #0x24]
001083ae  b          #0x108482
001083b0  movw       r0, #0xd93c
001083b4  movw       r7, #0xd934
001083b8  movs       r1, #0
001083ba  movs       r2, #8
001083bc  movs       r3, #1
001083be  movt       r0, #0x10
001083c2  movt       r7, #0x10
001083c6  str        r6, [r0]
001083c8  str        r6, [r7]
001083ca  mov        r6, sp
001083cc  mov        r0, r6
001083ce  bl         #0x108016
001083d2  movs       r0, #0x10
001083d4  str        r0, [sp, #4]
001083d6  movs       r0, #5
001083d8  str        r0, [sp]
001083da  mov        r0, r6
001083dc  bl         #0x108120
001083e0  cbz        r0, #0x108440
001083e2  movs       r0, #0
001083e4  mov.w      r6, #-1
001083e8  str        r0, [r5]
001083ea  b          #0x108482
001083ec  cmp        r5, #0
001083ee  beq        #0x108480
001083f0  movw       r0, #0xd948
001083f4  movt       r0, #0x10
001083f8  ldr        r0, [r0]
001083fa  cmp        r0, #0
001083fc  beq        #0x108480
001083fe  ldr        r0, [r4]
00108400  movs       r5, #0
00108402  mov        r2, sp
00108404  movs       r1, #6
00108406  str        r0, [sp]
00108408  ldrsh.w    r0, [r4, #0xa]
0010840c  strd       r5, r0, [sp, #4]
00108410  movw       r0, #0xd934
00108414  movt       r0, #0x10
00108418  bl         #0x108fbc
0010841c  ldrh       r0, [r4, #8]
0010841e  cmp        r0, #2
00108420  bne        #0x108480
00108422  ldr        r0, [r4, #4]
00108424  mov        r2, sp
00108426  movs       r1, #6
00108428  str        r0, [sp]
0010842a  ldrsh.w    r0, [r4, #0xa]
0010842e  strd       r5, r0, [sp, #4]
00108432  movw       r0, #0xd93c
00108436  movt       r0, #0x10
0010843a  bl         #0x108fbc
0010843e  b          #0x108480
00108440  ldr        r0, [r4, #0x24]
00108442  movw       r1, #0x2018
00108446  cmp        r0, r1
00108448  bge        #0x108450
0010844a  mvn        r6, #1
0010844e  b          #0x108482
00108450  ldr        r0, [r4, #0x40]
00108452  adds       r0, #3
00108454  asrs       r1, r0, #0x1f
00108456  add.w      r0, r0, r1, lsr #30
0010845a  movw       r1, #0xccf4
0010845e  bic        r0, r0, #3
00108462  movt       r1, #0x10
00108466  str        r0, [r1]
00108468  movw       r1, #0xcc90
0010846c  add.w      r0, r0, #0x800
00108470  movt       r1, #0x10
00108474  str        r0, [r1]
00108476  mov        r0, r4
00108478  bl         #0x1082b2
0010847c  ldr        r0, [r7]
0010847e  str        r0, [r5]
00108480  movs       r6, #0
00108482  mov        r0, r6
00108484  add        sp, #0xc
00108486  pop        {r4, r5, r6, r7, pc}
00108488  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010848c  sub        sp, #0x28
0010848e  movs       r1, #0
00108490  movs       r7, #0
00108492  str        r0, [sp]
00108494  cbz        r7, #0x1084d4
00108496  movs       r0, #0x80
00108498  movs       r3, #0
0010849a  mov        r2, r7
0010849c  lsls       r6, r2, #0x1f
0010849e  it         ne
001084a0  addne      r3, r0
001084a2  asrs       r0, r0, #1
001084a4  asrs       r6, r2, #1
001084a6  cmp.w      r1, r2, asr #1
001084aa  mov        r2, r6
001084ac  bne        #0x10849c
001084ae  cmp        r3, r7
001084b0  ble        #0x1084d4
001084b2  ldr        r0, [sp]
001084b4  ldr.w      r5, [r0, r3, lsl #3]
001084b8  add.w      r2, r0, r3, lsl #3
001084bc  ldr.w      ip, [r0, r7, lsl #3]
001084c0  ldr        r6, [r2, #4]
001084c2  str.w      r5, [r0, r7, lsl #3]
001084c6  add.w      r5, r0, r7, lsl #3
001084ca  ldr        r4, [r5, #4]
001084cc  str        r6, [r5, #4]
001084ce  str.w      ip, [r0, r3, lsl #3]
001084d2  str        r4, [r2, #4]
001084d4  adds       r7, #1
001084d6  cmp.w      r7, #0x100
001084da  bne        #0x108494
001084dc  movw       r0, #0xb33c
001084e0  movs       r1, #0x80
001084e2  mov.w      ip, #1
001084e6  movs       r2, #2
001084e8  movs       r3, #0
001084ea  movt       r0, #0x10
001084ee  adds       r0, #4
001084f0  str        r0, [sp, #0x10]
001084f2  nop        
001084f4  cmp        r1, #0
001084f6  ble        #0x10859c
001084f8  lsls       r0, r2, #3
001084fa  str        r2, [sp, #0xc]
001084fc  ldr        r2, [sp]
001084fe  lsl.w      r4, ip, #3
00108502  lsls       r7, r1, #4
00108504  str        r3, [sp, #8]
00108506  str        r1, [sp, #0x18]
00108508  str        r0, [sp, #0x14]
0010850a  lsl.w      r0, ip, #1
0010850e  str        r0, [sp, #4]
00108510  movs       r0, #0
00108512  strd       r2, r4, [sp, #0x20]
00108516  nop        
00108518  cmp.w      ip, #1
0010851c  str        r0, [sp, #0x1c]
0010851e  blt        #0x108580
00108520  ldr        r3, [sp, #0x20]
00108522  ldr.w      sb, [sp, #0x10]
00108526  mov        r2, ip
00108528  add.w      sl, r3, r4
0010852c  ldr.w      r0, [r3, ip, lsl #3]
00108530  ldr.w      lr, [sb]
00108534  mov        r1, ip
00108536  ldr        ip, [sb, #-0x4]
0010853a  add        sb, r7
0010853c  subs       r2, #1
0010853e  ldr.w      fp, [sl, #4]
00108542  ldrd       r6, r4, [r3]
00108546  smmul      r8, r0, lr
0010854a  smmul      r0, r0, ip
0010854e  smmla      r5, ip, fp, r8
00108552  mov        ip, r1
00108554  smmul      r1, fp, lr
00108558  sub.w      r0, r0, r1
0010855c  add.w      r8, r5, r4, asr #1
00108560  add.w      r1, r0, r6, asr #1
00108564  rsb        r0, r0, r6, asr #1
00108568  strd       r1, r8, [r3]
0010856c  str.w      r0, [r3, ip, lsl #3]
00108570  rsb        r0, r5, r4, asr #1
00108574  add.w      r3, r3, #8
00108578  ldr        r4, [sp, #0x24]
0010857a  str.w      r0, [sl, #4]
0010857e  bne        #0x108528
00108580  ldr        r0, [sp, #0x14]
00108582  ldr        r1, [sp, #0x20]
00108584  add        r1, r0
00108586  ldr        r0, [sp, #0x1c]
00108588  str        r1, [sp, #0x20]
0010858a  ldr        r1, [sp, #0x18]
0010858c  adds       r0, #1
0010858e  cmp        r0, r1
00108590  bne        #0x108518
00108592  ldr        r2, [sp, #0xc]
00108594  ldrd       ip, r3, [sp, #4]
00108598  b          #0x1085a0
0010859a  nop        
0010859c  lsl.w      ip, ip, #1
001085a0  adds       r3, #1
001085a2  lsls       r2, r2, #1
001085a4  asrs       r1, r1, #1
001085a6  cmp        r3, #8
001085a8  itt        eq
001085aa  addeq      sp, #0x28
001085ac  popeq.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001085b0  b          #0x1084f4
001085b2  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001085b6  sub        sp, #0x24
001085b8  str        r1, [sp]
001085ba  mov        r8, r0
001085bc  bl         #0x108488
001085c0  movs       r0, #0
001085c2  str.w      r0, [r8, #0x804]
001085c6  ldrd       r1, r2, [r8]
001085ca  str.w      r0, [r8, #4]
001085ce  str.w      r8, [sp, #4]
001085d2  ldr.w      r3, [r8, #0x400]
001085d6  subs       r7, r1, r2
001085d8  asr.w      r3, r3, #1
001085dc  str.w      r3, [r8, #0x400]
001085e0  ldr.w      r3, [r8, #0x404]
001085e4  rsb.w      r3, r3, #0
001085e8  asr.w      r3, r3, #1
001085ec  str.w      r3, [r8, #0x404]
001085f0  asr.w      r3, r1, #0x1f
001085f4  sbc.w      r3, r3, r2, asr #31
001085f8  lsrs.w     r3, r3, #1
001085fc  rrx        r3, r7
00108600  str.w      r3, [r8, #0x800]
00108604  asrs       r3, r2, #0x1f
00108606  adds       r2, r2, r1
00108608  adc.w      r1, r3, r1, asr #31
0010860c  lsrs.w     r1, r1, #1
00108610  rrx        r1, r2
00108614  str.w      r1, [r8]
00108618  mov.w      r1, #0x7f8
0010861c  add.w      r2, r8, r1
00108620  str        r0, [sp, #0x20]
00108622  movw       r7, #0xb33c
00108626  ldr        r4, [r2, #4]
00108628  str        r2, [sp, #0x18]
0010862a  add.w      r2, r8, r0
0010862e  movt       r7, #0x10
00108632  ldrd       r5, r0, [r2, #8]
00108636  asrs       r3, r4, #0x1f
00108638  adds       r6, r4, r0
0010863a  adc.w      r3, r3, r0, asr #31
0010863e  asrs.w     lr, r3, #1
00108642  ldr        r3, [sp, #0x20]
00108644  str.w      lr, [sp, #0x1c]
00108648  rrx        r6, r6
0010864c  add        r3, r7
0010864e  ldrd       ip, sb, [r3, #8]
00108652  umull      r3, sl, r6, sb
00108656  asr.w      r3, sb, #0x1f
0010865a  str        r3, [sp, #0x10]
0010865c  mla        r3, r6, r3, sl
00108660  ldr.w      sl, [r8, r1]
00108664  mla        r3, lr, sb, r3
00108668  str        r3, [sp, #8]
0010866a  asr.w      r3, sl, #0x1f
0010866e  subs.w     lr, sl, r5
00108672  sbc.w      r7, r3, r5, asr #31
00108676  str        r3, [sp, #0xc]
00108678  asrs.w     fp, r7, #1
0010867c  rrx        r3, lr
00108680  umull      lr, r8, r3, ip
00108684  asr.w      lr, ip, #0x1f
00108688  mla        r7, r3, lr, r8
0010868c  mla        r8, fp, ip, r7
00108690  asrs       r7, r0, #0x1f
00108692  subs       r0, r0, r4
00108694  sbc.w      r4, r7, r4, asr #31
00108698  lsrs.w     r4, r4, #1
0010869c  rrx        r0, r0
001086a0  str        r0, [sp, #0x14]
001086a2  add.w      r4, r8, r0, asr #1
001086a6  ldr        r0, [sp, #8]
001086a8  add        r4, r0
001086aa  ldr        r0, [sp, #0x1c]
001086ac  str        r4, [r2, #0xc]
001086ae  umull      r4, r7, r6, ip
001086b2  mla        r7, r6, lr, r7
001086b6  mla        ip, r0, ip, r7
001086ba  umull      r4, r0, r3, sb
001086be  ldr        r7, [sp, #0xc]
001086c0  ldr        r4, [sp, #0x10]
001086c2  mla        r0, r3, r4, r0
001086c6  adds.w     r4, sl, r5
001086ca  adc.w      r5, r7, r5, asr #31
001086ce  mla        r0, fp, sb, r0
001086d2  lsrs.w     r5, r5, #1
001086d6  rrx        r8, r4
001086da  movw       r5, #0xb33c
001086de  rsb        r0, r0, r8, asr #1
001086e2  movt       r5, #0x10
001086e6  add        r0, ip
001086e8  ldr        r4, [r5, r1]
001086ea  str        r0, [r2, #8]
001086ec  adds       r0, r5, r1
001086ee  ldr        r0, [r0, #4]
001086f0  asr.w      sl, r4, #0x1f
001086f4  umull      r2, r7, r3, r0
001086f8  asr.w      sb, r0, #0x1f
001086fc  mla        r7, r3, sb, r7
00108700  mla        ip, fp, r0, r7
00108704  umull      r7, lr, r6, r4
00108708  ldr        r7, [sp, #0x1c]
0010870a  mla        r5, r6, sl, lr
0010870e  mla        r5, r7, r4, r5
00108712  add.w      r5, r5, r8, asr #1
00108716  ldr.w      r8, [sp, #4]
0010871a  add        r5, ip
0010871c  str.w      r5, [r8, r1]
00108720  umull      r5, r2, r6, r0
00108724  subs       r1, #8
00108726  mla        r2, r6, sb, r2
0010872a  mla        r0, r7, r0, r2
0010872e  umull      r2, r6, r3, r4
00108732  mla        r2, r3, sl, r6
00108736  ldr        r3, [sp, #0x14]
00108738  mla        r2, fp, r4, r2
0010873c  rsbs       r3, r3, #0
0010873e  rsb        r2, r2, r3, asr #1
00108742  add        r0, r2
00108744  ldr        r2, [sp, #0x18]
00108746  str        r0, [r2, #4]
00108748  ldr        r0, [sp, #0x20]
0010874a  adds       r0, #8
0010874c  cmp.w      r0, #0x3f8
00108750  bne.w      #0x10861c
00108754  movw       r0, #0xf7f8
00108758  ldr        r3, [sp]
0010875a  movt       r0, #0xffff
0010875e  nop        
00108760  add.w      r2, r8, r0
00108764  adds       r1, r3, r0
00108766  adds       r0, #4
00108768  ldr.w      r2, [r2, #0x808]
0010876c  str.w      r2, [r1, #0x808]
00108770  bne        #0x108760
00108772  add        sp, #0x24
00108774  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108778  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010877c  sub        sp, #0x14
0010877e  strd       r2, r1, [sp]
00108782  mov        r5, r0
00108784  ldr        r0, [r0]
00108786  ldr.w      r1, [r5, #0x800]
0010878a  subs       r2, r1, r0
0010878c  add        r0, r1
0010878e  mov.w      r1, #0x7f8
00108792  asrs       r2, r2, #1
00108794  asrs       r0, r0, #1
00108796  strd       r0, r2, [r5]
0010879a  movs       r0, #0
0010879c  movw       r2, #0xb33c
001087a0  adds       r7, r5, r0
001087a2  movt       r2, #0x10
001087a6  adds       r3, r2, r0
001087a8  adds       r0, #8
001087aa  ldrd       r6, r2, [r3, #8]
001087ae  cmp.w      r0, #0x3f8
001087b2  str        r2, [sp, #0xc]
001087b4  add.w      r2, r5, r1
001087b8  ldrd       r4, sl, [r7, #8]
001087bc  ldr.w      r8, [r5, r1]
001087c0  ldr.w      lr, [r2, #4]
001087c4  str        r2, [sp, #0x10]
001087c6  sub.w      sb, r4, r8
001087ca  sub.w      fp, lr, sl
001087ce  add.w      r3, sl, lr
001087d2  smmul      ip, r6, sb
001087d6  rsb.w      r3, r3, #0
001087da  rsb        r2, ip, fp, asr #1
001087de  ldr.w      ip, [sp, #0xc]
001087e2  smmul      fp, r3, r6
001087e6  add.w      r6, r8, r4
001087ea  smmla      r2, r3, ip, r2
001087ee  str        r2, [sp, #8]
001087f0  add.w      r2, fp, r6, asr #1
001087f4  smmla      r2, sb, ip, r2
001087f8  movw       ip, #0xb33c
001087fc  str        r2, [r7, #8]
001087fe  ldr        r2, [sp, #8]
00108800  movt       ip, #0x10
00108804  str        r2, [r7, #0xc]
00108806  ldr.w      r2, [ip, r1]
0010880a  smmul      r7, r2, r3
0010880e  add.w      r7, r7, r6, asr #1
00108812  sub.w      r6, r8, r4
00108816  add.w      r4, ip, r1
0010881a  ldr        r4, [r4, #4]
0010881c  smmul      r2, r2, r6
00108820  smmla      r7, r6, r4, r7
00108824  str        r7, [r5, r1]
00108826  sub.w      r7, sl, lr
0010882a  sub.w      r1, r1, #8
0010882e  rsb        r2, r2, r7, asr #1
00108832  smmla      r2, r3, r4, r2
00108836  ldr        r3, [sp, #0x10]
00108838  str        r2, [r3, #4]
0010883a  bne        #0x10879c
0010883c  mov        r0, r5
0010883e  bl         #0x108488
00108842  movs       r0, #1
00108844  ldr.w      r1, [r5, r0, lsl #2]
00108848  rsbs       r1, r1, #0
0010884a  str.w      r1, [r5, r0, lsl #2]
0010884e  adds       r0, #2
00108850  cmp.w      r0, #0x200
00108854  blo        #0x108844
00108856  ldr        r0, [sp]
00108858  ldr        r3, [sp, #4]
0010885a  movs       r1, #0
0010885c  adds       r0, #1
0010885e  nop        
00108860  ldr.w      r2, [r5, r1, lsl #2]
00108864  lsls       r2, r0
00108866  str.w      r2, [r3, r1, lsl #2]
0010886a  adds       r1, #1
0010886c  cmp.w      r1, #0x200
00108870  bne        #0x108860
00108872  add        sp, #0x14
00108874  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108878  push       {r7, lr}
0010887a  sub        sp, #8
0010887c  bl         #0x1085b2
00108880  add        sp, #8
00108882  pop        {r7, pc}
00108884  push       {r7, lr}
00108886  sub        sp, #8
00108888  movs       r2, #8
0010888a  bl         #0x108778
0010888e  add        sp, #8
00108890  pop        {r7, pc}
00108892  movs       r0, r0
00108894  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108898  sub        sp, #0x1c
0010889a  mov        r4, r0
0010889c  add.w      r0, r2, r2, lsr #31
001088a0  mov        r8, r2
001088a2  mov        r5, r1
001088a4  movs       r2, #0x61
001088a6  movw       ip, #0
001088aa  movw       lr, #0
001088ae  mov        r6, r3
001088b0  lsrs       r1, r0, #1
001088b2  sbfx       sl, r0, #1, #0x10
001088b6  movt       ip, #0x7fff
001088ba  movt       lr, #0xd159
001088be  smulbb     r1, r2, r1
001088c2  asrs       r7, r1, #2
001088c4  cmp.w      r1, #0x20000
001088c8  bge        #0x10890e
001088ca  mov.w      r0, #0x8000
001088ce  movw       r1, #0x2690
001088d2  movw       r2, #0xffff
001088d6  smlabb     r1, r1, r7, r0
001088da  bics       r1, r2
001088dc  add        r1, lr
001088de  smultb     r1, r1, r7
001088e2  add.w      r1, r0, r1, lsl #1
001088e6  bfc        r1, #0, #0x10
001088ea  sub.w      r1, r1, #0x150000
001088ee  smultb     r1, r1, r7
001088f2  add.w      r0, r0, r1, lsl #1
001088f6  mov.w      r1, #0x4000
001088fa  bfc        r0, #0, #0x10
001088fe  add        r0, ip
00108900  smlabt     r0, r7, r0, r1
00108904  sbfx       r0, r0, #0xf, #0x10
00108908  asr.w      sb, r0, #1
0010890c  b          #0x108986
0010890e  mov        r0, r7
00108910  bl         #0x108e14
00108914  movw       lr, #0
00108918  movw       ip, #0
0010891c  movw       sb, #0x6488
00108920  cmp        r0, #0x1c
00108922  movt       lr, #0xd159
00108926  movt       ip, #0x7fff
0010892a  bgt        #0x108986
0010892c  rsb.w      r1, r0, #0x1d
00108930  subs       r0, #0xe
00108932  movw       r2, #0x7fff
00108936  movw       r3, #0xffff
0010893a  lsr.w      r0, r7, r0
0010893e  lsl.w      r1, r2, r1
00108942  movw       r2, #0x2690
00108946  sxth       r0, r0
00108948  sdiv       r0, r1, r0
0010894c  mov.w      r1, #0x8000
00108950  smlabb     r2, r2, r0, r1
00108954  bics       r2, r3
00108956  add        r2, lr
00108958  smultb     r2, r2, r0
0010895c  add.w      r2, r1, r2, lsl #1
00108960  bfc        r2, #0, #0x10
00108964  sub.w      r2, r2, #0x150000
00108968  smultb     r2, r2, r0
0010896c  add.w      r1, r1, r2, lsl #1
00108970  mov.w      r2, #0x4000
00108974  bfc        r1, #0, #0x10
00108978  add        r1, ip
0010897a  smlabt     r0, r0, r1, r2
0010897e  sbfx       r0, r0, #0xf, #0x10
00108982  sub.w      sb, sb, r0, asr #1
00108986  mul        r0, sl, sl
0010898a  mov        r1, r0
0010898c  sbfx       r0, r0, #0xf, #0x10
00108990  bfc        r1, #0xf, #0x11
00108994  add.w      r0, r0, r0, lsl #2
00108998  add.w      r1, r1, r1, lsl #2
0010899c  lsls       r0, r0, #2
0010899e  lsls       r1, r1, #2
001089a0  add.w      r7, r0, r1, lsr #15
001089a4  cmp.w      r7, #0x8000
001089a8  bge        #0x1089ec
001089aa  mov.w      r0, #0x8000
001089ae  movw       r1, #0x2690
001089b2  movw       r2, #0xffff
001089b6  smlabb     r1, r1, r7, r0
001089ba  bics       r1, r2
001089bc  add        r1, lr
001089be  smultb     r1, r1, r7
001089c2  add.w      r1, r0, r1, lsl #1
001089c6  bfc        r1, #0, #0x10
001089ca  sub.w      r1, r1, #0x150000
001089ce  smultb     r1, r1, r7
001089d2  add.w      r0, r0, r1, lsl #1
001089d6  mov.w      r1, #0x4000
001089da  bfc        r0, #0, #0x10
001089de  add        r0, ip
001089e0  smlabt     r0, r7, r0, r1
001089e4  sbfx       r0, r0, #0xf, #0x10
001089e8  asrs       r1, r0, #1
001089ea  b          #0x108a64
001089ec  mov        r0, r7
001089ee  bl         #0x108e14
001089f2  movw       lr, #0
001089f6  movw       ip, #0
001089fa  movw       r1, #0x6488
001089fe  cmp        r0, #0x1c
00108a00  movt       lr, #0xd159
00108a04  movt       ip, #0x7fff
00108a08  bgt        #0x108a64
00108a0a  rsb.w      r2, r0, #0x1d
00108a0e  subs       r0, #0xe
00108a10  movw       r3, #0x7fff
00108a14  lsr.w      r0, r7, r0
00108a18  lsl.w      r2, r3, r2
00108a1c  movw       r3, #0x2690
00108a20  movw       r7, #0xffff
00108a24  sxth       r0, r0
00108a26  sdiv       r0, r2, r0
00108a2a  mov.w      r2, #0x8000
00108a2e  smlabb     r3, r3, r0, r2
00108a32  bics       r3, r7
00108a34  add        r3, lr
00108a36  smultb     r3, r3, r0
00108a3a  add.w      r3, r2, r3, lsl #1
00108a3e  bfc        r3, #0, #0x10
00108a42  sub.w      r3, r3, #0x150000
00108a46  smultb     r3, r3, r0
00108a4a  add.w      r2, r2, r3, lsl #1
00108a4e  mov.w      r3, #0x4000
00108a52  bfc        r2, #0, #0x10
00108a56  add        r2, ip
00108a58  smlabt     r0, r0, r2, r3
00108a5c  sbfx       r0, r0, #0xf, #0x10
00108a60  sub.w      r1, r1, r0, asr #1
00108a64  cmp        r6, #1
00108a66  str.w      r5, [r4, #0x600]
00108a6a  str.w      r6, [r4, #0x604]
00108a6e  blt.w      #0x108d34
00108a72  lsls       r0, r6, #0x10
00108a74  lsl.w      r2, r8, #0xf
00108a78  movw       r3, #0x68cd
00108a7c  mov.w      r7, #0x4000
00108a80  mov.w      r8, #0
00108a84  asrs       r0, r0, #0xf
00108a86  sdiv       r0, r2, r0
00108a8a  smulbb     r2, r3, sb
00108a8e  movw       r3, #0xd1b
00108a92  smlabb     r2, sl, r3, r2
00108a96  movw       r3, #0x11ec
00108a9a  smlabb     r3, r3, r1, r2
00108a9e  subs       r1, r5, #1
00108aa0  lsls       r2, r1, #0x10
00108aa2  str        r3, [sp, #0x14]
00108aa4  add.w      r2, r3, r2, asr #17
00108aa8  sdiv       r1, r2, r1
00108aac  mov.w      r2, #0x8000
00108ab0  str        r1, [sp, #4]
00108ab2  add.w      r1, r2, r1, lsl #1
00108ab6  asrs       r1, r1, #0x10
00108ab8  str        r1, [sp]
00108aba  subs       r1, r5, #2
00108abc  movs       r5, #0
00108abe  str        r1, [sp, #8]
00108ac0  mov        r1, r0
00108ac2  bfc        r1, #0xf, #0x11
00108ac6  str        r1, [sp, #0x10]
00108ac8  sbfx       r0, r0, #0xf, #0x10
00108acc  str        r6, [sp, #0x18]
00108ace  str        r0, [sp, #0xc]
00108ad0  ldr        r0, [sp, #0x10]
00108ad2  ldr        r1, [sp, #0xc]
00108ad4  smlabt     r0, r0, r5, r7
00108ad8  lsrs       r0, r0, #0xf
00108ada  smlatb     r0, r5, r1, r0
00108ade  movs       r1, #0x61
00108ae0  sxth.w     sb, r0
00108ae4  smulbb     r0, r1, r0
00108ae8  asrs       r6, r0, #2
00108aea  cmp.w      r0, #0x20000
00108aee  bge        #0x108b34
00108af0  mov.w      r1, #0x8000
00108af4  movw       r0, #0x2690
00108af8  movw       r2, #0xffff
00108afc  mov.w      sl, #0x4000
00108b00  smlabb     r0, r0, r6, r1
00108b04  bics       r0, r2
00108b06  add        r0, lr
00108b08  smultb     r0, r0, r6
00108b0c  add.w      r0, r1, r0, lsl #1
00108b10  bfc        r0, #0, #0x10
00108b14  sub.w      r0, r0, #0x150000
00108b18  smultb     r0, r0, r6
00108b1c  add.w      r0, r1, r0, lsl #1
00108b20  bfc        r0, #0, #0x10
00108b24  add        r0, ip
00108b26  smlabt     r0, r6, r0, r7
00108b2a  sbfx       r0, r0, #0xf, #0x10
00108b2e  asrs       r0, r0, #1
00108b30  b          #0x108bc6
00108b32  nop        
00108b34  mov        r0, r6
00108b36  bl         #0x108e14
00108b3a  cmp        r0, #0x1c
00108b3c  ble        #0x108b58
00108b3e  movw       ip, #0
00108b42  movw       lr, #0
00108b46  mov.w      sl, #0x4000
00108b4a  movw       r0, #0x6488
00108b4e  movt       ip, #0x7fff
00108b52  movt       lr, #0xd159
00108b56  b          #0x108bc6
00108b58  rsb.w      r1, r0, #0x1d
00108b5c  subs       r0, #0xe
00108b5e  movw       r2, #0x7fff
00108b62  movw       lr, #0
00108b66  movw       r3, #0xffff
00108b6a  movw       ip, #0
00108b6e  mov.w      sl, #0x4000
00108b72  lsr.w      r0, r6, r0
00108b76  lsl.w      r1, r2, r1
00108b7a  mov.w      r2, #0x8000
00108b7e  movt       lr, #0xd159
00108b82  movt       ip, #0x7fff
00108b86  sxth       r0, r0
00108b88  sdiv       r0, r1, r0
00108b8c  movw       r1, #0x2690
00108b90  smlabb     r1, r1, r0, r2
00108b94  bics       r1, r3
00108b96  add        r1, lr
00108b98  smultb     r1, r1, r0
00108b9c  add.w      r1, r2, r1, lsl #1
00108ba0  bfc        r1, #0, #0x10
00108ba4  sub.w      r1, r1, #0x150000
00108ba8  smultb     r1, r1, r0
00108bac  add.w      r1, r2, r1, lsl #1
00108bb0  bfc        r1, #0, #0x10
00108bb4  add        r1, ip
00108bb6  smlabt     r0, r0, r1, r7
00108bba  movw       r1, #0x6488
00108bbe  sbfx       r0, r0, #0xf, #0x10
00108bc2  sub.w      r0, r1, r0, asr #1
00108bc6  movw       r1, #0x68cd
00108bca  smulbb     fp, r1, r0
00108bce  mul        r0, sb, sb
00108bd2  mov        r1, r0
00108bd4  sbfx       r0, r0, #0xf, #0x10
00108bd8  bfc        r1, #0xf, #0x11
00108bdc  add.w      r0, r0, r0, lsl #2
00108be0  add.w      r1, r1, r1, lsl #2
00108be4  lsls       r0, r0, #2
00108be6  lsls       r1, r1, #2
00108be8  add.w      r6, r0, r1, lsr #15
00108bec  cmp.w      r6, #0x8000
00108bf0  bge        #0x108c30
00108bf2  mov.w      r1, #0x8000
00108bf6  movw       r0, #0x2690
00108bfa  movw       r2, #0xffff
00108bfe  smlabb     r0, r0, r6, r1
00108c02  bics       r0, r2
00108c04  add        r0, lr
00108c06  smultb     r0, r0, r6
00108c0a  add.w      r0, r1, r0, lsl #1
00108c0e  bfc        r0, #0, #0x10
00108c12  sub.w      r0, r0, #0x150000
00108c16  smultb     r0, r0, r6
00108c1a  add.w      r0, r1, r0, lsl #1
00108c1e  bfc        r0, #0, #0x10
00108c22  add        r0, ip
00108c24  smlabt     r0, r6, r0, sl
00108c28  sbfx       r0, r0, #0xf, #0x10
00108c2c  asrs       r0, r0, #1
00108c2e  b          #0x108cba
00108c30  mov        r0, r6
00108c32  bl         #0x108e14
00108c36  cmp        r0, #0x1c
00108c38  ble        #0x108c50
00108c3a  movw       ip, #0
00108c3e  movw       lr, #0
00108c42  movw       r0, #0x6488
00108c46  movt       ip, #0x7fff
00108c4a  movt       lr, #0xd159
00108c4e  b          #0x108cba
00108c50  rsb.w      r1, r0, #0x1d
00108c54  subs       r0, #0xe
00108c56  movw       r2, #0x7fff
00108c5a  movw       lr, #0
00108c5e  movw       r3, #0xffff
00108c62  movw       ip, #0
00108c66  lsr.w      r0, r6, r0
00108c6a  lsl.w      r1, r2, r1
00108c6e  mov.w      r2, #0x8000
00108c72  movt       lr, #0xd159
00108c76  movt       ip, #0x7fff
00108c7a  sxth       r0, r0
00108c7c  sdiv       r0, r1, r0
00108c80  movw       r1, #0x2690
00108c84  smlabb     r1, r1, r0, r2
00108c88  bics       r1, r3
00108c8a  add        r1, lr
00108c8c  smultb     r1, r1, r0
00108c90  add.w      r1, r2, r1, lsl #1
00108c94  bfc        r1, #0, #0x10
00108c98  sub.w      r1, r1, #0x150000
00108c9c  smultb     r1, r1, r0
00108ca0  add.w      r1, r2, r1, lsl #1
00108ca4  bfc        r1, #0, #0x10
00108ca8  add        r1, ip
00108caa  smlabt     r0, r0, r1, sl
00108cae  movw       r1, #0x6488
00108cb2  sbfx       r0, r0, #0xf, #0x10
00108cb6  sub.w      r0, r1, r0, asr #1
00108cba  movw       r1, #0xd1b
00108cbe  movw       r2, #0x11ec
00108cc2  mov.w      r7, #0x4000
00108cc6  smlabb     r1, sb, r1, fp
00108cca  smlabb     r1, r2, r0, r1
00108cce  ldr        r0, [sp, #0x14]
00108cd0  ldr        r2, [sp, #0x18]
00108cd2  cmp        r1, r0
00108cd4  bgt        #0x108d1a
00108cd6  ldr        r6, [sp, #4]
00108cd8  ldr        r3, [sp, #8]
00108cda  sdiv       r0, r1, r6
00108cde  cmp        r0, r3
00108ce0  ble        #0x108cec
00108ce2  movw       r1, #0x7fff
00108ce6  mov        r0, r3
00108ce8  b          #0x108cf6
00108cea  nop        
00108cec  ldr        r3, [sp]
00108cee  mls        r1, r0, r6, r1
00108cf2  sdiv       r1, r1, r3
00108cf6  strh.w     r0, [r4, r8, lsl #1]
00108cfa  add.w      r0, r4, r8, lsl #1
00108cfe  add.w      r8, r8, #1
00108d02  movw       r3, #0x7fff
00108d06  add.w      r5, r5, #0x10000
00108d0a  strh.w     r1, [r0, #0x400]
00108d0e  subs       r1, r3, r1
00108d10  cmp        r8, r2
00108d12  strh.w     r1, [r0, #0x200]
00108d16  blt.w      #0x108ad0
00108d1a  cmp        r2, #2
00108d1c  blt        #0x108d34
00108d1e  ldrh       r1, [r4], #2
00108d22  subs       r0, r2, #1
00108d24  ldrh       r2, [r4]
00108d26  subs       r0, #1
00108d28  sub.w      r1, r2, r1
00108d2c  strh       r1, [r4], #2
00108d30  mov        r1, r2
00108d32  bne        #0x108d24
00108d34  add        sp, #0x1c
00108d36  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108d3a  push       {r4, r5, r6, lr}
00108d3c  ldr.w      r3, [r0, #0x600]
00108d40  cmp        r3, #1
00108d42  blt        #0x108d5c
00108d44  mov.w      ip, #0
00108d48  mov.w      lr, #0
00108d4c  str.w      ip, [r2, lr, lsl #2]
00108d50  add.w      lr, lr, #1
00108d54  ldr.w      r3, [r0, #0x600]
00108d58  cmp        lr, r3
00108d5a  blt        #0x108d4c
00108d5c  ldr.w      r3, [r0, #0x604]
00108d60  cmp        r3, #1
00108d62  it         lt
00108d64  poplt      {r4, r5, r6, pc}
00108d66  add.w      ip, r2, #4
00108d6a  movs       r3, #0
00108d6c  add.w      r4, r0, r3, lsl #1
00108d70  ldr.w      lr, [r1, r3, lsl #2]
00108d74  ldrsh.w    r5, [r4, #0x200]
00108d78  smull      r5, lr, lr, r5
00108d7c  lsrs       r5, r5, #0xf
00108d7e  orr.w      lr, r5, lr, lsl #17
00108d82  ldrsh.w    r5, [r0, r3, lsl #1]
00108d86  cmp        r5, #0
00108d88  it         gt
00108d8a  addgt      r2, #4
00108d8c  ldr        r6, [r2]
00108d8e  cmp        r5, #0
00108d90  add        r6, lr
00108d92  str        r6, [r2]
00108d94  ldr.w      r6, [r1, r3, lsl #2]
00108d98  ldrsh.w    r4, [r4, #0x400]
00108d9c  it         gt
00108d9e  addgt.w    ip, ip, #4
00108da2  ldr.w      r5, [ip]
00108da6  adds       r3, #1
00108da8  smull      r6, r4, r6, r4
00108dac  lsrs       r6, r6, #0xf
00108dae  orr.w      r6, r6, r4, lsl #17
00108db2  add        r6, r5
00108db4  str.w      r6, [ip]
00108db8  ldr.w      r6, [r0, #0x604]
00108dbc  cmp        r3, r6
00108dbe  blt        #0x108d6c
00108dc0  pop        {r4, r5, r6, pc}
00108dc2  push       {r4, r5, r6, lr}
00108dc4  ldr.w      ip, [r0, #0x604]
00108dc8  cmp.w      ip, #1
00108dcc  it         lt
00108dce  poplt      {r4, r5, r6, pc}
00108dd0  add.w      lr, r1, #2
00108dd4  movs       r3, #0
00108dd6  nop        
00108dd8  ldrsh.w    r6, [r0, r3, lsl #1]
00108ddc  add.w      r4, r0, r3, lsl #1
00108de0  ldrsh.w    r5, [r4, #0x200]
00108de4  ldrsh.w    r4, [r4, #0x400]
00108de8  cmp        r6, #0
00108dea  it         gt
00108dec  addgt      r1, #2
00108dee  ldrsh.w    r6, [r1]
00108df2  it         gt
00108df4  addgt.w    lr, lr, #2
00108df8  muls       r5, r6, r5
00108dfa  ldrsh.w    r6, [lr]
00108dfe  smlabb     r4, r4, r6, r5
00108e02  add.w      r4, r4, #0x4000
00108e06  lsrs       r4, r4, #0xf
00108e08  strh.w     r4, [r2, r3, lsl #1]
00108e0c  adds       r3, #1
00108e0e  cmp        r3, ip
00108e10  blt        #0x108dd8
00108e12  pop        {r4, r5, r6, pc}
00108e14  movs       r2, #0
00108e16  lsrs       r1, r0, #0x10
00108e18  cmp.w      r2, r0, lsr #16
00108e1c  it         ne
00108e1e  movne      r1, #1
00108e20  it         ne
00108e22  lsrne      r0, r0, #0x10
00108e24  lsls       r1, r1, #4
00108e26  cmp        r0, #0xff
00108e28  itt        hi
00108e2a  addhi      r1, #8
00108e2c  lsrhi      r0, r0, #8
00108e2e  cmp        r0, #0xf
00108e30  itt        hi
00108e32  addhi      r1, #4
00108e34  lsrhi      r0, r0, #4
00108e36  cmp        r0, #3
00108e38  itt        hi
00108e3a  addhi      r1, #2
00108e3c  lsrhi      r0, r0, #2
00108e3e  cmp        r0, #1
00108e40  it         hi
00108e42  addhi      r1, #1
00108e44  sxth       r0, r1
00108e46  bx         lr
00108e48  movs       r2, #0
00108e4a  lsrs       r1, r0, #0x10
00108e4c  cmp.w      r2, r0, lsr #16
00108e50  it         ne
00108e52  movne      r1, #1
00108e54  it         ne
00108e56  lsrne      r0, r0, #0x10
00108e58  lsls       r1, r1, #3
00108e5a  cmp        r0, #0xff
00108e5c  itt        hi
00108e5e  addhi      r1, #4
00108e60  lsrhi      r0, r0, #8
00108e62  cmp        r0, #0xf
00108e64  itt        hi
00108e66  addhi      r1, #2
00108e68  lsrhi      r0, r0, #4
00108e6a  cmp        r0, #3
00108e6c  it         hi
00108e6e  addhi      r1, #1
00108e70  mov        r0, r1
00108e72  bx         lr
00108e74  push       {r7, lr}
00108e76  mov.w      ip, #0
00108e7a  lsrs       r1, r0, #0x10
00108e7c  mov        r3, r0
00108e7e  cmp.w      ip, r0, lsr #16
00108e82  it         ne
00108e84  movne      r1, #1
00108e86  it         ne
00108e88  lsrne      r3, r0, #0x10
00108e8a  lsls       r1, r1, #3
00108e8c  cmp        r3, #0xff
00108e8e  itt        hi
00108e90  addhi      r1, #4
00108e92  lsrhi      r3, r3, #8
00108e94  cmp        r3, #0xf
00108e96  itt        hi
00108e98  addhi      r1, #2
00108e9a  lsrhi      r3, r3, #4
00108e9c  cmp        r3, #3
00108e9e  it         hi
00108ea0  addhi      r1, #1
00108ea2  subs       r3, r1, #6
00108ea4  sub.w      r2, ip, r3, lsl #1
00108ea8  lsl.w      lr, r3, #1
00108eac  cmp        r3, #0
00108eae  movw       r3, #0x41b0
00108eb2  rsb.w      r1, r1, #0xd
00108eb6  lsl.w      r2, r0, r2
00108eba  it         gt
00108ebc  asrgt.w    r2, r0, lr
00108ec0  movs       r0, #0
00108ec2  cmp        r1, #0
00108ec4  movt       r0, #0xcead
00108ec8  smlabb     r0, r3, r2, r0
00108ecc  movw       r3, #0
00108ed0  smultb     r0, r0, r2
00108ed4  movt       r3, #0xffff
00108ed8  and.w      r0, r3, r0, lsl #2
00108edc  add.w      r0, r0, #0x52000000
00108ee0  add.w      r0, r0, #0xb50000
00108ee4  smultb     r0, r0, r2
00108ee8  rsb.w      r2, r1, #0
00108eec  and.w      r0, r3, r0, lsl #2
00108ef0  add.w      r0, r0, #0xe000000
00108ef4  add.w      r0, r0, #0x320000
00108ef8  asr.w      r0, r0, #0x10
00108efc  lsl.w      r2, r0, r2
00108f00  it         gt
00108f02  asrgt.w    r2, r0, r1
00108f06  sxth       r0, r2
00108f08  pop        {r7, pc}
00108f0a  cmp.w      r0, #0x7800
00108f0e  itt        ge
00108f10  mvnge      r0, #0x80000000
00108f14  bxge       lr
00108f16  cmn.w      r0, #0x7800
00108f1a  itt        lt
00108f1c  movlt      r0, #0
00108f1e  bxlt       lr
00108f20  movw       r2, #0x3ff8
00108f24  asr.w      ip, r0, #0xb
00108f28  and.w      r0, r2, r0, lsl #3
00108f2c  movw       r2, #0xb072
00108f30  movt       r2, #0x10
00108f34  ldrsh.w    r3, [r2]
00108f38  ldrh       r1, [r2, #2]
00108f3a  muls       r3, r0, r3
00108f3c  add.w      r1, r1, r3, lsr #14
00108f40  ldrh       r3, [r2, #4]
00108f42  smulbb     r1, r0, r1
00108f46  add.w      r1, r3, r1, lsr #14
00108f4a  smulbb     r0, r0, r1
00108f4e  ldrh       r1, [r2, #6]
00108f50  add.w      r0, r1, r0, lsr #14
00108f54  sxth       r1, r0
00108f56  mvn        r0, #1
00108f5a  sub.w      r2, r0, ip
00108f5e  rsbs       r0, r2, #0
00108f60  cmp        r2, #0
00108f62  lsl.w      r0, r1, r0
00108f66  it         gt
00108f68  asrgt.w    r0, r1, r2
00108f6c  bx         lr
00108f6e  movw       r1, #0x532a
00108f72  cmp        r0, r1
00108f74  itt        gt
00108f76  mvngt      r0, #0x80000000
00108f7a  bxgt       lr
00108f7c  movw       r1, #0xacd6
00108f80  movt       r1, #0xffff
00108f84  cmp        r0, r1
00108f86  itt        lt
00108f88  movlt      r0, #0
00108f8a  bxlt       lr
00108f8c  mov.w      r1, #0x2000
00108f90  movw       r2, #0x5c55
00108f94  smlabb     r0, r0, r2, r1
00108f98  sbfx       r0, r0, #0xe, #0x10
00108f9c  b          #0x108f0a
00108f9e  movs       r0, r0
00108fa0  push       {r4, r5, r7, lr}
00108fa2  movs       r4, #0
00108fa4  cbnz       r1, #0x108fb8
00108fa6  ldr        r0, [r2]
00108fa8  mov        r5, r2
00108faa  bl         #0x10802c
00108fae  str        r0, [r5, #4]
00108fb0  cmp        r0, #0
00108fb2  it         eq
00108fb4  moveq.w    r4, #-1
00108fb8  mov        r0, r4
00108fba  pop        {r4, r5, r7, pc}
00108fbc  cmp        r1, #6
00108fbe  bne        #0x108fd2
00108fc0  push       {r4, lr}
00108fc2  ldr        r4, [r0]
00108fc4  ldr        r1, [r2]
00108fc6  ldr        r0, [r4, #4]
00108fc8  bl         #0x109738
00108fcc  str        r0, [r4, #0x24]
00108fce  pop.w      {r4, lr}
00108fd2  movs       r0, #0
00108fd4  bx         lr
00108fd6  movs       r0, r0
00108fd8  push       {r4, lr}
00108fda  ldr        r2, [r0]
00108fdc  addw       r1, r0, #0x754
00108fe0  movw       ip, #0x599a
00108fe4  movw       lr, #0x2666
00108fe8  subs       r0, r2, #1
00108fea  adds       r2, #0x17
00108fec  ldrsh.w    r3, [r1]
00108ff0  ldrsh      r4, [r1, #-0x38]
00108ff4  adds       r0, #1
00108ff6  cmp        r0, r2
00108ff8  mul        r3, r3, ip
00108ffc  smlabb     r3, r4, lr, r3
00109000  add.w      r3, r3, #0x4000
00109004  lsr.w      r3, r3, #0xf
00109008  strh       r3, [r1]
0010900a  add.w      r1, r1, #2
0010900e  blt        #0x108fec
00109010  pop        {r4, pc}
00109012  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00109016  sub        sp, #4
00109018  mov        r4, r0
0010901a  addw       r0, r0, #0x71c
0010901e  movw       fp, #0x7fff
00109022  ldr        r1, [r4]
00109024  ldr.w      r7, [r4, #0x644]
00109028  str        r0, [sp]
0010902a  mov        sb, r1
0010902c  sub.w      r0, r4, r1, lsl #2
00109030  ldr.w      r1, [r4, #0xbb4]
00109034  add.w      r0, r0, sb, lsl #2
00109038  ldr.w      r0, [r0, #0x658]
0010903c  smull      r0, r1, r1, r0
00109040  lsrs       r0, r0, #0xf
00109042  orr.w      r0, r0, r1, lsl #17
00109046  movs       r1, #1
00109048  adds       r0, #2
0010904a  add.w      r5, r1, r0, asr #2
0010904e  mvn        r0, #0xc0000000
00109052  mov        r1, r5
00109054  bl         #0x1080d2
00109058  ldr.w      r1, [r7, sb, lsl #2]
0010905c  mvn        r2, #0xff
00109060  smull      r0, r1, r1, r0
00109064  lsrs       r0, r0, #0xf
00109066  cmp.w      r1, #0x2000
0010906a  orr.w      r0, r0, r1, lsl #17
0010906e  mov.w      r1, #0x6400
00109072  add.w      r0, r0, #0x40
00109076  add.w      r0, r2, r0, asr #7
0010907a  itt        ge
0010907c  movwge     r0, #0xff00
00109080  movtge     r0, #0x7f
00109084  cmp.w      r0, #0x6400
00109088  it         ge
0010908a  movge      r0, r1
0010908c  ldr.w      r1, [r4, #0x74c]
00109090  strh.w     r0, [r1, sb, lsl #1]
00109094  ldr        r0, [r4]
00109096  sub.w      r0, r4, r0, lsl #2
0010909a  add.w      r0, r0, sb, lsl #2
0010909e  ldr.w      r0, [r0, #0x6b8]
001090a2  adds       r1, r5, r0
001090a4  mvn        r0, #0xc0000000
001090a8  bl         #0x1080d2
001090ac  mov        r6, r0
001090ae  ldr.w      r0, [r4, #0x74c]
001090b2  mov        r1, r5
001090b4  ldrsh.w    sl, [r0, sb, lsl #1]
001090b8  ldr        r0, [r4]
001090ba  sub.w      r0, r4, r0, lsl #2
001090be  add.w      r0, r0, sb, lsl #2
001090c2  ldr.w      r8, [r0, #0x6b8]
001090c6  mvn        r0, #0xc0000000
001090ca  bl         #0x1080d2
001090ce  ldr        r1, [r4]
001090d0  sub.w      r2, r4, r1, lsl #2
001090d4  add.w      r2, r2, sb, lsl #2
001090d8  ldr.w      r2, [r2, #0x6b8]
001090dc  smull      r0, r2, r2, r0
001090e0  lsrs       r0, r0, #0xf
001090e2  cmp.w      r2, #0x2000
001090e6  orr.w      r0, r0, r2, lsl #17
001090ea  smull      r2, r3, r8, r6
001090ee  lsr.w      r2, r2, #0xf
001090f2  add.w      r0, r0, #0x40
001090f6  orr.w      r2, r2, r3, lsl #17
001090fa  movw       r3, #0x71ec
001090fe  asr.w      r0, r0, #7
00109102  mul        r2, r2, r2
00109106  it         ge
00109108  movge.w    r0, #0x800000
0010910c  cmp        r0, fp
0010910e  lsr.w      r2, r2, #0xf
00109112  it         ge
00109114  movge      r0, fp
00109116  muls       r2, r3, r2
00109118  movw       r3, #0xccd
0010911c  lsls       r0, r0, #0xf
0010911e  add.w      r2, r3, r2, lsr #15
00109122  sxth       r2, r2
00109124  sub.w      r3, fp, r2
00109128  smull      r0, r3, r0, r3
0010912c  lsrs       r0, r0, #0xf
0010912e  orr.w      r0, r0, r3, lsl #17
00109132  bic.w      r3, sl, sl, asr #31
00109136  uxth       r3, r3
00109138  mla        r0, r3, r2, r0
0010913c  add.w      r0, r0, #0x4000
00109140  sbfx       r2, r0, #0xf, #0x10
00109144  cmp.w      r2, #0x6400
00109148  mov.w      r2, #0x6400
0010914c  it         lt
0010914e  lsrlt      r2, r0, #0xf
00109150  ldr        r0, [sp]
00109152  sub.w      r0, r0, r1, lsl #1
00109156  strh.w     r2, [r0, sb, lsl #1]
0010915a  add.w      r2, r1, #0x17
0010915e  add.w      r0, sb, #1
00109162  cmp        sb, r2
00109164  mov        sb, r0
00109166  blt.w      #0x10902c
0010916a  add        sp, #4
0010916c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00109170  push       {r4, lr}
00109172  cmp.w      r0, #0x5000
00109176  blt        #0x10918e
00109178  lsrs       r1, r0, #3
0010917a  movw       r0, #0x96bc
0010917e  movt       r0, #0x10
00109182  bl         #0x108054
00109186  movw       r1, #0x7fff
0010918a  add        r0, r1
0010918c  pop        {r4, pc}
0010918e  movw       ip, #0xb016
00109192  movw       r4, #0x7fe0
00109196  asrs       r1, r0, #0xa
00109198  movw       r2, #0x7fff
0010919c  movt       ip, #0x10
001091a0  and.w      r4, r4, r0, lsl #5
001091a4  ldrsh.w    r3, [ip, r1, lsl #1]
001091a8  add.w      r1, ip, r1, lsl #1
001091ac  eors       r2, r4
001091ae  ldrsh.w    r1, [r1, #2]
001091b2  muls       r2, r3, r2
001091b4  smlabb     r1, r4, r1, r2
001091b8  adds       r1, #0x40
001091ba  asrs       r4, r1, #7
001091bc  movw       r1, #0x1a37
001091c0  orr.w      r0, r1, r0, lsl #15
001091c4  bl         #0x108e74
001091c8  mov        r1, r0
001091ca  mov        r0, r4
001091cc  bl         #0x108054
001091d0  lsls       r0, r0, #7
001091d2  pop        {r4, pc}
001091d4  cmp        r0, #1
001091d6  it         le
001091d8  movle      r0, #1
001091da  movw       r1, #0x7fff
001091de  uxth       r0, r0
001091e0  udiv       r0, r1, r0
001091e4  movw       r1, #0x999a
001091e8  muls       r0, r1, r0
001091ea  movs       r1, #0
001091ec  movt       r1, #0x7fff
001091f0  ands       r0, r1
001091f2  movw       r1, #0xfe00
001091f6  add.w      r0, r0, #0x2000000
001091fa  movt       r1, #0xff
001091fe  asrs       r0, r0, #0x10
00109200  sdiv       r0, r1, r0
00109204  sxth       r0, r0
00109206  bx         lr
00109208  push       {r4, r5, r6, lr}
0010920a  ldr        r5, [r0]
0010920c  ldr.w      r6, [r0, #0x650]
00109210  ldrh.w     r0, [r0, #0x624]
00109214  movs       r1, #0xec
00109216  muls       r0, r1, r0
00109218  sxth       r4, r0
0010921a  mov        r0, r4
0010921c  bl         #0x108f6e
00109220  cmp.w      r0, #0x10000
00109224  blt        #0x10922c
00109226  movw       r0, #0x7fff
0010922a  b          #0x109234
0010922c  mov        r0, r4
0010922e  bl         #0x108f6e
00109232  lsrs       r0, r0, #1
00109234  add.w      r1, r6, r5, lsl #1
00109238  movs       r2, #0
0010923a  nop        
0010923c  strh.w     r0, [r1, r2, lsl #1]
00109240  adds       r2, #1
00109242  cmp        r2, #0x18
00109244  bne        #0x10923c
00109246  pop        {r4, r5, r6, pc}
00109248  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010924c  sub        sp, #0xc
0010924e  mov        sb, r0
00109250  add.w      r0, r0, #0x6b8
00109254  str        r1, [sp, #8]
00109256  str        r0, [sp, #4]
00109258  ldr.w      r0, [sb, #0x644]
0010925c  str        r0, [sp]
0010925e  ldr.w      r0, [sb]
00109262  lsls       r4, r0, #1
00109264  sub.w      fp, r0, #1
00109268  ldr.w      sl, [sp, #4]
0010926c  sub.w      r0, r4, r0, lsl #1
00109270  add        r0, sl
00109272  ldrsh.w    r0, [r0, #0x64]
00109276  add.w      r1, r0, #0x100
0010927a  lsrs       r2, r1, #1
0010927c  add.w      r0, r2, r0, lsl #15
00109280  bl         #0x108054
00109284  ldr.w      r1, [sb, #0x74c]
00109288  mov        r7, r0
0010928a  sxth       r0, r0
0010928c  ldrsh      r1, [r1, r4]
0010928e  add.w      r1, r1, #0x100
00109292  muls       r0, r1, r0
00109294  add.w      r8, r0, #0x800
00109298  asr.w      r6, r8, #0xc
0010929c  mov        r0, r6
0010929e  bl         #0x109170
001092a2  lsls       r1, r0, #1
001092a4  bfc        r0, #0xf, #0x11
001092a8  movw       r5, #0x199a
001092ac  smulbb     r0, r0, r7
001092b0  asrs       r0, r0, #0xf
001092b2  smlabt     r0, r7, r1, r0
001092b6  movw       r7, #0x7fff
001092ba  cmp        r0, r7
001092bc  it         ge
001092be  movge      r0, r7
001092c0  ldr.w      r1, [sb, #0x718]
001092c4  cmp        r6, r7
001092c6  strh       r0, [r1, r4]
001092c8  sxth       r1, r0
001092ca  lsl.w      r0, r0, #0x10
001092ce  asr.w      r0, r0, #0xf
001092d2  mul        r0, r1, r0
001092d6  movw       r1, #0xcccc
001092da  asr.w      r0, r0, #0x10
001092de  mul        r0, r1, r0
001092e2  ldr.w      r1, [sb]
001092e6  sub.w      r1, sl, r1, lsl #2
001092ea  ldr.w      r2, [r1, r4, lsl #1]
001092ee  lsl.w      r3, r2, #1
001092f2  bfc        r2, #0xf, #0x11
001092f6  mul        r2, r5, r2
001092fa  lsr.w      r2, r2, #0xf
001092fe  smlabt     r2, r5, r3, r2
00109302  ldr        r3, [sp]
00109304  ldr.w      r3, [r3, r4, lsl #1]
00109308  lsl.w      r5, r3, #1
0010930c  bfc        r3, #0xf, #0x11
00109310  smlatt     r2, r0, r5, r2
00109314  smultb     r0, r0, r3
00109318  add.w      r0, r2, r0, asr #15
0010931c  str.w      r0, [r1, r4, lsl #1]
00109320  movw       r0, #0x7fff
00109324  it         lt
00109326  asrlt.w    r0, r8, #0xc
0010932a  rsbs       r0, r0, #0
0010932c  sxth.w     r8, r0
00109330  ldr.w      r0, [sb]
00109334  sub.w      r0, r4, r0, lsl #1
00109338  add        r0, sl
0010933a  ldrsh.w    r5, [r0, #0x9c]
0010933e  ldrh.w     r6, [r0, #0x64]
00109342  mov        r0, r8
00109344  bl         #0x108f6e
00109348  add.w      r1, r6, #0x100
0010934c  cmp        r5, #1
0010934e  it         le
00109350  movle      r5, #1
00109352  movw       r2, #0x999a
00109356  sxth       r6, r1
00109358  uxth       r1, r5
0010935a  mov        r5, sb
0010935c  cmp.w      r0, #0x10000
00109360  udiv       r1, r7, r1
00109364  mul        r1, r2, r1
00109368  movw       r2, #0
0010936c  movt       r2, #0x7fff
00109370  and.w      r1, r1, r2
00109374  movw       r2, #0xfe00
00109378  add.w      r1, r1, #0x2000000
0010937c  movt       r2, #0xff
00109380  asr.w      r1, r1, #0x10
00109384  sdiv       r1, r2, r1
00109388  movw       r2, #0x6666
0010938c  smulbb     r1, r2, r1
00109390  movw       r2, #0x1979
00109394  add.w      r1, r2, r1, asr #15
00109398  ldr        r2, [sp, #8]
0010939a  mul        sl, r1, r2
0010939e  asr.w      sb, sl, #0xf
001093a2  bge        #0x1093ac
001093a4  mov        r0, r8
001093a6  bl         #0x108f6e
001093aa  asrs       r7, r0, #1
001093ac  smulbb     r0, r6, r7
001093b0  add.w      fp, fp, #1
001093b4  sbfx       r1, r0, #0xf, #0x10
001093b8  lsls       r0, r0, #1
001093ba  cmp.w      r1, #0x300
001093be  mov.w      r1, #0x300
001093c2  it         lt
001093c4  asrlt      r1, r0, #0x10
001093c6  movw       r0, #0xff00
001093ca  movt       r0, #0x7f
001093ce  mov        r2, r0
001093d0  add.w      r0, r0, sl, asr #16
001093d4  sub.w      r0, r0, sb, lsl #8
001093d8  sdiv       r0, r0, sb
001093dc  mov        sb, r5
001093de  muls       r0, r1, r0
001093e0  mov.w      r1, #0x8000
001093e4  add.w      r0, r1, r0, lsl #8
001093e8  movw       r1, #0xffff
001093ec  bics       r0, r1
001093ee  ldr.w      r1, [r5, #0x64c]
001093f2  add.w      r0, r0, #0x1000000
001093f6  asrs       r0, r0, #0x10
001093f8  sdiv       r0, r2, r0
001093fc  strh       r0, [r1, r4]
001093fe  adds       r4, #2
00109400  ldr        r0, [r5]
00109402  add.w      r1, r0, #0x17
00109406  cmp        fp, r1
00109408  itt        ge
0010940a  addge      sp, #0xc
0010940c  popge.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00109410  b          #0x109268
00109412  push       {r4, r5, r6, r7, lr}
00109414  ldr        r1, [r0]
00109416  cmp        r1, #1
00109418  it         lt
0010941a  poplt      {r4, r5, r6, r7, pc}
0010941c  ldr.w      r3, [r0, #0x63c]
00109420  ldr.w      r2, [r0, #0x644]
00109424  ldrsh.w    r0, [r0, #0xbd0]
00109428  mvn        r4, #0xe0000000
0010942c  rsb.w      lr, r0, #0x20
00109430  adds       r3, #4
00109432  rsb.w      ip, lr, #0x20
00109436  sub.w      r0, lr, #0x20
0010943a  nop        
0010943c  ldr        r5, [r3, #-0x4]
00109440  ldr        r6, [r3]
00109442  cmp        r0, #0
00109444  add.w      r3, r3, #8
00109448  smull      r5, r7, r5, r5
0010944c  smlal      r5, r7, r6, r6
00109450  lsl.w      r6, r7, ip
00109454  lsr.w      r5, r5, lr
00109458  orr.w      r5, r5, r6
0010945c  lsr.w      r6, r7, lr
00109460  it         ge
00109462  lsrge.w    r5, r7, r0
00109466  it         ge
00109468  movge      r6, #0
0010946a  subs       r7, r5, r4
0010946c  sbcs       r6, r6, #0
00109470  it         ge
00109472  movge      r5, r4
00109474  str        r5, [r2], #4
00109478  subs       r1, #1
0010947a  bne        #0x10943c
0010947c  pop        {r4, r5, r6, r7, pc}
0010947e  push.w     {r4, r5, r6, r7, r8, sb, lr}
00109482  sub        sp, #4
00109484  ldrd       r3, r8, [r0]
00109488  ldr.w      ip, [r0, #0x654]
0010948c  ldr.w      sb, [r0, #0x644]
00109490  mov        r4, r0
00109492  cmp        r3, #1
00109494  blt        #0x1094c2
00109496  ldrsh.w    r0, [r4, #0xbbc]
0010949a  ldr.w      r6, [r4, #0x63c]
0010949e  addw       lr, r4, #0x784
001094a2  movs       r5, #0
001094a4  lsls       r7, r0, #1
001094a6  mov        r0, ip
001094a8  ldrsh.w    r2, [r0]
001094ac  ldrsh.w    r3, [lr, r5, lsl #1]
001094b0  add        r0, r7
001094b2  muls       r2, r3, r2
001094b4  lsls       r2, r2, #1
001094b6  str.w      r2, [r6, r5, lsl #2]
001094ba  adds       r5, #1
001094bc  ldr        r3, [r4]
001094be  cmp        r5, r3
001094c0  blt        #0x1094a8
001094c2  ldrsh.w    r0, [r4, #0xbc0]
001094c6  cmp        r0, #0
001094c8  ble        #0x10952a
001094ca  add.w      r2, ip, r3, lsl #1
001094ce  ldrsh.w    r7, [r1]
001094d2  ldrsh      r0, [r2, #-0x2]!
001094d6  muls       r0, r7, r0
001094d8  lsls       r6, r0, #1
001094da  ldr.w      r0, [r4, #0x63c]
001094de  str.w      r6, [r0, r3, lsl #2]
001094e2  strh.w     r7, [r4, #0x784]
001094e6  ldrsh.w    r3, [r4, #0xbc0]
001094ea  cmp        r3, #2
001094ec  blt        #0x10952e
001094ee  add.w      ip, r1, #2
001094f2  addw       r3, r4, #0x786
001094f6  movs       r7, #0
001094f8  ldrsh.w    r5, [r4, #0xbbc]
001094fc  ldr        r1, [r4]
001094fe  ldrsh.w    r6, [ip, r7, lsl #1]
00109502  sub.w      r2, r2, r5, lsl #1
00109506  add        r1, r7
00109508  ldrsh.w    r5, [r2]
0010950c  add.w      r1, r0, r1, lsl #2
00109510  muls       r5, r6, r5
00109512  lsls       r5, r5, #1
00109514  str        r5, [r1, #4]
00109516  strh.w     r6, [r3, r7, lsl #1]
0010951a  adds       r1, r7, #1
0010951c  adds       r7, #2
0010951e  ldrsh.w    r6, [r4, #0xbc0]
00109522  cmp        r7, r6
00109524  mov        r7, r1
00109526  blt        #0x1094f8
00109528  b          #0x10952e
0010952a  ldr.w      r0, [r4, #0x63c]
0010952e  mov        r1, r0
00109530  bl         #0x108878
00109534  mov        r0, r4
00109536  bl         #0x109412
0010953a  add.w      r2, sb, r8, lsl #2
0010953e  add.w      r0, r4, #0x10
00109542  mov        r1, sb
00109544  add        sp, #4
00109546  pop.w      {r4, r5, r6, r7, r8, sb, lr}
0010954a  b.w        #0x108d3a
0010954e  push.w     {r4, r5, r6, r7, r8, sb, lr}
00109552  sub        sp, #4
00109554  ldr.w      r2, [r0, #0x64c]
00109558  ldr        r7, [r0]
0010955a  mov        r4, r0
0010955c  mov.w      sb, #0x4000
00109560  movw       r8, #0x7fff
00109564  ldr.w      r0, [r4, #0x650]
00109568  ldr.w      r1, [r4, #0x718]
0010956c  ldrsh.w    r3, [r1, r7, lsl #1]
00109570  ldrsh.w    r0, [r0, r7, lsl #1]
00109574  cmp        r3, r0
00109576  it         gt
00109578  movgt      r0, r3
0010957a  ldrsh.w    r6, [r2, r7, lsl #1]
0010957e  strh.w     r0, [r1, r7, lsl #1]
00109582  lsls       r0, r0, #0xf
00109584  bl         #0x108e74
00109588  smlabb     r5, r0, r6, sb
0010958c  ldr.w      r0, [r4, #0x650]
00109590  sub.w      r6, r8, r6
00109594  ldrsh.w    r0, [r0, r7, lsl #1]
00109598  lsls       r0, r0, #0xf
0010959a  bl         #0x108e74
0010959e  smlabb     r0, r0, r6, sb
001095a2  ldr.w      r2, [r4, #0x64c]
001095a6  adds       r1, r7, #1
001095a8  lsrs       r0, r0, #0xf
001095aa  add.w      r0, r0, r5, lsr #15
001095ae  smulbb     r0, r0, r0
001095b2  lsrs       r0, r0, #0xf
001095b4  strh.w     r0, [r2, r7, lsl #1]
001095b8  ldr        r0, [r4]
001095ba  add.w      r3, r0, #0x17
001095be  cmp        r7, r3
001095c0  mov        r7, r1
001095c2  blt        #0x109564
001095c4  add.w      r1, r2, r0, lsl #1
001095c8  add.w      r0, r4, #0x10
001095cc  add        sp, #4
001095ce  pop.w      {r4, r5, r6, r7, r8, sb, lr}
001095d2  b.w        #0x108dc2
001095d6  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001095da  ldrsh.w    r8, [r0, #0xbc0]
001095de  ldrd       sb, r2, [r0]
001095e2  mov        r4, r0
001095e4  ldr.w      r0, [r0, #0x63c]
001095e8  mov        sl, r1
001095ea  ldr.w      r7, [r4, #0x64c]
001095ee  cmp        r2, #1
001095f0  mov        r1, sb
001095f2  blt        #0x10961a
001095f4  adds       r3, r0, #4
001095f6  mov        r1, r7
001095f8  ldrsh      r6, [r1], #2
001095fc  ldr        r5, [r3, #-0x4]
00109600  subs       r2, #1
00109602  smulwb     r5, r5, r6
00109606  str        r5, [r3, #-0x4]
0010960a  ldr        r5, [r3]
0010960c  smulwb     r6, r5, r6
00109610  str        r6, [r3]
00109612  add.w      r3, r3, #8
00109616  bne        #0x1095f8
00109618  ldr        r1, [r4]
0010961a  add.w      r3, r7, r1, lsl #1
0010961e  ldr.w      r2, [r0, r1, lsl #3]
00109622  ldrsh      r3, [r3, #-0x2]
00109626  smulwb     r2, r2, r3
0010962a  str.w      r2, [r0, r1, lsl #3]
0010962e  movs       r2, #0
00109630  ldr        r1, [r4]
00109632  lsls       r1, r1, #3
00109634  adds       r1, #4
00109636  str        r2, [r0, r1]
00109638  mov        r1, r0
0010963a  bl         #0x108884
0010963e  ldrsh.w    r0, [r4, #0xbc0]
00109642  cmp        r0, #1
00109644  blt        #0x109734
00109646  ldr.w      r1, [r4, #0x63c]
0010964a  sub.w      r0, sb, r8
0010964e  ldr.w      r3, [r4, #0xbc4]
00109652  addw       lr, r4, #0x984
00109656  movs       r6, #0
00109658  movw       ip, #0xfffe
0010965c  movw       r7, #0x7fff
00109660  add.w      r2, r1, r0, lsl #3
00109664  movw       r0, #0x8000
00109668  movt       r0, #0xffff
0010966c  ldr.w      r1, [r2, r6, lsl #2]
00109670  ldrsh.w    r5, [r3]
00109674  smull      r1, r5, r5, r1
00109678  lsrs       r1, r1, #0x1d
0010967a  orr.w      r1, r1, r5, lsl #3
0010967e  ldrsh.w    r5, [r4, #0xbbc]
00109682  cmp        r1, ip
00109684  add.w      r3, r3, r5, lsl #1
00109688  ble        #0x109690
0010968a  movw       r1, #0x7fff
0010968e  b          #0x10969e
00109690  adds       r5, r1, #1
00109692  sub.w      r1, r0, #0x8000
00109696  cmp        r5, r1
00109698  mov        r1, r0
0010969a  it         ge
0010969c  asrge      r1, r5, #1
0010969e  ldrsh.w    r5, [lr, r6, lsl #1]
001096a2  add        r1, r5
001096a4  cmp        r1, r0
001096a6  it         le
001096a8  movle      r1, r0
001096aa  cmp        r1, r7
001096ac  it         ge
001096ae  movge      r1, r7
001096b0  strh.w     r1, [sl, r6, lsl #1]
001096b4  adds       r6, #1
001096b6  ldrsh.w    r5, [r4, #0xbc0]
001096ba  cmp        r6, r5
001096bc  blt        #0x10966c
001096be  cmp        r5, #1
001096c0  blt        #0x109734
001096c2  ldrsh.w    r1, [r4, #0xbbc]
001096c6  subs       r2, r5, #1
001096c8  ldr.w      r3, [r4, #0x654]
001096cc  ldr.w      r7, [r4, #0x63c]
001096d0  movw       ip, #0xfffe
001096d4  muls       r2, r1, r2
001096d6  uxth       r6, r1
001096d8  add.w      r2, r3, r2, lsl #1
001096dc  ldr        r3, [r4]
001096de  add        r3, sb
001096e0  sub.w      r3, r3, r8
001096e4  sub.w      r8, r0, #0x8000
001096e8  add.w      r3, r7, r3, lsl #2
001096ec  movs       r7, #0
001096ee  nop        
001096f0  ldr.w      r1, [r3, r7, lsl #2]
001096f4  ldrsh.w    r5, [r2]
001096f8  smull      r1, r5, r5, r1
001096fc  lsrs       r1, r1, #0x1d
001096fe  orr.w      r1, r1, r5, lsl #3
00109702  cmp        r1, ip
00109704  ble        #0x10970c
00109706  movw       r1, #0x7fff
0010970a  b          #0x109716
0010970c  adds       r5, r1, #1
0010970e  mov        r1, r0
00109710  cmp        r5, r8
00109712  it         ge
00109714  asrge      r1, r5, #1
00109716  strh.w     r1, [lr, r7, lsl #1]
0010971a  adds       r7, #1
0010971c  ldrsh.w    r1, [r4, #0xbc0]
00109720  cmp        r7, r1
00109722  it         ge
00109724  popge.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00109728  sxth       r1, r6
0010972a  ldrh.w     r6, [r4, #0xbbc]
0010972e  sub.w      r2, r2, r1, lsl #1
00109732  b          #0x1096f0
00109734  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00109738  push.w     {r4, r5, r6, r7, r8, sb, lr}
0010973c  sub        sp, #4
0010973e  mov        r4, r0
00109740  ldr.w      r0, [r0, #0xb8c]
00109744  mov        r8, r1
00109746  movw       r2, #0x4e1f
0010974a  adds       r0, #1
0010974c  str.w      r0, [r4, #0xb8c]
00109750  ldr.w      r0, [r4, #0xb84]
00109754  adds       r1, r0, #1
00109756  cmp        r0, r2
00109758  mov        r0, r4
0010975a  it         gt
0010975c  movwgt     r1, #0x4e20
00109760  str.w      r1, [r4, #0xb84]
00109764  ldr.w      r5, [r4, #0x644]
00109768  ldr.w      sb, [r4, #4]
0010976c  ldr        r6, [r4, #0xc]
0010976e  mov        r1, r8
00109770  bl         #0x10947e
00109774  cmp        r6, #1
00109776  blt        #0x109794
00109778  movw       r1, #0xcc94
0010977c  add.w      r0, r4, #0x658
00109780  mov        r2, r6
00109782  movt       r1, #0x10
00109786  nop        
00109788  ldr        r3, [r1], #4
0010978c  subs       r2, #1
0010978e  str        r3, [r0], #4
00109792  bne        #0x109788
00109794  ldr.w      r0, [r4, #0xb84]
00109798  add.w      r7, r6, sb
0010979c  cmp        r0, #1
0010979e  bne        #0x1097ba
001097a0  cmp        r6, #1
001097a2  blt        #0x1097ba
001097a4  add.w      r0, r4, #0x6b8
001097a8  mov        r1, sb
001097aa  nop        
001097ac  ldr.w      r2, [r5, r1, lsl #2]
001097b0  adds       r1, #1
001097b2  cmp        r1, r7
001097b4  str        r2, [r0], #4
001097b8  blt        #0x1097ac
001097ba  mov        r0, r4
001097bc  bl         #0x109012
001097c0  mov        r0, r4
001097c2  bl         #0x108fd8
001097c6  cmp        r6, #1
001097c8  blt        #0x1097e6
001097ca  ldr        r0, [r4]
001097cc  movs       r5, #0
001097ce  mov        r1, sb
001097d0  sub.w      r0, r4, r0, lsl #1
001097d4  addw       r0, r0, #0x754
001097d8  ldrsh.w    r2, [r0, r1, lsl #1]
001097dc  adds       r1, #1
001097de  cmp        r1, r7
001097e0  add        r5, r2
001097e2  blt        #0x1097d8
001097e4  b          #0x1097e8
001097e6  movs       r5, #0
001097e8  ldrsh.w    r6, [r4, #0xc]
001097ec  mov        r0, r4
001097ee  bl         #0x109208
001097f2  sdiv       r0, r5, r6
001097f6  sxth       r1, r0
001097f8  cmp        r1, #1
001097fa  it         le
001097fc  movle      r0, #1
001097fe  movw       r1, #0x7fff
00109802  uxth       r0, r0
00109804  udiv       r0, r1, r0
00109808  movw       r1, #0x999a
0010980c  muls       r0, r1, r0
0010980e  movs       r1, #0
00109810  movt       r1, #0x7fff
00109814  ands       r0, r1
00109816  movw       r1, #0xfe00
0010981a  add.w      r0, r0, #0x2000000
0010981e  movt       r1, #0xff
00109822  asrs       r0, r0, #0x10
00109824  sdiv       r0, r1, r0
00109828  movw       r1, #0x7312
0010982c  smulbb     r0, r1, r0
00109830  movw       r1, #0xccd
00109834  add.w      r0, r1, r0, lsr #15
00109838  sxth       r1, r0
0010983a  mov        r0, r4
0010983c  bl         #0x109248
00109840  ldr.w      r2, [r4, #0x64c]
00109844  add.w      r6, r4, #0x10
00109848  mov        r0, r6
0010984a  add.w      r1, r2, sb, lsl #1
0010984e  bl         #0x108dc2
00109852  ldr.w      r2, [r4, #0x718]
00109856  mov        r0, r6
00109858  add.w      r1, r2, sb, lsl #1
0010985c  bl         #0x108dc2
00109860  mov        r0, r4
00109862  bl         #0x10954e
00109866  ldr.w      r0, [r4, #0x618]
0010986a  cbnz       r0, #0x109880
0010986c  cmp        r7, #1
0010986e  blt        #0x109880
00109870  ldr.w      r0, [r4, #0x64c]
00109874  movw       r1, #0x7fff
00109878  strh       r1, [r0], #2
0010987c  subs       r7, #1
0010987e  bne        #0x109878
00109880  mov        r0, r4
00109882  mov        r1, r8
00109884  bl         #0x1095d6
00109888  ldr.w      r1, [r4, #0xb84]
0010988c  movw       r0, #0x79d
00109890  cmp        r1, r0
00109892  it         eq
00109894  streq.w    r0, [r4, #0xb84]
00109898  mov.w      r0, #0x7d0
0010989c  add        sp, #4
0010989e  pop.w      {r4, r5, r6, r7, r8, sb, pc}
001098a2  push       {r4, r5, r6, r7, lr}
001098a4  sub        sp, #4
001098a6  movw       r1, #0xccf4
001098aa  movw       r2, #0xd930
001098ae  mov.w      r5, #0x100
001098b2  movs       r6, #1
001098b4  movs       r3, #5
001098b6  movs       r7, #0
001098b8  movt       r1, #0x10
001098bc  movt       r2, #0x10
001098c0  ldr        r4, [r2]
001098c2  ldr        r1, [r1]
001098c4  movs       r2, #9
001098c6  movt       r2, #7
001098ca  str.w      r1, [r4, #0xba8]
001098ce  ldr        r1, [r0]
001098d0  str.w      r2, [r4, #0xbac]
001098d4  movw       r2, #0xb0dc
001098d8  str        r5, [r4]
001098da  movt       r2, #0x10
001098de  str.w      r2, [r4, #0xbc4]
001098e2  str.w      r2, [r4, #0x654]
001098e6  str.w      r6, [r4, #0xbbc]
001098ea  strh.w     r1, [r4, #0xbc0]
001098ee  movw       r2, #0xb000
001098f2  ldrsh.w    r1, [r0, #0x48]
001098f6  movt       r2, #0x10
001098fa  ldrsh.w    r1, [r2, r1, lsl #1]
001098fe  movw       r2, #0x100c
00109902  str.w      r1, [r4, #0xbb4]
00109906  asrs       r1, r1, #1
00109908  str.w      r1, [r4, #0xbb8]
0010990c  movw       r1, #0xcc90
00109910  movt       r1, #0x10
00109914  ldr        r1, [r1]
00109916  add        r2, r1
00109918  str.w      r2, [r4, #0xbb0]
0010991c  ldrsh.w    r2, [r0, #0x44]
00109920  str.w      r2, [r4, #0xb98]
00109924  ldrsh.w    r2, [r0, #0x12]
00109928  strh.w     r3, [r4, #0xbd0]
0010992c  str        r5, [r4, #4]
0010992e  str.w      r2, [r4, #0xb94]
00109932  ldr        r2, [r0, #4]
00109934  str.w      r7, [r4, #0x61c]
00109938  str.w      r6, [r4, #0x618]
0010993c  str        r2, [r4, #8]
0010993e  ldrsh.w    r3, [r0, #0x46]
00109942  rsbs       r3, r3, #0
00109944  str.w      r3, [r4, #0x624]
00109948  ldrsh.w    r3, [r0, #0x14]
0010994c  rsbs       r3, r3, #0
0010994e  str.w      r3, [r4, #0x628]
00109952  movw       r3, #0x2ccd
00109956  ldrsh.w    ip, [r0, #0x16]
0010995a  movw       r0, #0x12f8
0010995e  movt       r3, #0x199a
00109962  add        r0, r1
00109964  str.w      r3, [r4, #0x620]
00109968  movw       r3, #0x1528
0010996c  str.w      r0, [r4, #0x74c]
00109970  movw       r0, #0x10c8
00109974  add        r3, r1
00109976  add        r0, r1
00109978  str.w      r3, [r4, #0x750]
0010997c  str.w      r7, [r4, #0x630]
00109980  mov.w      r3, #0x100
00109984  str.w      r0, [r4, #0x718]
00109988  addw       r0, r1, #0xe98
0010998c  str.w      r0, [r4, #0x650]
00109990  addw       r0, r1, #0xc68
00109994  str.w      r0, [r4, #0x64c]
00109998  addw       r0, r1, #0x808
0010999c  str.w      r0, [r4, #0x644]
001099a0  movs       r0, #0x18
001099a2  str.w      r1, [r4, #0x63c]
001099a6  movs       r1, #0x18
001099a8  str        r0, [r4, #0xc]
001099aa  rsb.w      r0, ip, #0
001099ae  str.w      r0, [r4, #0x62c]
001099b2  add.w      r0, r4, #0x10
001099b6  str        r6, [sp]
001099b8  bl         #0x108894
001099bc  add.w      r0, r4, #0x6b8
001099c0  movs       r1, #0
001099c2  nop        
001099c4  add.w      r2, r0, r1, lsl #1
001099c8  strh.w     r5, [r2, #0x64]
001099cc  str.w      r6, [r0, r1, lsl #2]
001099d0  adds       r1, #1
001099d2  strh.w     r7, [r2, #0x9c]
001099d6  cmp        r1, #0x18
001099d8  bne        #0x1099c4
001099da  ldr.w      r0, [r4, #0x718]
001099de  ldr.w      r1, [r4, #0x74c]
001099e2  movs       r2, #0
001099e4  movw       r3, #0x7fff
001099e8  mov.w      r7, #0x100
001099ec  strh.w     r3, [r0, r2, lsl #1]
001099f0  strh.w     r7, [r1, r2, lsl #1]
001099f4  adds       r2, #1
001099f6  cmp.w      r2, #0x118
001099fa  bne        #0x1099ec
001099fc  movs       r0, #0
001099fe  str.w      r0, [r4, #0xb9c]
00109a02  str.w      r0, [r4, #0xb84]
00109a06  str.w      r0, [r4, #0xb88]
00109a0a  str.w      r0, [r4, #0xb8c]
00109a0e  mov        r0, r4
00109a10  add        sp, #4
00109a12  pop        {r4, r5, r6, r7, pc}
