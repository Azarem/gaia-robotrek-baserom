---------------------------------------------

actor_0CEC46 [
  actor < #00, #00, #48, #00, #00, {

  code_0CEC4B:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0CEC54 )
    RTL 
} >
]

code_0CEC54 {
    COP [walk_to_x] ( #07, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CEC54

  loc_0CEC61:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8002 )
    COP [wait_flag] ( #$0003 )

  loc_0CEC6E:
    COP [walk_to_x] ( #07, #01, #03 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CEC6E

  loc_0CEC7B:
    COP [set_flag] ( #$8004 )
    COP [destroy_self]
    RTL 
}