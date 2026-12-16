---------------------------------------------

actor_0980D3 [
  actor < #00, #00, #68, #00, #00, {

  code_0980D8:
    COP [branch_if_map] ( #$008A, &code_098130 )
    COP [branch_if_map] ( #$008C, &code_09816F )
    COP [branch_if_map] ( #$008E, &code_0981D0 )
    COP [branch_if_flag] ( #$8190, &code_098110 )

  loc_0980F0:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #13, #12, #FF, &code_098120 )
    COP [branch_if_at_xy_facing] ( #0D, #10, #00, &code_098120 )
    COP [branch_if_at_xy_facing] ( #05, #1B, #FF, &code_098110 )
    COP [branch_if_at_xy_facing] ( #05, #0E, #FF, &code_098110 )
    BRA loc_0980F0
} >
]

code_098110 {
    COP [set_flag] ( #$8190 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #00, #30, #04, #10 )
    BRA loc_0980F0
}

code_098120 {
    COP [set_flag] ( #$0190 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #03, #30, #04, #10 )
    BRA loc_0980F0
}

code_098130 {
    COP [branch_if_flag] ( #$8191, &code_09814F )

  loc_098136:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #04, #05, #00, &code_09815F )
    COP [branch_if_at_xy_facing] ( #08, #06, #FF, &code_09814F )
    COP [branch_if_at_xy_facing] ( #08, #0E, #FF, &code_09814F )
    BRA loc_098136
}

code_09814F {
    COP [set_flag] ( #$8191 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #00, #20, #07, #08 )
    BRA loc_098136
}

code_09815F {
    COP [set_flag] ( #$0191 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #03, #20, #07, #08 )
    BRA loc_098136
}

code_09816F {
    COP [branch_if_flag] ( #$8192, &code_09819C )

  loc_098175:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #02, #1B, #FF, &code_0981B6 )
    COP [branch_if_at_xy_facing] ( #04, #1C, #FF, &code_0981B6 )
    COP [branch_if_at_xy_facing] ( #17, #0E, #00, &code_0981B6 )
    COP [branch_if_at_xy_facing] ( #17, #1C, #FF, &code_09819C )
    COP [branch_if_at_xy_facing] ( #02, #05, #FF, &code_09819C )
    BRA loc_098175
}

code_09819C {
    COP [set_flag] ( #$8192 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #04, #06, #20, #06, #09 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #00, #20, #0D, #13 )
    BRA loc_098175
}

code_0981B6 {
    COP [set_flag] ( #$0192 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #04, #0B, #20, #06, #09 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #02, #03, #20, #0D, #13 )
    BRA loc_098175
}

code_0981D0 {
    COP [branch_if_flag] ( #$8193, &code_0981FD )

  loc_0981D6:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #15, #0D, #00, &code_09820D )
    COP [branch_if_at_xy_facing] ( #1D, #1B, #02, &code_09820D )
    COP [branch_if_at_xy_facing] ( #04, #03, #00, &code_0981FD )
    COP [branch_if_at_xy_facing] ( #1D, #05, #02, &code_0981FD )
    COP [branch_if_at_xy_facing] ( #15, #07, #01, &code_0981FD )
    BRA loc_0981D6
}

code_0981FD {
    COP [set_flag] ( #$8193 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #04, #06, #20, #13, #11 )
    BRA loc_0981D6
}

code_09820D {
    COP [set_flag] ( #$0193 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #04, #0B, #20, #13, #11 )
    BRA loc_0981D6
}