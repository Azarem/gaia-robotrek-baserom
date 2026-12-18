---------------------------------------------

spritemap_129FAE [
  &spritemap_129FAE_sprite_set_000006   ;00
  &spritemap_129FAE_sprite_set_00000C   ;01
  &spritemap_129FAE_sprite_group_000016   ;02
]

spritemap_129FAE_sprite_set_000006 [
  sprite_set < #$0000, &spritemap_129FAE_sprite_group_000016 >
]

spritemap_129FAE_sprite_set_00000C [
  sprite_set < #$0007, &spritemap_129FAE_sprite_group_000031 >   ;00
  sprite_set < #$0007, &spritemap_129FAE_sprite_group_000053 >   ;01
]

spritemap_129FAE_sprite_group_000016 [
  sprite_group < #07, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$0E88 >   ;00
    sprite_part < #01, #00, #00, #09, #00, #$0E8A >   ;01
  ] >
]

spritemap_129FAE_sprite_group_000031 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #00, #00, #08, #10, #00, #$0E97 >   ;00
    sprite_part < #01, #00, #00, #00, #08, #$0E8C >   ;01
    sprite_part < #01, #00, #00, #08, #00, #$0E8A >   ;02
  ] >
]

spritemap_129FAE_sprite_group_000053 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0E8C >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0E8A >   ;01
  ] >   ;00
  sprite_end <  >   ;01
]