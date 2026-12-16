?BANK 04

?INCLUDE 'actor_04DEB4'

---------------------------------------------

actor_04E0B4 [
  actor < #00, #00, #48, #00, #00, {

  code_04E0B9:
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ loc_04E0C4
    RTL 

  loc_04E0C4:
    COP [walk_to_y] ( #04, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E0C4

  loc_04E0D1:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04E11E )
    INC $09C0
    JMP $&actor_04DEB4.code_04DF22
} >
]

code_04E0E0 {
    COP [walk_to_y] ( #04, #01, #1E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04E0E0

  loc_04E0ED:
    COP [delay_frames] ( #$0100 )
    COP [adjust_pos_x] ( #$0010 )

  loc_04E0F5:
    COP [walk_to_y] ( #04, #01, #1B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E0F5

  loc_04E102:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04E1A1 )
    INC $09C0

  loc_04E10E:
    COP [walk_to_y] ( #04, #01, #1F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E10E

  loc_04E11B:
    COP [destroy_self]
    RTL 
}

string_04E11E `[CLR][DLY:5][SFX:0][TPL:4]Good job! I'm happy[N][NAM:0].[N]A great scoop![PAU:64][CLR][DLY:5][SFX:0]Headline![N][PAL:2]Rococo Boy Saves World![N][PAL:0][PAU:3C]How about that?[PAU:78][CLR][DLY:5][SFX:0][TPL:3]...Are you really[N][PAU:3C]a reporter?[PAU:B4][ESC]`

string_04E1A1 `[CLR][DLY:5][SFX:0][TPL:4]Wait! What are you[N]doing! Just hurry!![PAU:78][CLR][DLY:5][SFX:0][TPL:3]But ...the ...[N]that ...Tetron?[PAU:B4][ESC]`