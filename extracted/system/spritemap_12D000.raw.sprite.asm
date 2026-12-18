---------------------------------------------

spritemap_12D000 [
  &sprite_set_12D022   ;00
  &sprite_set_12D028   ;01
  &sprite_set_12D02E   ;02
  &sprite_set_12D034   ;03
  &sprite_set_12D03A   ;04
  &sprite_set_12D04C   ;05
  &sprite_set_12D05E   ;06
  &sprite_set_12D070   ;07
  &sprite_set_12D082   ;08
  &sprite_set_12D094   ;09
  &sprite_set_12D0A6   ;0A
  &sprite_set_12D0B8   ;0B
  &sprite_set_12D0CA   ;0C
  &sprite_set_12D0DC   ;0D
  &sprite_set_12D0EE   ;0E
  &sprite_set_12D100   ;0F
  &sprite_group_12D112   ;10
]

sprite_set_12D022 [
  sprite_set < #$0000, &sprite_group_12D112 >
]

sprite_set_12D028 [
  sprite_set < #$0000, &sprite_group_12D12D >
]

sprite_set_12D02E [
  sprite_set < #$0000, &sprite_group_12D148 >
]

sprite_set_12D034 [
  sprite_set < #$0000, &sprite_group_12D163 >
]

sprite_set_12D03A [
  sprite_set < #$0003, &sprite_group_12D17E >   ;00
  sprite_set < #$0003, &sprite_group_12D199 >   ;01
  sprite_set < #$0003, &sprite_group_12D1B4 >   ;02
  sprite_set < #$0003, &sprite_group_12D199 >   ;03
]

sprite_set_12D04C [
  sprite_set < #$0003, &sprite_group_12D1CF >   ;00
  sprite_set < #$0003, &sprite_group_12D1EA >   ;01
  sprite_set < #$0003, &sprite_group_12D205 >   ;02
  sprite_set < #$0003, &sprite_group_12D1EA >   ;03
]

sprite_set_12D05E [
  sprite_set < #$0003, &sprite_group_12D220 >   ;00
  sprite_set < #$0003, &sprite_group_12D23B >   ;01
  sprite_set < #$0003, &sprite_group_12D256 >   ;02
  sprite_set < #$0003, &sprite_group_12D23B >   ;03
]

sprite_set_12D070 [
  sprite_set < #$0003, &sprite_group_12D271 >   ;00
  sprite_set < #$0003, &sprite_group_12D28C >   ;01
  sprite_set < #$0003, &sprite_group_12D2A7 >   ;02
  sprite_set < #$0003, &sprite_group_12D28C >   ;03
]

sprite_set_12D082 [
  sprite_set < #$0009, &sprite_group_12D2C2 >   ;00
  sprite_set < #$0005, &sprite_group_12D2DD >   ;01
  sprite_set < #$0006, &sprite_group_12D2C2 >   ;02
  sprite_set < #$0008, &sprite_group_12D2DD >   ;03
]

sprite_set_12D094 [
  sprite_set < #$0009, &sprite_group_12D2F8 >   ;00
  sprite_set < #$0005, &sprite_group_12D313 >   ;01
  sprite_set < #$0006, &sprite_group_12D2F8 >   ;02
  sprite_set < #$0008, &sprite_group_12D313 >   ;03
]

sprite_set_12D0A6 [
  sprite_set < #$0009, &sprite_group_12D32E >   ;00
  sprite_set < #$0005, &sprite_group_12D148 >   ;01
  sprite_set < #$0006, &sprite_group_12D32E >   ;02
  sprite_set < #$0008, &sprite_group_12D148 >   ;03
]

sprite_set_12D0B8 [
  sprite_set < #$0009, &sprite_group_12D349 >   ;00
  sprite_set < #$0005, &sprite_group_12D163 >   ;01
  sprite_set < #$0006, &sprite_group_12D349 >   ;02
  sprite_set < #$0008, &sprite_group_12D163 >   ;03
]

sprite_set_12D0CA [
  sprite_set < #$0001, &sprite_group_12D17E >   ;00
  sprite_set < #$0001, &sprite_group_12D199 >   ;01
  sprite_set < #$0001, &sprite_group_12D1B4 >   ;02
  sprite_set < #$0001, &sprite_group_12D199 >   ;03
]

