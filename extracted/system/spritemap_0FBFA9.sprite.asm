---------------------------------------------

spritemap_0FBFA9 [
  &spritemap_0FBFA9_sprite_set_00000A   ;00
  &spritemap_0FBFA9_sprite_set_000010   ;01
  &spritemap_0FBFA9_sprite_set_000016   ;02
  &spritemap_0FBFA9_sprite_set_00001C   ;03
  &spritemap_0FBFA9_sprite_group_000022   ;04
]

spritemap_0FBFA9_sprite_set_00000A [
  sprite_set < #$0000, &spritemap_0FBFA9_sprite_group_000022 >
]

spritemap_0FBFA9_sprite_set_000010 [
  sprite_set < #$0000, &spritemap_0FBFA9_sprite_group_00003D >
]

spritemap_0FBFA9_sprite_set_000016 [
  sprite_set < #$0000, &spritemap_0FBFA9_sprite_group_000058 >
]

spritemap_0FBFA9_sprite_set_00001C [
  sprite_set < #$0000, &spritemap_0FBFA9_sprite_group_000073 >
]

spritemap_0FBFA9_sprite_group_000022 [
  sprite_group < #07, #09, #1C, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #0C, #$0084 >   ;00
    sprite_part < #01, #00, #00, #0C, #00, #$0066 >   ;01
  ] >
]

spritemap_0FBFA9_sprite_group_00003D [
  sprite_group < #07, #09, #1C, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #0C, #$0084 >   ;00
    sprite_part < #01, #00, #00, #0C, #00, #$0066 >   ;01
  ] >
]

spritemap_0FBFA9_sprite_group_000058 [
  sprite_group < #08, #09, #1C, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #0C, #$0086 >   ;00
    sprite_part < #01, #01, #00, #0C, #00, #$0066 >   ;01
  ] >
]

spritemap_0FBFA9_sprite_group_000073 [
  sprite_group < #07, #09, #1C, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #0C, #$4086 >   ;00
    sprite_part < #01, #00, #00, #0C, #00, #$0066 >   ;01
  ] >   ;00
  sprite_end <  >   ;01
]