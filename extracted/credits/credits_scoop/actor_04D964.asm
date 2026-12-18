?BANK 04

?INCLUDE 'actor_04D8A9'

---------------------------------------------

actor_04D964 [
  actor < #00, #00, #48, #00, #00, {

  code_04D969:
    STZ $09C0
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D974
    RTL 

  loc_04D974:
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd_vy] ( #05, #09, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #78 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #78 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim_spd] ( #03, #90 )
    COP [wait_anim_frames]
    JMP $&actor_04D8A9.code_04D90D
} >
]