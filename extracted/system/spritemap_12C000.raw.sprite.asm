---------------------------------------------

spritemap_12C000 [
  &sprite_set_12C00C   ;00
  &sprite_set_12C012   ;01
  &sprite_set_12C018   ;02
  &sprite_set_12C01E   ;03
  &sprite_set_12C024   ;04
  &sprite_group_12C02A   ;05
]

sprite_set_12C00C [
  sprite_set < #$0000, &sprite_group_12C02A >
]

sprite_set_12C012 [
  sprite_set < #$0000, &sprite_group_12C03E >
]

sprite_set_12C018 [
  sprite_set < #$0000, &sprite_group_12C052 >
]

sprite_set_12C01E [
  sprite_set < #$0000, &sprite_group_12C066 >
]

sprite_set_12C024 [
  sprite_set < #$0000, &sprite_group_12C07A >
]

sprite_group_12C02A [
  sprite_group < #08, #00, #08, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #01, [
    sprite_part < #00, #00, #00, #00, #00, #$0230 >
  ] >
]

sprite_group_12C03E [
  sprite_group < #08, #00, #08, #00, #F8, #D0, #02, #03, #F8, #D0, #20, #30, #01, [
    sprite_part < #00, #00, #00, #00, #00, #$0230 >
  ] >
]

sprite_group_12C052 [
  sprite_group < #08, #00, #08, #00, #F8, #E0, #01, #02, #F8, #E0, #10, #20, #01, [
    sprite_part < #00, #00, #00, #00, #00, #$0230 >
  ] >
]

sprite_group_12C066 [
  sprite_group < #08, #00, #08, #00, #C8, #F0, #04, #01, #C8, #F0, #40, #10, #01, [
    sprite_part < #00, #00, #00, #00, #00, #$0030 >
  ] >
]

sprite_group_12C07A [
  sprite_group < #08, #00, #08, #00, #F8, #F0, #02, #01, #F8, #F0, #20, #10, #01, [
    sprite_part < #00, #00, #00, #00, #00, #$0030 >   ;00
    sprite_end <  >   ;01
  ] >
]