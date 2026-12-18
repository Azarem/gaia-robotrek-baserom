---------------------------------------------

spritemap_13C000 [
  &sprite_set2_13C008   ;00
  &sprite_set2_13C082   ;01
  &sprite_set2_13C0FC   ;02
  &sprite_group2_13C156   ;03
]

sprite_set2_13C008 [
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C156 >   ;00
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C18F >   ;01
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C1D2 >   ;02
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C215 >   ;03
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C25D >   ;04
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C2AA >   ;05
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C2FC >   ;06
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C34E >   ;07
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C3A5 >   ;08
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C3E3 >   ;09
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C412 >   ;0A
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C437 >   ;0B
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C45C >   ;0C
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C437 >   ;0D
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C45C >   ;0E
]

sprite_set2_13C082 [
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C477 >   ;00
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C49C >   ;01
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C4CB >   ;02
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C4FA >   ;03
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C52E >   ;04
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C562 >   ;05
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C596 >   ;06
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13C5CF >   ;07
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13C608 >   ;08
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13C641 >   ;09
  sprite_set2 < #$0004, #$0000, #$0000, &sprite_group2_13C66B >   ;0A
  sprite_set2 < #$0004, #$0000, #$0000, &sprite_group2_13C68B >   ;0B
  sprite_set2 < #$0006, #$0000, #$0000, &sprite_group2_13C6B0 >   ;0C
  sprite_set2 < #$0006, #$0000, #$0000, &sprite_group2_13C6E9 >   ;0D
  sprite_set2 < #$0010, #$0000, #$0000, &sprite_group2_13C736 >   ;0E
]

sprite_set2_13C0FC [
  sprite_set2 < #$0003, #$0000, #$0010, &sprite_group2_13C797 >   ;00
  sprite_set2 < #$0003, #$0000, #$0020, &sprite_group2_13C797 >   ;01
  sprite_set2 < #$0003, #$0000, #$0020, &sprite_group2_13C797 >   ;02
  sprite_set2 < #$0003, #$0000, #$0020, &sprite_group2_13C797 >   ;03
  sprite_set2 < #$0001, #$0000, #$0010, &sprite_group2_13C797 >   ;04
  sprite_set2 < #$0001, #$0000, #$0010, &sprite_group2_13C797 >   ;05
  sprite_set2 < #$0002, #$0000, #$FFE0, &sprite_group2_13C797 >   ;06
  sprite_set2 < #$0002, #$0000, #$0020, &sprite_group2_13C797 >   ;07
  sprite_set2 < #$0001, #$0000, #$FFF0, &sprite_group2_13C797 >   ;08
  sprite_set2 < #$0001, #$0000, #$0010, &sprite_group2_13C797 >   ;09
  sprite_set2 < #$0009, #$0000, #$0000, &sprite_group2_13C898 >   ;0A
]

sprite_group2_13C156 [
  sprite_group2 < #08, #00, #08, #00, #90, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #08, [
    sprite_part2 < #00, #08, #00, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #08, #$1DC2 >   ;01
    sprite_part2 < #08, #00, #08, #$1DC3 >   ;02
    sprite_part2 < #08, #00, #00, #$1DC1 >   ;03
    sprite_part2 < #00, #08, #10, #$1DC4 >   ;04
    sprite_part2 < #08, #00, #10, #$1DC5 >   ;05
    sprite_part2 < #00, #08, #18, #$1DC6 >   ;06
    sprite_part2 < #08, #00, #18, #$1DC7 >   ;07
  ] >
]

sprite_group2_13C18F [
  sprite_group2 < #08, #00, #08, #00, #90, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #0A, [
    sprite_part2 < #00, #08, #10, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #08, #$1DDC >   ;01
    sprite_part2 < #08, #00, #00, #$1DDD >   ;02
    sprite_part2 < #08, #00, #10, #$1DC1 >   ;03
    sprite_part2 < #00, #08, #18, #$1DC2 >   ;04
    sprite_part2 < #08, #00, #18, #$1DC3 >   ;05
    sprite_part2 < #00, #08, #20, #$1DC4 >   ;06
    sprite_part2 < #08, #00, #20, #$1DC5 >   ;07
    sprite_part2 < #00, #08, #28, #$1DC6 >   ;08
    sprite_part2 < #08, #00, #28, #$1DC7 >   ;09
  ] >
]

