?BANK 0A

?INCLUDE 'chunk_048000'

!WRMPYA                         4202
!WRMPYB                         4203
!WRDIVL                         4204
!WRDIVH                         4205
!WRDIVB                         4206
!RDDIVL                         4214
!RDMPYL                         4216

---------------------------------------------

actor_0AEECD [
  actor < #00, #00, #69, #00, #01, {

  code_0AEED2:
    COP [set_interact] ( &code_0AEEE7 )
    COP [yield]
    RTL 
} >
]

code_0AEED9 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$01BA, #08, #01, #04, #18 )
    COP [mark_resume]
    RTL 
}

code_0AEEE7 {
    COP [set_resume] ( @code_0AEED9 )
    RTL 
}

code_0AEEED {
    PHP 
    PHD 
    REP #$20
    TXA 
    CLC 
    ADC #$0800
    TCD 
    LDA $0A
    STA $12
    AND #$FF00
    STA $00
    LDA $0E
    STA $16
    AND #$FF00
    STA $02
    JSR $&code_0AEFCE
    JSL $@chunk_048000.code_048279
    LDA $00
    CLC 
    ADC #$0010
    STA $00
    LDA #$001F

  loc_0AEF1B:
    PHA 
    JSR $&code_0AEFDA
    JSL $@chunk_048000.code_048279
    LDA $00
    CLC 
    ADC #$0010
    CMP $22
    BCC loc_0AEF30
    AND #$0100

  loc_0AEF30:
    STA $00
    PLA 
    DEC 
    BNE loc_0AEF1B
    PLD 
    PLP 
    RTL 
}

code_0AEF39 {
    PHP 
    PHD 
    REP #$20
    TXA 
    CLC 
    ADC #$0800
    TCD 
    LDA $12
    PHA 
    LDA $0A
    SEC 
    SBC $12
    BMI loc_0AEF57
    CMP #$0010
    BCC loc_0AEF5F
    LDA #$0010
    BRA loc_0AEF5F

  loc_0AEF57:
    CMP #$FFF0
    BCS loc_0AEF5F
    LDA #$FFF0

  loc_0AEF5F:
    STA $1A
    CLC 
    ADC $12
    STA $12
    EOR $01, S
    BIT #$0010
    BEQ loc_0AEF86
    LDA $12
    LDY $1A
    BMI loc_0AEF77
    CLC 
    ADC #$0100

  loc_0AEF77:
    AND #$0FF0
    STA $00
    LDA $16
    AND #$0F00
    STA $02
    JSR $&code_0AEFCE

  loc_0AEF86:
    PLA 
    LDA $16
    PHA 
    LDA $0E
    SEC 
    SBC $16
    BMI loc_0AEF9B
    CMP #$0010
    BCC loc_0AEFA3
    LDA #$0010
    BRA loc_0AEFA3

  loc_0AEF9B:
    CMP #$FFF0
    BCS loc_0AEFA3
    LDA #$FFF0

  loc_0AEFA3:
    STA $1E
    CLC 
    ADC $16
    STA $16
    EOR $01, S
    BIT #$0010
    BEQ loc_0AEFCA
    LDA $16
    LDY $1E
    BMI loc_0AEFBB
    CLC 
    ADC #$0100

  loc_0AEFBB:
    AND #$0FF0
    STA $02
    LDA $12
    AND #$0F00
    STA $00
    JSR $&code_0AF05E

  loc_0AEFCA:
    PLA 
    PLD 
    PLP 
    RTL 
}

code_0AEFCE {
    LDA $2A
    CLC 
    ADC $2E
    STA $04
    LDA $36
    STA $0000
}

