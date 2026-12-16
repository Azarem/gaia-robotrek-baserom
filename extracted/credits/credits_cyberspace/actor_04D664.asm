---------------------------------------------

actor_04D664 [
  actor < #10, #00, #48, #00, #00, {

  code_04D669:
    COP [repeat_begin] ( #$0004 )
    COP [set_anim_spd] ( #10, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #30 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #20 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04D697
    RTL 

  loc_04D697:
    COP [set_anim_vy] ( #18, #01 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #1B, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #15, #02, #14 )
    COP [wait_anim_frames]
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]