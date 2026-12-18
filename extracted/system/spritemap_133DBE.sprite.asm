---------------------------------------------

spritemap_133DBE [
  &spritemap_133DBE_sprite_set_000016   ;00
  &spritemap_133DBE_sprite_set_000020   ;01
  &spritemap_133DBE_sprite_set_000026   ;02
  &spritemap_133DBE_sprite_set_000030   ;03
  &spritemap_133DBE_sprite_set_000042   ;04
  &spritemap_133DBE_sprite_set_00004C   ;05
  &spritemap_133DBE_sprite_set_00006A   ;06
  &spritemap_133DBE_sprite_set_000070   ;07
  &spritemap_133DBE_sprite_set_00008E   ;08
  &spritemap_133DBE_sprite_set_000094   ;09
  &spritemap_133DBE_sprite_group_00009A   ;0A
]

spritemap_133DBE_sprite_set_000016 [
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_00009A >   ;00
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_0000FB >   ;01
]

spritemap_133DBE_sprite_set_000020 [
  sprite_set < #$0000, &spritemap_133DBE_sprite_group_00009A >
]

spritemap_133DBE_sprite_set_000026 [
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000735 >   ;00
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000773 >   ;01
]

spritemap_133DBE_sprite_set_000030 [
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_00009A >   ;00
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_00015C >   ;01
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_00009A >   ;02
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_0001B6 >   ;03
]

spritemap_133DBE_sprite_set_000042 [
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_0007B1 >   ;00
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000812 >   ;01
]

spritemap_133DBE_sprite_set_00004C [
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_00009A >   ;00
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_0004E8 >   ;01
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_000549 >   ;02
  sprite_set < #$0003, &spritemap_133DBE_sprite_group_0005AA >   ;03
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000612 >   ;04
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000673 >   ;05
  sprite_set < #$000B, &spritemap_133DBE_sprite_group_0006E2 >   ;06
]

spritemap_133DBE_sprite_set_00006A [
  sprite_set < #$0000, &spritemap_133DBE_sprite_group_00009A >
]

spritemap_133DBE_sprite_set_000070 [
  sprite_set < #$000F, &spritemap_133DBE_sprite_group_000217 >   ;00
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_00027F >   ;01
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_0002E7 >   ;02
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_00034F >   ;03
  sprite_set < #$000F, &spritemap_133DBE_sprite_group_0003B7 >   ;04
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_00041F >   ;05
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000487 >   ;06
]

spritemap_133DBE_sprite_set_00008E [
  sprite_set < #$0000, &spritemap_133DBE_sprite_group_00009A >
]

spritemap_133DBE_sprite_set_000094 [
  sprite_set < #$0007, &spritemap_133DBE_sprite_group_000888 >
]

spritemap_133DBE_sprite_group_00009A [
  sprite_group < #16, #12, #28, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #08, #10, #08, #10, #$4682 >   ;00
    sprite_part < #00, #10, #10, #10, #10, #$46F2 >   ;01
    sprite_part < #01, #18, #00, #08, #10, #$46E0 >   ;02
    sprite_part < #01, #0A, #0E, #18, #00, #$46A2 >   ;03
    sprite_part < #01, #10, #08, #00, #18, #$46D1 >   ;04
    sprite_part < #01, #18, #00, #08, #10, #$4680 >   ;05
    sprite_part < #01, #00, #18, #08, #10, #$4683 >   ;06
    sprite_part < #00, #04, #1C, #10, #10, #$46B7 >   ;07
    sprite_part < #01, #18, #00, #18, #00, #$46A0 >   ;08
    sprite_part < #01, #04, #14, #18, #00, #$4696 >   ;09
    sprite_part < #00, #14, #0C, #20, #00, #$46A5 >   ;0A
    sprite_part < #01, #0C, #0C, #10, #08, #$4685 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_0000FB [
  sprite_group < #15, #13, #27, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #08, #10, #08, #0F, #$4682 >   ;00
    sprite_part < #00, #10, #10, #10, #0F, #$46F2 >   ;01
    sprite_part < #01, #18, #00, #08, #0F, #$46E0 >   ;02
    sprite_part < #01, #10, #08, #00, #17, #$46D1 >   ;03
    sprite_part < #01, #18, #00, #08, #0F, #$4680 >   ;04
    sprite_part < #01, #18, #00, #17, #00, #$46A0 >   ;05
    sprite_part < #01, #0A, #0E, #17, #00, #$46A2 >   ;06
    sprite_part < #00, #13, #0D, #1F, #00, #$46A5 >   ;07
    sprite_part < #01, #00, #18, #08, #0F, #$4683 >   ;08
    sprite_part < #01, #03, #15, #17, #00, #$4696 >   ;09
    sprite_part < #01, #0B, #0D, #0F, #08, #$4685 >   ;0A
    sprite_part < #00, #03, #1D, #0F, #10, #$46B7 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_00015C [
  sprite_group < #1A, #12, #27, #01, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0B, [
    sprite_part < #01, #0C, #10, #08, #10, #$4682 >   ;00
    sprite_part < #01, #1C, #00, #18, #00, #$46A0 >   ;01
    sprite_part < #00, #14, #10, #10, #10, #$46F2 >   ;02
    sprite_part < #01, #0E, #0E, #18, #00, #$46A2 >   ;03
    sprite_part < #01, #04, #18, #08, #10, #$4683 >   ;04
    sprite_part < #01, #1C, #00, #08, #10, #$46E0 >   ;05
    sprite_part < #01, #1C, #00, #08, #10, #$4680 >   ;06
    sprite_part < #01, #14, #08, #00, #18, #$46D1 >   ;07
    sprite_part < #01, #00, #1C, #17, #01, #$46C7 >   ;08
    sprite_part < #01, #13, #09, #0F, #09, #$46B5 >   ;09
    sprite_part < #01, #10, #0C, #17, #01, #$46C5 >   ;0A
  ] >
]

