---------------------------------------------

spritemap_13F000 [
  &sprite_set2_13F008   ;00
  &sprite_set2_13F02A   ;01
  &sprite_set2_13F04C   ;02
  &sprite_group2_13F06E   ;03
]

sprite_set2_13F008 [
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F06E >   ;00
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F093 >   ;01
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F0B8 >   ;02
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F093 >   ;03
]

sprite_set2_13F02A [
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F0DD >   ;00
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F116 >   ;01
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F14A >   ;02
  sprite_set2 < #$0001, #$0008, #$0000, &sprite_group2_13F116 >   ;03
]

sprite_set2_13F04C [
  sprite_set2 < #$0003, #$0010, #$0000, &sprite_group2_13F188 >   ;00
  sprite_set2 < #$0003, #$0010, #$0000, &sprite_group2_13F188 >   ;01
  sprite_set2 < #$0003, #$0010, #$0000, &sprite_group2_13F188 >   ;02
  sprite_set2 < #$0003, #$0010, #$0000, &sprite_group2_13F188 >   ;03
]

sprite_group2_13F06E [
  sprite_group2 < #10, #00, #00, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part2 < #08, #00, #00, #$5DC0 >   ;00
    sprite_part2 < #00, #08, #00, #$5DC1 >   ;01
    sprite_part2 < #08, #00, #08, #$5DC2 >   ;02
    sprite_part2 < #00, #08, #08, #$5DC3 >   ;03
  ] >
]

sprite_group2_13F093 [
  sprite_group2 < #10, #00, #00, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part2 < #08, #00, #00, #$5DC4 >   ;00
    sprite_part2 < #00, #08, #00, #$5DC5 >   ;01
    sprite_part2 < #08, #00, #08, #$5DC8 >   ;02
    sprite_part2 < #00, #08, #08, #$5DC9 >   ;03
  ] >
]

sprite_group2_13F0B8 [
  sprite_group2 < #10, #00, #00, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part2 < #08, #00, #00, #$5DC4 >   ;00
    sprite_part2 < #00, #08, #00, #$5DC5 >   ;01
    sprite_part2 < #08, #00, #08, #$5DC6 >   ;02
    sprite_part2 < #00, #08, #08, #$5DC7 >   ;03
  ] >
]

sprite_group2_13F0DD [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #1F, #10, #08, [
    sprite_part2 < #10, #08, #00, #$5DCB >   ;00
    sprite_part2 < #08, #10, #00, #$5DCC >   ;01
    sprite_part2 < #00, #18, #00, #$5DCD >   ;02
    sprite_part2 < #18, #00, #08, #$5DCE >   ;03
    sprite_part2 < #10, #08, #08, #$5DCF >   ;04
    sprite_part2 < #08, #10, #08, #$5DD0 >   ;05
    sprite_part2 < #00, #18, #08, #$5DD1 >   ;06
    sprite_part2 < #18, #00, #00, #$5DCA >   ;07
  ] >
]

sprite_group2_13F116 [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #1F, #10, #07, [
    sprite_part2 < #18, #00, #00, #$5DCA >   ;00
    sprite_part2 < #08, #10, #00, #$5DD3 >   ;01
    sprite_part2 < #18, #00, #08, #$5DCE >   ;02
    sprite_part2 < #10, #08, #08, #$5DD4 >   ;03
    sprite_part2 < #08, #10, #08, #$5DD5 >   ;04
    sprite_part2 < #00, #18, #08, #$5DD6 >   ;05
    sprite_part2 < #10, #08, #00, #$5DD2 >   ;06
  ] >
]

sprite_group2_13F14A [
  sprite_group2 < #10, #00, #10, #00, #18, #00, #00, #00, #F8, #F0, #01, #01, #F0, #F0, #1F, #10, #09, [
    sprite_part2 < #18, #00, #00, #$5DCA >   ;00
    sprite_part2 < #18, #00, #08, #$5DCE >   ;01
    sprite_part2 < #10, #08, #00, #$5DD7 >   ;02
    sprite_part2 < #08, #10, #00, #$5DD8 >   ;03
    sprite_part2 < #10, #08, #08, #$5DD9 >   ;04
    sprite_part2 < #08, #10, #08, #$5DDA >   ;05
    sprite_part2 < #00, #18, #08, #$5DDB >   ;06
    sprite_part2 < #10, #08, #10, #$5DDC >   ;07
    sprite_part2 < #08, #10, #10, #$5DDD >   ;08
  ] >
]

