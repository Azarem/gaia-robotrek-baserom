?BANK 04

---------------------------------------------

actor_04ECF9 [
  actor < #00, #00, #48, #00, #00, {

  code_04ECFE:
    COP [adjust_pos_xy] ( #$0008, #$0004 )
    COP [delay_frames] ( #$0060 )
    COP [set_anim_spd_vx] ( #06, #05, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #04, #06 )
    COP [wait_anim_frames]
} >
]

code_04ED15 {
    COP [repeat_begin] ( #$0002 )
    COP [set_anim_spd] ( #10, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #40 )
    COP [wait_anim_frames]
    COP [repeat_yield]
}

code_04ED27 {
    COP [set_anim_spd] ( #02, #60 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #20, #90 )
    COP [wait_anim_frames]

  loc_04ED39:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_04ED39
}