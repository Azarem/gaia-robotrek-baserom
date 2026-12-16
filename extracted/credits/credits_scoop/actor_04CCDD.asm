?BANK 04

?INCLUDE 'chunk_0B8000'
?INCLUDE 'credit_functions'
?INCLUDE 'credit_strings'

---------------------------------------------

actor_04CCDD [
  actor < #00, #00, #68, #00, #00, {

  code_04CCE2:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    STX $089A
    STZ $30
    COP [screen_shake] ( #01, #10, #10, #F0, #10, #80, #10, #F0, #10, #80 )
    COP [delay_frames] ( #$0002 )
    LDA #$0100
    STA $0856
    LDA #$0000
    STA $0858
    COP [delay_frames] ( #$0040 )
    COP [show_dialog] ( &credit_strings.string_04F583 )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0001 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [delay_frames] ( #$0230 )
    COP [request_map] ( #$01C9, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]