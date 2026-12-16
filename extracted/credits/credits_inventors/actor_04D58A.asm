---------------------------------------------

actor_04D58A [
  actor < #00, #00, #48, #00, #00, {

  code_04D58F:
    COP [set_anim_spd] ( #14, #08 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$000A )
    COP [set_anim_spd] ( #13, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #04 )
    COP [wait_anim_frames]
    COP [repeat_yield]

  loc_04D5B3:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_04D5B3
} >
]