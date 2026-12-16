?BANK 04

?INCLUDE 'actor_04D21C'

---------------------------------------------

actor_04D1AC [
  actor < #03, #00, #48, #00, #00, {

  code_04D1B1:
    COP [repeat_begin] ( #$0003 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #17, #08 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [set_anim_spd] ( #0F, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1B, #13 )
    COP [wait_anim_frames]
    JMP $&actor_04D21C.code_04D263
} >
]