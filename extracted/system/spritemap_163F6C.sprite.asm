---------------------------------------------

spritemap_163F6C [
  &spritemap_163F6C_sprite_set_00001A   ;00
  &spritemap_163F6C_sprite_set_000020   ;01
  &spritemap_163F6C_sprite_set_000026   ;02
  &spritemap_163F6C_sprite_set_00002C   ;03
  &spritemap_163F6C_sprite_set_000032   ;04
  &spritemap_163F6C_sprite_set_000044   ;05
  &spritemap_163F6C_sprite_set_000056   ;06
  &spritemap_163F6C_sprite_set_000068   ;07
  &spritemap_163F6C_sprite_set_00007A   ;08
  &spritemap_163F6C_sprite_set_000084   ;09
  &spritemap_163F6C_sprite_set_00008E   ;0A
  &spritemap_163F6C_sprite_set_000098   ;0B
  &spritemap_163F6C_sprite_group_0000A2   ;0C
]

spritemap_163F6C_sprite_set_00001A [
  sprite_set < #$0000, &spritemap_163F6C_sprite_group_0000A2 >
]

spritemap_163F6C_sprite_set_000020 [
  sprite_set < #$0000, &spritemap_163F6C_sprite_group_00017E >
]

spritemap_163F6C_sprite_set_000026 [
  sprite_set < #$0000, &spritemap_163F6C_sprite_group_00025A >
]

spritemap_163F6C_sprite_set_00002C [
  sprite_set < #$0000, &spritemap_163F6C_sprite_group_000336 >
]

spritemap_163F6C_sprite_set_000032 [
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0000A2 >   ;00
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0000D9 >   ;01
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_000110 >   ;02
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_000147 >   ;03
]

spritemap_163F6C_sprite_set_000044 [
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_00017E >   ;00
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0001B5 >   ;01
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0001EC >   ;02
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_000223 >   ;03
]

spritemap_163F6C_sprite_set_000056 [
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_00025A >   ;00
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_000291 >   ;01
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0002C8 >   ;02
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0002FF >   ;03
]

spritemap_163F6C_sprite_set_000068 [
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_000336 >   ;00
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_00036D >   ;01
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0003A4 >   ;02
  sprite_set < #$0007, &spritemap_163F6C_sprite_group_0003DB >   ;03
]

spritemap_163F6C_sprite_set_00007A [
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_0000A2 >   ;00
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_000110 >   ;01
]

spritemap_163F6C_sprite_set_000084 [
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_00017E >   ;00
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_0001EC >   ;01
]

spritemap_163F6C_sprite_set_00008E [
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_00025A >   ;00
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_0002C8 >   ;01
]

spritemap_163F6C_sprite_set_000098 [
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_000336 >   ;00
  sprite_set < #$0001, &spritemap_163F6C_sprite_group_0003A4 >   ;01
]

