?BANK 04

?INCLUDE 'credit_functions'

---------------------------------------------

actor_04CB0F [
  actor < #00, #00, #68, #00, #00, {

  code_04CB14:
    COP [gosub] ( &credit_functions.code_04CDFB )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0003 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [delay_frames] ( #$00A0 )
    COP [request_map] ( #$01C2, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]