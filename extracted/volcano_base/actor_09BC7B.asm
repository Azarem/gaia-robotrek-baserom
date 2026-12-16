---------------------------------------------

actor_09BC7B [
  actor < #00, #00, #68, #00, #00, {

  code_09BC80:
    COP [gate_flag_expr] ( #$10B0, #$80B9 )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$001E )

  loc_09BC8E:
    COP [yield]
    COP [gate_flag] ( #$80B9 )
    LDA #$000C
    STA $30
    COP [camera_y_shake]
    BRA loc_09BC8E
} >
]