spritemap_133DBE_sprite_group_0001B6 [
  sprite_group < #1B, #12, #27, #01, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #0D, #10, #08, #10, #$4682 >   ;00
    sprite_part < #01, #15, #08, #00, #18, #$46D1 >   ;01
    sprite_part < #00, #15, #10, #10, #10, #$46F2 >   ;02
    sprite_part < #01, #0F, #0E, #18, #00, #$46A2 >   ;03
    sprite_part < #01, #1D, #00, #18, #00, #$46A0 >   ;04
    sprite_part < #01, #05, #18, #08, #10, #$4683 >   ;05
    sprite_part < #01, #11, #0C, #17, #01, #$4698 >   ;06
    sprite_part < #01, #1D, #00, #08, #10, #$46E0 >   ;07
    sprite_part < #00, #08, #1D, #0F, #11, #$468A >   ;08
    sprite_part < #01, #11, #0C, #0F, #09, #$4688 >   ;09
    sprite_part < #01, #00, #1D, #17, #01, #$469A >   ;0A
    sprite_part < #01, #1D, #00, #08, #10, #$4680 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_000217 [
  sprite_group < #16, #12, #28, #01, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #08, #10, #06, #13, #$4682 >   ;00
    sprite_part < #00, #10, #10, #10, #11, #$46F2 >   ;01
    sprite_part < #01, #18, #00, #08, #11, #$46E0 >   ;02
    sprite_part < #01, #0A, #0E, #12, #07, #$46A2 >   ;03
    sprite_part < #01, #00, #18, #06, #13, #$4683 >   ;04
    sprite_part < #01, #10, #08, #00, #19, #$46D1 >   ;05
    sprite_part < #01, #18, #00, #08, #11, #$4680 >   ;06
    sprite_part < #00, #04, #1C, #10, #11, #$46B7 >   ;07
    sprite_part < #01, #18, #00, #18, #01, #$46A0 >   ;08
    sprite_part < #01, #0A, #0E, #19, #00, #$46E3 >   ;09
    sprite_part < #01, #04, #14, #18, #01, #$4696 >   ;0A
    sprite_part < #00, #14, #0C, #20, #01, #$46A5 >   ;0B
    sprite_part < #01, #0C, #0C, #10, #09, #$4685 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_00027F [
  sprite_group < #1B, #17, #33, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #22, #00, #13, #10, #$46E0 >   ;00
    sprite_part < #01, #00, #22, #00, #23, #$468E >   ;01
    sprite_part < #01, #00, #22, #10, #13, #$46AE >   ;02
    sprite_part < #01, #10, #12, #08, #1B, #$469C >   ;03
    sprite_part < #01, #10, #12, #10, #13, #$46AC >   ;04
    sprite_part < #00, #1A, #10, #1B, #10, #$46F2 >   ;05
    sprite_part < #01, #14, #0E, #1B, #08, #$4685 >   ;06
    sprite_part < #01, #1A, #08, #0B, #18, #$46D1 >   ;07
    sprite_part < #01, #21, #01, #23, #00, #$46A0 >   ;08
    sprite_part < #01, #0C, #16, #23, #00, #$4696 >   ;09
    sprite_part < #01, #21, #01, #13, #10, #$4680 >   ;0A
    sprite_part < #00, #0C, #1E, #1B, #10, #$46B7 >   ;0B
    sprite_part < #00, #1C, #0E, #2B, #00, #$46A5 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_0002E7 [
  sprite_group < #23, #16, #33, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #00, #29, #00, #23, #$468E >   ;00
    sprite_part < #01, #00, #29, #10, #13, #$46AE >   ;01
    sprite_part < #01, #0F, #1A, #08, #1B, #$469C >   ;02
    sprite_part < #01, #10, #19, #10, #13, #$46AC >   ;03
    sprite_part < #00, #1C, #15, #1A, #11, #$46F2 >   ;04
    sprite_part < #01, #24, #05, #12, #11, #$46E0 >   ;05
    sprite_part < #01, #1B, #0E, #1B, #08, #$4685 >   ;06
    sprite_part < #01, #29, #00, #22, #01, #$46A0 >   ;07
    sprite_part < #01, #13, #16, #23, #00, #$4696 >   ;08
    sprite_part < #01, #28, #01, #13, #10, #$4680 >   ;09
    sprite_part < #00, #13, #1E, #1B, #10, #$46B7 >   ;0A
    sprite_part < #01, #1C, #0D, #0A, #19, #$46D1 >   ;0B
    sprite_part < #00, #23, #0E, #2B, #00, #$46A5 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_00034F [
  sprite_group < #26, #13, #33, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #00, #29, #00, #23, #$468E >   ;00
    sprite_part < #01, #00, #29, #10, #13, #$46AE >   ;01
    sprite_part < #01, #0F, #1A, #08, #1B, #$469C >   ;02
    sprite_part < #01, #10, #19, #10, #13, #$46AC >   ;03
    sprite_part < #00, #1C, #15, #1A, #11, #$46F2 >   ;04
    sprite_part < #01, #24, #05, #12, #11, #$46E0 >   ;05
    sprite_part < #01, #1B, #0E, #1B, #08, #$4685 >   ;06
    sprite_part < #01, #29, #00, #22, #01, #$46A0 >   ;07
    sprite_part < #01, #14, #15, #23, #00, #$4696 >   ;08
    sprite_part < #01, #28, #01, #13, #10, #$4680 >   ;09
    sprite_part < #00, #13, #1E, #1B, #10, #$46B7 >   ;0A
    sprite_part < #01, #1C, #0D, #0A, #19, #$46D1 >   ;0B
    sprite_part < #00, #24, #0D, #2B, #00, #$46A5 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_0003B7 [
  sprite_group < #2C, #0D, #33, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #00, #29, #00, #23, #$468E >   ;00
    sprite_part < #01, #00, #29, #10, #13, #$46AE >   ;01
    sprite_part < #01, #10, #19, #08, #1B, #$469C >   ;02
    sprite_part < #01, #10, #19, #10, #13, #$46AC >   ;03
    sprite_part < #00, #1C, #15, #1A, #11, #$46F2 >   ;04
    sprite_part < #01, #24, #05, #12, #11, #$46E0 >   ;05
    sprite_part < #01, #1B, #0E, #1B, #08, #$4685 >   ;06
    sprite_part < #01, #29, #00, #22, #01, #$46A0 >   ;07
    sprite_part < #01, #15, #14, #23, #00, #$4696 >   ;08
    sprite_part < #01, #28, #01, #13, #10, #$4680 >   ;09
    sprite_part < #00, #13, #1E, #1B, #10, #$46B7 >   ;0A
    sprite_part < #01, #1C, #0D, #0A, #19, #$46D1 >   ;0B
    sprite_part < #00, #25, #0C, #2B, #00, #$46A5 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_00041F [
  sprite_group < #22, #17, #33, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #01, #00, #29, #00, #23, #$468E >   ;00
    sprite_part < #01, #00, #29, #10, #13, #$46AE >   ;01
    sprite_part < #01, #0F, #1A, #08, #1B, #$469C >   ;02
    sprite_part < #01, #10, #19, #10, #13, #$46AC >   ;03
    sprite_part < #00, #1C, #15, #1A, #11, #$46F2 >   ;04
    sprite_part < #01, #24, #05, #12, #11, #$46E0 >   ;05
    sprite_part < #01, #1B, #0E, #1B, #08, #$4685 >   ;06
    sprite_part < #01, #29, #00, #22, #01, #$46A0 >   ;07
    sprite_part < #01, #13, #16, #23, #00, #$4696 >   ;08
    sprite_part < #01, #28, #01, #13, #10, #$4680 >   ;09
    sprite_part < #00, #13, #1E, #1B, #10, #$46B7 >   ;0A
    sprite_part < #01, #1C, #0D, #0A, #19, #$46D1 >   ;0B
    sprite_part < #00, #23, #0E, #2B, #00, #$46A5 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_000487 [
  sprite_group < #1B, #12, #28, #04, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #0E, #0F, #0C, #10, #$4682 >   ;00
    sprite_part < #01, #1D, #00, #0C, #10, #$46E0 >   ;01
    sprite_part < #00, #15, #10, #14, #10, #$46F2 >   ;02
    sprite_part < #01, #15, #08, #04, #18, #$46D1 >   ;03
    sprite_part < #01, #13, #0A, #1C, #00, #$46A2 >   ;04
    sprite_part < #01, #1D, #00, #0B, #11, #$4680 >   ;05
    sprite_part < #01, #06, #17, #0C, #10, #$4683 >   ;06
    sprite_part < #01, #09, #14, #18, #04, #$4696 >   ;07
    sprite_part < #01, #1D, #00, #18, #04, #$46A0 >   ;08
    sprite_part < #00, #19, #0C, #20, #04, #$46A5 >   ;09
    sprite_part < #01, #11, #0C, #10, #0C, #$4685 >   ;0A
    sprite_part < #00, #00, #25, #00, #24, #$46C2 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_0004E8 [
  sprite_group < #1E, #0A, #27, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #08, #10, #08, #0F, #$4682 >   ;00
    sprite_part < #00, #10, #10, #0F, #10, #$46F2 >   ;01
    sprite_part < #01, #18, #00, #08, #0F, #$46E0 >   ;02
    sprite_part < #01, #0A, #0E, #17, #00, #$46A2 >   ;03
    sprite_part < #01, #10, #08, #00, #17, #$46D1 >   ;04
    sprite_part < #01, #18, #00, #07, #10, #$4680 >   ;05
    sprite_part < #01, #00, #18, #08, #0F, #$4683 >   ;06
    sprite_part < #00, #04, #1C, #0F, #10, #$46B7 >   ;07
    sprite_part < #01, #18, #00, #17, #00, #$46A0 >   ;08
    sprite_part < #01, #04, #14, #17, #00, #$4696 >   ;09
    sprite_part < #00, #14, #0C, #1F, #00, #$46A5 >   ;0A
    sprite_part < #01, #0C, #0C, #0F, #08, #$4685 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_000549 [
  sprite_group < #26, #02, #26, #01, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #08, #10, #08, #0F, #$4682 >   ;00
    sprite_part < #00, #10, #10, #0E, #11, #$46F2 >   ;01
    sprite_part < #01, #18, #00, #08, #0F, #$46E0 >   ;02
    sprite_part < #01, #0A, #0E, #17, #00, #$46A2 >   ;03
    sprite_part < #01, #10, #08, #00, #17, #$46D1 >   ;04
    sprite_part < #01, #18, #00, #07, #10, #$4680 >   ;05
    sprite_part < #01, #00, #18, #08, #0F, #$4683 >   ;06
    sprite_part < #00, #04, #1C, #0E, #11, #$46B7 >   ;07
    sprite_part < #01, #18, #00, #17, #00, #$46A0 >   ;08
    sprite_part < #01, #04, #14, #16, #01, #$4696 >   ;09
    sprite_part < #00, #14, #0C, #1E, #01, #$46A5 >   ;0A
    sprite_part < #01, #0C, #0C, #0E, #09, #$4685 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_0005AA [
  sprite_group < #25, #05, #20, #05, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0D, [
    sprite_part < #00, #22, #00, #1D, #00, #$86B9 >   ;00
    sprite_part < #00, #08, #1A, #1D, #00, #$C6B9 >   ;01
    sprite_part < #01, #08, #12, #08, #0D, #$4682 >   ;02
    sprite_part < #00, #0F, #13, #10, #0D, #$46F2 >   ;03
    sprite_part < #01, #0F, #0B, #00, #15, #$46D1 >   ;04
    sprite_part < #01, #17, #03, #08, #0D, #$46E0 >   ;05
    sprite_part < #01, #16, #04, #08, #0D, #$4680 >   ;06
    sprite_part < #01, #00, #1A, #08, #0D, #$4683 >   ;07
    sprite_part < #01, #09, #11, #14, #01, #$46A2 >   ;08
    sprite_part < #01, #16, #04, #14, #01, #$46A0 >   ;09
    sprite_part < #01, #04, #16, #12, #03, #$4696 >   ;0A
    sprite_part < #00, #13, #0F, #1A, #03, #$46A5 >   ;0B
    sprite_part < #01, #0B, #0F, #0A, #0B, #$4685 >   ;0C
  ] >
]

