?BANK 0B

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_0B80B9 [
  actor < #00, #00, #68, #00, #00, {

  loc_0B80BE:
    COP [wait_flag] ( #$000E )
    SEP #$20
    PHX 
    LDX #$000E
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [set_focus_id] ( #FA )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0BB492, #$A000 )
    COP [wait_flag] ( #$800E )
    BRA loc_0B80BE

  code_0B80DF:
    COP [yield]
    LDA $056E
    EOR #$FFFF
    AND $0560
    BNE loc_0B80ED
    RTL 

  loc_0B80ED:
    LDY #$0010
    BIT #$0080
    BNE loc_0B814E
    LDY #$0000
    BIT #$8000
    BNE loc_0B814E
    LDY #$0012
    BIT #$0040
    BNE loc_0B814E
    LDY #$0002
    BIT #$4000
    BNE loc_0B814E
    LDY #$0008
    BIT #$0800
    BNE loc_0B814E
    LDY #$000A
    BIT #$0400
    BNE loc_0B814E
    LDY #$000C
    BIT #$0200
    BNE loc_0B814E
    LDY #$000E
    BIT #$0100
    BNE loc_0B814E
    LDY #$0004
    BIT #$2000
    BNE loc_0B814E
    LDY #$0014
    BIT #$0020
    BNE loc_0B814E
    LDY #$0016
    BIT #$0010
    BNE loc_0B814E
    LDY #$0006
    BIT #$1000
    BNE loc_0B814E

  loc_0B814D:
    RTL 

  loc_0B814E:
    ORA $056A
    STA $056A
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    LDA $0560
    AND $0572
    STA $056C
    STZ $0560
    LDA $0574, Y
    BEQ loc_0B814D
    PHK 
    DEC 
    PHA 
    RTL 
} >
]