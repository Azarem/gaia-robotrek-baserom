---------------------------------------------

actor_06C153 [
  actor < #00, #00, #68, #00, #00, {

  code_06C158:
    COP [branch_if_flag] ( #$8073, &code_06C16A )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #03, #2E, #26, #0B )
    BRA code_06C176
} >
]

code_06C16A {
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #00, #2E, #26, #0B )
    BRA code_06C176
}

code_06C176 {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06C181 )
    BRA code_06C176
}

code_06C181 {
    COP [queue_sfx_3] ( #10 )
    COP [branch_if_flag] ( #$0073, &code_06C1A4 )
    COP [set_flag] ( #$0073 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #03, #2E, #26, #0B )
    COP [mark_resume]
    COP [branch_if_near] ( #FF, #00, #00, #00, #00, &code_06C176 )
    RTL 
}

code_06C1A4 {
    COP [set_flag] ( #$8073 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #00, #2E, #26, #0B )
    COP [mark_resume]
    COP [branch_if_near] ( #FF, #00, #00, #00, #00, &code_06C176 )
    RTL 
}