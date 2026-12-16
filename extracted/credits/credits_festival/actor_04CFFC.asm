---------------------------------------------

actor_04CFFC [
  actor < #01, #00, #48, #00, #00, {

  code_04D001:
    STZ $09C0
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D00C
    RTL 

  loc_04D00C:
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]