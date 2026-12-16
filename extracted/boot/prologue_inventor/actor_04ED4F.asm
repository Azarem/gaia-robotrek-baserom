---------------------------------------------

actor_04ED4F [
  actor < #00, #00, #48, #00, #00, {

  code_04ED54:
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #13, #0B, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0F, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0E, #FF )
    COP [wait_anim_frames]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04ED76
    RTL 

  loc_04ED76:
    COP [destroy_self]
    RTL 
} >
]