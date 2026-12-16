---------------------------------------------

actor_0ABF98 [
  actor < #00, #00, #69, #80, #00, {

  code_0ABF9D:
    COP [gate_flag] ( #$8372 )
    COP [set_interact] ( &code_0ABFA8 )
    COP [mark_resume]
    RTL 
} >
]

code_0ABFA8 {
    COP [queue_player_script] ( #01, &code_0ABFAE )
    RTL 
}

code_0ABFAE {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_2] ( #0F )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #1F, #3B, #06 )
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_3] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [queue_sfx_2] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$8372 )
    COP [set_flag] ( #$8373 )
    COP [set_flag] ( #$8374 )
    COP [set_flag] ( #$8375 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}