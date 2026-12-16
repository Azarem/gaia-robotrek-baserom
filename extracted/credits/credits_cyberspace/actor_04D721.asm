---------------------------------------------

actor_04D721 [
  actor < #06, #00, #48, #00, #00, {

  code_04D726:
    COP [set_sprite_priority] ( #30 )
    STZ $09C0
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D734
    RTL 

  loc_04D734:
    COP [set_anim_spd_vy] ( #07, #0C, #13 )
    COP [wait_anim_frames]
    INC $09C0

  loc_04D73E:
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA loc_04D73E
} >
]