---------------------------------------------

actor_0CDE1B [
  actor < #00, #00, #69, #00, #01, {

  code_0CDE20:
    COP [set_interact] ( &code_0CDE36 )
} >
]

code_0CDE24 {
    COP [yield]
    BRA code_0CDE24
}

code_0CDE28 {
    COP [queue_sfx_2] ( #27 )
    COP [request_map] ( #$01A3, #08, #00, #1A, #07 )
    COP [mark_resume]
    RTL 
}

code_0CDE36 {
    COP [branch_if_focus_id] ( #57, &code_0CDE41 )
    COP [queue_player_script] ( #09, #$0000 )
    RTL 
}

code_0CDE41 {
    COP [branch_if_flag] ( #$012F, &code_0CDE55 )
    COP [show_dialog] ( &string_0CDE5F )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CDE28 )
    RTL 
}

code_0CDE55 {
    COP [show_dialog] ( &string_0CDE79 )
    COP [set_resume] ( @code_0CDE24 )
    RTL 
}

string_0CDE5F `[DEF] [NAM:0][N] entered the Password.[END]`

string_0CDE79 `[DEF] ...????...[END]`