code_0AEFDA {
    PHB 
    PHX 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $17
    XBA 
    LDA $23
    JSL $@chunk_048000.code_0480FA
    CLC 
    ADC $01
    CLC 
    ADC $2F
    XBA 
    LDA $00
    LSR 
    LSR 
    LSR 
    LSR 
    TAY 
    LDA $01
    AND #$01
    ASL 
    ASL 
    XBA 
    LDA $00
    LSR 
    LSR 
    LSR 
    AND #$1E
    REP #$20
    CLC 
    ADC $32
    LDX $3A
    STA $0100, X
    INC 
    STA $0102, X
    CLC 
    ADC #$07FF
    STA $0104, X
    INC 
    STA $0106, X
    LDA $16
    AND #$0100
    BNE loc_0AF041
    JSR $&code_0AF0E8
    TYA 
    CLC 
    ADC $22
    CMP $04
    BCC loc_0AF035
    SEC 
    SBC $2A

  loc_0AF035:
    TAY 
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JSR $&code_0AF0E8
    BRA loc_0AF05B

  loc_0AF041:
    PHX 
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JSR $&code_0AF0E8
    TYA 
    CLC 
    ADC $22
    CMP $04
    BCC loc_0AF056
    SEC 
    SBC $2A

  loc_0AF056:
    TAY 
    PLX 
    JSR $&code_0AF0E8

  loc_0AF05B:
    PLX 
    PLB 
    RTS 
}

code_0AF05E {
    LDA $36
    STA $0000
    PHB 
    PHX 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $03
    XBA 
    LDA $23
    JSL $@chunk_048000.code_0480FA
    CLC 
    ADC $13
    CLC 
    ADC $2F
    XBA 
    LDA $02
    AND #$F0
    TAY 
    REP #$20
    LDA $02
    AND #$00F0
    ASL 
    ASL 
    PHA 
    LDA $02
    AND #$0100
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $32
    STA $01, S
    LDX $3E
    PLA 
    STA $0100, X
    CLC 
    ADC #$0020
    STA $0102, X
    CLC 
    ADC #$03E0
    STA $0104, X
    CLC 
    ADC #$0020
    STA $0106, X
    LDA $12
    AND #$0100
    BNE loc_0AF0D1
    JSR $&code_0AF129
    TXA 
    CLC 
    ADC #$0080
    TAX 
    TYA 
    CLC 
    ADC #$0100
    TAY 
    JSR $&code_0AF129
    PLX 
    PLB 
    RTS 

  loc_0AF0D1:
    PHX 
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JSR $&code_0AF129
    PLX 
    TYA 
    CLC 
    ADC #$0100
    TAY 
    JSR $&code_0AF129
    PLX 
    PLB 
    RTS 
}

code_0AF0E8 {
    PHX 
    PHY 
    LDA #$0010
    STA $000E

  loc_0AF0F0:
    LDA $0000, Y
    PHY 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0000
    TAY 
    LDA $0000, Y
    STA $0000, X
    LDA $0002, Y
    STA $0040, X
    LDA $0004, Y
    STA $0002, X
    LDA $0006, Y
    STA $0042, X
    INX 
    INX 
    INX 
    INX 
    PLA 
    CLC 
    ADC #$0010
    TAY 
    DEC $000E
    BNE loc_0AF0F0
    PLY 
    PLX 
    RTS 
}

code_0AF129 {
    PHX 
    PHY 
    LDA #$0010
    STA $000E

  loc_0AF131:
    LDA $0000, Y
    PHY 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0000
    TAY 
    LDA $0000, Y
    STA $0000, X
    LDA $0002, Y
    STA $0002, X
    LDA $0004, Y
    STA $0040, X
    LDA $0006, Y
    STA $0042, X
    INX 
    INX 
    INX 
    INX 
    PLY 
    INY 
    DEC $000E
    BNE loc_0AF131
    PLY 
    PLX 
    RTS 
}

