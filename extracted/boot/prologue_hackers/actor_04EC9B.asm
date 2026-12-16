---------------------------------------------

actor_04EC9B [
  actor < #00, #00, #48, #00, #10, {

  code_04ECA0:
    COP [adjust_pos_xy] ( #$FFE8, #$0004 )
    COP [delay_frames] ( #$02C0 )
    COP [set_anim_spd_vx] ( #1B, #09, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #20, #60 )
    COP [wait_anim_frames]

  loc_04ECBD:
    COP [set_anim_spd] ( #04, #04 )
    COP [wait_anim_frames]
    INC $09C0
    BRA loc_04ECBD
} >
]