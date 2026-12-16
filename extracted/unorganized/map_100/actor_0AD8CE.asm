---------------------------------------------

actor_0AD8CE [
  actor < #02, #00, #69, #00, #01, {

  code_0AD8D3:
    COP [set_interact] ( &code_0AD8FF )

  loc_0AD8D7:
    COP [mark_resume]
    COP [branch_if_flags] ( #$1005, #$0006, &code_0AD8E2 )
    RTL 
} >
]

code_0AD8E2 {
    COP [show_dialog] ( &string_0AD9AB )
    COP [set_flag] ( #$8006 )
    RTL 
}

code_0AD8EB {
    COP [delay_frames] ( #$0006 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #04, #3F, #19, #06 )
    COP [unmask_input] ( #$FF50 )
    BRA loc_0AD8D7
}

code_0AD8FF {
    COP [branch_if_flag] ( #$00E9, &code_0AD937 )
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #05, #3F, #19, #06 )
    COP [branch_if_flag] ( #$8457, &code_0AD92B )
    COP [queue_player_script] ( #07, &code_0AD91F )
    RTL 
}

code_0AD91F {
    COP [show_dialog] ( &string_0AD944 )
    STZ $30
    COP [give_reward] ( #$C057 )
    BRA code_0AD8EB
}

code_0AD92B {
    COP [queue_player_script] ( #06, &code_0AD931 )
    RTL 
}

code_0AD931 {
    COP [show_dialog] ( &string_0AD944 )
    BRA code_0AD8EB
}

code_0AD937 {
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_0AD97A )
    COP [set_flag] ( #$0002 )
    RTL 
}

string_0AD944 `[DEF] [NAM:0] found a book.[N] The [PAL:2]Cyberjack[PAL:0] was[N] described there.[END]`

string_0AD97A `[DEF]Hey, that's important[N]research information.[N]Don't touch it![END]`

string_0AD9AB `[DEF][PAL:3] A test! A test![N] I'm so happy![N] A test! A test![N] I'm so glad![PAL:0]`