sprite_group2_13C1D2 [
  sprite_group2 < #08, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #0A, [
    sprite_part2 < #00, #08, #18, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #08, #$1DDE >   ;01
    sprite_part2 < #00, #08, #00, #$1DDD >   ;02
    sprite_part2 < #08, #00, #18, #$1DC1 >   ;03
    sprite_part2 < #00, #08, #20, #$1DC2 >   ;04
    sprite_part2 < #08, #00, #20, #$1DC3 >   ;05
    sprite_part2 < #00, #08, #28, #$1DC4 >   ;06
    sprite_part2 < #08, #00, #28, #$1DC5 >   ;07
    sprite_part2 < #00, #08, #30, #$1DC6 >   ;08
    sprite_part2 < #08, #00, #30, #$1DC7 >   ;09
  ] >
]

sprite_group2_13C215 [
  sprite_group2 < #10, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #0B, [
    sprite_part2 < #08, #08, #18, #$1DDD >   ;00
    sprite_part2 < #10, #00, #08, #$1DDC >   ;01
    sprite_part2 < #00, #10, #00, #$1DDE >   ;02
    sprite_part2 < #10, #00, #28, #$1DC1 >   ;03
    sprite_part2 < #10, #00, #30, #$1DC3 >   ;04
    sprite_part2 < #08, #08, #30, #$1DC2 >   ;05
    sprite_part2 < #08, #08, #28, #$1DC0 >   ;06
    sprite_part2 < #08, #08, #38, #$1DC4 >   ;07
    sprite_part2 < #10, #00, #38, #$1DC5 >   ;08
    sprite_part2 < #08, #08, #40, #$1DC6 >   ;09
    sprite_part2 < #10, #00, #40, #$1DC7 >   ;0A
  ] >
]

sprite_group2_13C25D [
  sprite_group2 < #08, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #0C, [
    sprite_part2 < #00, #08, #38, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #28, #$1DDD >   ;01
    sprite_part2 < #08, #00, #10, #$1DDD >   ;02
    sprite_part2 < #08, #00, #20, #$1DDE >   ;03
    sprite_part2 < #00, #08, #00, #$1DDC >   ;04
    sprite_part2 < #08, #00, #38, #$1DC1 >   ;05
    sprite_part2 < #00, #08, #40, #$1DC2 >   ;06
    sprite_part2 < #08, #00, #40, #$1DC3 >   ;07
    sprite_part2 < #00, #08, #48, #$1DC4 >   ;08
    sprite_part2 < #08, #00, #48, #$1DC5 >   ;09
    sprite_part2 < #00, #08, #50, #$1DC6 >   ;0A
    sprite_part2 < #08, #00, #50, #$1DC7 >   ;0B
  ] >
]

sprite_group2_13C2AA [
  sprite_group2 < #08, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #0D, [
    sprite_part2 < #00, #08, #48, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #38, #$1DDE >   ;01
    sprite_part2 < #08, #00, #20, #$1DDC >   ;02
    sprite_part2 < #00, #08, #28, #$1DDD >   ;03
    sprite_part2 < #00, #08, #08, #$1DDE >   ;04
    sprite_part2 < #08, #00, #00, #$1DDD >   ;05
    sprite_part2 < #08, #00, #48, #$1DC1 >   ;06
    sprite_part2 < #00, #08, #50, #$1DC2 >   ;07
    sprite_part2 < #08, #00, #50, #$1DC3 >   ;08
    sprite_part2 < #00, #08, #58, #$1DC4 >   ;09
    sprite_part2 < #08, #00, #58, #$1DC5 >   ;0A
    sprite_part2 < #00, #08, #60, #$1DC6 >   ;0B
    sprite_part2 < #08, #00, #60, #$1DC7 >   ;0C
  ] >
]

sprite_group2_13C2FC [
  sprite_group2 < #08, #00, #08, #00, #78, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #0D, [
    sprite_part2 < #00, #08, #48, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #38, #$1DDD >   ;01
    sprite_part2 < #00, #08, #20, #$1DDC >   ;02
    sprite_part2 < #08, #00, #08, #$1DDD >   ;03
    sprite_part2 < #08, #00, #00, #$1DDC >   ;04
    sprite_part2 < #08, #00, #18, #$1DDE >   ;05
    sprite_part2 < #08, #00, #48, #$1DC1 >   ;06
    sprite_part2 < #00, #08, #50, #$1DC2 >   ;07
    sprite_part2 < #08, #00, #50, #$1DC3 >   ;08
    sprite_part2 < #00, #08, #58, #$1DC4 >   ;09
    sprite_part2 < #08, #00, #58, #$1DC5 >   ;0A
    sprite_part2 < #00, #08, #60, #$1DC6 >   ;0B
    sprite_part2 < #08, #00, #60, #$1DC7 >   ;0C
  ] >
]

