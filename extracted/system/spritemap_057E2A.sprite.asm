---------------------------------------------

spritemap_057E2A [
  &spritemap_057E2A_sprite_set_000012   ;00
  &spritemap_057E2A_sprite_set_000018   ;01
  &spritemap_057E2A_sprite_set_00001E   ;02
  &spritemap_057E2A_sprite_set_000024   ;03
  &spritemap_057E2A_sprite_set_00002A   ;04
  &spritemap_057E2A_sprite_set_00003C   ;05
  &spritemap_057E2A_sprite_set_00004E   ;06
  &spritemap_057E2A_sprite_set_000060   ;07
  &spritemap_057E2A_sprite_group_000072   ;08
]

spritemap_057E2A_sprite_set_000012 [
  sprite_set < #$0000, &spritemap_057E2A_sprite_group_000072 >
]

spritemap_057E2A_sprite_set_000018 [
  sprite_set < #$0000, &spritemap_057E2A_sprite_group_000124 >
]

spritemap_057E2A_sprite_set_00001E [
  sprite_set < #$0000, &spritemap_057E2A_sprite_group_0001D6 >
]

spritemap_057E2A_sprite_set_000024 [
  sprite_set < #$0000, &spritemap_057E2A_sprite_group_000288 >
]

spritemap_057E2A_sprite_set_00002A [
  sprite_set < #$0009, &spritemap_057E2A_sprite_group_000072 >   ;00
  sprite_set < #$0009, &spritemap_057E2A_sprite_group_00009B >   ;01
  sprite_set < #$0005, &spritemap_057E2A_sprite_group_0000C4 >   ;02
  sprite_set < #$0005, &spritemap_057E2A_sprite_group_0000F4 >   ;03
]

spritemap_057E2A_sprite_set_00003C [
  sprite_set < #$0009, &spritemap_057E2A_sprite_group_000124 >   ;00
  sprite_set < #$0009, &spritemap_057E2A_sprite_group_00014D >   ;01
  sprite_set < #$0005, &spritemap_057E2A_sprite_group_000176 >   ;02
  sprite_set < #$0005, &spritemap_057E2A_sprite_group_0001A6 >   ;03
]

spritemap_057E2A_sprite_set_00004E [
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_0001D6 >   ;00
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_0001FF >   ;01
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_000228 >   ;02
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_000258 >   ;03
]

spritemap_057E2A_sprite_set_000060 [
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_000288 >   ;00
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_0002B1 >   ;01
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_0002DA >   ;02
  sprite_set < #$0007, &spritemap_057E2A_sprite_group_00030A >   ;03
]

spritemap_057E2A_sprite_group_000072 [
  sprite_group < #0C, #14, #1C, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #0F, #$40A0 >   ;00
    sprite_part < #01, #10, #00, #00, #0F, #$00A1 >   ;01
    sprite_part < #01, #10, #00, #0F, #00, #$00C1 >   ;02
    sprite_part < #01, #00, #10, #0F, #00, #$40C0 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_00009B [
  sprite_group < #0C, #14, #1A, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #00, #0D, #$40A0 >   ;00
    sprite_part < #01, #10, #00, #00, #0D, #$00A1 >   ;01
    sprite_part < #01, #10, #00, #0D, #00, #$00C1 >   ;02
    sprite_part < #01, #00, #10, #0D, #00, #$40C0 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_0000C4 [
  sprite_group < #0C, #14, #20, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #00, #10, #00, #1C, #$40A0 >   ;00
    sprite_part < #01, #10, #00, #00, #1C, #$00A1 >   ;01
    sprite_part < #01, #10, #00, #0F, #0D, #$00C6 >   ;02
    sprite_part < #01, #00, #10, #0F, #0D, #$40C5 >   ;03
    sprite_part < #01, #04, #0C, #1C, #00, #$00AD >   ;04
  ] >
]

spritemap_057E2A_sprite_group_0000F4 [
  sprite_group < #0C, #14, #22, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #00, #10, #00, #1E, #$40A0 >   ;00
    sprite_part < #01, #10, #00, #00, #1E, #$00A1 >   ;01
    sprite_part < #01, #00, #10, #0F, #0F, #$40C5 >   ;02
    sprite_part < #01, #10, #00, #0F, #0F, #$00C6 >   ;03
    sprite_part < #01, #04, #0C, #1E, #00, #$00AD >   ;04
  ] >
]

