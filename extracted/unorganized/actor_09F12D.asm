---------------------------------------------

actor_09F12D [
  actor < #00, #00, #68, #00, #00, {

  code_09F132:
    COP [gate_flag] ( #$8128 )

  loc_09F136:
    COP [yield]
    COP [branch_if_flag] ( #$8123, &code_09F140 )
    BRA loc_09F136
} >
]

code_09F140 {
    LDA #$0001
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0001 )
    BRA code_09F140
}