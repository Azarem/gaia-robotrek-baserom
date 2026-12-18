---------------------------------------------

spritemap_160000 [
  &spritemap_160000_sprite_set_000012   ;00
  &spritemap_160000_sprite_set_000024   ;01
  &spritemap_160000_sprite_set_00002A   ;02
  &spritemap_160000_sprite_set_00003C   ;03
  &spritemap_160000_sprite_set_00004E   ;04
  &spritemap_160000_sprite_set_000060   ;05
  &spritemap_160000_sprite_set_00007A   ;06
  &spritemap_160000_sprite_set_00008C   ;07
  &spritemap_160000_sprite_group_00009A   ;08
]

spritemap_160000_sprite_set_000012 [
  sprite_set < #$0003, &spritemap_160000_sprite_group_00009A >   ;00
  sprite_set < #$0003, &spritemap_160000_sprite_group_0000D1 >   ;01
  sprite_set < #$0003, &spritemap_160000_sprite_group_00011D >   ;02
  sprite_set < #$0003, &spritemap_160000_sprite_group_0000D1 >   ;03
]

spritemap_160000_sprite_set_000024 [
  sprite_set < #$0000, &spritemap_160000_sprite_group_00009A >
]

spritemap_160000_sprite_set_00002A [
  sprite_set < #$0003, &spritemap_160000_sprite_group_000215 >   ;00
  sprite_set < #$0003, &spritemap_160000_sprite_group_000230 >   ;01
  sprite_set < #$0003, &spritemap_160000_sprite_group_00024B >   ;02
  sprite_set < #$0003, &spritemap_160000_sprite_group_000230 >   ;03
]

spritemap_160000_sprite_set_00003C [
  sprite_set < #$0007, &spritemap_160000_sprite_group_000169 >   ;00
  sprite_set < #$0007, &spritemap_160000_sprite_group_0001A7 >   ;01
  sprite_set < #$0007, &spritemap_160000_sprite_group_0001DE >   ;02
  sprite_set < #$0007, &spritemap_160000_sprite_group_0001A7 >   ;03
]

spritemap_160000_sprite_set_00004E [
  sprite_set < #$0003, &spritemap_160000_sprite_group_000266 >   ;00
  sprite_set < #$0003, &spritemap_160000_sprite_group_00029D >   ;01
  sprite_set < #$0003, &spritemap_160000_sprite_group_0002E9 >   ;02
  sprite_set < #$0003, &spritemap_160000_sprite_group_00029D >   ;03
]

spritemap_160000_sprite_set_000060 [
  sprite_set < #$0003, &spritemap_160000_sprite_group_000335 >   ;00
  sprite_set < #$0007, &spritemap_160000_sprite_group_000381 >   ;01
  sprite_set < #$0007, &spritemap_160000_sprite_group_0003CD >   ;02
  sprite_set < #$0003, &spritemap_160000_sprite_group_000404 >   ;03
  sprite_set < #$0003, &spritemap_160000_sprite_group_00043B >   ;04
  sprite_set < #$0003, &spritemap_160000_sprite_group_000472 >   ;05
]

spritemap_160000_sprite_set_00007A [
  sprite_set < #$0003, &spritemap_160000_sprite_group_0003CD >   ;00
  sprite_set < #$0003, &spritemap_160000_sprite_group_000404 >   ;01
  sprite_set < #$0003, &spritemap_160000_sprite_group_00043B >   ;02
  sprite_set < #$0003, &spritemap_160000_sprite_group_000472 >   ;03
]

spritemap_160000_sprite_set_00008C [
  sprite_set < #$0003, &spritemap_160000_sprite_group_0003CD >   ;00
  sprite_set < #$0003, &spritemap_160000_sprite_group_000335 >   ;01
  sprite_set < #$0007, &spritemap_160000_sprite_group_000381 >   ;02
]

spritemap_160000_sprite_group_00009A [
  sprite_group < #15, #08, #1A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #0D, #00, #0A, #00, #$4C90 >   ;00
    sprite_part < #00, #05, #10, #0A, #08, #$4C92 >   ;01
    sprite_part < #00, #0C, #09, #02, #10, #$4C81 >   ;02
    sprite_part < #00, #14, #01, #02, #10, #$4C80 >   ;03
    sprite_part < #00, #08, #0D, #10, #02, #$0C82 >   ;04
    sprite_part < #01, #00, #0D, #00, #0A, #$0C89 >   ;05
  ] >
]

