---------------------------------------------

actor_0AC9AE [
  actor < #00, #00, #49, #00, #00, {

  code_0AC9B3:
    COP [gate_flag] ( #$80E6 )

  loc_0AC9B7:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8004, &code_0AC9C6 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0AC9B7
} >
]

code_0AC9C6 {
    COP [walk_to_y] ( #04, #11, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0AC9C6

  loc_0AC9D3:
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC9D3

  loc_0AC9E0:
    COP [walk_to_y] ( #04, #11, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC9E0

  loc_0AC9ED:
    COP [destroy_self]
    RTL 
}