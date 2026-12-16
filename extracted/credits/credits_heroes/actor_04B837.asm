?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_04B837 [
  actor < #00, #00, #60, #00, #00, {

  code_04B83C:
    PHX 
    LDA $22
    AND #$0003
    STA $7F000C, X
    STZ $10
    LDA $22
    AND #$FFFC
    LSR 
    TAX 
    LDA $@word_04B879, X
    PLX 
    CLC 
    ADC #$&rawbitmap_128FAE
    STA $7F002E, X
    LDA #$*rawbitmap_128FAE
    STA $7F0030, X
    LDA #$4800
    STA $7F0000, X
    LDA #$007E
    STA $7F0002, X

  loc_04B871:
    COP [yield]
    JSL $@chunk_08D15C.code_08E69B
    BRA loc_04B871
} >
]

word_04B879 [
  #$0000   ;00
  #$0800   ;01
  #$0800   ;02
  #$0000   ;03
]