spritemap_160000_sprite_group_0000D1 [
  sprite_group < #15, #08, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #05, #10, #0A, #07, #$4C92 >   ;00
    sprite_part < #00, #15, #00, #02, #0F, #$4C87 >   ;01
    sprite_part < #00, #0D, #08, #02, #0F, #$4C88 >   ;02
    sprite_part < #00, #0D, #08, #11, #00, #$4CA1 >   ;03
    sprite_part < #00, #15, #00, #11, #00, #$4CA0 >   ;04
    sprite_part < #00, #0D, #08, #0A, #07, #$4C91 >   ;05
    sprite_part < #00, #15, #00, #0A, #07, #$4C90 >   ;06
    sprite_part < #01, #00, #0D, #00, #09, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #10, #01, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_00011D [
  sprite_group < #15, #08, #18, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #05, #10, #0A, #06, #$4C92 >   ;00
    sprite_part < #00, #0D, #08, #02, #0E, #$4C85 >   ;01
    sprite_part < #00, #15, #00, #02, #0E, #$4C84 >   ;02
    sprite_part < #00, #0D, #08, #0A, #06, #$4C91 >   ;03
    sprite_part < #00, #15, #00, #0A, #06, #$4C90 >   ;04
    sprite_part < #00, #0D, #08, #10, #00, #$4CA1 >   ;05
    sprite_part < #00, #15, #00, #10, #00, #$4CA0 >   ;06
    sprite_part < #01, #00, #0D, #00, #08, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #10, #00, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_000169 [
  sprite_group < #16, #09, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #07, [
    sprite_part < #00, #07, #10, #09, #08, #$4C95 >   ;00
    sprite_part < #00, #17, #00, #01, #10, #$4C83 >   ;01
    sprite_part < #00, #0F, #08, #01, #10, #$4C81 >   ;02
    sprite_part < #01, #0F, #00, #09, #00, #$4C93 >   ;03
    sprite_part < #01, #00, #0F, #00, #09, #$0C89 >   ;04
    sprite_part < #00, #08, #0F, #10, #01, #$0C82 >   ;05
    sprite_part < #00, #07, #10, #11, #00, #$4CA5 >   ;06
  ] >
]

spritemap_160000_sprite_group_0001A7 [
  sprite_group < #14, #09, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #0D, #00, #00, #09, #$4C80 >   ;00
    sprite_part < #00, #05, #10, #08, #09, #$4C92 >   ;01
    sprite_part < #00, #0D, #08, #10, #01, #$4CA1 >   ;02
    sprite_part < #00, #15, #00, #10, #01, #$4CA0 >   ;03
    sprite_part < #01, #00, #0D, #00, #09, #$0C89 >   ;04
    sprite_part < #00, #08, #0D, #10, #01, #$0C82 >   ;05
  ] >
]

spritemap_160000_sprite_group_0001DE [
  sprite_group < #13, #09, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #00, #04, #10, #09, #08, #$4C98 >   ;00
    sprite_part < #00, #14, #00, #01, #10, #$4C86 >   ;01
    sprite_part < #01, #0C, #00, #09, #00, #$4C96 >   ;02
    sprite_part < #00, #0C, #08, #01, #10, #$4C81 >   ;03
    sprite_part < #01, #00, #0C, #00, #09, #$0C89 >   ;04
    sprite_part < #00, #08, #0C, #10, #01, #$0C82 >   ;05
  ] >
]

spritemap_160000_sprite_group_000215 [
  sprite_group < #09, #07, #0A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #00, #00, #08, #00, #02, #$4C81 >   ;00
    sprite_part < #00, #08, #00, #00, #02, #$4C80 >   ;01
  ] >
]

spritemap_160000_sprite_group_000230 [
  sprite_group < #08, #08, #0A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #00, #00, #08, #00, #02, #$4C88 >   ;00
    sprite_part < #00, #08, #00, #00, #02, #$4C87 >   ;01
  ] >
]

spritemap_160000_sprite_group_00024B [
  sprite_group < #08, #08, #0A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #00, #00, #08, #00, #02, #$4C85 >   ;00
    sprite_part < #00, #08, #00, #00, #02, #$4C84 >   ;01
  ] >
]

spritemap_160000_sprite_group_000266 [
  sprite_group < #16, #07, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #00, #14, #01, #02, #0F, #$4C80 >   ;00
    sprite_part < #01, #0D, #00, #09, #00, #$4C90 >   ;01
    sprite_part < #00, #06, #0F, #09, #08, #$4C92 >   ;02
    sprite_part < #00, #0C, #09, #02, #0F, #$4C81 >   ;03
    sprite_part < #01, #00, #0D, #00, #09, #$0C89 >   ;04
    sprite_part < #00, #08, #0D, #10, #01, #$0C82 >   ;05
  ] >
]

