---------------------------------------------

actor_0785CE [
  actor < #00, #00, #49, #00, #00, {

  code_0785D3:
    COP [gate_flag_expr] ( #$1048, #$8049 )

  loc_0785D9:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8003, &code_0785E6 )
    BRA loc_0785D9
} >
]

code_0785E6 {
    COP [set_anim_spd_vy] ( #08, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1E, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1F, #14 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8004 )

  loc_078610:
    COP [branch_if_flag] ( #$8005, &code_07861D )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA loc_078610
}

code_07861D {
    COP [set_anim_spd] ( #03, #0A )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #17, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #1B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #18, #08, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}