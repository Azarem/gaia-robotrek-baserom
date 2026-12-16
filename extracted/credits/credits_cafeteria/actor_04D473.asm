---------------------------------------------

actor_04D473 [
  actor < #00, #00, #48, #00, #00, {

  loc_04D478:
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    LDA $09C0
    BEQ loc_04D478
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]