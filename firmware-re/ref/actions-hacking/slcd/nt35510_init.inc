
#define NT35510_SET(addr, data) \
  { CMD16,  (addr) }, \
  { DATA16, (data) }

/* MAUCCTR: Manufacture Command Set enable. Enable Page1 */
  NT35510_SET(0xf000, 0x0055),
  NT35510_SET(0xf001, 0x00aa),
  NT35510_SET(0xf002, 0x0052),
  NT35510_SET(0xf003, 0x0008),
  NT35510_SET(0xf004, 0x0001),

  /* BT1CTR: BT1 Power Control for AVDD. AVDD: manual */
  NT35510_SET(0xb600, 0x0034),
  NT35510_SET(0xb601, 0x0034),
  NT35510_SET(0xb602, 0x0034),

  /* SETAVDD: Setting AVDD Voltage */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb000, 0x000d),
  NT35510_SET(0xb001, 0x000d),
  NT35510_SET(0xb002, 0x000d),
#else /* original, reverse engineered */
  NT35510_SET(0xb000, 0x000c),
  NT35510_SET(0xb001, 0x000c),
  NT35510_SET(0xb002, 0x000c),
#endif

  /* BT2CTR: BT2 Power Control for AVEE. AVEE: manual -6V */
  NT35510_SET(0xb700, 0x0024),
  NT35510_SET(0xb701, 0x0024),
  NT35510_SET(0xb702, 0x0024),

  /* SETAVEE: Setting AVEE Voltage */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb100, 0x000d),
  NT35510_SET(0xb101, 0x000d),
  NT35510_SET(0xb102, 0x000d),
#else /* original, reverse engineered */
  NT35510_SET(0xb100, 0x000c),
  NT35510_SET(0xb101, 0x000c),
  NT35510_SET(0xb102, 0x000c),
#endif

  /* BT3CTR: BT3 Power Control for VCL */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb800, 0x0024),
  NT35510_SET(0xb801, 0x0024),
  NT35510_SET(0xb802, 0x0024),
#else /* original, reverse engineered */
  NT35510_SET(0xb800, 0x0034),
  /* rest regs setted up later */
#endif

  /* SETVCL: Setting VCL Voltage */
  NT35510_SET(0xb200, 0x0000),

  /* BT4CTR: BT4 Power Control for VGH */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb900, 0x0024),
  NT35510_SET(0xb901, 0x0024),
  NT35510_SET(0xb902, 0x0024),
#else /* original, reverse engineered */
  NT35510_SET(0xb900, 0x0034),
  NT35510_SET(0xb901, 0x0034),
  NT35510_SET(0xb902, 0x0034),
#endif

  /* SETVGH: Setting VGH Voltage */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb300, 0x0005),
  NT35510_SET(0xb301, 0x0005),
  NT35510_SET(0xb302, 0x0005),
#else /* original, reverse engineered */
  NT35510_SET(0xb300, 0x0008),
  NT35510_SET(0xb301, 0x0008),
  NT35510_SET(0xb302, 0x0008),
#endif

  /* VGHCTR: VGH Output Voltage - commented out */
#if defined(TFT_eSPI_VARIANT)
  // NT35510_SET(0xbf00, 0x0001),
#endif

  /* BT5CTR: BT5 Power Control for VGLX */
  NT35510_SET(0xba00, 0x0034),
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xba01, 0x0034),
  NT35510_SET(0xba02, 0x0034),
#else /* original, reverse engineered */
  NT35510_SET(0xba01, 0x0024),
  NT35510_SET(0xba02, 0x0024),
#endif

  /* SETVGL_REG: Setting VGL_REG Voltage */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb500, 0x000b),
  NT35510_SET(0xb501, 0x000b),
  NT35510_SET(0xb502, 0x000b),
#else /* original, reverse engineered */
  NT35510_SET(0xb500, 0x0008),
  NT35510_SET(0xb501, 0x0008),
  NT35510_SET(0xb502, 0x0008),
#endif

  /* SETVGP: Setting VGMP and VGSP Voltage */
  NT35510_SET(0xbc00, 0x0000),
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xbc01, 0x00a3),
#else /* original, reverse engineered */
  NT35510_SET(0xbc01, 0x0080),
