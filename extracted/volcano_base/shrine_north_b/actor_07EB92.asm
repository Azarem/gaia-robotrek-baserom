---------------------------------------------

actor_07EB92 [
  actor < #00, #00, #49, #00, #00, {

  code_07EB97:
    COP [gate_flag] ( #$809C )
    COP [solid_on]
    COP [set_interact] ( &code_07EBD4 )
} >
]

code_07EBA1 {
    COP [wait_facing] ( &code_07EBA1 )
    COP [wander_rect] ( #15, #19, #04, #04 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07EBA1
}

code_07EBB3 {
    COP [walk_to_x] ( #06, #02, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_07EBB3

  loc_07EBC0:
    COP [walk_to_y] ( #05, #02, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07EBC0

  loc_07EBCD:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_07EBD4 {
    COP [show_dialog] ( &string_07EBE6 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$809C )
    COP [set_resume] ( @code_07EBB3 )
    RTL 
}

string_07EBE6 `[DEF]Oh, no![N]We can't go this way![N]Let's find another route![END]`