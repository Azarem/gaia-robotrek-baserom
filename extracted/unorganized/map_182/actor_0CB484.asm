---------------------------------------------

actor_0CB484 [
  actor < #00, #00, #49, #00, #00, {

  code_0CB489:
    COP [gate_flag] ( #$8141 )

  loc_0CB48D:
    COP [branch_if_flag] ( #$8141, &code_0CB4A7 )
    COP [branch_if_flag] ( #$8001, &code_0CB4A0 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_0CB48D
} >
]

code_0CB4A0 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CB48D
}

code_0CB4A7 {
    COP [walk_to_x] ( #1B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CB4A7

  loc_0CB4B4:
    COP [walk_to_y] ( #18, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB4B4

  loc_0CB4C1:
    COP [destroy_self]
    RTL 
}