---------------------------------------------

actor_0ABDAD [
  actor < #00, #00, #68, #00, #00, {

  code_0ABDB2:
    COP [set_flag] ( #$81CC )
    COP [branch_if_map] ( #$00FA, &code_0ABE3C )
    COP [branch_if_map] ( #$0101, &code_0ABE90 )
    COP [branch_if_map] ( #$0104, &code_0ABEF8 )
    COP [branch_if_map] ( #$0106, &code_0ABF52 )
    COP [branch_if_flag] ( #$8194, &code_0ABDF4 )

  loc_0ABDD4:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #07, #1C, #01, &code_0ABE18 )
    COP [branch_if_at_xy_facing] ( #07, #05, #00, &code_0ABE18 )
    COP [branch_if_at_xy_facing] ( #02, #17, #03, &code_0ABDF4 )
    COP [branch_if_at_xy_facing] ( #0C, #09, #02, &code_0ABDF4 )
    BRA loc_0ABDD4
} >
]

code_0ABDF4 {
    COP [set_flag] ( #$8194 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #15, #10, #05, #07 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #15, #10, #05, #0E )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #15, #10, #05, #15 )
    BRA loc_0ABDD4
}

code_0ABE18 {
    COP [set_flag] ( #$0194 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #10, #10, #05, #07 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #10, #10, #05, #0E )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #10, #10, #05, #15 )
    BRA loc_0ABDD4
}

code_0ABE3C {
    COP [branch_if_flag] ( #$80FD, &code_0ABE70 )

  loc_0ABE42:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #09, #15, #00, &code_0ABE80 )
    COP [branch_if_at_xy_facing] ( #17, #25, #00, &code_0ABE80 )
    COP [branch_if_at_xy_facing] ( #17, #20, #01, &code_0ABE70 )
    COP [branch_if_at_xy_facing] ( #1A, #18, #00, &code_0ABE70 )
    COP [branch_if_at_xy_facing] ( #1C, #28, #02, &code_0ABE70 )
    COP [branch_if_at_xy_facing] ( #03, #13, #00, &code_0ABE70 )
    BRA loc_0ABE42
}

code_0ABE70 {
    COP [set_flag] ( #$80FD )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #25, #20, #06, #19 )
    BRA loc_0ABE42
}

code_0ABE80 {
    COP [set_flag] ( #$00FD )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #20, #20, #06, #19 )
    BRA loc_0ABE42
}

code_0ABE90 {
    COP [branch_if_flag] ( #$8195, &code_0ABEC4 )

  loc_0ABE96:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #02, #18, #03, &code_0ABEC4 )
    COP [branch_if_at_xy_facing] ( #17, #13, #00, &code_0ABEC4 )
    COP [branch_if_at_xy_facing] ( #17, #14, #01, &code_0ABEC4 )
    COP [branch_if_at_xy_facing] ( #17, #19, #00, &code_0ABEDE )
    COP [branch_if_at_xy_facing] ( #06, #15, #00, &code_0ABEDE )
    COP [branch_if_at_xy_facing] ( #02, #2A, #03, &code_0ABEDE )
    BRA loc_0ABE96
}

code_0ABEC4 {
    COP [set_flag] ( #$8195 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #05, #30, #05, #22 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #05, #30, #0D, #16 )
    BRA loc_0ABE96
}

code_0ABEDE {
    COP [set_flag] ( #$0195 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #00, #30, #05, #22 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #00, #30, #0D, #16 )
    BRA loc_0ABE96
}

code_0ABEF8 {
    COP [branch_if_flag] ( #$8196, &code_0ABF32 )

  loc_0ABEFE:
    COP [yield]
    COP [branch_if_y_facing] ( #03, #00, &code_0ABF32 )
    COP [branch_if_at_xy_facing] ( #27, #05, #01, &code_0ABF32 )
    COP [branch_if_at_xy_facing] ( #26, #1C, #01, &code_0ABF32 )
    COP [branch_if_at_xy_facing] ( #2C, #04, #02, &code_0ABF32 )
    COP [branch_if_at_xy_facing] ( #27, #0A, #00, &code_0ABF42 )
    COP [branch_if_at_xy_facing] ( #2C, #09, #02, &code_0ABF42 )
    COP [branch_if_at_xy_facing] ( #12, #17, #03, &code_0ABF42 )
    BRA loc_0ABEFE
}

code_0ABF32 {
    COP [set_flag] ( #$8196 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #05, #20, #25, #0D )
    BRA loc_0ABEFE
}

code_0ABF42 {
    COP [set_flag] ( #$0196 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #00, #20, #25, #0D )
    BRA loc_0ABEFE
}

code_0ABF52 {
    COP [branch_if_flag] ( #$8197, &code_0ABF78 )

  loc_0ABF58:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #17, #03, #00, &code_0ABF78 )
    COP [branch_if_at_xy_facing] ( #1B, #1C, #01, &code_0ABF78 )
    COP [branch_if_at_xy_facing] ( #17, #18, #00, &code_0ABF88 )
    COP [branch_if_at_xy_facing] ( #07, #05, #00, &code_0ABF88 )
    BRA loc_0ABF58
}

code_0ABF78 {
    COP [set_flag] ( #$8197 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #15, #40, #05, #07 )
    BRA loc_0ABF58
}

code_0ABF88 {
    COP [set_flag] ( #$0197 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #10, #40, #05, #07 )
    BRA loc_0ABF58
}