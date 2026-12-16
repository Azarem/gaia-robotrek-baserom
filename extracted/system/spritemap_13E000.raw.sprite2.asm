---------------------------------------------

spritemap_13E000 [
  &sprite_set2_13E008   ;00
  &sprite_set2_13E032   ;01
  &sprite_set2_13E06C   ;02
  &sprite_group2_13E0AE   ;03
]

sprite_set2_13E008 [
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E0AE >   ;00
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E0D3 >   ;01
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E120 >   ;02
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E181 >   ;03
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E1E2 >   ;04
]

sprite_set2_13E032 [
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13E0AE >   ;00
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13E0D3 >   ;01
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13E120 >   ;02
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E512 >   ;03
  sprite_set2 < #$0002, #$0000, #$0000, &sprite_group2_13E5C3 >   ;04
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13E688 >   ;05
  sprite_set2 < #$0001, #$0000, #$0000, &sprite_group2_13E725 >   ;06
]

sprite_set2_13E06C [
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E22F >   ;00
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E24A >   ;01
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E26F >   ;02
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E2D0 >   ;03
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E359 >   ;04
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E414 >   ;05
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E4A7 >   ;06
  sprite_set2 < #$0003, #$0000, #$0000, &sprite_group2_13E7AE >   ;07
]

sprite_group2_13E0AE [
  sprite_group2 < #08, #00, #08, #00, #10, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part2 < #00, #08, #00, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #00, #$5DC0 >   ;01
    sprite_part2 < #08, #00, #08, #$DDC0 >   ;02
    sprite_part2 < #00, #08, #08, #$9DC0 >   ;03
  ] >
]

sprite_group2_13E0D3 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #08, #00, #F8, #F0, #01, #01, #F4, #F0, #17, #10, #0C, [
    sprite_part2 < #08, #10, #08, #$1DC3 >   ;00
    sprite_part2 < #10, #08, #08, #$5DC3 >   ;01
    sprite_part2 < #10, #08, #10, #$DDC3 >   ;02
    sprite_part2 < #08, #10, #10, #$9DC3 >   ;03
    sprite_part2 < #08, #10, #00, #$1DC1 >   ;04
    sprite_part2 < #10, #08, #00, #$5DC1 >   ;05
    sprite_part2 < #10, #08, #18, #$DDC1 >   ;06
    sprite_part2 < #08, #10, #18, #$9DC1 >   ;07
    sprite_part2 < #00, #18, #08, #$1DC2 >   ;08
    sprite_part2 < #00, #18, #10, #$9DC2 >   ;09
    sprite_part2 < #18, #00, #10, #$DDC2 >   ;0A
    sprite_part2 < #18, #00, #08, #$5DC2 >   ;0B
  ] >
]

sprite_group2_13E120 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #08, #00, #F8, #F0, #01, #01, #F1, #F0, #1D, #10, #10, [
    sprite_part2 < #08, #10, #08, #$1DC7 >   ;00
    sprite_part2 < #10, #08, #08, #$5DC7 >   ;01
    sprite_part2 < #10, #08, #10, #$DDC7 >   ;02
    sprite_part2 < #08, #10, #10, #$9DC7 >   ;03
    sprite_part2 < #08, #10, #00, #$1DC5 >   ;04
    sprite_part2 < #10, #08, #00, #$5DC5 >   ;05
    sprite_part2 < #10, #08, #18, #$DDC5 >   ;06
    sprite_part2 < #08, #10, #18, #$9DC5 >   ;07
    sprite_part2 < #00, #18, #00, #$1DC4 >   ;08
    sprite_part2 < #18, #00, #00, #$5DC4 >   ;09
    sprite_part2 < #18, #00, #18, #$DDC4 >   ;0A
    sprite_part2 < #00, #18, #18, #$9DC4 >   ;0B
    sprite_part2 < #00, #18, #08, #$1DC6 >   ;0C
    sprite_part2 < #00, #18, #10, #$9DC6 >   ;0D
    sprite_part2 < #18, #00, #10, #$DDC6 >   ;0E
    sprite_part2 < #18, #00, #08, #$5DC6 >   ;0F
  ] >
]

