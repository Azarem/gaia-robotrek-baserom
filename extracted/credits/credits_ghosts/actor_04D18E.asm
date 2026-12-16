---------------------------------------------

actor_04D18E [
  actor < #0E, #00, #68, #00, #00, {

  code_04D193:
    COP [delay_frames] ( #$02F8 )
    COP [repeat_begin] ( #$0040 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [mark_resume]
    RTL 
} >
]