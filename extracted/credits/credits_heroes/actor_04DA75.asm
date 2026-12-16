---------------------------------------------

actor_04DA75 [
  actor < #00, #00, #68, #00, #00, {

  code_04DA7A:
    STZ $09C6
    COP [mark_resume]
    LDA $09C6
    BNE loc_04DA85
    RTL 

  loc_04DA85:
    LDA #$2000
    TRB $06
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]