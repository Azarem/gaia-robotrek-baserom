---------------------------------------------

spritemap_162823 [
  &spritemap_162823_sprite_set_00001A   ;00
  &spritemap_162823_sprite_set_000020   ;01
  &spritemap_162823_sprite_set_000026   ;02
  &spritemap_162823_sprite_set_00002C   ;03
  &spritemap_162823_sprite_set_000032   ;04
  &spritemap_162823_sprite_set_000044   ;05
  &spritemap_162823_sprite_set_000056   ;06
  &spritemap_162823_sprite_set_000068   ;07
  &spritemap_162823_sprite_set_00007A   ;08
  &spritemap_162823_sprite_set_00008C   ;09
  &spritemap_162823_sprite_set_00009E   ;0A
  &spritemap_162823_sprite_set_0000B0   ;0B
  &spritemap_162823_sprite_group_0000C2   ;0C
]

spritemap_162823_sprite_set_00001A [
  sprite_set < #$0000, &spritemap_162823_sprite_group_0000F9 >
]

spritemap_162823_sprite_set_000020 [
  sprite_set < #$0000, &spritemap_162823_sprite_group_00019E >
]

spritemap_162823_sprite_set_000026 [
  sprite_set < #$0000, &spritemap_162823_sprite_group_000258 >
]

spritemap_162823_sprite_set_00002C [
  sprite_set < #$0000, &spritemap_162823_sprite_group_00035F >
]

spritemap_162823_sprite_set_000032 [
  sprite_set < #$0003, &spritemap_162823_sprite_group_0000C2 >   ;00
  sprite_set < #$0003, &spritemap_162823_sprite_group_0000F9 >   ;01
  sprite_set < #$0003, &spritemap_162823_sprite_group_000130 >   ;02
  sprite_set < #$0003, &spritemap_162823_sprite_group_0000F9 >   ;03
]

spritemap_162823_sprite_set_000044 [
  sprite_set < #$0003, &spritemap_162823_sprite_group_000167 >   ;00
  sprite_set < #$0003, &spritemap_162823_sprite_group_00019E >   ;01
  sprite_set < #$0003, &spritemap_162823_sprite_group_0001EA >   ;02
  sprite_set < #$0003, &spritemap_162823_sprite_group_00019E >   ;03
]

spritemap_162823_sprite_set_000056 [
  sprite_set < #$0003, &spritemap_162823_sprite_group_000221 >   ;00
  sprite_set < #$0003, &spritemap_162823_sprite_group_000258 >   ;01
  sprite_set < #$0003, &spritemap_162823_sprite_group_0002AB >   ;02
  sprite_set < #$0003, &spritemap_162823_sprite_group_000258 >   ;03
]

spritemap_162823_sprite_set_000068 [
  sprite_set < #$0003, &spritemap_162823_sprite_group_000305 >   ;00
  sprite_set < #$0003, &spritemap_162823_sprite_group_00035F >   ;01
  sprite_set < #$0003, &spritemap_162823_sprite_group_0003AB >   ;02
  sprite_set < #$0003, &spritemap_162823_sprite_group_00035F >   ;03
]

spritemap_162823_sprite_set_00007A [
  sprite_set < #$0001, &spritemap_162823_sprite_group_0000C2 >   ;00
  sprite_set < #$0001, &spritemap_162823_sprite_group_0000F9 >   ;01
  sprite_set < #$0001, &spritemap_162823_sprite_group_000130 >   ;02
  sprite_set < #$0001, &spritemap_162823_sprite_group_0000F9 >   ;03
]

spritemap_162823_sprite_set_00008C [
  sprite_set < #$0001, &spritemap_162823_sprite_group_000167 >   ;00
  sprite_set < #$0001, &spritemap_162823_sprite_group_00019E >   ;01
  sprite_set < #$0001, &spritemap_162823_sprite_group_0001EA >   ;02
  sprite_set < #$0001, &spritemap_162823_sprite_group_00019E >   ;03
]

spritemap_162823_sprite_set_00009E [
  sprite_set < #$0001, &spritemap_162823_sprite_group_000221 >   ;00
  sprite_set < #$0001, &spritemap_162823_sprite_group_000258 >   ;01
  sprite_set < #$0001, &spritemap_162823_sprite_group_0002AB >   ;02
  sprite_set < #$0001, &spritemap_162823_sprite_group_000258 >   ;03
]

spritemap_162823_sprite_set_0000B0 [
  sprite_set < #$0001, &spritemap_162823_sprite_group_000305 >   ;00
  sprite_set < #$0001, &spritemap_162823_sprite_group_00035F >   ;01
  sprite_set < #$0001, &spritemap_162823_sprite_group_0003AB >   ;02
  sprite_set < #$0001, &spritemap_162823_sprite_group_00035F >   ;03
]

