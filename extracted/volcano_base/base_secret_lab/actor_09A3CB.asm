---------------------------------------------

actor_09A3CB [
  actor < #00, #00, #69, #80, #00, {

  code_09A3D0:
    COP [set_interact] ( &code_09A415 )
} >
]

code_09A3D4 {
    COP [yield]
    COP [branch_if_focus_id] ( #4E, &code_09A3EB )
    COP [branch_if_tile_at] ( #FF, #00, #6B, &code_09A403 )
    COP [branch_if_at_xy_facing] ( #04, #0C, #FF, &code_09A40F )
    BRA code_09A3D4
}

code_09A3EB {
    COP [branch_if_tile_at] ( #FF, #00, #6B, &code_09A3D4 )
    LDA #$0080
    TSB $08
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #13, #30, #06, #01 )
    BRA code_09A3D4
}

code_09A403 {
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #10, #30, #06, #01 )
    BRA code_09A3D4
}

code_09A40F {
    COP [set_flag] ( #$80A2 )
    BRA code_09A3D4
}

code_09A415 {
    COP [branch_if_focus_id] ( #4E, &code_09A426 )
    COP [queue_player_script] ( #09, &code_09A420 )
    RTL 
}

code_09A420 {
    COP [show_dialog] ( &string_09A444 )
    BRA code_09A3D4
}

code_09A426 {
    COP [branch_if_tile] ( #FD, &code_09A43E )
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #16, #30, #06, #01 )
    COP [set_resume] ( @code_09A3D4 )
    RTL 
}

code_09A43E {
    COP [queue_player_script] ( #09, #$0000 )
    RTL 
}

string_09A444 `[DEF] ......... [N][PAU:1E] Something suspicious[N] here.[END]`