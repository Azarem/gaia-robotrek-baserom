---------------------------------------------

actor_04D080 [
  actor < #00, #00, #48, #20, #00, {

  loc_04D085:
    COP [delay_frames] ( #$0090 )
    COP [set_anim_spd] ( #03, #2F )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$00C0 )
    BRA loc_04D085
} >
]