spritemap_133DBE_sprite_group_000612 [
  sprite_group < #1C, #1C, #29, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #10, #18, #10, #09, #$46EC >   ;00
    sprite_part < #01, #20, #08, #10, #09, #$46EA >   ;01
    sprite_part < #01, #28, #00, #08, #11, #$46D9 >   ;02
    sprite_part < #01, #08, #20, #00, #19, #$46CD >   ;03
    sprite_part < #01, #18, #10, #00, #19, #$46CB >   ;04
    sprite_part < #01, #17, #11, #19, #00, #$46C5 >   ;05
    sprite_part < #01, #0F, #19, #11, #08, #$46B6 >   ;06
    sprite_part < #00, #1F, #11, #11, #10, #$46B5 >   ;07
    sprite_part < #00, #05, #2B, #19, #08, #$46A4 >   ;08
    sprite_part < #01, #07, #21, #19, #00, #$46C7 >   ;09
    sprite_part < #01, #00, #28, #10, #09, #$46EE >   ;0A
    sprite_part < #00, #05, #2B, #21, #00, #$46B4 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_000673 [
  sprite_group < #1F, #23, #2D, #00, #F0, #F0, #02, #01, #F0, #F0, #30, #10, #0E, [
    sprite_part < #00, #1E, #1C, #25, #00, #$46A5 >   ;00
    sprite_part < #01, #26, #0C, #0C, #11, #$46D9 >   ;01
    sprite_part < #01, #1F, #13, #14, #09, #$46EA >   ;02
    sprite_part < #01, #00, #32, #14, #09, #$46EE >   ;03
    sprite_part < #01, #10, #22, #14, #09, #$46EC >   ;04
    sprite_part < #01, #32, #00, #10, #0D, #$C6B9 >   ;05
    sprite_part < #01, #32, #00, #00, #1D, #$46B9 >   ;06
    sprite_part < #01, #18, #1A, #04, #19, #$46CB >   ;07
    sprite_part < #01, #22, #10, #00, #1D, #$06B9 >   ;08
    sprite_part < #01, #22, #10, #10, #0D, #$86B9 >   ;09
    sprite_part < #00, #0D, #2D, #15, #10, #$46B7 >   ;0A
    sprite_part < #01, #0E, #24, #1D, #00, #$4696 >   ;0B
    sprite_part < #01, #15, #1D, #16, #07, #$4685 >   ;0C
    sprite_part < #01, #08, #2A, #04, #19, #$46CD >   ;0D
  ] >
]

