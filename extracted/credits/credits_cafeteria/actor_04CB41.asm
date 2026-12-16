?BANK 04

?INCLUDE 'credit_functions'

---------------------------------------------

actor_04CB41 [
  actor < #00, #00, #68, #00, #00, {

  code_04CB46:
    COP [spawn_render_child] ( @code_04CB78 )
    COP [gosub] ( &credit_functions.code_04CDFB )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0001 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [delay_frames] ( #$01E0 )
    COP [request_map] ( #$01C3, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

code_04CB78 {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    STZ $09C0
    COP [delay_frames] ( #$00B4 )
    INC $09C0
    COP [delay_frames] ( #$00B4 )
    COP [camera_scroll] ( #00, #F4, #00, #11 )
    COP [mark_resume]
    RTL 
}