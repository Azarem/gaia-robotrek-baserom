---------------------------------------------

actor_06B4D1 [
  actor < #00, #00, #69, #00, #01, {

  code_06B4D6:
    COP [gate_flag] ( #$8364 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8181, &code_06B4E3 )
    RTL 
} >
]

code_06B4E3 {
    COP [set_interact] ( &code_06B4FE )
    COP [mark_resume]
    RTL 
}

code_06B4EA {
    COP [queue_sfx_2] ( #0D )
    STZ $30
    COP [redraw_tile_rows] ( #20, #01, #02, #20, #21, #27 )
    COP [set_flag] ( #$8364 )
    COP [destroy_self]
    RTL 
}

code_06B4FE {
    COP [queue_player_script] ( #09, &code_06B504 )
    RTL 
}

code_06B504 {
    COP [show_dialog] ( &string_06B50E )
    COP [set_resume] ( @code_06B4EA )
    RTL 
}

string_06B50E `[DEF] [NAM:0] found the[N][PAL:2] Secret Passage![PAL:0][END]`