spritemap_133DBE_sprite_group_0006E2 [
  sprite_group < #21, #15, #29, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0A, [
    sprite_part < #01, #1E, #08, #10, #09, #$46EA >   ;00
    sprite_part < #00, #1D, #11, #21, #00, #$46A5 >   ;01
    sprite_part < #01, #00, #26, #10, #09, #$46EE >   ;02
    sprite_part < #01, #26, #00, #08, #11, #$46D9 >   ;03
    sprite_part < #01, #0D, #19, #19, #00, #$4696 >   ;04
    sprite_part < #01, #10, #16, #10, #09, #$46EC >   ;05
    sprite_part < #00, #0C, #22, #11, #10, #$46B7 >   ;06
    sprite_part < #01, #14, #12, #12, #07, #$4685 >   ;07
    sprite_part < #01, #08, #1E, #00, #19, #$46CD >   ;08
    sprite_part < #01, #18, #0E, #00, #19, #$46CB >   ;09
  ] >
]

spritemap_133DBE_sprite_group_000735 [
  sprite_group < #17, #10, #1A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #07, [
    sprite_part < #01, #08, #0F, #08, #02, #$4682 >   ;00
    sprite_part < #00, #0F, #10, #10, #02, #$46F2 >   ;01
    sprite_part < #01, #0F, #08, #00, #0A, #$46D1 >   ;02
    sprite_part < #01, #17, #00, #08, #02, #$46E0 >   ;03
    sprite_part < #01, #16, #01, #08, #02, #$4680 >   ;04
    sprite_part < #01, #00, #17, #08, #02, #$4683 >   ;05
    sprite_part < #00, #11, #0E, #10, #02, #$4685 >   ;06
  ] >
]