spritemap_163F6C_sprite_group_0000A2 [
  sprite_group < #08, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #10, #$0A00 >   ;00
    sprite_part < #00, #00, #10, #10, #08, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #08, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #08, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #18, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #18, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0000D9 [
  sprite_group < #0F, #09, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #11, #$0A04 >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$4A13 >   ;01
    sprite_part < #00, #10, #00, #10, #09, #$4A12 >   ;02
    sprite_part < #00, #00, #10, #10, #09, #$4A03 >   ;03
    sprite_part < #00, #07, #09, #19, #00, #$0A02 >   ;04
    sprite_part < #00, #0F, #01, #19, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_000110 [
  sprite_group < #08, #10, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #12, #$0A00 >   ;00
    sprite_part < #00, #00, #10, #10, #0A, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #0A, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #0A, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #1A, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #1A, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_000147 [
  sprite_group < #08, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #11, #$4A04 >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$0A13 >   ;01
    sprite_part < #00, #00, #10, #10, #09, #$0A12 >   ;02
    sprite_part < #00, #10, #00, #10, #09, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #19, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #19, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_00017E [
  sprite_group < #08, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #10, #$0A06 >   ;00
    sprite_part < #00, #00, #10, #10, #08, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #08, #$0A13 >   ;02
    sprite_part < #00, #00, #10, #18, #00, #$0A02 >   ;03
    sprite_part < #00, #08, #08, #18, #00, #$4A02 >   ;04
    sprite_part < #00, #10, #00, #10, #08, #$0A03 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0001B5 [
  sprite_group < #0F, #09, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #11, #$0A08 >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$4A13 >   ;01
    sprite_part < #00, #10, #00, #10, #09, #$4A12 >   ;02
    sprite_part < #00, #07, #09, #19, #00, #$0A02 >   ;03
    sprite_part < #00, #0F, #01, #19, #00, #$4A02 >   ;04
    sprite_part < #00, #00, #10, #10, #09, #$4A03 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0001EC [
  sprite_group < #08, #10, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #12, #$0A06 >   ;00
    sprite_part < #00, #00, #10, #10, #0A, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #0A, #$0A13 >   ;02
    sprite_part < #00, #00, #10, #1A, #00, #$0A02 >   ;03
    sprite_part < #00, #08, #08, #1A, #00, #$4A02 >   ;04
    sprite_part < #00, #10, #00, #10, #0A, #$0A03 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_000223 [
  sprite_group < #08, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #11, #$4A08 >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$0A13 >   ;01
    sprite_part < #00, #00, #10, #10, #09, #$0A12 >   ;02
    sprite_part < #00, #08, #08, #19, #00, #$4A02 >   ;03
    sprite_part < #00, #00, #10, #19, #00, #$0A02 >   ;04
    sprite_part < #00, #10, #00, #10, #09, #$0A03 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_00025A [
  sprite_group < #08, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #10, #$0A0A >   ;00
    sprite_part < #00, #00, #10, #10, #08, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #08, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #08, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #18, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #18, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_000291 [
  sprite_group < #08, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #11, #$0A0C >   ;00
    sprite_part < #00, #00, #10, #10, #09, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #09, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #09, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #19, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #19, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0002C8 [
  sprite_group < #08, #10, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #12, #$0A0A >   ;00
    sprite_part < #00, #00, #10, #10, #0A, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #0A, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #0A, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #1A, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #1A, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0002FF [
  sprite_group < #08, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #11, #$0A0E >   ;00
    sprite_part < #00, #00, #10, #10, #09, #$0A12 >   ;01
    sprite_part < #00, #08, #08, #10, #09, #$0A13 >   ;02
    sprite_part < #00, #10, #00, #10, #09, #$0A03 >   ;03
    sprite_part < #00, #00, #10, #19, #00, #$0A02 >   ;04
    sprite_part < #00, #08, #08, #19, #00, #$4A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_000336 [
  sprite_group < #10, #08, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #10, #$4A0A >   ;00
    sprite_part < #00, #10, #00, #10, #08, #$4A12 >   ;01
    sprite_part < #00, #08, #08, #10, #08, #$4A13 >   ;02
    sprite_part < #00, #00, #10, #10, #08, #$4A03 >   ;03
    sprite_part < #00, #10, #00, #18, #00, #$4A02 >   ;04
    sprite_part < #00, #08, #08, #18, #00, #$0A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_00036D [
  sprite_group < #10, #08, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #11, #$4A0C >   ;00
    sprite_part < #00, #10, #00, #10, #09, #$4A12 >   ;01
    sprite_part < #00, #08, #08, #10, #09, #$4A13 >   ;02
    sprite_part < #00, #00, #10, #10, #09, #$4A03 >   ;03
    sprite_part < #00, #10, #00, #19, #00, #$4A02 >   ;04
    sprite_part < #00, #08, #08, #19, #00, #$0A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0003A4 [
  sprite_group < #10, #08, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #12, #$4A0A >   ;00
    sprite_part < #00, #10, #00, #10, #0A, #$4A12 >   ;01
    sprite_part < #00, #08, #08, #10, #0A, #$4A13 >   ;02
    sprite_part < #00, #00, #10, #10, #0A, #$4A03 >   ;03
    sprite_part < #00, #10, #00, #1A, #00, #$4A02 >   ;04
    sprite_part < #00, #08, #08, #1A, #00, #$0A02 >   ;05
  ] >
]

spritemap_163F6C_sprite_group_0003DB [
  sprite_group < #10, #08, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #11, #$4A0E >   ;00
    sprite_part < #00, #10, #00, #10, #09, #$4A12 >   ;01
    sprite_part < #00, #08, #08, #10, #09, #$4A13 >   ;02
    sprite_part < #00, #00, #10, #10, #09, #$4A03 >   ;03
    sprite_part < #00, #10, #00, #19, #00, #$4A02 >   ;04
    sprite_part < #00, #08, #08, #19, #00, #$0A02 >   ;05
  ] >   ;00
  sprite_end <  >   ;01
]