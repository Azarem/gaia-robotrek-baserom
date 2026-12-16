---------------------------------------------

actor_07D6BE [
  actor < #01, #00, #49, #00, #00, {

  code_07D6C3:
    COP [gate_flag_expr] ( #$108A, #$808E )
    COP [solid_on]
    COP [mark_resume]
    COP [branch_if_rel_xy_facing] ( #00, #FF, #00, &code_07D6D5 )
    RTL 
} >
]

code_07D6D5 {
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8321 )
    COP [set_anim_spd_vy] ( #05, #06, #11 )
    COP [wait_anim_frames]
    COP [request_map] ( #$0079, #04, #00, #17, #0C )
    COP [set_flag] ( #$808E )
    COP [mark_resume]
    RTL 
}