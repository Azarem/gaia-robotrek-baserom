?BANK 04

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'
?INCLUDE 'credit_strings'
?INCLUDE 'credit_table'

---------------------------------------------

code_04CDFB {
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    STX $089A
    STZ $30
    COP [screen_shake] ( #01, #10, #10, #F0, #10, #90, #10, #F0, #10, #90 )
    COP [delay_frames] ( #$0002 )
    LDA #$0100
    STA $0856
    LDA #$0000
    STA $0858
    COP [delay_frames] ( #$0040 )
    COP [show_dialog] ( &credit_strings.string_04F583 )
    COP [return]
}

code_04CE2E {
    STZ $20
    COP [mark_resume]
    LDA $20
    BNE code_04CE37
    RTL 
}

code_04CE37 {
    PHX 
    LDX $0BA2
    LDA $@credit_table, X
    TAY 
    JSL $@chunk_0B8000.code_0BCCD5
    LDA $@credit_table+2, X
    AND #$00FF
    STA $0B86
    LDA $@credit_table+3, X
    AND #$00FF
    STA $0B88
    LDA $@credit_table+4, X
    AND #$00FF
    STA $0B8A
    COP [show_dialog] ( &credit_strings.string_04F58B )
    LDA $0BA2
    CLC 
    ADC #$0005
    STA $0BA2
    SEP #$20
    PHX 
    LDX #$001A
    JSL $@chunk_008000.code_008223
    LDY #$&chunk_008000.code_0092E4
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    INC $20
    PLX 
    COP [return]
}

code_04CE89 {
    STZ $20
    COP [mark_resume]
    LDA $20
    BNE loc_04CE92
    RTL 

  loc_04CE92:
    COP [return]
}

code_04CE94 {
    SEP #$20
    PHX 
    LDX #$001A
    JSL $@chunk_008000.code_008223
    LDY #$&chunk_008000.code_0092E4
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    INC $20
    COP [return]
}