sprite_group2_13C34E [
  sprite_group2 < #08, #00, #08, #00, #80, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #0E, [
    sprite_part2 < #00, #08, #60, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #48, #$1DDE >   ;01
    sprite_part2 < #08, #00, #28, #$1DDC >   ;02
    sprite_part2 < #00, #08, #38, #$1DDD >   ;03
    sprite_part2 < #08, #00, #10, #$1DDD >   ;04
    sprite_part2 < #00, #08, #00, #$1DDC >   ;05
    sprite_part2 < #08, #00, #50, #$1DDD >   ;06
    sprite_part2 < #08, #00, #68, #$1DC3 >   ;07
    sprite_part2 < #00, #08, #68, #$1DC2 >   ;08
    sprite_part2 < #08, #00, #60, #$1DC1 >   ;09
    sprite_part2 < #00, #08, #70, #$1DC4 >   ;0A
    sprite_part2 < #08, #00, #70, #$1DC5 >   ;0B
    sprite_part2 < #00, #08, #78, #$1DC6 >   ;0C
    sprite_part2 < #08, #00, #78, #$1DC7 >   ;0D
  ] >
]

sprite_group2_13C3A5 [
  sprite_group2 < #08, #00, #08, #00, #30, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #09, [
    sprite_part2 < #00, #08, #18, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #08, #$1DDE >   ;01
    sprite_part2 < #08, #00, #10, #$1DDD >   ;02
    sprite_part2 < #08, #00, #00, #$1DDC >   ;03
    sprite_part2 < #08, #00, #18, #$1DC1 >   ;04
    sprite_part2 < #00, #08, #20, #$1DC2 >   ;05
    sprite_part2 < #08, #00, #20, #$1DC3 >   ;06
    sprite_part2 < #00, #08, #28, #$1DC4 >   ;07
    sprite_part2 < #08, #00, #28, #$1DC5 >   ;08
  ] >
]

sprite_group2_13C3E3 [
  sprite_group2 < #08, #00, #08, #00, #28, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #06, [
    sprite_part2 < #00, #08, #18, #$1DC0 >   ;00
    sprite_part2 < #00, #08, #08, #$1DDD >   ;01
    sprite_part2 < #08, #00, #00, #$1DDC >   ;02
    sprite_part2 < #08, #00, #18, #$1DC1 >   ;03
    sprite_part2 < #00, #08, #20, #$1DC2 >   ;04
    sprite_part2 < #08, #00, #20, #$1DC3 >   ;05
  ] >
]

sprite_group2_13C412 [
  sprite_group2 < #08, #00, #08, #00, #28, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #04, [
    sprite_part2 < #00, #08, #20, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #00, #$1DDD >   ;01
    sprite_part2 < #00, #08, #18, #$1DDE >   ;02
    sprite_part2 < #08, #00, #20, #$1DC1 >   ;03
  ] >
]

sprite_group2_13C437 [
  sprite_group2 < #08, #00, #08, #00, #28, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #04, [
    sprite_part2 < #00, #08, #20, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #20, #$1DC1 >   ;01
    sprite_part2 < #00, #08, #18, #$1DDD >   ;02
    sprite_part2 < #08, #00, #00, #$1DDC >   ;03
  ] >
]

sprite_group2_13C45C [
  sprite_group2 < #08, #00, #08, #00, #08, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #02, [
    sprite_part2 < #00, #08, #00, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #00, #$1DC1 >   ;01
  ] >
]

sprite_group2_13C477 [
  sprite_group2 < #08, #00, #08, #00, #90, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #04, [
    sprite_part2 < #00, #08, #00, #$1DC8 >   ;00
    sprite_part2 < #00, #08, #08, #$1DCA >   ;01
    sprite_part2 < #08, #00, #08, #$1DCB >   ;02
    sprite_part2 < #08, #00, #00, #$1DC9 >   ;03
  ] >
]