sprite_set_12D0DC [
  sprite_set < #$0001, &sprite_group_12D1CF >   ;00
  sprite_set < #$0001, &sprite_group_12D1EA >   ;01
  sprite_set < #$0001, &sprite_group_12D205 >   ;02
  sprite_set < #$0001, &sprite_group_12D1EA >   ;03
]

sprite_set_12D0EE [
  sprite_set < #$0001, &sprite_group_12D220 >   ;00
  sprite_set < #$0001, &sprite_group_12D23B >   ;01
  sprite_set < #$0001, &sprite_group_12D256 >   ;02
  sprite_set < #$0001, &sprite_group_12D23B >   ;03
]

sprite_set_12D100 [
  sprite_set < #$0001, &sprite_group_12D271 >   ;00
  sprite_set < #$0001, &sprite_group_12D28C >   ;01
  sprite_set < #$0001, &sprite_group_12D2A7 >   ;02
  sprite_set < #$0001, &sprite_group_12D28C >   ;03
]

sprite_group_12D112 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0240 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0246 >   ;01
  ] >
]

sprite_group_12D12D [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0242 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$024A >   ;01
  ] >
]

sprite_group_12D148 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$024E >   ;01
  ] >
]

sprite_group_12D163 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$4244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$424E >   ;01
  ] >
]

sprite_group_12D17E [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0240 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0248 >   ;01
  ] >
]

sprite_group_12D199 [
  sprite_group < #08, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$0240 >   ;00
    sprite_part < #01, #00, #00, #08, #01, #$0246 >   ;01
  ] >
]

sprite_group_12D1B4 [
  sprite_group < #08, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #08, #$0240 >   ;00
    sprite_part < #01, #01, #00, #08, #00, #$4248 >   ;01
  ] >
]

sprite_group_12D1CF [
  sprite_group < #08, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #08, #$0242 >   ;00
    sprite_part < #01, #01, #00, #08, #00, #$424C >   ;01
  ] >
]

sprite_group_12D1EA [
  sprite_group < #08, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #09, #$0242 >   ;00
    sprite_part < #01, #01, #00, #08, #01, #$424A >   ;01
  ] >
]

sprite_group_12D205 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0242 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$024C >   ;01
  ] >
]

sprite_group_12D220 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0260 >   ;01
  ] >
]

sprite_group_12D23B [
  sprite_group < #08, #08, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$0244 >   ;00
    sprite_part < #01, #00, #00, #08, #01, #$024E >   ;01
  ] >
]

sprite_group_12D256 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0262 >   ;01
  ] >
]

sprite_group_12D271 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$4244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$4260 >   ;01
  ] >
]

sprite_group_12D28C [
  sprite_group < #07, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #09, #$4244 >   ;00
    sprite_part < #01, #00, #00, #08, #01, #$424E >   ;01
  ] >
]

sprite_group_12D2A7 [
  sprite_group < #07, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$4244 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$4262 >   ;01
  ] >
]

sprite_group_12D2C2 [
  sprite_group < #08, #08, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #08, #$0240 >   ;00
    sprite_part < #01, #00, #00, #08, #00, #$0264 >   ;01
  ] >
]

sprite_group_12D2DD [
  sprite_group < #08, #09, #19, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #09, #$0240 >   ;00
    sprite_part < #01, #01, #00, #09, #00, #$4264 >   ;01
  ] >
]

sprite_group_12D2F8 [
  sprite_group < #08, #08, #17, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #07, #$0242 >   ;00
    sprite_part < #01, #00, #00, #07, #00, #$0266 >   ;01
  ] >
]

sprite_group_12D313 [
  sprite_group < #08, #09, #18, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #01, #00, #08, #$0242 >   ;00
    sprite_part < #01, #01, #00, #08, #00, #$4266 >   ;01
  ] >
]

sprite_group_12D32E [
  sprite_group < #08, #08, #17, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #07, #$0244 >   ;00
    sprite_part < #01, #00, #00, #07, #00, #$0268 >   ;01
  ] >
]

sprite_group_12D349 [
  sprite_group < #07, #09, #17, #00, #F8, #F0, #01, #01, #F8, #F0, #10, #10, #02, [
    sprite_part < #01, #00, #00, #00, #07, #$4244 >   ;00
    sprite_part < #01, #00, #00, #07, #00, #$4268 >   ;01
  ] >   ;00
  sprite_end <  >   ;01
]