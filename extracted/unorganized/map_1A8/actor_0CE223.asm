?INCLUDE 'chunk_048000'

---------------------------------------------

actor_0CE223 [
  actor < #00, #00, #68, #00, #00, {

  code_0CE228:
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

  loc_0CE242:
    COP [repeat_begin] ( #$0030 )
    LDA #$2000
    TRB $06
    COP [branch_if_focus_id] ( #4E, &code_0CE255 )
    LDA #$2000
    TSB $06
} >
]

code_0CE255 {
    JSL $@chunk_048000.code_04FC71
    LDA $0E
    STA $20
    STZ $0E
    COP [mark_resume]
    LDA $0BA8
    CLC 
    ADC #$0010
    CMP $02
    BNE loc_0CE280
    LDA $0BA6
    CLC 
    ADC #$0008
    SEC 
    SBC $00
    BCC loc_0CE280
    CMP $22
    BCS loc_0CE280
    COP [set_flag] ( #$8001 )

  loc_0CE280:
    DEC $20
    BMI loc_0CE285
    RTL 

  loc_0CE285:
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    COP [delay_frames] ( #$0030 )
    BRA loc_0CE242
}