sprite_group2_13C49C [
  sprite_group2 < #08, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #04, #10, #10, #06, [
    sprite_part2 < #00, #08, #10, #$1DC8 >   ;00
    sprite_part2 < #00, #08, #08, #$1DDC >   ;01
    sprite_part2 < #08, #00, #00, #$1DDD >   ;02
    sprite_part2 < #08, #00, #10, #$1DC9 >   ;03
    sprite_part2 < #00, #08, #18, #$1DCA >   ;04
    sprite_part2 < #08, #00, #18, #$1DCB >   ;05
  ] >
]

sprite_group2_13C4CB [
  sprite_group2 < #08, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #06, [
    sprite_part2 < #00, #08, #18, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #08, #$1DDE >   ;01
    sprite_part2 < #00, #08, #00, #$1DDD >   ;02
    sprite_part2 < #08, #00, #18, #$1DC9 >   ;03
    sprite_part2 < #00, #08, #20, #$1DCA >   ;04
    sprite_part2 < #08, #00, #20, #$1DCB >   ;05
  ] >
]

sprite_group2_13C4FA [
  sprite_group2 < #10, #00, #08, #00, #88, #00, #00, #00, #F8, #F0, #01, #01, #F8, #03, #10, #10, #07, [
    sprite_part2 < #08, #08, #18, #$1DDD >   ;00
    sprite_part2 < #10, #00, #08, #$1DDC >   ;01
    sprite_part2 < #00, #10, #00, #$1DDE >   ;02
    sprite_part2 < #10, #00, #28, #$1DC9 >   ;03
    sprite_part2 < #10, #00, #30, #$1DCB >   ;04
    sprite_part2 < #08, #08, #30, #$1DCA >   ;05
    sprite_part2 < #08, #08, #28, #$1DC8 >   ;06
  ] >
]

sprite_group2_13C52E [
  sprite_group2 < #08, #00, #08, #00, #78, #00, #00, #00, #F8, #F0, #01, #01, #F8, #06, #10, #10, #07, [
    sprite_part2 < #00, #08, #28, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #28, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #30, #$1DCA >   ;02
    sprite_part2 < #08, #00, #30, #$1DCB >   ;03
    sprite_part2 < #08, #00, #18, #$1DDC >   ;04
    sprite_part2 < #00, #08, #08, #$1DDD >   ;05
    sprite_part2 < #08, #00, #00, #$1DDE >   ;06
  ] >
]

sprite_group2_13C562 [
  sprite_group2 < #08, #00, #08, #00, #68, #00, #00, #00, #F8, #F0, #01, #01, #F8, #05, #10, #10, #07, [
    sprite_part2 < #00, #08, #28, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #28, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #30, #$1DCA >   ;02
    sprite_part2 < #08, #00, #30, #$1DCB >   ;03
    sprite_part2 < #08, #00, #18, #$1DDD >   ;04
    sprite_part2 < #00, #08, #08, #$1DDE >   ;05
    sprite_part2 < #08, #00, #00, #$1DDC >   ;06
  ] >
]

sprite_group2_13C596 [
  sprite_group2 < #08, #00, #08, #00, #68, #00, #00, #00, #F8, #F0, #01, #01, #F8, #05, #10, #10, #08, [
    sprite_part2 < #00, #08, #38, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #38, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #40, #$1DCA >   ;02
    sprite_part2 < #08, #00, #40, #$1DCB >   ;03
    sprite_part2 < #08, #00, #28, #$1DDE >   ;04
    sprite_part2 < #00, #08, #18, #$1DDC >   ;05
    sprite_part2 < #08, #00, #10, #$1DDD >   ;06
    sprite_part2 < #00, #08, #00, #$1DDC >   ;07
  ] >
]

sprite_group2_13C5CF [
  sprite_group2 < #08, #00, #08, #00, #58, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #08, [
    sprite_part2 < #00, #08, #38, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #38, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #40, #$1DCA >   ;02
    sprite_part2 < #08, #00, #40, #$1DCB >   ;03
    sprite_part2 < #08, #00, #28, #$1DDE >   ;04
    sprite_part2 < #00, #08, #18, #$1DDC >   ;05
    sprite_part2 < #08, #00, #10, #$1DDD >   ;06
    sprite_part2 < #00, #08, #00, #$1DDC >   ;07
  ] >
]