sprite_group2_13E181 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #08, #00, #F8, #F0, #01, #01, #F0, #F0, #1F, #10, #10, [
    sprite_part2 < #08, #10, #08, #$1DCB >   ;00
    sprite_part2 < #10, #08, #08, #$5DCB >   ;01
    sprite_part2 < #10, #08, #10, #$DDCB >   ;02
    sprite_part2 < #08, #10, #10, #$9DCB >   ;03
    sprite_part2 < #08, #10, #00, #$1DC9 >   ;04
    sprite_part2 < #10, #08, #00, #$5DC9 >   ;05
    sprite_part2 < #10, #08, #18, #$DDC9 >   ;06
    sprite_part2 < #08, #10, #18, #$9DC9 >   ;07
    sprite_part2 < #00, #18, #00, #$1DC8 >   ;08
    sprite_part2 < #18, #00, #00, #$5DC8 >   ;09
    sprite_part2 < #18, #00, #18, #$DDC8 >   ;0A
    sprite_part2 < #00, #18, #18, #$9DC8 >   ;0B
    sprite_part2 < #00, #18, #08, #$1DCA >   ;0C
    sprite_part2 < #00, #18, #10, #$9DCA >   ;0D
    sprite_part2 < #18, #00, #10, #$DDCA >   ;0E
    sprite_part2 < #18, #00, #08, #$5DCA >   ;0F
  ] >
]

sprite_group2_13E1E2 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #08, #00, #F8, #F0, #01, #01, #F0, #F0, #1F, #10, #0C, [
    sprite_part2 < #08, #10, #00, #$1DCD >   ;00
    sprite_part2 < #10, #08, #00, #$5DCD >   ;01
    sprite_part2 < #10, #08, #18, #$DDCD >   ;02
    sprite_part2 < #08, #10, #18, #$9DCD >   ;03
    sprite_part2 < #00, #18, #00, #$1DCC >   ;04
    sprite_part2 < #18, #00, #00, #$5DCC >   ;05
    sprite_part2 < #18, #00, #18, #$DDCC >   ;06
    sprite_part2 < #00, #18, #18, #$9DCC >   ;07
    sprite_part2 < #00, #18, #08, #$1DCE >   ;08
    sprite_part2 < #00, #18, #10, #$9DCE >   ;09
    sprite_part2 < #18, #00, #10, #$DDCE >   ;0A
    sprite_part2 < #18, #00, #08, #$5DCE >   ;0B
  ] >
]

sprite_group2_13E22F [
  sprite_group2 < #08, #00, #08, #00, #08, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part2 < #00, #08, #00, #$1DC0 >   ;00
    sprite_part2 < #08, #00, #00, #$5DC0 >   ;01
  ] >
]

sprite_group2_13E24A [
  sprite_group2 < #08, #00, #08, #00, #10, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part2 < #00, #08, #08, #$1DE3 >   ;00
    sprite_part2 < #08, #00, #08, #$5DE3 >   ;01
    sprite_part2 < #00, #08, #00, #$1DC0 >   ;02
    sprite_part2 < #08, #00, #00, #$5DC0 >   ;03
  ] >
]

sprite_group2_13E26F [
  sprite_group2 < #10, #00, #10, #00, #28, #00, #00, #00, #F8, #F0, #01, #01, #F3, #F0, #19, #10, #10, [
    sprite_part2 < #08, #10, #10, #$9DC3 >   ;00
    sprite_part2 < #10, #08, #10, #$DDC3 >   ;01
    sprite_part2 < #00, #18, #10, #$9DC2 >   ;02
    sprite_part2 < #18, #00, #10, #$DDC2 >   ;03
    sprite_part2 < #08, #10, #18, #$1DD7 >   ;04
    sprite_part2 < #10, #08, #18, #$5DD7 >   ;05
    sprite_part2 < #00, #18, #20, #$1DD8 >   ;06
    sprite_part2 < #18, #00, #20, #$5DD8 >   ;07
    sprite_part2 < #08, #10, #20, #$1DD9 >   ;08
    sprite_part2 < #10, #08, #20, #$5DD9 >   ;09
    sprite_part2 < #00, #18, #08, #$1DC2 >   ;0A
    sprite_part2 < #18, #00, #08, #$5DC2 >   ;0B
    sprite_part2 < #08, #10, #08, #$1DC3 >   ;0C
    sprite_part2 < #10, #08, #08, #$5DC3 >   ;0D
    sprite_part2 < #08, #10, #00, #$1DC1 >   ;0E
    sprite_part2 < #10, #08, #00, #$5DC1 >   ;0F
  ] >
]

