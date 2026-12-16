---------------------------------------------

actor_0CA433 [
  actor < #00, #00, #68, #00, #00, {

  code_0CA438:
    COP [gate_flag] ( #$819B )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_anim] ( #21 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0014 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd_vy] ( #21, #58, #14 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8002 )
    COP [mark_resume]
    RTL 
} >
]