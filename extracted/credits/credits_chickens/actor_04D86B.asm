---------------------------------------------

actor_04D86B [
  actor < #00, #00, #48, #00, #00, {

  loc_04D870:
    COP [wander_rect] ( #14, #1C, #05, #07 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    LDA $09C0
    CMP #$0002
    BNE loc_04D870
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]