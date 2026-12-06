; APENC.AL  code seg file=0x1000..0x3b70 runtime=0x108000..0x10ab70 mode=arm32 insns=3816 skipped=0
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
0010802c  cmp        r2, #1
0010802e  it         lt
00108030  bxlt       lr
00108032  nop        
00108034  ldrb       r3, [r1], #1
00108038  subs       r2, #1
0010803a  strb       r3, [r0], #1
0010803e  bne        #0x108034
00108040  bx         lr
00108042  cmp        r2, #1
00108044  it         lt
00108046  bxlt       lr
00108048  push       {r7, lr}
0010804a  uxtb       r3, r1
0010804c  mov        r1, r2
0010804e  mov        r2, r3
00108050  bl         #0x10aace
00108054  pop.w      {r7, lr}
00108058  bx         lr
0010805a  cmp        r1, #0
0010805c  ite        ne
0010805e  sdivne     r0, r0, r1
00108062  mvneq      r0, #0x80000000
00108066  bx         lr
00108068  cmp        r1, #0
0010806a  ite        ne
0010806c  sdivne     r0, r0, r1
00108070  movweq     r0, #0x7fff
00108074  sxth       r0, r0
00108076  bx         lr
00108078  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010807c  sub        sp, #0x14
0010807e  ldrd       r5, ip, [r3]
00108082  ldrd       sl, r7, [r3, #8]
00108086  cmp        r1, #2
00108088  str        r7, [sp, #0x10]
0010808a  ldr        r7, [r3, #0x10]
0010808c  str        r7, [sp, #0xc]
0010808e  ldrd       sb, lr, [r3, #0x14]
00108092  str        r3, [sp]
00108094  ldr        r3, [r3, #0x1c]
00108096  blt        #0x10817e
00108098  uxth       r1, r1
0010809a  lsrs       r6, r1, #1
0010809c  str        r6, [sp, #8]
0010809e  ldrsh.w    r6, [r0, #2]
001080a2  ldr        r4, [sp, #0xc]
001080a4  mov        r8, r5
001080a6  movw       r5, #0xcd4
001080aa  ldrsh.w    fp, [r0]
001080ae  rsb        r1, sb, r6, lsl #10
001080b2  smlabt     r4, r5, r1, r4
001080b6  uxth       r1, r1
001080b8  muls       r1, r5, r1
001080ba  add.w      r1, r4, r1, lsr #16
001080be  movw       r4, #0x5f79
001080c2  str        r1, [sp, #4]
001080c4  sub.w      r1, r1, lr
001080c8  smlabt     r7, r4, r1, sb
001080cc  uxth       r1, r1
001080ce  muls       r1, r4, r1
001080d0  movw       r4, #0xc178
001080d4  add.w      sb, r7, r1, lsr #16
001080d8  sub.w      r1, sb, r3
001080dc  asrs       r7, r1, #0x10
001080de  uxth       r1, r1
001080e0  mla        r3, r7, r4, lr
001080e4  muls       r1, r4, r1
001080e6  movw       r4, #0x2fa7
001080ea  add.w      r5, r3, r1, lsr #16
001080ee  rsb        r1, ip, fp, lsl #10
001080f2  smlabt     r3, r4, r1, r8
001080f6  uxth       r1, r1
001080f8  muls       r1, r4, r1
001080fa  movw       r4, #0x925f
001080fe  add.w      r1, r3, r1, lsr #16
00108102  sub.w      r3, r1, sl
00108106  mov        lr, r1
00108108  movw       r1, #0xeb5f
0010810c  asrs       r7, r3, #0x10
0010810e  uxth       r3, r3
00108110  mla        r7, r7, r4, ip
00108114  muls       r3, r4, r3
00108116  add.w      r7, r7, r3, lsr #16
0010811a  ldr        r3, [sp, #0x10]
0010811c  subs       r3, r7, r3
0010811e  asrs       r4, r3, #0x10
00108120  uxth       r3, r3
00108122  mla        r4, r4, r1, sl
00108126  muls       r3, r1, r3
00108128  lsls       r1, r6, #0xa
0010812a  add.w      r3, r4, r3, lsr #16
0010812e  mov        r4, r5
00108130  str        r1, [sp, #0xc]
00108132  str        r3, [sp, #0x10]
00108134  add        r3, r5
00108136  lsl.w      r5, fp, #0xa
0010813a  add.w      r3, r3, #0x400
0010813e  cmp.w      r3, #0x4000000
00108142  blt        #0x10814c
00108144  movw       r3, #0x7fff
00108148  b          #0x10815c
0010814a  nop        
0010814c  movw       r6, #0x8000
00108150  asrs       r3, r3, #0xb
00108152  movt       r6, #0xffff
00108156  cmp        r3, r6
00108158  it         le
0010815a  movle      r3, r6
0010815c  ldrd       r1, r6, [sp, #4]
00108160  strh       r3, [r2], #2
00108164  mov        fp, lr
00108166  adds       r0, #4
00108168  mov        lr, sb
0010816a  mov        r8, sb
0010816c  mov        sl, r7
0010816e  mov        ip, fp
00108170  subs       r3, r6, #1
00108172  mov        sb, r1
00108174  sxth       r6, r3
00108176  mov        r3, r4
00108178  cmp        r6, #0
0010817a  bgt        #0x10809c
0010817c  b          #0x108186
0010817e  mov        fp, ip
00108180  mov        r7, sl
00108182  mov        r1, sb
00108184  mov        r8, lr
00108186  ldr        r0, [sp]
00108188  mov        r2, r1
0010818a  strd       r5, fp, [r0]
0010818e  str        r7, [r0, #8]
00108190  add.w      ip, r0, #0x10
00108194  ldr        r1, [sp, #0x10]
00108196  str        r1, [r0, #0xc]
00108198  ldr        r1, [sp, #0xc]
0010819a  stm.w      ip, {r1, r2, r8}
0010819e  str        r3, [r0, #0x1c]
001081a0  add        sp, #0x14
001081a2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001081a6  mov.w      r1, #-0x40000000
001081aa  add.w      r1, r1, r0, asr #1
001081ae  asrs       r0, r0, #1
001081b0  asrs       r2, r1, #0x10
001081b2  lsl.w      ip, r2, #1
001081b6  mul        r2, ip, r2
001081ba  rsbs       r3, r2, #0
001081bc  add.w      r0, r0, r3, asr #1
001081c0  smlatt     r0, r2, r1, r0
001081c4  smultt     r1, r3, r3
001081c8  sbfx       r1, r1, #0xf, #0x10
001081cc  add.w      r2, r1, r1, lsl #2
001081d0  mul        r1, ip, r1
001081d4  rsbs       r2, r2, #0
001081d6  add.w      r0, r0, r2, lsl #13
001081da  asrs       r2, r1, #0x10
001081dc  lsls       r2, r2, #3
001081de  sub.w      r1, r2, r1, asr #16
001081e2  add.w      r0, r0, r1, lsl #13
001081e6  add.w      r0, r0, #0x40000000
001081ea  add.w      r0, r0, #0x8000
001081ee  bx         lr
001081f0  cmp        r0, #0
001081f2  beq        #0x10829e
001081f4  push       {r4, r5, r6, r7, lr}
001081f6  sub        sp, #4
001081f8  mov        r1, r0
001081fa  cmp        r0, #1
001081fc  movw       r3, #0
00108200  it         lt
00108202  mvnlt      r1, r1
00108204  lsrs       r2, r1, #0xf
00108206  movt       r3, #0xff80
0010820a  clz        r2, r2
0010820e  lsrs       r2, r2, #5
00108210  lsls       r2, r2, #4
00108212  lsrs       r3, r2
00108214  tst        r3, r1
00108216  mov.w      r3, #-0x8000000
0010821a  it         eq
0010821c  addeq      r2, #8
0010821e  lsrs       r3, r2
00108220  tst        r3, r1
00108222  mov.w      r3, #-0x20000000
00108226  it         eq
00108228  addeq      r2, #4
0010822a  lsrs       r3, r2
0010822c  tst        r3, r1
0010822e  mov.w      r3, #-0x40000000
00108232  it         eq
00108234  addeq      r2, #2
00108236  lsrs       r3, r2
00108238  tst        r3, r1
0010823a  it         eq
0010823c  addeq      r2, #1
0010823e  sxth       r5, r2
00108240  lsls       r4, r2, #0x10
00108242  lsl.w      r1, r0, r5
00108246  movs       r0, #0
00108248  movt       r0, #0x7fff
0010824c  add.w      r2, r0, #0x8000
00108250  cmp        r2, r1
00108252  ble        #0x108264
00108254  add.w      r0, r1, #0x8000
00108258  movw       r1, #0xffff
0010825c  bics       r0, r1
0010825e  cmp        r0, #0
00108260  bpl        #0x108264
00108262  rsbs       r0, r0, #0
00108264  movs       r1, #0
00108266  asrs       r7, r4, #0x11
00108268  sub.w      r6, r1, r4, asr #17
0010826c  bl         #0x1081a6
00108270  asrs       r0, r0, #0x10
00108272  cmp.w      r5, r7, lsl #1
00108276  bne        #0x10828a
00108278  movw       r1, #0xb504
0010827c  muls       r0, r1, r0
0010827e  movw       r1, #0xfffe
00108282  add.w      r0, r0, #0x8000
00108286  and.w      r0, r1, r0, lsr #15
0010828a  uxth       r1, r0
0010828c  cmp.w      r4, #0x20000
00108290  lsr.w      r0, r1, r7
00108294  it         lt
00108296  lsllt.w    r0, r1, r6
0010829a  add        sp, #4
0010829c  pop        {r4, r5, r6, r7, pc}
0010829e  movs       r0, #0
001082a0  bx         lr
001082a2  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001082a6  sub        sp, #0x10
001082a8  strd       r0, r3, [sp, #8]
001082ac  movw       r3, #0x5556
001082b0  lsls       r0, r1, #1
001082b2  movt       r3, #0x5555
001082b6  adds       r0, #1
001082b8  smmul      r0, r0, r3
001082bc  add.w      lr, r0, r0, lsr #31
001082c0  uxth.w     r0, lr
001082c4  cmp        r0, #0x7f
001082c6  bls        #0x1082ce
001082c8  mov.w      r0, #-1
001082cc  b          #0x1085b6
001082ce  ldr.w      ip, [sp, #0x34]
001082d2  movw       fp, #0x7eaf
001082d6  lsl.w      sb, lr, #0xe
001082da  mov.w      sl, #0
001082de  movt       fp, #0xfffe
001082e2  sub.w      r0, r1, ip
001082e6  sub.w      r5, ip, r2
001082ea  sxth       r0, r0
001082ec  lsls       r0, r0, #1
001082ee  adds       r0, #1
001082f0  smmul      r0, r0, r3
001082f4  add.w      r0, r0, r0, lsr #31
001082f8  add        r0, r5
001082fa  sxth       r7, r0
001082fc  movw       r0, #0xb00c
00108300  movt       r0, #0x10
00108304  ldrh.w     r1, [r0, lr, lsl #1]
00108308  movs       r0, #0
0010830a  movt       r0, #0xff80
0010830e  add.w      r6, r1, r1, lsl #2
00108312  ubfx       r3, r6, #0xd, #0x11
00108316  lsl.w      r8, r6, #2
0010831a  clz        r3, r3
0010831e  lsrs       r3, r3, #5
00108320  lsls       r3, r3, #4
00108322  lsr.w      r4, r0, r3
00108326  mov.w      r0, #-0x8000000
0010832a  tst.w      r4, r6, lsl #2
0010832e  it         eq
00108330  addeq      r3, #8
00108332  lsr.w      r4, r0, r3
00108336  mov.w      r0, #-0x20000000
0010833a  tst.w      r4, r6, lsl #2
0010833e  it         eq
00108340  addeq      r3, #4
00108342  lsr.w      r4, r0, r3
00108346  mov.w      r0, #-0x40000000
0010834a  tst.w      r4, r6, lsl #2
0010834e  it         eq
00108350  addeq      r3, #2
00108352  lsr.w      r4, r0, r3
00108356  tst.w      r4, r6, lsl #2
0010835a  it         eq
0010835c  addeq      r3, #1
0010835e  add.w      r0, r3, #8
00108362  str        r0, [sp, #4]
00108364  cmp        r5, r7
00108366  it         lt
00108368  movlt      r5, r7
0010836a  lsls       r3, r5, #0x10
0010836c  asrs       r3, r3, #0xa
0010836e  mul        r5, r3, r1
00108372  movw       r3, #0xd78f
00108376  lsl.w      r1, ip, #0xd
0010837a  movt       r3, #0xaa15
0010837e  smmul      r1, r1, r3
00108382  add.w      r1, r1, ip, lsl #13
00108386  asrs       r3, r1, #0xe
00108388  add.w      r1, r3, r1, lsr #31
0010838c  adds       r0, r1, #2
0010838e  movw       r1, #0x3f61
00108392  movt       r1, #0xffff
00108396  str        r0, [sp]
00108398  ubfx       r7, r6, #6, #0x18
0010839c  sub.w      r2, r1, r2, lsl #14
001083a0  movw       r0, #0x5556
001083a4  movt       r0, #0x5555
001083a8  smmul      r1, fp, r0
001083ac  movw       r0, #0xb00c
001083b0  add.w      r1, r1, r1, lsr #31
001083b4  movt       r0, #0x10
001083b8  subs.w     r1, sb, r1
001083bc  mov        r6, r0
001083be  mov        r4, r1
001083c0  it         mi
001083c2  rsbmi      r4, r1, #0
001083c4  ubfx       r3, r4, #0xe, #0x10
001083c8  cmp.w      r1, #-1
001083cc  ldrh.w     r0, [r0, r3, lsl #1]
001083d0  add.w      r3, r6, r3, lsl #1
001083d4  mov        r6, r4
001083d6  ldrh       r3, [r3, #2]
001083d8  bfc        r6, #0xe, #0x12
001083dc  sub.w      r3, r3, r0
001083e0  uxth       r3, r3
001083e2  mul        r3, r6, r3
001083e6  add.w      ip, r3, r0, lsl #14
001083ea  ble        #0x1083f4
001083ec  lsr.w      r1, ip, #8
001083f0  b          #0x10847a
001083f2  nop        
001083f4  cbz        r4, #0x108450
001083f6  lsrs       r0, r4, #0x10
001083f8  clz        r0, r0
001083fc  lsrs       r0, r0, #5
001083fe  lsls       r1, r0, #4
00108400  mov.w      r0, #-0x1000000
00108404  lsrs       r0, r1
00108406  tst        r0, r4
00108408  mov.w      r0, #-0x10000000
0010840c  it         eq
0010840e  addeq      r1, #8
00108410  lsrs       r0, r1
00108412  tst        r0, r4
00108414  mov.w      r0, #-0x40000000
00108418  it         eq
0010841a  addeq      r1, #4
0010841c  lsrs       r0, r1
0010841e  tst        r0, r4
00108420  mov.w      r0, #-0x80000000
00108424  it         eq
00108426  addeq      r1, #2
00108428  lsrs       r0, r1
0010842a  tst        r0, r4
0010842c  it         eq
0010842e  addeq      r1, #1
00108430  cmp        r1, #0xe
00108432  bgt        #0x10845e
00108434  rsb.w      r0, r1, #0xf
00108438  movw       r3, #0x5c55
0010843c  cmp        r1, #8
0010843e  lsr.w      r0, r4, r0
00108442  mul        r6, r0, r3
00108446  ble        #0x108454
00108448  sub.w      r0, r1, #9
0010844c  lsrs       r6, r0
0010844e  b          #0x108466
00108450  movs       r6, #0
00108452  movs       r1, #0
00108454  rsb.w      r1, r1, #9
00108458  lsr.w      ip, ip, r1
0010845c  b          #0x108468
0010845e  movw       r0, #0x5c55
00108462  muls       r0, r4, r0
00108464  lsrs       r6, r0, #6
00108466  movs       r1, #0
00108468  cmp        ip, r6
0010846a  iteee      ls
0010846c  movls      r1, #0
0010846e  subhi.w    r0, ip, r6
00108472  rsbhi.w    r1, r1, #8
00108476  lsrhi.w    r1, r0, r1
0010847a  mls        r6, r1, lr, r5
0010847e  ldr        r1, [sp, #4]
00108480  cmp        r6, r7
00108482  ble        #0x1084ca
00108484  mov        r0, r6
00108486  cmp        r6, #1
00108488  movw       r3, #0
0010848c  it         lt
0010848e  mvnlt      r0, r0
00108490  lsrs       r1, r0, #0xf
00108492  movt       r3, #0xff80
00108496  clz        r1, r1
0010849a  lsrs       r1, r1, #5
0010849c  lsls       r1, r1, #4
0010849e  lsrs       r3, r1
001084a0  tst        r3, r0
001084a2  mov.w      r3, #-0x8000000
001084a6  it         eq
001084a8  addeq      r1, #8
001084aa  lsrs       r3, r1
001084ac  tst        r3, r0
001084ae  mov.w      r3, #-0x20000000
001084b2  it         eq
001084b4  addeq      r1, #4
001084b6  lsrs       r3, r1
001084b8  tst        r3, r0
001084ba  mov.w      r3, #-0x40000000
001084be  it         eq
001084c0  addeq      r1, #2
001084c2  lsrs       r3, r1
001084c4  tst        r3, r0
001084c6  it         eq
001084c8  addeq      r1, #1
001084ca  rsb.w      r3, r1, #8
001084ce  sub.w      r0, r1, #8
001084d2  lsl.w      r1, r6, r1
001084d6  movs       r6, #0
001084d8  lsr.w      r3, r8, r3
001084dc  cmp.w      r0, #-1
001084e0  it         gt
001084e2  lslgt.w    r3, r8, r0
001084e6  asrs       r0, r3, #1
001084e8  cmp        r1, #0
001084ea  it         lt
001084ec  sublt.w    r0, r6, r3, asr #1
001084f0  add        r0, r1
001084f2  sdiv       r1, r0, r3
001084f6  ldr        r0, [sp, #0xc]
001084f8  cbz        r0, #0x108512
001084fa  ldr        r0, [sp]
001084fc  cmp        sl, r0
001084fe  bge        #0x108512
00108500  movw       r0, #0x6667
00108504  movt       r0, #0x6666
00108508  smmul      r0, r2, r0
0010850c  asrs       r1, r0, #3
0010850e  add.w      r1, r1, r0, lsr #31
00108512  movw       r0, #0x9859
00108516  cmp        r1, r0
00108518  blt        #0x10852c
0010851a  lsrs       r0, r1, #1
0010851c  movw       r1, #0xd49a
00108520  muls       r0, r1, r0
00108522  add.w      r0, r0, #0x1000
00108526  lsrs       r1, r0, #0xd
00108528  b          #0x108538
0010852a  nop        
0010852c  movw       r0, #0xd49a
00108530  muls       r0, r1, r0
00108532  add.w      r0, r0, #0x2000
00108536  asrs       r1, r0, #0xe
00108538  add.w      r6, r1, #0x40000
0010853c  cmp        r6, #1
0010853e  blt        #0x108558
00108540  mov        r3, r6
00108542  lsrs       r1, r6, #0xe
00108544  lsls       r0, r6, #0x12
00108546  bfc        r3, #0xe, #0x12
0010854a  bmi        #0x10855c
0010854c  movw       r0, #0x1921
00108550  muls       r0, r3, r0
00108552  lsrs       r6, r0, #0xd
00108554  b          #0x10856e
00108556  nop        
00108558  movs       r1, #0
0010855a  b          #0x108592
0010855c  rsb.w      r0, r3, #0x4000
00108560  movw       r3, #0x26df
00108564  muls       r0, r3, r0
00108566  mov.w      r3, #0x4000
0010856a  sub.w      r6, r3, r0, lsr #13
0010856e  mvn        r0, #0xd
00108572  uxth       r3, r6
00108574  uxtah      r0, r0, r1
00108578  uxth       r1, r1
0010857a  rsb.w      r6, r1, #0xe
0010857e  cmp.w      r0, #-1
00108582  lsr.w      r6, r3, r6
00108586  it         gt
00108588  lslgt.w    r6, r3, r0
0010858c  movs       r0, #1
0010858e  lsls       r0, r1
00108590  adds       r1, r6, r0
00108592  ldr        r0, [sp, #8]
00108594  str.w      r1, [r0, sl, lsl #2]
00108598  movw       r0, #0xc0a9
0010859c  add.w      sl, sl, #1
001085a0  add        r2, r0
001085a2  movw       r0, #0x8152
001085a6  cmp.w      sl, #0x20
001085aa  movt       r0, #1
001085ae  add        fp, r0
001085b0  bne.w      #0x1083a0
001085b4  movs       r0, #0
001085b6  add        sp, #0x10
001085b8  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001085bc  push       {r4, lr}
001085be  movs       r2, #0
001085c0  mov.w      ip, #0x1f400
001085c4  mov.w      r3, #0x3c000000
001085c8  mov.w      r4, #0x30000
001085cc  mov.w      lr, #0x10000
001085d0  strh.w     r2, [r0, #0xc4]
001085d4  strh.w     r1, [r0, #0x8e]
001085d8  subs       r1, #3
001085da  strh.w     r2, [r0, #0x8c]
001085de  strd       r4, r3, [r0, #0xb0]
001085e2  strd       ip, r3, [r0, #0xb8]
001085e6  str.w      ip, [r0, #0xc0]
001085ea  it         ne
001085ec  movne      r1, #1
001085ee  lsls       r1, r1, #0x1b
001085f0  stm.w      r0, {r1, r2, lr}
001085f4  adds       r0, #0x90
001085f6  movs       r1, #0x20
001085f8  bl         #0x10ab22
001085fc  movs       r0, #0
001085fe  pop        {r4, pc}
00108600  push       {r7, lr}
00108602  movs       r1, #0
00108604  mov.w      r2, #0x3c000000
00108608  mov.w      r3, #0x30000
0010860c  strh       r1, [r0, #0x34]
0010860e  mov.w      r1, #0x1f400
00108612  strd       r3, r2, [r0, #0x20]
00108616  strd       r1, r2, [r0, #0x28]
0010861a  str        r1, [r0, #0x30]
0010861c  movs       r1, #0x20
0010861e  bl         #0x10ab22
00108622  pop        {r7, pc}
00108624  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108628  sub        sp, #0x5c
0010862a  ldr        r5, [sp, #0x84]
0010862c  mov        r4, r3
0010862e  mov        r6, r1
00108630  mov        r7, r0
00108632  cmp.w      r5, #0x1f40
00108636  beq        #0x10864e
00108638  cmp.w      r5, #0x7d00
0010863c  beq        #0x108644
0010863e  cmp.w      r5, #0x3e80
00108642  bne        #0x108680
00108644  mov.w      r8, #0
00108648  mov.w      sb, #0x10
0010864c  b          #0x108656
0010864e  mov.w      r8, #1
00108652  mov.w      sb, #8
00108656  add.w      r0, r7, #0x90
0010865a  mov        r1, r4
0010865c  movs       r2, #0
0010865e  bl         #0x108abe
00108662  cmp.w      r0, #0x400
00108666  ble        #0x10866e
00108668  movw       ip, #0xffbf
0010866c  b          #0x10868a
0010866e  cmp        r0, #0
00108670  blt        #0x108686
00108672  rsbs       r0, r0, #0
00108674  sxth       r0, r0
00108676  add.w      r0, r0, r0, lsl #6
0010867a  asr.w      ip, r0, #0xa
0010867e  b          #0x10868a
00108680  mov.w      r0, #-1
00108684  b          #0x108ab8
00108686  mov.w      ip, #0
0010868a  ldrh.w     r1, [r7, #0x8e]
0010868e  cmp        r1, #3
00108690  bne        #0x108696
00108692  mov        r1, ip
00108694  b          #0x108726
00108696  movw       lr, #0x2af8
0010869a  cmp.w      r5, #0x1f40
0010869e  mov.w      r5, #0
001086a2  it         eq
001086a4  movweq     lr, #0x157c
001086a8  ldrsh.w    r2, [r6]
001086ac  mul        r3, r2, r2
001086b0  movs       r2, #0
001086b2  nop        
001086b4  add.w      r1, r6, r2, lsl #1
001086b8  ldrh.w     r0, [r6, r2, lsl #1]
001086bc  cmp        r3, lr
001086be  add.w      r2, r2, #1
001086c2  ldrsh.w    r1, [r1, #2]
001086c6  it         lo
001086c8  smlabblo   r3, r1, r1, r3
001086cc  cmp        r2, #0x4f
001086ce  eor.w      r0, r0, r1
001086d2  uxth       r0, r0
001086d4  add.w      r0, r5, r0, lsr #15
001086d8  sxth       r5, r0
001086da  bne        #0x1086b4
001086dc  movs       r2, #1
001086de  cmp.w      r3, #0x1f4
001086e2  blo        #0x108700
001086e4  cmp        r5, #6
001086e6  blt        #0x108700
001086e8  movs       r2, #0
001086ea  cmp        r5, #0x10
001086ec  blt        #0x108700
001086ee  cmp        r3, lr
001086f0  mov.w      r0, #0
001086f4  it         ls
001086f6  movls      r0, #1
001086f8  cmp        r5, #0x13
001086fa  it         gt
001086fc  movgt      r2, #1
001086fe  orrs       r2, r0
00108700  ldrsh.w    r6, [r7, #0xbc]
00108704  movs       r1, #0
00108706  movs       r3, #0
00108708  cmp.w      r6, #0xfa0
0010870c  blt        #0x108720
0010870e  cmp.w      r6, #0x1fa0
00108712  iteee      ge
00108714  movge      r3, ip
00108716  sublt.w    r0, r6, #0xfa0
0010871a  smulbblt   r0, r0, ip
0010871e  lsrlt      r3, r0, #0xc
00108720  cmp        r2, #0
00108722  it         eq
00108724  moveq      r1, r3
00108726  movs       r0, #0
00108728  mul        r2, r0, sb
0010872c  movs       r5, #0
0010872e  movs       r6, #0
00108730  movs       r3, #0
00108732  nop        
00108734  add        r5, r2
00108736  adds       r6, #1
00108738  ldrsh.w    r5, [r4, r5, lsl #1]
0010873c  muls       r5, r5, r5
0010873e  cmp        r5, r3
00108740  it         gt
00108742  movgt      r3, r5
00108744  sxth       r5, r6
00108746  cmp        sb, r5
00108748  bgt        #0x108734
0010874a  add        r2, sp, #8
0010874c  str.w      r3, [r2, r0, lsl #2]
00108750  adds       r0, #1
00108752  cmp        r0, #0xa
00108754  bne        #0x108728
00108756  str.w      r8, [sp, #4]
0010875a  movw       sl, #0xfc18
0010875e  sxth.w     r8, r1
00108762  ldrd       r3, lr, [r7]
00108766  ldr        r0, [r7, #8]
00108768  movt       sl, #0xffff
0010876c  str        r0, [sp, #0x30]
0010876e  add        r0, sp, #0x30
00108770  add.w      ip, r0, #4
00108774  movs       r0, #0
00108776  nop        
00108778  uxth.w     r2, lr
0010877c  smlabt     r1, sl, lr, lr
00108780  mul        r2, r2, sl
00108784  add.w      lr, r1, r2, asr #16
00108788  add        r1, sp, #8
0010878a  ldr.w      r1, [r1, r0, lsl #2]
0010878e  cmp        r1, lr
00108790  it         gt
00108792  movgt      lr, r1
00108794  str.w      lr, [r7, #4]
00108798  cmp        r1, r3
0010879a  ble        #0x1087b0
0010879c  subs       r1, r1, r3
0010879e  mov.w      r2, #0x1f4
001087a2  smlabt     r3, r2, r1, r3
001087a6  uxth       r1, r1
001087a8  muls       r1, r2, r1
001087aa  add.w      r3, r3, r1, lsr #16
001087ae  b          #0x1087be
001087b0  smlabt     r1, r8, r3, r3
001087b4  uxth       r3, r3
001087b6  mul        r3, r3, r8
001087ba  add.w      r3, r1, r3, asr #16
001087be  cmp        lr, r3
001087c0  mov        r6, r3
001087c2  str        r3, [r7]
001087c4  it         gt
001087c6  movgt      r6, lr
001087c8  cbz        r6, #0x108818
001087ca  lsrs       r1, r6, #0x10
001087cc  clz        r1, r1
001087d0  lsrs       r1, r1, #5
001087d2  lsl.w      fp, r1, #4
001087d6  mov.w      r1, #-0x1000000
001087da  lsr.w      r1, r1, fp
001087de  tst        r1, r6
001087e0  mov.w      r1, #-0x10000000
001087e4  it         eq
001087e6  addeq.w    fp, fp, #8
001087ea  lsr.w      r1, r1, fp
001087ee  tst        r1, r6
001087f0  mov.w      r1, #-0x40000000
001087f4  it         eq
001087f6  addeq.w    fp, fp, #4
001087fa  lsr.w      r1, r1, fp
001087fe  tst        r1, r6
00108800  mov.w      r1, #-0x80000000
00108804  it         eq
00108806  addeq.w    fp, fp, #2
0010880a  lsr.w      r1, r1, fp
0010880e  tst        r1, r6
00108810  it         eq
00108812  addeq.w    fp, fp, #1
00108816  b          #0x10881c
00108818  mov.w      fp, #0
0010881c  sxth.w     r1, fp
00108820  cmp        r6, #0
00108822  it         eq
00108824  moveq      r1, #0x1f
00108826  lsls       r6, r1
00108828  add.w      r5, r7, r1, lsl #2
0010882c  ubfx       r6, r6, #0x13, #0xc
00108830  ldrd       r2, r5, [r5, #8]
00108834  subs       r2, r2, r5
00108836  muls       r2, r6, r2
00108838  add.w      r2, r5, r2, asr #12
0010883c  str.w      r2, [ip, r0, lsl #2]
00108840  adds       r0, #1
00108842  cmp        r0, #0xa
00108844  bne        #0x108778
00108846  lsrs       r0, r6, #3
00108848  lsls       r1, r1, #9
0010884a  cmp.w      lr, #0
0010884e  beq        #0x108898
00108850  lsr.w      r2, lr, #0x10
00108854  mov.w      r3, #-0x1000000
00108858  clz        r2, r2
0010885c  lsrs       r2, r2, #5
0010885e  lsls       r2, r2, #4
00108860  lsrs       r3, r2
00108862  tst.w      r3, lr
00108866  mov.w      r3, #-0x10000000
0010886a  it         eq
0010886c  addeq      r2, #8
0010886e  lsrs       r3, r2
00108870  tst.w      r3, lr
00108874  mov.w      r3, #-0x40000000
00108878  it         eq
0010887a  addeq      r2, #4
0010887c  lsrs       r3, r2
0010887e  tst.w      r3, lr
00108882  mov.w      r3, #-0x80000000
00108886  it         eq
00108888  addeq      r2, #2
0010888a  lsrs       r3, r2
0010888c  tst.w      r3, lr
00108890  it         eq
00108892  addeq      r2, #1
00108894  sxth       r3, r2
00108896  b          #0x10889a
00108898  movs       r3, #0
0010889a  rsb.w      r1, r1, #0x3e8
0010889e  cmp.w      lr, #0
001088a2  it         eq
001088a4  moveq      r3, #0x1f
001088a6  add.w      sl, sp, #0x30
001088aa  add        r0, r1
001088ac  lsl.w      r1, lr, r3
001088b0  add.w      r0, r0, r3, lsl #9
001088b4  ubfx       r1, r1, #0x16, #9
001088b8  subs       r0, r0, r1
001088ba  ldrh.w     r1, [r7, #0xc4]
001088be  subs       r0, r0, r1
001088c0  sxth       r0, r0
001088c2  cmp.w      r0, #-1
001088c6  ble        #0x108924
001088c8  ldrsh.w    r1, [r7, #0x8c]
001088cc  rsb        r1, r1, r1, lsl #3
001088d0  add        r1, r0
001088d2  lsrs       r0, r1, #3
001088d4  strh.w     r0, [r7, #0x8c]
001088d8  sbfx       r1, r1, #3, #0x10
001088dc  cmp        r1, #1
001088de  blt        #0x10892a
001088e0  sxth       r2, r0
001088e2  movw       r3, #0x9c3
001088e6  movs       r0, #0xb2
001088e8  cmp        r2, r3
001088ea  ittt       le
001088ec  movwle     r2, #0x9c4
001088f0  suble      r1, r2, r1
001088f2  addle.w    r0, r0, r1, asr #5
001088f6  ldr        r1, [r7, #0xc]
001088f8  movs       r2, #1
001088fa  nop        
001088fc  ldr.w      r3, [sl, r2, lsl #2]
00108900  subs       r3, r3, r1
00108902  mul        r5, r3, r0
00108906  asrs       r6, r3, #8
00108908  cmp.w      r3, #0x800000
0010890c  asr.w      r5, r5, #8
00108910  it         gt
00108912  mulgt      r5, r6, r0
00108916  adds       r3, r5, r1
00108918  str.w      r3, [sl, r2, lsl #2]
0010891c  adds       r2, #1
0010891e  cmp        r2, #0xb
00108920  bne        #0x1088fc
00108922  b          #0x10892a
00108924  movs       r0, #0
00108926  strh.w     r0, [r7, #0x8c]
0010892a  str        r7, [sp]
0010892c  movw       r7, #0x13cd
00108930  movs       r0, #0
00108932  mov.w      r8, #0x16
00108936  movw       lr, #0x7fff
0010893a  mvn        r5, #0x15
0010893e  movs       r2, #0xfd
00108940  movt       r7, #0x2d4
00108944  add.w      ip, r0, #1
00108948  ldr.w      r3, [sl, ip, lsl #2]
0010894c  cmp        r3, r7
0010894e  blt        #0x10897c
00108950  movs       r6, #0
00108952  cmp.w      r3, #0x8000000
00108956  mov.w      r1, #-0x20000000
0010895a  it         lo
0010895c  movlo      r6, #1
0010895e  lsls       r6, r6, #2
00108960  lsrs       r1, r6
00108962  tst        r1, r3
00108964  mov.w      r1, #-0x40000000
00108968  it         eq
0010896a  addeq      r6, #2
0010896c  lsrs       r1, r6
0010896e  tst        r1, r3
00108970  it         eq
00108972  addeq      r6, #1
00108974  rsb.w      sl, r6, #0x10
00108978  b          #0x108980
0010897a  nop        
0010897c  mov.w      sl, #0xa
00108980  add.w      r6, r5, sl, lsl #1
00108984  sub.w      r1, r8, sl, lsl #1
00108988  lsr.w      fp, lr, r6
0010898c  cmp.w      r1, #-1
00108990  it         gt
00108992  lslgt.w    fp, lr, r1
00108996  add        r1, sp, #8
00108998  ldr.w      r0, [r1, r0, lsl #2]
0010899c  movs       r1, #1
0010899e  add.w      r0, r1, r0, asr #12
001089a2  asr.w      r1, r3, sl
001089a6  adds       r1, #1
001089a8  muls       r1, r1, r1
001089aa  lsrs       r6, r1, #0xd
001089ac  bfc        r1, #0xd, #0x13
001089b0  muls       r1, r0, r1
001089b2  muls       r6, r0, r6
001089b4  add.w      r1, r6, r1, asr #13
001089b8  cmp        r1, fp
001089ba  ble        #0x1089fa
001089bc  mul        r6, r3, r2
001089c0  asrs       r1, r3, #8
001089c2  cmp.w      r3, #0x800000
001089c6  asr.w      r8, r6, #8
001089ca  it         ge
001089cc  mulge      r8, r1, r2
001089d0  asr.w      r1, r8, sl
001089d4  adds       r1, #1
001089d6  muls       r1, r1, r1
001089d8  lsrs       r3, r1, #0xd
001089da  bfc        r1, #0xd, #0x13
001089de  muls       r1, r0, r1
001089e0  muls       r3, r0, r3
001089e2  add.w      r1, r3, r1, asr #13
001089e6  mov        r3, r8
001089e8  cmp        r1, fp
001089ea  bgt        #0x1089bc
001089ec  add        r0, sp, #0x30
001089ee  mvn        r5, #0x15
001089f2  str.w      r8, [r0, ip, lsl #2]
001089f6  mov.w      r8, #0x16
001089fa  cmp.w      ip, #0xa
001089fe  mov        r0, ip
00108a00  add.w      sl, sp, #0x30
00108a04  bne        #0x108944
00108a06  ldr        r2, [sp, #0x34]
00108a08  ldrd       r7, r8, [sp]
00108a0c  movs       r0, #0
00108a0e  nop        
00108a10  add.w      r3, sl, r0, lsl #2
00108a14  adds       r0, #1
00108a16  ldr        r1, [r3, #8]
00108a18  cmp        r2, r1
00108a1a  it         gt
00108a1c  strgt      r1, [r3, #4]
00108a1e  mov        r2, r1
00108a20  cmp        r0, #9
00108a22  bne        #0x108a10
00108a24  ldr        r0, [sp, #0x58]
00108a26  movs       r1, #0x7f
00108a28  movs       r3, #0
00108a2a  movs       r6, #0
00108a2c  str        r0, [r7, #8]
00108a2e  ldrd       r2, r0, [sp, #0x30]
00108a32  add.w      r1, r1, r2, lsl #4
00108a36  subs       r2, r0, r2
00108a38  lsl.w      ip, r2, r8
00108a3c  ldrsh.w    r5, [r4, r3, lsl #1]
00108a40  asrs       r2, r1, #7
00108a42  muls       r2, r5, r2
00108a44  cmp.w      r2, #0x10000000
00108a48  blt        #0x108a50
00108a4a  movw       r5, #0x7fff
00108a4e  b          #0x108a66
00108a50  cmp.w      r2, #-0x10000000
00108a54  bge        #0x108a5c
00108a56  mov.w      r5, #0x8000
00108a5a  b          #0x108a66
00108a5c  sub.w      r2, r1, #0x7f
00108a60  asrs       r2, r2, #4
00108a62  muls       r2, r5, r2
00108a64  lsrs       r5, r2, #0x10
00108a66  adds       r6, #1
00108a68  strh.w     r5, [r4, r3, lsl #1]
00108a6c  add        r1, ip
00108a6e  sxth       r3, r6
00108a70  cmp        sb, r3
00108a72  bgt        #0x108a3c
00108a74  mov.w      lr, #1
00108a78  mul        r3, lr, sb
00108a7c  add.w      lr, lr, #1
00108a80  movs       r5, #0
00108a82  ldr.w      ip, [sl, lr, lsl #2]
00108a86  sub.w      r2, ip, r0
00108a8a  lsls       r0, r0, #4
00108a8c  lsl.w      r6, r2, r8
00108a90  movs       r2, #0
00108a92  nop        
00108a94  add        r2, r3
00108a96  asrs       r7, r0, #4
00108a98  adds       r5, #1
00108a9a  add        r0, r6
00108a9c  ldrsh.w    r1, [r4, r2, lsl #1]
00108aa0  muls       r1, r7, r1
00108aa2  lsrs       r1, r1, #0x10
00108aa4  strh.w     r1, [r4, r2, lsl #1]
00108aa8  sxth       r2, r5
00108aaa  cmp        sb, r2
00108aac  bgt        #0x108a94
00108aae  cmp.w      lr, #0xa
00108ab2  mov        r0, ip
00108ab4  bne        #0x108a78
00108ab6  movs       r0, #0
00108ab8  add        sp, #0x5c
00108aba  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108abe  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00108ac2  sub        sp, #8
00108ac4  ldrh       r4, [r0, #0x20]
00108ac6  mov        sb, r1
00108ac8  mov        r8, r0
00108aca  movs       r7, #0
00108acc  mov        r6, sp
00108ace  mov.w      r5, #0x258
00108ad2  mov.w      sl, #0
00108ad6  nop        
00108ad8  mov        r0, sb
00108ada  movs       r1, #8
00108adc  mov        r2, r6
00108ade  mov        r3, r8
00108ae0  bl         #0x108078
00108ae4  movs       r0, #0
00108ae6  nop        
00108ae8  ldrsh.w    r1, [r6, r0, lsl #1]
00108aec  adds       r0, #1
00108aee  cmp        r0, #4
00108af0  sxtah      r2, r1, r4
00108af4  mul        r3, r2, r5
00108af8  rsb        r4, r1, r3, lsr #10
00108afc  mul        r1, r2, r2
00108b00  add.w      r7, r7, r1, lsr #6
00108b04  bne        #0x108ae8
00108b06  add.w      sl, sl, #1
00108b0a  add.w      sb, sb, #0x10
00108b0e  cmp.w      sl, #0xa
00108b12  blo        #0x108ad8
00108b14  movs       r0, #0
00108b16  strh.w     r4, [r8, #0x20]
00108b1a  cmp.w      r7, #0x10000
00108b1e  mov.w      r1, #-0x1000000
00108b22  mov.w      r2, #-0x80000000
00108b26  it         lo
00108b28  movlo      r0, #1
00108b2a  lsls       r0, r0, #4
00108b2c  lsrs       r1, r0
00108b2e  tst        r1, r7
00108b30  mov.w      r1, #-0x10000000
00108b34  it         eq
00108b36  addeq      r0, #8
00108b38  lsrs       r1, r0
00108b3a  tst        r1, r7
00108b3c  mov.w      r1, #-0x40000000
00108b40  it         eq
00108b42  addeq      r0, #4
00108b44  lsrs       r1, r0
00108b46  tst        r1, r7
00108b48  it         eq
00108b4a  addeq      r0, #2
00108b4c  sxth       r1, r0
00108b4e  lsr.w      r1, r2, r1
00108b52  tst        r1, r7
00108b54  it         eq
00108b56  addeq      r0, #1
00108b58  ldrsh.w    r4, [r8, #0x22]
00108b5c  mov.w      r1, #0x7800
00108b60  sub.w      r5, r1, r0, lsl #11
00108b64  cmp        r4, #0xf9
00108b66  itt        le
00108b68  addle      r4, #1
00108b6a  strhle.w   r4, [r8, #0x22]
00108b6e  smulbb     r7, r5, r5
00108b72  ldrsh.w    r0, [r8, #0x2e]
00108b76  rsb        r0, r0, r0, lsl #4
00108b7a  sxtah      r0, r0, r5
00108b7e  lsrs       r0, r0, #4
00108b80  strh.w     r0, [r8, #0x2e]
00108b84  smulbb     r0, r0, r0
00108b88  ldr.w      r1, [r8, #0x30]
00108b8c  rsb        r1, r1, r1, lsl #4
00108b90  add.w      r1, r1, r7, lsr #12
00108b94  asrs       r1, r1, #4
00108b96  rsb        r0, r0, r1, lsl #12
00108b9a  str.w      r1, [r8, #0x30]
00108b9e  bl         #0x1081f0
00108ba2  strh.w     r0, [r8, #0x34]
00108ba6  uxth       r0, r4
00108ba8  movw       r6, #0x7fff
00108bac  cmp        r0, r6
00108bae  it         ne
00108bb0  addne      r0, r4, #1
00108bb2  lsls       r1, r0, #0x10
00108bb4  beq        #0x108bdc
00108bb6  lsrs       r3, r7, #0xc
00108bb8  ldrsh.w    r7, [r8, #0x26]
00108bbc  sxth       r1, r4
00108bbe  sxth       r2, r5
00108bc0  sxth       r0, r0
00108bc2  smlabb     r2, r7, r1, r2
00108bc6  sdiv       r6, r2, r0
00108bca  strh.w     r6, [r8, #0x26]
00108bce  ldr.w      r2, [r8, #0x28]
00108bd2  mla        r1, r2, r1, r3
00108bd6  sdiv       r0, r1, r0
00108bda  b          #0x108be4
00108bdc  strh.w     r6, [r8, #0x26]
00108be0  mvn        r0, #0x80000000
00108be4  smulbb     r1, r6, r6
00108be8  str.w      r0, [r8, #0x28]
00108bec  rsb        r0, r1, r0, lsl #12
00108bf0  bl         #0x1081f0
00108bf4  lsls       r1, r0, #0x10
00108bf6  strh.w     r0, [r8, #0x2c]
00108bfa  beq        #0x108c0e
00108bfc  subs       r1, r5, r6
00108bfe  sxth       r0, r0
00108c00  sxth       r1, r1
00108c02  add.w      r1, r1, r1, lsl #1
00108c06  lsls       r1, r1, #0xc
00108c08  sdiv       r0, r1, r0
00108c0c  b          #0x108c12
00108c0e  mvn        r0, #0x80000000
00108c12  ldrsh.w    r1, [r8, #0x24]
00108c16  mov.w      r2, #0xd000
00108c1a  muls       r1, r2, r1
00108c1c  movw       r2, #0xf800
00108c20  add.w      r0, r0, r1, lsr #10
00108c24  movt       r2, #0xffff
00108c28  sbfx       r1, r0, #6, #0x10
00108c2c  cmn.w      r1, #0x800
00108c30  it         gt
00108c32  lsrgt      r2, r0, #6
00108c34  lsrs       r0, r0, #6
00108c36  lsls       r0, r0, #0x10
00108c38  cmp.w      r0, #0x8000000
00108c3c  it         gt
00108c3e  movgt.w    r2, #0x800
00108c42  strh.w     r2, [r8, #0x24]
00108c46  sxth       r0, r2
00108c48  add        sp, #8
00108c4a  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00108c4e  movs       r1, #0x14
00108c50  movw       r3, #0xa2e9
00108c54  strh       r1, [r0, #0x34]
00108c56  movt       r3, #0x2e8b
00108c5a  ldrd       r1, r2, [r0, #0x1c]
00108c5e  strd       r1, r2, [r0, #0x38]
00108c62  ldrh       r1, [r0, #4]
00108c64  add.w      r2, r1, r1, lsl #2
00108c68  adds       r2, #5
00108c6a  sxth       r2, r2
00108c6c  smmul      r2, r2, r3
00108c70  asrs       r3, r2, #1
00108c72  add.w      r2, r3, r2, lsr #31
00108c76  adds       r2, #4
00108c78  sxth       r3, r2
00108c7a  cmp        r3, #4
00108c7c  it         le
00108c7e  movle      r2, #4
00108c80  ldrh       r3, [r0, #8]
00108c82  cmp        r3, #3
00108c84  it         eq
00108c86  moveq      r2, r1
00108c88  strh       r2, [r0, #0x36]
00108c8a  bx         lr
00108c8c  push       {r7, lr}
00108c8e  sub        sp, #0x10
00108c90  ldr        r2, [r0], #0xc0
00108c94  movs       r3, #0
00108c96  strd       r2, r3, [sp, #4]
00108c9a  ldr        r3, [sp, #0x18]
00108c9c  bl         #0x108624
00108ca0  add        sp, #0x10
00108ca2  pop        {r7, pc}
00108ca4  push       {r4, lr}
00108ca6  sub        sp, #8
00108ca8  cbz        r0, #0x108cd4
00108caa  ldrh       r3, [r0, #0x12]
00108cac  cmp        r3, #0x2a
00108cae  bne        #0x108cce
00108cb0  tst.w      r2, #0xfe
00108cb4  bne        #0x108cc8
00108cb6  lsls       r3, r1, #0x10
00108cb8  lsr.w      lr, r1, #0x10
00108cbc  cmp.w      r3, #0x1f0000
00108cc0  strh.w     lr, [r0, #4]
00108cc4  strb       r2, [r0, #0xa]
00108cc6  bls        #0x108cdc
00108cc8  movw       r1, #0x4654
00108ccc  b          #0x108cd2
00108cce  movw       r1, #0x4652
00108cd2  strh       r1, [r0, #0x14]
00108cd4  mov.w      r0, #-1
00108cd8  add        sp, #8
00108cda  pop        {r4, pc}
00108cdc  strh       r1, [r0, #6]
00108cde  movs       r3, #0x14
00108ce0  ldrh.w     ip, [r0, #8]
00108ce4  cmp.w      ip, #3
00108ce8  itt        eq
00108cea  addeq      lr, r1
00108cec  strheq.w   lr, [r0, #4]
00108cf0  strh       r3, [r0, #0x34]
00108cf2  ldrd       r3, r4, [r0, #0x1c]
00108cf6  strd       r3, r4, [r0, #0x38]
00108cfa  add.w      r3, lr, lr, lsl #2
00108cfe  movw       r4, #0xa2e9
00108d02  adds       r3, #5
00108d04  movt       r4, #0x2e8b
00108d08  sxth       r3, r3
00108d0a  smmul      r3, r3, r4
00108d0e  asrs       r4, r3, #1
00108d10  add.w      r3, r4, r3, lsr #31
00108d14  adds       r3, #4
00108d16  sxth       r4, r3
00108d18  cmp        r4, #4
00108d1a  it         le
00108d1c  movle      r3, #4
00108d1e  cmp.w      ip, #3
00108d22  it         eq
00108d24  moveq      r3, lr
00108d26  strh       r3, [r0, #0x36]
00108d28  sxth.w     lr, lr
00108d2c  sxth.w     ip, r1
00108d30  adds       r0, #0xcc
00108d32  sxth       r3, r3
00108d34  mov        r1, lr
00108d36  str        r3, [sp]
00108d38  uxtb       r3, r2
00108d3a  mov        r2, ip
00108d3c  bl         #0x1082a2
00108d40  adds       r1, r0, #1
00108d42  it         ne
00108d44  movne      r0, #0
00108d46  add        sp, #8
00108d48  pop        {r4, pc}
00108d4a  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108d4e  sub        sp, #4
00108d50  mov        r8, r1
00108d52  movs       r7, #0
00108d54  mov        r4, r0
00108d56  mov.w      sl, #0x1f400
00108d5a  mov.w      r5, #0x3c000000
00108d5e  mov.w      fp, #0x30000
00108d62  subs       r1, r3, #3
00108d64  mov        r6, r3
00108d66  mov        sb, r2
00108d68  strh.w     r7, [r0, #0x184]
00108d6c  strh.w     r3, [r0, #0x14e]
00108d70  strh.w     r7, [r0, #0x14c]
00108d74  strd       fp, r5, [r4, #0x170]
00108d78  strd       sl, r5, [r4, #0x178]
00108d7c  str.w      sl, [r4, #0x180]
00108d80  it         ne
00108d82  movne      r1, #1
00108d84  mov.w      r0, #0x10000
00108d88  lsls       r1, r1, #0x1b
00108d8a  strd       r1, r7, [r4, #0xc0]
00108d8e  str.w      r0, [r4, #0xc8]
00108d92  add.w      r0, r4, #0x150
00108d96  movs       r1, #0x20
00108d98  bl         #0x10ab22
00108d9c  uxth       r0, r6
00108d9e  cmp        r0, #3
00108da0  bhi        #0x108e74
00108da2  ldr        r0, [sp, #0x28]
00108da4  strh.w     r7, [r4, #0xbc]
00108da8  movs       r1, #0x20
00108daa  str        r0, [r4]
00108dac  add.w      r0, r4, #0x88
00108db0  strh       r6, [r4, #8]
00108db2  strd       fp, r5, [r4, #0xa8]
00108db6  strd       sl, r5, [r4, #0xb0]
00108dba  str.w      sl, [r4, #0xb8]
00108dbe  bl         #0x10ab22
00108dc2  subs       r5, r6, #2
00108dc4  movw       r1, #0x154
00108dc8  mov.w      r0, #0x7f
00108dcc  it         ne
00108dce  movne      r5, r8
00108dd0  cmp        r6, #2
00108dd2  mov        r6, sb
00108dd4  movt       r1, #0x208
00108dd8  strh.w     r7, [r4, #0x84]
00108ddc  itt        eq
00108dde  moveq      r6, #0xff
00108de0  moveq.w    sb, #0x7f
00108de4  str.w      sb, [r4, #0x5c]
00108de8  strh.w     r7, [r4, #0x60]
00108dec  strh.w     r7, [r4, #0x4e]
00108df0  str.w      r7, [r4, #0x4a]
00108df4  str.w      r7, [r4, #0x46]
00108df8  strd       r1, r7, [r4, #0x50]
00108dfc  mov.w      r1, #0x190
00108e00  strh.w     r7, [r4, #0x58]
00108e04  str.w      r1, [r4, #0x42]
00108e08  subs       r1, r6, r5
00108e0a  strd       r0, sb, [r4, #0x64]
00108e0e  movs       r0, #1
00108e10  add.w      r1, r6, r1, asr #2
00108e14  subs       r2, r1, r5
00108e16  strd       r1, r6, [r4, #0x6c]
00108e1a  strd       r1, r5, [r4, #0x74]
00108e1e  movs       r1, #3
00108e20  add.w      r2, r2, r2, lsl #2
00108e24  movt       r1, #9
00108e28  lsls       r2, r2, #1
00108e2a  add.w      r2, r5, r2, asr #8
00108e2e  strd       r2, r6, [r4, #0x7c]
00108e32  strb       r0, [r4, #0x10]
00108e34  movs       r0, #0x2a
00108e36  strh       r0, [r4, #0x12]
00108e38  str        r1, [r4, #0xc]
00108e3a  mov        r0, r4
00108e3c  ldrh       r2, [r4, #0x10]
00108e3e  bl         #0x108ca4
00108e42  adds       r0, #1
00108e44  beq        #0x108e6e
00108e46  movs       r0, #0
00108e48  cmp        r6, r5
00108e4a  mov.w      r1, #0
00108e4e  lsr.w      r2, r6, #0x1a
00108e52  strh.w     r0, [r4, #0x188]
00108e56  it         le
00108e58  movle      r1, #1
00108e5a  cmp.w      r0, r6, lsr #26
00108e5e  it         ne
00108e60  movne      r2, #1
00108e62  orr.w      r0, r1, r2
00108e66  rsbs       r0, r0, #0
00108e68  add        sp, #4
00108e6a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108e6e  movw       r0, #0x4650
00108e72  strh       r0, [r4, #0x14]
00108e74  mov.w      r0, #-1
00108e78  add        sp, #4
00108e7a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108e7e  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108e82  sub        sp, #0x1c
00108e84  ldr.w      ip, [r0]
00108e88  ldr.w      sl, [r0, #0x10]
00108e8c  add.w      r5, r1, r2, lsl #1
00108e90  mov        sb, r2
00108e92  strh.w     ip, [sl]
00108e96  add.w      lr, sl, #2
00108e9a  lsl.w      r6, ip, #1
00108e9e  ldr.w      r3, [sl, #0x504]
00108ea2  strd       lr, r1, [sp, #0xc]
00108ea6  strd       r2, r6, [sp, #0x14]
00108eaa  nop        
00108eac  mov        r0, r6
00108eae  cmp        ip, r3
00108eb0  it         gt
00108eb2  movgt      r0, ip
00108eb4  sub.w      r8, r0, r3
00108eb8  sub.w      r0, r2, sb
00108ebc  cmp        r8, sb
00108ebe  add.w      fp, r1, r0, lsl #1
00108ec2  ble        #0x108ee8
00108ec4  lsl.w      r0, sb, #1
00108ec8  mov        r8, sb
00108eca  cmp        r0, #1
00108ecc  blt        #0x108f32
00108ece  add.w      r0, lr, r3, lsl #1
00108ed2  movs       r3, #0
00108ed4  sub.w      r7, r3, sb, lsl #1
00108ed8  ldrb       r3, [r5, r7]
00108eda  adds       r7, #1
00108edc  strb       r3, [r0], #1
00108ee0  bne        #0x108ed8
00108ee2  mov        r8, sb
00108ee4  b          #0x108f32
00108ee6  nop        
00108ee8  lsl.w      r0, r8, #1
00108eec  cmp        r0, #1
00108eee  blt        #0x108f08
00108ef0  add.w      r1, lr, r3, lsl #1
00108ef4  mov        r2, fp
00108ef6  nop        
00108ef8  ldrb       r3, [r2], #1
00108efc  subs       r0, #1
00108efe  strb       r3, [r1], #1
00108f02  bne        #0x108ef8
00108f04  ldr.w      r3, [sl, #0x504]
00108f08  ldr.w      r0, [sl, #0x51c]
00108f0c  movs       r1, #0
00108f0e  mov        r4, ip
00108f10  ldr        r2, [r0], #0xc0
00108f14  str        r1, [sp, #8]
00108f16  str        r2, [sp, #4]
00108f18  sub.w      r2, r8, ip
00108f1c  adds       r1, r2, r3
00108f1e  add.w      r1, sl, r1, lsl #1
00108f22  adds       r1, #2
00108f24  mov        r3, r1
00108f26  bl         #0x108624
00108f2a  ldr        r2, [sp, #0x14]
00108f2c  ldrd       lr, r1, [sp, #0xc]
00108f30  mov        ip, r4
00108f32  ldr.w      r0, [sl, #0x504]
00108f36  ldr.w      r3, [sl, #0x508]
00108f3a  add        r0, r8
00108f3c  cmp        ip, r3
00108f3e  str.w      r0, [sl, #0x504]
00108f42  mov        r0, r6
00108f44  it         gt
00108f46  movgt      r0, ip
00108f48  subs       r0, r0, r3
00108f4a  cmp        r8, r0
00108f4c  bge        #0x108f6c
00108f4e  lsl.w      r0, r8, #1
00108f52  cmp        r0, #1
00108f54  blt        #0x108fa0
00108f56  add.w      r7, lr, r3, lsl #1
00108f5a  nop        
00108f5c  ldrb       r3, [r7], #1
00108f60  subs       r0, #1
00108f62  strb       r3, [fp], #1
00108f66  bne        #0x108f5c
00108f68  b          #0x108fa0
00108f6a  nop        
00108f6c  lsls       r7, r0, #1
00108f6e  cmp        r7, #1
00108f70  blt        #0x108f84
00108f72  add.w      r6, lr, r3, lsl #1
00108f76  mov        r3, fp
00108f78  ldrb       r4, [r6], #1
00108f7c  subs       r7, #1
00108f7e  strb       r4, [r3], #1
00108f82  bne        #0x108f78
00108f84  sub.w      r3, r8, r0
00108f88  lsls       r4, r3, #1
00108f8a  cmp        r4, #1
00108f8c  blt        #0x108fa0
00108f8e  add.w      r0, fp, r0, lsl #1
00108f92  mov        r6, lr
00108f94  ldrb       r3, [r6], #1
00108f98  subs       r4, #1
00108f9a  strb       r3, [r0], #1
00108f9e  bne        #0x108f94
00108fa0  ldr.w      r0, [sl, #0x508]
00108fa4  ldr.w      r3, [sl, #0x504]
00108fa8  ldr        r6, [sp, #0x18]
00108faa  sub.w      sb, sb, r8
00108fae  add        r0, r8
00108fb0  cmp        r3, r6
00108fb2  str.w      r0, [sl, #0x508]
00108fb6  itt        eq
00108fb8  moveq      r3, #0
00108fba  streq.w    r3, [sl, #0x504]
00108fbe  cmp        r0, r6
00108fc0  itt        eq
00108fc2  moveq      r0, #0
00108fc4  streq.w    r0, [sl, #0x508]
00108fc8  cmp.w      sb, #0
00108fcc  bgt.w      #0x108eac
00108fd0  movs       r0, #0
00108fd2  add        sp, #0x1c
00108fd4  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00108fd8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00108fdc  sub        sp, #4
00108fde  ldr.w      fp, [r0, #4]
00108fe2  mov        r7, r0
00108fe4  mov        r4, r3
00108fe6  mov        sl, r2
00108fe8  mov        sb, r1
00108fea  sub.w      r0, fp, #0x1f40
00108fee  cmp.w      r0, #0x1f40
00108ff2  bhs        #0x108ffa
00108ff4  mov.w      fp, #0x1f40
00108ff8  b          #0x109014
00108ffa  sub.w      r0, fp, #0x3e80
00108ffe  cmp.w      r0, #0x3e80
00109002  bhs        #0x10900a
00109004  mov.w      fp, #0x3e80
00109008  b          #0x109014
0010900a  cmp.w      fp, #0x7d00
0010900e  it         ge
00109010  movge.w    fp, #0x7d00
00109014  mov        r0, sb
00109016  movs       r1, #0x14
00109018  bl         #0x10aade
0010901c  ldr        r0, [r7, #0xc]
0010901e  bic        r0, r0, #1
00109022  cmp        r0, #2
00109024  bne        #0x1090da
00109026  mov        r0, sl
00109028  mov.w      r1, #0x520
0010902c  bl         #0x10aade
00109030  str.w      sl, [sb, #0x10]
00109034  movw       r0, #0xb114
00109038  movs       r1, #0
0010903a  ldr        r3, [r7]
0010903c  movt       r0, #0x10
00109040  ldr.w      r2, [r0, r1, lsl #2]
00109044  cmp        r3, r2
00109046  bgt        #0x109056
00109048  adds       r1, #1
0010904a  cmp        r1, #0x21
0010904c  blo        #0x109040
0010904e  it         eq
00109050  moveq      r1, #0x20
00109052  ldr.w      r2, [r0, r1, lsl #2]
00109056  mov        ip, r4
00109058  ldr        r4, [r7, #0x14]
0010905a  sub.w      r5, r1, #0x10
0010905e  lsl.w      r8, r2, #2
00109062  asrs       r3, r4, #0x1f
00109064  cmp.w      r4, r2, lsl #2
00109068  add.w      r6, r4, r3, lsr #30
0010906c  mov        r3, r4
0010906e  it         gt
00109070  asrgt      r3, r6, #2
00109072  movs       r6, #0
00109074  cmp        r5, #3
00109076  it         le
00109078  movle      r5, #3
0010907a  nop        
0010907c  ldr.w      r1, [r0, r6, lsl #2]
00109080  cmp        r3, r1
00109082  bgt        #0x10908e
00109084  adds       r6, #1
00109086  cmp        r6, #0x21
00109088  blo        #0x10907c
0010908a  it         eq
0010908c  moveq      r6, #0x20
0010908e  ldrsh.w    r3, [r7, #0xc]
00109092  mov        r0, ip
00109094  movs       r1, #0
00109096  movs       r2, #0xff
00109098  str.w      ip, [sl, #0x51c]
0010909c  str.w      fp, [sp]
001090a0  movs       r7, #0
001090a2  bl         #0x108d4a
001090a6  movs       r0, #0x10
001090a8  cmp        r4, r8
001090aa  mov.w      r2, #1
001090ae  it         gt
001090b0  movgt      r0, #0x1c
001090b2  subs       r0, r0, r6
001090b4  pkhbt      r1, r5, r0, lsl #0x10
001090b8  ldr.w      r0, [sl, #0x51c]
001090bc  bl         #0x108ca4
001090c0  cmp.w      fp, #0x1f40
001090c4  str.w      r7, [sl, #0x514]
001090c8  beq        #0x1090de
001090ca  cmp.w      fp, #0x7d00
001090ce  beq        #0x1090d6
001090d0  cmp.w      fp, #0x3e80
001090d4  bne        #0x1090ee
001090d6  movs       r0, #0xa0
001090d8  b          #0x1090e0
001090da  movs       r7, #0
001090dc  b          #0x1090ee
001090de  movs       r0, #0x50
001090e0  str.w      r0, [sb]
001090e4  str.w      r0, [sl, #0x504]
001090e8  str.w      r7, [sl, #0x508]
001090ec  mov        r7, sb
001090ee  mov        r0, r7
001090f0  add        sp, #4
001090f2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001090f6  movs       r0, r0
001090f8  cmp.w      r1, r0, asr #7
001090fc  ble        #0x10911e
001090fe  movw       r2, #0xffff
00109102  movt       r2, #7
00109106  add.w      r2, r2, #0x780000
0010910a  cmp        r1, r2
0010910c  itt        gt
0010910e  asrgt      r0, r0, #8
00109110  asrgt      r1, r1, #8
00109112  cmp.w      r1, #0x80000
00109116  blt        #0x109124
00109118  lsrs       r1, r1, #4
0010911a  asrs       r0, r0, #4
0010911c  b          #0x10912a
0010911e  movw       r0, #0x7fff
00109122  b          #0x10913c
00109124  cmp.w      r1, #0x8000
00109128  blt        #0x10912e
0010912a  lsrs       r1, r1, #4
0010912c  asrs       r0, r0, #4
0010912e  sbfx       r2, r1, #1, #0xf
00109132  sxth       r1, r1
00109134  add.w      r0, r2, r0, lsl #8
00109138  sdiv       r0, r0, r1
0010913c  sxth       r0, r0
0010913e  bx         lr
00109140  cmp.w      r1, r0, asr #15
00109144  ble        #0x109166
00109146  movw       r2, #0xffff
0010914a  movt       r2, #7
0010914e  add.w      r2, r2, #0x780000
00109152  cmp        r1, r2
00109154  itt        gt
00109156  asrgt      r0, r0, #8
00109158  asrgt      r1, r1, #8
0010915a  cmp.w      r1, #0x80000
0010915e  blt        #0x10916c
00109160  lsrs       r1, r1, #4
00109162  asrs       r0, r0, #4
00109164  b          #0x109172
00109166  movw       r0, #0x7fff
0010916a  b          #0x109180
0010916c  cmp.w      r1, #0x8000
00109170  blt        #0x109176
00109172  lsrs       r1, r1, #4
00109174  asrs       r0, r0, #4
00109176  sxth       r1, r1
00109178  rsb        r0, r0, r0, lsl #15
0010917c  sdiv       r0, r0, r1
00109180  sxth       r0, r0
00109182  bx         lr
00109184  movs       r2, #0
00109186  lsrs       r1, r0, #0x10
00109188  cmp.w      r2, r0, lsr #16
0010918c  it         ne
0010918e  movne      r1, #1
00109190  it         ne
00109192  lsrne      r0, r0, #0x10
00109194  lsls       r1, r1, #4
00109196  cmp        r0, #0xff
00109198  itt        hi
0010919a  addhi      r1, #8
0010919c  lsrhi      r0, r0, #8
0010919e  cmp        r0, #0xf
001091a0  itt        hi
001091a2  addhi      r1, #4
001091a4  lsrhi      r0, r0, #4
001091a6  cmp        r0, #3
001091a8  itt        hi
001091aa  addhi      r1, #2
001091ac  lsrhi      r0, r0, #2
001091ae  cmp        r0, #1
001091b0  it         hi
001091b2  addhi      r1, #1
001091b4  sxth       r0, r1
001091b6  bx         lr
001091b8  movs       r2, #0
001091ba  lsrs       r1, r0, #0x10
001091bc  cmp.w      r2, r0, lsr #16
001091c0  it         ne
001091c2  movne      r1, #1
001091c4  it         ne
001091c6  lsrne      r0, r0, #0x10
001091c8  lsls       r1, r1, #3
001091ca  cmp        r0, #0xff
001091cc  itt        hi
001091ce  addhi      r1, #4
001091d0  lsrhi      r0, r0, #8
001091d2  cmp        r0, #0xf
001091d4  itt        hi
001091d6  addhi      r1, #2
001091d8  lsrhi      r0, r0, #4
001091da  cmp        r0, #3
001091dc  it         hi
001091de  addhi      r1, #1
001091e0  mov        r0, r1
001091e2  bx         lr
001091e4  cmp.w      r0, #0x7800
001091e8  itt        ge
001091ea  mvnge      r0, #0x80000000
001091ee  bxge       lr
001091f0  cmn.w      r0, #0x7800
001091f4  itt        lt
001091f6  movlt      r0, #0
001091f8  bxlt       lr
001091fa  movw       r2, #0x3ff8
001091fe  asrs       r1, r0, #0xb
00109200  movw       r3, #0xe8e
00109204  and.w      r0, r2, r0, lsl #3
00109208  movw       r2, #0x515
0010920c  muls       r2, r0, r2
0010920e  add.w      r2, r3, r2, lsr #14
00109212  movs       r3, #0
00109214  muls       r2, r0, r2
00109216  movt       r3, #0x1fff
0010921a  and.w      r2, r3, r2, lsl #2
0010921e  add.w      r2, r2, #0x2c000000
00109222  add.w      r2, r2, #0x5c0000
00109226  lsrs       r2, r2, #0x10
00109228  muls       r0, r2, r0
0010922a  movs       r2, #0
0010922c  movt       r2, #0x7fff
00109230  and.w      r0, r2, r0, lsl #2
00109234  add.w      r0, r0, #0x40000000
00109238  asrs       r2, r0, #0x10
0010923a  mvn        r0, #1
0010923e  subs       r1, r0, r1
00109240  rsbs       r0, r1, #0
00109242  cmp        r1, #0
00109244  lsl.w      r0, r2, r0
00109248  it         gt
0010924a  asrgt.w    r0, r2, r1
0010924e  bx         lr
00109250  movw       r1, #0x532a
00109254  cmp        r0, r1
00109256  itt        gt
00109258  mvngt      r0, #0x80000000
0010925c  bxgt       lr
0010925e  movw       r1, #0xacd6
00109262  movt       r1, #0xffff
00109266  cmp        r0, r1
00109268  itt        lt
0010926a  movlt      r0, #0
0010926c  bxlt       lr
0010926e  mov.w      r1, #0x2000
00109272  movw       r2, #0x5c55
00109276  smlabb     r0, r0, r2, r1
0010927a  sbfx       r0, r0, #0xe, #0x10
0010927e  b          #0x1091e4
00109280  push       {r7, lr}
00109282  mov.w      ip, #0
00109286  lsrs       r1, r0, #0x10
00109288  mov        r3, r0
0010928a  cmp.w      ip, r0, lsr #16
0010928e  it         ne
00109290  movne      r1, #1
00109292  it         ne
00109294  lsrne      r3, r0, #0x10
00109296  lsls       r1, r1, #3
00109298  cmp        r3, #0xff
0010929a  itt        hi
0010929c  addhi      r1, #4
0010929e  lsrhi      r3, r3, #8
001092a0  cmp        r3, #0xf
001092a2  itt        hi
001092a4  addhi      r1, #2
001092a6  lsrhi      r3, r3, #4
001092a8  cmp        r3, #3
001092aa  it         hi
001092ac  addhi      r1, #1
001092ae  subs       r3, r1, #6
001092b0  sub.w      r2, ip, r3, lsl #1
001092b4  lsl.w      lr, r3, #1
001092b8  cmp        r3, #0
001092ba  movw       r3, #0x41b0
001092be  rsb.w      r1, r1, #0xd
001092c2  lsl.w      r2, r0, r2
001092c6  it         gt
001092c8  asrgt.w    r2, r0, lr
001092cc  movs       r0, #0
001092ce  cmp        r1, #0
001092d0  movt       r0, #0xcead
001092d4  smlabb     r0, r3, r2, r0
001092d8  movw       r3, #0
001092dc  smultb     r0, r0, r2
001092e0  movt       r3, #0xffff
001092e4  and.w      r0, r3, r0, lsl #2
001092e8  add.w      r0, r0, #0x52000000
001092ec  add.w      r0, r0, #0xb50000
001092f0  smultb     r0, r0, r2
001092f4  rsb.w      r2, r1, #0
001092f8  and.w      r0, r3, r0, lsl #2
001092fc  add.w      r0, r0, #0xe000000
00109300  add.w      r0, r0, #0x320000
00109304  asr.w      r0, r0, #0x10
00109308  lsl.w      r2, r0, r2
0010930c  it         gt
0010930e  asrgt.w    r2, r0, r1
00109312  sxth       r0, r2
00109314  pop        {r7, pc}
00109316  cmp        r0, #0
00109318  blt        #0x10933a
0010931a  cmp.w      r0, #0x5000
0010931e  blt        #0x109340
00109320  movw       r1, #0x96bc
00109324  sbfx       r0, r0, #3, #0x10
00109328  movt       r1, #0x10
0010932c  sdiv       r0, r1, r0
00109330  movw       r1, #0x7fff
00109334  sxtah      r0, r1, r0
00109338  bx         lr
0010933a  movw       r0, #0x7fff
0010933e  bx         lr
00109340  push       {r4, lr}
00109342  movw       ip, #0xb198
00109346  movw       r2, #0x7fe0
0010934a  asrs       r1, r0, #0xa
0010934c  movw       r3, #0x7fff
00109350  movt       ip, #0x10
00109354  and.w      r2, r2, r0, lsl #5
00109358  ldrsh.w    lr, [ip, r1, lsl #1]
0010935c  add.w      r1, ip, r1, lsl #1
00109360  eors       r3, r2
00109362  ldrsh.w    r1, [r1, #2]
00109366  mul        r3, r3, lr
0010936a  smlabb     r1, r2, r1, r3
0010936e  adds       r1, #0x40
00109370  asrs       r4, r1, #7
00109372  movw       r1, #0x1a37
00109376  orr.w      r0, r1, r0, lsl #15
0010937a  bl         #0x109280
0010937e  sdiv       r0, r4, r0
00109382  lsls       r0, r0, #0x10
00109384  asrs       r0, r0, #9
00109386  pop        {r4, pc}
00109388  cmp        r0, #1
0010938a  it         le
0010938c  movle      r0, #1
0010938e  movw       r1, #0x7fff
00109392  uxth       r0, r0
00109394  udiv       r0, r1, r0
00109398  movw       r1, #0x999a
0010939c  muls       r0, r1, r0
0010939e  movs       r1, #0
001093a0  movt       r1, #0x7fff
001093a4  ands       r0, r1
001093a6  movw       r1, #0xfe00
001093aa  add.w      r0, r0, #0x2000000
001093ae  movt       r1, #0xff
001093b2  asrs       r0, r0, #0x10
001093b4  sdiv       r0, r1, r0
001093b8  sxth       r0, r0
001093ba  bx         lr
001093bc  mov.w      r1, #0x8000
001093c0  movw       r2, #0x2690
001093c4  movw       r3, #0xffff
001093c8  smlabb     r2, r0, r2, r1
001093cc  bics       r2, r3
001093ce  add.w      r2, r2, #-0x2f000000
001093d2  add.w      r2, r2, #0x590000
001093d6  smultb     r2, r2, r0
001093da  add.w      r2, r1, r2, lsl #1
001093de  bfc        r2, #0, #0x10
001093e2  sub.w      r2, r2, #0x150000
001093e6  smultb     r2, r2, r0
001093ea  add.w      r1, r1, r2, lsl #1
001093ee  mov.w      r2, #0x4000
001093f2  bfc        r1, #0, #0x10
001093f6  add.w      r1, r1, #0x7f000000
001093fa  add.w      r1, r1, #0xff0000
001093fe  smlabt     r0, r0, r1, r2
00109402  sbfx       r0, r0, #0xf, #0x10
00109406  bx         lr
00109408  push       {r4, r5, r7, lr}
0010940a  mov        r4, r0
0010940c  cmp.w      r0, #0x8000
00109410  bge        #0x10941c
00109412  sxth       r0, r4
00109414  bl         #0x1093bc
00109418  asrs       r5, r0, #1
0010941a  b          #0x10944c
0010941c  mov        r0, r4
0010941e  bl         #0x109184
00109422  movw       r5, #0x6488
00109426  cmp        r0, #0x1c
00109428  bgt        #0x10944c
0010942a  rsb.w      r1, r0, #0x1d
0010942e  subs       r0, #0xe
00109430  movw       r2, #0x7fff
00109434  lsr.w      r0, r4, r0
00109438  lsl.w      r1, r2, r1
0010943c  sxth       r0, r0
0010943e  sdiv       r0, r1, r0
00109442  sxth       r0, r0
00109444  bl         #0x1093bc
00109448  sub.w      r5, r5, r0, asr #1
0010944c  sxth       r0, r5
0010944e  pop        {r4, r5, r7, pc}
00109450  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00109454  sub        sp, #0x2c
00109456  mov        r5, r0
00109458  add.w      r0, r2, r2, lsr #31
0010945c  mov        r7, r3
0010945e  mov        r8, r2
00109460  mov        sl, r1
00109462  lsrs       r4, r0, #1
00109464  movs       r0, #0x61
00109466  smulbb     r0, r0, r4
0010946a  asrs       r0, r0, #2
0010946c  bl         #0x109408
00109470  mov        sb, r0
00109472  smulbb     r0, r4, r4
00109476  mov        r1, r0
00109478  sbfx       r0, r0, #0xf, #0x10
0010947c  bfc        r1, #0xf, #0x11
00109480  add.w      r0, r0, r0, lsl #2
00109484  add.w      r1, r1, r1, lsl #2
00109488  lsls       r0, r0, #2
0010948a  lsls       r1, r1, #2
0010948c  add.w      r0, r0, r1, lsr #15
00109490  bl         #0x109408
00109494  movs       r6, #0
00109496  cmp        r7, #1
00109498  strd       sl, r7, [r5, #0x10]
0010949c  blt.w      #0x10960e
001094a0  movw       r1, #0x68cd
001094a4  movw       r2, #0xd1b
001094a8  str        r7, [sp, #0x1c]
001094aa  mov.w      fp, #0
001094ae  mul        r1, sb, r1
001094b2  smlabb     r1, r2, r4, r1
001094b6  movw       r2, #0x11ec
001094ba  movs       r4, #0
001094bc  smlabb     r2, r0, r2, r1
001094c0  sub.w      r0, sl, #1
001094c4  sub.w      sl, sl, #2
001094c8  lsls       r1, r0, #0x10
001094ca  str        r2, [sp, #0x28]
001094cc  add.w      r1, r2, r1, asr #17
001094d0  sdiv       sb, r1, r0
001094d4  lsls       r1, r7, #0x10
001094d6  lsl.w      r0, r8, #0xf
001094da  asrs       r1, r1, #0xf
001094dc  sdiv       r0, r0, r1
001094e0  mov.w      r1, #0x8000
001094e4  add.w      r1, r1, sb, lsl #1
001094e8  asrs       r1, r1, #0x10
001094ea  str        r1, [sp, #0x14]
001094ec  mov        r1, r0
001094ee  bfc        r1, #0xf, #0x11
001094f2  str        r1, [sp, #0x24]
001094f4  sbfx       r0, r0, #0xf, #0x10
001094f8  str        r0, [sp, #0x20]
001094fa  movs       r0, #0
001094fc  str        r0, [sp, #0xc]
001094fe  movs       r0, #0
00109500  str        r0, [sp, #0x10]
00109502  movs       r0, #0
00109504  str        r0, [sp, #0x18]
00109506  movs       r0, #0
00109508  str        r0, [sp, #8]
0010950a  movs       r0, #0
0010950c  str        r0, [sp, #4]
0010950e  nop        
00109510  ldr        r0, [sp, #0x24]
00109512  mov.w      r1, #0x4000
00109516  smlabt     r0, r0, r6, r1
0010951a  ldr        r1, [sp, #0x20]
0010951c  lsrs       r0, r0, #0xf
0010951e  smlatb     r8, r6, r1, r0
00109522  movs       r0, #0x61
00109524  smulbb     r0, r0, r8
00109528  asrs       r0, r0, #2
0010952a  bl         #0x109408
0010952e  mov        r7, r0
00109530  smulbb     r0, r8, r8
00109534  mov        r1, r0
00109536  sbfx       r0, r0, #0xf, #0x10
0010953a  bfc        r1, #0xf, #0x11
0010953e  add.w      r0, r0, r0, lsl #2
00109542  add.w      r1, r1, r1, lsl #2
00109546  lsls       r0, r0, #2
00109548  lsls       r1, r1, #2
0010954a  add.w      r0, r0, r1, lsr #15
0010954e  bl         #0x109408
00109552  movw       r1, #0x68cd
00109556  movw       r2, #0xd1b
0010955a  muls       r1, r7, r1
0010955c  smlabb     r1, r2, r8, r1
00109560  movw       r2, #0x11ec
00109564  smlabb     r1, r0, r2, r1
00109568  ldr        r0, [sp, #0x28]
0010956a  cmp        r1, r0
0010956c  bgt        #0x1095f0
0010956e  sdiv       r0, r1, sb
00109572  cbnz       r4, #0x1095ac
00109574  ldr        r4, [sp, #0x18]
00109576  cmp        r4, r0
00109578  bne        #0x10957e
0010957a  movs       r4, #0
0010957c  b          #0x1095ac
0010957e  ldr        r3, [sp, #0x54]
00109580  sxth.w     r2, r8
00109584  cmp        r2, r3
00109586  ldrd       r7, r3, [sp, #0xc]
0010958a  it         lt
0010958c  movlt      r3, r7
0010958e  str        r3, [sp, #0x10]
00109590  it         lt
00109592  movlt      r7, fp
00109594  str        r7, [sp, #0xc]
00109596  it         lt
00109598  movlt      r4, r0
0010959a  str        r4, [sp, #0x18]
0010959c  mov.w      r4, #0
001095a0  it         ge
001095a2  movge      r4, #1
001095a4  ldr        r3, [sp, #8]
001095a6  strd       r3, r2, [sp, #4]
001095aa  nop        
001095ac  cmp        r0, sl
001095ae  ble        #0x1095b8
001095b0  movw       r1, #0x7fff
001095b4  mov        r0, sl
001095b6  b          #0x1095c2
001095b8  ldr        r2, [sp, #0x14]
001095ba  mls        r1, r0, sb, r1
001095be  sdiv       r1, r1, r2
001095c2  ldr        r2, [r5]
001095c4  add.w      r6, r6, #0x10000
001095c8  strb.w     r0, [r2, fp]
001095cc  movw       r2, #0x7fff
001095d0  adds       r0, #1
001095d2  ldr        r3, [r5, #8]
001095d4  subs       r2, r2, r1
001095d6  strh.w     r2, [r3, fp, lsl #1]
001095da  ldr        r2, [r5, #4]
001095dc  strb.w     r0, [r2, fp]
001095e0  ldr        r0, [r5, #0xc]
001095e2  strh.w     r1, [r0, fp, lsl #1]
001095e6  ldr        r0, [sp, #0x1c]
001095e8  add.w      fp, fp, #1
001095ec  cmp        fp, r0
001095ee  blt        #0x109510
001095f0  cbz        r4, #0x10960c
001095f2  ldr        r3, [sp, #4]
001095f4  ldrd       r1, r2, [sp, #0xc]
001095f8  ldr        r0, [sp, #0x54]
001095fa  subs       r0, r0, r3
001095fc  subs       r1, r1, r2
001095fe  muls       r0, r1, r0
00109600  ldr        r1, [sp, #8]
00109602  subs       r1, r1, r3
00109604  sdiv       r0, r0, r1
00109608  adds       r6, r0, r2
0010960a  b          #0x10960e
0010960c  movs       r6, #0
0010960e  mov        r0, r6
00109610  add        sp, #0x2c
00109612  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00109616  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010961a  ldr        r3, [r0, #0x10]
0010961c  cmp        r3, #1
0010961e  blt        #0x109630
00109620  movs       r3, #0
00109622  movs       r6, #0
00109624  str.w      r3, [r2, r6, lsl #2]
00109628  adds       r6, #1
0010962a  ldr        r5, [r0, #0x10]
0010962c  cmp        r6, r5
0010962e  blt        #0x109624
00109630  ldr        r3, [r0, #0x14]
00109632  cmp        r3, #1
00109634  it         lt
00109636  poplt.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010963a  ldrd       ip, lr, [r0]
0010963e  ldrd       r8, sb, [r0, #8]
00109642  movs       r5, #0
00109644  mov.w      sl, #0x4000
00109648  ldrsb.w    r3, [ip, r5]
0010964c  ldr.w      r6, [r1, r5, lsl #2]
00109650  ldrsh.w    r7, [r8, r5, lsl #1]
00109654  ldr.w      fp, [r2, r3, lsl #2]
00109658  lsls       r4, r6, #1
0010965a  bfc        r6, #0xf, #0x11
0010965e  smlabb     r6, r6, r7, sl
00109662  smlabt     r4, r7, r4, fp
00109666  add.w      r4, r4, r6, asr #15
0010966a  str.w      r4, [r2, r3, lsl #2]
0010966e  ldrsb.w    r4, [lr, r5]
00109672  ldr.w      r7, [r1, r5, lsl #2]
00109676  ldrsh.w    r3, [sb, r5, lsl #1]
0010967a  adds       r5, #1
0010967c  ldr.w      fp, [r2, r4, lsl #2]
00109680  lsls       r6, r7, #1
00109682  bfc        r7, #0xf, #0x11
00109686  smlabt     r6, r3, r6, fp
0010968a  smlabb     r3, r7, r3, sl
0010968e  add.w      r3, r6, r3, asr #15
00109692  str.w      r3, [r2, r4, lsl #2]
00109696  ldr        r3, [r0, #0x14]
00109698  cmp        r5, r3
0010969a  blt        #0x109648
0010969c  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001096a0  push.w     {r4, r5, r6, r7, r8, lr}
001096a4  ldr.w      ip, [r0, #0x14]
001096a8  cmp.w      ip, #1
001096ac  it         lt
001096ae  poplt.w    {r4, r5, r6, r7, r8, pc}
001096b2  ldrd       lr, r8, [r0]
001096b6  ldrd       r4, r0, [r0, #8]
001096ba  movs       r5, #0
001096bc  ldrsb.w    r7, [lr, r5]
001096c0  ldrsb.w    r3, [r8, r5]
001096c4  ldrsh.w    r6, [r4, r5, lsl #1]
001096c8  ldrsh.w    r7, [r1, r7, lsl #1]
001096cc  ldrsh.w    r3, [r1, r3, lsl #1]
001096d0  muls       r6, r7, r6
001096d2  ldrsh.w    r7, [r0, r5, lsl #1]
001096d6  smlabb     r3, r7, r3, r6
001096da  add.w      r3, r3, #0x4000
001096de  lsrs       r3, r3, #0xf
001096e0  strh.w     r3, [r2, r5, lsl #1]
001096e4  adds       r5, #1
001096e6  cmp        r5, ip
001096e8  blt        #0x1096bc
001096ea  pop.w      {r4, r5, r6, r7, r8, pc}
001096ee  push       {r4, r5, r6, r7, lr}
001096f0  sub        sp, #4
001096f2  mov        r4, r0
001096f4  ldr.w      r0, [r0, #0x84]
001096f8  add.w      r2, r2, r2, lsr #31
001096fc  asrs       r5, r2, #1
001096fe  add.w      r0, r0, r2, asr #1
00109702  cmp        r0, #1
00109704  blt        #0x109714
00109706  ldr        r2, [r4, #0x28]
00109708  movs       r3, #0x80
0010970a  nop        
0010970c  str        r3, [r2], #4
00109710  subs       r0, #1
00109712  bne        #0x10970c
00109714  movw       r3, #0x68b4
00109718  movs       r2, #0
0010971a  mov.w      r0, #0x8000
0010971e  sxth       r6, r1
00109720  movw       r7, #0x532a
00109724  strd       r2, r2, [r4, #0x50]
00109728  str        r2, [r4, #0x58]
0010972a  movw       r2, #0x5aa0
0010972e  movt       r3, #1
00109732  strd       r3, r2, [r4, #0x64]
00109736  str        r0, [r4, #0x6c]
00109738  movw       r0, #0xb0dc
0010973c  muls       r0, r5, r0
0010973e  sdiv       r0, r0, r6
00109742  sbfx       r0, r0, #4, #0xc
00109746  cmp        r0, r7
00109748  ble        #0x109750
0010974a  mvn        r0, #0xc0000000
0010974e  b          #0x109766
00109750  mov.w      r1, #0x2000
00109754  movw       r2, #0x5c55
00109758  smlabb     r0, r0, r2, r1
0010975c  sbfx       r0, r0, #0xe, #0x10
00109760  bl         #0x1091e4
00109764  asrs       r0, r0, #1
00109766  str        r0, [r4, #0x70]
00109768  movw       r0, #0xb2a0
0010976c  movt       r0, #0xfffd
00109770  muls       r0, r5, r0
00109772  sdiv       r0, r0, r6
00109776  sbfx       r0, r0, #4, #0xc
0010977a  cmp        r0, r7
0010977c  ble        #0x109784
0010977e  mvn        r0, #0xc0000000
00109782  b          #0x10979a
00109784  mov.w      r1, #0x2000
00109788  movw       r2, #0x5c55
0010978c  smlabb     r0, r0, r2, r1
00109790  sbfx       r0, r0, #0xe, #0x10
00109794  bl         #0x1091e4
00109798  asrs       r0, r0, #1
0010979a  movs       r1, #1
0010979c  strd       r0, r1, [r4, #0x74]
001097a0  mov.w      r0, #0x8000
001097a4  str        r0, [r4, #0x60]
001097a6  add        sp, #4
001097a8  pop        {r4, r5, r6, r7, pc}
001097aa  movw       r2, #0xb1c2
001097ae  str        r1, [r0, #0x40]
001097b0  movt       r2, #0x10
001097b4  ldr        r0, [r0, #0x30]
001097b6  ldrsh.w    r1, [r2, r1, lsl #1]
001097ba  str.w      r1, [r0, #0x80]
001097be  movs       r0, #0
001097c0  bx         lr
001097c2  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
001097c6  sub        sp, #0xc
001097c8  mov        r4, r0
001097ca  adds       r0, #0x88
001097cc  mov        r8, r3
001097ce  mov        r5, r1
001097d0  cmp.w      r1, #0x3e80
001097d4  str        r0, [r4, #0x30]
001097d6  bgt        #0x10980c
001097d8  movw       sb, #0xb204
001097dc  movw       sl, #0xbe08
001097e0  movw       r1, #0xba08
001097e4  movw       r7, #0xb608
001097e8  mov.w      ip, #0x80
001097ec  mov.w      lr, #0x64
001097f0  mov.w      fp, #0x18
001097f4  movs       r6, #9
001097f6  mov.w      r3, #0x200
001097fa  movt       sb, #0x10
001097fe  movt       sl, #0x10
00109802  movt       r1, #0x10
00109806  movt       r7, #0x10
0010980a  b          #0x10983e
0010980c  movw       sb, #0xc208
00109810  movw       sl, #0xda0c
00109814  movw       r1, #0xd20c
00109818  movw       r7, #0xca0c
0010981c  mov.w      ip, #0x100
00109820  mov.w      lr, #0xc8
00109824  mov.w      fp, #0x30
00109828  movs       r6, #0xa
0010982a  mov.w      r3, #0x400
0010982e  movt       sb, #0x10
00109832  movt       sl, #0x10
00109836  movt       r1, #0x10
0010983a  movt       r7, #0x10
0010983e  strd       fp, lr, [r4, #0x10c]
00109842  str.w      ip, [r4, #0x114]
00109846  stm.w      r4, {r3, r6, sb}
0010984a  strd       r7, r1, [r4, #0xc]
0010984e  strd       r7, sl, [r4, #0x14]
00109852  str        r2, [r4, #0x2c]
00109854  mov        r1, r5
00109856  mov        r2, r3
00109858  bl         #0x1096ee
0010985c  ldr        r0, [r4, #0x30]
0010985e  add.w      r1, r4, #0x48
00109862  str        r1, [r0]
00109864  ldr        r2, [r4]
00109866  str        r2, [r0, #0xc]
00109868  add.w      r2, r2, r2, lsr #31
0010986c  ldr        r1, [r4, #4]
0010986e  asrs       r3, r2, #1
00109870  mov        r2, r5
00109872  str        r1, [r0, #0x10]
00109874  ldr.w      r1, [r0, #0x84]
00109878  adds       r0, #0x90
0010987a  str.w      r8, [sp, #4]
0010987e  bl         #0x109450
00109882  ldr        r1, [r4, #0x30]
00109884  str        r0, [r1, #4]
00109886  add        sp, #0xc
00109888  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010988c  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00109890  sub        sp, #0x44
00109892  mov        ip, r1
00109894  ldr        r1, [r2]
00109896  mov        r8, r2
00109898  mov        sl, r3
0010989a  asr.w      fp, r3, #1
0010989e  str        r1, [sp, #0x34]
001098a0  movs       r1, #0
001098a2  str        r1, [r0]
001098a4  str.w      r1, [ip]
001098a8  ldr        r2, [r2, #4]
001098aa  cbz        r2, #0x1098cc
001098ac  cmp        r2, fp
001098ae  bge        #0x1098cc
001098b0  add.w      r7, r0, r2, lsl #2
001098b4  add.w      r1, ip, r2, lsl #2
001098b8  sub.w      r2, fp, r2
001098bc  movs       r3, #0
001098be  nop        
001098c0  str        r3, [r7], #4
001098c4  str        r3, [r1], #4
001098c8  subs       r2, #1
001098ca  bne        #0x1098c0
001098cc  ldr.w      r2, [r8, #0x10]
001098d0  movs       r3, #0x20
001098d2  ldr.w      r1, [r8, #0x34]
001098d6  sub.w      r6, r3, r2, lsl #1
001098da  ldr        r3, [r0]
001098dc  lsl.w      lr, r2, #1
001098e0  smull      r3, r7, r3, r3
001098e4  lsl.w      r6, r7, r6
001098e8  lsr.w      r3, r3, lr
001098ec  orrs       r3, r6
001098ee  mvn        r6, #0x1f
001098f2  add.w      r2, r6, r2, lsl #1
001098f6  cmp        r2, #0
001098f8  it         ge
001098fa  lsrge.w    r3, r7, r2
001098fe  str        r3, [r1]
00109900  cmp.w      sl, #4
00109904  blt        #0x10993e
00109906  movs       r2, #1
00109908  rsb.w      r3, lr, #0x20
0010990c  sub.w      r7, lr, #0x20
00109910  ldr.w      r5, [r0, r2, lsl #2]
00109914  ldr.w      r6, [ip, r2, lsl #2]
00109918  cmp        r7, #0
0010991a  smull      r5, r4, r5, r5
0010991e  smlal      r5, r4, r6, r6
00109922  lsl.w      r6, r4, r3
00109926  lsr.w      r5, r5, lr
0010992a  orr.w      r6, r6, r5
0010992e  it         ge
00109930  lsrge.w    r6, r4, r7
00109934  str.w      r6, [r1, r2, lsl #2]
00109938  adds       r2, #1
0010993a  cmp        r2, fp
0010993c  blt        #0x109910
0010993e  strd       r0, ip, [sp, #8]
00109942  add.w      r2, r1, fp, lsl #2
00109946  ldr.w      r0, [r8, #0x84]
0010994a  str        r0, [sp, #0x24]
0010994c  add.w      r0, r8, #0x90
00109950  str        r0, [sp, #0x18]
00109952  bl         #0x109616
00109956  sub.w      r1, fp, #1
0010995a  ldr.w      lr, [r8, #0x1c]
0010995e  ldr.w      ip, [r8, #0x34]
00109962  str.w      r8, [sp, #0x20]
00109966  cmp        r1, #2
00109968  mov        r0, r1
0010996a  str        r1, [sp, #0x1c]
0010996c  blt        #0x1099f0
0010996e  add.w      r2, lr, #4
00109972  add.w      r3, ip, #4
00109976  sub.w      r7, fp, #2
0010997a  movw       r8, #0x6666
0010997e  movw       r5, #0x666
00109982  movw       sb, #0xccd
00109986  nop        
00109988  ldr        r1, [r2]
0010998a  ldr        r4, [r3, #-0x4]
0010998e  ldr        r6, [r3]
00109990  subs       r7, #1
00109992  lsl.w      r0, r1, #1
00109996  bfc        r1, #0xf, #0x11
0010999a  mul        r1, r1, r8
0010999e  lsr.w      r1, r1, #0xf
001099a2  smlabt     r0, r8, r0, r1
001099a6  mov        r1, r4
001099a8  lsl.w      r4, r4, #1
001099ac  bfc        r1, #0xf, #0x11
001099b0  mul        r1, r5, r1
001099b4  add.w      r0, r0, r1, lsr #15
001099b8  lsl.w      r1, r6, #1
001099bc  bfc        r6, #0xf, #0x11
001099c0  mul        r6, r6, sb
001099c4  add.w      r0, r0, r6, lsr #15
001099c8  smlatb     r0, r1, sb, r0
001099cc  ldr        r1, [r3, #4]!
001099d0  mov        r6, r1
001099d2  sbfx       r1, r1, #0xf, #0x10
001099d6  bfc        r6, #0xf, #0x11
001099da  add.w      r1, r1, r4, asr #16
001099de  mul        r6, r5, r6
001099e2  add.w      r0, r0, r6, lsr #15
001099e6  mla        r0, r1, r5, r0
001099ea  str        r0, [r2], #4
001099ee  bne        #0x109988
001099f0  ldr.w      r0, [lr]
001099f4  movw       r2, #0x6666
001099f8  movw       r4, #0x199a
001099fc  ldr.w      sb, [sp, #0x20]
00109a00  lsls       r1, r0, #1
00109a02  bfc        r0, #0xf, #0x11
00109a06  muls       r0, r2, r0
00109a08  lsrs       r0, r0, #0xf
00109a0a  smlabt     r0, r2, r1, r0
00109a0e  ldr.w      r1, [ip]
00109a12  lsls       r3, r1, #1
00109a14  bfc        r1, #0xf, #0x11
00109a18  muls       r1, r4, r1
00109a1a  add.w      r0, r0, r1, lsr #15
00109a1e  smlatb     r0, r3, r4, r0
00109a22  ldr        r3, [sp, #0x1c]
00109a24  str.w      r0, [lr]
00109a28  ldr.w      r0, [lr, r3, lsl #2]
00109a2c  lsls       r1, r0, #1
00109a2e  bfc        r0, #0xf, #0x11
00109a32  muls       r0, r2, r0
00109a34  lsrs       r0, r0, #0xf
00109a36  smlabt     r0, r2, r1, r0
00109a3a  ldr.w      r1, [ip, r3, lsl #2]
00109a3e  lsls       r2, r1, #1
00109a40  bfc        r1, #0xf, #0x11
00109a44  muls       r1, r4, r1
00109a46  add.w      r0, r0, r1, lsr #15
00109a4a  smlatb     r0, r2, r4, r0
00109a4e  str.w      r0, [lr, r3, lsl #2]
00109a52  movw       r3, #0x4e1f
00109a56  ldrd       r0, r1, [sb, #0x50]
00109a5a  adds       r1, #1
00109a5c  adds       r2, r0, #1
00109a5e  cmp        r0, r3
00109a60  it         gt
00109a62  movwgt     r2, #0x4e20
00109a66  strd       r2, r1, [sb, #0x50]
00109a6a  movw       r1, #0x1212
00109a6e  ldr        r0, [sp, #0x34]
00109a70  ldr        r0, [r0, #0x20]
00109a72  cmp        r0, r1
00109a74  bne        #0x109a90
00109a76  cmp        r2, #0x32
00109a78  blt        #0x109a94
00109a7a  cmp        r2, #0x64
00109a7c  blt        #0x109afc
00109a7e  ldr.w      r0, [sb, #8]
00109a82  ldr.w      r2, [sb, #0x88]
00109a86  movs       r1, #0xc
00109a88  cmp        r0, r2
00109a8a  it         gt
00109a8c  movgt      r1, #0x28
00109a8e  b          #0x109b1e
00109a90  cmp        r2, #0x32
00109a92  bge        #0x109af8
00109a94  cmp        r2, #1
00109a96  bne        #0x109af4
00109a98  cmp.w      sl, #2
00109a9c  blt        #0x109ab6
00109a9e  ldrd       r2, r3, [sb, #0x20]
00109aa2  movs       r7, #0
00109aa4  movs       r6, #0
00109aa6  nop        
00109aa8  str.w      r7, [r3, r6, lsl #2]
00109aac  str.w      r7, [r2, r6, lsl #2]
00109ab0  adds       r6, #1
00109ab2  cmp        r6, fp
00109ab4  blt        #0x109aa8
00109ab6  ldr        r0, [sp, #0x24]
00109ab8  cmp        r0, #1
00109aba  blt        #0x109ad6
00109abc  ldr        r0, [sp, #0x24]
00109abe  ldr.w      r3, [sb, #0x2c]
00109ac2  mov        r7, fp
00109ac4  add.w      r2, r0, fp
00109ac8  ldr.w      r0, [ip, r7, lsl #2]
00109acc  adds       r7, #1
00109ace  cmp        r7, r2
00109ad0  str        r0, [r3], #4
00109ad4  blt        #0x109ac8
00109ad6  cmp.w      sl, #2
00109ada  blt        #0x109af4
00109adc  ldr.w      r2, [sb, #0x28]
00109ae0  movs       r3, #0
00109ae2  nop        
00109ae4  ldr.w      r0, [ip, r3, lsl #2]
00109ae8  lsls       r0, r0, #6
00109aea  str.w      r0, [r2, r3, lsl #2]
00109aee  adds       r3, #1
00109af0  cmp        r3, fp
00109af2  blt        #0x109ae4
00109af4  movs       r1, #1
00109af6  b          #0x109b1e
00109af8  cmp        r2, #0x64
00109afa  bge        #0x109b00
00109afc  movs       r1, #4
00109afe  b          #0x109b1e
00109b00  cmp.w      r2, #0x1f4
00109b04  bge        #0x109b0a
00109b06  movs       r1, #0xf
00109b08  b          #0x109b1e
00109b0a  cmp.w      r2, #0x3e8
00109b0e  bge        #0x109b14
00109b10  movs       r1, #0x32
00109b12  b          #0x109b1e
00109b14  movs       r1, #0x96
00109b16  cmp.w      r2, #0x7d0
00109b1a  it         lt
00109b1c  movlt      r1, #0x64
00109b1e  ldr.w      r0, [sb, #0x54]
00109b22  cmp        r0, r1
00109b24  ble        #0x109b5a
00109b26  movs       r0, #0
00109b28  cmp.w      sl, #2
00109b2c  str.w      r0, [sb, #0x54]
00109b30  blt        #0x109c02
00109b32  ldrd       r1, r2, [sb, #0x20]
00109b36  movs       r3, #0
00109b38  ldr.w      r0, [r2, r3, lsl #2]
00109b3c  ldr.w      r7, [lr, r3, lsl #2]
00109b40  cmp        r0, r7
00109b42  it         lt
00109b44  movlt      r7, r0
00109b46  str.w      r7, [r1, r3, lsl #2]
00109b4a  ldr.w      r0, [lr, r3, lsl #2]
00109b4e  str.w      r0, [r2, r3, lsl #2]
00109b52  adds       r3, #1
00109b54  cmp        r3, fp
00109b56  blt        #0x109b38
00109b58  b          #0x109b92
00109b5a  cmp.w      sl, #2
00109b5e  blt        #0x109c02
00109b60  ldrd       r1, r2, [sb, #0x20]
00109b64  movs       r3, #0
00109b66  nop        
00109b68  ldr.w      r0, [r1, r3, lsl #2]
00109b6c  ldr.w      r7, [lr, r3, lsl #2]
00109b70  cmp        r0, r7
00109b72  it         lt
00109b74  movlt      r7, r0
00109b76  str.w      r7, [r1, r3, lsl #2]
00109b7a  ldr.w      r0, [r2, r3, lsl #2]
00109b7e  ldr.w      r7, [lr, r3, lsl #2]
00109b82  cmp        r0, r7
00109b84  it         lt
00109b86  movlt      r7, r0
00109b88  str.w      r7, [r2, r3, lsl #2]
00109b8c  adds       r3, #1
00109b8e  cmp        r3, fp
00109b90  blt        #0x109b68
00109b92  mov.w      r8, #0
00109b96  cmp.w      sl, #1
00109b9a  mov.w      r1, #0
00109b9e  str.w      r8, [sb, #8]
00109ba2  it         gt
00109ba4  movgt      r1, #1
00109ba6  cmp.w      sl, #2
00109baa  blt        #0x109c0a
00109bac  ldr.w      r3, [sb, #0x38]
00109bb0  movw       r2, #0x3333
00109bb4  b          #0x109bbc
00109bb6  nop        
00109bb8  ldr.w      lr, [sb, #0x1c]
00109bbc  ldr.w      r0, [lr, r8, lsl #2]
00109bc0  lsls       r7, r0, #1
00109bc2  bfc        r0, #0xf, #0x11
00109bc6  muls       r0, r2, r0
00109bc8  lsrs       r0, r0, #0xf
00109bca  smlabt     r0, r2, r7, r0
00109bce  ldr.w      r7, [sb, #0x20]
00109bd2  ldr.w      r7, [r7, r8, lsl #2]
00109bd6  cmp        r0, r7
00109bd8  mov.w      r0, #0
00109bdc  it         gt
00109bde  movgt      r0, #1
00109be0  strb.w     r0, [r3, r8]
00109be4  ldr.w      r3, [sb, #0x38]
00109be8  ldr.w      r0, [sb, #8]
00109bec  ldrsb.w    r7, [r3, r8]
00109bf0  add.w      r8, r8, #1
00109bf4  cmp        r8, fp
00109bf6  add        r0, r7
00109bf8  str.w      r0, [sb, #8]
00109bfc  blt        #0x109bb8
00109bfe  mov        r8, r1
00109c00  b          #0x109c0c
00109c02  mov.w      r8, #0
00109c06  str.w      r8, [sb, #8]
00109c0a  movs       r0, #0
00109c0c  ldrsh.w    r1, [sb, #0x50]
00109c10  movw       r2, #0x7fff
00109c14  movs       r3, #0
00109c16  movt       r3, #0x3d7
00109c1a  sdiv       r1, r2, r1
00109c1e  lsls       r2, r1, #0x10
00109c20  cmp        r2, r3
00109c22  it         lt
00109c24  movwlt     r1, #0x3d7
00109c28  ldr        r2, [sp, #0x34]
00109c2a  movw       r3, #0x1212
00109c2e  ldr        r2, [r2, #0x20]
00109c30  cmp        r2, r3
00109c32  bne        #0x109c3e
00109c34  ldr.w      r2, [sb, #0x88]
00109c38  cmp        r0, r2
00109c3a  it         gt
00109c3c  movgt      r1, #0x3d
00109c3e  cmp.w      r8, #0
00109c42  beq        #0x109cb6
00109c44  movw       r2, #0x7fff
00109c48  sxth       r0, r1
00109c4a  ldr.w      r3, [sb, #0x38]
00109c4e  movs       r7, #0
00109c50  mov.w      ip, #0x7f80
00109c54  subs       r1, r2, r1
00109c56  sxth       r2, r1
00109c58  ldrb       r1, [r3, r7]
00109c5a  cbz        r1, #0x109c78
00109c5c  ldr.w      r1, [sb, #0x28]
00109c60  ldr.w      r5, [sb, #0x34]
00109c64  ldr.w      r4, [r1, r7, lsl #2]
00109c68  ldr.w      r5, [r5, r7, lsl #2]
00109c6c  add.w      r6, r4, #0x40
00109c70  cmp.w      r5, r6, asr #7
00109c74  blt        #0x109c88
00109c76  b          #0x109cae
00109c78  ldr.w      r5, [sb, #0x34]
00109c7c  ldr.w      r1, [sb, #0x28]
00109c80  ldr.w      r5, [r5, r7, lsl #2]
00109c84  ldr.w      r4, [r1, r7, lsl #2]
00109c88  lsls       r6, r4, #1
00109c8a  bfc        r4, #0xf, #0x11
00109c8e  muls       r4, r2, r4
00109c90  asrs       r4, r4, #0xf
00109c92  smlabt     r6, r2, r6, r4
00109c96  and.w      r4, ip, r5, lsl #7
00109c9a  lsrs       r5, r5, #8
00109c9c  muls       r4, r0, r4
00109c9e  add.w      r6, r6, r4, asr #15
00109ca2  smlabb     r6, r0, r5, r6
00109ca6  bic.w      r6, r6, r6, asr #31
00109caa  str.w      r6, [r1, r7, lsl #2]
00109cae  adds       r7, #1
00109cb0  cmp        r7, fp
00109cb2  blt        #0x109c58
00109cb4  b          #0x109cba
00109cb6  ldr.w      r1, [sb, #0x28]
00109cba  ldr        r0, [sp, #0x18]
00109cbc  add.w      r2, r1, fp, lsl #2
00109cc0  str.w      r8, [sp, #4]
00109cc4  bl         #0x109616
00109cc8  ldr        r0, [sp, #0x24]
00109cca  add.w      r4, r0, fp
00109cce  cmp        r0, #1
00109cd0  str        r4, [sp, #0x40]
00109cd2  strd       fp, sl, [sp, #0x10]
00109cd6  blt.w      #0x109df6
00109cda  ldr.w      r0, [sb, #0x28]
00109cde  mov        r8, fp
00109ce0  ldr.w      sl, [sb, #0x3c]
00109ce4  ldr.w      fp, [sb, #0x40]
00109ce8  str        r0, [sp, #0x3c]
00109cea  mov        r0, sb
00109cec  ldr.w      sb, [sb, #0x2c]
00109cf0  ldr        r0, [r0, #0x34]
00109cf2  str        r0, [sp, #0x38]
00109cf4  ldr        r1, [sp, #0x3c]
00109cf6  ldr        r0, [sp, #0x38]
00109cf8  movs       r2, #1
00109cfa  ldr.w      r1, [r1, r8, lsl #2]
00109cfe  ldr.w      r0, [r0, r8, lsl #2]
00109d02  adds       r1, #0x40
00109d04  add.w      r4, r2, r1, asr #7
00109d08  mov        r1, r4
00109d0a  bl         #0x1090f8
00109d0e  sub.w      r0, r0, #0x100
00109d12  mov.w      r1, #0x6400
00109d16  cmp.w      r0, #0x6400
00109d1a  it         ge
00109d1c  movge      r0, r1
00109d1e  str        r0, [sl], #4
00109d22  bic.w      r6, r0, r0, asr #31
00109d26  ldr        r5, [sb], #4
00109d2a  adds       r1, r5, r4
00109d2c  mov        r0, r5
00109d2e  bl         #0x109140
00109d32  muls       r0, r0, r0
00109d34  movw       r1, #0xe3d8
00109d38  sbfx       r0, r0, #0xf, #0x10
00109d3c  muls       r0, r1, r0
00109d3e  movw       r1, #0xffff
00109d42  bics       r0, r1
00109d44  movs       r1, #0
00109d46  movt       r1, #0xccd
00109d4a  add        r1, r0
00109d4c  asrs       r1, r1, #0x10
00109d4e  mul        r7, r1, r6
00109d52  movs       r1, #0
00109d54  movt       r1, #0x7332
00109d58  subs       r6, r1, r0
00109d5a  mov        r1, r4
00109d5c  mov        r0, r5
00109d5e  ldr        r4, [sp, #0x40]
00109d60  bl         #0x1090f8
00109d64  smlatb     r0, r6, r0, r7
00109d68  mov.w      r1, #0x8000
00109d6c  add.w      r8, r8, #1
00109d70  add.w      r0, r1, r0, lsl #1
00109d74  asrs       r1, r0, #0x10
00109d76  cmp.w      r1, #0x6400
00109d7a  mov.w      r1, #0x6400
00109d7e  it         lt
00109d80  asrlt      r1, r0, #0x10
00109d82  str        r1, [fp], #4
00109d86  cmp        r8, r4
00109d88  blt        #0x109cf4
00109d8a  ldr        r0, [sp, #0x24]
00109d8c  cmp        r0, #1
00109d8e  blt        #0x109dee
00109d90  ldr.w      sb, [sp, #0x20]
00109d94  ldr.w      fp, [sp, #0x10]
00109d98  movw       r2, #0x599a
00109d9c  movw       r3, #0x2666
00109da0  ldr.w      r0, [sb, #0x30]
00109da4  ldr.w      r1, [sb, #0x40]
00109da8  mov        r7, fp
00109daa  nop        
00109dac  ldrsh.w    r6, [r0]
00109db0  ldrsh      r5, [r1], #4
00109db4  adds       r7, #1
00109db6  cmp        r7, r4
00109db8  mul        r6, r2, r6
00109dbc  smlabb     r6, r5, r3, r6
00109dc0  add.w      r6, r6, #0x4000
00109dc4  lsr.w      r6, r6, #0xf
00109dc8  strh       r6, [r0], #2
00109dcc  blt        #0x109dac
00109dce  ldr        r0, [sp, #0x24]
00109dd0  ldr.w      sl, [sp, #0x14]
00109dd4  cmp        r0, #1
00109dd6  blt        #0x109df6
00109dd8  ldr.w      r1, [sb, #0x30]
00109ddc  movs       r0, #0
00109dde  mov        r2, fp
00109de0  ldrsh      r3, [r1], #2
00109de4  adds       r2, #1
00109de6  cmp        r2, r4
00109de8  add        r0, r3
00109dea  blt        #0x109de0
00109dec  b          #0x109df8
00109dee  ldrd       fp, sl, [sp, #0x10]
00109df2  ldr.w      sb, [sp, #0x20]
00109df6  movs       r0, #0
00109df8  ldrsh.w    r1, [sb, #0x84]
00109dfc  sdiv       r0, r0, r1
00109e00  sxth       r1, r0
00109e02  cmp        r1, #1
00109e04  it         le
00109e06  movle      r0, #1
00109e08  movw       r1, #0x7fff
00109e0c  uxth       r0, r0
00109e0e  udiv       r0, r1, r0
00109e12  movw       r1, #0x999a
00109e16  muls       r0, r1, r0
00109e18  movs       r1, #0
00109e1a  movt       r1, #0x7fff
00109e1e  ands       r0, r1
00109e20  movw       r1, #0xfe00
00109e24  add.w      r0, r0, #0x2000000
00109e28  movt       r1, #0xff
00109e2c  asrs       r0, r0, #0x10
00109e2e  sdiv       r0, r1, r0
00109e32  movw       r1, #0x7312
00109e36  smulbb     r0, r1, r0
00109e3a  movw       r1, #0xccd
00109e3e  add.w      r8, r1, r0, asr #15
00109e42  ldr        r0, [sp, #0x34]
00109e44  movw       r1, #0x1212
00109e48  ldr        r0, [r0, #0x20]
00109e4a  cmp        r0, r1
00109e4c  bne        #0x109e7c
00109e4e  ldr.w      r2, [sb, #0x50]
00109e52  ldrd       r1, r0, [sb, #0x7c]
00109e56  cmp        r2, #0x10
00109e58  it         lt
00109e5a  movlt.w    r8, #0x320
00109e5e  cmp        r1, #8
00109e60  blt        #0x109e80
00109e62  ldr.w      r2, [sb, #8]
00109e66  ldr.w      r3, [sb, #0x88]
00109e6a  cmp        r2, r3
00109e6c  ittt       le
00109e6e  sxthle     r0, r0
00109e70  mulle      r0, r2, r0
00109e72  ldrle.w    r1, [sb, #0x8c]
00109e76  sdiv       r0, r0, r1
00109e7a  b          #0x109e80
00109e7c  ldr.w      r0, [sb, #0x80]
00109e80  ldr        r1, [sp, #0x24]
00109e82  cmp        r1, #1
00109e84  blt.w      #0x10a14c
00109e88  ldr.w      r6, [sb, #0x28]
00109e8c  ldr.w      r7, [sb, #0x48]
00109e90  mov        sl, r4
00109e92  sxth       r5, r0
00109e94  mov.w      sb, #1
00109e98  mov        r4, fp
00109e9a  nop        
00109e9c  ldr.w      r0, [r6, r4, lsl #2]
00109ea0  adds       r0, #0x40
00109ea2  add.w      r1, sb, r0, asr #7
00109ea6  asrs       r0, r0, #7
00109ea8  bl         #0x109140
00109eac  lsls       r0, r0, #0xf
00109eae  bl         #0x109280
00109eb2  muls       r0, r5, r0
00109eb4  adds       r4, #1
00109eb6  lsrs       r0, r0, #0xf
00109eb8  cmp        r4, sl
00109eba  strh       r0, [r7], #2
00109ebe  blt        #0x109e9c
00109ec0  ldr        r0, [sp, #0x24]
00109ec2  ldr.w      sb, [sp, #0x20]
00109ec6  ldr.w      sl, [sp, #0x14]
00109eca  cmp        r0, #0
00109ecc  ble.w      #0x10a14c
00109ed0  sxth.w     r0, r8
00109ed4  ldr.w      r2, [sb, #0x4c]
00109ed8  str        r0, [sp, #0x2c]
00109eda  mov        r0, sb
00109edc  mov        sb, fp
00109ede  ldrd       r8, r6, [r0, #0x2c]
00109ee2  ldr        r1, [r0, #0x34]
00109ee4  add.w      lr, r0, #0x3c
00109ee8  str        r1, [sp, #0x28]
00109eea  ldm.w      lr, {r3, r7, lr}
00109eee  str        r2, [sp, #0x30]
00109ef0  strd       r3, lr, [sp, #0x34]
00109ef4  mov.w      r1, #0x1000000
00109ef8  str        r6, [sp, #0x3c]
00109efa  ldr        r0, [r7]
00109efc  add.w      r1, r1, r0, lsl #16
00109f00  asrs       r2, r1, #0x11
00109f02  asrs       r1, r1, #0x10
00109f04  add.w      r0, r2, r0, lsl #15
00109f08  mov.w      r2, #0x4000
00109f0c  sdiv       r6, r0, r1
00109f10  ldr        r0, [r3]
00109f12  mov.w      r1, #0x800
00109f16  add.w      r0, r1, r0, lsl #3
00109f1a  movw       r1, #0x7ff8
00109f1e  ands       r1, r0
00109f20  lsls       r0, r0, #1
00109f22  smlabb     r1, r1, r6, r2
00109f26  asrs       r1, r1, #0xf
00109f28  smlatb     r5, r0, r6, r1
00109f2c  mov        r0, r5
00109f2e  bl         #0x109316
00109f32  lsls       r1, r0, #1
00109f34  bfc        r0, #0xf, #0x11
00109f38  ldrd       lr, sl, [sp, #0x38]
00109f3c  mov.w      fp, #0x4000
00109f40  movw       ip, #0x199a
00109f44  smulbb     r0, r0, r6
00109f48  asrs       r0, r0, #0xf
00109f4a  smlabt     r1, r6, r1, r0
00109f4e  movw       r0, #0x7fff
00109f52  cmp        r1, r0
00109f54  it         ge
00109f56  movge      r1, r0
00109f58  strh.w     r1, [lr]
00109f5c  sxth       r2, r1
00109f5e  lsls       r1, r1, #0x10
00109f60  ldr.w      r6, [r8]
00109f64  cmp        r5, r0
00109f66  asr.w      r1, r1, #0xf
00109f6a  mul        r1, r2, r1
00109f6e  movw       r2, #0xcccc
00109f72  lsl.w      r4, r6, #1
00109f76  bfc        r6, #0xf, #0x11
00109f7a  asr.w      r1, r1, #0x10
00109f7e  smlabb     r6, r6, ip, fp
00109f82  mul        r1, r2, r1
00109f86  ldr        r2, [sp, #0x28]
00109f88  lsr.w      r6, r6, #0xf
00109f8c  smlatb     r6, r4, ip, r6
00109f90  add.w      r1, r1, #0x8000
00109f94  movw       ip, #0
00109f98  movw       r4, #0xffff
00109f9c  ldr.w      r2, [r2, sb, lsl #2]
00109fa0  movt       ip, #0x7fff
00109fa4  lsl.w      r3, r2, #1
00109fa8  bfc        r2, #0xf, #0x11
00109fac  smlabt     r2, r2, r1, fp
00109fb0  smlatt     r1, r1, r3, r6
00109fb4  mov.w      r3, #0x1000000
00109fb8  mov        r6, sl
00109fba  add.w      r1, r1, r2, asr #15
00109fbe  str.w      r1, [r8]
00109fc2  it         ge
00109fc4  movge      r5, r0
00109fc6  ldr        r2, [r7]
00109fc8  rsbs       r1, r5, #0
00109fca  sxth       r1, r1
00109fcc  add.w      fp, r3, r2, lsl #16
00109fd0  ldrsh.w    r2, [sl]
00109fd4  ldr.w      sl, [sp, #0x34]
00109fd8  movw       r3, #0x999a
00109fdc  cmp        r2, #1
00109fde  it         le
00109fe0  movle      r2, #1
00109fe2  uxth       r2, r2
00109fe4  udiv       r2, r0, r2
00109fe8  muls       r2, r3, r2
00109fea  movw       r3, #0xfe00
00109fee  and.w      r2, r2, ip
00109ff2  movt       r3, #0xff
00109ff6  add.w      r2, r2, #0x2000000
00109ffa  asrs       r2, r2, #0x10
00109ffc  sdiv       r2, r3, r2
0010a000  movw       r3, #0xcccc
0010a004  sxth       r2, r2
0010a006  muls       r2, r3, r2
0010a008  movs       r3, #0
0010a00a  bics       r2, r4
0010a00c  movt       r3, #0x1979
0010a010  add        r2, r3
0010a012  ldr        r3, [sp, #0x2c]
0010a014  smultb     r2, r2, r3
0010a018  lsrs       r5, r2, #0xf
0010a01a  movw       r2, #0x532a
0010a01e  cmp        r1, r2
0010a020  bgt        #0x10a066
0010a022  movw       r0, #0xacd6
0010a026  movt       r0, #0xffff
0010a02a  cmp        r1, r0
0010a02c  bge        #0x10a034
0010a02e  movs       r0, #0
0010a030  b          #0x10a064
0010a032  nop        
0010a034  mov.w      r0, #0x2000
0010a038  movw       r2, #0x5c55
0010a03c  smlabb     r0, r1, r2, r0
0010a040  sbfx       r0, r0, #0xe, #0x10
0010a044  bl         #0x1091e4
0010a048  movw       ip, #0
0010a04c  ldrd       lr, r6, [sp, #0x38]
0010a050  movw       r4, #0xffff
0010a054  cmp.w      r0, #0x10000
0010a058  movt       ip, #0x7fff
0010a05c  blt        #0x10a064
0010a05e  movw       r0, #0x7fff
0010a062  b          #0x10a066
0010a064  asrs       r0, r0, #1
0010a066  sxth       r0, r0
0010a068  asr.w      r1, fp, #0xf
0010a06c  lsls       r2, r5, #0x10
0010a06e  add.w      sl, sl, #4
0010a072  adds       r7, #4
0010a074  add.w      lr, lr, #2
0010a078  add.w      r8, r8, #4
0010a07c  adds       r6, #2
0010a07e  muls       r0, r1, r0
0010a080  mov        r3, sl
0010a082  asrs       r1, r0, #0x10
0010a084  cmp.w      r1, #0x300
0010a088  mov.w      r1, #0x300
0010a08c  it         lt
0010a08e  asrlt      r1, r0, #0x10
0010a090  sub.w      r0, ip, r5, lsl #16
0010a094  asrs       r0, r0, #8
0010a096  add.w      r0, r0, r2, asr #17
0010a09a  sxth       r2, r5
0010a09c  sdiv       r0, r0, r2
0010a0a0  ldr        r2, [sp, #0x30]
0010a0a2  sxth       r0, r0
0010a0a4  muls       r0, r1, r0
0010a0a6  mov.w      r1, #0x8000
0010a0aa  add.w      r0, r1, r0, lsl #8
0010a0ae  movw       r1, #0xff00
0010a0b2  bics       r0, r4
0010a0b4  movt       r1, #0x7f
0010a0b8  add.w      r0, r0, #0x1000000
0010a0bc  asrs       r0, r0, #0x10
0010a0be  sdiv       r0, r1, r0
0010a0c2  strh.w     r0, [r2, sb, lsl #1]
0010a0c6  ldr        r0, [sp, #0x40]
0010a0c8  add.w      sb, sb, #1
0010a0cc  cmp        sb, r0
0010a0ce  blt.w      #0x109ef0
0010a0d2  ldr        r0, [sp, #0x20]
0010a0d4  ldr        r1, [sp, #0x24]
0010a0d6  add.w      sb, r0, #0x4c
0010a0da  cmp        r1, #1
0010a0dc  blt        #0x10a142
0010a0de  str.w      sb, [sp, #0x3c]
0010a0e2  mov.w      sl, #0x4000
0010a0e6  movw       sb, #0x7fff
0010a0ea  ldrd       r5, r6, [r0, #0x44]
0010a0ee  ldr.w      r8, [sp, #0x40]
0010a0f2  ldr        r4, [sp, #0x10]
0010a0f4  ldrsh.w    r0, [r5]
0010a0f8  ldrsh.w    r1, [r6]
0010a0fc  ldrsh.w    r7, [r2, r4, lsl #1]
0010a100  cmp        r0, r1
0010a102  it         gt
0010a104  movgt      r1, r0
0010a106  lsls       r0, r1, #0xf
0010a108  strh       r1, [r5], #2
0010a10c  bl         #0x109280
0010a110  smlabb     fp, r0, r7, sl
0010a114  ldrsh      r0, [r6], #2
0010a118  sub.w      r7, sb, r7
0010a11c  lsls       r0, r0, #0xf
0010a11e  bl         #0x109280
0010a122  smlabb     r0, r0, r7, sl
0010a126  ldr        r2, [sp, #0x30]
0010a128  lsrs       r0, r0, #0xf
0010a12a  add.w      r0, r0, fp, lsr #15
0010a12e  smulbb     r0, r0, r0
0010a132  lsrs       r0, r0, #0xf
0010a134  strh.w     r0, [r2, r4, lsl #1]
0010a138  adds       r4, #1
0010a13a  cmp        r4, r8
0010a13c  blt        #0x10a0f4
0010a13e  ldr.w      sb, [sp, #0x3c]
0010a142  ldrd       r5, r4, [sp, #8]
0010a146  ldrd       fp, sl, [sp, #0x10]
0010a14a  b          #0x10a154
0010a14c  ldr        r2, [sb, #0x4c]!
0010a150  ldrd       r5, r4, [sp, #8]
0010a154  ldr        r0, [sp, #0x18]
0010a156  ldr        r6, [sp, #4]
0010a158  add.w      r1, r2, fp, lsl #1
0010a15c  bl         #0x1096a0
0010a160  ldr.w      r0, [sb]
0010a164  cbz        r6, #0x10a1a2
0010a166  movs       r1, #0
0010a168  ldr.w      r2, [r5, r1, lsl #2]
0010a16c  ldrsh.w    r3, [r0, r1, lsl #1]
0010a170  mov.w      r7, #0x4000
0010a174  movs       r6, #0
0010a176  smlal      r7, r6, r3, r2
0010a17a  lsrs       r2, r7, #0xf
0010a17c  mov.w      r7, #0x4000
0010a180  orr.w      r2, r2, r6, lsl #17
0010a184  movs       r6, #0
0010a186  str.w      r2, [r5, r1, lsl #2]
0010a18a  ldr.w      r2, [r4, r1, lsl #2]
0010a18e  smlal      r7, r6, r2, r3
0010a192  lsrs       r2, r7, #0xf
0010a194  orr.w      r2, r2, r6, lsl #17
0010a198  str.w      r2, [r4, r1, lsl #2]
0010a19c  adds       r1, #1
0010a19e  cmp        r1, fp
0010a1a0  blt        #0x10a168
0010a1a2  ldr        r1, [sp, #0x1c]
0010a1a4  ldr.w      r3, [r5, fp, lsl #2]
0010a1a8  mov.w      r6, #0x4000
0010a1ac  mov.w      ip, #0
0010a1b0  mov.w      r2, #0x4000
0010a1b4  ldrsh.w    r7, [r0, r1, lsl #1]
0010a1b8  movs       r1, #0
0010a1ba  smlal      r6, r1, r7, r3
0010a1be  lsrs       r3, r6, #0xf
0010a1c0  mov.w      r6, #0x4000
0010a1c4  orr.w      r3, r3, r1, lsl #17
0010a1c8  movs       r1, #0
0010a1ca  str.w      r3, [r5, fp, lsl #2]
0010a1ce  ldr.w      r3, [r4, fp, lsl #2]
0010a1d2  smlal      r6, r1, r3, r7
0010a1d6  lsrs       r3, r6, #0xf
0010a1d8  orr.w      r3, r3, r1, lsl #17
0010a1dc  str.w      r3, [r4, fp, lsl #2]
0010a1e0  add.w      r3, fp, #1
0010a1e4  cmp        r3, sl
0010a1e6  bge        #0x10a26e
0010a1e8  uxth       r7, r7
0010a1ea  ldr.w      lr, [r5, r3, lsl #2]
0010a1ee  mov.w      r6, #0x4000
0010a1f2  movs       r1, #0
0010a1f4  sxth       r7, r7
0010a1f6  smlal      r6, r1, r7, lr
0010a1fa  lsrs       r6, r6, #0xf
0010a1fc  orr.w      r6, r6, r1, lsl #17
0010a200  str.w      r6, [r5, r3, lsl #2]
0010a204  ldr.w      r6, [r4, r3, lsl #2]
0010a208  smlal      r2, ip, r6, r7
0010a20c  lsrs       r2, r2, #0xf
0010a20e  orr.w      r1, r2, ip, lsl #17
0010a212  add.w      r2, fp, #2
0010a216  cmp        r2, sl
0010a218  str.w      r1, [r4, r3, lsl #2]
0010a21c  beq        #0x10a26e
0010a21e  sub.w      r3, sl, #2
0010a222  add.w      r0, r0, fp, lsl #1
0010a226  add.w      r1, r5, r2, lsl #2
0010a22a  add.w      r2, r4, r2, lsl #2
0010a22e  sub.w      r3, r3, fp
0010a232  subs       r0, #4
0010a234  ldr        r7, [r1]
0010a236  ldrsh      r6, [r0], #-2
0010a23a  movs       r5, #0
0010a23c  mov.w      r4, #0x4000
0010a240  subs       r3, #1
0010a242  smlal      r4, r5, r6, r7
0010a246  lsr.w      r7, r4, #0xf
0010a24a  mov.w      r4, #0x4000
0010a24e  orr.w      r7, r7, r5, lsl #17
0010a252  mov.w      r5, #0
0010a256  str        r7, [r1], #4
0010a25a  ldr        r7, [r2]
0010a25c  smlal      r4, r5, r7, r6
0010a260  lsr.w      r7, r4, #0xf
0010a264  orr.w      r7, r7, r5, lsl #17
0010a268  str        r7, [r2], #4
0010a26c  bne        #0x10a234
0010a26e  add        sp, #0x44
0010a270  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010a274  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010a278  sub        sp, #0xc
0010a27a  cmp        r3, #1
0010a27c  blt        #0x10a2ce
0010a27e  ldr.w      r8, [r0]
0010a282  ldr        r7, [r0, #0x30]
0010a284  mov        r4, r3
0010a286  mov        r5, r1
0010a288  mov        r6, r0
0010a28a  asr.w      sl, r8, #1
0010a28e  bic        sb, r8, #1
0010a292  lsl.w      fp, sl, #1
0010a296  nop        
0010a298  ldr        r1, [r7, #0x14]
0010a29a  mov        r0, r6
0010a29c  mov        r3, r5
0010a29e  bl         #0x10a2d4
0010a2a2  ldr        r0, [r7, #0x14]
0010a2a4  mov        r1, r5
0010a2a6  mov        r2, sb
0010a2a8  movs       r3, #0
0010a2aa  bl         #0x108016
0010a2ae  ldrd       r0, r1, [r6, #0x24]
0010a2b2  mov        r2, r7
0010a2b4  mov        r3, r8
0010a2b6  bl         #0x10988c
0010a2ba  str        r5, [r6, #0x38]
0010a2bc  mov        r0, r6
0010a2be  ldr        r1, [r7, #0x18]
0010a2c0  bl         #0x10a3ba
0010a2c4  sub.w      r4, r4, sl
0010a2c8  add        r5, fp
0010a2ca  cmp        r4, #0
0010a2cc  bgt        #0x10a298
0010a2ce  add        sp, #0xc
0010a2d0  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010a2d4  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010a2d8  sub        sp, #0x14
0010a2da  mov        r6, r0
0010a2dc  mov        r2, r1
0010a2de  ldr        r0, [r0, #0x1c]
0010a2e0  mov.w      sb, #0
0010a2e4  ldr        r1, [r6, #0x20]
0010a2e6  ldrd       r8, r7, [r6]
0010a2ea  strd       r6, r7, [sp, #0xc]
0010a2ee  asr.w      fp, r8, #1
0010a2f2  cmp.w      r8, #2
0010a2f6  ldr.w      sl, [r6, #8]
0010a2fa  mov.w      r6, #0
0010a2fe  blt        #0x10a32c
0010a300  movs       r6, #0
0010a302  nop        
0010a304  ldrsh.w    r7, [r2, r6, lsl #1]
0010a308  ldr.w      r4, [sl, r6, lsl #2]
0010a30c  mov.w      r5, #0x40000000
0010a310  mov.w      lr, #0
0010a314  smlal      r5, lr, r4, r7
0010a318  lsrs       r4, r5, #0x1f
0010a31a  orr.w      r7, r4, lr, lsl #1
0010a31e  str.w      r7, [r0, r6, lsl #2]
0010a322  str.w      sb, [r1, r6, lsl #2]
0010a326  adds       r6, #1
0010a328  cmp        r6, fp
0010a32a  blt        #0x10a304
0010a32c  sub.w      r7, r6, fp
0010a330  ldr.w      r2, [sl, r6, lsl #2]
0010a334  mov.w      r5, #0x40000000
0010a338  movs       r4, #0
0010a33a  ldrsh.w    r7, [r3, r7, lsl #1]
0010a33e  smlal      r5, r4, r2, r7
0010a342  lsrs       r2, r5, #0x1f
0010a344  orr.w      r2, r2, r4, lsl #1
0010a348  str.w      r2, [r0, r6, lsl #2]
0010a34c  str.w      sb, [r1, r6, lsl #2]
0010a350  add.w      sb, r6, #1
0010a354  cmp        sb, r8
0010a356  bge        #0x10a39e
0010a358  sub.w      r5, r8, #1
0010a35c  add.w      ip, r1, sb, lsl #2
0010a360  add.w      r7, r0, sb, lsl #2
0010a364  mov.w      lr, #0
0010a368  subs       r6, r5, r6
0010a36a  sub.w      r5, sb, fp
0010a36e  add.w      r3, r3, r5, lsl #1
0010a372  add.w      r5, sl, fp, lsl #2
0010a376  subs       r4, r5, #4
0010a378  ldrsh      r8, [r3], #2
0010a37c  ldr        sb, [r4], #-4
0010a380  movs       r5, #0
0010a382  mov.w      r2, #0x40000000
0010a386  subs       r6, #1
0010a388  smlal      r2, r5, sb, r8
0010a38c  lsr.w      r2, r2, #0x1f
0010a390  orr.w      r2, r2, r5, lsl #1
0010a394  str        r2, [r7], #4
0010a398  str        lr, [ip], #4
0010a39c  bne        #0x10a378
0010a39e  ldr        r3, [sp, #0xc]
0010a3a0  ldrd       r7, r6, [r3, #0xc]
0010a3a4  ldrd       r2, r3, [r3, #0x24]
0010a3a8  strd       r7, r6, [sp]
0010a3ac  ldr        r7, [sp, #0x10]
0010a3ae  str        r7, [sp, #8]
0010a3b0  bl         #0x10a964
0010a3b4  add        sp, #0x14
0010a3b6  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010a3ba  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010a3be  sub        sp, #0x14
0010a3c0  mov        r5, r0
0010a3c2  ldrd       r7, ip, [r0, #0x14]
0010a3c6  ldrd       r2, r3, [r0, #0x1c]
0010a3ca  mov        r4, r1
0010a3cc  ldr        r0, [r0, #0x24]
0010a3ce  ldr        r1, [r5, #0x28]
0010a3d0  ldrd       r6, sl, [r5]
0010a3d4  strd       r7, ip, [sp]
0010a3d8  str.w      sl, [sp, #8]
0010a3dc  bl         #0x10a964
0010a3e0  ldr.w      ip, [r5, #0x1c]
0010a3e4  ldr.w      lr, [r5, #8]
0010a3e8  asr.w      sb, r6, #1
0010a3ec  ldrsh.w    r2, [r4]
0010a3f0  ldr.w      r0, [ip]
0010a3f4  ldr.w      r1, [lr]
0010a3f8  ldr.w      r7, [lr, sb, lsl #2]
0010a3fc  asr.w      r0, r0, sl
0010a400  smull      r0, r1, r0, r1
0010a404  smlal      r0, r1, r7, r2
0010a408  adds.w     r0, r0, #0x40000000
0010a40c  adc        r1, r1, #0
0010a410  lsrs       r0, r0, #0x1f
0010a412  orr.w      r1, r0, r1, lsl #1
0010a416  movw       r0, #0x8000
0010a41a  movt       r0, #0xffff
0010a41e  cmp.w      r1, #0x8000
0010a422  blt        #0x10a42a
0010a424  movw       r1, #0x7fff
0010a428  b          #0x10a436
0010a42a  cmp        r1, r0
0010a42c  itt        lt
0010a42e  movwlt     r1, #0x8000
0010a432  movtlt     r1, #0xffff
0010a436  ldr.w      fp, [r5, #0x38]
0010a43a  cmp        r6, #4
0010a43c  str        r6, [sp, #0x10]
0010a43e  strh.w     r1, [fp]
0010a442  blt        #0x10a490
0010a444  add.w      r1, lr, sb, lsl #2
0010a448  movw       r2, #0x7fff
0010a44c  subs       r7, r1, #4
0010a44e  movs       r1, #1
0010a450  ldr.w      r6, [ip, r1, lsl #2]
0010a454  ldr.w      r3, [lr, r1, lsl #2]
0010a458  ldrsh.w    r5, [r4, r1, lsl #1]
0010a45c  ldr        r8, [r7], #-4
0010a460  asr.w      r6, r6, sl
0010a464  smull      r3, r6, r6, r3
0010a468  smlal      r3, r6, r8, r5
0010a46c  adds.w     r3, r3, #0x40000000
0010a470  adc        r5, r6, #0
0010a474  lsrs       r3, r3, #0x1f
0010a476  orr.w      r3, r3, r5, lsl #1
0010a47a  cmp        r3, r0
0010a47c  it         le
0010a47e  movle      r3, r0
0010a480  cmp        r3, r2
0010a482  it         ge
0010a484  movge      r3, r2
0010a486  strh.w     r3, [fp, r1, lsl #1]
0010a48a  adds       r1, #1
0010a48c  cmp        r1, sb
0010a48e  blt        #0x10a450
0010a490  ldr        r2, [sp, #0x10]
0010a492  cmp        sb, r2
0010a494  bge        #0x10a4c0
0010a496  add.w      r1, ip, sb, lsl #2
0010a49a  sub.w      r2, r2, sb
0010a49e  movw       r3, #0x7fff
0010a4a2  nop        
0010a4a4  ldr        r7, [r1], #4
0010a4a8  asr.w      r7, r7, sl
0010a4ac  cmp        r0, r7
0010a4ae  it         ge
0010a4b0  movge      r7, r0
0010a4b2  cmp        r7, r3
0010a4b4  it         ge
0010a4b6  movge      r7, r3
0010a4b8  strh       r7, [r4], #2
0010a4bc  subs       r2, #1
0010a4be  bne        #0x10a4a4
0010a4c0  add        sp, #0x14
0010a4c2  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010a4c6  movs       r0, r0
0010a4c8  movs       r1, #0
0010a4ca  strb       r1, [r0, #4]
0010a4cc  movw       r1, #0x3132
0010a4d0  movt       r1, #0x5835
0010a4d4  str        r1, [r0]
0010a4d6  bx         lr
0010a4d8  push       {r4, r5, r7, lr}
0010a4da  sub        sp, #8
0010a4dc  ldrd       r5, r4, [r0]
0010a4e0  mov        r0, sp
0010a4e2  movs       r1, #0
0010a4e4  movs       r2, #0
0010a4e6  movs       r3, #0x43
0010a4e8  bl         #0x108000
0010a4ec  add        r0, sp, #4
0010a4ee  movs       r1, #0
0010a4f0  movs       r2, #0
0010a4f2  movs       r3, #0x51
0010a4f4  bl         #0x108000
0010a4f8  cmp        r5, #5
0010a4fa  bne        #0x10a51a
0010a4fc  ldr        r0, [sp, #4]
0010a4fe  cmp        r0, #5
0010a500  bhi        #0x10a51a
0010a502  movs       r1, #1
0010a504  lsl.w      r0, r1, r0
0010a508  tst.w      r0, #0x26
0010a50c  beq        #0x10a51a
0010a50e  orr        r0, r4, #1
0010a512  cmp        r0, #9
0010a514  bne        #0x10a51a
0010a516  movs       r0, #0
0010a518  b          #0x10a51e
0010a51a  mov.w      r0, #-1
0010a51e  add        sp, #8
0010a520  pop        {r4, r5, r7, pc}
0010a522  push.w     {r4, r5, r6, r7, r8, lr}
0010a526  mov        r5, r0
0010a528  ldr        r0, [r0, #8]
0010a52a  ldr        r4, [r5, #0x40]
0010a52c  cbz        r0, #0x10a550
0010a52e  ldr        r0, [r5, #4]
0010a530  ldr        r6, [r5, #0x4c]
0010a532  cmp.w      r0, #0x3e80
0010a536  bgt        #0x10a56c
0010a538  mov        r0, r4
0010a53a  movs       r1, #0
0010a53c  movw       r2, #0x2ad8
0010a540  movs       r3, #1
0010a542  bl         #0x108016
0010a546  mov        r0, r6
0010a548  movs       r1, #0
0010a54a  mov.w      r2, #0x1a60
0010a54e  b          #0x10a582
0010a550  mov        r0, r4
0010a552  movs       r1, #0
0010a554  movw       r2, #0xef8
0010a558  movs       r3, #1
0010a55a  movs       r6, #0
0010a55c  bl         #0x108016
0010a560  strh       r6, [r4, #4]
0010a562  ldr        r0, [r5, #4]
0010a564  str        r0, [r4]
0010a566  ldr        r0, [r5]
0010a568  strh       r0, [r4, #0xa]
0010a56a  b          #0x10a76c
0010a56c  mov        r0, r4
0010a56e  movs       r1, #0
0010a570  movw       r2, #0x44d8
0010a574  movs       r3, #1
0010a576  bl         #0x108016
0010a57a  mov        r0, r6
0010a57c  movs       r1, #0
0010a57e  movw       r2, #0x3160
0010a582  movs       r3, #1
0010a584  bl         #0x108016
0010a588  ldr        r1, [r5, #4]
0010a58a  mov.w      r0, #0x2b80
0010a58e  movw       r3, #0x3cd8
0010a592  movw       r7, #0x3ad8
0010a596  str        r1, [r4]
0010a598  cmp.w      r1, #0x3e80
0010a59c  it         le
0010a59e  movle.w    r0, #0x1680
0010a5a2  adds       r2, r6, r0
0010a5a4  ldr.w      ip, [r5]
0010a5a8  str.w      r2, [r4, #0xe90]
0010a5ac  mov.w      r2, #0x2ac0
0010a5b0  cmp.w      r1, #0x3e80
0010a5b4  movw       r0, #0x1ef8
0010a5b8  it         le
0010a5ba  movle.w    r2, #0x15c0
0010a5be  add        r2, r6
0010a5c0  str.w      r2, [r4, #0xe8c]
0010a5c4  mov.w      r2, #0x1000
0010a5c8  it         le
0010a5ca  movle.w    r2, #0x800
0010a5ce  str.w      r6, [r4, #0xde4]
0010a5d2  cmp.w      r1, #0x3e80
0010a5d6  add        r2, r6
0010a5d8  str.w      r2, [r4, #0xde8]
0010a5dc  mov.w      r2, #0x2d00
0010a5e0  it         le
0010a5e2  movle.w    r2, #0x1800
0010a5e6  add        r2, r6
0010a5e8  str.w      r2, [r4, #0xe9c]
0010a5ec  mov.w      r2, #0x2c40
0010a5f0  it         le
0010a5f2  movle.w    r2, #0x1740
0010a5f6  cmp.w      r1, #0x3e80
0010a5fa  add        r2, r6
0010a5fc  str.w      r2, [r4, #0xe94]
0010a600  mov.w      r2, #0x28c0
0010a604  it         le
0010a606  movle.w    r2, #0x14c0
0010a60a  add        r2, r6
0010a60c  str.w      r2, [r4, #0xe88]
0010a610  mov.w      r2, #0x2000
0010a614  it         le
0010a616  movle.w    r2, #0x1000
0010a61a  cmp.w      r1, #0x3e80
0010a61e  add        r2, r6
0010a620  str.w      r2, [r4, #0xe84]
0010a624  movw       r2, #0x2ca0
0010a628  it         le
0010a62a  movle.w    r2, #0x17a0
0010a62e  add        r2, r6
0010a630  movw       r6, #0x38d8
0010a634  str.w      r2, [r4, #0xe98]
0010a638  movw       r2, #0x40d8
0010a63c  it         le
0010a63e  movwle     r2, #0x28d8
0010a642  cmp.w      r1, #0x3e80
0010a646  it         le
0010a648  movwle     r3, #0x26d8
0010a64c  it         le
0010a64e  movwle     r7, #0x25d8
0010a652  cmp.w      r1, #0x3e80
0010a656  it         le
0010a658  movwle     r6, #0x24d8
0010a65c  add        r2, r4
0010a65e  add        r3, r4
0010a660  add        r7, r4
0010a662  add        r6, r4
0010a664  str.w      r6, [r4, #0xee0]
0010a668  str.w      r7, [r4, #0xee4]
0010a66c  str.w      r3, [r4, #0xee8]
0010a670  str.w      r2, [r4, #0xeec]
0010a674  movw       r2, #0x3878
0010a678  movw       r3, #0x37b8
0010a67c  movw       r7, #0x2ef8
0010a680  movw       r6, #0x26f8
0010a684  it         le
0010a686  movwle     r2, #0x2478
0010a68a  cmp.w      r1, #0x3e80
0010a68e  it         le
0010a690  movwle     r3, #0x23b8
0010a694  it         le
0010a696  movwle     r7, #0x1ef8
0010a69a  add.w      lr, r4, r2
0010a69e  add.w      r8, r4, r3
0010a6a2  cmp.w      r1, #0x3e80
0010a6a6  movw       r2, #0x16f8
0010a6aa  it         le
0010a6ac  movwle     r6, #0x1af8
0010a6b0  it         le
0010a6b2  movwle     r0, #0x16f8
0010a6b6  addw       r3, r4, #0xef8
0010a6ba  add        r7, r4
0010a6bc  cmp.w      r1, #0x3e80
0010a6c0  it         le
0010a6c2  movwle     r2, #0x12f8
0010a6c6  add.w      r1, r4, r2
0010a6ca  add        r0, r4
0010a6cc  add        r6, r4
0010a6ce  movw       r2, #0x12f8
0010a6d2  it         le
0010a6d4  movwle     r2, #0x10f8
0010a6d8  str.w      r3, [r4, #0xe64]
0010a6dc  movs       r3, #0
0010a6de  add        r2, r4
0010a6e0  str.w      r2, [r4, #0xe68]
0010a6e4  str.w      r1, [r4, #0xe6c]
0010a6e8  add.w      r1, r4, #0xe70
0010a6ec  movs       r2, #0x40
0010a6ee  stm.w      r1, {r0, r6, r7, r8, lr}
0010a6f2  strh.w     ip, [r4, #0xa]
0010a6f6  add.w      r7, r4, #0xe10
0010a6fa  ldr        r1, [r5, #0x1c]
0010a6fc  mov        r0, r7
0010a6fe  bl         #0x108016
0010a702  movw       r1, #0xcdef
0010a706  ldr.w      r0, [r4, #0xe10]
0010a70a  addw       r6, r4, #0xdc8
0010a70e  movt       r1, #0xab
0010a712  cmp        r0, r1
0010a714  bne        #0x10a722
0010a716  ldr.w      r0, [r4, #0xe14]
0010a71a  cmp.w      r0, #0x8000
0010a71e  bge        #0x10a72e
0010a720  b          #0x10a738
0010a722  mov        r0, r7
0010a724  movs       r1, #0
0010a726  movs       r2, #0x40
0010a728  movs       r3, #1
0010a72a  bl         #0x108016
0010a72e  addw       r0, r4, #0xe14
0010a732  movw       r1, #0x7fff
0010a736  str        r1, [r0]
0010a738  ldr        r3, [r5, #0x20]
0010a73a  ldr        r1, [r4]
0010a73c  mov        r0, r6
0010a73e  movs       r2, #1
0010a740  movs       r7, #1
0010a742  bl         #0x1097c2
0010a746  ldr        r1, [r5, #8]
0010a748  cbz        r1, #0x10a756
0010a74a  mov        r0, r6
0010a74c  strh       r7, [r4, #4]
0010a74e  bl         #0x1097aa
0010a752  ldr        r0, [r5, #8]
0010a754  b          #0x10a75a
0010a756  movs       r0, #0
0010a758  strh       r0, [r4, #4]
0010a75a  strh       r0, [r4, #6]
0010a75c  ldr.w      r0, [r4, #0xde4]
0010a760  ldr.w      r1, [r4, #0xde8]
0010a764  str.w      r0, [r4, #0xdec]
0010a768  str.w      r1, [r4, #0xdf0]
0010a76c  ldr        r0, [r5, #0xc]
0010a76e  mov        r5, r4
0010a770  str        r0, [r5, #0xc]!
0010a774  cbz        r0, #0x10a78e
0010a776  movs       r1, #1
0010a778  cmp.w      r0, #0x1f40
0010a77c  strh       r1, [r4, #8]
0010a77e  blt        #0x10a792
0010a780  movw       r1, #0x6d61
0010a784  cmp        r0, r1
0010a786  blt        #0x10a798
0010a788  movw       r0, #0x6d60
0010a78c  b          #0x10a796
0010a78e  movs       r0, #0
0010a790  strh       r0, [r4, #8]
0010a792  mov.w      r0, #0x1f40
0010a796  str        r0, [r5]
0010a798  movs       r0, #0
0010a79a  mov.w      r1, #0x320
0010a79e  movs       r2, #1
0010a7a0  mov.w      r3, #0x3e8
0010a7a4  add.w      lr, r4, #0x28
0010a7a8  movs       r7, #0xf0
0010a7aa  movs       r6, #0x32
0010a7ac  mov.w      ip, #3
0010a7b0  stm.w      lr, {r3, r6, r7}
0010a7b4  strd       r2, r1, [r4, #0x34]
0010a7b8  str        r0, [r4, #0x3c]
0010a7ba  mov.w      r0, #0x20000
0010a7be  movw       r1, #0x5aa0
0010a7c2  ldr        r3, [r4]
0010a7c4  strd       r3, r2, [r4, #0x10]
0010a7c8  strd       ip, r1, [r4, #0x18]
0010a7cc  str        r0, [r4, #0x20]
0010a7ce  add.w      r1, r4, #0x48
0010a7d2  add.w      r2, r4, #0x5c
0010a7d6  addw       r3, r4, #0x57c
0010a7da  mov        r0, r5
0010a7dc  bl         #0x108fd8
0010a7e0  str        r0, [r4, #0x40]
0010a7e2  add.w      r1, r4, #0x708
0010a7e6  addw       r2, r4, #0x71c
0010a7ea  addw       r3, r4, #0xc3c
0010a7ee  mov        r0, r5
0010a7f0  bl         #0x108fd8
0010a7f4  str        r0, [r4, #0x44]
0010a7f6  movs       r0, #0
0010a7f8  pop.w      {r4, r5, r6, r7, r8, pc}
0010a7fc  push.w     {r4, r5, r6, r7, r8, lr}
0010a800  sub        sp, #0x10
0010a802  movs       r6, #0
0010a804  cmp        r1, #6
0010a806  bhi.w      #0x10a924
0010a80a  mov        r5, r0
0010a80c  mov        r4, r2
0010a80e  tbb        [pc, r1]
0010a812  ldrh       r4, [r0, #8]
0010a814  movs       r0, #0x89
0010a816  ldr        r5, [pc, #0xcc]
0010a818  lsls       r1, r3, #1
0010a81a  add        r6, sp, #8
0010a81c  movs       r1, #0
0010a81e  movs       r2, #8
0010a820  movs       r3, #1
0010a822  mov.w      r8, #0
0010a826  movs       r7, #8
0010a828  mov        r0, r6
0010a82a  bl         #0x108016
0010a82e  movs       r0, #5
0010a830  str        r7, [sp, #0xc]
0010a832  str        r0, [sp, #8]
0010a834  ldr        r0, [r4]
0010a836  cmp        r0, #2
0010a838  mov        r0, r6
0010a83a  it         eq
0010a83c  moveq      r7, #9
0010a83e  str        r7, [sp, #0xc]
0010a840  bl         #0x10a4d8
0010a844  cmp        r0, #0
0010a846  beq        #0x10a8ec
0010a848  str.w      r8, [r5]
0010a84c  mov.w      r6, #-1
0010a850  b          #0x10a924
0010a852  ldrh       r0, [r5, #8]
0010a854  cmp        r0, #0
0010a856  beq        #0x10a922
0010a858  ldrsh.w    r2, [r4, #0xa]
0010a85c  ldr        r1, [r4]
0010a85e  ldr        r0, [r5, #0x40]
0010a860  bl         #0x108e7e
0010a864  ldrh       r0, [r5, #0xa]
0010a866  cmp        r0, #2
0010a868  bne        #0x10a922
0010a86a  ldrsh.w    r2, [r4, #0xa]
0010a86e  ldr        r1, [r4, #4]
0010a870  ldr        r0, [r5, #0x44]
0010a872  bl         #0x108e7e
0010a876  b          #0x10a922
0010a878  ldrh       r0, [r5, #4]
0010a87a  cmp        r0, #1
0010a87c  bne        #0x10a922
0010a87e  ldrh       r0, [r5, #6]
0010a880  cmp        r0, #0
0010a882  beq        #0x10a922
0010a884  ldrsh.w    r3, [r4, #0xa]
0010a888  ldrd       r1, r2, [r4]
0010a88c  addw       r0, r5, #0xdc8
0010a890  movs       r6, #1
0010a892  str        r6, [sp]
0010a894  bl         #0x10a274
0010a898  strh       r6, [r4, #8]
0010a89a  ldr        r1, [r5]
0010a89c  ldrsh.w    r0, [r4, #0xa]
0010a8a0  cmp.w      r1, #0x3e80
0010a8a4  bgt        #0x10a92c
0010a8a6  lsls       r0, r0, #0x18
0010a8a8  bne        #0x10a84c
0010a8aa  b          #0x10a922
0010a8ac  ldrh       r0, [r5, #4]
0010a8ae  cmp        r0, #1
0010a8b0  bne        #0x10a8be
0010a8b2  ldr        r1, [r4]
0010a8b4  cbz        r1, #0x10a8be
0010a8b6  addw       r0, r5, #0xdc8
0010a8ba  bl         #0x1097aa
0010a8be  ldr        r0, [r4]
0010a8c0  strh       r0, [r5, #6]
0010a8c2  b          #0x10a922
0010a8c4  add.w      r0, r4, #0x24
0010a8c8  movs       r1, #0
0010a8ca  movs       r2, #0x1c
0010a8cc  movs       r3, #1
0010a8ce  movs       r6, #0
0010a8d0  bl         #0x108016
0010a8d4  ldr        r0, [r4, #8]
0010a8d6  cbz        r0, #0x10a90c
0010a8d8  ldr        r0, [r4, #4]
0010a8da  cmp.w      r0, #0x3e80
0010a8de  bgt        #0x10a916
0010a8e0  mov.w      r0, #0x1a60
0010a8e4  str        r0, [r4, #0x30]
0010a8e6  movw       r0, #0x2ad8
0010a8ea  b          #0x10a920
0010a8ec  ldr        r0, [r4, #8]
0010a8ee  cbz        r0, #0x10a934
0010a8f0  ldr        r1, [r4, #4]
0010a8f2  ldr        r0, [r4, #0x24]
0010a8f4  cmp.w      r1, #0x3e80
0010a8f8  bgt        #0x10a93c
0010a8fa  movw       r1, #0x2ad7
0010a8fe  cmp        r0, r1
0010a900  bls        #0x10a94e
0010a902  ldr        r0, [r4, #0x30]
0010a904  lsrs       r0, r0, #5
0010a906  cmp        r0, #0xd2
0010a908  bls        #0x10a94e
0010a90a  b          #0x10a958
0010a90c  movw       r0, #0xef8
0010a910  str        r6, [r4, #0x30]
0010a912  str        r0, [r4, #0x24]
0010a914  b          #0x10a924
0010a916  movw       r0, #0x3160
0010a91a  str        r0, [r4, #0x30]
0010a91c  movw       r0, #0x44d8
0010a920  str        r0, [r4, #0x24]
0010a922  movs       r6, #0
0010a924  mov        r0, r6
0010a926  add        sp, #0x10
0010a928  pop.w      {r4, r5, r6, r7, r8, pc}
0010a92c  lsls       r0, r0, #0x17
0010a92e  bne.w      #0x10a84c
0010a932  b          #0x10a922
0010a934  ldr        r0, [r4, #0x24]
0010a936  movw       r1, #0xef7
0010a93a  b          #0x10a94a
0010a93c  movw       r1, #0x44d7
0010a940  cmp        r0, r1
0010a942  bls        #0x10a94e
0010a944  ldr        r0, [r4, #0x30]
0010a946  movw       r1, #0x315f
0010a94a  cmp        r0, r1
0010a94c  bhi        #0x10a958
0010a94e  movs       r0, #0
0010a950  mvn        r6, #1
0010a954  str        r0, [r5]
0010a956  b          #0x10a924
0010a958  ldr        r6, [r4, #0x40]
0010a95a  mov        r0, r4
0010a95c  bl         #0x10a522
0010a960  str        r6, [r5]
0010a962  b          #0x10a922
0010a964  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0010a968  sub        sp, #0x20
0010a96a  ldr.w      sb, [sp, #0x4c]
0010a96e  movs       r7, #1
0010a970  mov        sl, r2
0010a972  str        r3, [sp, #0x18]
0010a974  lsl.w      r8, r7, sb
0010a978  sub.w      ip, r8, #2
0010a97c  cmp.w      ip, #1
0010a980  blt        #0x10a9ca
0010a982  mov.w      lr, #0
0010a986  movs       r7, #0
0010a988  cmp        lr, r7
0010a98a  bge        #0x10a9ac
0010a98c  ldr.w      r6, [r0, lr, lsl #2]
0010a990  ldr.w      r4, [r1, r7, lsl #2]
0010a994  ldr.w      r5, [r0, r7, lsl #2]
0010a998  str.w      r6, [r0, r7, lsl #2]
0010a99c  ldr.w      r6, [r1, lr, lsl #2]
0010a9a0  str.w      r6, [r1, r7, lsl #2]
0010a9a4  str.w      r5, [r0, lr, lsl #2]
0010a9a8  str.w      r4, [r1, lr, lsl #2]
0010a9ac  mov        r4, r8
0010a9ae  nop        
0010a9b0  mov        r5, r7
0010a9b2  asrs       r6, r4, #1
0010a9b4  sub.w      r7, r7, r4, asr #1
0010a9b8  cmp.w      r5, r4, asr #1
0010a9bc  mov        r4, r6
0010a9be  bge        #0x10a9b0
0010a9c0  add.w      lr, lr, #1
0010a9c4  adds       r7, r5, r6
0010a9c6  cmp        lr, ip
0010a9c8  bne        #0x10a988
0010a9ca  ldr        r5, [sp, #0x18]
0010a9cc  cmp.w      sb, #1
0010a9d0  blt        #0x10aac8
0010a9d2  ldrd       r1, r0, [sp, #0x44]
0010a9d6  movs       r2, #1
0010a9d8  movs       r3, #0
0010a9da  nop        
0010a9dc  asr.w      r7, r8, #1
0010a9e0  cmp.w      r8, #1
0010a9e4  str        r7, [sp, #8]
0010a9e6  ble        #0x10aabc
0010a9e8  mvns       r7, r3
0010a9ea  str        r3, [sp]
0010a9ec  lsls       r3, r2, #1
0010a9ee  add.w      ip, r7, sb
0010a9f2  str        r3, [sp, #4]
0010a9f4  movs       r7, #0
0010a9f6  movs       r3, #0
0010a9f8  strd       r2, r3, [sp, #0x10]
0010a9fc  str        r2, [sp, #0x1c]
0010a9fe  nop        
0010aa00  cmp        r2, #1
0010aa02  str        r7, [sp, #0xc]
0010aa04  blt        #0x10aa98
0010aa06  ldrd       r6, fp, [sp, #0x10]
0010aa0a  mov.w      lr, #0
0010aa0e  nop        
0010aa10  ldr.w      sb, [sl, r6, lsl #2]
0010aa14  mov        r2, sl
0010aa16  lsl.w      sl, lr, ip
0010aa1a  mov        r3, ip
0010aa1c  mov.w      r4, #0x40000000
0010aa20  mov.w      r8, #0
0010aa24  add.w      lr, lr, #1
0010aa28  ldr.w      ip, [r1, sl, lsl #2]
0010aa2c  ldr.w      r1, [r0, sl, lsl #2]
0010aa30  ldr.w      r0, [r5, r6, lsl #2]
0010aa34  smlal      r4, r8, ip, sb
0010aa38  smull      r7, sl, r1, r0
0010aa3c  subs       r4, r4, r7
0010aa3e  sbc.w      r7, r8, sl
0010aa42  lsrs       r4, r4, #0x1f
0010aa44  orr.w      sl, r4, r7, lsl #1
0010aa48  ldr.w      r4, [r5, fp, lsl #2]
0010aa4c  smull      r1, r5, r1, sb
0010aa50  ldr.w      r7, [r2, fp, lsl #2]
0010aa54  smlal      r1, r5, ip, r0
0010aa58  mov        ip, r3
0010aa5a  adds.w     r0, r1, #0x40000000
0010aa5e  add.w      r8, r7, sl
0010aa62  adc        r1, r5, #0
0010aa66  lsrs       r0, r0, #0x1f
0010aa68  ldr        r5, [sp, #0x18]
0010aa6a  str.w      r8, [r2, fp, lsl #2]
0010aa6e  orr.w      r0, r0, r1, lsl #1
0010aa72  adds       r1, r4, r0
0010aa74  subs       r0, r4, r0
0010aa76  str.w      r1, [r5, fp, lsl #2]
0010aa7a  sub.w      r1, r7, sl
0010aa7e  mov        sl, r2
0010aa80  ldr        r2, [sp, #0x1c]
0010aa82  add.w      fp, fp, #1
0010aa86  str.w      r1, [sl, r6, lsl #2]
0010aa8a  str.w      r0, [r5, r6, lsl #2]
0010aa8e  ldr        r1, [sp, #0x44]
0010aa90  ldr        r0, [sp, #0x48]
0010aa92  adds       r6, #1
0010aa94  cmp        lr, r2
0010aa96  bne        #0x10aa10
0010aa98  ldr        r3, [sp, #4]
0010aa9a  ldr        r7, [sp, #0x10]
0010aa9c  add        r7, r3
0010aa9e  str        r7, [sp, #0x10]
0010aaa0  ldr        r7, [sp, #0x14]
0010aaa2  add        r7, r3
0010aaa4  ldr        r3, [sp, #8]
0010aaa6  str        r7, [sp, #0x14]
0010aaa8  ldr        r7, [sp, #0xc]
0010aaaa  adds       r7, #1
0010aaac  cmp        r7, r3
0010aaae  blt        #0x10aa00
0010aab0  ldr.w      sb, [sp, #0x4c]
0010aab4  ldrd       r3, r2, [sp]
0010aab8  b          #0x10aabe
0010aaba  nop        
0010aabc  lsls       r2, r2, #1
0010aabe  adds       r3, #1
0010aac0  ldr.w      r8, [sp, #8]
0010aac4  cmp        r3, sb
0010aac6  bne        #0x10a9dc
0010aac8  add        sp, #0x20
0010aaca  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0010aace  and        r3, r2, #0xff
0010aad2  orr.w      r2, r3, r3, lsl #8
0010aad6  orr.w      r2, r2, r2, lsl #16
0010aada  b.w        #0x10aae2
0010aade  mov.w      r2, #0
0010aae2  cmp        r1, #4
0010aae4  blo.w      #0x10ab0c
0010aae8  ands       ip, r0, #3
0010aaec  beq.w      #0x10ab26
0010aaf0  rsb.w      ip, ip, #4
0010aaf4  cmp.w      ip, #2
0010aaf8  it         ne
0010aafa  strbne     r2, [r0], #1
0010aafe  it         ge
0010ab00  strhge     r2, [r0], #2
0010ab04  sub.w      r1, r1, ip
0010ab08  b.w        #0x10ab26
0010ab0c  lsls.w     ip, r1, #0x1f
0010ab10  itt        hs
0010ab12  strbhs     r2, [r0], #1
0010ab16  strbhs     r2, [r0], #1
0010ab1a  it         mi
0010ab1c  strbmi     r2, [r0], #1
0010ab20  bx         lr
0010ab22  mov.w      r2, #0
0010ab26  push       {lr}
0010ab28  mov        r3, r2
0010ab2a  mov        ip, r2
0010ab2c  mov        lr, r2
0010ab2e  subs       r1, #0x20
0010ab30  ittt       hs
0010ab32  stmhs.w    r0!, {r2, r3, ip, lr}
0010ab36  stmhs.w    r0!, {r2, r3, ip, lr}
0010ab3a  subshs.w   r1, r1, #0x20
0010ab3e  bhs.w      #0x10ab30
0010ab42  lsls       r1, r1, #0x1c
0010ab44  it         hs
0010ab46  stmhs.w    r0!, {r2, r3, ip, lr}
0010ab4a  it         mi
0010ab4c  stmmi      r0!, {r2, r3}
0010ab4e  ldr        lr, [sp], #4
0010ab52  lsls       r1, r1, #2
0010ab54  it         hs
0010ab56  strhs      r2, [r0], #4
0010ab5a  it         eq
0010ab5c  bxeq       lr
0010ab5e  it         mi
0010ab60  strhmi     r2, [r0], #2
0010ab64  tst.w      r1, #0x40000000
0010ab68  it         ne
0010ab6a  strbne     r2, [r0], #1
0010ab6e  bx         lr
