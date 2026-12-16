---------------------------------------------

actor_0CEC82 [
  actor < #00, #00, #48, #00, #00, {

  code_0CEC87:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_0CEC90 )
    RTL 
} >
]

code_0CEC90 {
    COP [walk_to_x] ( #07, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CEC90

  loc_0CEC9D:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CECBA )
    COP [set_flag] ( #$8006 )

  loc_0CECAA:
    COP [walk_to_x] ( #07, #01, #00 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CECAA

  loc_0CECB7:
    COP [destroy_self]
    RTL 
}

string_0CECBA `[CLR][SFX:0][DLY:5][TPL:4]What a whiner!![N]Hurry, or we'll[N]lose the scoop!![PAU:64][DES]`