---------------------------------------------

actor_0CD394 [
  actor < #00, #00, #68, #00, #00, {

  code_0CD399:
    COP [gate_flag] ( #$8146 )
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_0CD3A7 )
    RTL 
} >
]

code_0CD3A7 {
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$8146 )
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}