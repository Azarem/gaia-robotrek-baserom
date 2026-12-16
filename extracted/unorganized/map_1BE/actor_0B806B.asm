?BANK 0B

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_0B806B [
  actor < #00, #00, #60, #00, #00, {

  code_0B8070:
    COP [delay_frames] ( #$0004 )

  loc_0B8074:
    COP [yield]
    LDA $0ECE
    BNE loc_0B8074
    INC $0ECE
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [set_focus_id] ( #FA )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0B9CF5, #$A000 )
    PHX 
    TYX 
    LDA $0812
    STA $0000, X
    LDA $0816
    STA $0002, X
    PLX 
    COP [set_flag] ( #$832F )
    COP [delay_frames] ( #$0020 )
    LDA #$0004
    STA $05AC
    LDA $05C2
    STA $05A6
    RTL 
} >
]