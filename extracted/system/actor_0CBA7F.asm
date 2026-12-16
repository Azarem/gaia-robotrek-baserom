!L_INIDISP                      002100

---------------------------------------------

actor_0CBA7F [
  actor < #00, #00, #69, #00, #00, {

  code_0CBA84:
    COP [gate_flag] ( #$8143 )
    COP [branch_if_flag] ( #$8145, &code_0CBAF0 )

  loc_0CBA8E:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_0CBA9B )
    BRA loc_0CBA8E
} >
]

code_0CBA9B {
    LDA #$2000
    TRB $06
    COP [repeat_begin] ( #$003C )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CBB2E )
    COP [queue_sfx_2] ( #0C )
    COP [repeat_begin] ( #$003C )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    COP [queue_sfx_3] ( #0B )
    COP [camera_scroll] ( #00, #00, #F8, #07 )
    COP [set_flag] ( #$8145 )
    COP [delay_frames] ( #$0078 )
    COP [request_map] ( #$01B8, #03, #00, #07, #1A )
    COP [mark_resume]
    RTL 
}

code_0CBAF0 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0002 )
    SEP #$20
    LDA #$80
    STA $L_INIDISP
    REP #$20
    COP [camera_scroll] ( #00, #00, #0F, #0F )
    COP [delay_frames] ( #$003C )
    SEP #$20
    LDA #$0F
    STA $L_INIDISP
    REP #$20
    COP [camera_return] ( #07 )
    COP [queue_sfx_2] ( #1F )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$8143 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CBB2E `[DEF][TPL:D]Really. A good job.[N][PAU:14]Never be fooled[N]by a fake.[FIN]After coming this far...[N][PAU:14]I'll take you to a[N]suitable place.[N][PAU:1E]Take a break there.[END]`