spritemap_133DBE_sprite_group_000773 [
  sprite_group < #15, #12, #1A, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #07, [
    sprite_part < #01, #08, #0F, #08, #02, #$4682 >   ;00
    sprite_part < #00, #0F, #10, #10, #02, #$46F2 >   ;01
    sprite_part < #01, #0F, #08, #00, #0A, #$46D1 >   ;02
    sprite_part < #01, #17, #00, #08, #02, #$46E0 >   ;03
    sprite_part < #01, #16, #01, #08, #02, #$4680 >   ;04
    sprite_part < #01, #00, #17, #08, #02, #$4683 >   ;05
    sprite_part < #00, #0F, #10, #10, #02, #$4685 >   ;06
  ] >
]

spritemap_133DBE_sprite_group_0007B1 [
  sprite_group < #15, #12, #28, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0C, [
    sprite_part < #01, #00, #17, #09, #0F, #$4683 >   ;00
    sprite_part < #01, #08, #0F, #09, #0F, #$4682 >   ;01
    sprite_part < #00, #0E, #11, #10, #10, #$46F2 >   ;02
    sprite_part < #01, #09, #0E, #18, #00, #$46A2 >   ;03
    sprite_part < #01, #0E, #09, #00, #18, #$46D1 >   ;04
    sprite_part < #00, #03, #1C, #10, #10, #$46B7 >   ;05
    sprite_part < #01, #16, #01, #08, #10, #$46E0 >   ;06
    sprite_part < #01, #17, #00, #09, #0F, #$4680 >   ;07
    sprite_part < #01, #17, #00, #18, #00, #$46A0 >   ;08
    sprite_part < #01, #03, #14, #18, #00, #$4696 >   ;09
    sprite_part < #00, #13, #0C, #20, #00, #$46A5 >   ;0A
    sprite_part < #01, #0B, #0C, #10, #08, #$4685 >   ;0B
  ] >
]

