?BANK 04

?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_0B8000'
?INCLUDE 'credit_functions'
?INCLUDE 'credit_strings_02FCFC'

---------------------------------------------

actor_04CD6E [
  actor < #00, #00, #68, #00, #00, {

  code_04CD73:
    COP [spawn_render_child] ( @code_04CDBF )
    COP [gosub] ( &credit_functions.code_04CDFB )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0001 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [delay_frames] ( #$0010 )
    LDY #$&credit_strings_02FCFC.consolestring_02FF39
    JSL $@chunk_0B8000.code_0BCCD5
    LDY #$&credit_strings_02FCFC.consolestring_02FE93
    JSL $@chunk_0B8000.code_0BCCD5
    COP [gosub] ( &credit_functions.code_04CE94 )
    COP [delay_frames] ( #$0618 )
    COP [request_map] ( #$00BE, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

code_04CDBF {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    STZ $09C0
    COP [delay_frames] ( #$0040 )
    COP [camera_scroll] ( #00, #00, #F6, #11 )
    COP [delay_frames] ( #$01E0 )
    INC $09C0
    COP [delay_frames] ( #$0140 )
    COP [camera_scroll] ( #01, #00, #F9, #11 )
    COP [delay_frames] ( #$0168 )
    COP [camera_scroll] ( #01, #00, #07, #11 )
    COP [delay_frames] ( #$0168 )
    INC $09C0
    COP [mark_resume]
    RTL 
}