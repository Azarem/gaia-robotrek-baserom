?BANK 09

?INCLUDE 'actor_09B22A'

---------------------------------------------

actor_09B269 [
  actor < #00, #00, #69, #00, #01, {

  code_09B26E:
    COP [gate_flag] ( #$00BA )
    COP [set_interact] ( &code_09B2AF )
    STZ $22

  code_09B278:
    COP [yield]
    COP [branch_if_flags] ( #$2001, #$0002, &code_09B283 )
    RTL 
} >
]

code_09B283 {
    COP [set_flag] ( #$80B0 )
    COP [mask_input] ( #$FF50 )
    COP [spawn_effect] ( #04, #32, #09, #34, #10 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #02, #1D, #30, #06, #31 )
    COP [unmask_input] ( #$FF50 )
    COP [set_interact] ( #$0000 )

  loc_09B2A4:
    COP [yield]
    LDA #$000C
    STA $30
    COP [camera_y_shake]
    BRA loc_09B2A4
}

code_09B2AF {
    COP [branch_if_companions] ( #$0002, &actor_09B22A.code_09B264 )
    COP [queue_player_script] ( #01, &code_09B278 )
    COP [queue_sfx_3] ( #0F )
    COP [branch_if_flag] ( #$0001, &code_09B2D4 )
    COP [set_flag] ( #$0002 )
    INC $22
    LDA $22
    CMP #$0002
    BNE code_09B2D4
    COP [set_flag] ( #$8002 )
}

code_09B2D4 {
    RTL 
}