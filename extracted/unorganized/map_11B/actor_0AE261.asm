---------------------------------------------

actor_0AE261 [
  actor < #01, #00, #49, #00, #00, {

  code_0AE266:
    COP [gate_flag] ( #$80EC )
    COP [branch_if_flag] ( #$80EB, &code_0AE282 )
    COP [wait_flag] ( #$0005 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$8005 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
} >
]

code_0AE282 {
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0AE28B )
    RTL 
}

code_0AE28B {
    COP [walk_to_x] ( #07, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0AE28B

  loc_0AE298:
    COP [walk_to_y] ( #04, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE298

  loc_0AE2A5:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0002 )

  loc_0AE2AE:
    COP [walk_to_x] ( #07, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE2AE

  loc_0AE2BB:
    COP [walk_to_y] ( #04, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE2BB

  loc_0AE2C8:
    COP [set_tile_at] ( #00, #$F9FF )

  loc_0AE2CD:
    COP [walk_to_y] ( #04, #01, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE2CD

  loc_0AE2DA:
    COP [destroy_self]
    RTL 
}