spritemap_162823_sprite_group_0000C2 [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #10, #00, #00, #10, #$02A2 >   ;00
    sprite_part < #01, #00, #10, #10, #00, #$02C0 >   ;01
    sprite_part < #01, #10, #00, #10, #00, #$02C2 >   ;02
    sprite_part < #00, #00, #18, #08, #10, #$02B0 >   ;03
    sprite_part < #00, #08, #10, #08, #10, #$02B1 >   ;04
    sprite_part < #00, #08, #10, #00, #18, #$02A1 >   ;05
  ] >
]

spritemap_162823_sprite_group_0000F9 [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #10, #00, #00, #10, #$02A2 >   ;00
    sprite_part < #01, #00, #10, #10, #00, #$02A4 >   ;01
    sprite_part < #01, #0F, #01, #10, #00, #$42A4 >   ;02
    sprite_part < #00, #08, #10, #00, #18, #$02A1 >   ;03
    sprite_part < #00, #08, #10, #08, #10, #$02B1 >   ;04
    sprite_part < #00, #00, #18, #08, #10, #$02B0 >   ;05
  ] >
]

spritemap_162823_sprite_group_000130 [
  sprite_group < #11, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #11, #00, #00, #10, #$02A2 >   ;00
    sprite_part < #01, #00, #11, #10, #00, #$42C2 >   ;01
    sprite_part < #01, #10, #01, #10, #00, #$42C0 >   ;02
    sprite_part < #00, #09, #10, #08, #10, #$02B1 >   ;03
    sprite_part < #00, #09, #10, #00, #18, #$02A1 >   ;04
    sprite_part < #00, #01, #18, #08, #10, #$02B0 >   ;05
  ] >
]

spritemap_162823_sprite_group_000167 [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #10, #00, #10, #$02A6 >   ;00
    sprite_part < #00, #10, #08, #00, #18, #$02C8 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$02A8 >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$02AA >   ;03
    sprite_part < #00, #10, #08, #08, #10, #$02D8 >   ;04
    sprite_part < #00, #18, #00, #08, #10, #$02CB >   ;05
  ] >
]

spritemap_162823_sprite_group_00019E [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #01, #00, #10, #00, #10, #$02A6 >   ;00
    sprite_part < #00, #10, #08, #00, #18, #$02C8 >   ;01
    sprite_part < #01, #10, #00, #10, #00, #$02AE >   ;02
    sprite_part < #00, #10, #08, #08, #10, #$02D8 >   ;03
    sprite_part < #00, #18, #00, #08, #10, #$02CB >   ;04
    sprite_part < #00, #00, #18, #10, #08, #$02AC >   ;05
    sprite_part < #00, #08, #10, #10, #08, #$02AD >   ;06
    sprite_part < #00, #00, #18, #18, #00, #$02BC >   ;07
    sprite_part < #00, #08, #10, #18, #00, #$02B5 >   ;08
  ] >
]

spritemap_162823_sprite_group_0001EA [
  sprite_group < #10, #10, #1F, #01, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #10, #00, #10, #$02A6 >   ;00
    sprite_part < #00, #10, #08, #00, #18, #$02C8 >   ;01
    sprite_part < #01, #00, #10, #10, #00, #$02CC >   ;02
    sprite_part < #01, #10, #00, #10, #00, #$02CE >   ;03
    sprite_part < #00, #10, #08, #08, #10, #$02D8 >   ;04
    sprite_part < #00, #18, #00, #08, #10, #$02CB >   ;05
  ] >
]

spritemap_162823_sprite_group_000221 [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #06, [
    sprite_part < #01, #00, #10, #10, #00, #$02E4 >   ;00
    sprite_part < #01, #10, #00, #00, #10, #$02C6 >   ;01
    sprite_part < #01, #10, #00, #10, #00, #$02E6 >   ;02
    sprite_part < #00, #08, #10, #00, #18, #$02C5 >   ;03
    sprite_part < #00, #08, #10, #08, #10, #$02D5 >   ;04
    sprite_part < #00, #00, #18, #08, #10, #$02D4 >   ;05
  ] >
]

