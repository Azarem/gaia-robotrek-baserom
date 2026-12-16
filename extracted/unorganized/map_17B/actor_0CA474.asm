?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0CA474 [
  actor < #00, #00, #68, #00, #00, {

  code_0CA479:
    COP [gate_flag_expr] ( #$1142, #$819B )
    COP [set_flag] ( #$8000 )
    COP [set_flag] ( #$8321 )
    LDA $0676
    CMP #$004E
    BNE loc_0CA496
    LDA #$0001
    JSL $@chunk_08D15C.code_08ED2B

  loc_0CA496:
    COP [wait_flag] ( #$0001 )
    COP [camera_scroll] ( #00, #00, #EE, #13 )
    COP [wait_flag] ( #$0002 )
    COP [camera_scroll] ( #01, #00, #F2, #01 )
    COP [delay_frames] ( #$012C )
    COP [set_flag] ( #$819B )
    COP [request_map] ( #$0177, #01, #01, #17, #0B )
    COP [mark_resume]
    RTL 
} >
]