---------------------------------------------

actor_0CEBC7 [
  actor < #00, #00, #48, #00, #00, {

  code_0CEBCC:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0CEBD5 )
    RTL 
} >
]

code_0CEBD5 {
    COP [walk_to_x] ( #07, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CEBD5

  loc_0CEBE2:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0002 )
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_0CEC09 )
    COP [set_flag] ( #$8003 )

  loc_0CEBF9:
    COP [walk_to_x] ( #07, #01, #00 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CEBF9

  loc_0CEC06:
    COP [destroy_self]
    RTL 
}

string_0CEC09 `[CLR][SFX:0][DLY:5][TPL:2]Not...[PAU:1E] Not like that![N]...[PAU:14]But...[PAU:1E]Anyway, [N][PAU:1E]let's go![PAU:64][DES]`