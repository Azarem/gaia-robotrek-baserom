---------------------------------------------

actor_04D5C6 [
  actor < #10, #00, #48, #00, #00, {

  code_04D5CB:
    STZ $09C0
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #13, #40 )
    COP [wait_anim_frames]
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D5E5
    RTL 

  loc_04D5E5:
    COP [set_anim_spd_vy] ( #19, #02, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]