---------------------------------------------

actor_068A05 [
  actor < #00, #00, #69, #80, #00, {

  code_068A0A:
    COP [set_interact] ( &code_068A54 )

  code_068A0E:
    COP [yield]
    COP [branch_if_flag] ( #$8035, &code_068A0E )
    COP [branch_if_flag] ( #$0033, &code_068A0E )
    COP [branch_if_in_rect] ( #7F, #$0C11, #$0C1D, &code_068A26 )
    RTL 
} >
]

code_068A26 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #13 )
    LDA #$000A
    STA $30
    COP [camera_y_shake]
    COP [repeat_yield]
    COP [delay_frames] ( #$0030 )
    COP [show_dialog] ( &string_068A93 )
    COP [set_flag] ( #$8035 )
    COP [set_flag] ( #$8341 )
    COP [unmask_input] ( #$FF50 )
    BRA code_068A0E
}

code_068A54 {
    COP [show_dialog] ( &string_068A59 )
    RTL 
}

string_068A59 `[DEF][PAL:2] Swift Current Ahead.[N] Use Caution![N][N] Rococo Rapids Group[PAL:0][END]`

string_068A93 `[DEF] Somewhere the sound of[N] a bomb resounded.[END]`