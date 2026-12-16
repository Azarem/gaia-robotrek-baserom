---------------------------------------------

actor_04D066 [
  actor < #02, #00, #48, #20, #00, {

  loc_04D06B:
    COP [delay_frames] ( #$0010 )
    COP [set_anim_spd] ( #00, #2F )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0140 )
    BRA loc_04D06B
} >
]