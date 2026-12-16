---------------------------------------------

actor_04D6B2 [
  actor < #00, #00, #48, #00, #00, {

  code_04D6B7:
    COP [repeat_begin] ( #$0004 )
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim_vx] ( #0A, #02 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim_spd] ( #20, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #20, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04D707
    RTL 

  loc_04D707:
    COP [set_anim_spd] ( #0D, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #15, #08, #14 )
    COP [wait_anim_frames]

  loc_04D71A:
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    BRA loc_04D71A
} >
]