sprite_group2_13E2D0 [
  sprite_group2 < #10, #00, #10, #00, #30, #00, #00, #00, #F8, #F0, #01, #01, #F1, #F0, #1E, #10, #18, [
    sprite_part2 < #08, #10, #18, #$1DE4 >   ;00
    sprite_part2 < #10, #08, #18, #$5DE4 >   ;01
    sprite_part2 < #08, #10, #10, #$9DC7 >   ;02
    sprite_part2 < #10, #08, #10, #$DDC7 >   ;03
    sprite_part2 < #00, #18, #10, #$9DC6 >   ;04
    sprite_part2 < #18, #00, #10, #$DDC6 >   ;05
    sprite_part2 < #00, #18, #18, #$9DC4 >   ;06
    sprite_part2 < #18, #00, #18, #$DDC4 >   ;07
    sprite_part2 < #00, #18, #28, #$1DE1 >   ;08
    sprite_part2 < #18, #00, #28, #$5DE1 >   ;09
    sprite_part2 < #08, #10, #28, #$1DE2 >   ;0A
    sprite_part2 < #10, #08, #28, #$5DE2 >   ;0B
    sprite_part2 < #08, #10, #20, #$1DE0 >   ;0C
    sprite_part2 < #10, #08, #20, #$5DE0 >   ;0D
    sprite_part2 < #00, #18, #20, #$1DDF >   ;0E
    sprite_part2 < #18, #00, #20, #$5DDF >   ;0F
    sprite_part2 < #08, #10, #08, #$1DC7 >   ;10
    sprite_part2 < #10, #08, #08, #$5DC7 >   ;11
    sprite_part2 < #00, #18, #08, #$1DC6 >   ;12
    sprite_part2 < #18, #00, #08, #$5DC6 >   ;13
    sprite_part2 < #08, #10, #00, #$1DC5 >   ;14
    sprite_part2 < #10, #08, #00, #$5DC5 >   ;15
    sprite_part2 < #00, #18, #00, #$1DC4 >   ;16
    sprite_part2 < #18, #00, #00, #$5DC4 >   ;17
  ] >
]