sprite_group2_13C608 [
  sprite_group2 < #08, #00, #08, #00, #50, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #08, [
    sprite_part2 < #00, #08, #40, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #40, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #48, #$1DCA >   ;02
    sprite_part2 < #08, #00, #48, #$1DCB >   ;03
    sprite_part2 < #00, #08, #30, #$1DDE >   ;04
    sprite_part2 < #08, #00, #20, #$1DDC >   ;05
    sprite_part2 < #00, #08, #10, #$1DDD >   ;06
    sprite_part2 < #08, #00, #00, #$1DDE >   ;07
  ] >
]

sprite_group2_13C641 [
  sprite_group2 < #08, #00, #08, #00, #38, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #05, [
    sprite_part2 < #00, #08, #30, #$1DC8 >   ;00
    sprite_part2 < #08, #00, #30, #$1DC9 >   ;01
    sprite_part2 < #00, #08, #00, #$1DDE >   ;02
    sprite_part2 < #08, #00, #20, #$1DDD >   ;03
    sprite_part2 < #00, #08, #18, #$1DDC >   ;04
  ] >
]

sprite_group2_13C66B [
  sprite_group2 < #08, #00, #08, #00, #28, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #03, [
    sprite_part2 < #08, #00, #18, #$1DDD >   ;00
    sprite_part2 < #08, #00, #00, #$1DDC >   ;01
    sprite_part2 < #00, #08, #10, #$1DDE >   ;02
  ] >
]

sprite_group2_13C68B [
  sprite_group2 < #10, #00, #10, #00, #08, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #04, [
    sprite_part2 < #00, #18, #00, #$1DCC >   ;00
    sprite_part2 < #08, #10, #00, #$1DCD >   ;01
    sprite_part2 < #10, #08, #00, #$1DCE >   ;02
    sprite_part2 < #18, #00, #00, #$1DCF >   ;03
  ] >
]

sprite_group2_13C6B0 [
  sprite_group2 < #10, #00, #10, #00, #10, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #08, [
    sprite_part2 < #00, #18, #00, #$1DCC >   ;00
    sprite_part2 < #08, #10, #00, #$1DCD >   ;01
    sprite_part2 < #10, #08, #00, #$1DCE >   ;02
    sprite_part2 < #18, #00, #00, #$1DCF >   ;03
    sprite_part2 < #00, #18, #08, #$1DD0 >   ;04
    sprite_part2 < #08, #10, #08, #$1DD1 >   ;05
    sprite_part2 < #10, #08, #08, #$1DD2 >   ;06
    sprite_part2 < #18, #00, #08, #$1DD3 >   ;07
  ] >
]

sprite_group2_13C6E9 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #0C, [
    sprite_part2 < #00, #18, #00, #$1DCC >   ;00
    sprite_part2 < #08, #10, #00, #$1DCD >   ;01
    sprite_part2 < #10, #08, #00, #$1DCE >   ;02
    sprite_part2 < #18, #00, #00, #$1DCF >   ;03
    sprite_part2 < #00, #18, #08, #$1DD0 >   ;04
    sprite_part2 < #08, #10, #08, #$1DD1 >   ;05
    sprite_part2 < #10, #08, #08, #$1DD2 >   ;06
    sprite_part2 < #18, #00, #08, #$1DD3 >   ;07
    sprite_part2 < #00, #18, #10, #$1DD4 >   ;08
    sprite_part2 < #08, #10, #10, #$1DD5 >   ;09
    sprite_part2 < #10, #08, #10, #$1DD6 >   ;0A
    sprite_part2 < #18, #00, #10, #$1DD7 >   ;0B
  ] >
]

