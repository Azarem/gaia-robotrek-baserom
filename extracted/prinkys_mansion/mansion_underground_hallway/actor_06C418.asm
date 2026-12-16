---------------------------------------------

actor_06C418 [
  actor < #00, #00, #69, #00, #01, {

  code_06C41D:
    COP [gate_flag] ( #$8360 )
    COP [solid_on]
    COP [set_interact] ( &code_06C440 )

  loc_06C427:
    COP [mark_resume]
    RTL 
} >
]

code_06C42A {
    COP [solid_off]
    COP [queue_sfx_3] ( #0D )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #3F, #15, #08 )
    COP [set_flag] ( #$8360 )
    COP [destroy_self]
    RTL 
}

code_06C440 {
    COP [queue_player_script] ( #09, &code_06C446 )
    RTL 
}

code_06C446 {
    COP [branch_if_focus_id] ( #51, &code_06C451 )
    COP [show_dialog] ( &string_06C45B )
    BRA loc_06C427
}

code_06C451 {
    COP [show_dialog] ( &string_06C486 )
    COP [set_resume] ( @code_06C42A )
    RTL 
}

string_06C45B `[DEF] I can't tell, but[N] something's suspicious...[END]`

string_06C486 `[DEF] [NAM:0] checked out the[N][PAL:2] Wall[PAL:0].[FIN][PAU:14] There was a hidden[N] passage on[N] the other side![END]`