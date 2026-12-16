?INCLUDE 'chunk_008000'

!BG1SC                          2107
!BG2SC                          2108

---------------------------------------------

actor_04DB0D [
  actor < #00, #00, #68, #00, #00, {

  code_04DB12:
    STZ $30
    COP [screen_shake] ( #01, #10, #10, #F0, #10, #90, #10, #F0, #10, #90 )
    LDA #$0080
    STA $0594
    LDA #$0000
    STA $7E3800
    STA $7E3820
    COP [delay_frames] ( #$0002 )
    SEP #$20
    LDA $059B
    ORA #$04
    STA $BG1SC
    STA $BG2SC
    PHX 
    LDX #$0018
    LDY #$&chunk_008000.code_008D5C
    JSL $@chunk_008000.code_008277
    PLX 
    LDA #$64
    STA $0888
    LDA #$82
    STA $0889
    LDY #$0000
    STY $088A
    LDA #$03
    STA $088C
    LDA #$BC
    STA $088D
    LDY #$0002
    STY $088E
    REP #$20
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    LDA $088D
    ORA #$80
    STA $088D
    REP #$20
    RTL 
} >
]