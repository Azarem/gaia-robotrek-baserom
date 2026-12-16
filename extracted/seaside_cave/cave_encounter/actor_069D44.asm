---------------------------------------------

actor_069D44 [
  actor < #00, #00, #49, #00, #00, {

  code_069D49:
    COP [gate_flag] ( #$802A )
    COP [solid_on]

  loc_069D4F:
    COP [branch_if_flag] ( #$8001, &code_069D5C )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_069D4F
} >
]

code_069D5C {
    COP [set_anim_spd] ( #0D, #0A )
    COP [wait_anim_frames]

  loc_069D62:
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_069D6F )
    BRA loc_069D62
}

code_069D6F {
    COP [solid_off]
    COP [set_anim_spd_vx] ( #1A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #18, #04, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}