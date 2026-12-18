---------------------------------------------

spritemap_138F97 [
  &spritemap_138F97_sprite_set_00000C   ;00
  &spritemap_138F97_sprite_set_000012   ;01
  &spritemap_138F97_sprite_set_000018   ;02
  &spritemap_138F97_sprite_set_00001E   ;03
  &spritemap_138F97_sprite_set_000024   ;04
  &spritemap_138F97_sprite_group_00002E   ;05
]

spritemap_138F97_sprite_set_00000C [
  sprite_set < #$0000, &spritemap_138F97_sprite_group_00002E >
]

spritemap_138F97_sprite_set_000012 [
  sprite_set < #$0000, &spritemap_138F97_sprite_group_00002E >
]

spritemap_138F97_sprite_set_000018 [
  sprite_set < #$0000, &spritemap_138F97_sprite_group_000049 >
]

spritemap_138F97_sprite_set_00001E [
  sprite_set < #$0000, &spritemap_138F97_sprite_group_000064 >
]

spritemap_138F97_sprite_set_000024 [
  sprite_set < #$0007, &spritemap_138F97_sprite_group_00007F >   ;00
  sprite_set < #$0007, &spritemap_138F97_sprite_group_00009A >   ;01
]

spritemap_138F97_sprite_group_00002E [
  sprite_group < #08, #09, #1A, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #01, #00, #00, #0A, #$08E8 >   ;00
    sprite_part < #01, #00, #01, #0A, #00, #$08EE >   ;01
  ] >
]

spritemap_138F97_sprite_group_000049 [
  sprite_group < #08, #09, #1A, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #01, #00, #00, #0A, #$08EC >   ;00
    sprite_part < #01, #00, #01, #0A, #00, #$08EE >   ;01
  ] >
]

spritemap_138F97_sprite_group_000064 [
  sprite_group < #08, #08, #1A, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #0A, #$48EC >   ;00
    sprite_part < #01, #00, #00, #0A, #00, #$08EE >   ;01
  ] >
]

spritemap_138F97_sprite_group_00007F [
  sprite_group < #08, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #01, #00, #00, #09, #$08EA >   ;00
    sprite_part < #01, #00, #01, #09, #00, #$08EE >   ;01
  ] >
]

spritemap_138F97_sprite_group_00009A [
  sprite_group < #07, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$08EA >   ;00
    sprite_part < #01, #00, #00, #09, #00, #$48EE >   ;01
  ] >   ;00
  sprite_end <  >   ;01
]