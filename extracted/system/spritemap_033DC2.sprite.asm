---------------------------------------------

spritemap_033DC2 [
  &spritemap_033DC2_sprite_set_00000C   ;00
  &spritemap_033DC2_sprite_set_000012   ;01
  &spritemap_033DC2_sprite_set_000018   ;02
  &spritemap_033DC2_sprite_set_00001E   ;03
  &spritemap_033DC2_sprite_set_000024   ;04
  &spritemap_033DC2_sprite_group_000036   ;05
]

spritemap_033DC2_sprite_set_00000C [
  sprite_set < #$0000, &spritemap_033DC2_sprite_group_000036 >
]

spritemap_033DC2_sprite_set_000012 [
  sprite_set < #$0000, &spritemap_033DC2_sprite_group_000036 >
]

spritemap_033DC2_sprite_set_000018 [
  sprite_set < #$0000, &spritemap_033DC2_sprite_group_000051 >
]

spritemap_033DC2_sprite_set_00001E [
  sprite_set < #$0000, &spritemap_033DC2_sprite_group_00006C >
]

spritemap_033DC2_sprite_set_000024 [
  sprite_set < #$0005, &spritemap_033DC2_sprite_group_000087 >   ;00
  sprite_set < #$0005, &spritemap_033DC2_sprite_group_0000A2 >   ;01
  sprite_set < #$0025, &spritemap_033DC2_sprite_group_0000BD >   ;02
  sprite_set < #$000D, &spritemap_033DC2_sprite_group_0000A2 >   ;03
]

spritemap_033DC2_sprite_group_000036 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0088 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$008E >   ;01
  ] >
]

spritemap_033DC2_sprite_group_000051 [
  sprite_group < #08, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #08, #$008C >   ;00
    sprite_part < #01, #01, #00, #08, #00, #$008E >   ;01
  ] >
]

spritemap_033DC2_sprite_group_00006C [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$408C >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$008E >   ;01
  ] >
]

spritemap_033DC2_sprite_group_000087 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$008A >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$008E >   ;01
  ] >
]

spritemap_033DC2_sprite_group_0000A2 [
  sprite_group < #07, #09, #17, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #07, #$008A >   ;00
    sprite_part < #01, #00, #00, #07, #00, #$008E >   ;01
  ] >
]

spritemap_033DC2_sprite_group_0000BD [
  sprite_group < #07, #09, #16, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #06, #$008A >   ;00
    sprite_part < #01, #00, #00, #06, #00, #$008E >   ;01
  ] >   ;00
  sprite_end <  >   ;01
]