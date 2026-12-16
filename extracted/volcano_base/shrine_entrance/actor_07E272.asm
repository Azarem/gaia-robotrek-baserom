---------------------------------------------

actor_07E272 [
  actor < #00, #00, #49, #00, #00, {

  code_07E277:
    COP [gate_flag_expr] ( #$1097, #$834A )

  code_07E27D:
    COP [branch_if_flag] ( #$8002, &code_07E2A6 )
    COP [wait_facing] ( &code_07E27D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_07E294 )
    BRA code_07E27D
} >
]

code_07E294 {
    COP [set_anim_spd] ( #0C, #03 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0001 )
    BRA code_07E27D
}

code_07E2A6 {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}