spritemap_057E2A_sprite_group_000124 [
  sprite_group < #0C, #14, #1B, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #00, #00, #0E, #$40A2 >   ;00
    sprite_part < #01, #00, #10, #00, #0E, #$00A3 >   ;01
    sprite_part < #01, #00, #10, #0E, #00, #$00C3 >   ;02
    sprite_part < #01, #10, #00, #0E, #00, #$40C2 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_00014D [
  sprite_group < #0C, #14, #19, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #00, #00, #0C, #$40A2 >   ;00
    sprite_part < #01, #00, #10, #00, #0C, #$00A3 >   ;01
    sprite_part < #01, #00, #10, #0C, #00, #$00C3 >   ;02
    sprite_part < #01, #10, #00, #0C, #00, #$40C2 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_000176 [
  sprite_group < #0C, #14, #20, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #00, #10, #00, #1C, #$00A3 >   ;00
    sprite_part < #01, #04, #0C, #1C, #00, #$00AD >   ;01
    sprite_part < #01, #10, #00, #00, #1C, #$40A2 >   ;02
    sprite_part < #01, #00, #10, #0C, #10, #$40A5 >   ;03
    sprite_part < #01, #10, #00, #0D, #0F, #$00A6 >   ;04
  ] >
]

spritemap_057E2A_sprite_group_0001A6 [
  sprite_group < #0C, #14, #23, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #00, #10, #00, #1F, #$00A3 >   ;00
    sprite_part < #01, #00, #10, #0C, #13, #$00C3 >   ;01
    sprite_part < #01, #10, #00, #00, #1F, #$40A2 >   ;02
    sprite_part < #01, #10, #00, #0C, #13, #$40C2 >   ;03
    sprite_part < #01, #04, #0C, #1F, #00, #$00AD >   ;04
  ] >
]

spritemap_057E2A_sprite_group_0001D6 [
  sprite_group < #0C, #14, #1D, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #10, #00, #10, #00, #$00CA >   ;00
    sprite_part < #01, #00, #10, #10, #00, #$00C8 >   ;01
    sprite_part < #01, #08, #08, #00, #10, #$00A9 >   ;02
    sprite_part < #00, #00, #18, #08, #10, #$00B8 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_0001FF [
  sprite_group < #0E, #13, #1B, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #08, #09, #00, #0E, #$00A9 >   ;00
    sprite_part < #01, #11, #00, #0E, #00, #$00CA >   ;01
    sprite_part < #01, #01, #10, #0E, #00, #$00C8 >   ;02
    sprite_part < #00, #00, #19, #08, #0E, #$00B8 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_000228 [
  sprite_group < #0F, #11, #22, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #00, #10, #10, #0E, #$00CC >   ;00
    sprite_part < #01, #10, #00, #10, #0E, #$00CE >   ;01
    sprite_part < #01, #07, #09, #1E, #00, #$00AD >   ;02
    sprite_part < #01, #08, #08, #00, #1E, #$00AB >   ;03
    sprite_part < #00, #00, #18, #07, #1F, #$00A8 >   ;04
  ] >
]

spritemap_057E2A_sprite_group_000258 [
  sprite_group < #10, #10, #25, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #00, #00, #18, #07, #22, #$00A8 >   ;00
    sprite_part < #01, #10, #00, #10, #11, #$00CE >   ;01
    sprite_part < #01, #08, #08, #00, #21, #$00AB >   ;02
    sprite_part < #01, #00, #10, #10, #11, #$00CC >   ;03
    sprite_part < #01, #08, #08, #21, #00, #$00AD >   ;04
  ] >
]

spritemap_057E2A_sprite_group_000288 [
  sprite_group < #14, #0C, #1D, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #00, #10, #10, #00, #$40CA >   ;00
    sprite_part < #01, #10, #00, #10, #00, #$40C8 >   ;01
    sprite_part < #01, #08, #08, #00, #10, #$40A9 >   ;02
    sprite_part < #00, #18, #00, #08, #10, #$40B8 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_0002B1 [
  sprite_group < #13, #0E, #1B, #03, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #04, [
    sprite_part < #01, #09, #08, #00, #0E, #$40A9 >   ;00
    sprite_part < #01, #00, #11, #0E, #00, #$40CA >   ;01
    sprite_part < #01, #10, #01, #0E, #00, #$40C8 >   ;02
    sprite_part < #00, #19, #00, #08, #0E, #$40B8 >   ;03
  ] >
]

spritemap_057E2A_sprite_group_0002DA [
  sprite_group < #11, #0F, #22, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #01, #10, #00, #10, #0E, #$40CC >   ;00
    sprite_part < #01, #00, #10, #10, #0E, #$40CE >   ;01
    sprite_part < #01, #09, #07, #1E, #00, #$00AD >   ;02
    sprite_part < #01, #08, #08, #00, #1E, #$40AB >   ;03
    sprite_part < #00, #18, #00, #07, #1F, #$40A8 >   ;04
  ] >
]

spritemap_057E2A_sprite_group_00030A [
  sprite_group < #10, #10, #25, #0C, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #05, [
    sprite_part < #00, #18, #00, #07, #22, #$40A8 >   ;00
    sprite_part < #01, #00, #10, #10, #11, #$40CE >   ;01
    sprite_part < #01, #08, #08, #00, #21, #$40AB >   ;02
    sprite_part < #01, #10, #00, #10, #11, #$40CC >   ;03
    sprite_part < #01, #08, #08, #21, #00, #$00AD >   ;04
  ] >   ;00
  sprite_end <  >   ;01
]