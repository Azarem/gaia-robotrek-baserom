?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'unk36_list_108000'
?INCLUDE 'unk36_list_10D000'

---------------------------------------------

actor_04B763 [
  actor < #00, #00, #68, #00, #00, {

  code_04B768:
    COP [delay_frames] ( #$0004 )

  loc_04B76C:
    PHX 
    JSL $@chunk_048000.code_04FDDD
    LDA #$&unk36_list_108000
    STA $7F0DF0, X
    LDA #$*unk36_list_108000
    STA $7F0E08, X
    LDA $22
    BIT #$0080
    BEQ loc_04B794
    LDA #$&unk36_list_10D000
    STA $7F0DF0, X
    LDA #$*unk36_list_10D000
    STA $7F0E08, X

  loc_04B794:
    LDA $22
    AND #$007F
    STA $7F0D30, X
    LDA $01, S
    STA $7F0E20, X
    LDA #$0000
    STA $7F0D48, X
    STA $7F0DD8, X
    JSL $@chunk_08D15C.code_08E757
    JSL $@chunk_08D15C.code_08E805
    TXA 
    PLX 
    INC 
    STA $7F0020, X
    COP [mark_resume]
    COP [child_wait]
    BRA loc_04B76C

  loc_04B7C3:
    PHX 
    JSL $@chunk_048000.code_04FDDD
    LDA #$&unk36_list_10D000
    STA $7F0DF0, X
    LDA #$*unk36_list_10D000
    STA $7F0E08, X
    LDA $22
    STA $7F0D30, X
    LDA $01, S
    STA $7F0E20, X
    LDA #$0000
    STA $7F0D48, X
    STA $7F0DD8, X
    JSL $@chunk_08D15C.code_08E757
    JSL $@chunk_08D15C.code_08E805
    TXA 
    PLX 
    INC 
    STA $7F0020, X

  loc_04B7FC:
    COP [yield]
    PHX 
    LDA $7F0022, X
    TAX 
    LDA $0008, X
    BIT #$4000
    BEQ loc_04B824
    PLX 
    LDA $7F0020, X
    DEC 
    PHX 
    TAX 
    LDA $7F0E20, X
    BEQ loc_04B821
    CMP $01, S
    BNE loc_04B821
    PLX 
    BRA loc_04B7FC

  loc_04B821:
    PLX 
    BRA loc_04B7C3

  loc_04B824:
    PLX 
    LDA $7F0020, X
    DEC 
    PHX 
    TAX 
    LDA #$0000
    STA $7F0E20, X
    PLX 
    COP [destroy_self]
    RTL 
} >
]