sprite_group2_13C736 [
  sprite_group2 < #10, #00, #10, #00, #20, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #10, [
    sprite_part2 < #00, #18, #00, #$1DCC >   ;00
    sprite_part2 < #08, #10, #00, #$1DCD >   ;01
    sprite_part2 < #10, #08, #00, #$1DCE >   ;02
    sprite_part2 < #18, #00, #00, #$1DCF >   ;03
    sprite_part2 < #00, #18, #08, #$1DD0 >   ;04
    sprite_part2 < #08, #10, #08, #$1DD1 >   ;05
    sprite_part2 < #10, #08, #08, #$1DD2 >   ;06
    sprite_part2 < #18, #00, #08, #$1DD3 >   ;07
    sprite_part2 < #00, #18, #10, #$1DD4 >   ;08
    sprite_part2 < #08, #10, #10, #$1DD5 >   ;09
    sprite_part2 < #10, #08, #10, #$1DD6 >   ;0A
    sprite_part2 < #18, #00, #10, #$1DD7 >   ;0B
    sprite_part2 < #00, #18, #18, #$1DD8 >   ;0C
    sprite_part2 < #08, #10, #18, #$1DD9 >   ;0D
    sprite_part2 < #10, #08, #18, #$1DDA >   ;0E
    sprite_part2 < #18, #00, #18, #$1DDB >   ;0F
  ] >
]

sprite_group2_13C797 [
  sprite_group2 < #18, #00, #18, #00, #98, #00, #00, #00, #F8, #F0, #01, #01, #F0, #04, #20, #10, #30, [
    sprite_part2 < #08, #20, #00, #$1DDF >   ;00
    sprite_part2 < #20, #08, #00, #$5DDF >   ;01
    sprite_part2 < #10, #18, #00, #$1DE0 >   ;02
    sprite_part2 < #18, #10, #00, #$5DE0 >   ;03
    sprite_part2 < #08, #20, #08, #$1DE1 >   ;04
    sprite_part2 < #20, #08, #08, #$5DE1 >   ;05
    sprite_part2 < #10, #18, #08, #$1DE2 >   ;06
    sprite_part2 < #18, #10, #08, #$5DE2 >   ;07
    sprite_part2 < #08, #20, #10, #$1DE3 >   ;08
    sprite_part2 < #20, #08, #10, #$5DE3 >   ;09
    sprite_part2 < #10, #18, #10, #$1DE4 >   ;0A
    sprite_part2 < #18, #10, #10, #$5DE4 >   ;0B
    sprite_part2 < #00, #28, #18, #$1DE5 >   ;0C
    sprite_part2 < #28, #00, #18, #$5DE5 >   ;0D
    sprite_part2 < #08, #20, #18, #$1DE6 >   ;0E
    sprite_part2 < #20, #08, #18, #$5DE6 >   ;0F
    sprite_part2 < #10, #18, #18, #$1DE7 >   ;10
    sprite_part2 < #18, #10, #18, #$5DE7 >   ;11
    sprite_part2 < #00, #28, #20, #$1DE8 >   ;12
    sprite_part2 < #28, #00, #20, #$5DE8 >   ;13
    sprite_part2 < #08, #20, #20, #$1DE9 >   ;14
    sprite_part2 < #20, #08, #20, #$5DE9 >   ;15
    sprite_part2 < #10, #18, #20, #$1DEA >   ;16
    sprite_part2 < #18, #10, #20, #$5DEA >   ;17
    sprite_part2 < #00, #28, #28, #$1DEB >   ;18
    sprite_part2 < #28, #00, #28, #$5DEB >   ;19
    sprite_part2 < #08, #20, #28, #$1DEC >   ;1A
    sprite_part2 < #20, #08, #28, #$5DEC >   ;1B
    sprite_part2 < #10, #18, #28, #$1DED >   ;1C
    sprite_part2 < #18, #10, #28, #$5DED >   ;1D
    sprite_part2 < #00, #28, #30, #$1DEE >   ;1E
    sprite_part2 < #28, #00, #30, #$5DEE >   ;1F
    sprite_part2 < #08, #20, #30, #$1DEF >   ;20
    sprite_part2 < #20, #08, #30, #$5DEF >   ;21
    sprite_part2 < #10, #18, #30, #$1DF0 >   ;22
    sprite_part2 < #18, #10, #30, #$5DF0 >   ;23
    sprite_part2 < #00, #28, #38, #$1DF1 >   ;24
    sprite_part2 < #28, #00, #38, #$5DF1 >   ;25
    sprite_part2 < #08, #20, #38, #$1DF2 >   ;26
    sprite_part2 < #20, #08, #38, #$5DF2 >   ;27
    sprite_part2 < #10, #18, #38, #$5DF3 >   ;28
    sprite_part2 < #18, #10, #38, #$1DF3 >   ;29
    sprite_part2 < #00, #28, #40, #$1DF4 >   ;2A
    sprite_part2 < #28, #00, #40, #$5DF4 >   ;2B
    sprite_part2 < #08, #20, #40, #$1DF5 >   ;2C
    sprite_part2 < #20, #08, #40, #$5DF5 >   ;2D
    sprite_part2 < #10, #18, #40, #$1DF6 >   ;2E
    sprite_part2 < #18, #10, #40, #$5DF6 >   ;2F
  ] >
]