spritemap_133DBE_sprite_group_000812 [
  sprite_group < #17, #12, #28, #00, #F0, #F0, #02, #01, #F8, #F0, #10, #10, #0F, [
    sprite_part < #00, #1E, #03, #08, #18, #$46C0 >   ;00
    sprite_part < #00, #13, #0E, #0C, #14, #$46D0 >   ;01
    sprite_part < #00, #16, #0B, #08, #18, #$46C1 >   ;02
    sprite_part < #01, #08, #11, #05, #13, #$4682 >   ;03
    sprite_part < #00, #11, #10, #10, #10, #$46F2 >   ;04
    sprite_part < #01, #19, #00, #08, #10, #$46E0 >   ;05
    sprite_part < #01, #00, #19, #05, #13, #$4683 >   ;06
    sprite_part < #01, #0B, #0E, #15, #03, #$46A2 >   ;07
    sprite_part < #01, #11, #08, #00, #18, #$46D1 >   ;08
    sprite_part < #01, #19, #00, #08, #10, #$4680 >   ;09
    sprite_part < #00, #05, #1C, #10, #10, #$46B7 >   ;0A
    sprite_part < #01, #19, #00, #16, #02, #$46A0 >   ;0B
    sprite_part < #01, #05, #14, #18, #00, #$4696 >   ;0C
    sprite_part < #00, #15, #0C, #20, #00, #$46A5 >   ;0D
    sprite_part < #01, #0D, #0C, #10, #08, #$4685 >   ;0E
  ] >
]

spritemap_133DBE_sprite_group_000888 [
  sprite_group < #0F, #11, #28, #00, #F8, #F0, #01, #01, #F0, #F0, #20, #10, #06, [
    sprite_part < #01, #00, #10, #10, #08, #$46E5 >   ;00
    sprite_part < #01, #10, #00, #10, #08, #$46E3 >   ;01
    sprite_part < #01, #08, #08, #00, #18, #$46C3 >   ;02
    sprite_part < #01, #00, #10, #00, #18, #$46E7 >   ;03
    sprite_part < #00, #00, #18, #08, #18, #$46BB >   ;04
    sprite_part < #00, #18, #00, #08, #18, #$46B8 >   ;05
  ] >   ;00
  sprite_end <  >   ;01
]