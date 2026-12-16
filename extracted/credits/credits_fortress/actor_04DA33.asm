---------------------------------------------

actor_04DA33 [
  actor < #00, #00, #4C, #00, #00, {

  code_04DA38:
    COP [load_bitmap] ( $7FD000 )
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04DA48
    RTL 

  loc_04DA48:
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #08, #13 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #78 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]