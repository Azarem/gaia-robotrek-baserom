---------------------------------------------

actor_04D99E [
  actor < #00, #00, #48, #00, #00, {

  code_04D9A3:
    COP [load_spritemap] ( @spritemap_12B000, #00 )
    COP [set_anim_spd_vy] ( #19, #30, #16 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #19, #06 )
    COP [wait_anim_frames]
    COP [set_anim_vxy] ( #19, #04, #11 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #19, #06 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0008 )
    COP [set_anim_vxy] ( #19, #12, #13 )
    COP [wait_anim_done]
    COP [set_anim_vxy] ( #1A, #12, #13 )
    COP [wait_anim_done]
    COP [set_anim_vxy] ( #18, #12, #13 )
    COP [wait_anim_done]
    COP [set_anim_vxy] ( #1B, #12, #13 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
} >
]