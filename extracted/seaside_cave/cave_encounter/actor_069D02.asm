---------------------------------------------

actor_069D02 [
  actor < #00, #00, #49, #00, #00, {

  code_069D07:
    COP [gate_flag] ( #$802A )
    COP [solid_on]

  loc_069D0D:
    COP [branch_if_flag] ( #$8001, &code_069D1A )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_069D0D
} >
]

code_069D1A {
    COP [set_anim_spd] ( #0D, #0A )
    COP [wait_anim_frames]

  loc_069D20:
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_069D2D )
    BRA loc_069D20
}

code_069D2D {
    COP [solid_off]
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #1B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #18, #04, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}