spritemap_162823_sprite_group_000258 [
  sprite_group < #10, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #0A, [
    sprite_part < #00, #08, #10, #00, #19, #$02C5 >   ;00
    sprite_part < #00, #10, #08, #00, #19, #$02C6 >   ;01
    sprite_part < #00, #18, #00, #00, #19, #$02C7 >   ;02
    sprite_part < #01, #08, #08, #10, #01, #$02E9 >   ;03
    sprite_part < #00, #18, #00, #18, #01, #$02FB >   ;04
    sprite_part < #00, #00, #18, #18, #01, #$02F4 >   ;05
    sprite_part < #00, #08, #10, #08, #11, #$02D9 >   ;06
    sprite_part < #00, #10, #08, #08, #11, #$02DA >   ;07
    sprite_part < #00, #18, #00, #08, #11, #$02DB >   ;08
    sprite_part < #00, #18, #00, #10, #09, #$02EB >   ;09
  ] >
]

spritemap_162823_sprite_group_0002AB [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #0B, [
    sprite_part < #01, #00, #10, #10, #00, #$02EC >   ;00
    sprite_part < #00, #10, #08, #10, #08, #$02EE >   ;01
    sprite_part < #00, #08, #10, #08, #10, #$02C9 >   ;02
    sprite_part < #00, #10, #08, #08, #10, #$02CA >   ;03
    sprite_part < #00, #18, #00, #08, #10, #$02DB >   ;04
    sprite_part < #00, #08, #10, #00, #18, #$02C5 >   ;05
    sprite_part < #00, #10, #08, #00, #18, #$02C6 >   ;06
    sprite_part < #00, #18, #00, #00, #18, #$02C7 >   ;07
    sprite_part < #00, #10, #08, #18, #00, #$02FE >   ;08
    sprite_part < #00, #18, #00, #18, #00, #$02FF >   ;09
    sprite_part < #00, #18, #00, #10, #08, #$02EB >   ;0A
  ] >
]

spritemap_162823_sprite_group_000305 [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #0B, [
    sprite_part < #01, #10, #00, #10, #00, #$42E4 >   ;00
    sprite_part < #00, #18, #00, #08, #10, #$42D4 >   ;01
    sprite_part < #00, #10, #08, #08, #10, #$42D5 >   ;02
    sprite_part < #00, #10, #08, #00, #18, #$42C5 >   ;03
    sprite_part < #00, #08, #10, #00, #18, #$42A0 >   ;04
    sprite_part < #00, #08, #10, #08, #10, #$42F2 >   ;05
    sprite_part < #00, #00, #18, #08, #10, #$42C4 >   ;06
    sprite_part < #00, #00, #18, #10, #08, #$42E7 >   ;07
    sprite_part < #00, #08, #10, #10, #08, #$42E8 >   ;08
    sprite_part < #00, #08, #10, #18, #00, #$42F8 >   ;09
    sprite_part < #00, #00, #18, #18, #00, #$42EF >   ;0A
  ] >
]

spritemap_162823_sprite_group_00035F [
  sprite_group < #10, #10, #21, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #09, [
    sprite_part < #01, #08, #08, #10, #01, #$42E9 >   ;00
    sprite_part < #00, #18, #00, #18, #01, #$42F4 >   ;01
    sprite_part < #00, #10, #08, #08, #11, #$42D9 >   ;02
    sprite_part < #00, #10, #08, #00, #19, #$42C5 >   ;03
    sprite_part < #00, #08, #10, #00, #19, #$42A0 >   ;04
    sprite_part < #00, #08, #10, #08, #11, #$42E2 >   ;05
    sprite_part < #00, #00, #18, #18, #01, #$42F3 >   ;06
    sprite_part < #00, #00, #18, #08, #11, #$42E3 >   ;07
    sprite_part < #00, #00, #18, #10, #09, #$42BD >   ;08
  ] >
]

spritemap_162823_sprite_group_0003AB [
  sprite_group < #10, #10, #20, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #0A, [
    sprite_part < #00, #08, #10, #10, #08, #$42F0 >   ;00
    sprite_part < #00, #00, #18, #18, #00, #$42F1 >   ;01
    sprite_part < #00, #08, #10, #08, #10, #$42E0 >   ;02
    sprite_part < #00, #08, #10, #00, #18, #$42A0 >   ;03
    sprite_part < #00, #10, #08, #00, #18, #$42C5 >   ;04
    sprite_part < #00, #10, #08, #08, #10, #$42C9 >   ;05
    sprite_part < #01, #10, #00, #10, #00, #$42EC >   ;06
    sprite_part < #00, #08, #10, #18, #00, #$42FE >   ;07
    sprite_part < #00, #00, #18, #08, #10, #$42E1 >   ;08
    sprite_part < #00, #00, #18, #10, #08, #$42BD >   ;09
  ] >   ;00
  sprite_end <  >   ;01
]