sprite_group2_13C898 [
  sprite_group2 < #18, #00, #18, #00, #98, #00, #00, #00, #F8, #F0, #01, #01, #F0, #A0, #20, #10, #30, [
    sprite_part2 < #08, #20, #00, #$1DDF >   ;00
    sprite_part2 < #20, #08, #00, #$5DDF >   ;01
    sprite_part2 < #10, #18, #00, #$1DE0 >   ;02
    sprite_part2 < #18, #10, #00, #$5DE0 >   ;03
    sprite_part2 < #08, #20, #08, #$1DE1 >   ;04
    sprite_part2 < #20, #08, #08, #$5DE1 >   ;05
    sprite_part2 < #10, #18, #08, #$1DE2 >   ;06
    sprite_part2 < #18, #10, #08, #$5DE2 >   ;07
    sprite_part2 < #08, #20, #10, #$1DE3 >   ;08
    sprite_part2 < #20, #08, #10, #$5DE3 >   ;09
    sprite_part2 < #10, #18, #10, #$1DE4 >   ;0A
    sprite_part2 < #18, #10, #10, #$5DE4 >   ;0B
    sprite_part2 < #00, #28, #18, #$1DE5 >   ;0C
    sprite_part2 < #28, #00, #18, #$5DE5 >   ;0D
    sprite_part2 < #08, #20, #18, #$1DE6 >   ;0E
    sprite_part2 < #20, #08, #18, #$5DE6 >   ;0F
    sprite_part2 < #10, #18, #18, #$1DE7 >   ;10
    sprite_part2 < #18, #10, #18, #$5DE7 >   ;11
    sprite_part2 < #00, #28, #20, #$1DE8 >   ;12
    sprite_part2 < #28, #00, #20, #$5DE8 >   ;13
    sprite_part2 < #08, #20, #20, #$1DE9 >   ;14
    sprite_part2 < #20, #08, #20, #$5DE9 >   ;15
    sprite_part2 < #10, #18, #20, #$1DEA >   ;16
    sprite_part2 < #18, #10, #20, #$5DEA >   ;17
    sprite_part2 < #00, #28, #28, #$1DEB >   ;18
    sprite_part2 < #28, #00, #28, #$5DEB >   ;19
    sprite_part2 < #08, #20, #28, #$1DEC >   ;1A
    sprite_part2 < #20, #08, #28, #$5DEC >   ;1B
    sprite_part2 < #10, #18, #28, #$1DED >   ;1C
    sprite_part2 < #18, #10, #28, #$5DED >   ;1D
    sprite_part2 < #00, #28, #30, #$1DEE >   ;1E
    sprite_part2 < #28, #00, #30, #$5DEE >   ;1F
    sprite_part2 < #08, #20, #30, #$1DEF >   ;20
    sprite_part2 < #20, #08, #30, #$5DEF >   ;21
    sprite_part2 < #10, #18, #30, #$1DF0 >   ;22
    sprite_part2 < #18, #10, #30, #$5DF0 >   ;23
    sprite_part2 < #00, #28, #38, #$1DF1 >   ;24
    sprite_part2 < #28, #00, #38, #$5DF1 >   ;25
    sprite_part2 < #08, #20, #38, #$1DF2 >   ;26
    sprite_part2 < #20, #08, #38, #$5DF2 >   ;27
    sprite_part2 < #10, #18, #38, #$5DF3 >   ;28
    sprite_part2 < #18, #10, #38, #$1DF3 >   ;29
    sprite_part2 < #00, #28, #40, #$1DF4 >   ;2A
    sprite_part2 < #28, #00, #40, #$5DF4 >   ;2B
    sprite_part2 < #08, #20, #40, #$1DF5 >   ;2C
    sprite_part2 < #20, #08, #40, #$5DF5 >   ;2D
    sprite_part2 < #10, #18, #40, #$1DF6 >   ;2E
    sprite_part2 < #18, #10, #40, #$5DF6 >   ;2F
  ] >   ;00
  sprite_end2 <  >   ;01
]