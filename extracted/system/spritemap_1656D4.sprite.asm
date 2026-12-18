---------------------------------------------

spritemap_1656D4 [
  &spritemap_1656D4_sprite_set_000012   ;00
  &spritemap_1656D4_sprite_set_000018   ;01
  &spritemap_1656D4_sprite_set_00001E   ;02
  &spritemap_1656D4_sprite_set_000024   ;03
  &spritemap_1656D4_sprite_set_00002A   ;04
  &spritemap_1656D4_sprite_set_00003C   ;05
  &spritemap_1656D4_sprite_set_00004E   ;06
  &spritemap_1656D4_sprite_set_000060   ;07
  &spritemap_1656D4_sprite_group_000072   ;08
]

spritemap_1656D4_sprite_set_000012 [
  sprite_set < #$0000, &spritemap_1656D4_sprite_group_000072 >
]

spritemap_1656D4_sprite_set_000018 [
  sprite_set < #$0000, &spritemap_1656D4_sprite_group_0000FB >
]

spritemap_1656D4_sprite_set_00001E [
  sprite_set < #$0000, &spritemap_1656D4_sprite_group_000184 >
]

spritemap_1656D4_sprite_set_000024 [
  sprite_set < #$0000, &spritemap_1656D4_sprite_group_00021B >
]

spritemap_1656D4_sprite_set_00002A [
  sprite_set < #$0007, &spritemap_1656D4_sprite_group_000072 >   ;00
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_00009B >   ;01
  sprite_set < #$000B, &spritemap_1656D4_sprite_group_0000C4 >   ;02
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_00009B >   ;03
]

spritemap_1656D4_sprite_set_00003C [
  sprite_set < #$0007, &spritemap_1656D4_sprite_group_0000FB >   ;00
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_000124 >   ;01
  sprite_set < #$000B, &spritemap_1656D4_sprite_group_00014D >   ;02
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_000124 >   ;03
]

spritemap_1656D4_sprite_set_00004E [
  sprite_set < #$0007, &spritemap_1656D4_sprite_group_000184 >   ;00
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_0001AD >   ;01
  sprite_set < #$000B, &spritemap_1656D4_sprite_group_0001D6 >   ;02
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_0001AD >   ;03
]

spritemap_1656D4_sprite_set_000060 [
  sprite_set < #$0007, &spritemap_1656D4_sprite_group_00021B >   ;00
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_000244 >   ;01
  sprite_set < #$000B, &spritemap_1656D4_sprite_group_00026D >   ;02
  sprite_set < #$0005, &spritemap_1656D4_sprite_group_000244 >   ;03
]

spritemap_1656D4_sprite_group_000072 [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E60 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$4E60 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$0E84 >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$4E84 >   ;03
  ] >
]

spritemap_1656D4_sprite_group_00009B [
  sprite_group < #10, #10, #1C, #04, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E60 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$4E60 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$0E62 >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$4E62 >   ;03
  ] >
]

spritemap_1656D4_sprite_group_0000C4 [
  sprite_group < #10, #10, #27, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #10, #00, #18, #$0E60 >   ;00
    sprite_part < #01, #00, #10, #10, #08, #$0E82 >   ;01
    sprite_part < #01, #10, #00, #10, #08, #$4E82 >   ;02
    sprite_part < #01, #10, #00, #00, #18, #$4E60 >   ;03
    sprite_part < #00, #08, #10, #20, #00, #$0E7D >   ;04
    sprite_part < #00, #10, #08, #20, #00, #$4E7D >   ;05
  ] >
]

spritemap_1656D4_sprite_group_0000FB [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E88 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$4E88 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$0E6A >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$4E6A >   ;03
  ] >
]

spritemap_1656D4_sprite_group_000124 [
  sprite_group < #10, #10, #1C, #04, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E88 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$4E88 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$0E68 >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$4E68 >   ;03
  ] >
]

spritemap_1656D4_sprite_group_00014D [
  sprite_group < #10, #10, #27, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #10, #00, #18, #$0E88 >   ;00
    sprite_part < #01, #10, #00, #00, #18, #$4E88 >   ;01
    sprite_part < #00, #08, #10, #20, #00, #$0E7D >   ;02
    sprite_part < #00, #10, #08, #20, #00, #$4E7D >   ;03
    sprite_part < #01, #00, #10, #10, #08, #$0E8C >   ;04
    sprite_part < #01, #10, #00, #10, #08, #$4E8C >   ;05
  ] >
]

spritemap_1656D4_sprite_group_000184 [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E64 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$0E66 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$0E80 >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$0E86 >   ;03
  ] >
]

spritemap_1656D4_sprite_group_0001AD [
  sprite_group < #11, #0F, #1B, #05, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #10, #$0E64 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$0E66 >   ;01
    sprite_part < #01, #10, #00, #10, #00, #$0E8A >   ;02
    sprite_part < #01, #00, #10, #10, #00, #$0E8E >   ;03
  ] >
]

spritemap_1656D4_sprite_group_0001D6 [
  sprite_group < #10, #10, #27, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #08, [
    sprite_part < #01, #00, #10, #00, #18, #$0E64 >   ;00
    sprite_part < #01, #10, #00, #00, #18, #$0E66 >   ;01
    sprite_part < #00, #08, #10, #10, #10, #$0E7F >   ;02
    sprite_part < #00, #00, #18, #10, #10, #$0E6C >   ;03
    sprite_part < #00, #18, #00, #10, #10, #$0E87 >   ;04
    sprite_part < #00, #18, #00, #18, #08, #$0E6F >   ;05
    sprite_part < #01, #08, #08, #18, #00, #$0E6D >   ;06
    sprite_part < #00, #10, #08, #10, #10, #$0E7C >   ;07
  ] >
]

spritemap_1656D4_sprite_group_00021B [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #00, #00, #10, #$4E64 >   ;00
    sprite_part < #01, #00, #10, #00, #10, #$4E66 >   ;01
    sprite_part < #01, #10, #00, #10, #00, #$4E80 >   ;02
    sprite_part < #01, #00, #10, #10, #00, #$4E86 >   ;03
  ] >
]

spritemap_1656D4_sprite_group_000244 [
  sprite_group < #0F, #11, #1B, #05, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #00, #00, #10, #$4E64 >   ;00
    sprite_part < #01, #00, #10, #00, #10, #$4E66 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$4E8A >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$4E8E >   ;03
  ] >
]

spritemap_1656D4_sprite_group_00026D [
  sprite_group < #10, #10, #27, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #08, [
    sprite_part < #01, #10, #00, #00, #18, #$4E64 >   ;00
    sprite_part < #01, #00, #10, #00, #18, #$4E66 >   ;01
    sprite_part < #00, #10, #08, #10, #10, #$4E7F >   ;02
    sprite_part < #00, #18, #00, #10, #10, #$4E6C >   ;03
    sprite_part < #00, #00, #18, #10, #10, #$4E87 >   ;04
    sprite_part < #00, #00, #18, #18, #08, #$4E6F >   ;05
    sprite_part < #01, #08, #08, #18, #00, #$4E6D >   ;06
    sprite_part < #00, #08, #10, #10, #10, #$4E7C >   ;07
  ] >   ;00
  sprite_end <  >   ;01
]