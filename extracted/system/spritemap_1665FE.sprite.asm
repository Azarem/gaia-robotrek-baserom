---------------------------------------------

spritemap_1665FE [
  &spritemap_1665FE_sprite_set_00000E   ;00
  &spritemap_1665FE_sprite_set_000020   ;01
  &spritemap_1665FE_sprite_set_000026   ;02
  &spritemap_1665FE_sprite_set_000038   ;03
  &spritemap_1665FE_sprite_set_00004A   ;04
  &spritemap_1665FE_sprite_set_000058   ;05
  &spritemap_1665FE_sprite_group_00006A   ;06
]

spritemap_1665FE_sprite_set_00000E [
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00006A >   ;00
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_000093 >   ;01
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_0000AE >   ;02
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_000093 >   ;03
]

spritemap_1665FE_sprite_set_000020 [
  sprite_set < #$0000, &spritemap_1665FE_sprite_group_0000AE >
]

spritemap_1665FE_sprite_set_000026 [
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_000128 >   ;00
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00014A >   ;01
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00015E >   ;02
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00014A >   ;03
]

spritemap_1665FE_sprite_set_000038 [
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_0000C9 >   ;00
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_0000F2 >   ;01
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00010D >   ;02
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_0000F2 >   ;03
]

spritemap_1665FE_sprite_set_00004A [
  sprite_set < #$0007, &spritemap_1665FE_sprite_group_000172 >   ;00
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_00019B >   ;01
  sprite_set < #$0003, &spritemap_1665FE_sprite_group_000172 >   ;02
]

spritemap_1665FE_sprite_set_000058 [
  sprite_set < #$0007, &spritemap_1665FE_sprite_group_0001C4 >   ;00
  sprite_set < #$0007, &spritemap_1665FE_sprite_group_0001FB >   ;01
  sprite_set < #$0007, &spritemap_1665FE_sprite_group_000216 >   ;02
  sprite_set < #$0007, &spritemap_1665FE_sprite_group_0001FB >   ;03
]

spritemap_1665FE_sprite_group_00006A [
  sprite_group < #18, #18, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #10, #00, #10, #$44C0 >   ;00
    sprite_part < #01, #10, #10, #10, #00, #$44E0 >   ;01
    sprite_part < #01, #20, #00, #01, #0F, #$44E6 >   ;02
    sprite_part < #01, #00, #20, #01, #0F, #$04E6 >   ;03
  ] >
]

spritemap_1665FE_sprite_group_000093 [
  sprite_group < #08, #08, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #10, #$44C2 >   ;00
    sprite_part < #01, #00, #00, #10, #00, #$44E0 >   ;01
  ] >
]

spritemap_1665FE_sprite_group_0000AE [
  sprite_group < #08, #08, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #10, #$44C4 >   ;00
    sprite_part < #01, #00, #00, #10, #00, #$44E0 >   ;01
  ] >
]

spritemap_1665FE_sprite_group_0000C9 [
  sprite_group < #18, #18, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #10, #00, #10, #$44C0 >   ;00
    sprite_part < #01, #10, #10, #10, #00, #$44E2 >   ;01
    sprite_part < #01, #00, #20, #01, #0F, #$04E6 >   ;02
    sprite_part < #01, #20, #00, #01, #0F, #$44E6 >   ;03
  ] >
]

spritemap_1665FE_sprite_group_0000F2 [
  sprite_group < #08, #08, #21, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #11, #$44C2 >   ;00
    sprite_part < #01, #00, #00, #10, #01, #$44E0 >   ;01
  ] >
]

spritemap_1665FE_sprite_group_00010D [
  sprite_group < #08, #08, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #10, #$44C4 >   ;00
    sprite_part < #01, #00, #00, #10, #00, #$44E4 >   ;01
  ] >
]

spritemap_1665FE_sprite_group_000128 [
  sprite_group < #18, #18, #12, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #03, [
    sprite_part < #01, #10, #10, #00, #02, #$44C0 >   ;00
    sprite_part < #01, #20, #00, #01, #01, #$44E6 >   ;01
    sprite_part < #01, #00, #20, #01, #01, #$04E6 >   ;02
  ] >
]

spritemap_1665FE_sprite_group_00014A [
  sprite_group < #08, #08, #12, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #01, [
    sprite_part < #01, #00, #00, #00, #02, #$44C2 >
  ] >
]

spritemap_1665FE_sprite_group_00015E [
  sprite_group < #08, #08, #12, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #01, [
    sprite_part < #01, #00, #00, #00, #02, #$44C4 >
  ] >
]

spritemap_1665FE_sprite_group_000172 [
  sprite_group < #10, #10, #1C, #04, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #08, #08, #10, #00, #$44EE >   ;00
    sprite_part < #00, #18, #00, #08, #10, #$44CE >   ;01
    sprite_part < #00, #00, #18, #08, #10, #$44DE >   ;02
    sprite_part < #01, #08, #08, #00, #10, #$44CC >   ;03
  ] >
]

spritemap_1665FE_sprite_group_00019B [
  sprite_group < #10, #10, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #08, #08, #10, #00, #$44EC >   ;00
    sprite_part < #00, #18, #00, #08, #10, #$44CE >   ;01
    sprite_part < #00, #00, #18, #08, #10, #$44DE >   ;02
    sprite_part < #01, #08, #08, #00, #10, #$44CC >   ;03
  ] >
]

spritemap_1665FE_sprite_group_0001C4 [
  sprite_group < #18, #18, #20, #05, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #10, #10, #00, #15, #$44C0 >   ;00
    sprite_part < #01, #10, #10, #10, #05, #$44C8 >   ;01
    sprite_part < #01, #20, #00, #01, #14, #$44E6 >   ;02
    sprite_part < #01, #00, #20, #06, #0F, #$04EA >   ;03
    sprite_part < #01, #00, #20, #01, #14, #$04E6 >   ;04
    sprite_part < #01, #00, #20, #15, #00, #$84EA >   ;05
  ] >
]

spritemap_1665FE_sprite_group_0001FB [
  sprite_group < #08, #08, #20, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #10, #$44C2 >   ;00
    sprite_part < #01, #00, #00, #10, #00, #$44C6 >   ;01
  ] >
]

spritemap_1665FE_sprite_group_000216 [
  sprite_group < #08, #18, #20, #03, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #13, #$44C4 >   ;00
    sprite_part < #01, #00, #10, #10, #03, #$44CA >   ;01
    sprite_part < #01, #10, #00, #04, #0F, #$44EA >   ;02
    sprite_part < #01, #10, #00, #13, #00, #$C4EA >   ;03
  ] >   ;00
  sprite_end <  >   ;01
]