code_0AF166 {
    PHP 
    REP #$20
    LDY $084C
    BEQ loc_0AF1C1
    LDA $05A4
    AND #$0001
    XBA 
    ORA #$00FF
    STA $00
    LDA $085E
    BIT #$0020
    BNE loc_0AF193
    BIT #$0040
    BNE loc_0AF1A8
    TYA 
    LDY $0812
    JSR $&code_0AF21C
    STA $080C
    BRA loc_0AF1C1

  loc_0AF193:
    LDA $0814
    CLC 
    ADC $084C
    CLC 
    ADC $081A
    AND $00
    STA $0814
    STA $080C
    BRA loc_0AF1C1

  loc_0AF1A8:
    LDA $0000, Y
    CLC 
    ADC $081A
    CLC 
    ADC $0814
    AND $00
    STA $0814
    STA $080C
    LDA $0002, Y
    STA $084C

  loc_0AF1C1:
    LDY $0850
    BEQ loc_0AF21A
    LDA $05A4
    AND #$0002
    XBA 
    LSR 
    ORA #$00FF
    STA $02
    LDA $085E
    BIT #$0020
    BNE loc_0AF1EC
    BIT #$0040
    BNE loc_0AF201
    TYA 
    LDY $0816
    JSR $&code_0AF21C
    STA $0810
    BRA loc_0AF21A

  loc_0AF1EC:
    LDA $0818
    CLC 
    ADC $0850
    CLC 
    ADC $081E
    AND $02
    STA $0818
    STA $0810
    BRA loc_0AF21A

  loc_0AF201:
    LDA $0000, Y
    CLC 
    ADC $081E
    CLC 
    ADC $0818
    AND $02
    STA $0818
    STA $0810
    LDA $0002, Y
    STA $0850

  loc_0AF21A:
    PLP 
    RTL 
}

code_0AF21C {
    SEP #$20
    STA $WRMPYA
    XBA 
    PHA 
    REP #$20
    TYA 
    SEP #$20
    STA $WRMPYB
    XBA 
    NOP 
    NOP 
    NOP 
    LDY $RDMPYL
    STA $WRMPYB
    REP #$20
    TYA 
    SEP #$20
    STA $WRDIVL
    XBA 
    CLC 
    ADC $RDMPYL
    STA $WRDIVH
    PLA 
    STA $WRDIVB
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    REP #$20
    LDA $RDDIVL
    RTS 
}

code_0AF257 {
    PHP 
    PHX 
    SEP #$20
    PHA 
    LDA #$00
    XBA 
    PHA 
    TAX 
    LDA $@byte_0AF29B, X
    LDX $6A
    ORA #$40
    STA $6C, X
    BRA loc_0AF27F
}

code_0AF26D {
    PHP 
    PHX 
    SEP #$20
    PHA 
    LDA #$00
    XBA 
    PHA 
    TAX 
    LDA $@byte_0AF29B, X
    LDX $6A
    STA $6C, X

  loc_0AF27F:
    PLA 
    STA $6D, X
    REP #$20
    TYA 
    STA $6E, X
    SEP #$20
    PLA 
    STA $70, X
    LDA $68
    TSB $66
    ASL $68
    LDA $6A
    ADC #$05
    STA $6A
    PLX 
    PLP 
    RTL 
}

byte_0AF29B [
  #00   ;00
  #00   ;01
  #01   ;02
  #01   ;03
  #02   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #02   ;0D
  #02   ;0E
  #02   ;0F
  #02   ;10
  #02   ;11
  #02   ;12
  #02   ;13
  #02   ;14
  #00   ;15
  #01   ;16
  #01   ;17
  #01   ;18
  #01   ;19
  #00   ;1A
  #02   ;1B
  #02   ;1C
  #02   ;1D
  #02   ;1E
  #02   ;1F
  #02   ;20
  #00   ;21
  #02   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
  #00   ;31
  #00   ;32
  #00   ;33
  #80   ;34
  #80   ;35
  #80   ;36
  #80   ;37
  #82   ;38
  #81   ;39
  #81   ;3A
  #82   ;3B
  #82   ;3C
  #82   ;3D
  #80   ;3E
  #80   ;3F
]