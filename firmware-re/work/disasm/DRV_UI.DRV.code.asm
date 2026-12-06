; DRV_UI.DRV  code seg file=0x800..0x2760 runtime=0x117700..0x119660 mode=arm32 insns=3307 skipped=0
; export=0x1195d4 init=0x3000c01 exit=0x3000cd3 data=0x204800..0x20482c extra(file off,size)=0x3000,0x6c00
00117700  push.w     {r4, r5, r6, r7, r8, lr}
00117704  mov        r5, r0
00117706  ldrb       r0, [r0, #2]
00117708  sub        sp, #0x20
0011770a  mov        r6, r2
0011770c  mov        r8, r1
0011770e  cbz        r0, #0x11775e
00117710  ldr        r4, [pc, #0x5c]
00117712  add        r7, sp, #0x1c
00117714  movs       r3, #0xf
00117716  ldr        r2, [r4, #0xc]
00117718  movs       r1, #0
0011771a  adds       r2, #0x30
0011771c  ldr        r0, [r4]
0011771e  bl         #0x11885c
00117722  movs       r3, #0x11
00117724  movs       r2, #4
00117726  mov        r1, r7
00117728  ldr        r0, [r4]
0011772a  bl         #0x11885c
0011772e  ldrh       r0, [r5]
00117730  ldr        r1, [sp, #0x1c]
00117732  ubfx       r0, r0, #0, #0xc
00117736  rsb        r0, r0, r0, lsl #3
0011773a  add.w      r2, r1, r0, lsl #2
0011773e  movs       r3, #0xf
00117740  movs       r1, #0
00117742  ldr        r0, [r4]
00117744  bl         #0x11885c
00117748  movs       r3, #0x11
0011774a  movs       r2, #0x1c
0011774c  mov        r1, sp
0011774e  ldr        r0, [r4]
00117750  bl         #0x11885c
00117754  cbz        r6, #0x117762
00117756  movs       r0, #3
00117758  add        sp, #0x20
0011775a  pop.w      {r4, r5, r6, r7, r8, pc}
0011775e  ldr        r4, [pc, #0x14]
00117760  b          #0x117712
00117762  ldrb.w     r1, [sp, #0x17]
00117766  strb.w     r1, [r8]
0011776a  movs       r0, #1
0011776c  b          #0x117758
0011776e  movs       r0, r0
00117770  ldr        r3, [pc, #0x310]
00117772  movs       r0, r4
00117774  ldr        r3, [pc, #0x2c0]
00117776  movs       r0, r4
00117778  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
0011777c  mov        r5, r0
0011777e  mov        r8, r3
00117780  mov        r6, r2
00117782  mov        r7, r1
00117784  lsls       r0, r0, #0x10
00117786  bpl        #0x11778c
00117788  ldr        r4, [pc, #0x128]
0011778a  b          #0x11778e
0011778c  ldr        r4, [pc, #0x128]
0011778e  ubfx       r1, r5, #0, #0xf
00117792  movs       r3, #0xf
00117794  ldr        r0, [r4, #4]
00117796  add.w      r2, r0, r1, lsl #4
0011779a  movs       r1, #0
0011779c  ldr        r0, [r4]
0011779e  bl         #0x11885c
001177a2  movs       r3, #0x11
001177a4  movs       r2, #0x10
001177a6  mov        r1, sp
001177a8  ldr        r0, [r4]
001177aa  bl         #0x11885c
001177ae  ldr        r1, [pc, #0x10c]
001177b0  cmp.w      r8, #0
001177b4  strh       r5, [r1]
001177b6  strh       r7, [r1, #2]
001177b8  strh       r6, [r1, #4]
001177ba  ldrh.w     r2, [sp, #0xa]
001177be  strh       r2, [r1, #6]
001177c0  ldrh.w     r0, [sp, #0xc]
001177c4  strh       r0, [r1, #8]
001177c6  beq        #0x1177e2
001177c8  muls       r2, r0, r2
001177ca  ldr        r0, [sp]
001177cc  add.w      r0, r0, r2, lsl #1
001177d0  str        r0, [r1, #0xc]
001177d2  lsls       r2, r0, #0x1e
001177d4  beq        #0x1177de
001177d6  bic        r0, r0, #3
001177da  adds       r0, r0, #4
001177dc  str        r0, [r1, #0xc]
001177de  pop.w      {r0, r1, r2, r3, r4, r5, r6, r7, r8, pc}
001177e2  ldr        r0, [sp]
001177e4  b          #0x1177dc
001177e6  push       {r4, lr}
001177e8  mov        r4, r2
001177ea  ldr        r0, [r0]
001177ec  movs       r1, #0
001177ee  bl         #0x119550
001177f2  ldr        r0, [pc, #0xcc]
001177f4  movs       r1, #0xa
001177f6  ldr        r0, [r0]
001177f8  strb       r1, [r0, r4]
001177fa  add        r0, r4
001177fc  movs       r1, #0
001177fe  strb       r1, [r0, #1]
00117800  pop        {r4, pc}
00117802  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00117806  mov        sb, r2
00117808  ldrd       r5, r6, [sp, #0x28]
0011780c  ldrh       r2, [r2, #4]
0011780e  mov        r8, r3
00117810  cmp        r2, #0
00117812  beq        #0x11786a
00117814  ldr        r3, [pc, #0xb0]
00117816  ldr        r4, [pc, #0xac]
00117818  ldr        r3, [r3]
0011781a  ldr        r2, [r4]
0011781c  blx        r3
0011781e  and        sl, r8, #3
00117822  ldr        r7, [pc, #0xa8]
00117824  cmp.w      sl, #2
00117828  beq        #0x117852
0011782a  movs       r3, #0
0011782c  movs       r2, #8
0011782e  mov        r1, sb
00117830  ldr        r0, [pc, #0x9c]
00117832  bl         #0x118872
00117836  mov        r0, r8
00117838  bl         #0x11789c
0011783c  cmp        r0, #1
0011783e  beq        #0x117886
00117840  ldr        r0, [r4]
00117842  mov        r3, r5
00117844  movs       r2, #1
00117846  mov        r1, sl
00117848  add        sp, #4
0011784a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011784e  b.w        #0x119172
00117852  mov        r0, r8
00117854  bl         #0x11789c
00117858  cmp        r0, #1
0011785a  beq        #0x11786e
0011785c  str        r6, [sp]
0011785e  mov        r3, r5
00117860  movs       r2, #1
00117862  mov        r1, sb
00117864  ldr        r0, [r4]
00117866  bl         #0x11955a
0011786a  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011786e  ldrb       r1, [r7]
00117870  ldr        r0, [r4]
00117872  add        r1, r0
00117874  ldrb       r1, [r1, #-0x1]
00117878  str        r6, [sp]
0011787a  subs       r1, r1, #1
0011787c  subs       r1, r1, r5
0011787e  uxtb       r3, r1
00117880  movs       r2, #2
00117882  mov        r1, sb
00117884  b          #0x117866
00117886  ldrb       r1, [r7]
00117888  ldr        r0, [r4]
0011788a  add        r1, r0
0011788c  ldrb       r1, [r1, #-0x1]
00117890  subs       r1, r1, #1
00117892  subs       r1, r1, r5
00117894  uxtb       r3, r1
00117896  movs       r2, #2
00117898  mov        r1, sl
0011789a  b          #0x117848
0011789c  ldr        r1, [pc, #0x34]
0011789e  ldrb       r1, [r1]
001178a0  cmp        r1, #0x18
001178a2  beq        #0x1178a8
001178a4  cmp        r1, #0x17
001178a6  bne        #0x1178b0
001178a8  lsls       r0, r0, #0x10
001178aa  bmi        #0x1178b0
001178ac  movs       r0, #1
001178ae  bx         lr
001178b0  movs       r0, #0
001178b2  bx         lr
001178b4  ldr        r3, [pc, #0x310]
001178b6  movs       r0, r4
001178b8  ldr        r3, [pc, #0x2c0]
001178ba  movs       r0, r4
001178bc  ldr        r1, [pc, #0x130]
001178be  movs       r0, r4
001178c0  ldr        r0, [pc, #0x80]
001178c2  movs       r0, r4
001178c4  ldr        r0, [pc, #0x40]
001178c6  movs       r0, r4
001178c8  ldr        r3, [pc, #0x210]
001178ca  movs       r0, r4
001178cc  ldr        r0, [pc, #0x64]
001178ce  movs       r0, r4
001178d0  ldr        r3, [pc, #0x160]
001178d2  movs       r0, r4
001178d4  ldr        r0, [pc, #0x94]
001178d6  movs       r0, r4
001178d8  push       {r0, r1, r2, r3, r4, r5, r6, lr}
001178da  mov        r6, r2
001178dc  mov        r2, r0
001178de  mov        r5, r3
001178e0  mov        r4, r1
001178e2  ldr        r0, [r3]
001178e4  movs       r3, #0xf
001178e6  movs       r1, #0
001178e8  bl         #0x11885c
001178ec  movs       r3, #0x11
001178ee  movs       r2, #0x10
001178f0  mov        r1, sp
001178f2  ldr        r0, [r5]
001178f4  bl         #0x11885c
001178f8  ldr        r5, [pc, #0x2a0]
001178fa  cmp        r6, #3
001178fc  beq        #0x117930
001178fe  ldrh.w     r0, [sp, #0xc]
00117902  ldrh       r1, [r5]
00117904  add        r0, r1
00117906  uxth       r2, r0
00117908  ldrh.w     r1, [sp, #0xa]
0011790c  ldrh.w     r0, [sp, #8]
00117910  bl         #0x1189c0
00117914  ldrh.w     r0, [r4, #0x5e]
00117918  cmp        r0, #1
0011791a  bls        #0x117946
0011791c  ldrh.w     r1, [r4, #0x60]
00117920  ldrh.w     r2, [sp, #0xe]
00117924  muls       r1, r2, r1
00117926  subs       r0, r0, #1
00117928  sdiv       r0, r1, r0
0011792c  uxth       r4, r0
0011792e  b          #0x117948
00117930  ldrh.w     r2, [sp, #4]
00117934  ldrh.w     r1, [sp, #2]
00117938  ldrh.w     r0, [sp]
0011793c  bl         #0x1189c0
00117940  movs       r0, #0
00117942  strh       r0, [r5]
00117944  b          #0x117914
00117946  movs       r4, #0
00117948  ldrh.w     r0, [sp, #0xc]
0011794c  ldrh.w     r1, [sp, #0xa]
00117950  add        r0, r4
00117952  uxth       r2, r0
00117954  ldrh.w     r0, [sp, #6]
00117958  bl         #0x1189c0
0011795c  strh       r4, [r5]
0011795e  pop        {r0, r1, r2, r3, r4, r5, r6, pc}
00117960  push       {r4, r5, r6, lr}
00117962  mov        r5, r1
00117964  movs       r4, #0
00117966  sub        sp, #0x18
00117968  mov        r6, r3
0011796a  mov        r1, r0
0011796c  cmp        r2, #3
0011796e  bne        #0x1179f0
00117970  mov        r2, r1
00117972  movs       r3, #0xf
00117974  movs       r1, #0
00117976  ldr        r0, [r6]
00117978  bl         #0x11885c
0011797c  movs       r3, #0x11
0011797e  movs       r2, #0xc
00117980  mov        r1, sp
00117982  ldr        r0, [r6]
00117984  bl         #0x11885c
00117988  ldrh.w     r0, [sp, #0xa]
0011798c  tst.w      r0, #0xc
00117990  beq        #0x11799c
00117992  ubfx       r0, r0, #2, #2
00117996  cmp        r0, #2
00117998  beq        #0x1179a2
0011799a  b          #0x1179a6
0011799c  mov.w      r4, #0x800
001179a0  b          #0x1179a6
001179a2  mov.w      r4, #0x400
001179a6  movs       r2, #0
001179a8  ldrh.w     r0, [sp, #8]
001179ac  mov        r1, r2
001179ae  bl         #0x118916
001179b2  ldrh.w     r0, [sp]
001179b6  strh.w     r0, [sp, #0xc]
001179ba  ldrh.w     r0, [sp, #2]
001179be  strh.w     r0, [sp, #0xe]
001179c2  ldrh.w     r0, [sp, #4]
001179c6  strh.w     r0, [sp, #0x10]
001179ca  ldrh.w     r0, [sp, #6]
001179ce  strh.w     r0, [sp, #0x12]
001179d2  ldrh.w     r0, [sp, #0xa]
001179d6  lsls       r1, r0, #0x1e
001179d8  beq        #0x1179e6
001179da  and        r0, r0, #3
001179de  cmp        r0, #2
001179e0  beq        #0x1179f4
001179e2  orr        r4, r4, #4
001179e6  mov        r2, r4
001179e8  add        r1, sp, #0xc
001179ea  mov        r0, r5
001179ec  bl         #0x117e1e
001179f0  add        sp, #0x18
001179f2  pop        {r4, r5, r6, pc}
001179f4  orr        r4, r4, #8
001179f8  b          #0x1179e6
001179fa  push.w     {r4, r5, r6, r7, r8, sb, lr}
001179fe  movs       r7, #1
00117a00  sub        sp, #0x2c
00117a02  mov        r6, r1
00117a04  mov        r8, r0
00117a06  mov        r5, r2
00117a08  cmp        r2, #5
00117a0a  beq        #0x117a86
00117a0c  cbz        r6, #0x117a82
00117a0e  ldrb.w     r0, [r8, #2]
00117a12  cbz        r0, #0x117a84
00117a14  ldr        r4, [pc, #0x188]
00117a16  add.w      sb, sp, #0x28
00117a1a  movs       r3, #0xf
00117a1c  ldr        r2, [r4, #0xc]
00117a1e  movs       r1, #0
00117a20  adds       r2, #0x30
00117a22  ldr        r0, [r4]
00117a24  bl         #0x11885c
00117a28  movs       r3, #0x11
00117a2a  movs       r2, #4
00117a2c  mov        r1, sb
00117a2e  ldr        r0, [r4]
00117a30  bl         #0x11885c
00117a34  ldrh.w     r0, [r8]
00117a38  ldr        r1, [sp, #0x28]
00117a3a  ubfx       r0, r0, #0, #0xc
00117a3e  rsb        r0, r0, r0, lsl #3
00117a42  add.w      r2, r1, r0, lsl #2
00117a46  movs       r3, #0xf
00117a48  movs       r1, #0
00117a4a  ldr        r0, [r4]
00117a4c  bl         #0x11885c
00117a50  movs       r3, #0x11
00117a52  movs       r2, #0x1c
00117a54  add        r1, sp, #4
00117a56  ldr        r0, [r4]
00117a58  bl         #0x11885c
00117a5c  ldrh.w     r0, [sp, #0x1c]
00117a60  lsls       r0, r0, #0x1f
00117a62  beq        #0x117a98
00117a64  ldr        r2, [sp, #0xc]
00117a66  movs       r3, #0xf
00117a68  movs       r1, #0
00117a6a  ldr        r0, [r4]
00117a6c  bl         #0x11885c
00117a70  movs       r3, #0x11
00117a72  movs       r2, #0x2c
00117a74  ldr        r1, [pc, #0x12c]
00117a76  ldr        r0, [r4]
00117a78  bl         #0x11885c
00117a7c  cmp        r5, #3
00117a7e  beq        #0x117aa6
00117a80  b          #0x117abe
00117a82  b          #0x117a9e
00117a84  b          #0x117aa2
00117a86  movs       r0, #0
00117a88  bfi        r2, r0, #0x10, #0x10
00117a8c  bfi        r2, r0, #0, #0x10
00117a90  mov        r1, r0
00117a92  bl         #0x1181a2
00117a96  movs       r0, #1
00117a98  add        sp, #0x2c
00117a9a  pop.w      {r4, r5, r6, r7, r8, sb, pc}
00117a9e  movs       r0, #3
00117aa0  b          #0x117a98
00117aa2  ldr        r4, [pc, #0x104]
00117aa4  b          #0x117a16
00117aa6  ldrh.w     r0, [sp, #0x14]
00117aaa  sub.w      r1, r0, #0xff00
00117aae  subs       r1, #0xff
00117ab0  beq        #0x117abe
00117ab2  ldrh.w     r2, [sp, #0x18]
00117ab6  ldrh.w     r1, [sp, #0x16]
00117aba  bl         #0x1189c0
00117abe  movs       r2, #0
00117ac0  mov        r1, r2
00117ac2  add        r0, sp, #0x20
00117ac4  bl         #0x118908
00117ac8  ldrh.w     r0, [sp, #0x1c]
00117acc  lsls       r0, r0, #0x1e
00117ace  bpl        #0x117adc
00117ad0  mov        r3, r4
00117ad2  mov        r2, r5
00117ad4  mov        r1, r6
00117ad6  ldr        r0, [sp, #4]
00117ad8  bl         #0x117960
00117adc  ldrh.w     r0, [sp, #0x1c]
00117ae0  lsls       r0, r0, #0x1d
00117ae2  bpl        #0x117af0
00117ae4  mov        r3, r4
00117ae6  mov        r2, r5
00117ae8  mov        r1, r6
00117aea  ldr        r0, [sp, #8]
00117aec  bl         #0x1178d8
00117af0  ldrh.w     r0, [sp, #0x1c]
00117af4  lsls       r0, r0, #0x1c
00117af6  bpl        #0x117b04
00117af8  mov        r3, r4
00117afa  mov        r2, r5
00117afc  mov        r1, r6
00117afe  ldr        r0, [sp, #0x10]
00117b00  bl         #0x1182b4
00117b04  cmp        r5, #3
00117b06  beq        #0x117b46
00117b08  cmp        r5, #2
00117b0a  beq        #0x117b46
00117b0c  str        r4, [sp]
00117b0e  ldrh.w     r2, [r6, #0x5c]
00117b12  movs       r3, #0
00117b14  mov        r1, r6
00117b16  add        r0, sp, #4
00117b18  bl         #0x119564
00117b1c  str        r4, [sp]
00117b1e  ldrh.w     r2, [r6, #0x5a]
00117b22  movs       r3, #1
00117b24  mov        r1, r6
00117b26  add        r0, sp, #4
00117b28  bl         #0x119564
00117b2c  mov        r7, r0
00117b2e  movs       r2, #0
00117b30  mov        r1, r2
00117b32  ldr        r0, [sp, #0x20]
00117b34  bl         #0x118916
00117b38  movs       r2, #0
00117b3a  mov        r1, r2
00117b3c  ldr        r0, [sp, #0x24]
00117b3e  bl         #0x11891e
00117b42  mov        r0, r7
00117b44  b          #0x117a98
00117b46  movs       r5, #0
00117b48  b          #0x117b74
00117b4a  ldrh.w     r0, [r6, #0x5a]
00117b4e  str        r4, [sp]
00117b50  cmp        r0, r5
00117b52  bne        #0x117b64
00117b54  movs       r3, #1
00117b56  mov        r2, r5
00117b58  mov        r1, r6
00117b5a  add        r0, sp, #4
00117b5c  bl         #0x119564
00117b60  mov        r7, r0
00117b62  b          #0x117b70
00117b64  movs       r3, #0
00117b66  mov        r2, r5
00117b68  mov        r1, r6
00117b6a  add        r0, sp, #4
00117b6c  bl         #0x119564
00117b70  adds       r5, r5, #1
00117b72  uxtb       r5, r5
00117b74  ldrh.w     r0, [r6, #0x58]
00117b78  cmp        r0, r5
00117b7a  bhi        #0x117b4a
00117b7c  b          #0x117b90
00117b7e  movs       r3, #0xff
00117b80  mov        r2, r5
00117b82  mov        r1, r6
00117b84  add        r0, sp, #4
00117b86  str        r4, [sp]
00117b88  bl         #0x119564
00117b8c  adds       r5, r5, #1
00117b8e  uxtb       r5, r5
00117b90  ldrb.w     r0, [sp, #0x1b]
00117b94  cmp        r0, r5
00117b96  bhi        #0x117b7e
00117b98  b          #0x117b2e
00117b9a  movs       r0, r0
00117b9c  ldr        r0, [pc, #0x20]
00117b9e  movs       r0, r4
00117ba0  ldr        r3, [pc, #0x310]
00117ba2  movs       r0, r4
00117ba4  ldr        r1, [pc, #0x170]
00117ba6  movs       r0, r4
00117ba8  ldr        r3, [pc, #0x2c0]
00117baa  movs       r0, r4
00117bac  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00117bb0  sub        sp, #0x34
00117bb2  mov        r5, r0
00117bb4  ldrh       r0, [r1, #2]
00117bb6  strh.w     r0, [sp, #0x12]
00117bba  strh.w     r0, [sp, #0xa]
00117bbe  ldr        r0, [pc, #0x3f4]
00117bc0  mov        r7, r2
00117bc2  mov.w      fp, #0
00117bc6  ldrb       r0, [r0]
00117bc8  strh.w     r0, [sp, #0x16]
00117bcc  strh.w     r0, [sp, #0xe]
00117bd0  ldr        r0, [r5]
00117bd2  str        r0, [sp, #0x28]
00117bd4  ldrh       r0, [r5, #6]
00117bd6  str        r0, [sp, #0x2c]
00117bd8  ubfx       r0, r2, #2, #2
00117bdc  str        r0, [sp]
00117bde  and        r0, r7, #3
00117be2  mov        r4, r1
00117be4  mov        sl, fp
00117be6  ubfx       sb, r7, #4, #4
00117bea  str        r0, [sp, #4]
00117bec  ldrh       r1, [r4, #4]
00117bee  add        r2, sp, #0x18
00117bf0  mov        r0, r5
00117bf2  bl         #0x11947a
00117bf6  ldrh.w     r1, [sp, #0x18]
00117bfa  mov        r6, r0
00117bfc  strh.w     r1, [sp, #0x14]
00117c00  ldrh       r0, [r4, #4]
00117c02  subs       r0, r0, r1
00117c04  strh.w     r0, [sp, #0xc]
00117c08  ldrh       r0, [r4, #4]
00117c0a  cmp        r0, r6
00117c0c  bhs        #0x117c2e
00117c0e  cmp.w      sb, #3
00117c12  bne        #0x117c2e
00117c14  add        r2, sp, #0x18
00117c16  mov        r0, r5
00117c18  bl         #0x118b6c
00117c1c  strh       r0, [r5, #6]
00117c1e  ldrh.w     r6, [sp, #0x18]
00117c22  strh.w     r6, [sp, #0x14]
00117c26  ldrh       r0, [r4, #4]
00117c28  subs       r0, r0, r6
00117c2a  strh.w     r0, [sp, #0xc]
00117c2e  ldrh       r0, [r4, #4]
00117c30  cmp        r0, r6
00117c32  blo        #0x117c82
00117c34  ldr        r1, [sp]
00117c36  cmp        r1, #1
00117c38  beq        #0x117c4c
00117c3a  cmp        r1, #2
00117c3c  mov        r0, r7
00117c3e  beq        #0x117c50
00117c40  bl         #0x117fdc
00117c44  cmp        r0, #1
00117c46  ldrh       r0, [r4]
00117c48  beq        #0x117c6e
00117c4a  b          #0x117cd6
00117c4c  subs       r0, r0, r6
00117c4e  b          #0x117ccc
00117c50  bl         #0x117fdc
00117c54  cmp        r0, #1
00117c56  ldrh       r0, [r4]
00117c58  beq        #0x117c62
00117c5a  ldrh       r1, [r4, #4]
00117c5c  add        r0, r1
00117c5e  subs       r0, r0, r6
00117c60  b          #0x117cd6
00117c62  strh.w     r0, [sp, #0x10]
00117c66  ldrh       r0, [r4]
00117c68  add        r0, r6
00117c6a  uxth       r0, r0
00117c6c  b          #0x117c7a
00117c6e  ldrh       r1, [r4, #4]
00117c70  add        r0, r1
00117c72  subs       r0, r0, r6
00117c74  strh.w     r0, [sp, #0x10]
00117c78  ldrh       r0, [r4]
00117c7a  mov        fp, r0
00117c7c  ldrh       r0, [r4, #4]
00117c7e  subs       r0, r0, r6
00117c80  b          #0x117cfc
00117c82  cmp.w      sb, #4
00117c86  bne        #0x117c8e
00117c88  ldr        r2, [pc, #0x32c]
00117c8a  movs       r1, #1
00117c8c  strb       r1, [r2]
00117c8e  ldr        r1, [sp]
00117c90  cmp        r1, #1
00117c92  bne        #0x117ca0
00117c94  cmp.w      sb, #1
00117c98  beq        #0x117cc6
00117c9a  cmp.w      sb, #2
00117c9e  beq        #0x117cc6
00117ca0  mov        r0, r7
00117ca2  bl         #0x117fdc
00117ca6  cmp        r0, #1
00117ca8  ldrh       r0, [r4]
00117caa  beq        #0x117cdc
00117cac  strh.w     r0, [sp, #0x10]
00117cb0  ldrh       r0, [r4]
00117cb2  ldrh.w     r1, [sp, #0x18]
00117cb6  add        r0, r1
00117cb8  strh.w     r0, [sp, #8]
00117cbc  lsls       r0, r7, #0x12
00117cbe  bpl        #0x117d02
00117cc0  mov.w      r8, #0
00117cc4  b          #0x117e0e
00117cc6  ldrh.w     r1, [sp, #0x18]
00117cca  subs       r0, r0, r1
00117ccc  ldrh       r1, [r4]
00117cce  add.w      r0, r0, r0, lsr #31
00117cd2  add.w      r0, r1, r0, asr #1
00117cd6  strh.w     r0, [sp, #0x10]
00117cda  b          #0x117cbc
00117cdc  ldrh       r1, [r4, #4]
00117cde  add        r1, r0
00117ce0  ldrh.w     r0, [sp, #0x18]
00117ce4  subs       r1, r1, r0
00117ce6  strh.w     r1, [sp, #0x10]
00117cea  ldrh       r2, [r4, #4]
00117cec  subs       r2, r2, r0
00117cee  subs       r1, r1, r2
00117cf0  strh.w     r1, [sp, #8]
00117cf4  ldrh       r1, [r4, #4]
00117cf6  ldrh.w     fp, [r4]
00117cfa  subs       r0, r1, r0
00117cfc  uxth.w     sl, r0
00117d00  b          #0x117cbc
00117d02  movs       r3, #0
00117d04  movs       r2, #0xc
00117d06  mov        r1, r5
00117d08  add        r0, sp, #0x1c
00117d0a  bl         #0x118872
00117d0e  ldrh.w     r2, [sp, #0x1a]
00117d12  mov        r1, r7
00117d14  mov        r0, r5
00117d16  bl         #0x118e08
00117d1a  lsls       r0, r7, #0x13
00117d1c  bpl        #0x117d3a
00117d1e  ldrh       r0, [r5, #6]
00117d20  str        r0, [sp, #0x30]
00117d22  ldrh.w     r0, [sp, #0x14]
00117d26  strh       r0, [r5, #8]
00117d28  and        r1, r7, #0xc00
00117d2c  movs       r2, #0
00117d2e  mov        r0, r5
00117d30  adds       r1, r1, #2
00117d32  bl         #0x11956e
00117d36  ldrh       r0, [r5, #0xa]
00117d38  strh       r0, [r5, #6]
00117d3a  ldr        r0, [sp, #4]
00117d3c  cmp        r0, #2
00117d3e  beq        #0x117d66
00117d40  mov        r2, r0
00117d42  add        r1, sp, #0x10
00117d44  mov        r0, r5
00117d46  bl         #0x1191e4
00117d4a  mov        r8, r0
00117d4c  lsls       r0, r7, #0x13
00117d4e  bpl        #0x117d54
00117d50  ldr        r0, [sp, #0x30]
00117d52  strh       r0, [r5, #6]
00117d54  ldr        r1, [pc, #0x264]
00117d56  movs       r0, #2
00117d58  strb       r0, [r1]
00117d5a  mov        r0, r7
00117d5c  bl         #0x117fdc
00117d60  cmp        r0, #1
00117d62  beq        #0x117d72
00117d64  b          #0x117d88
00117d66  movs       r2, #1
00117d68  add        r1, sp, #0x10
00117d6a  mov        r0, r5
00117d6c  bl         #0x118534
00117d70  b          #0x117d4a
00117d72  ldr        r0, [pc, #0x24c]
00117d74  strh.w     fp, [r0]
00117d78  strh.w     sl, [r0, #4]
00117d7c  ldr        r2, [r5]
00117d7e  ldr        r1, [sp, #0x1c]
00117d80  sub.w      r0, r8, r2
00117d84  add.w      r8, r1, r0
00117d88  ldrh       r0, [r4, #4]
00117d8a  cmp        r0, r6
00117d8c  bhs        #0x117d92
00117d8e  movs       r0, #3
00117d90  strh       r0, [r5, #0xa]
00117d92  tst.w      r7, #0xf0
00117d96  beq        #0x117da6
00117d98  cmp.w      sb, #4
00117d9c  beq        #0x117da6
00117d9e  cmp.w      sb, #2
00117da2  beq        #0x117dca
00117da4  b          #0x117e0e
00117da6  ldrh       r0, [r5, #0xa]
00117da8  cmp        r0, #3
00117daa  bne        #0x117e0e
00117dac  ldrh.w     r0, [sp, #0xc]
00117db0  cbz        r0, #0x117e0e
00117db2  movs       r1, #1
00117db4  movs       r0, #0
00117db6  strd       r0, r1, [sp]
00117dba  ldrsb.w    r1, [r5, #4]
00117dbe  mov        r3, r7
00117dc0  add        r2, sp, #8
00117dc2  mov        r0, r8
00117dc4  bl         #0x117802
00117dc8  b          #0x117e0e
00117dca  ldrh       r0, [r5, #0xa]
00117dcc  cmp        r0, #4
00117dce  bhs        #0x117e0e
00117dd0  tbb        [pc, r0]
00117dd4  adds       r5, r3, #4
00117dd6  lsls       r2, r0, #8
00117dd8  ldrh       r2, [r5]
00117dda  ldrh       r1, [r5, #6]
00117ddc  sub.w      r0, r8, r2
00117de0  subs       r0, r1, r0
00117de2  strh       r0, [r5, #6]
00117de4  str.w      r8, [sp, #0x28]
00117de8  ldr        r0, [pc, #0x1d8]
00117dea  str.w      r8, [r5]
00117dee  ldrh.w     r1, [sp, #0x12]
00117df2  ldrb       r0, [r0]
00117df4  add        r0, r1
00117df6  uxth       r0, r0
00117df8  strh.w     r0, [sp, #0x12]
00117dfc  ldrh       r1, [r4, #2]
00117dfe  ldrh       r2, [r4, #6]
00117e00  add        r2, r1
00117e02  ldr        r1, [pc, #0x1b0]
00117e04  ldrb       r1, [r1]
00117e06  add        r0, r1
00117e08  cmp        r2, r0
00117e0a  bhs.w      #0x117bec
00117e0e  ldr        r0, [sp, #0x28]
00117e10  str        r0, [r5]
00117e12  ldr        r0, [sp, #0x2c]
00117e14  strh       r0, [r5, #6]
00117e16  add        sp, #0x34
00117e18  mov        r0, r8
00117e1a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00117e1e  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00117e22  mov        sl, r2
00117e24  mov        fp, r1
00117e26  mov        r4, r0
00117e28  movs       r3, #1
00117e2a  movs       r2, #0x7c
00117e2c  movs       r1, #0
00117e2e  ldr        r0, [pc, #0x198]
00117e30  bl         #0x118872
00117e34  movs       r3, #0
00117e36  movs       r2, #0xc
00117e38  mov        r1, r4
00117e3a  mov        r0, sp
00117e3c  bl         #0x118872
00117e40  ldr        r5, [pc, #0x178]
00117e42  movs       r6, #0
00117e44  ldr        r7, [pc, #0x180]
00117e46  strb       r6, [r5]
00117e48  ldrsb.w    r0, [r4, #4]
00117e4c  mov.w      sb, #0x7d
00117e50  mov.w      r8, #0x7c
00117e54  cmp        r0, #0x7e
00117e56  beq        #0x117eb4
00117e58  cmp        r0, #0x7c
00117e5a  beq        #0x117eca
00117e5c  ldrh.w     r4, [sp, #6]
00117e60  cmp        r4, #0x7c
00117e62  bls        #0x117e80
00117e64  ldrb.w     r0, [sp, #4]
00117e68  cmp        r0, #0x7d
00117e6a  ldr        r0, [sp]
00117e6c  beq        #0x117efa
00117e6e  movs       r3, #3
00117e70  movs       r2, #0
00117e72  mov        r1, r2
00117e74  bl         #0x118872
00117e78  uxth       r4, r0
00117e7a  cmp        r4, #0x7c
00117e7c  bls        #0x117e80
00117e7e  movs       r4, #0x7c
00117e80  movs       r3, #0
00117e82  mov        r2, r4
00117e84  ldr        r0, [pc, #0x140]
00117e86  ldr        r1, [sp]
00117e88  bl         #0x118872
00117e8c  str        r7, [sp]
00117e8e  strh.w     r4, [sp, #6]
00117e92  lsls.w     r0, sl, #0x11
00117e96  bpl        #0x117f2a
00117e98  mov        r0, sp
00117e9a  bl         #0x119578
00117e9e  mov        r4, r0
00117ea0  mov        r0, sl
00117ea2  bl         #0x117fdc
00117ea6  cbz        r0, #0x117efe
00117ea8  ldr        r0, [pc, #0x120]
00117eaa  ldrb       r1, [r0]
00117eac  movs       r0, #3
00117eae  cmp        r1, #0x17
00117eb0  beq        #0x117f18
00117eb2  b          #0x117f1c
00117eb4  ldrh.w     r0, [sp]
00117eb8  strh.w     r8, [sp, #6]
00117ebc  str        r7, [sp]
00117ebe  strb.w     sb, [sp, #4]
00117ec2  mov        r1, sp
00117ec4  bl         #0x11893e
00117ec8  b          #0x117e92
00117eca  ldr        r4, [pc, #0x104]
00117ecc  ldrh.w     r2, [sp, #6]
00117ed0  movs       r3, #0
00117ed2  ldr        r1, [sp]
00117ed4  ldr        r0, [r4]
00117ed6  bl         #0x118872
00117eda  ldrh.w     r1, [sp, #6]
00117ede  ldr        r0, [r4]
00117ee0  add        r2, sp, #0xc
00117ee2  strb       r6, [r0, r1]
00117ee4  ldr        r1, [pc, #0xe0]
00117ee6  bl         #0x119582
00117eea  ldrh.w     r0, [sp, #0xc]
00117eee  strh.w     r0, [sp, #6]
00117ef2  str        r7, [sp]
00117ef4  strb.w     sb, [sp, #4]
00117ef8  b          #0x117e92
00117efa  movs       r3, #7
00117efc  b          #0x117e70
00117efe  cbz        r4, #0x117f2a
00117f00  cmp        r4, #1
00117f02  bne        #0x117f0a
00117f04  mov        r0, sp
00117f06  bl         #0x11958c
00117f0a  ldrh.w     r2, [sp, #6]
00117f0e  movs       r1, #0
00117f10  ldr        r0, [sp]
00117f12  bl         #0x119550
00117f16  b          #0x117f2a
00117f18  cmp        r4, #1
00117f1a  beq        #0x117f20
00117f1c  cbz        r4, #0x117f28
00117f1e  b          #0x117f2a
00117f20  mov        r0, sp
00117f22  bl         #0x11958c
00117f26  b          #0x117f2a
00117f28  strb       r0, [r5]
00117f2a  mov        r0, sl
00117f2c  bl         #0x117fdc
00117f30  cmp        r0, #1
00117f32  bne        #0x117f5a
00117f34  ldrb       r0, [r5]
00117f36  cbz        r0, #0x117f3e
00117f38  cmp        r0, #1
00117f3a  beq        #0x117f4c
00117f3c  b          #0x117f5a
00117f3e  strh.w     r8, [sp, #8]
00117f42  mov        r0, sp
00117f44  bl         #0x119596
00117f48  movs       r0, #1
00117f4a  strb       r0, [r5]
00117f4c  strh.w     r8, [sp, #8]
00117f50  mov        r0, sp
00117f52  bl         #0x1195a0
00117f56  movs       r0, #2
00117f58  strb       r0, [r5]
00117f5a  ldrb.w     r0, [sp, #4]
00117f5e  cmp        r0, #0x7d
00117f60  bne        #0x117f68
00117f62  movs       r0, #0x7f
00117f64  strb.w     r0, [sp, #4]
00117f68  ldr        r4, [pc, #0x4c]
00117f6a  mov        r2, sl
00117f6c  mov        r1, fp
00117f6e  strb       r6, [r4]
00117f70  mov        r0, sp
00117f72  bl         #0x117bac
00117f76  ldrb       r0, [r4]
00117f78  cmp        r0, #1
00117f7a  beq        #0x117f84
00117f7c  movs       r0, #1
00117f7e  add        sp, #0x10
00117f80  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00117f84  movs       r3, #1
00117f86  movs       r2, #0x7c
00117f88  movs       r1, #0
00117f8a  ldr        r0, [pc, #0x48]
00117f8c  bl         #0x118872
00117f90  ldrh.w     r2, [sp, #6]
00117f94  movs       r3, #0
00117f96  ldr        r0, [pc, #0x3c]
00117f98  ldr        r1, [sp]
00117f9a  bl         #0x118872
00117f9e  ldr        r0, [pc, #0x38]
00117fa0  ldr        r1, [pc, #0x30]
00117fa2  str        r1, [r0]
00117fa4  ldrb.w     r1, [sp, #4]
00117fa8  strb       r1, [r0, #4]
00117faa  ldrh.w     r1, [sp, #6]
00117fae  strh       r1, [r0, #6]
00117fb0  movs       r0, #2
00117fb2  b          #0x117f7e
00117fb4  ldr        r0, [pc, #0x54]
00117fb6  movs       r0, r4
00117fb8  ldr        r0, [pc, #0x68]
00117fba  movs       r0, r4
00117fbc  ldr        r0, [pc, #0x74]
00117fbe  movs       r0, r4
00117fc0  ldr        r3, [pc, #0x160]
00117fc2  movs       r0, r4
00117fc4  ldr        r0, [pc, #0x58]
00117fc6  movs       r0, r4
00117fc8  ldr        r0, [pc, #0xb0]
00117fca  movs       r0, r4
00117fcc  ldr        r0, [pc, #0x94]
00117fce  movs       r0, r4
00117fd0  ldr        r0, [pc, #0x80]
00117fd2  movs       r0, r4
00117fd4  ldr        r0, [pc, #0x2a0]
00117fd6  movs       r0, r4
00117fd8  ldr        r1, [pc, #0x100]
00117fda  movs       r0, r4
00117fdc  ldr        r1, [pc, #0x14]
00117fde  ldrb       r1, [r1]
00117fe0  cmp        r1, #0x18
00117fe2  beq        #0x117fe8
00117fe4  cmp        r1, #0x17
00117fe6  bne        #0x117ff0
00117fe8  lsls       r0, r0, #0x10
00117fea  bmi        #0x117ff0
00117fec  movs       r0, #1
00117fee  bx         lr
00117ff0  movs       r0, #0
00117ff2  bx         lr
00117ff4  ldr        r0, [pc, #0x94]
00117ff6  movs       r0, r4
00117ff8  push.w     {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00117ffc  sub        sp, #0x24
00117ffe  mov        r4, r2
00118000  mov        sb, r1
00118002  mov        r8, r0
00118004  cmp        r1, #0x7f
00118006  beq        #0x11803e
00118008  movs       r0, #0
0011800a  mov        sl, r0
0011800c  movs       r3, #0
0011800e  movs       r2, #8
00118010  mov        r1, r4
00118012  add        r0, sp, #0x10
00118014  bl         #0x118872
00118018  ldr        r7, [pc, #0x278]
0011801a  mov.w      fp, #1
0011801e  movs       r3, #0
00118020  movs       r2, #8
00118022  mov        r1, r4
00118024  add        r0, sp, #8
00118026  bl         #0x118872
0011802a  ldr        r0, [r7]
0011802c  cmp.w      sl, #0
00118030  beq        #0x118042
00118032  ldrb       r1, [r0]
00118034  ldrb       r0, [r0, #1]
00118036  add.w      r0, r1, r0, lsl #8
0011803a  uxth       r0, r0
0011803c  b          #0x118044
0011803e  movs       r0, #1
00118040  b          #0x11800a
00118042  ldrb       r0, [r0]
00118044  cbz        r0, #0x118072
00118046  ldr        r3, [pc, #0x254]
00118048  ldr        r5, [pc, #0x24c]
0011804a  ldr        r0, [r7]
0011804c  ldr        r3, [r3]
0011804e  mov        r1, sb
00118050  ldr        r2, [r5]
00118052  blx        r3
00118054  ldr        r2, [pc, #0x248]
00118056  ldr        r1, [r5]
00118058  ldrb       r2, [r2]
0011805a  add        r1, r2
0011805c  ldrb       r6, [r1, #-0x1]
00118060  ldr        r1, [r7]
00118062  adds       r5, r1, r0
00118064  ldrb       r0, [r7, #0x10]
00118066  cmp        r0, r6
00118068  blo        #0x1180b6
0011806a  movs       r0, #0
0011806c  strb       r0, [r7, #0x10]
0011806e  str        r5, [r7]
00118070  b          #0x11801e
00118072  ldr        r0, [r7, #4]
00118074  str        r0, [r7]
00118076  movs       r0, #0
00118078  strb       r0, [r7, #0x10]
0011807a  mov        r0, r8
0011807c  bl         #0x11827c
00118080  ldr        r1, [pc, #0x220]
00118082  cmp        r0, #1
00118084  beq        #0x11809e
00118086  strh.w     fp, [sp, #0xc]
0011808a  ldrh       r0, [r1, #4]
0011808c  strh.w     r0, [sp, #0xa]
00118090  add        r0, sp, #8
00118092  bl         #0x1187c0
00118096  movs       r0, #0
00118098  add        sp, #0x24
0011809a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0011809e  ldrh       r0, [r4, #4]
001180a0  ldrh       r2, [r4]
001180a2  add        r0, r2
001180a4  subs       r0, r0, #1
001180a6  strh.w     r0, [sp, #8]
001180aa  ldrh       r0, [r1, #4]
001180ac  strh.w     r0, [sp, #0xa]
001180b0  strh.w     fp, [sp, #0xc]
001180b4  b          #0x118090
001180b6  movs       r2, #0
001180b8  ldrh       r0, [r7, #0x1a]
001180ba  mov        r1, r2
001180bc  bl         #0x118916
001180c0  ldrb       r0, [r7, #0x12]
001180c2  and        r0, r0, #3
001180c6  cmp        r0, #1
001180c8  bne        #0x1180d4
001180ca  movs       r2, #0
001180cc  ldrh       r0, [r7, #0x14]
001180ce  mov        r1, r2
001180d0  bl         #0x11891e
001180d4  ldrb       r0, [r7, #0x10]
001180d6  subs       r0, r6, r0
001180d8  strh.w     r0, [sp, #0x14]
001180dc  mov        r0, r8
001180de  bl         #0x11827c
001180e2  cmp        r0, #1
001180e4  bne        #0x1180f6
001180e6  ldrh       r0, [r4, #4]
001180e8  ldrh       r1, [r4]
001180ea  add        r0, r1
001180ec  ldrh.w     r1, [sp, #0x14]
001180f0  subs       r0, r0, r1
001180f2  strh.w     r0, [sp, #0x10]
001180f6  ldrb       r0, [r7, #0x10]
001180f8  strd       r0, fp, [sp]
001180fc  mov        r6, fp
001180fe  and        r3, r8, #3
00118102  add        r2, sp, #0x10
00118104  mov        r1, sb
00118106  ldr        r0, [r7]
00118108  bl         #0x117802
0011810c  mov        r0, r8
0011810e  bl         #0x11827c
00118112  cmp        r0, #1
00118114  ldrh       r0, [r4]
00118116  beq        #0x11811e
00118118  ldrh.w     r1, [sp, #0x14]
0011811c  add        r0, r1
0011811e  strh.w     r0, [sp, #8]
00118122  movw       sl, #0xffff
00118126  add.w      fp, sp, #8
0011812a  ldrh       r0, [r4, #4]
0011812c  ldrh.w     r1, [sp, #0x14]
00118130  strh.w     sl, [sp, #0x1e]
00118134  subs       r0, r0, r1
00118136  strh.w     r0, [sp, #0xc]
0011813a  str        r5, [sp, #0x18]
0011813c  strb.w     sb, [sp, #0x1c]
00118140  mov        r2, r8
00118142  add        r1, sp, #8
00118144  add        r0, sp, #0x18
00118146  bl         #0x117bac
0011814a  ldrh.w     r0, [sp, #0x22]
0011814e  cmp        r0, #3
00118150  beq        #0x11818a
00118152  add.w      r1, fp, #2
00118156  add        r0, sp, #8
00118158  bl         #0x118926
0011815c  lsls.w     r0, r8, #0x16
00118160  bpl        #0x118166
00118162  ldr        r5, [r7, #4]
00118164  b          #0x11812a
00118166  mov        r0, r8
00118168  bl         #0x11827c
0011816c  cmp        r0, #1
0011816e  beq        #0x11818e
00118170  ldrh       r0, [r4]
00118172  ldrh       r1, [r4, #4]
00118174  add        r0, r1
00118176  ldrh.w     r1, [sp, #8]
0011817a  subs       r0, r0, #1
0011817c  cmp        r0, r1
0011817e  blt        #0x11818a
00118180  strh.w     r6, [sp, #0xc]
00118184  add        r0, sp, #8
00118186  bl         #0x1187c0
0011818a  movs       r0, #1
0011818c  b          #0x118098
0011818e  ldr        r1, [pc, #0x118]
00118190  ldrh       r0, [r1, #4]
00118192  cmp        r0, #0
00118194  beq        #0x11818a
00118196  ldrh       r1, [r1]
00118198  add        r0, r1
0011819a  subs       r0, r0, #1
0011819c  strh.w     r0, [sp, #8]
001181a0  b          #0x118180
001181a2  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
001181a6  mov        r5, r2
001181a8  mov        r4, r0
001181aa  ldr        r7, [pc, #0xe8]
001181ac  movs       r0, #0
001181ae  uxth       r2, r2
001181b0  mov        sl, r1
001181b2  movw       r3, #0xffff
001181b6  add.w      sb, r7, #8
001181ba  cmp        r2, #1
001181bc  beq        #0x1181d2
001181be  ldrb       r0, [r7, #0x10]
001181c0  mov        r2, sb
001181c2  adds       r0, r0, #1
001181c4  strb       r0, [r7, #0x10]
001181c6  ldrsb.w    r1, [r7, #0x11]
001181ca  ldrh       r0, [r7, #0x12]
001181cc  pop.w      {r4, r5, r6, r7, r8, sb, sl, lr}
001181d0  b          #0x117ff8
001181d2  lsrs       r6, r5, #0x10
001181d4  lsls       r1, r6, #0x16
001181d6  mov.w      r8, #0
001181da  bpl        #0x1181ee
001181dc  ldrb       r1, [r4, #4]
001181de  cmp        r1, #0x7f
001181e0  beq        #0x1181fc
001181e2  movs       r3, #4
001181e4  movs       r2, #2
001181e6  adr        r1, #0xc4
001181e8  ldr        r0, [r4]
001181ea  bl         #0x118872
001181ee  strb.w     r8, [r7, #0x10]
001181f2  ldr        r0, [r4]
001181f4  ldrb       r1, [r0]
001181f6  cmp        r1, #0xff
001181f8  beq        #0x118244
001181fa  b          #0x11824e
001181fc  ldr        r1, [r4]
001181fe  ldrb       r2, [r1, r0]
00118200  cbnz       r2, #0x118208
00118202  adds       r2, r0, #1
00118204  ldrb       r2, [r1, r2]
00118206  cbz        r2, #0x118212
00118208  adds       r0, r0, #2
0011820a  uxtb       r0, r0
0011820c  cmp        r0, #0x66
0011820e  blo        #0x1181fe
00118210  b          #0x1181ee
00118212  movs       r2, #0x20
00118214  strb       r2, [r1, r0]
00118216  ldr        r3, [r4]
00118218  add.w      ip, r0, #1
0011821c  adds       r0, r0, #2
0011821e  strb.w     r8, [r3, ip]
00118222  ldr        r3, [r4]
00118224  uxtb       r0, r0
00118226  mov        r1, r8
00118228  strb       r2, [r3, r0]
0011822a  ldr        r3, [r4]
0011822c  adds       r2, r0, #1
0011822e  adds       r0, r0, #2
00118230  strb.w     r8, [r3, r2]
00118234  ldr        r2, [r4]
00118236  uxtb       r0, r0
00118238  strb.w     r8, [r2, r0]
0011823c  ldr        r2, [r4]
0011823e  adds       r0, r0, #1
00118240  strb       r1, [r2, r0]
00118242  b          #0x1181ee
00118244  ldrb       r1, [r0, #1]
00118246  cmp        r1, #0xfe
00118248  bne        #0x11824e
0011824a  adds       r0, r0, #2
0011824c  str        r0, [r4]
0011824e  str        r0, [r7, #4]
00118250  str        r0, [r7]
00118252  movs       r3, #0
00118254  movs       r2, #8
00118256  mov        r1, sl
00118258  mov        r0, sb
0011825a  bl         #0x118872
0011825e  ldrb       r0, [r4, #4]
00118260  strb       r0, [r7, #0x11]
00118262  ubfx       r0, r6, #2, #2
00118266  cmp        r0, #1
00118268  bne        #0x118272
0011826a  bic        r0, r6, #0xc
0011826e  bfi        r5, r0, #0x10, #0x10
00118272  lsrs       r0, r5, #0x10
00118274  strh       r0, [r7, #0x12]
00118276  movs       r0, #1
00118278  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
0011827c  ldr        r1, [pc, #0x30]
0011827e  ldrb       r1, [r1]
00118280  cmp        r1, #0x18
00118282  beq        #0x118288
00118284  cmp        r1, #0x17
00118286  bne        #0x118290
00118288  lsls       r0, r0, #0x10
0011828a  bmi        #0x118290
0011828c  movs       r0, #1
0011828e  bx         lr
00118290  movs       r0, #0
00118292  bx         lr
00118294  ldr        r1, [pc, #0x90]
00118296  movs       r0, r4
00118298  ldr        r0, [pc, #0x40]
0011829a  movs       r0, r4
0011829c  ldr        r3, [pc, #0x210]
0011829e  movs       r0, r4
001182a0  ldr        r0, [pc, #0x64]
001182a2  movs       r0, r4
001182a4  ldr        r1, [pc, #0x130]
001182a6  movs       r0, r4
001182a8  ldr        r3, [pc, #0x160]
001182aa  movs       r0, r4
001182ac  movs       r0, #0x20
001182ae  movs       r0, r0
001182b0  ldr        r0, [pc, #0x94]
001182b2  movs       r0, r4
001182b4  push       {r4, r5, r6, r7, lr}
001182b6  mov        r7, r2
001182b8  mov        r2, r0
001182ba  mov        r5, r3
001182bc  mov        r4, r1
001182be  ldr        r0, [r3]
001182c0  sub        sp, #0x5c
001182c2  movs       r3, #0xf
001182c4  movs       r1, #0
001182c6  bl         #0x11885c
001182ca  movs       r3, #0x11
001182cc  movs       r2, #0x1c
001182ce  add        r1, sp, #0x10
001182d0  ldr        r0, [r5]
001182d2  bl         #0x11885c
001182d6  ldrh.w     r0, [sp, #0x2a]
001182da  mov.w      r5, #0
001182de  lsls       r1, r0, #0x1c
001182e0  bmi        #0x1182e6
001182e2  strh.w     r5, [sp, #0x16]
001182e6  lsls       r0, r0, #0x1b
001182e8  bmi        #0x1182ee
001182ea  strh.w     r5, [sp, #0x18]
001182ee  movs       r3, #1
001182f0  movs       r2, #0xb
001182f2  movs       r1, #0
001182f4  mov        r0, sp
001182f6  bl         #0x118872
001182fa  ldrh.w     r0, [r4, #0x5e]
001182fe  cmp        r0, #0
00118300  beq        #0x1183da
00118302  ldrh.w     r0, [r4, #0x60]
00118306  ldrh.w     r2, [sp, #0x16]
0011830a  movs       r3, #0xa
0011830c  add        r1, sp, #0x40
0011830e  adds       r0, r0, #1
00118310  adds       r4, #0x5e
00118312  bl         #0x118872
00118316  ldrh.w     r2, [sp, #0x18]
0011831a  ldrh       r0, [r4]
0011831c  movs       r3, #0xa
0011831e  add        r1, sp, #0x48
00118320  bl         #0x118872
00118324  ldrh.w     r0, [sp, #0x2a]
00118328  mov.w      r6, #2
0011832c  lsls       r0, r0, #0x1f
0011832e  beq        #0x118400
00118330  ldrh.w     r0, [sp, #0x26]
00118334  strh.w     r0, [sp, #0x2c]
00118338  ldrh.w     r0, [sp, #0x22]
0011833c  strh.w     r0, [sp, #0x2e]
00118340  ldrh.w     r0, [sp, #0x24]
00118344  strh.w     r0, [sp, #0x30]
00118348  ldrh.w     r0, [sp, #0x1e]
0011834c  strh.w     r0, [sp, #0x32]
00118350  ldrh.w     r0, [sp, #0x10]
00118354  strh.w     r0, [sp, #0x34]
00118358  ldrh.w     r0, [sp, #0x12]
0011835c  strh.w     r0, [sp, #0x36]
00118360  strh.w     r5, [sp, #0x38]
00118364  ldrb.w     r0, [sp, #0x14]
00118368  strb.w     r0, [sp, #0x3a]
0011836c  ldrb.w     r0, [sp, #0x15]
00118370  strb.w     r0, [sp, #0x3b]
00118374  movs       r2, #0
00118376  movs       r3, #3
00118378  mov        r1, r2
0011837a  add        r0, sp, #0x40
0011837c  bl         #0x118872
00118380  mov        r2, r0
00118382  movs       r3, #6
00118384  add        r1, sp, #0x40
00118386  mov        r0, sp
00118388  bl         #0x118872
0011838c  movs       r2, #0
0011838e  movs       r3, #3
00118390  mov        r1, r2
00118392  add        r0, sp, #0x48
00118394  bl         #0x118872
00118398  mov        r2, r0
0011839a  movs       r3, #4
0011839c  add        r1, sp, #0x48
0011839e  mov        r0, sp
001183a0  bl         #0x118872
001183a4  movs       r2, #0
001183a6  movs       r3, #3
001183a8  mov        r1, r2
001183aa  add        r0, sp, #0x40
001183ac  bl         #0x118872
001183b0  strb.w     r0, [sp, #0x3d]
001183b4  ldrh.w     r0, [sp, #0x2a]
001183b8  ubfx       r0, r0, #1, #2
001183bc  cmp        r0, #1
001183be  beq        #0x1183ee
001183c0  cmp        r0, #2
001183c2  beq        #0x1183f6
001183c4  strb.w     r5, [sp, #0x3c]
001183c8  cmp        r7, #3
001183ca  beq        #0x1183fc
001183cc  movs       r2, #1
001183ce  add        r1, sp, #0x2c
001183d0  mov        r0, sp
001183d2  bl         #0x1195aa
001183d6  add        sp, #0x5c
001183d8  pop        {r4, r5, r6, r7, pc}
001183da  movs       r0, #0x30
001183dc  strb.w     r0, [sp, #0x40]
001183e0  strb.w     r0, [sp, #0x48]
001183e4  strb.w     r5, [sp, #0x41]
001183e8  strb.w     r5, [sp, #0x49]
001183ec  b          #0x118324
001183ee  movs       r0, #1
001183f0  strb.w     r0, [sp, #0x3c]
001183f4  b          #0x1183c8
001183f6  strb.w     r6, [sp, #0x3c]
001183fa  b          #0x1183c8
001183fc  movs       r2, #2
001183fe  b          #0x1183ce
00118400  movs       r4, #0
00118402  movs       r3, #3
00118404  mov        r2, r4
00118406  mov        r1, r4
00118408  add        r0, sp, #0x40
0011840a  bl         #0x118872
0011840e  adds       r2, r0, #1
00118410  movs       r3, #6
00118412  add        r1, sp, #0x40
00118414  mov        r0, sp
00118416  bl         #0x118872
0011841a  movs       r2, #0
0011841c  movs       r3, #3
0011841e  mov        r1, r2
00118420  ldr        r0, [pc, #0x108]
00118422  bl         #0x118872
00118426  mov        r2, r0
00118428  movs       r3, #4
0011842a  ldr        r1, [pc, #0x100]
0011842c  mov        r0, sp
0011842e  bl         #0x118872
00118432  movs       r2, #0
00118434  movs       r3, #3
00118436  mov        r1, r2
00118438  add        r0, sp, #0x48
0011843a  bl         #0x118872
0011843e  mov        r2, r0
00118440  movs       r3, #4
00118442  add        r1, sp, #0x48
00118444  mov        r0, sp
00118446  bl         #0x118872
0011844a  movs       r2, #0
0011844c  mov        r1, r2
0011844e  add        r0, sp, #0x50
00118450  bl         #0x118908
00118454  ldrh.w     r0, [sp, #0x1a]
00118458  strh.w     r0, [sp, #0x2c]
0011845c  ldrh.w     r0, [sp, #0x1c]
00118460  strh.w     r0, [sp, #0x2e]
00118464  ldrh.w     r0, [sp, #0x1e]
00118468  strh.w     r0, [sp, #0x30]
0011846c  ldrh.w     r0, [sp, #0x20]
00118470  strh.w     r0, [sp, #0x32]
00118474  ldrh.w     r0, [sp, #0x2a]
00118478  lsls       r0, r0, #0x1a
0011847a  bpl        #0x118496
0011847c  ldrh.w     r0, [sp, #0x26]
00118480  sub.w      r1, r0, #0xff00
00118484  subs       r1, #0xff
00118486  beq        #0x1184b0
00118488  ldrh.w     r2, [sp, #0x24]
0011848c  ldrh.w     r1, [sp, #0x22]
00118490  bl         #0x1189c0
00118494  b          #0x1184b0
00118496  movs       r2, #0
00118498  movs       r4, #1
0011849a  ldrh.w     r0, [sp, #0x26]
0011849e  mov        r1, r2
001184a0  bl         #0x11891e
001184a4  ldr        r0, [pc, #0x88]
001184a6  ldrh       r0, [r0, #4]
001184a8  uxth       r1, r0
001184aa  add        r0, sp, #0x2c
001184ac  bl         #0x118ab0
001184b0  ldrh.w     r0, [sp, #0x2a]
001184b4  tst.w      r0, #0xc0
001184b8  beq        #0x1184c4
001184ba  ubfx       r0, r0, #6, #2
001184be  cmp        r0, #2
001184c0  beq        #0x1184ca
001184c2  b          #0x1184ce
001184c4  orr        r4, r4, #0x800
001184c8  b          #0x1184ce
001184ca  orr        r4, r4, #0x400
001184ce  movs       r2, #0
001184d0  ldrh.w     r0, [sp, #0x28]
001184d4  mov        r1, r2
001184d6  bl         #0x118916
001184da  ldrh.w     r0, [sp, #0x2a]
001184de  tst.w      r0, #6
001184e2  beq        #0x1184fc
001184e4  ubfx       r0, r0, #1, #2
001184e8  cmp        r0, #1
001184ea  beq        #0x1184f2
001184ec  cmp        r0, #2
001184ee  beq        #0x1184f8
001184f0  b          #0x1184fc
001184f2  orr        r4, r4, #4
001184f6  b          #0x1184fc
001184f8  orr        r4, r4, #8
001184fc  strb.w     r6, [sp, #0x38]
00118500  movs       r0, #0xb
00118502  strh.w     r0, [sp, #0x3a]
00118506  orr        r2, r4, #0x8000
0011850a  str.w      sp, [sp, #0x34]
0011850e  add        r1, sp, #0x2c
00118510  add        r0, sp, #0x34
00118512  bl         #0x117e1e
00118516  movs       r2, #0
00118518  mov        r1, r2
0011851a  ldr        r0, [sp, #0x50]
0011851c  bl         #0x118916
00118520  movs       r2, #0
00118522  mov        r1, r2
00118524  ldr        r0, [sp, #0x54]
00118526  bl         #0x11891e
0011852a  b          #0x1183d6
0011852c  str        r5, [sp, #0x320]
0011852e  movs       r1, r2
00118530  ldr        r3, [pc, #0x140]
00118532  movs       r0, r4
00118534  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00118538  mov        r7, r0
0011853a  ldr        r0, [pc, #0x2e8]
0011853c  sub        sp, #0x38
0011853e  mov.w      sb, #0
00118542  ldr        r0, [r0]
00118544  str        r0, [sp, #0x34]
00118546  movs       r0, #1
00118548  strd       sb, r0, [sp, #0x28]
0011854c  ldrsb.w    r0, [r7, #4]
00118550  ldrh       r6, [r7, #6]
00118552  ldr        r5, [r7]
00118554  mov        r4, r1
00118556  mov        r8, sb
00118558  str        r0, [sp, #0xc]
0011855a  cmp        r0, #0x7f
0011855c  beq        #0x11865c
0011855e  ldr        r0, [pc, #0x2c8]
00118560  ldr        r0, [r0]
00118562  str        r0, [sp, #0x30]
00118564  ldr        r0, [sp, #0x40]
00118566  cmp        r0, #0
00118568  beq        #0x118660
0011856a  ldr.w      ip, [pc, #0x2c0]
0011856e  ldrh.w     r1, [ip, #8]
00118572  cmp        r1, #0
00118574  beq        #0x11865a
00118576  ldr        r0, [pc, #0x2b8]
00118578  mov.w      r2, #0x1400
0011857c  ldrh       r3, [r0]
0011857e  cmp        r3, r2
00118580  bls        #0x118584
00118582  strh       r2, [r0]
00118584  ldrh       r0, [r0]
00118586  ldrh       r3, [r4, #4]
00118588  lsrs       r2, r0, #1
0011858a  udiv       r0, r2, r1
0011858e  sub.w      r2, r3, r8
00118592  cmp        r2, r0
00118594  bge        #0x11859c
00118596  uxth       r0, r2
00118598  movs       r2, #0
0011859a  str        r2, [sp, #0x2c]
0011859c  mov        r2, ip
0011859e  ldrh       r3, [r4]
001185a0  ldrh.w     ip, [ip, #2]
001185a4  sub.w      r3, r3, ip
001185a8  strh.w     r3, [sp, #0x14]
001185ac  ldrh       r3, [r4, #2]
001185ae  ldrh       r2, [r2, #4]
001185b0  strh.w     r1, [sp, #0x1a]
001185b4  subs       r3, r3, r2
001185b6  strh.w     r3, [sp, #0x16]
001185ba  strh.w     r0, [sp, #0x18]
001185be  ldrh.w     ip, [r4]
001185c2  ldr        r3, [pc, #0x270]
001185c4  add        ip, r8
001185c6  strh.w     ip, [r3]
001185ca  strh       r2, [r3, #2]
001185cc  strh       r0, [r3, #4]
001185ce  strh       r1, [r3, #6]
001185d0  ldr        r3, [pc, #0x264]
001185d2  movs       r2, #2
001185d4  add        r1, sp, #0x14
001185d6  ldr        r3, [r3]
001185d8  ldr        r0, [sp, #0x34]
001185da  blx        r3
001185dc  movs       r0, #0
001185de  strh.w     r0, [sp, #0x14]
001185e2  mov.w      sl, #0
001185e6  cmp        r6, #0
001185e8  beq        #0x1186b0
001185ea  ldr.w      ip, [sp, #0x30]
001185ee  add        r3, sp, #0x24
001185f0  mov        r1, r6
001185f2  mov        r0, r5
001185f4  ldr        r2, [sp, #0xc]
001185f6  blx        ip
001185f8  cmp        r0, #0
001185fa  beq        #0x1186ba
001185fc  cmp        r0, #1
001185fe  beq        #0x1186c2
00118600  cmp        r0, #2
00118602  beq        #0x1186ca
00118604  cmp        r0, #4
00118606  beq        #0x1186ba
00118608  ldr        r0, [sp, #0x28]
0011860a  cmp        r0, #1
0011860c  beq        #0x1186ec
0011860e  ldr        r3, [pc, #0x230]
00118610  ldr.w      fp, [pc, #0x228]
00118614  mov        r0, r5
00118616  ldr        r3, [r3]
00118618  ldr.w      r2, [fp]
0011861c  ldr        r1, [sp, #0xc]
0011861e  blx        r3
00118620  ldr        r1, [pc, #0x220]
00118622  strb.w     r0, [sp, #0x24]
00118626  ldr.w      r0, [fp]
0011862a  ldrb       r1, [r1]
0011862c  add        r1, r0
0011862e  ldrb       r1, [r1, #-0x1]
00118632  str        r1, [sp, #0x10]
00118634  ldr        r1, [pc, #0x1fc]
00118636  ldrh       r3, [r1]
00118638  ldr        r1, [sp, #0x10]
0011863a  add.w      fp, sl, r1
0011863e  ldr        r1, [pc, #0x208]
00118640  add.w      r2, r3, fp
00118644  ldrh       r3, [r1]
00118646  ldrh       r1, [r1, #4]
00118648  add        r1, r3
0011864a  cmp        r2, r1
0011864c  bls        #0x1186de
0011864e  mov.w      sb, #1
00118652  movs       r0, #3
00118654  b          #0x1186b6
00118656  b          #0x11865c
00118658  b          #0x118660
0011865a  b          #0x1186a8
0011865c  ldr        r0, [pc, #0x1ec]
0011865e  b          #0x118560
00118660  ldr        r1, [pc, #0x1c8]
00118662  ldrb       r0, [r4, #2]
00118664  ldrb       r2, [r1, #4]
00118666  subs       r0, r0, r2
00118668  uxtb       r0, r0
0011866a  str        r0, [sp, #0x20]
0011866c  ldrb       r2, [r4, #6]
0011866e  add        r0, r2
00118670  uxtb       r0, r0
00118672  str        r0, [sp, #0x1c]
00118674  ldrh       r0, [r4]
00118676  ldrh       r1, [r1, #2]
00118678  movs       r2, #8
0011867a  subs       r0, r0, r1
0011867c  strh.w     r0, [sp, #0x14]
00118680  ldr        r0, [pc, #0x1cc]
00118682  ldrb       r1, [r0]
00118684  ldr        r0, [sp, #0x1c]
00118686  subs       r0, r1, r0
00118688  strh.w     r0, [sp, #0x16]
0011868c  ldrh       r0, [r4, #6]
0011868e  strh.w     r0, [sp, #0x1a]
00118692  ldrh       r0, [r4, #4]
00118694  strh.w     r0, [sp, #0x18]
00118698  movs       r0, #0
0011869a  mov        r3, r0
0011869c  str        r0, [sp, #0x2c]
0011869e  mov        r1, r4
001186a0  ldr        r0, [pc, #0x190]
001186a2  bl         #0x118872
001186a6  b          #0x1185e2
001186a8  movs       r0, #0
001186aa  add        sp, #0x44
001186ac  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
001186b0  mov.w      sb, #1
001186b4  movs       r0, #0
001186b6  strh       r0, [r7, #0xa]
001186b8  b          #0x1186ec
001186ba  mov.w      sb, #1
001186be  mov        r0, sb
001186c0  b          #0x1186d6
001186c2  subs       r6, r6, #2
001186c4  uxth       r6, r6
001186c6  adds       r5, r5, #2
001186c8  b          #0x1185e6
001186ca  ldrb.w     r0, [sp, #0x24]
001186ce  mov.w      sb, #1
001186d2  add        r5, r0
001186d4  movs       r0, #2
001186d6  strh       r0, [r7, #0xa]
001186d8  movs       r0, #1
001186da  str        r0, [sp, #0x28]
001186dc  b          #0x1186ec
001186de  ldrh.w     r2, [sp, #0x18]
001186e2  cmp        fp, r2
001186e4  bls        #0x1186fa
001186e6  ldr        r0, [sp, #0x2c]
001186e8  cmp        r0, #0
001186ea  beq        #0x11864e
001186ec  cmp.w      sl, #0
001186f0  beq        #0x118764
001186f2  ldr        r0, [sp, #0x40]
001186f4  cmp        r0, #1
001186f6  beq        #0x11873e
001186f8  b          #0x11875c
001186fa  ldr        r1, [sp, #0x40]
001186fc  cbz        r1, #0x118732
001186fe  ldr        r2, [pc, #0x150]
00118700  movs       r1, #1
00118702  ldrb       r3, [r2]
00118704  movs       r2, #0
00118706  str        r2, [sp]
00118708  strd       r3, r1, [sp, #4]
0011870c  movs       r3, #0
0011870e  mov        r2, r3
00118710  add        r1, sp, #0x14
00118712  bl         #0x1195b4
00118716  ldrh.w     r1, [sp, #0x14]
0011871a  ldr        r0, [sp, #0x10]
0011871c  uxth.w     sl, fp
00118720  add        r0, r1
00118722  strh.w     r0, [sp, #0x14]
00118726  ldrb.w     r0, [sp, #0x24]
0011872a  add        r5, r0
0011872c  subs       r0, r6, r0
0011872e  uxth       r6, r0
00118730  b          #0x1185e6
00118732  ldrd       r2, r1, [sp, #0x1c]
00118736  movs       r3, #0
00118738  stm.w      sp, {r1, r2, r3}
0011873c  b          #0x11870c
0011873e  ldr        r2, [pc, #0x114]
00118740  movs       r1, #3
00118742  ldr        r0, [pc, #0xf0]
00118744  ldr        r2, [r2]
00118746  blx        r2
00118748  ldrh.w     r0, [sp, #0x18]
0011874c  ldrh.w     r2, [sp, #0x1a]
00118750  mov        r1, r0
00118752  muls       r0, r2, r0
00118754  ldr        r2, [pc, #0x100]
00118756  ldr        r2, [r2]
00118758  blx        r2
0011875a  cbz        r0, #0x11878a
0011875c  add.w      r0, r8, sl
00118760  uxth.w     r8, r0
00118764  cmp.w      sb, #1
00118768  bne.w      #0x118564
0011876c  ldrh       r1, [r4]
0011876e  ldr        r0, [sp, #0x40]
00118770  cbz        r0, #0x118790
00118772  ldr        r0, [pc, #0xc0]
00118774  add        r1, r8
00118776  strh       r1, [r0]
00118778  ldr        r1, [pc, #0xb0]
0011877a  ldrh       r1, [r1, #4]
0011877c  strh       r1, [r0, #2]
0011877e  ldrh       r2, [r4, #4]
00118780  sub.w      r1, r2, r8
00118784  strh       r1, [r0, #4]
00118786  mov        r0, r5
00118788  b          #0x1186aa
0011878a  movs       r0, #4
0011878c  strh       r0, [r7, #0xa]
0011878e  b          #0x118786
00118790  add.w      r0, r1, r8
00118794  strh       r0, [r4]
00118796  ldrh       r0, [r7, #0xa]
00118798  cmp        r0, #3
0011879a  bne        #0x118786
0011879c  ldrh       r1, [r4, #4]
0011879e  sub.w      r0, r1, r8
001187a2  ldr        r1, [pc, #0x90]
001187a4  lsls       r0, r0, #0x10
001187a6  lsrs       r0, r0, #0x10
001187a8  strh       r0, [r1, #4]
001187aa  beq        #0x118786
001187ac  movs       r0, #0
001187ae  str        r0, [sp]
001187b0  str        r0, [sp, #4]
001187b2  movs       r3, #2
001187b4  mov        r2, r4
001187b6  mov        r0, r5
001187b8  ldr        r1, [sp, #0xc]
001187ba  bl         #0x117802
001187be  b          #0x118786
001187c0  push       {r2, r3, r4, r5, r6, lr}
001187c2  ldr        r1, [pc, #0x60]
001187c4  ldr        r4, [pc, #0x64]
001187c6  movs       r3, #0
001187c8  ldr        r5, [r1]
001187ca  ldrh       r1, [r0]
001187cc  ldrh       r2, [r4, #2]
001187ce  subs       r1, r1, r2
001187d0  strh.w     r1, [sp]
001187d4  ldrh       r1, [r0, #2]
001187d6  ldrh       r2, [r4, #4]
001187d8  subs       r1, r1, r2
001187da  strh.w     r1, [sp, #2]
001187de  ldrh       r1, [r4, #8]
001187e0  strh.w     r1, [sp, #6]
001187e4  ldrh       r1, [r0, #4]
001187e6  strh.w     r1, [sp, #4]
001187ea  mov        r1, r0
001187ec  movs       r2, #8
001187ee  ldr        r0, [pc, #0x44]
001187f0  bl         #0x118872
001187f4  ldr        r1, [pc, #0x3c]
001187f6  ldrh       r0, [r4, #8]
001187f8  ldr        r3, [pc, #0x3c]
001187fa  strh       r0, [r1, #6]
001187fc  movs       r2, #2
001187fe  ldr        r3, [r3]
00118800  mov        r1, sp
00118802  mov        r0, r5
00118804  blx        r3
00118806  ldr        r2, [pc, #0x4c]
00118808  movs       r1, #3
0011880a  ldr        r0, [pc, #0x28]
0011880c  ldr        r2, [r2]
0011880e  blx        r2
00118810  ldrh.w     r0, [sp, #4]
00118814  ldrh.w     r2, [sp, #6]
00118818  mov        r1, r0
0011881a  muls       r0, r2, r0
0011881c  ldr        r2, [pc, #0x38]
0011881e  ldr        r2, [r2]
00118820  blx        r2
00118822  pop        {r2, r3, r4, r5, r6, pc}
00118824  ldr        r3, [pc, #0x1a0]
00118826  movs       r0, r4
00118828  ldr        r3, [pc, #0x290]
0011882a  movs       r0, r4
0011882c  ldr        r1, [pc, #0x130]
0011882e  movs       r0, r4
00118830  ldr        r3, [pc, #0x1b0]
00118832  movs       r0, r4
00118834  ldr        r3, [pc, #0x160]
00118836  movs       r0, r4
00118838  ldr        r3, [pc, #0x1f0]
0011883a  movs       r0, r4
0011883c  ldr        r0, [pc, #0x40]
0011883e  movs       r0, r4
00118840  ldr        r3, [pc, #0x210]
00118842  movs       r0, r4
00118844  ldr        r0, [pc, #0x64]
00118846  movs       r0, r4
00118848  ldr        r3, [pc, #0x180]
0011884a  movs       r0, r4
0011884c  ldr        r3, [pc, #0x280]
0011884e  movs       r0, r4
00118850  ldr        r0, [pc, #0x54]
00118852  movs       r0, r4
00118854  ldr        r3, [pc, #0x240]
00118856  movs       r0, r4
00118858  ldr        r3, [pc, #0x1e0]
0011885a  movs       r0, r4
0011885c  svc        #0xf
0011885e  svc        #0xb
00118860  svc        #0x41
00118862  svc        #0x11
00118864  svc        #6
00118866  svc        #2
00118868  svc        #0x41
0011886a  svc        #0x40
0011886c  svc        #0x40
0011886e  svc        #0x42
00118870  svc        #0x40
00118872  svc        #0x10
00118874  svc        #7
00118876  svc        #9
00118878  svc        #0xa
0011887a  svc        #8
0011887c  svc        #1
0011887e  svc        #0x41
00118880  svc        #0x43
00118882  svc        #0x45
00118884  svc        #0
00118886  movs       r0, r0
00118888  push       {r4, r5, r6, r7, lr}
0011888a  ldr        r3, [pc, #0x128]
0011888c  ldr        r7, [pc, #0x128]
0011888e  mov.w      ip, #0
00118892  ldr        r2, [r3, #4]
00118894  ldrh       r3, [r3]
00118896  adds       r4, r2, #6
00118898  subs       r3, r3, #6
0011889a  add.w      r3, r3, r3, lsr #31
0011889e  ubfx       r5, r3, #1, #8
001188a2  ldr        r3, [r2]
001188a4  movw       r6, #0xfeff
001188a8  cmp        r3, r7
001188aa  mov        r3, ip
001188ac  bne        #0x1188b8
001188ae  b          #0x1188e8
001188b0  strh.w     r6, [r4, r3, lsl #1]
001188b4  adds       r3, r3, #1
001188b6  uxtb       r3, r3
001188b8  cmp        r3, r5
001188ba  blo        #0x1188b0
001188bc  strb.w     ip, [r2, #4]
001188c0  strb.w     ip, [r1]
001188c4  strh       r0, [r4]
001188c6  str        r7, [r2]
001188c8  b          #0x118904
001188ca  ldrh.w     r7, [r4, r3, lsl #1]
001188ce  cmp        r7, r0
001188d0  bne        #0x1188d8
001188d2  strb       r3, [r1]
001188d4  movs       r0, #1
001188d6  pop        {r4, r5, r6, r7, pc}
001188d8  cmp        r7, r6
001188da  bne        #0x1188e4
001188dc  strb       r3, [r1]
001188de  strh.w     r0, [r4, r3, lsl #1]
001188e2  b          #0x118904
001188e4  adds       r3, r3, #1
001188e6  uxtb       r3, r3
001188e8  cmp        r3, r5
001188ea  blo        #0x1188ca
001188ec  ldrb       r3, [r2, #4]
001188ee  strb       r3, [r1]
001188f0  strh.w     r0, [r4, r3, lsl #1]
001188f4  ldrb       r0, [r2, #4]
001188f6  adds       r0, r0, #1
001188f8  uxtb       r0, r0
001188fa  strb       r0, [r2, #4]
001188fc  cmp        r0, r5
001188fe  blo        #0x118904
00118900  strb.w     ip, [r2, #4]
00118904  movs       r0, #0
00118906  pop        {r4, r5, r6, r7, pc}
00118908  ldr        r1, [pc, #0xa8]
0011890a  adds       r1, #8
0011890c  ldr        r2, [r1]
0011890e  str        r2, [r0]
00118910  ldr        r1, [r1, #4]
00118912  str        r1, [r0, #4]
00118914  bx         lr
00118916  ldr        r1, [pc, #0x9c]
00118918  adds       r1, #8
0011891a  str        r0, [r1]
0011891c  bx         lr
0011891e  ldr        r1, [pc, #0x94]
00118920  adds       r1, #8
00118922  str        r0, [r1, #4]
00118924  bx         lr
00118926  ldr        r2, [pc, #0x8c]
00118928  adds       r2, #0x10
0011892a  ldrh       r3, [r2]
0011892c  strh       r3, [r0]
0011892e  ldrh       r0, [r2, #2]
00118930  strh       r0, [r1]
00118932  bx         lr
00118934  ldr        r2, [pc, #0x7c]
00118936  adds       r2, #0x10
00118938  strh       r0, [r2]
0011893a  strh       r1, [r2, #2]
0011893c  bx         lr
0011893e  push       {r2, r3, r4, r5, r6, lr}
00118940  mov        r4, r1
00118942  lsls       r1, r0, #0x10
00118944  bpl        #0x11894a
00118946  ldr        r5, [pc, #0x74]
00118948  b          #0x11894e
0011894a  ldr        r5, [pc, #0x70]
0011894c  subs       r5, #0x14
0011894e  ubfx       r0, r0, #0, #0xf
00118952  ldr        r1, [r5, #8]
00118954  movs       r3, #0xf
00118956  add.w      r2, r1, r0, lsl #3
0011895a  movs       r1, #0
0011895c  ldr        r0, [r5]
0011895e  bl         #0x11885c
00118962  movs       r3, #0x11
00118964  movs       r2, #8
00118966  mov        r1, sp
00118968  ldr        r0, [r5]
0011896a  bl         #0x11885c
0011896e  ldrh.w     r0, [sp, #4]
00118972  ldrh       r1, [r4, #6]
00118974  cmp        r0, r1
00118976  bls        #0x118990
00118978  subs       r1, r1, #2
0011897a  uxth       r6, r1
0011897c  strh       r6, [r4, #6]
0011897e  strh       r6, [r4, #0xa]
00118980  ldr        r1, [r4]
00118982  movs       r0, #0
00118984  strb       r0, [r1, r6]
00118986  ldrh       r2, [r4, #6]
00118988  ldr        r1, [r4]
0011898a  add        r1, r2
0011898c  strb       r0, [r1, #1]
0011898e  b          #0x118998
00118990  mov        r6, r0
00118992  subs       r0, r0, #2
00118994  strh       r0, [r4, #6]
00118996  strh       r0, [r4, #0xa]
00118998  ldr        r2, [sp]
0011899a  movs       r3, #0xf
0011899c  movs       r1, #0
0011899e  ldr        r0, [r5]
001189a0  bl         #0x11885c
001189a4  ldr        r1, [r4]
001189a6  movs       r3, #0x11
001189a8  mov        r2, r6
001189aa  ldr        r0, [r5]
001189ac  bl         #0x11885c
001189b0  pop        {r2, r3, r4, r5, r6, pc}
001189b2  movs       r0, r0
001189b4  ldr        r3, [pc, #0x120]
001189b6  movs       r0, r4
001189b8  ldr        r6, [r4, #0x74]
001189ba  strb       r6, [r5, #0x11]
001189bc  ldr        r3, [pc, #0x310]
001189be  movs       r0, r4
001189c0  push       {r4, r5, r6, lr}
001189c2  mov        r6, r1
001189c4  sub        sp, #0x18
001189c6  mov        r5, r2
001189c8  lsls       r1, r0, #0x10
001189ca  bpl        #0x1189d0
001189cc  ldr        r4, [pc, #0x17c]
001189ce  b          #0x1189d2
001189d0  ldr        r4, [pc, #0x17c]
001189d2  ubfx       r0, r0, #0, #0xf
001189d6  movs       r3, #0xf
001189d8  ldr        r1, [r4, #4]
001189da  add.w      r2, r1, r0, lsl #4
001189de  movs       r1, #0
001189e0  ldr        r0, [r4]
001189e2  bl         #0x11885c
001189e6  movs       r3, #0x11
001189e8  movs       r2, #0x10
001189ea  add        r1, sp, #8
001189ec  ldr        r0, [r4]
001189ee  bl         #0x11885c
001189f2  strh.w     r6, [sp]
001189f6  ldrh.w     r0, [sp, #0x12]
001189fa  strh.w     r5, [sp, #2]
001189fe  strh.w     r0, [sp, #4]
00118a02  ldr        r3, [pc, #0x150]
00118a04  ldrh.w     r0, [sp, #0x14]
00118a08  strh.w     r0, [sp, #6]
00118a0c  ldr        r3, [r3]
00118a0e  ldr        r1, [sp, #8]
00118a10  mov        r2, sp
00118a12  ldr        r0, [r4]
00118a14  blx        r3
00118a16  add        sp, #0x18
00118a18  pop        {r4, r5, r6, pc}
00118a1a  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00118a1e  ldr        r0, [pc, #0x138]
00118a20  mov        r7, r1
00118a22  ldrh       r1, [r2, #4]
00118a24  ldr.w      fp, [r0]
00118a28  ldrh       r0, [r2]
00118a2a  mov        r6, r2
00118a2c  add        r1, r0
00118a2e  ldr        r0, [pc, #0x12c]
00118a30  mov.w      r8, #1
00118a34  ldrh       r2, [r0]
00118a36  ldrh       r3, [r0, #4]
00118a38  add        r2, r3
00118a3a  cmp        r1, r2
00118a3c  bhi        #0x118a4e
00118a3e  ldrh       r1, [r6, #2]
00118a40  ldrh       r2, [r6, #6]
00118a42  add        r2, r1
00118a44  ldrh       r1, [r0, #2]
00118a46  ldrh       r0, [r0, #6]
00118a48  add        r0, r1
00118a4a  cmp        r2, r0
00118a4c  bls        #0x118a54
00118a4e  movs       r0, #0
00118a50  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00118a54  ldr        r2, [pc, #0x108]
00118a56  movs       r1, #0
00118a58  mov        r0, r6
00118a5a  ldr        r2, [r2]
00118a5c  blx        r2
00118a5e  ldrh       r0, [r6, #4]
00118a60  ldrh       r1, [r6, #6]
00118a62  ldr.w      sb, [pc, #0x100]
00118a66  muls       r0, r1, r0
00118a68  lsls       r4, r0, #1
00118a6a  ldr.w      sl, [pc, #0xfc]
00118a6e  b          #0x118aa2
00118a70  ldrh.w     r5, [sb]
00118a74  cmp        r4, r5
00118a76  bhs        #0x118a7a
00118a78  uxth       r5, r4
00118a7a  movs       r3, #0xf
00118a7c  mov        r2, r7
00118a7e  movs       r1, #0
00118a80  ldr        r0, [sp]
00118a82  bl         #0x11885c
00118a86  movs       r3, #0x11
00118a88  mov        r2, r5
00118a8a  mov        r1, fp
00118a8c  ldr        r0, [sp]
00118a8e  bl         #0x11885c
00118a92  ldr.w      r2, [sl]
00118a96  ldrh       r1, [r6, #4]
00118a98  lsrs       r0, r5, #1
00118a9a  blx        r2
00118a9c  cbz        r0, #0x118aaa
00118a9e  subs       r4, r4, r5
00118aa0  add        r7, r5
00118aa2  cmp        r4, #0
00118aa4  bne        #0x118a70
00118aa6  mov        r0, r8
00118aa8  b          #0x118a50
00118aaa  mov.w      r8, #0
00118aae  b          #0x118aa6
00118ab0  push.w     {r4, r5, r6, r7, r8, sb, sl, lr}
00118ab4  mov        r6, r0
00118ab6  ldr        r0, [pc, #0xa0]
00118ab8  mov        r8, r1
00118aba  ldrh       r1, [r6, #4]
00118abc  ldr        r7, [r0]
00118abe  ldrh       r0, [r6]
00118ac0  mov.w      sb, #1
00118ac4  add        r1, r0
00118ac6  ldr        r0, [pc, #0x94]
00118ac8  ldrh       r2, [r0]
00118aca  ldrh       r3, [r0, #4]
00118acc  add        r2, r3
00118ace  cmp        r1, r2
00118ad0  bhi        #0x118ae2
00118ad2  ldrh       r1, [r6, #2]
00118ad4  ldrh       r2, [r6, #6]
00118ad6  add        r1, r2
00118ad8  ldrh       r2, [r0, #2]
00118ada  ldrh       r0, [r0, #6]
00118adc  add        r0, r2
00118ade  cmp        r1, r0
00118ae0  bls        #0x118ae8
00118ae2  movs       r0, #0
00118ae4  pop.w      {r4, r5, r6, r7, r8, sb, sl, pc}
00118ae8  ldr        r2, [pc, #0x74]
00118aea  movs       r1, #1
00118aec  mov        r0, r6
00118aee  ldr        r2, [r2]
00118af0  blx        r2
00118af2  ldrh       r0, [r6, #4]
00118af4  ldrh       r1, [r6, #6]
00118af6  muls       r0, r1, r0
00118af8  lsls       r4, r0, #1
00118afa  ldr        r0, [pc, #0x68]
00118afc  ldrh       r5, [r0]
00118afe  cmp        r4, r5
00118b00  bhs        #0x118b04
00118b02  mov        r5, r4
00118b04  movs       r0, #0
00118b06  and        r1, r8, #0xff
00118b0a  lsr.w      r2, r8, #8
00118b0e  b          #0x118b1e
00118b10  strb.w     r1, [r7, r0, lsl #1]
00118b14  add.w      r3, r7, r0, lsl #1
00118b18  adds       r0, r0, #1
00118b1a  strb       r2, [r3, #1]
00118b1c  uxth       r0, r0
00118b1e  cmp.w      r0, r5, lsr #1
00118b22  blo        #0x118b10
00118b24  ldr.w      r8, [pc, #0x40]
00118b28  cbz        r4, #0x118b48
00118b2a  cmp        r4, r5
00118b2c  blo        #0x118b32
00118b2e  mov        r7, r5
00118b30  b          #0x118b34
00118b32  mov        r7, r4
00118b34  ldr.w      r2, [r8]
00118b38  ldrh       r1, [r6, #4]
00118b3a  lsrs       r0, r7, #1
00118b3c  blx        r2
00118b3e  cbz        r0, #0x118b44
00118b40  subs       r4, r4, r7
00118b42  b          #0x118b28
00118b44  mov.w      sb, #0
00118b48  mov        r0, sb
00118b4a  b          #0x118ae4
00118b4c  ldr        r3, [pc, #0x310]
00118b4e  movs       r0, r4
00118b50  ldr        r3, [pc, #0x2c0]
00118b52  movs       r0, r4
00118b54  ldr        r3, [pc, #0x250]
00118b56  movs       r0, r4
00118b58  ldr        r3, [pc, #0x1a0]
00118b5a  movs       r0, r4
00118b5c  ldr        r3, [pc, #0x180]
00118b5e  movs       r0, r4
00118b60  ldr        r3, [pc, #0x240]
00118b62  movs       r0, r4
00118b64  ldr        r3, [pc, #0x1b0]
00118b66  movs       r0, r4
00118b68  ldr        r3, [pc, #0x1e0]
00118b6a  movs       r0, r4
00118b6c  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00118b70  ldrh       r4, [r0, #6]
00118b72  ldrsb.w    r6, [r0, #4]
00118b76  ldr        r5, [r0]
00118b78  ldr        r0, [pc, #0xac]
00118b7a  str        r0, [sp]
00118b7c  movs       r0, #3
00118b7e  strh.w     r0, [sp, #6]
00118b82  movs       r0, #0x7b
00118b84  mov        sl, r2
00118b86  mov        fp, r1
00118b88  strb.w     r0, [sp, #4]
00118b8c  movs       r2, #0
00118b8e  movs       r1, #0x80
00118b90  mov        r0, sp
00118b92  bl         #0x11947a
00118b96  mov        sb, r0
00118b98  sub.w      r0, fp, sb
00118b9c  uxth       r0, r0
00118b9e  mov        r8, r0
00118ba0  cmp        r6, #0x7d
00118ba2  bne        #0x118ba6
00118ba4  movs       r6, #0x7f
00118ba6  strb.w     r6, [sp, #4]
00118baa  mov        r1, r0
00118bac  str        r5, [sp]
00118bae  strh.w     r4, [sp, #6]
00118bb2  add        r2, sp, #0xc
00118bb4  mov        r0, sp
00118bb6  bl         #0x11947a
00118bba  ldrh.w     r4, [sp, #0xe]
00118bbe  ldrh.w     r7, [sp, #0xc]
00118bc2  cmp        r0, r8
00118bc4  bls        #0x118bf8
00118bc6  movs       r2, #0
00118bc8  mov        r1, fp
00118bca  mov        r0, sp
00118bcc  bl         #0x11947a
00118bd0  cmp        r0, fp
00118bd2  bls        #0x118bf8
00118bd4  mov.w      r8, #0
00118bd8  cmp        r6, #0x7f
00118bda  add.w      r0, r5, r4
00118bde  mov        r3, r8
00118be0  beq        #0x118c0e
00118be2  movs       r2, #3
00118be4  ldr        r1, [pc, #0x40]
00118be6  bl         #0x118872
00118bea  adds       r4, r4, #3
00118bec  uxth       r4, r4
00118bee  strb.w     r8, [r5, r4]
00118bf2  add.w      r0, r7, sb
00118bf6  uxth       r7, r0
00118bf8  cmp.w      sl, #0
00118bfc  beq        #0x118c06
00118bfe  strh.w     r4, [sl, #2]
00118c02  strh.w     r7, [sl]
00118c06  add        sp, #0x10
00118c08  mov        r0, r4
00118c0a  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00118c0e  ldr        r1, [pc, #0x18]
00118c10  movs       r2, #6
00118c12  adds       r1, r1, #4
00118c14  bl         #0x118872
00118c18  adds       r4, r4, #6
00118c1a  uxth       r4, r4
00118c1c  adds       r0, r5, r4
00118c1e  strb.w     r8, [r5, r4]
00118c22  strb.w     r8, [r0, #1]
00118c26  b          #0x118bf2
00118c28  str        r5, [sp, #0x328]
00118c2a  movs       r1, r2
00118c2c  movs       r0, #2
00118c2e  strb       r0, [r3]
00118c30  movs       r0, #3
00118c32  bx         lr
00118c34  ldrb       r2, [r0]
00118c36  cmp        r2, #0x80
00118c38  blo        #0x118c42
00118c3a  ldr        r2, [pc, #0x1ec]
00118c3c  ldrb       r2, [r2]
00118c3e  cmp        r2, #1
00118c40  beq        #0x118c46
00118c42  movs       r0, #1
00118c44  b          #0x118c50
00118c46  cmp        r1, #2
00118c48  blo        #0x118c56
00118c4a  ldrb       r0, [r0, #1]
00118c4c  cbz        r0, #0x118c56
00118c4e  movs       r0, #2
00118c50  strb       r0, [r3]
00118c52  movs       r0, #3
00118c54  bx         lr
00118c56  movs       r0, #4
00118c58  bx         lr
00118c5a  push       {r2, r3, r4, r5, r6, lr}
00118c5c  mov        r6, r2
00118c5e  mov        r5, r1
00118c60  mov        r4, r0
00118c62  cmp        r1, #0x7f
00118c64  beq        #0x118c9c
00118c66  ldrb       r0, [r4]
00118c68  cmp        r0, #0x80
00118c6a  bls        #0x118c74
00118c6c  ldr        r1, [pc, #0x1b8]
00118c6e  ldrb       r1, [r1]
00118c70  cmp        r1, #1
00118c72  beq        #0x118c9c
00118c74  movs       r1, #1
00118c76  strb.w     r1, [sp, #4]
00118c7a  cmp        r0, #0x80
00118c7c  blo        #0x118c82
00118c7e  bl         #0x119150
00118c82  subw       r1, r0, #0xe01
00118c86  cmp        r1, #0x7e
00118c88  bhi        #0x118cb2
00118c8a  add        r1, sp, #4
00118c8c  mov        r2, r0
00118c8e  str        r1, [sp]
00118c90  mov        r3, r6
00118c92  mov        r1, r5
00118c94  mov        r0, r4
00118c96  bl         #0x1195be
00118c9a  b          #0x118cb8
00118c9c  ldrb       r0, [r4]
00118c9e  ldrb       r1, [r4, #1]
00118ca0  add.w      r0, r0, r1, lsl #8
00118ca4  movs       r1, #2
00118ca6  uxth       r0, r0
00118ca8  strb.w     r1, [sp, #4]
00118cac  cmp        r5, #0x7f
00118cae  bne        #0x118c7a
00118cb0  b          #0x118c82
00118cb2  mov        r1, r6
00118cb4  bl         #0x1190ee
00118cb8  ldrb.w     r0, [sp, #4]
00118cbc  pop        {r2, r3, r4, r5, r6, pc}
00118cbe  ldr        r0, [pc, #0x16c]
00118cc0  push       {r4, lr}
00118cc2  ldrb       r0, [r0]
00118cc4  cmp        r0, #1
00118cc6  bne        #0x118ce8
00118cc8  movs       r2, #0
00118cca  movs       r3, #0xa
00118ccc  mov        r1, r2
00118cce  mov        r0, r2
00118cd0  bl         #0x11885c
00118cd4  cmp        r0, #0
00118cd6  ble        #0x118ce8
00118cd8  movs       r2, #0
00118cda  movs       r3, #2
00118cdc  pop.w      {r4, lr}
00118ce0  mov        r1, r2
00118ce2  movs       r0, #1
00118ce4  b.w        #0x118884
00118ce8  pop        {r4, pc}
00118cea  push.w     {r4, r5, r6, r7, r8, lr}
00118cee  mov        r5, r2
00118cf0  mov        r4, r1
00118cf2  mov        r7, r0
00118cf4  bl         #0x118cbe
00118cf8  cbz        r5, #0x118d0a
00118cfa  cmp        r5, #2
00118cfc  bne        #0x118d72
00118cfe  ldr        r1, [pc, #0x130]
00118d00  ldrh       r0, [r1]
00118d02  lsls       r0, r0, #0x10
00118d04  bpl        #0x118d44
00118d06  ldr        r5, [pc, #0x12c]
00118d08  b          #0x118d46
00118d0a  ldr        r0, [pc, #0x12c]
00118d0c  mov.w      r2, #0
00118d10  mov.w      r3, #2
00118d14  ldrb       r0, [r0]
00118d16  mov        r1, r2
00118d18  cbz        r0, #0x118d40
00118d1a  movs       r0, #1
00118d1c  bl         #0x118874
00118d20  movs       r3, #0
00118d22  mov        r2, r3
00118d24  mov        r1, r3
00118d26  mov        r0, r4
00118d28  bl         #0x118874
00118d2c  ldrh       r1, [r4, #4]
00118d2e  ldrh       r0, [r4, #6]
00118d30  movs       r3, #7
00118d32  muls       r1, r0, r1
00118d34  mov        r0, r7
00118d36  pop.w      {r4, r5, r6, r7, r8, lr}
00118d3a  movs       r2, #0
00118d3c  b.w        #0x118874
00118d40  movs       r0, #0
00118d42  b          #0x118d1c
00118d44  ldr        r5, [pc, #0xf4]
00118d46  ldrh       r2, [r4, #4]
00118d48  ldrh       r0, [r4, #6]
00118d4a  ldr        r1, [r1, #0xc]
00118d4c  muls       r2, r0, r2
00118d4e  lsls       r6, r2, #1
00118d50  ldrh       r2, [r4]
00118d52  movs       r3, #0xf
00118d54  muls       r0, r2, r0
00118d56  add.w      r2, r1, r0, lsl #1
00118d5a  movs       r1, #0
00118d5c  ldr        r0, [r5]
00118d5e  bl         #0x11885c
00118d62  mov        r2, r6
00118d64  mov        r1, r7
00118d66  ldr        r0, [r5]
00118d68  pop.w      {r4, r5, r6, r7, r8, lr}
00118d6c  movs       r3, #0x11
00118d6e  b.w        #0x11885c
00118d72  pop.w      {r4, r5, r6, r7, r8, pc}
00118d76  push       {r4, r5, r6, lr}
00118d78  movs       r2, #0
00118d7a  mov        r4, r1
00118d7c  mov        r5, r0
00118d7e  movs       r3, #9
00118d80  mov        r1, r2
00118d82  mov        r0, r2
00118d84  bl         #0x118874
00118d88  ldr        r0, [pc, #0xac]
00118d8a  ldrb       r0, [r0]
00118d8c  cbz        r0, #0x118db4
00118d8e  mov.w      r2, #0
00118d92  cmp        r4, #3
00118d94  mov.w      r3, #2
00118d98  mov        r1, r2
00118d9a  beq        #0x118dca
00118d9c  movs       r0, #1
00118d9e  bl         #0x118874
00118da2  movs       r3, #0
00118da4  mov        r2, r3
00118da6  mov        r1, r3
00118da8  mov        r0, r5
00118daa  bl         #0x118874
00118dae  pop.w      {r4, r5, r6, lr}
00118db2  b          #0x118cbe
00118db4  mov.w      r2, #0
00118db8  cmp        r4, #3
00118dba  mov.w      r3, #2
00118dbe  mov        r1, r2
00118dc0  beq        #0x118dc6
00118dc2  movs       r0, #0
00118dc4  b          #0x118d9e
00118dc6  movs       r0, #4
00118dc8  b          #0x118d9e
00118dca  movs       r0, #5
00118dcc  b          #0x118d9e
00118dce  push       {r4, lr}
00118dd0  movs       r3, #0xa
00118dd2  movs       r2, #0
00118dd4  bl         #0x118874
00118dd8  ldr        r0, [pc, #0x50]
00118dda  movs       r2, #0
00118ddc  movs       r3, #0xb
00118dde  mov        r1, r2
00118de0  ldrb       r0, [r0]
00118de2  bl         #0x118874
00118de6  uxtb       r0, r0
00118de8  pop        {r4, pc}
00118dea  push       {r4, lr}
00118dec  movs       r3, #0
00118dee  mov        r4, r1
00118df0  mov        r2, r3
00118df2  mov        r1, r3
00118df4  bl         #0x118874
00118df8  mov        r0, r4
00118dfa  movs       r3, #6
00118dfc  movs       r2, #0
00118dfe  pop.w      {r4, lr}
00118e02  movs       r1, #1
00118e04  b.w        #0x118874
00118e08  ldr        r3, [pc, #0x34]
00118e0a  ldrb       r3, [r3]
00118e0c  cmp        r3, #0x18
00118e0e  beq        #0x118e14
00118e10  cmp        r3, #0x17
00118e12  bne        #0x118e24
00118e14  lsls       r3, r1, #0x10
00118e16  bmi        #0x118e24
00118e18  ldr        r3, [pc, #0x28]
00118e1a  ldrb       r3, [r3]
00118e1c  cmp        r3, #2
00118e1e  bne        #0x118e24
00118e20  b.w        #0x1177e6
00118e24  bx         lr
00118e26  movs       r0, r0
00118e28  ldr        r0, [pc, #0x98]
00118e2a  movs       r0, r4
00118e2c  ldr        r0, [pc, #0x90]
00118e2e  movs       r0, r4
00118e30  ldr        r1, [pc, #0x130]
00118e32  movs       r0, r4
00118e34  ldr        r3, [pc, #0x310]
00118e36  movs       r0, r4
00118e38  ldr        r0, [pc, #0x9c]
00118e3a  movs       r0, r4
00118e3c  ldr        r3, [pc, #0x2c0]
00118e3e  movs       r0, r4
00118e40  ldr        r0, [pc, #0x94]
00118e42  movs       r0, r4
00118e44  ldr        r0, [pc, #0x74]
00118e46  movs       r0, r4
00118e48  push.w     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00118e4c  mov        sl, r1
00118e4e  ldr        r1, [pc, #0x3f8]
00118e50  movs       r4, #1
00118e52  ldr        r1, [r1]
00118e54  str        r1, [sp, #8]
00118e56  ldr        r1, [pc, #0x3f4]
00118e58  ldrh       r1, [r1]
00118e5a  uxth       r1, r1
00118e5c  str        r1, [sp, #4]
00118e5e  ldrb.w     r1, [r0, #0x20]
00118e62  str        r4, [sp]
00118e64  cmp        r1, #8
00118e66  bls        #0x118e6c
00118e68  movs       r4, #2
00118e6a  str        r4, [sp]
00118e6c  cbz        r2, #0x118ea8
00118e6e  ldr        r1, [pc, #0x3e0]
00118e70  cmp        r2, #1
00118e72  ldrh       r1, [r1, #4]
00118e74  beq        #0x118eb0
00118e76  subs       r1, r1, #1
00118e78  subs       r1, r3, r1
00118e7a  and        sb, r1, #0xff
00118e7e  ldrb.w     r7, [sl, #2]
00118e82  movs       r4, #0
00118e84  mov.w      lr, #0x80
00118e88  ldrh.w     r2, [sl]
00118e8c  ldrh.w     r1, [sl, #4]
00118e90  ldr        r5, [sp]
00118e92  mla        r2, r7, r1, r2
00118e96  ldr        r1, [sp, #8]
00118e98  add.w      fp, r0, #1
00118e9c  add.w      r2, r1, r2, lsl #1
00118ea0  mov        r1, sb
00118ea2  mul        r6, r4, r5
00118ea6  b          #0x118ee6
00118ea8  mov.w      sb, #0
00118eac  subs       r1, r1, #1
00118eae  b          #0x118eb6
00118eb0  mov        sb, r3
00118eb2  subs       r3, r3, #1
00118eb4  add        r1, r3
00118eb6  uxtb       r3, r1
00118eb8  b          #0x118e7e
00118eba  cmp        r1, #7
00118ebc  bls        #0x118ecc
00118ebe  sub.w      r8, r1, #8
00118ec2  ldrb.w     r5, [r6, fp]
00118ec6  lsr.w      ip, lr, r8
00118eca  b          #0x118ed2
00118ecc  ldrb       r5, [r0, r6]
00118ece  lsr.w      ip, lr, r1
00118ed2  tst.w      r5, ip
00118ed6  bne        #0x118edc
00118ed8  adds       r2, r2, #2
00118eda  b          #0x118ee2
00118edc  ldr        r5, [sp, #4]
00118ede  strh       r5, [r2], #2
00118ee2  adds       r1, r1, #1
00118ee4  uxtb       r1, r1
00118ee6  cmp        r1, r3
00118ee8  bls        #0x118eba
00118eea  adds       r4, r4, #1
00118eec  adds       r7, r7, #1
00118eee  uxtb       r4, r4
00118ef0  uxtb       r7, r7
00118ef2  cmp        r4, #0x10
00118ef4  blo        #0x118e88
00118ef6  pop.w      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
00118efa  push.w     {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00118efe  mov        sb, r0
00118f00  ldrb.w     r0, [r0, #0x20]
00118f04  movs       r3, #1
00118f06  str        r3, [sp, #8]
00118f08  cmp        r0, #8
00118f0a  bls        #0x118f10
00118f0c  movs       r3, #2
00118f0e  str        r3, [sp, #8]
00118f10  cbz        r1, #0x118f5c
00118f12  ldr        r0, [pc, #0x33c]
00118f14  cmp        r1, #1
00118f16  ldrh       r0, [r0, #4]
00118f18  beq        #0x118f62
00118f1a  subs       r0, r0, #1
00118f1c  subs       r0, r2, r0
00118f1e  uxtb       r7, r0
00118f20  mov        r5, r2
00118f22  ldr        r0, [pc, #0x328]
00118f24  mov.w      fp, #0x80
00118f28  ldrh       r0, [r0]
00118f2a  lsrs       r1, r0, #8
00118f2c  strb.w     r1, [sp, #0xc]
00118f30  strb.w     r0, [sp, #0xd]
00118f34  ldr        r0, [pc, #0x318]
00118f36  ldrh       r1, [r0]
00118f38  strh.w     r1, [sp]
00118f3c  ldrh       r0, [r0, #2]
00118f3e  strh.w     r0, [sp, #2]
00118f42  movs       r0, #1
00118f44  strh.w     r0, [sp, #4]
00118f48  strh.w     r0, [sp, #6]
00118f4c  movs       r6, #0
00118f4e  ldr        r1, [sp, #8]
00118f50  mov        r4, r7
00118f52  add.w      sl, sb, #1
00118f56  mul        r8, r6, r1
00118f5a  b          #0x118fa2
00118f5c  movs       r7, #0
00118f5e  subs       r0, r0, #1
00118f60  b          #0x118f68
00118f62  mov        r7, r2
00118f64  subs       r2, r2, #1
00118f66  add        r0, r2
00118f68  uxtb       r5, r0
00118f6a  b          #0x118f22
00118f6c  cmp        r4, #7
00118f6e  bls        #0x118f7e
00118f70  sub.w      r2, r4, #8
00118f74  ldrb.w     r0, [r8, sl]
00118f78  lsr.w      r1, fp, r2
00118f7c  b          #0x118f86
00118f7e  ldrb.w     r0, [sb, r8]
00118f82  lsr.w      r1, fp, r4
00118f86  tst        r0, r1
00118f88  beq        #0x118f94
00118f8a  ldr        r2, [pc, #0x2c8]
00118f8c  add        r1, sp, #0xc
00118f8e  mov        r0, sp
00118f90  ldr        r2, [r2]
00118f92  blx        r2
00118f94  ldrh.w     r0, [sp]
00118f98  adds       r0, r0, #1
00118f9a  adds       r4, r4, #1
00118f9c  strh.w     r0, [sp]
00118fa0  uxtb       r4, r4
00118fa2  cmp        r4, r5
00118fa4  bls        #0x118f6c
00118fa6  ldrh.w     r0, [sp]
00118faa  subs       r1, r5, r7
00118fac  subs       r0, r0, r1
00118fae  subs       r0, r0, #1
00118fb0  strh.w     r0, [sp]
00118fb4  ldrh.w     r0, [sp, #2]
00118fb8  adds       r6, r6, #1
00118fba  adds       r0, r0, #1
00118fbc  uxtb       r6, r6
00118fbe  strh.w     r0, [sp, #2]
00118fc2  cmp        r6, #0x10
00118fc4  blo        #0x118f4e
00118fc6  ldr        r1, [pc, #0x288]
00118fc8  subs       r0, r5, r7
00118fca  adds       r2, r0, #1
00118fcc  ldrh       r3, [r1]
00118fce  add        r2, r3
00118fd0  strh       r2, [r1]
00118fd2  ldrh       r2, [r1, #4]
00118fd4  subs       r0, r2, r0
00118fd6  subs       r0, r0, #1
00118fd8  strh       r0, [r1, #4]
00118fda  pop.w      {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
00118fde  push       {r4, r5, r6, r7}
00118fe0  ldr        r3, [pc, #0x268]
00118fe2  cmp        r2, #1
00118fe4  ldrh       r3, [r3, #4]
00118fe6  uxth       r5, r3
00118fe8  bne        #0x119012
00118fea  movs       r4, #0
00118fec  b          #0x11900c
00118fee  ldrh       r3, [r1, #4]
00118ff0  muls       r3, r4, r3
00118ff2  add.w      r6, r0, r3, lsl #1
00118ff6  movs       r3, #0
00118ff8  b          #0x119002
00118ffa  strh.w     r5, [r6, r3, lsl #1]
00118ffe  adds       r3, r3, #1
00119000  uxth       r3, r3
00119002  ldrh       r7, [r1, #4]
00119004  cmp        r7, r3
00119006  bhi        #0x118ffa
00119008  adds       r4, r4, #1
0011900a  uxth       r4, r4
0011900c  ldrh       r3, [r1, #6]
0011900e  cmp        r3, r4
00119010  bhi        #0x118fee
00119012  ldr        r3, [pc, #0x244]
00119014  ldr        r3, [r3]
00119016  pop        {r4, r5, r6, r7}
00119018  bx         r3
0011901a  push       {r4, r5, r6, r7}
0011901c  movs       r6, #0
0011901e  cmp        r1, #2
00119020  blo        #0x119080
00119022  ldrb       r4, [r0]
00119024  ldrb       r5, [r0, #1]
00119026  add.w      r4, r4, r5, lsl #8
0011902a  lsls       r4, r4, #0x10
0011902c  lsrs       r4, r4, #0x10
0011902e  mov.w      r5, #2
00119032  beq        #0x11905c
00119034  sub.w      r7, r4, #0xfe00
00119038  subs       r7, #0xff
0011903a  beq        #0x119054
0011903c  cmp        r4, #0xa
0011903e  beq        #0x119062
00119040  cmp        r1, #4
00119042  blo        #0x119072
00119044  ldrb       r6, [r0, #2]
00119046  ldrb       r7, [r0, #3]
00119048  cmp        r4, #0xd
0011904a  add.w      r6, r6, r7, lsl #8
0011904e  uxth       r6, r6
00119050  beq        #0x119066
00119052  b          #0x119076
00119054  strb       r5, [r3]
00119056  movs       r0, #1
00119058  pop        {r4, r5, r6, r7}
0011905a  bx         lr
0011905c  strb       r5, [r3]
0011905e  movs       r0, #0
00119060  b          #0x119058
00119062  strb       r5, [r3]
00119064  b          #0x11906e
00119066  cmp        r6, #0xa
00119068  bne        #0x119062
0011906a  movs       r0, #4
0011906c  strb       r0, [r3]
0011906e  movs       r0, #2
00119070  b          #0x119058
00119072  cmp        r4, #0xd
00119074  beq        #0x119080
00119076  ldr        r4, [pc, #0x1e4]
00119078  ldr        r4, [r4]
0011907a  mov        ip, r4
0011907c  pop        {r4, r5, r6, r7}
0011907e  bx         ip
00119080  strb       r6, [r3]
00119082  movs       r0, #4
00119084  b          #0x119058
00119086  push       {r4, r5, r6, r7}
00119088  ldrb       r4, [r0]
0011908a  movs       r5, #0
0011908c  cbz        r4, #0x11909e
0011908e  movs       r6, #1
00119090  cmp        r4, #0xa
00119092  beq        #0x1190a4
00119094  cmp        r1, #2
00119096  blo        #0x1190b6
00119098  cmp        r4, #0xd
0011909a  beq        #0x1190a8
0011909c  b          #0x1190ba
0011909e  strb       r5, [r3]
001190a0  movs       r0, #0
001190a2  b          #0x119058
001190a4  strb       r6, [r3]
001190a6  b          #0x1190b2
001190a8  ldrb       r0, [r0, #1]
001190aa  cmp        r0, #0xa
001190ac  bne        #0x1190a4
001190ae  movs       r0, #2
001190b0  strb       r0, [r3]
001190b2  movs       r0, #2
001190b4  b          #0x119058
001190b6  cmp        r4, #0xd
001190b8  beq        #0x1190c4
001190ba  ldr        r4, [pc, #0x1a4]
001190bc  ldr        r4, [r4]
001190be  mov        ip, r4
001190c0  pop        {r4, r5, r6, r7}
001190c2  bx         ip
001190c4  strb       r5, [r3]
001190c6  movs       r0, #4
001190c8  b          #0x119058
001190ca  push       {r4, r5, r6, lr}
001190cc  ldr        r4, [pc, #0x194]
001190ce  mov        r5, r1
001190d0  add.w      r2, r0, r0, lsl #5
001190d4  movs       r3, #0xf
001190d6  movs       r1, #0
001190d8  ldr        r0, [r4]
001190da  bl         #0x11885c
001190de  mov        r1, r5
001190e0  ldr        r0, [r4]
001190e2  pop.w      {r4, r5, r6, lr}
001190e6  movs       r3, #0x11
001190e8  movs       r2, #0x21
001190ea  b.w        #0x11885c
001190ee  push       {r3, r4, r5, r6, r7, lr}
001190f0  mov        r7, r0
001190f2  ldr        r0, [pc, #0x174]
001190f4  mov        r4, r1
001190f6  ldrb       r0, [r0]
001190f8  cbz        r0, #0x119148
001190fa  ldr        r2, [pc, #0x170]
001190fc  mov        r1, sp
001190fe  mov        r0, r7
00119100  ldr        r2, [r2]
00119102  blx        r2
00119104  ldr        r5, [pc, #0x168]
00119106  ldr        r6, [pc, #0x16c]
00119108  cmp        r0, #1
0011910a  beq        #0x119130
0011910c  mov        r1, r4
0011910e  mov        r0, r7
00119110  bl         #0x1190ca
00119114  ldrh       r1, [r6]
00119116  ldr        r0, [r5]
00119118  movs       r3, #0
0011911a  add        r1, r0
0011911c  ldrb.w     r0, [sp]
00119120  movs       r2, #0x21
00119122  add.w      r0, r0, r0, lsl #5
00119126  add        r0, r1
00119128  mov        r1, r4
0011912a  bl         #0x118872
0011912e  pop        {r3, r4, r5, r6, r7, pc}
00119130  ldrh       r1, [r6]
00119132  ldr        r0, [r5]
00119134  movs       r3, #0
00119136  add        r1, r0
00119138  ldrb.w     r0, [sp]
0011913c  movs       r2, #0x21
0011913e  add.w      r0, r0, r0, lsl #5
00119142  add        r1, r0
00119144  mov        r0, r4
00119146  b          #0x11912a
00119148  mov        r0, r7
0011914a  bl         #0x1190ca
0011914e  pop        {r3, r4, r5, r6, r7, pc}
00119150  push       {r3, r4, r5, lr}
00119152  ldr        r4, [pc, #0x124]
00119154  lsls       r2, r0, #1
00119156  movs       r3, #0xf
00119158  movs       r1, #0
0011915a  ldr        r0, [r4]
0011915c  bl         #0x11885c
00119160  movs       r3, #0x11
00119162  movs       r2, #2
00119164  mov        r1, sp
00119166  ldr        r0, [r4]
00119168  bl         #0x11885c
0011916c  ldrh.w     r0, [sp]
00119170  pop        {r3, r4, r5, pc}
00119172  push       {r2, r3, r4, r5, r6, lr}
00119174  mov        r4, r0
00119176  ldr        r0, [pc, #0xd0]
00119178  mov        r5, r3
0011917a  mov        r6, r2
0011917c  ldr        r0, [r0]
0011917e  cmp        r1, #3
00119180  beq        #0x1191d6
00119182  movs       r2, #0
00119184  strh.w     r2, [sp]
00119188  strh.w     r2, [sp, #2]
0011918c  movs       r2, #0x10
0011918e  strh.w     r2, [sp, #6]
00119192  ldr        r2, [pc, #0xbc]
00119194  ldr        r3, [pc, #0xe4]
00119196  ldrh       r2, [r2, #4]
00119198  strh.w     r2, [sp, #4]
0011919c  mov        r2, r1
0011919e  ldr        r3, [r3]
001191a0  ldr        r1, [pc, #0xac]
001191a2  blx        r3
001191a4  mov        r0, r4
001191a6  ldr        r4, [pc, #0xd8]
001191a8  mov        r3, r5
001191aa  mov        r2, r6
001191ac  ldr        r4, [r4]
001191ae  mov        r1, sp
001191b0  blx        r4
001191b2  ldr        r2, [pc, #0xd0]
001191b4  movs       r1, #2
001191b6  ldr        r0, [pc, #0x98]
001191b8  ldr        r2, [r2]
001191ba  blx        r2
001191bc  ldrh.w     r0, [sp, #4]
001191c0  ldrh.w     r2, [sp, #6]
001191c4  mov        r1, r0
001191c6  muls       r0, r2, r0
001191c8  ldr        r2, [pc, #0xbc]
001191ca  ldr        r2, [r2]
001191cc  blx        r2
001191ce  cmp        r0, #0
001191d0  beq        #0x1191d4
001191d2  movs       r0, #1
001191d4  pop        {r2, r3, r4, r5, r6, pc}
001191d6  mov        r2, r3
001191d8  ldr        r3, [pc, #0xb0]
001191da  mov        r1, r6
001191dc  mov        r0, r4
001191de  ldr        r3, [r3]
001191e0  blx        r3
001191e2  b          #0x1191d2
001191e4  push.w     {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
001191e8  mov        r6, r0
001191ea  ldr        r0, [pc, #0x5c]
001191ec  sub        sp, #0x20
001191ee  movs       r7, #0
001191f0  ldr        r0, [r0]
001191f2  str        r0, [sp, #0x1c]
001191f4  movs       r0, #1
001191f6  str        r0, [sp, #0x18]
001191f8  ldrsb.w    r0, [r6, #4]
001191fc  ldrh       r5, [r6, #6]
001191fe  ldr        r4, [r6]
00119200  mov        sl, r1
00119202  mov        sb, r7
00119204  str        r0, [sp, #0x10]
00119206  cmp        r0, #0x7f
00119208  beq        #0x119220
0011920a  ldr        r0, [pc, #0x84]
0011920c  ldr.w      r8, [pc, #0x40]
00119210  mov.w      fp, #0
00119214  ldr        r0, [r0]
00119216  str        r0, [sp, #0x14]
00119218  ldr        r0, [sp, #0x28]
0011921a  cmp        r0, #3
0011921c  beq        #0x119224
0011921e  b          #0x119308
00119220  ldr        r0, [pc, #0x70]
00119222  b          #0x11920c
00119224  movs       r3, #0
00119226  movs       r2, #8
00119228  ldr        r0, [pc, #0x24]
0011922a  bl         #0x118872
0011922e  cbz        r5, #0x119298
00119230  ldrd       r2, r7, [sp, #0x10]
00119234  mov        r3, sp
00119236  mov        r1, r5
00119238  mov        r0, r4
0011923a  blx        r7
0011923c  cbz        r0, #0x11929a
0011923e  cmp        r0, #4
00119240  beq        #0x1192da
00119242  cmp        r0, #1
00119244  beq        #0x1192de
00119246  b          #0x11929c
00119248  ldr        r3, [pc, #0x1a0]
0011924a  movs       r0, r4
0011924c  ldr        r3, [pc, #0x140]
0011924e  movs       r0, r4
00119250  ldr        r3, [pc, #0x160]
00119252  movs       r0, r4
00119254  ldr        r3, [pc, #0x1d0]
00119256  movs       r0, r4
00119258  ldr        r3, [pc, #0x200]
0011925a  movs       r0, r4
0011925c  ldr        r3, [pc, #0x230]
0011925e  movs       r0, r4
00119260  ldr        r3, [pc, #0x220]
00119262  movs       r0, r4
00119264  ldr        r3, [pc, #0x100]
00119266  movs       r0, r4
00119268  ldr        r3, [pc, #0x1c0]
0011926a  movs       r0, r4
0011926c  ldr        r3, [pc, #0x2a0]
0011926e  movs       r0, r4
00119270  ldr        r3, [pc, #0x130]
00119272  movs       r0, r4
00119274  ldr        r3, [pc, #0x120]
00119276  movs       r0, r4
00119278  ldr        r3, [pc, #0x110]
0011927a  movs       r0, r4
0011927c  ldr        r3, [pc, #0x1f0]
0011927e  movs       r0, r4
00119280  ldr        r3, [pc, #0x260]
00119282  movs       r0, r4
00119284  ldr        r3, [pc, #0x240]
00119286  movs       r0, r4
00119288  ldr        r3, [pc, #0x1e0]
0011928a  movs       r0, r4
0011928c  ldr        r3, [pc, #0x270]
0011928e  movs       r0, r4
00119290  ldr        r3, [pc, #0x290]
00119292  movs       r0, r4
00119294  ldr        r3, [pc, #0x280]
00119296  movs       r0, r4
00119298  b          #0x1192d4
0011929a  b          #0x1192da
0011929c  cmp        r0, #2
0011929e  beq        #0x1192e6
001192a0  ldr        r3, [pc, #0x280]
001192a2  ldr        r2, [pc, #0x27c]
001192a4  mov        r0, r4
001192a6  ldr        r3, [r3]
001192a8  ldr        r1, [sp, #0x10]
001192aa  blx        r3
001192ac  strb.w     r0, [sp]
001192b0  ldr        r0, [pc, #0x26c]
001192b2  ldrh.w     r2, [r8, #4]
001192b6  ldrb.w     r0, [r0, #0x20]
001192ba  cmp        r2, r0
001192bc  bhs        #0x1192f0
001192be  ldr        r2, [pc, #0x268]
001192c0  ldrh.w     r1, [r8]
001192c4  ldrh       r3, [r2]
001192c6  ldrh       r2, [r2, #4]
001192c8  add        r0, r1
001192ca  add        r2, r3
001192cc  cmp        r2, r0
001192ce  bhs        #0x1192f0
001192d0  movs       r0, #3
001192d2  b          #0x119476
001192d4  strh.w     fp, [r6, #0xa]
001192d8  b          #0x11943c
001192da  movs       r0, #1
001192dc  b          #0x119476
001192de  subs       r5, r5, #2
001192e0  uxth       r5, r5
001192e2  adds       r4, r4, #2
001192e4  b          #0x11922e
001192e6  ldrb.w     r0, [sp]
001192ea  add        r4, r0
001192ec  movs       r0, #2
001192ee  b          #0x119476
001192f0  ldr        r3, [pc, #0x238]
001192f2  movs       r2, #0
001192f4  mov        r1, r2
001192f6  ldr        r3, [r3]
001192f8  ldr        r0, [pc, #0x224]
001192fa  blx        r3
001192fc  ldrb.w     r0, [sp]
00119300  add        r4, r0
00119302  subs       r0, r5, r0
00119304  uxth       r5, r0
00119306  b          #0x11922e
00119308  movs       r0, #0
0011930a  strh.w     r0, [sp, #8]
0011930e  strh.w     r0, [sp, #0xa]
00119312  ldr        r1, [pc, #0x21c]
00119314  movs       r0, #0x10
00119316  strh.w     r0, [sp, #0xe]
0011931a  ldrh       r1, [r1]
0011931c  lsrs       r1, r1, #5
0011931e  strh.w     r1, [sp, #0xc]
00119322  cmp        r1, #0xa0
00119324  bls        #0x11932c
00119326  movs       r1, #0xa0
00119328  strh.w     r1, [sp, #0xc]
0011932c  ldrh.w     r3, [sl, #4]
00119330  uxth       r2, r1
00119332  sub.w      r1, r3, sb
00119336  cmp        r2, r1
00119338  ble        #0x119342
0011933a  strh.w     r1, [sp, #0xc]
0011933e  movs       r1, #0
00119340  str        r1, [sp, #0x18]
00119342  ldrh.w     r2, [sl]
00119346  ldr        r1, [pc, #0x1ec]
00119348  add        r2, sb
0011934a  ldr        r3, [pc, #0x1ec]
0011934c  strh       r2, [r1]
0011934e  ldrh.w     r2, [sl, #2]
00119352  strh       r2, [r1, #2]
00119354  ldrh.w     r2, [sp, #0xc]
00119358  strh       r2, [r1, #4]
0011935a  strh       r0, [r1, #6]
0011935c  ldr        r3, [r3]
0011935e  ldr        r2, [sp, #0x28]
00119360  ldr        r0, [sp, #0x1c]
00119362  blx        r3
00119364  mov.w      r8, #0
00119368  cbz        r5, #0x1193bc
0011936a  ldrd       r2, ip, [sp, #0x10]
0011936e  mov        r3, sp
00119370  mov        r1, r5
00119372  mov        r0, r4
00119374  blx        ip
00119376  cbz        r0, #0x1193c2
00119378  cmp        r0, #4
0011937a  beq        #0x1193c2
0011937c  cmp        r0, #1
0011937e  beq        #0x1193c8
00119380  cmp        r0, #2
00119382  beq        #0x1193d0
00119384  ldr        r3, [pc, #0x19c]
00119386  ldr        r2, [pc, #0x198]
00119388  mov        r0, r4
0011938a  ldr        r3, [r3]
0011938c  ldr        r1, [sp, #0x10]
0011938e  blx        r3
00119390  strb.w     r0, [sp]
00119394  ldr        r0, [pc, #0x188]
00119396  ldrb.w     r0, [r0, #0x20]
0011939a  str        r0, [sp, #4]
0011939c  ldr        r0, [pc, #0x194]
0011939e  ldrh       r2, [r0]
001193a0  ldr        r0, [sp, #4]
001193a2  add.w      fp, r8, r0
001193a6  ldr        r0, [pc, #0x180]
001193a8  add.w      r1, r2, fp
001193ac  ldrh       r2, [r0]
001193ae  ldrh       r0, [r0, #4]
001193b0  add        r0, r2
001193b2  cmp        r1, r0
001193b4  bls        #0x1193de
001193b6  movs       r7, #1
001193b8  movs       r0, #3
001193ba  b          #0x1193da
001193bc  movs       r7, #1
001193be  movs       r0, #0
001193c0  b          #0x1193da
001193c2  movs       r7, #1
001193c4  mov        r0, r7
001193c6  b          #0x1193da
001193c8  subs       r5, r5, #2
001193ca  uxth       r5, r5
001193cc  adds       r4, r4, #2
001193ce  b          #0x119368
001193d0  ldrb.w     r0, [sp]
001193d4  movs       r7, #1
001193d6  add        r4, r0
001193d8  movs       r0, #2
001193da  strh       r0, [r6, #0xa]
001193dc  b          #0x1193ec
001193de  ldrh.w     r1, [sp, #0xc]
001193e2  cmp        fp, r1
001193e4  bls        #0x119444
001193e6  ldr        r0, [sp, #0x18]
001193e8  cmp        r0, #0
001193ea  beq        #0x1193b6
001193ec  cmp.w      r8, #0
001193f0  beq        #0x11941c
001193f2  ldr        r2, [pc, #0x148]
001193f4  movs       r1, #2
001193f6  ldr        r0, [pc, #0x13c]
001193f8  ldr        r2, [r2]
001193fa  blx        r2
001193fc  ldrh.w     r0, [sp, #0xc]
00119400  ldrh.w     r1, [sp, #0xe]
00119404  mul        r2, r0, r1
00119408  mov        r1, r0
0011940a  mov        r0, r2
0011940c  ldr        r2, [pc, #0x130]
0011940e  ldr        r2, [r2]
00119410  blx        r2
00119412  cbz        r0, #0x119472
00119414  add.w      r0, sb, r8
00119418  uxth.w     sb, r0
0011941c  cmp        r7, #1
0011941e  bne.w      #0x11921e
00119422  ldrh.w     r1, [sl]
00119426  ldr        r0, [pc, #0x10c]
00119428  add        r1, sb
0011942a  strh       r1, [r0]
0011942c  ldrh.w     r1, [sl, #2]
00119430  strh       r1, [r0, #2]
00119432  ldrh.w     r2, [sl, #4]
00119436  sub.w      r1, r2, sb
0011943a  strh       r1, [r0, #4]
0011943c  add        sp, #0x2c
0011943e  mov        r0, r4
00119440  pop.w      {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00119444  ldr.w      ip, [pc, #0xfc]
00119448  movs       r3, #0
0011944a  mov        r2, r3
0011944c  ldr.w      ip, [ip]
00119450  add        r1, sp, #8
00119452  ldr        r0, [pc, #0xcc]
00119454  blx        ip
00119456  ldrh.w     r1, [sp, #8]
0011945a  ldr        r0, [sp, #4]
0011945c  uxth.w     r8, fp
00119460  add        r0, r1
00119462  strh.w     r0, [sp, #8]
00119466  ldrb.w     r0, [sp]
0011946a  add        r4, r0
0011946c  subs       r0, r5, r0
0011946e  uxth       r5, r0
00119470  b          #0x119368
00119472  b          #0x119474
00119474  movs       r0, #4
00119476  strh       r0, [r6, #0xa]
00119478  b          #0x11943c
0011947a  push.w     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0011947e  ldrsb.w    sl, [r0, #4]
00119482  ldrh       r5, [r0, #6]
00119484  ldr        r6, [r0]
00119486  mov        r4, r2
00119488  mov        fp, r1
0011948a  mov        r7, r0
0011948c  mov.w      r8, #0
00119490  cmp.w      sl, #0x7f
00119494  beq        #0x1194a4
00119496  ldr        r0, [pc, #0xb0]
00119498  ldr.w      sb, [r0]
0011949c  cbz        r4, #0x1194a8
0011949e  movs       r0, #0
001194a0  strh       r0, [r4]
001194a2  b          #0x11951c
001194a4  ldr        r0, [pc, #0xa4]
001194a6  b          #0x119498
001194a8  cbz        r5, #0x1194ea
001194aa  mov        r3, sp
001194ac  mov        r2, sl
001194ae  mov        r1, r5
001194b0  mov        r0, r6
001194b2  mov        ip, sb
001194b4  blx        ip
001194b6  cbz        r0, #0x1194ee
001194b8  cmp        r0, #4
001194ba  beq        #0x1194ee
001194bc  cmp        r0, #1
001194be  beq        #0x1194f8
001194c0  cmp        r0, #2
001194c2  beq        #0x1194f0
001194c4  ldr        r3, [pc, #0x5c]
001194c6  ldr        r2, [pc, #0x58]
001194c8  mov        r1, sl
001194ca  ldr        r3, [r3]
001194cc  mov        r0, r6
001194ce  blx        r3
001194d0  ldr        r1, [pc, #0x4c]
001194d2  strb.w     r0, [sp]
001194d6  ldrb.w     r1, [r1, #0x20]
001194da  add.w      r2, r1, r8
001194de  uxth.w     r8, r2
001194e2  cmp        r8, fp
001194e4  bls        #0x119508
001194e6  movs       r0, #3
001194e8  b          #0x1194f0
001194ea  movs       r0, #0
001194ec  b          #0x1194f0
001194ee  movs       r0, #1
001194f0  strh       r0, [r7, #0xa]
001194f2  mov        r0, r8
001194f4  pop.w      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
001194f8  subs       r5, r5, #2
001194fa  adds       r6, r6, #2
001194fc  uxth       r5, r5
001194fe  cmp        r4, #0
00119500  beq        #0x1194a8
00119502  ldrh       r0, [r4, #2]
00119504  adds       r0, r0, #2
00119506  b          #0x11951c
00119508  subs       r2, r5, r0
0011950a  add        r6, r0
0011950c  uxth       r5, r2
0011950e  cmp        r4, #0
00119510  beq        #0x1194a8
00119512  ldrh       r2, [r4]
00119514  add        r1, r2
00119516  strh       r1, [r4]
00119518  ldrh       r1, [r4, #2]
0011951a  add        r0, r1
0011951c  strh       r0, [r4, #2]
0011951e  b          #0x1194a8
00119520  ldr        r3, [pc, #0x360]
00119522  movs       r0, r4
00119524  ldr        r3, [pc, #0x210]
00119526  movs       r0, r4
00119528  ldr        r3, [pc, #0x180]
0011952a  movs       r0, r4
0011952c  ldr        r3, [pc, #0x270]
0011952e  movs       r0, r4
00119530  ldr        r3, [pc, #0x1b0]
00119532  movs       r0, r4
00119534  ldr        r3, [pc, #0x160]
00119536  movs       r0, r4
00119538  ldr        r3, [pc, #0x1f0]
0011953a  movs       r0, r4
0011953c  ldr        r3, [pc, #0x240]
0011953e  movs       r0, r4
00119540  ldr        r3, [pc, #0x1e0]
00119542  movs       r0, r4
00119544  ldr        r3, [pc, #0x260]
00119546  movs       r0, r4
00119548  ldr        r3, [pc, #0x290]
0011954a  movs       r0, r4
0011954c  ldr        r3, [pc, #0x280]
0011954e  movs       r0, r4
00119550  movw       ip, #0x485
00119554  movt       ip, #0xb04
00119558  bx         ip
0011955a  movw       ip, #0xd27
0011955e  movt       ip, #0x30a
00119562  bx         ip
00119564  movw       ip, #1
00119568  movt       ip, #0x1318
0011956c  bx         ip
0011956e  movw       ip, #0x4ad
00119572  movt       ip, #0xb06
00119576  bx         ip
00119578  movw       ip, #0x5db
0011957c  movt       ip, #0xb04
00119580  bx         ip
00119582  movw       ip, #0xc01
00119586  movt       ip, #0x304
0011958a  bx         ip
0011958c  movw       ip, #0x5b3
00119590  movt       ip, #0xb02
00119594  bx         ip
00119596  movw       ip, #0x45d
0011959a  movt       ip, #0xb04
0011959e  bx         ip
001195a0  movw       ip, #0x53b
001195a4  movt       ip, #0xb04
001195a8  bx         ip
001195aa  movw       ip, #0x401
001195ae  movt       ip, #0xb0a
001195b2  bx         ip
001195b4  movw       ip, #0xc01
001195b8  movt       ip, #0x30a
001195bc  bx         ip
001195be  movw       ip, #1
001195c2  movt       ip, #0x130a
001195c6  bx         ip
001195c8  movs       r7, r5
001195ca  cmp        r6, #0x2e
001195cc  movs       r6, r5
001195ce  movs       r6, r5
001195d0  movs       r6, r5
001195d2  movs       r6, r5
001195d4  lsls       r3, r4, #1
001195d6  asrs       r0, r1, #0xc
001195d8  lsls       r5, r4, #4
001195da  asrs       r0, r1, #0xc
001195dc  lsls       r1, r0, #0x10
001195de  lsrs       r0, r3, #0xc
001195e0  lsls       r5, r6, #0x12
001195e2  lsrs       r4, r2, #0xc
001195e4  lsls       r1, r0, #0x10
001195e6  lsrs       r2, r2, #0xc
001195e8  lsls       r7, r6, #0x1d
001195ea  lsrs       r2, r1, #0xc
001195ec  lsls       r1, r0, #0x10
001195ee  lsrs       r0, r2, #0xc
001195f0  movs       r1, r0
001195f2  asrs       r6, r0, #0xc
001195f4  ldrb       r3, [r7, #7]
001195f6  movs       r1, r2
001195f8  lsls       r3, r2, #0x18
001195fa  lsrs       r2, r3, #0xc
001195fc  movs       r1, r0
001195fe  asrs       r6, r2, #0xc
00119600  movs       r1, r0
00119602  asrs       r2, r3, #0xc
00119604  movs       r1, r0
00119606  asrs       r4, r0, #0xc
00119608  movs       r1, r0
0011960a  asrs       r4, r1, #0xc
0011960c  strb       r1, [r0, #0x1c]
0011960e  movs       r1, r2
00119610  lsls       r5, r5, #0x1a
00119612  lsrs       r0, r1, #0xc
00119614  lsrs       r1, r0, #0x10
00119616  lsls       r2, r0, #0xc
00119618  ldrh       r1, [r1, #8]
0011961a  movs       r1, r2
0011961c  lsrs       r1, r0, #0x10
0011961e  lsls       r6, r0, #0xc
00119620  ldrh       r7, [r2, #8]
00119622  movs       r1, r2
00119624  ldrh       r7, [r3, #8]
00119626  movs       r1, r2
00119628  ldrb       r7, [r3, #0x18]
0011962a  movs       r1, r2
0011962c  ldrh       r5, [r5, #0x1a]
0011962e  movs       r1, r2
00119630  str        r4, [sp, #0x1ec]
00119632  movs       r1, r2
00119634  lsls       r5, r5, #0x12
00119636  lsrs       r6, r0, #0xc
00119638  lsrs       r3, r1, #0x11
0011963a  lsls       r6, r0, #0xc
0011963c  lsrs       r3, r1, #0x16
0011963e  lsls       r4, r0, #0xc
00119640  lsrs       r1, r3, #0x12
00119642  lsls       r4, r0, #0xc
00119644  ldrh       r7, [r7, #8]
00119646  movs       r1, r2
00119648  lsrs       r1, r0, #0x10
0011964a  lsls       r4, r0, #0xc
0011964c  lsrs       r1, r4, #0x10
0011964e  lsls       r6, r0, #0xc
00119650  ldrh       r1, [r0, #0xe]
00119652  movs       r1, r2
00119654  lsrs       r5, r3, #0x12
00119656  lsls       r6, r0, #0xc
00119658  lsrs       r7, r1, #0x10
0011965a  lsls       r6, r0, #0xc
0011965c  lsrs       r7, r2, #0x12
0011965e  lsls       r6, r0, #0xc
