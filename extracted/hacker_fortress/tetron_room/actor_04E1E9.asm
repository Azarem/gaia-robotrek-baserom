---------------------------------------------

actor_04E1E9 [
  actor < #00, #00, #48, #00, #00, {

  code_04E1EE:
    COP [mark_resume]
    LDA $09C0
    CMP #$0004
    BEQ loc_04E1F9
    RTL 

  loc_04E1F9:
    COP [walk_to_y] ( #04, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E1F9

  loc_04E206:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04E234 )
    INC $09C0
    COP [set_anim_spd] ( #00, #78 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_04E337 )
    INC $09C0

  loc_04E224:
    COP [walk_to_y] ( #04, #01, #1F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04E224

  loc_04E231:
    COP [destroy_self]
    RTL 
} >
]

string_04E234 `[CLR][DLY:5][SFX:0][TPL:2][NAM:0], good job.[N]Your ancestors are[N]happy too![PAU:78][CLR][DLY:5][SFX:0]Gateau got a power that[N]people can't handle...[PAU:78][CLR][DLY:5][SFX:0]The user gives life[N]to an invention...[PAU:50][CLR][DLY:5][SFX:0]Used well,[N]it does good.[N]Misused,it does evil..[PAU:78][CLR][DLY:5][SFX:0]Tetron is a puzzle[N]between the mind of[N]the maker and[N]the mind of the user.[PAU:B4][ESC]`

string_04E337 `[CLR][DLY:5][SFX:0][TPL:2]The flow of time will[N]cover us.[N]We must escape![PAU:B4][ESC]`