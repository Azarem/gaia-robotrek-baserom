---------------------------------------------

actor_09808F [
  actor < #00, #00, #49, #00, #00, {

  code_098094:
    COP [gate_flag] ( #$8092 )
    COP [branch_if_map] ( #$0083, &code_0980C0 )

  code_09809E:
    COP [mark_resume]
    COP [wait_facing] ( &code_09809E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_0980B1 )
    BRA code_09809E
} >
]

code_0980B1 {
    COP [set_anim_spd_vy] ( #09, #08, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0980C0 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vy] ( #08, #05, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}