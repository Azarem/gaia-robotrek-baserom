---------------------------------------------

spritemap_139F8F [
  &spritemap_139F8F_sprite_set_00000A   ;00
  &spritemap_139F8F_sprite_set_000010   ;01
  &spritemap_139F8F_sprite_set_000016   ;02
  &spritemap_139F8F_sprite_set_00001C   ;03
  &spritemap_139F8F_sprite_group_000022   ;04
]

spritemap_139F8F_sprite_set_00000A [
  sprite_set < #$0000, &spritemap_139F8F_sprite_group_000022 >
]

spritemap_139F8F_sprite_set_000010 [
  sprite_set < #$0000, &spritemap_139F8F_sprite_group_000044 >
]

spritemap_139F8F_sprite_set_000016 [
  sprite_set < #$0000, &spritemap_139F8F_sprite_group_000058 >
]

spritemap_139F8F_sprite_set_00001C [
  sprite_set < #$0000, &spritemap_139F8F_sprite_group_00007A >
]

spritemap_139F8F_sprite_group_000022 [
  sprite_group < #08, #08, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #00, #00, #00, #12, #$0AE8 >   ;00
    sprite_part < #01, #00, #00, #09, #09, #$0AE4 >   ;01
    sprite_part < #01, #00, #00, #12, #00, #$0AE6 >   ;02
  ] >
]

spritemap_139F8F_sprite_group_000044 [
  sprite_group < #08, #00, #10, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #01, [
    sprite_part < #00, #00, #00, #00, #08, #$0AF9 >
  ] >
]

spritemap_139F8F_sprite_group_000058 [
  sprite_group < #09, #08, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #00, #01, #00, #12, #$0AE8 >   ;00
    sprite_part < #01, #00, #01, #09, #09, #$0AE2 >   ;01
    sprite_part < #01, #01, #00, #12, #00, #$0AE6 >   ;02
  ] >
]

spritemap_139F8F_sprite_group_00007A [
  sprite_group < #08, #0A, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #02, #00, #00, #12, #$4AE8 >   ;00
    sprite_part < #01, #02, #00, #09, #09, #$4AE2 >   ;01
    sprite_part < #01, #00, #02, #12, #00, #$0AE6 >   ;02
  ] >   ;00
  sprite_end <  >   ;01
]