sprite_group2_13E359 [
  sprite_group2 < #18, #00, #18, #00, #38, #00, #00, #00, #F8, #F0, #01, #01, #F1, #F0, #1E, #10, #22, [
    sprite_part2 < #08, #20, #20, #$1DDA >   ;00
    sprite_part2 < #20, #08, #20, #$5DDA >   ;01
    sprite_part2 < #10, #18, #20, #$1DDB >   ;02
    sprite_part2 < #18, #10, #20, #$5DDB >   ;03
    sprite_part2 < #10, #18, #18, #$1DD6 >   ;04
    sprite_part2 < #18, #10, #18, #$5DD6 >   ;05
    sprite_part2 < #08, #20, #18, #$9DC5 >   ;06
    sprite_part2 < #20, #08, #18, #$DDC5 >   ;07
    sprite_part2 < #00, #28, #18, #$9DC4 >   ;08
    sprite_part2 < #28, #00, #18, #$DDC4 >   ;09
    sprite_part2 < #00, #28, #10, #$9DC6 >   ;0A
    sprite_part2 < #28, #00, #10, #$DDC6 >   ;0B
    sprite_part2 < #08, #20, #10, #$9DC7 >   ;0C
    sprite_part2 < #20, #08, #10, #$DDC7 >   ;0D
    sprite_part2 < #10, #18, #10, #$9DD5 >   ;0E
    sprite_part2 < #18, #10, #10, #$DDD5 >   ;0F
    sprite_part2 < #00, #28, #08, #$1DC6 >   ;10
    sprite_part2 < #28, #00, #08, #$5DC6 >   ;11
    sprite_part2 < #08, #20, #08, #$1DC7 >   ;12
    sprite_part2 < #20, #08, #08, #$5DC7 >   ;13
    sprite_part2 < #08, #20, #00, #$1DC5 >   ;14
    sprite_part2 < #20, #08, #00, #$5DC5 >   ;15
    sprite_part2 < #00, #28, #00, #$1DC4 >   ;16
    sprite_part2 < #28, #00, #00, #$5DC4 >   ;17
    sprite_part2 < #10, #18, #00, #$1DD4 >   ;18
    sprite_part2 < #18, #10, #00, #$5DD4 >   ;19
    sprite_part2 < #18, #10, #08, #$5DD5 >   ;1A
    sprite_part2 < #10, #18, #08, #$1DD5 >   ;1B
    sprite_part2 < #10, #18, #28, #$1DDC >   ;1C
    sprite_part2 < #18, #10, #28, #$5DDC >   ;1D
    sprite_part2 < #08, #20, #30, #$1DDD >   ;1E
    sprite_part2 < #20, #08, #30, #$5DDD >   ;1F
    sprite_part2 < #10, #18, #30, #$1DDE >   ;20
    sprite_part2 < #18, #10, #30, #$5DDE >   ;21
  ] >
]

sprite_group2_13E414 [
  sprite_group2 < #18, #00, #18, #00, #38, #00, #00, #00, #F8, #F0, #01, #01, #F1, #F0, #1E, #10, #1A, [
    sprite_part2 < #10, #18, #20, #$1DE4 >   ;00
    sprite_part2 < #18, #10, #20, #$5DE4 >   ;01
    sprite_part2 < #10, #18, #00, #$1DC9 >   ;02
    sprite_part2 < #18, #10, #00, #$5DC9 >   ;03
    sprite_part2 < #10, #18, #18, #$9DC9 >   ;04
    sprite_part2 < #18, #10, #18, #$DDC9 >   ;05
    sprite_part2 < #18, #10, #28, #$5DE4 >   ;06
    sprite_part2 < #00, #28, #00, #$1DC8 >   ;07
    sprite_part2 < #08, #20, #00, #$1DC9 >   ;08
    sprite_part2 < #20, #08, #00, #$5DC9 >   ;09
    sprite_part2 < #20, #08, #18, #$DDC9 >   ;0A
    sprite_part2 < #08, #20, #18, #$9DC9 >   ;0B
    sprite_part2 < #00, #28, #18, #$9DC8 >   ;0C
    sprite_part2 < #28, #00, #18, #$DDC8 >   ;0D
    sprite_part2 < #00, #28, #08, #$1DCA >   ;0E
    sprite_part2 < #00, #28, #10, #$9DCA >   ;0F
    sprite_part2 < #28, #00, #08, #$5DCA >   ;10
    sprite_part2 < #28, #00, #10, #$DDCA >   ;11
    sprite_part2 < #28, #00, #00, #$5DC8 >   ;12
    sprite_part2 < #08, #20, #08, #$1DCB >   ;13
    sprite_part2 < #20, #08, #08, #$5DCB >   ;14
    sprite_part2 < #20, #08, #10, #$DDCB >   ;15
    sprite_part2 < #08, #20, #10, #$9DCB >   ;16
    sprite_part2 < #10, #18, #30, #$1DE7 >   ;17
    sprite_part2 < #18, #10, #30, #$5DE7 >   ;18
    sprite_part2 < #10, #18, #28, #$1DE4 >   ;19
  ] >
]

