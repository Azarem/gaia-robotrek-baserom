?BANK 04

?INCLUDE 'credit_functions'

---------------------------------------------

actor_04CC67 [
  actor < #00, #00, #68, #00, #00, {

  code_04CC6C:
    COP [spawn_render_child] ( @code_04CC9E )
    COP [gosub] ( &credit_functions.code_04CDFB )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0003 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [delay_frames] ( #$0280 )
    COP [request_map] ( #$01C8, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

code_04CC9E {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    STZ $09C0
    COP [delay_frames] ( #$0040 )
    COP [camera_scroll] ( #00, #10, #00, #11 )
    COP [delay_frames] ( #$0280 )
    INC $09C0
    COP [camera_scroll] ( #01, #F0, #00, #11 )
    COP [delay_frames] ( #$0280 )
    INC $09C0
    COP [delay_frames] ( #$01E0 )
    COP [camera_scroll] ( #01, #10, #00, #11 )
    COP [delay_frames] ( #$0140 )
    INC $09C0
    COP [mark_resume]
    RTL 
}