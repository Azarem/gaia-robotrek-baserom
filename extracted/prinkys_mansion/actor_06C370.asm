---------------------------------------------

actor_06C370 [
  actor < #00, #00, #68, #00, #00, {

  code_06C375:
    COP [branch_if_flag] ( #$8065, &code_06C391 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #0D, #32, #02, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #0D, #32, #0A, #09 )
    BRA loc_06C3A7
} >
]

code_06C391 {
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #02, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #0A, #09 )
    BRA loc_06C3A7

  loc_06C3A7:
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06C3B2 )
    BRA loc_06C3A7
}

code_06C3B2 {
    COP [queue_sfx_3] ( #10 )
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #01, #00 )
    COP [solid_on_at] ( #00, #01 )
    COP [solid_on_at] ( #00, #FF )
    COP [branch_if_flag] ( #$0065, &code_06C3E5 )
    COP [set_flag] ( #$0065 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #0D, #32, #02, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #0D, #32, #0A, #09 )
    BRA code_06C3FD
}

code_06C3E5 {
    COP [set_flag] ( #$8065 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #02, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #0A, #09 )
}

code_06C3FD {
    COP [solid_off_at] ( #FF, #00 )
    COP [solid_off_at] ( #01, #00 )
    COP [solid_off_at] ( #00, #01 )
    COP [solid_off_at] ( #00, #FF )
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06C3FD )
    BRA loc_06C3A7
}