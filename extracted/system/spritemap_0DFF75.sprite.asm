---------------------------------------------

spritemap_0DFF75 [
  &spritemap_0DFF75_sprite_set_000012   ;00
  &spritemap_0DFF75_sprite_set_000018   ;01
  &spritemap_0DFF75_sprite_set_00001E   ;02
  &spritemap_0DFF75_sprite_set_000024   ;03
  &spritemap_0DFF75_sprite_set_00002A   ;04
  &spritemap_0DFF75_sprite_set_000030   ;05
  &spritemap_0DFF75_sprite_set_000036   ;06
  &spritemap_0DFF75_sprite_set_00003C   ;07
  &spritemap_0DFF75_sprite_group_000046   ;08
]

spritemap_0DFF75_sprite_set_000012 [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_000046 >
]

spritemap_0DFF75_sprite_set_000018 [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_0000B2 >
]

spritemap_0DFF75_sprite_set_00001E [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_000061 >
]

spritemap_0DFF75_sprite_set_000024 [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_00007C >
]

spritemap_0DFF75_sprite_set_00002A [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_000097 >
]

spritemap_0DFF75_sprite_set_000030 [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_0000B2 >
]

spritemap_0DFF75_sprite_set_000036 [
  sprite_set < #$0000, &spritemap_0DFF75_sprite_group_0000CD >
]

spritemap_0DFF75_sprite_set_00003C [
  sprite_set < #$0007, &spritemap_0DFF75_sprite_group_0000CD >   ;00
  sprite_set < #$0007, &spritemap_0DFF75_sprite_group_0000EF >   ;01
]

spritemap_0DFF75_sprite_group_000046 [
  sprite_group < #08, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$00E4 >   ;00
    sprite_part < #01, #00, #00, #09, #00, #$00EA >   ;01
  ] >
]

spritemap_0DFF75_sprite_group_000061 [
  sprite_group < #09, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #09, #$00E8 >   ;00
    sprite_part < #01, #01, #00, #09, #00, #$00EA >   ;01
  ] >
]

spritemap_0DFF75_sprite_group_00007C [
  sprite_group < #08, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #01, #00, #00, #09, #$40E8 >   ;00
    sprite_part < #01, #00, #01, #09, #00, #$00EA >   ;01
  ] >
]

spritemap_0DFF75_sprite_group_000097 [
  sprite_group < #08, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$00E6 >   ;00
    sprite_part < #01, #00, #00, #09, #00, #$00EA >   ;01
  ] >
]

spritemap_0DFF75_sprite_group_0000B2 [
  sprite_group < #08, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$00E0 >   ;00
    sprite_part < #01, #00, #00, #09, #00, #$00E2 >   ;01
  ] >
]

spritemap_0DFF75_sprite_group_0000CD [
  sprite_group < #08, #08, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #00, #00, #00, #12, #$00EC >   ;00
    sprite_part < #01, #00, #00, #09, #09, #$00E4 >   ;01
    sprite_part < #01, #00, #00, #12, #00, #$00EA >   ;02
  ] >
]

spritemap_0DFF75_sprite_group_0000EF [
  sprite_group < #08, #08, #22, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #00, #00, #00, #12, #$00EE >   ;00
    sprite_part < #01, #00, #00, #09, #09, #$00E4 >   ;01
    sprite_part < #01, #00, #00, #12, #00, #$00EA >   ;02
  ] >   ;00
  sprite_end <  >   ;01
]