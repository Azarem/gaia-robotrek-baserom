?BANK 0C

---------------------------------------------

actor_0CECF0 [
  actor < #00, #00, #48, #00, #00, {

  code_0CECF5:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_0CECFE )
    RTL 
} >
]

code_0CECFE {
    COP [walk_to_x] ( #07, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CECFE

  loc_0CED0B:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0006 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CED30 )

  loc_0CED1C:
    COP [walk_to_x] ( #07, #01, #03 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CED1C

  loc_0CED29:
    COP [set_flag] ( #$8007 )
    COP [destroy_self]
    RTL 
}

string_0CED30 `[CLR][SFX:0][DLY:5][TPL:3]...What a woman![N][PAU:1E]What is the smell[N]of a scoop!?[PAU:78][DES]`

code_0CED64 {
    COP [mask_input] ( #$FF50 )
}

code_0CED68 {
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [return]
}

code_0CED81 {
    COP [combat_result_poll] ( #08 )
    LDA #$0201
    TSB $06
    COP [return]
}

code_0CED8B {
    COP [delay_frames] ( #$001E )
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [return]
}