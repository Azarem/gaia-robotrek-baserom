---------------------------------------------

actor_04D841 [
  actor < #00, #00, #48, #00, #00, {

  code_04D846:
    LDA $7F0002, X
    STA $09C2
    LDA $7F0000, X
    STA $09C4

  loc_04D854:
    COP [wander_rect] ( #14, #1C, #05, #07 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    LDA $09C0
    CMP #$0002
    BNE loc_04D854
    COP [destroy_self]
    RTL 
} >
]