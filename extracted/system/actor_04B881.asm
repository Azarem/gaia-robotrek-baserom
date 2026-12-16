?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04B881 [
  actor < #00, #00, #68, #00, #00, {

  code_04B886:
    LDA $22
    CLC 
    ADC #$0600
    JSL $@chunk_008000.code_00DC12
    BCS loc_04B8EE

  code_04B892:
    COP [mark_resume]
    COP [branch_if_flag] ( #$800F, &code_04B89B )
    RTL 
} >
]

code_04B89B {
    STZ $30
    JSR $&code_04B9DB
    LDA $22
    CLC 
    ADC #$8600
    JSL $@chunk_008000.code_00DC18
    LDA #$0001
    STA $084C
    LDA #$FFFE
    STA $0850
    LDA $085E
    ORA #$0020
    STA $085E
    COP [repeat_begin] ( #$0004 )
    COP [delay_frames] ( #$000A )
    SEP #$20
    LDA $7F0C2E
    INC 
    STA $7F0C2E
    REP #$20
    COP [repeat_yield]
    COP [repeat_begin] ( #$0007 )
    COP [yield]
    INC $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0006 )
    JSR $&code_04BA06
    COP [delay_frames] ( #$000A )
    COP [repeat_yield]

  loc_04B8EE:
    COP [set_flag] ( #$800F )
    LDA #$0008
    STA $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0002 )
    LDA #$0001
    STA $084C
    LDA #$FFFE
    STA $0850
    LDA $085E
    ORA #$0020
    STA $085E

  loc_04B913:
    LDA #$0007
    STA $30
    COP [repeat_begin] ( #$0004 )
    INC $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0003 )
    JSR $&code_04BA06
    COP [repeat_yield]
    COP [yield]

  code_04B92C:
    COP [branch_if_flag] ( #$000F, &code_04B975 )
    LDA $05AE
    BNE loc_04B913
    COP [rng_tick]
    LDA $052A
    BIT #$000F
    BNE loc_04B913
    LDA #$000C
    STA $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0002 )
    INC $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0003 )
    INC $30
    JSR $&code_04B9DB
    COP [yield]
    JSR $&code_04BA06
    COP [delay_frames] ( #$0005 )
    INC $30
    JSR $&code_04B9DB
    COP [yield]
    JSR $&code_04BA06
    COP [yield_to_delay] ( @code_04B92C, #$0005 )
}

code_04B975 {
    LDA $22
    CLC 
    ADC #$0600
    JSL $@chunk_008000.code_00DC18
    LDA #$000F
    STA $30
    COP [repeat_begin] ( #$0007 )
    COP [yield]
    INC $30
    JSR $&code_04B9DB
    COP [delay_frames] ( #$0006 )
    JSR $&code_04BA06
    COP [delay_frames] ( #$000A )
    COP [repeat_yield]
    STZ $084C
    STZ $0850
    LDA $085E
    AND #$FFDF
    STA $085E
    COP [repeat_begin] ( #$0005 )
    COP [delay_frames] ( #$000A )
    SEP #$20
    LDA $7F0C2E
    DEC 
    STA $7F0C2E
    REP #$20
    COP [repeat_yield]
    SEP #$20
    LDA $0596
    STA $05A0
    LDA $0599
    STA $05A2
    LDA $059B
    STA $05A4
    REP #$20
    JMP $&code_04B892
}

code_04B9DB {
    PHX 
    LDA $30
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $@unk39_04BA1B, X
    STA $05A4
    LDA $@unk39_04BA1B+1, X
    STA $05A2
    LDA $@unk39_04BA1B+2, X
    STA $05A0
    LDA $@unk39_04BA1B+3, X
    ORA #$E0
    STA $7F0C2E
    REP #$20
    PLX 
    RTS 
}

code_04BA06 {
    PHX 
    LDA $30
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $@unk39_04BA1B+2, X
    AND #$FD
    STA $05A0
    REP #$20
    PLX 
    RTS 
}

unk39_04BA1B [
  unk39 < #30, #A3, #15, #01 >   ;00
  unk39 < #30, #A3, #17, #05 >   ;01
  unk39 < #30, #A3, #15, #06 >   ;02
  unk39 < #34, #A3, #17, #06 >   ;03
  unk39 < #34, #A3, #15, #07 >   ;04
  unk39 < #30, #A3, #17, #07 >   ;05
  unk39 < #30, #A3, #15, #08 >   ;06
  unk39 < #34, #A3, #17, #08 >   ;07
  unk39 < #38, #A3, #17, #08 >   ;08
  unk39 < #30, #A3, #17, #08 >   ;09
  unk39 < #3C, #A3, #17, #08 >   ;0A
  unk39 < #34, #A3, #17, #08 >   ;0B
  unk39 < #38, #23, #17, #04 >   ;0C
  unk39 < #30, #63, #17, #05 >   ;0D
  unk39 < #3C, #23, #17, #04 >   ;0E
  unk39 < #34, #63, #17, #05 >   ;0F
  unk39 < #30, #A3, #15, #08 >   ;10
  unk39 < #34, #A3, #17, #08 >   ;11
  unk39 < #34, #A3, #15, #07 >   ;12
  unk39 < #30, #A3, #17, #07 >   ;13
  unk39 < #30, #A3, #15, #06 >   ;14
  unk39 < #34, #A3, #17, #06 >   ;15
  unk39 < #30, #A3, #15, #05 >   ;16
]