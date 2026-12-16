---------------------------------------------

actor_08882F [
  actor < #00, #00, #69, #00, #01, {

  code_088834:
    COP [gate_flag] ( #$00CE )
    COP [gate_flag] ( #$8386 )
    COP [set_interact] ( &code_088850 )
    COP [mark_resume]
    RTL 
} >
]

code_088843 {
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #1F, #07, #03 )
    COP [destroy_self]
    RTL 
}

code_088850 {
    COP [queue_player_script] ( #09, &code_088856 )
    RTL 
}

code_088856 {
    COP [show_dialog] ( &string_088872 )
    COP [queue_sfx_2] ( #0D )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #1F, #07, #03 )
    COP [set_flag] ( #$80CF )
    COP [set_flag] ( #$8386 )
    COP [destroy_self]
    RTL 
}

string_088872 `[DEF] [NAM:0] finds the[N][PAL:2] Fireplace[PAL:0].[N] Somehow he removes[N] the grating.[END]`