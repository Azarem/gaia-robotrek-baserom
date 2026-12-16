---------------------------------------------

actor_07D7FF [
  actor < #01, #00, #49, #00, #00, {

  code_07D804:
    COP [gate_flag] ( #$8092 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_07D811 )
    RTL 
} >
]

code_07D811 {
    COP [set_anim_spd_vy] ( #08, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #05, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}