---------------------------------------------

actor_078546 [
  actor < #00, #00, #49, #00, #00, {

  code_07854B:
    COP [gate_flag_expr] ( #$1048, #$8049 )

  loc_078551:
    COP [branch_if_flag] ( #$8002, &code_07855E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_078551
} >
]

code_07855E {
    COP [set_tile_at] ( #00, #$FD01 )
    COP [play_music_fade] ( #0D )
    COP [set_anim_spd_vy] ( #08, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8003 )

  loc_078584:
    COP [branch_if_flag] ( #$8004, &code_078591 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_078584
}

code_078591 {
    COP [set_anim_spd] ( #1C, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1D, #14 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8005 )
    COP [set_anim_spd] ( #02, #0A )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0E, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #0A )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #16, #14 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #1A, #02, #12 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8049 )
    COP [set_anim_spd_vy] ( #18, #10, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}