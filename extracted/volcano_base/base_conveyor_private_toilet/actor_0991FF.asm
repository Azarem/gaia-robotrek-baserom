---------------------------------------------

actor_0991FF [
  actor < #00, #00, #68, #00, #00, {

  code_099204:
    COP [yield]
    COP [branch_if_flag] ( #$8001, &code_099204 )
    COP [branch_if_at_xy_facing] ( #17, #19, #FF, &code_099215 )
    BRA code_099204
} >
]

code_099215 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_2] ( #1B )
    COP [spawn_child_w] ( #23, #08, #00 )
    COP [child_wait]
    COP [queue_sfx_3] ( #1F )
    LDA #$0020
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$8001 )
    COP [unmask_input] ( #$FFF0 )
    COP [branch_if_flag] ( #$0091, &code_099241 )
    COP [set_flag] ( #$0091 )
    BRA code_099204
}

code_099241 {
    COP [set_flag] ( #$8091 )
    BRA code_099204
}