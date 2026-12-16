?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04DB88 [
  actor < #00, #00, #68, #00, #00, {

  code_04DB8D:
    STZ $09C0
    COP [adjust_pos_y] ( #$0008 )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0BDE9F, #$2800 )
    STX $0EF2
    STZ $30
    COP [screen_shake] ( #01, #10, #10, #F0, #10, #90, #10, #F0, #10, #90 )
    COP [mark_resume]
    LDA $09C0
    CMP #$0005
    BEQ loc_04DBB7
    RTL 

  loc_04DBB7:
    COP [delay_frames] ( #$003C )
    COP [spawn_render_head] ( @code_04DBCC, #$2800 )
    COP [spawn_render_child_flags] ( @code_04DBEB, #$2800 )
    COP [mark_resume]
    RTL 
} >
]

code_04DBCC {
    LDA #$0078
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0078 )
    COP [repeat_begin] ( #$0004 )
    LDA #$0078
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$003C )
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}

code_04DBEB {
    COP [delay_frames] ( #$0020 )
    SEP #$20
    PHX 
    LDX #$0018
    LDY #$&chunk_008000.code_008D5C
    JSL $@chunk_008000.code_008277
    PLX 
    LDY #$0000
    STY $088A
    REP #$20

  code_04DC05:
    STZ $0888
    COP [repeat_begin] ( #$0008 )
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    INC $0888
    INC $0888
    LDA #$86
    STA $0889
    REP #$20
    COP [delay_frames] ( #$0001 )
    COP [repeat_yield]
    LDA #$0012
    STA $0888
    COP [repeat_begin] ( #$0008 )
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    DEC $0888
    DEC $0888
    LDA #$86
    STA $0889
    REP #$20
    COP [delay_frames] ( #$0001 )
    COP [repeat_yield]
    COP [yield_to_delay] ( @code_04DC05, #$0020 )
}