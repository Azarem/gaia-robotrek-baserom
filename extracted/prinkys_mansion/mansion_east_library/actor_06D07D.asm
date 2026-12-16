---------------------------------------------

actor_06D07D [
  actor < #00, #00, #69, #00, #01, {

  code_06D082:
    COP [set_interact] ( &code_06D0E3 )
    COP [set_flag] ( #$0321 )
    COP [branch_if_flag] ( #$8180, &code_06D0D0 )
    COP [branch_if_flag] ( #$006D, &code_06D0D0 )
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect] ( #17, #01, #01 )
    COP [delay_frames] ( #$003C )
    COP [unmask_input] ( #$FF50 )

  code_06D0A7:
    COP [queue_sfx_3] ( #10 )
    COP [draw_tile_at] ( #FC, #03, #E0 )
    COP [draw_tile_at] ( #FD, #03, #E1 )
    COP [draw_tile_at] ( #FE, #03, #E2 )
    COP [draw_tile_at] ( #FC, #04, #E5 )
    COP [draw_tile_at] ( #FD, #04, #E6 )
    COP [draw_tile_at] ( #FE, #04, #E7 )
    COP [set_flag] ( #$8180 )
    COP [set_flag] ( #$8001 )
} >
]

code_06D0D0 {
    COP [yield]
    BRA code_06D0D0

  code_06D0D4:
    COP [set_flag] ( #$806D )
    COP [request_map] ( #$0046, #06, #01, #17, #29 )
    COP [mark_resume]
    RTL 
}

code_06D0E3 {
    COP [queue_player_script] ( #06, &code_06D0E9 )
    RTL 
}

code_06D0E9 {
    COP [branch_if_flag] ( #$8001, &code_06D10D )
    COP [branch_if_flag] ( #$8180, &code_06D103 )
    COP [show_dialog] ( &string_06D117 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_06D0D4 )
    RTL 
}

code_06D103 {
    COP [show_dialog] ( &string_06D117 )
    COP [set_resume] ( @code_06D0A7 )
    RTL 
}

code_06D10D {
    COP [show_dialog] ( &string_06D117 )
    COP [set_resume] ( @code_06D0D0 )
    RTL 
}

string_06D117 `[DEF] [NAM:0] read the book.[END]`