#endif
  NT35510_SET(0xbc02, 0x0000),

  /* SETVGN: Setting VGMN and VGSN Voltage */
  NT35510_SET(0xbd00, 0x0000),
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xbd01, 0x00a3),
#else /* original, reverse engineered */
  NT35510_SET(0xbd01, 0x0080),
#endif
  NT35510_SET(0xbd02, 0x0000),

  /* SETVCMOFF: Setting VCOM Offset Voltage VCOM=-0.1 (eSPI) */
  NT35510_SET(0xbe00, 0x0000),
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xbe01, 0x0063), //0x4f
#else /* original, reverse engineered */
  NT35510_SET(0xbe01, 0x002f),
#endif

  /* GMRCTR1: Setting Gamma 2.2 Correction for Red (Positive) */
  /* GMGCTR1: Setting Gamma 2.2 Correction for Green (Positive) */
  /* GMBCTR1: Setting Gamma 2.2 Correction for Blue (Positive) */
  /* GMRCTR2: Setting Gamma 2.2 Correction for Red (Negative) */
  /* GMGCTR2: Setting Gamma 2.2 Correction for Green (Negative) */
  /* GMBCTR2: Setting Gamma 2.2 Correction for Blue (Negative) */
#define GAMMA(idx, value) \
  NT35510_SET(0xd100 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd100 + (idx) * 2 + 1, (value) & 0xff), \
  NT35510_SET(0xd200 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd200 + (idx) * 2 + 1, (value) & 0xff), \
  NT35510_SET(0xd300 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd300 + (idx) * 2 + 1, (value) & 0xff), \
  NT35510_SET(0xd400 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd400 + (idx) * 2 + 1, (value) & 0xff), \
  NT35510_SET(0xd500 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd500 + (idx) * 2 + 1, (value) & 0xff), \
  NT35510_SET(0xd600 + (idx) * 2,     ((value) >> 8) & 0xff), \
  NT35510_SET(0xd600 + (idx) * 2 + 1, (value) & 0xff)

#if defined(TFT_eSPI_VARIANT)
  GAMMA(0,  0x0037),
  GAMMA(1,  0x0052),
  GAMMA(2,  0x007b),
  GAMMA(3,  0x0099),
  GAMMA(4,  0x00b1),
  GAMMA(5,  0x00d2),
  GAMMA(6,  0x00f6),
  GAMMA(7,  0x0127),
  GAMMA(8,  0x014e),
  GAMMA(9,  0x018c),
  GAMMA(10, 0x01be),
  GAMMA(11, 0x020b),
  GAMMA(12, 0x0248),
  GAMMA(13, 0x024a),
  GAMMA(14, 0x027e),
  GAMMA(15, 0x02bc),
  GAMMA(16, 0x02e1),
  GAMMA(17, 0x0310),
  GAMMA(18, 0x0331),
  GAMMA(19, 0x035a),
  GAMMA(20, 0x0373),
  GAMMA(21, 0x0394),
  GAMMA(22, 0x039f),
  GAMMA(23, 0x03b3),
  GAMMA(24, 0x03b9),
  GAMMA(25, 0x03c1),
#else
  GAMMA(0,  0x0037),
  GAMMA(1,  0x0053),
  GAMMA(2,  0x0079),
  GAMMA(3,  0x0097),
  GAMMA(4,  0x00b1),
  GAMMA(5,  0x00d5),
  GAMMA(6,  0x00f4),
  GAMMA(7,  0x0123),
  GAMMA(8,  0x0149),
  GAMMA(9,  0x0187),
  GAMMA(10, 0x01b6),
  GAMMA(11, 0x0200),
  GAMMA(12, 0x023b),
  GAMMA(13, 0x023d),
  GAMMA(14, 0x0275),
  GAMMA(15, 0x02b1),
  GAMMA(16, 0x02d5),
  GAMMA(17, 0x0309),
  GAMMA(18, 0x0328),
  GAMMA(19, 0x0352),
  GAMMA(20, 0x036b),
  GAMMA(21, 0x038d),
  GAMMA(22, 0x03a2),
  GAMMA(23, 0x03bb),
  GAMMA(24, 0x03c1),
  GAMMA(25, 0x03c1),
#endif

