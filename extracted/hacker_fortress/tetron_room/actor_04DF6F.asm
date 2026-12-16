?BANK 04

?INCLUDE 'actor_04DEB4'

---------------------------------------------

actor_04DF6F [
  actor < #00, #00, #48, #00, #00, {

  code_04DF74:
    COP [mark_resume]
    LDA $09C0
    CMP #$0001
    BEQ loc_04DF7F
    RTL 

  loc_04DF7F:
    COP [walk_to_y] ( #04, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04DF7F

  loc_04DF8C:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04DFD5 )
    INC $09C0
    JMP $&actor_04DEB4.code_04DEF0
} >
]

code_04DF9B {
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0007
    BEQ loc_04DFC3
    RTL 

  loc_04DFC3:
    COP [set_anim_spd_vy] ( #05, #04, #01 )
    COP [wait_anim_frames]
    COP [request_map] ( #$0174, #04, #01, #00, #00 )
    COP [mark_resume]
    RTL 
}

string_04DFD5 `[POS:5,13][BOX:C,4,FF][DLY:5][SFX:0][TPL:3][NAM:0]![N]What are you doing?[PAU:78][CLR][DLY:5][SFX:0]What?[PAU:28] Did you get the[N]Hacker's boss?![N][PAU:50]I'm impressed![PAU:78][CLR][DLY:5][SFX:0]You can do anything[N]if you try. I thought[N]you were unreliable.[PAU:B4][ESC]`