?INCLUDE 'actor_0AEECD'

---------------------------------------------

actor_04E49A [
  actor < #00, #00, #68, #00, #00, {

  code_04E49F:
    COP [spawn_render_child] ( @code_04E4C0 )
    COP [delay_frames] ( #$0078 )
    LDA #$2F3F
    STA $056E
    STZ $0560
    COP [wait_pad] ( #$D0C0 )
    COP [request_map] ( #$0005, #00, #01, #00, #00 )
    COP [destroy_self]
    RTL 
} >
]

code_04E4C0 {
    LDA #$0800
    TSB $06
    PHX 
    LDX #$0000

  loc_04E4C9:
    LDA #$0001
    STA $7E5000, X
    LDA #$0100
    STA $7E5001, X
    INX 
    INX 
    INX 
    CPX #$0120
    BNE loc_04E4C9
    LDA #$0001
    STA $7E5000, X
    LDA #$0000
    STA $7E5001, X
    STA $7E5003, X
    PLX 
    COP [yield]
    PHD 
    LDA #$0000
    TCD 
    LDA $7E5001
    BEQ loc_04E525
    PHX 
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDX #$0000

  loc_04E50C:
    DEC $5001, X
    DEC $5001, X
    INX 
    INX 
    INX 
    INC $5001, X
    INC $5001, X
    INX 
    INX 
    INX 
    CPX #$0120
    BNE loc_04E50C
    PLB 
    PLX 

  loc_04E525:
    SEP #$20
    LDA #$0D
    XBA 
    LDA #$7E
    LDY #$5000
    JSL $@actor_0AEECD.code_0AF26D
    REP #$20
    PLD 
    RTL 
}