sprite_group2_13E4A7 [
  sprite_group2 < #18, #00, #18, #00, #38, #00, #00, #00, #F8, #F0, #01, #01, #F3, #F0, #19, #10, #12, [
    sprite_part2 < #10, #18, #00, #$1DCD >   ;00
    sprite_part2 < #18, #10, #00, #$5DCD >   ;01
    sprite_part2 < #10, #18, #18, #$9DCD >   ;02
    sprite_part2 < #18, #10, #18, #$DDCD >   ;03
    sprite_part2 < #10, #18, #20, #$1DE7 >   ;04
    sprite_part2 < #18, #10, #20, #$5DE7 >   ;05
    sprite_part2 < #00, #28, #00, #$1DCC >   ;06
    sprite_part2 < #28, #00, #00, #$5DCC >   ;07
    sprite_part2 < #28, #00, #18, #$DDCC >   ;08
    sprite_part2 < #00, #28, #18, #$9DCC >   ;09
    sprite_part2 < #08, #20, #00, #$1DCD >   ;0A
    sprite_part2 < #20, #08, #00, #$5DCD >   ;0B
    sprite_part2 < #20, #08, #18, #$DDCD >   ;0C
    sprite_part2 < #08, #20, #18, #$9DCD >   ;0D
    sprite_part2 < #00, #28, #08, #$1DCE >   ;0E
    sprite_part2 < #00, #28, #10, #$9DCE >   ;0F
    sprite_part2 < #28, #00, #10, #$DDCE >   ;10
    sprite_part2 < #28, #00, #08, #$5DCE >   ;11
  ] >
]

sprite_group2_13E512 [
  sprite_group2 < #18, #00, #18, #00, #20, #00, #10, #00, #F8, #F0, #01, #01, #EB, #F0, #29, #10, #20, [
    sprite_part2 < #10, #18, #08, #$1DD3 >   ;00
    sprite_part2 < #18, #10, #08, #$5DD3 >   ;01
    sprite_part2 < #18, #10, #20, #$DDD3 >   ;02
    sprite_part2 < #10, #18, #20, #$9DD3 >   ;03
    sprite_part2 < #10, #18, #00, #$1DD2 >   ;04
    sprite_part2 < #18, #10, #00, #$5DD2 >   ;05
    sprite_part2 < #18, #10, #28, #$DDD2 >   ;06
    sprite_part2 < #10, #18, #28, #$9DD2 >   ;07
    sprite_part2 < #10, #18, #10, #$1DCF >   ;08
    sprite_part2 < #18, #10, #10, #$1DCF >   ;09
    sprite_part2 < #18, #10, #18, #$1DCF >   ;0A
    sprite_part2 < #10, #18, #18, #$1DCF >   ;0B
    sprite_part2 < #08, #20, #10, #$1DE6 >   ;0C
    sprite_part2 < #08, #20, #18, #$9DE6 >   ;0D
    sprite_part2 < #20, #08, #18, #$DDE6 >   ;0E
    sprite_part2 < #20, #08, #10, #$5DE6 >   ;0F
    sprite_part2 < #00, #28, #10, #$1DE5 >   ;10
    sprite_part2 < #00, #28, #18, #$9DE5 >   ;11
    sprite_part2 < #28, #00, #10, #$5DE5 >   ;12
    sprite_part2 < #28, #00, #18, #$DDE5 >   ;13
    sprite_part2 < #08, #20, #08, #$1DC3 >   ;14
    sprite_part2 < #20, #08, #08, #$5DC3 >   ;15
    sprite_part2 < #20, #08, #20, #$DDC3 >   ;16
    sprite_part2 < #08, #20, #20, #$9DC3 >   ;17
    sprite_part2 < #00, #28, #20, #$9DC2 >   ;18
    sprite_part2 < #00, #28, #08, #$1DC2 >   ;19
    sprite_part2 < #28, #00, #08, #$5DC2 >   ;1A
    sprite_part2 < #28, #00, #20, #$DDC2 >   ;1B
    sprite_part2 < #08, #20, #28, #$9DC1 >   ;1C
    sprite_part2 < #20, #08, #28, #$DDC1 >   ;1D
    sprite_part2 < #20, #08, #00, #$5DC1 >   ;1E
    sprite_part2 < #08, #20, #00, #$1DC1 >   ;1F
  ] >
]

