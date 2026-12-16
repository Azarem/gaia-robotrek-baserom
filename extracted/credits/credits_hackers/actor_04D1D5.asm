?BANK 04

?INCLUDE 'actor_04D21C'

---------------------------------------------

actor_04D1D5 [
  actor < #01, #00, #48, #00, #00, {

  code_04D1DA:
    COP [repeat_begin] ( #$0003 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #15, #08 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #13, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0F, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #17, #06 )
    COP [wait_anim_frames]
    JMP $&actor_04D21C.code_04D263
} >
]