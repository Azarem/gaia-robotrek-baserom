---------------------------------------------

actor_04D14A [
  actor < #08, #00, #68, #00, #00, {

  code_04D14F:
    COP [delay_frames] ( #$0244 )
    COP [repeat_begin] ( #$0040 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]

  loc_04D165:
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    BRA loc_04D165
} >
]