sprite_group2_13E5C3 [
  sprite_group2 < #18, #00, #18, #00, #20, #00, #10, #00, #F8, #F0, #01, #01, #E8, #F0, #2F, #10, #24, [
    sprite_part2 < #10, #18, #10, #$1DCF >   ;00
    sprite_part2 < #18, #10, #10, #$1DCF >   ;01
    sprite_part2 < #18, #10, #18, #$1DCF >   ;02
    sprite_part2 < #10, #18, #18, #$9DCF >   ;03
    sprite_part2 < #10, #18, #08, #$1DD5 >   ;04
    sprite_part2 < #18, #10, #08, #$5DD5 >   ;05
    sprite_part2 < #18, #10, #20, #$DDD5 >   ;06
    sprite_part2 < #10, #18, #20, #$9DD5 >   ;07
    sprite_part2 < #10, #18, #00, #$1DD4 >   ;08
    sprite_part2 < #18, #10, #00, #$5DD4 >   ;09
    sprite_part2 < #18, #10, #28, #$DDD4 >   ;0A
    sprite_part2 < #10, #18, #28, #$9DD4 >   ;0B
    sprite_part2 < #08, #20, #10, #$1DD1 >   ;0C
    sprite_part2 < #08, #20, #18, #$9DD1 >   ;0D
    sprite_part2 < #20, #08, #10, #$5DD1 >   ;0E
    sprite_part2 < #20, #08, #18, #$DDD1 >   ;0F
    sprite_part2 < #00, #28, #10, #$1DD0 >   ;10
    sprite_part2 < #00, #28, #18, #$9DD0 >   ;11
    sprite_part2 < #28, #00, #18, #$DDD0 >   ;12
    sprite_part2 < #28, #00, #10, #$5DD0 >   ;13
    sprite_part2 < #08, #20, #08, #$1DC7 >   ;14
    sprite_part2 < #20, #08, #08, #$5DC7 >   ;15
    sprite_part2 < #20, #08, #20, #$DDC7 >   ;16
    sprite_part2 < #08, #20, #20, #$9DC7 >   ;17
    sprite_part2 < #00, #28, #08, #$1DC6 >   ;18
    sprite_part2 < #00, #28, #20, #$9DC6 >   ;19
    sprite_part2 < #28, #00, #20, #$DDC6 >   ;1A
    sprite_part2 < #28, #00, #08, #$5DC6 >   ;1B
    sprite_part2 < #08, #20, #00, #$1DC5 >   ;1C
    sprite_part2 < #20, #08, #00, #$5DC5 >   ;1D
    sprite_part2 < #20, #08, #28, #$DDC5 >   ;1E
    sprite_part2 < #08, #20, #28, #$9DC5 >   ;1F
    sprite_part2 < #00, #28, #00, #$1DC4 >   ;20
    sprite_part2 < #28, #00, #00, #$5DC4 >   ;21
    sprite_part2 < #28, #00, #28, #$DDC4 >   ;22
    sprite_part2 < #00, #28, #28, #$9DC4 >   ;23
  ] >
]

