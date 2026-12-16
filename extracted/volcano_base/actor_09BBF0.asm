?INCLUDE 'chunk_048000'

---------------------------------------------

actor_09BBF0 [
  actor < #00, #00, #68, #00, #00, {

  code_09BBF5:
    COP [load_spritemap] ( @spritemap_128000, #00 )
    LDA $22
    CLC 
    ADC #$0023
    STA $7F000C, X
    STZ $10
    LDA $22
    ASL 
    ASL 
    ASL 
    ASL 
    STA $22

  loc_09BC0F:
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TRB $06
    COP [branch_if_focus_id] ( #4E, &code_09BC22 )
    LDA #$2000
    TSB $06
} >
]

code_09BC22 {
    JSL $@chunk_048000.code_04FC71
    LDA $0E
    STA $20
    STZ $0E
    COP [mark_resume]
    LDA $0BA8
    CLC 
    ADC #$0010
    CMP $02
    BNE loc_09BC4D
    LDA $0BA6
    CLC 
    ADC #$0008
    SEC 
    SBC $00
    BCC loc_09BC4D
    CMP $22
    BCS loc_09BC4D
    COP [set_flag] ( #$8001 )

  loc_09BC4D:
    DEC $20
    BMI loc_09BC52
    RTL 

  loc_09BC52:
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    COP [delay_frames] ( #$0020 )
    BRA loc_09BC0F
}