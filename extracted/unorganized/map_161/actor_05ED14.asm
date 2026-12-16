---------------------------------------------

actor_05ED14 [
  actor < #00, #00, #60, #00, #00, {

  code_05ED19:
    STZ $30
    COP [screen_shake] ( #01, #10, #20, #E0, #10, #80, #20, #E0, #10, #80 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8321 )
    COP [show_dialog] ( &string_05ED46 )
    COP [delay_frames] ( #$00F0 )
    COP [set_flag] ( #$818D )
    COP [request_map] ( #$00D9, #01, #01, #1B, #14 )
    COP [mark_resume]
    RTL 
} >
]

string_05ED46 `[POS:8,13][BOX:C,3,FF][DLY:1][SFX:0]Memorial Photo`