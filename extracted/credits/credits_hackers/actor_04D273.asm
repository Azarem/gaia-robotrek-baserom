---------------------------------------------

actor_04D273 [
  actor < #00, #00, #48, #00, #00, {

  code_04D278:
    STZ $09C0
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D283
    RTL 

  loc_04D283:
    COP [set_anim_spd_vx] ( #06, #09, #12 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]