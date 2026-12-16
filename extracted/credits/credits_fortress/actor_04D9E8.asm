---------------------------------------------

actor_04D9E8 [
  actor < #00, #00, #48, #00, #00, {

  code_04D9ED:
    COP [set_tile_at] ( #00, #$FDFE )
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D9FA
    RTL 

  loc_04D9FA:
    COP [set_anim_spd] ( #03, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #03, #12 )
    COP [wait_anim_frames]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04DA12
    RTL 

  loc_04DA12:
    COP [set_anim_spd_vy] ( #00, #C0, #13 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #78 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]