spritemap_160000_sprite_group_00029D [
  sprite_group < #18, #05, #19, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #15, #00, #03, #0E, #$4C87 >   ;00
    sprite_part < #00, #15, #00, #0A, #07, #$4C90 >   ;01
    sprite_part < #00, #05, #10, #0A, #07, #$4C92 >   ;02
    sprite_part < #00, #0D, #08, #03, #0E, #$4C88 >   ;03
    sprite_part < #00, #15, #00, #11, #00, #$4CA0 >   ;04
    sprite_part < #00, #0D, #08, #0A, #07, #$4C91 >   ;05
    sprite_part < #00, #0D, #08, #11, #00, #$4CA1 >   ;06
    sprite_part < #01, #00, #0D, #00, #09, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #10, #01, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_0002E9 [
  sprite_group < #18, #05, #16, #01, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #14, #01, #0A, #05, #$4C90 >   ;00
    sprite_part < #00, #06, #0F, #0A, #05, #$4C92 >   ;01
    sprite_part < #00, #0D, #08, #02, #0D, #$4C85 >   ;02
    sprite_part < #00, #15, #00, #02, #0D, #$4C84 >   ;03
    sprite_part < #00, #0D, #08, #0A, #05, #$4C91 >   ;04
    sprite_part < #00, #14, #01, #0F, #00, #$4CA0 >   ;05
    sprite_part < #00, #0E, #07, #0E, #01, #$4CA1 >   ;06
    sprite_part < #01, #00, #0D, #00, #07, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #0E, #01, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_000335 [
  sprite_group < #14, #09, #18, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #05, #10, #0A, #06, #$4C92 >   ;00
    sprite_part < #00, #15, #00, #02, #0E, #$4C87 >   ;01
    sprite_part < #00, #0D, #08, #02, #0E, #$4C88 >   ;02
    sprite_part < #00, #0D, #08, #10, #00, #$4CA1 >   ;03
    sprite_part < #00, #15, #00, #10, #00, #$4CA0 >   ;04
    sprite_part < #00, #0D, #08, #0A, #06, #$4C91 >   ;05
    sprite_part < #00, #15, #00, #0A, #06, #$4C90 >   ;06
    sprite_part < #01, #00, #0D, #00, #08, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #10, #00, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_000381 [
  sprite_group < #14, #09, #16, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #00, #05, #10, #0A, #04, #$4C92 >   ;00
    sprite_part < #00, #0D, #08, #03, #0B, #$4C85 >   ;01
    sprite_part < #00, #15, #00, #03, #0B, #$4C84 >   ;02
    sprite_part < #00, #0D, #08, #0A, #04, #$4C91 >   ;03
    sprite_part < #00, #15, #00, #0A, #04, #$4C90 >   ;04
    sprite_part < #00, #0D, #08, #0E, #00, #$4CA1 >   ;05
    sprite_part < #00, #15, #00, #0E, #00, #$4CA0 >   ;06
    sprite_part < #01, #00, #0D, #00, #06, #$0C89 >   ;07
    sprite_part < #00, #08, #0D, #0E, #00, #$0C82 >   ;08
  ] >
]

spritemap_160000_sprite_group_0003CD [
  sprite_group < #0C, #0C, #21, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #00, #00, #10, #00, #19, #$4C8F >   ;00
    sprite_part < #01, #08, #00, #00, #11, #$0C8E >   ;01
    sprite_part < #00, #10, #00, #10, #09, #$0CA8 >   ;02
    sprite_part < #00, #08, #08, #10, #09, #$0CA2 >   ;03
    sprite_part < #00, #00, #10, #08, #11, #$4C9F >   ;04
    sprite_part < #00, #00, #10, #10, #09, #$4CA8 >   ;05
  ] >
]

spritemap_160000_sprite_group_000404 [
  sprite_group < #0C, #0C, #21, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #08, #00, #00, #11, #$4C8B >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$CC8C >   ;01
    sprite_part < #00, #10, #00, #10, #09, #$CC8B >   ;02
    sprite_part < #00, #00, #10, #10, #09, #$CC8D >   ;03
    sprite_part < #00, #00, #10, #08, #11, #$4C9D >   ;04
    sprite_part < #00, #00, #10, #00, #19, #$4C8D >   ;05
  ] >
]

spritemap_160000_sprite_group_00043B [
  sprite_group < #0C, #0C, #21, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #00, #10, #00, #00, #19, #$8CA8 >   ;00
    sprite_part < #01, #08, #00, #08, #09, #$8C8E >   ;01
    sprite_part < #00, #08, #08, #00, #19, #$8CA2 >   ;02
    sprite_part < #00, #00, #10, #00, #19, #$CCA8 >   ;03
    sprite_part < #00, #00, #10, #08, #11, #$CC9F >   ;04
    sprite_part < #00, #00, #10, #10, #09, #$CC8F >   ;05
  ] >
]

spritemap_160000_sprite_group_000472 [
  sprite_group < #0C, #0C, #21, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #08, #00, #11, #$0C8B >   ;00
    sprite_part < #00, #08, #08, #10, #09, #$8C8C >   ;01
    sprite_part < #00, #00, #10, #10, #09, #$8C8B >   ;02
    sprite_part < #00, #10, #00, #10, #09, #$8C8D >   ;03
    sprite_part < #00, #10, #00, #08, #11, #$0C9D >   ;04
    sprite_part < #00, #10, #00, #00, #19, #$0C8D >   ;05
  ] >   ;00
  sprite_end <  >   ;01
]