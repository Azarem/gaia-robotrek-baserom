---------------------------------------------

actor_06C4CD [
  actor < #00, #00, #69, #00, #01, {

  code_06C4D2:
    COP [branch_if_flag] ( #$0065, &code_06C501 )
    COP [set_tile_at] ( #00, #$EAFF )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #20, #07, #0C, #30, #12, #17 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #00, #03, #17, #31, #1A, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #20, #00, #1C, #30, #1A, #27 )
    BRA code_06C52A
} >
]

code_06C501 {
    COP [set_tile_at] ( #00, #$E8FF )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #20, #07, #04, #30, #12, #17 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #00, #03, #17, #30, #1A, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #20, #00, #1B, #30, #1A, #27 )
    BRA code_06C52A

  code_06C52A:
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06C535 )
    BRA code_06C52A
}

code_06C535 {
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #01, #00 )
    COP [solid_on_at] ( #00, #01 )
    COP [solid_on_at] ( #00, #FF )
    COP [branch_if_flag] ( #$0065, &code_06C57B )
    COP [set_flag] ( #$0065 )
    COP [set_tile_at] ( #00, #$E8FF )
    COP [queue_sfx_3] ( #10 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #20, #07, #04, #30, #12, #17 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #00, #03, #17, #30, #1A, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #20, #00, #1B, #30, #1A, #27 )
    BRA code_06C5A9
}

code_06C57B {
    COP [set_flag] ( #$8065 )
    COP [set_tile_at] ( #00, #$EAFF )
    COP [queue_sfx_3] ( #10 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #20, #07, #0C, #30, #12, #17 )
    COP [yield]
    STZ $30
    COP [redraw_tile_rows] ( #00, #03, #17, #31, #1A, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #20, #00, #1C, #30, #1A, #27 )
}

code_06C5A9 {
    COP [solid_off_at] ( #FF, #00 )
    COP [solid_off_at] ( #01, #00 )
    COP [solid_off_at] ( #00, #01 )
    COP [solid_off_at] ( #00, #FF )
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06C5A9 )
    JMP $&code_06C52A
}