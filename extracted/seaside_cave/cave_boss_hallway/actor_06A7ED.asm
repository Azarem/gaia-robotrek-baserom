---------------------------------------------

actor_06A7ED [
  actor < #00, #00, #49, #00, #00, {

  code_06A7F2:
    COP [gate_flag_expr] ( #$1039, #$803A )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$803A )
    COP [set_anim_spd_vx] ( #0A, #08, #02 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_anim_spd_vx] ( #0A, #08, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #04, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_tile_at] ( #00, #$FDFF )
    COP [set_anim_spd_vy] ( #09, #02, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]