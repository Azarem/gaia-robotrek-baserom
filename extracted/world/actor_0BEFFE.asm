?BANK 0B

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_0BEFFE [
  actor < #00, #00, #60, #00, #00, {

  code_0BF003:
    COP [delay_frames] ( #$0004 )
    COP [gate_flag] ( #$8000 )

  code_0BF00B:
    LDA $0560
    BIT #$2000
    BEQ loc_0BF016
    JMP $&code_0BF0A5

  loc_0BF016:
    BIT #$0F00
    BEQ loc_0BF01E
    STZ $05B2

  loc_0BF01E:
    LDA $05B2
    BNE loc_0BF024
    RTL 

  loc_0BF024:
    COP [show_dialog_far] ( ^chunk_08D15C.string_08DABF, &chunk_08D15C.string_08DABF )
    COP [mark_resume]
    LDA $0560
    BIT #$2000
    BNE loc_0BF0A0
    BIT #$00A0
    BNE loc_0BF07B
    BIT #$0F00
    BNE loc_0BF03E
    RTL 

  loc_0BF03E:
    PHX 
    LDX $0EEE
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    LDA $0026, X
    TAX 
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    STZ $05B2
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    LDA $0006, X
    AND #$F7FF
    STA $0006, X
    LDA $0024, X
    TAX 
    LDA $0006, X
    AND #$F7FF
    STA $0006, X
    PLX 
    COP [yield_to] ( @code_0BF00B )

  loc_0BF07B:
    COP [branch_if_flag] ( #$832A, &code_0BF09F )
    COP [branch_if_flag] ( #$832B, &code_0BF09F )
    LDA #$0080
    TRB $05B0
    LDA $05A8
    STA $0608
    LDA $0BA6
    STA $060A
    LDA $0BA8
    STA $060C
} >
]

code_0BF09F {
    RTL 

  loc_0BF0A0:
    LDY #$&chunk_018000.string_01D93C
    BRA loc_0BF0A8
}

code_0BF0A5 {
    LDY #$&chunk_018000.string_01D93C+M

  loc_0BF0A8:
    JSL $@chunk_048000.code_049288
    LDA #$2000
    STA $056A
    STZ $0560
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    PHX 
    LDX #$0006
    LDY #$&chunk_008000.code_008591
    JSL $@chunk_008000.code_008277
    PLX 
    COP [yield]
    LDA $0560
    BIT #$A000
    BNE loc_0BF0D8
    JSR $&chunk_0B8000.code_0BF6B2
    RTL 

  loc_0BF0D8:
    LDA #$A000
    STA $056A
    LDA #$0F80
    STA $056E
    STZ $0560
    COP [show_dialog_now] ( &chunk_018000.string_01D951 )
    LDA $0006, X
    AND #$F7FF
    STA $0006, X
    PHX 
    LDX #$0006
    LDY #$&chunk_008000.code_00856F
    JSL $@chunk_008000.code_008277
    PLX 

  loc_0BF100:
    COP [yield]
    LDA $080A
    CMP $0812
    BNE loc_0BF100
    LDA $080E
    CMP $0816
    BNE loc_0BF100
    LDA $056E
    AND #$F07F
    STA $056E
    STZ $05B2
    COP [yield_to] ( @code_0BF00B )
}