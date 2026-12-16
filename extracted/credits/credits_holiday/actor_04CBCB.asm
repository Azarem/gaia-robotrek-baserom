?BANK 04

?INCLUDE 'credit_functions'

---------------------------------------------

actor_04CBCB [
  actor < #00, #00, #68, #00, #00, {

  code_04CBD0:
    COP [gosub] ( &credit_functions.code_04CDFB )
    COP [camera_scroll] ( #00, #00, #F2, #11 )
    COP [gosub] ( &credit_functions.code_04CE37 )
    COP [delay_frames] ( #$0168 )
    COP [repeat_begin] ( #$0001 )
    COP [gosub] ( &credit_functions.code_04CE2E )
    COP [delay_frames] ( #$0168 )
    COP [repeat_continue]
    COP [gosub] ( &credit_functions.code_04CE89 )
    COP [delay_frames] ( #$00F0 )
    COP [request_map] ( #$01C5, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]