sprite_group2_13F188 [
  sprite_group2 < #28, #00, #20, #00, #48, #00, #28, #00, #F8, #F0, #01, #01, #F8, #D0, #28, #4E, #30, [
    sprite_part2 < #40, #00, #38, #$5DDF >   ;00
    sprite_part2 < #40, #00, #30, #$5DDE >   ;01
    sprite_part2 < #38, #08, #38, #$5DE0 >   ;02
    sprite_part2 < #38, #08, #30, #$DDE0 >   ;03
    sprite_part2 < #30, #10, #38, #$5DE1 >   ;04
    sprite_part2 < #30, #10, #30, #$DDE1 >   ;05
    sprite_part2 < #28, #18, #38, #$5DE2 >   ;06
    sprite_part2 < #28, #18, #30, #$DDE2 >   ;07
    sprite_part2 < #20, #20, #30, #$DDE3 >   ;08
    sprite_part2 < #20, #20, #38, #$5DE3 >   ;09
    sprite_part2 < #18, #28, #38, #$5DE4 >   ;0A
    sprite_part2 < #18, #28, #30, #$DDE4 >   ;0B
    sprite_part2 < #10, #30, #30, #$DDE5 >   ;0C
    sprite_part2 < #10, #30, #38, #$5DE5 >   ;0D
    sprite_part2 < #08, #38, #30, #$DDE6 >   ;0E
    sprite_part2 < #08, #38, #38, #$5DE6 >   ;0F
    sprite_part2 < #00, #40, #30, #$DDE7 >   ;10
    sprite_part2 < #00, #40, #38, #$5DE7 >   ;11
    sprite_part2 < #30, #10, #40, #$5DE8 >   ;12
    sprite_part2 < #30, #10, #28, #$DDE8 >   ;13
    sprite_part2 < #28, #18, #28, #$DDE9 >   ;14
    sprite_part2 < #28, #18, #40, #$5DE9 >   ;15
    sprite_part2 < #20, #20, #28, #$DDEA >   ;16
    sprite_part2 < #20, #20, #40, #$5DEA >   ;17
    sprite_part2 < #30, #10, #48, #$5DEB >   ;18
    sprite_part2 < #30, #10, #20, #$DDEB >   ;19
    sprite_part2 < #28, #18, #20, #$DDEC >   ;1A
    sprite_part2 < #28, #18, #48, #$5DEC >   ;1B
    sprite_part2 < #20, #20, #20, #$DDED >   ;1C
    sprite_part2 < #20, #20, #48, #$5DED >   ;1D
    sprite_part2 < #30, #10, #50, #$5DEE >   ;1E
    sprite_part2 < #28, #18, #50, #$5DEF >   ;1F
    sprite_part2 < #30, #10, #58, #$5DF0 >   ;20
    sprite_part2 < #30, #10, #10, #$DDF0 >   ;21
    sprite_part2 < #28, #18, #10, #$DDF1 >   ;22
    sprite_part2 < #28, #18, #58, #$5DF1 >   ;23
    sprite_part2 < #30, #10, #18, #$DDEE >   ;24
    sprite_part2 < #28, #18, #18, #$DDEF >   ;25
    sprite_part2 < #30, #10, #60, #$5DF2 >   ;26
    sprite_part2 < #30, #10, #08, #$DDF2 >   ;27
    sprite_part2 < #28, #18, #08, #$DDF3 >   ;28
    sprite_part2 < #28, #18, #60, #$5DF3 >   ;29
    sprite_part2 < #20, #20, #08, #$DDF4 >   ;2A
    sprite_part2 < #20, #20, #60, #$5DF4 >   ;2B
    sprite_part2 < #28, #18, #68, #$5DF5 >   ;2C
    sprite_part2 < #20, #20, #68, #$5DF6 >   ;2D
    sprite_part2 < #20, #20, #00, #$DDF6 >   ;2E
    sprite_part2 < #28, #18, #00, #$DDF5 >   ;2F
  ] >   ;00
  sprite_end2 <  >   ;01
]