sprite_group2_13E688 [
  sprite_group2 < #18, #00, #18, #00, #20, #00, #10, #00, #F8, #F0, #01, #01, #E9, #F0, #2E, #10, #1C, [
    sprite_part2 < #10, #18, #00, #$1DC9 >   ;00
    sprite_part2 < #18, #10, #00, #$5DC9 >   ;01
    sprite_part2 < #18, #10, #28, #$DDC9 >   ;02
    sprite_part2 < #10, #18, #28, #$9DC9 >   ;03
    sprite_part2 < #00, #28, #10, #$1DCA >   ;04
    sprite_part2 < #00, #28, #18, #$9DCA >   ;05
    sprite_part2 < #28, #00, #10, #$5DCA >   ;06
    sprite_part2 < #28, #00, #18, #$DDCA >   ;07
    sprite_part2 < #00, #28, #00, #$1DC8 >   ;08
    sprite_part2 < #28, #00, #00, #$5DC8 >   ;09
    sprite_part2 < #28, #00, #28, #$DDC8 >   ;0A
    sprite_part2 < #00, #28, #28, #$9DC8 >   ;0B
    sprite_part2 < #08, #20, #00, #$1DC9 >   ;0C
    sprite_part2 < #20, #08, #00, #$5DC9 >   ;0D
    sprite_part2 < #20, #08, #28, #$DDC9 >   ;0E
    sprite_part2 < #08, #20, #28, #$9DC9 >   ;0F
    sprite_part2 < #00, #28, #08, #$1DCA >   ;10
    sprite_part2 < #00, #28, #20, #$9DCA >   ;11
    sprite_part2 < #28, #00, #20, #$DDCA >   ;12
    sprite_part2 < #28, #00, #08, #$5DCA >   ;13
    sprite_part2 < #08, #20, #08, #$1DCB >   ;14
    sprite_part2 < #08, #20, #20, #$9DCB >   ;15
    sprite_part2 < #20, #08, #20, #$DDCB >   ;16
    sprite_part2 < #20, #08, #08, #$5DCB >   ;17
    sprite_part2 < #10, #18, #10, #$1DCB >   ;18
    sprite_part2 < #18, #10, #10, #$5DCB >   ;19
    sprite_part2 < #18, #10, #18, #$DDCB >   ;1A
    sprite_part2 < #10, #18, #18, #$9DCB >   ;1B
  ] >
]

sprite_group2_13E725 [
  sprite_group2 < #18, #00, #18, #00, #20, #00, #10, #00, #F8, #F0, #01, #01, #E8, #F0, #2F, #10, #18, [
    sprite_part2 < #10, #18, #00, #$1DCD >   ;00
    sprite_part2 < #18, #10, #00, #$5DCD >   ;01
    sprite_part2 < #18, #10, #28, #$DDCD >   ;02
    sprite_part2 < #10, #18, #28, #$9DCD >   ;03
    sprite_part2 < #00, #28, #10, #$1DCE >   ;04
    sprite_part2 < #00, #28, #18, #$9DCE >   ;05
    sprite_part2 < #28, #00, #10, #$5DCE >   ;06
    sprite_part2 < #28, #00, #18, #$DDCE >   ;07
    sprite_part2 < #08, #20, #08, #$1DCC >   ;08
    sprite_part2 < #20, #08, #08, #$5DCC >   ;09
    sprite_part2 < #20, #08, #20, #$DDCC >   ;0A
    sprite_part2 < #08, #20, #20, #$9DCC >   ;0B
    sprite_part2 < #00, #28, #08, #$1DCE >   ;0C
    sprite_part2 < #00, #28, #20, #$9DCE >   ;0D
    sprite_part2 < #28, #00, #08, #$5DCE >   ;0E
    sprite_part2 < #28, #00, #20, #$DDCE >   ;0F
    sprite_part2 < #08, #20, #00, #$1DCD >   ;10
    sprite_part2 < #20, #08, #00, #$5DCD >   ;11
    sprite_part2 < #20, #08, #28, #$DDCD >   ;12
    sprite_part2 < #08, #20, #28, #$9DCD >   ;13
    sprite_part2 < #00, #28, #00, #$1DCC >   ;14
    sprite_part2 < #28, #00, #00, #$5DCC >   ;15
    sprite_part2 < #28, #00, #28, #$DDCC >   ;16
    sprite_part2 < #00, #28, #28, #$9DCC >   ;17
  ] >
]

sprite_group2_13E7AE [
  sprite_group2 < #40, #00, #C8, #FF, #60, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #01, [
    sprite_part2 < #00, #00, #00, #$1D00 >   ;00
    sprite_end2 <  >   ;01
  ] >
]