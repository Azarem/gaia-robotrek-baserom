---------------------------------------------

actor_04D16C [
  actor < #00, #00, #68, #00, #00, {

  code_04D171:
    COP [delay_frames] ( #$02F8 )
    COP [repeat_begin] ( #$0040 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]

  loc_04D187:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_04D187
} >
]