#undef GAMMA

  /* MAUCCTR: Manufacture Command Set enable. Enable Page0 */
  NT35510_SET(0xf000, 0x0055),
  NT35510_SET(0xf001, 0x00aa),
  NT35510_SET(0xf002, 0x0052),
  NT35510_SET(0xf003, 0x0008),
  NT35510_SET(0xf004, 0x0000),

  /* RGBCTR: RGB Interface Signals Control */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb000, 0x0008),
#else
  NT35510_SET(0xb000, 0x0080),
#endif
  NT35510_SET(0xb001, 0x0005),
  NT35510_SET(0xb002, 0x0002),
  NT35510_SET(0xb003, 0x0005),
  NT35510_SET(0xb004, 0x0002),

  /* SDHDTCTR: Source Output Data Hold Time Control */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb600, 0x0008),
#else
  NT35510_SET(0xb600, 0x0005),
#endif

#if defined(TFT_eSPI_VARIANT)
  /* DPRSLCTR: Display Resolution Control */
  NT35510_SET(0xb500, 0x0050), //0x6b ???? 480x854       0x50 ???? 480x800
#endif

  /* GSEQCTR: EQ Control Function for Gate Signals */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xb700, 0x0000),
  NT35510_SET(0xb701, 0x0000),
#else
  NT35510_SET(0xb700, 0x0070),
  NT35510_SET(0xb701, 0x0070),
#endif


  /* SDEQCTR: EQ Control Function for Source Driver */
  NT35510_SET(0xb800, 0x0001),
  NT35510_SET(0xb801, 0x0005),
  NT35510_SET(0xb801, 0x0005),
  NT35510_SET(0xb801, 0x0005),

  /* INVCTR: Inversion Driving Control */
  NT35510_SET(0xbc00, 0x0000),
  NT35510_SET(0xbc01, 0x0000),
  NT35510_SET(0xbc01, 0x0000),

  /* DPTMCTR12: Display Timing Control 12 */
  NT35510_SET(0xcc00, 0x0003),
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0xcc01, 0x0000),
  NT35510_SET(0xcc02, 0x0000),
#else
  NT35510_SET(0xcc01, 0x0050),
  NT35510_SET(0xcc02, 0x0050),
#endif

  /* DPFRCTR1: Display Timing Control in Normal / Idle Off Mode */
  NT35510_SET(0xbd00, 0x0001),
  NT35510_SET(0xbd01, 0x0084),
  NT35510_SET(0xbd02, 0x0007),
  NT35510_SET(0xbd03, 0x0031),
  NT35510_SET(0xbd04, 0x0000),

#if defined(TFT_eSPI_VARIANT)
  /* SDVPCTR: Source Control in Vertical Porch Time */
  NT35510_SET(0xba00, 0x0001),

  /* MAUCCTR: Manufacture Command Set disable. */
  NT35510_SET(0xf000, 0x00aa),
  NT35510_SET(0xf001, 0x0055),
  NT35510_SET(0xf002, 0x0025),
  NT35510_SET(0xf003, 0x0001),

  /* TEON: Tearing Effect Line ON */
  NT35510_SET(0x3500, 0x0000),
#endif

  /* MADCTL: Memory Data Access Control */
#if defined(TFT_eSPI_VARIANT)
  NT35510_SET(0x3600, 0x0000),
#else
  NT35510_SET(0x3600, 0x0008),
#endif

  /* COLMOD: Interface Pixel Format (0x55 - 16 bit/pixel) */
  NT35510_SET(0x3a00, 0x0055),

#if 1
  NT35510_SET(0x3600, 0x00a0), /* MADCTL switch from vertical to horizontal */
  NT35510_SET(0x2a00, 0x0000), /* XStart = 0 */
  NT35510_SET(0x2a01, 0x0000),
  NT35510_SET(0x2a02, 0x0003), /* XEnd = 0x31f (800-1) */
  NT35510_SET(0x2a03, 0x001f),
  NT35510_SET(0x2b00, 0x0000), /* YStart = 0 */
  NT35510_SET(0x2b01, 0x0000),
  NT35510_SET(0x2b02, 0x0001), /* YEnd = 0x1df (480-1) */
  NT35510_SET(0x2b03, 0x00df),
#endif

  /* SLPOUT: Sleep Out */
  { CMD16, 0x1100 },
  { DELAY_MS, 120 },

  /* DISPON: Display On */
  { CMD16, 0x2900 },
  { DELAY_MS, 120 },

