?BANK 04

?INCLUDE 'actor_04DEB4'

---------------------------------------------

actor_04E066 [
  actor < #00, #00, #48, #00, #00, {

  code_04E06B:
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04E076
    RTL 

  loc_04E076:
    COP [walk_to_y] ( #04, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E076

  loc_04E083:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04E092 )
    INC $09C0
    JMP $&actor_04DEB4.code_04DF09
} >
]

string_04E092 `[CLR][DLY:5][SFX:0][TPL:1][NAM:0], you're safe.[N]I'm so glad...[PAU:B4][ESC]`