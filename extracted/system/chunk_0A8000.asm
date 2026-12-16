?BANK 0A

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_048000'

!APUIO0                         2140

---------------------------------------------

code_0AF2DB {
    STZ $66
    LDA #$02
    STA $68
    STZ $6A
    RTL 
}

code_0AF2E4 {
    PHP 
    PHD 
    PHX 
    PHB 
    REP #$20
    LDA #$0000
    TCD 
    LDA $05A8
    STA $0600
    LDA $0BAA
    STA $0602
    LDA $0BA6
    STA $0604
    LDA $0BA8
    STA $0606
    LDA $0005DC
    STA $307FFE
    XBA 
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    CLC 
    ADC #$6100
    TAY 
    LDX #$4100
    LDA #$02FF
    MVN #$30, #$7E
    LDX #$0600
    LDA #$01F9
    MVN #$30, #$00
    PLX 
    PLB 
    JSL $@code_0AF438
    TXA 
    CLC 
    ADC #$6100
    TAX 
    PHB 
    TXY 
    TYA 
    CLC 
    ADC #$1000
    TAY 
    LDA #$04FD
    MVN #$30, #$30
    PLB 
    PLX 
    PLD 
    PLP 
    RTL 
}

code_0AF34D {
    PHP 
    PHD 
    PHB 
    PHX 
    REP #$20
    LDA #$0000
    TCD 
    LDA $0005DC
    XBA 
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    JSL $@code_0AF417
    BCS loc_0AF388
    TXA 
    CLC 
    ADC #$6100
    TAX 
    LDY #$4100
    LDA #$02FF
    MVN #$7E, #$30
    LDY #$0600
    LDA #$01F9
    MVN #$00, #$30
    PLX 
    PLB 
    PLD 
    PLP 
    CLC 
    RTL 

  loc_0AF388:
    PLX 
    PLB 
    PLD 
    PLP 
    SEC 
    RTL 
}

code_0AF38E {
    PHP 
    PHD 
    PHX 
    PHB 
    PHA 
    REP #$20
    LDA #$0000
    TCD 
    LDA $01, S
    AND #$FF00
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    JSL $@code_0AF417
    BCC loc_0AF3B3
    PLA 
    PLB 
    PLX 
    PLD 
    PLP 
    SEC 
    RTL 

  loc_0AF3B3:
    TXA 
    CLC 
    ADC #$6100
    TAX 
    LDY #$5000
    LDA #$02FF
    MVN #$7E, #$30
    LDY #$5300
    LDA #$01F9
    MVN #$7E, #$30
    PLA 
    AND #$00FF
    XBA 
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    CLC 
    ADC #$6100
    TAY 
    LDX #$5000
    LDA #$02FF
    MVN #$30, #$7E
    LDX #$5300
    LDA #$01F9
    MVN #$30, #$7E
    PLX 
    PLB 
    LDA $14
    STA $3065FA, X
    LDA $18
    STA $3065FC, X
    TXA 
    CLC 
    ADC #$6100
    TAX 
    PHB 
    TXY 
    TYA 
    CLC 
    ADC #$1000
    TAY 
    LDA #$04FD
    MVN #$30, #$30
    PLB 
    PLX 
    PLD 
    PLP 
    CLC 
    RTL 
}

code_0AF417 {
    PHP 
    PHY 
    PHX 
    REP #$20
    JSR $&code_0AF450
    PLX 
    LDA $14
    CMP $3065FA, X
    BNE loc_0AF434
    LDA $18
    CMP $3065FC, X
    BNE loc_0AF434
    PLY 
    PLP 
    CLC 
    RTL 

  loc_0AF434:
    PLY 
    PLP 
    SEC 
    RTL 
}

code_0AF438 {
    PHP 
    PHY 
    PHX 
    REP #$20
    JSR $&code_0AF450
    PLX 
    LDA $14
    STA $3065FA, X
    LDA $18
    STA $3065FC, X
    PLY 
    PLP 
    RTL 
}

code_0AF450 {
    LDA #$3652
    STA $14
    STA $18
    LDA #$027D
    STA $0C

  loc_0AF45C:
    LDA $306100, X
    PHA 
    CLC 
    ADC $14
    STA $14
    PLA 
    EOR $18
    STA $18
    INX 
    INX 
    DEC $0C
    BNE loc_0AF45C
    RTS 
}

code_0AF472 {
    LDA $18
    AND #$00F8
    ASL 
    ASL 
    PHA 
    LDA $14
    AND #$00F8
    LSR 
    LSR 
    LSR 
    CLC 
    ADC $01, S
    STA $01, S
    LDA $14
    AND #$0100
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    LDA $18
    AND #$0100
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    PLA 
    CLC 
    ADC $0832, X
    RTL 
}

code_0AF4A6 {
    LDA $36
    PHA 
    SEP #$20
    LDA $0825
    JSL $@chunk_048000.code_0480FA
    STA $02, S
    BRA loc_0AF4C7
}

code_0AF4B6 {
    LDA $36
    AND #$FFF0
    PHA 
    SEP #$20
    LDA $0823
    JSL $@chunk_048000.code_0480FA
    STA $02, S

  loc_0AF4C7:
    LDA $34
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0F
    CLC 
    ADC $01, S
    STA $01, S
    LDA $35
    CLC 
    ADC $02, S
    STA $02, S
    PLX 
    CPX #$4000
    BCC loc_0AF4E4
    LDX #$0000

  loc_0AF4E4:
    RTL 
}

code_0AF4E5 {
    LDA $18
    AND #$FFF0
    PHA 
    SEP #$20
    LDA $0823, X
    JSL $@chunk_048000.code_0480FA
    STA $02, S
    LDA $14
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0F
    CLC 
    ADC $01, S
    STA $01, S
    LDA $15
    CLC 
    ADC $02, S
    STA $02, S
    PLX 
    CPX #$4000
    BCC loc_0AF513
    LDX #$0000

  loc_0AF513:
    RTL 
}

code_0AF514 {
    PHP 
    SEP #$20
    TXA 
    AND #$0F
    CMP #$0F
    REP #$20
    BEQ loc_0AF524
    INX 
    PLP 
    CLC 
    RTL 

  loc_0AF524:
    TXA 
    CLC 
    ADC #$00F1
    TAX 
    SEP #$20
    XBA 
    SEC 

  loc_0AF52E:
    SBC $0823
    BEQ loc_0AF538
    BCS loc_0AF52E
    PLP 
    CLC 
    RTL 

  loc_0AF538:
    PLP 
    SEC 
    RTL 
}

code_0AF53B {
    PHP 
    SEP #$20
    TXA 
    AND #$0F
    REP #$20
    BEQ loc_0AF549
    DEX 
    PLP 
    CLC 
    RTL 

  loc_0AF549:
    TXA 
    SEP #$20
    XBA 
    SEC 

  loc_0AF54E:
    SBC $0823
    BEQ loc_0AF562
    BCS loc_0AF54E
    REP #$20
    TXA 
    SEC 
    SBC #$00F1
    TAX 
    BMI loc_0AF562
    PLP 
    CLC 
    RTL 

  loc_0AF562:
    PLP 
    SEC 
    RTL 
}

code_0AF565 {
    PHP 
    REP #$20
    TXA 
    SEP #$20
    CLC 
    ADC #$10
    REP #$20
    BCS loc_0AF576
    TAX 
    PLP 
    CLC 
    RTL 

  loc_0AF576:
    CLC 
    ADC $0822
    CMP $082A
    BCS loc_0AF583
    TAX 
    PLP 
    CLC 
    RTL 

  loc_0AF583:
    PLP 
    SEC 
    RTL 
}

code_0AF586 {
    PHP 
    REP #$20
    TXA 
    SEP #$20
    SEC 
    SBC #$10
    REP #$20
    BCC loc_0AF597
    TAX 
    PLP 
    CLC 
    RTL 

  loc_0AF597:
    SEC 
    SBC $0822
    BMI loc_0AF5A1
    TAX 
    PLP 
    CLC 
    RTL 

  loc_0AF5A1:
    PLP 
    SEC 
    RTL 
}

code_0AF5A4 {
    PHP 
    PHX 
    PHY 
    SEP #$20
    PHA 
    REP #$20
    LDX #$0000
    JSL $@code_0AF4E5
    LDA $00
    BNE loc_0AF5BD
    LDA $01, S
    STA $7EA000, X

  loc_0AF5BD:
    LDA $01, S
    PHX 
    REP #$20
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2002, X
    STA $08A2, Y
    LDA $7E2004, X
    STA $08A6, Y
    LDA $7E2006, X
    STA $08AA, Y
    SEP #$20
    LDY $0852
    STY $42
    LDA #$7F
    STA $44
    PLX 
    LDA #$00
    XBA 
    PLA 
    TAY 
    LDA [$42], Y
    STA $7FA000, X
    REP #$20
    PLY 
    LDA $00
    CMP #$0002
    BEQ loc_0AF620
    LDA $14
    CLC 
    ADC #$0010
    SEC 
    SBC $0812
    CMP #$0111
    BCS loc_0AF648
    LDA $18
    CLC 
    ADC #$0010
    SEC 
    SBC $0816
    CMP #$0111
    BCS loc_0AF648

  loc_0AF620:
    LDX #$0000
    JSL $@code_0AF472
    STA $089C, Y
    INC 
    STA $08A0, Y
    CLC 
    ADC #$001F
    STA $08A4, Y
    INC 
    STA $08A8, Y
    LDA #$0000
    STA $08AC, Y
    TYA 
    CLC 
    ADC #$0010
    TAY 
    STY $095E

  loc_0AF648:
    PLX 
    PLP 
    RTL 
}

code_0AF64B {
    PHP 
    PHX 
    SEP #$20
    PHA 
    REP #$20
    LDX #$0002
    JSL $@code_0AF4E5
    PLA 
    STA $7ED000, X
    REP #$20
    JSR $&code_0AFC55
    LDA $7E2800, X
    STA $089E, Y
    LDA $7E2802, X
    STA $08A2, Y
    LDA $7E2804, X
    STA $08A6, Y
    LDA $7E2806, X
    STA $08AA, Y
    LDA $14
    CLC 
    ADC #$0010
    SEC 
    SBC $0814
    CMP #$0111
    BCS loc_0AF6C5
    LDA $18
    CLC 
    ADC #$0010
    SEC 
    SBC $0818
    CMP #$0111
    BCS loc_0AF6C5
    LDX #$0002
    JSL $@code_0AF472
    STA $089C, Y
    INC 
    STA $08A0, Y
    CLC 
    ADC #$001F
    STA $08A4, Y
    INC 
    STA $08A8, Y
    LDA #$0000
    STA $08AC, Y
    TYA 
    CLC 
    ADC #$0010
    TAY 
    STY $095E

  loc_0AF6C5:
    PLX 
    PLP 
    RTL 
}

code_0AF6C8 {
    PHP 
    PHX 
    PHA 
    REP #$20
    TXA 
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0814
    STA $14
    TXA 
    AND #$00F0
    CLC 
    ADC $0818
    STA $18
    SEP #$20
    PLA 
    BRA loc_0AF6F9
}

code_0AF6EA {
    PHP 
    PHX 
    SEP #$20
    PHA 
    REP #$20
    LDX #$0002
    JSL $@code_0AF4E5
    PLA 

  loc_0AF6F9:
    STA $7ED000, X
    REP #$20
    JSR $&code_0AFC55
    LDA $7E3000, X
    STA $089E, Y
    LDA $7E3002, X
    STA $08A2, Y
    LDA $7E3004, X
    STA $08A6, Y
    LDA $7E3006, X
    STA $08AA, Y
    LDX #$0002
    JSL $@code_0AF472
    STA $089C, Y
    INC 
    STA $08A0, Y
    CLC 
    ADC #$001F
    STA $08A4, Y
    INC 
    STA $08A8, Y
    LDA #$0000
    STA $08AC, Y
    TYA 
    CLC 
    ADC #$0010
    TAY 
    STY $095E
    PLX 
    PLP 
    RTL 
}

code_0AF749 {
    PHP 
    REP #$20
    LDX #$0000
    JSL $@code_0AF4E5
    STX $00
    STX $02
    REP #$20
    LDA $0962
    JSR $&code_0AFC4D
    STA $14
    LDA $0963
    JSR $&code_0AFC4D
    STA $18
    LDX #$0000
    JSL $@code_0AF4E5
    STX $06
    STX $08
    LDA $0961
    CMP #$80

  loc_0AF779:
    BCS loc_0AF779
    STA $10

  loc_0AF77D:
    LDA $0960
    CMP #$80

  loc_0AF782:
    BCS loc_0AF782
    STA $0E

  loc_0AF786:
    LDX $00
    LDA $7EA000, X
    PHA 
    LDA $7FA000, X
    LDX $06
    STA $7FA000, X
    PLA 
    STA $7EA000, X
    LDX $00
    JSL $@code_0AF514
    STX $00
    LDX $06
    JSL $@code_0AF514
    STX $06
    DEC $0E
    BNE loc_0AF786
    LDX $02
    JSL $@code_0AF565
    STX $02
    STX $00
    LDX $08
    JSL $@code_0AF565
    STX $08
    STX $06
    DEC $10
    BNE loc_0AF77D
    PLP 
    RTS 
}

code_0AF7CA {
    PHP 
    REP #$20
    LDX #$0000
    JSL $@code_0AF4E5
    STX $06
    REP #$20
    TXA 
    CLC 
    ADC $0868
    TAX 
    STX $00
    SEP #$20
    LDX $00
    LDA $7EA000, X
    PHA 

  code_0AF7E9:
    LDA $7FA000, X
    LDX $06
    STA $7FA000, X
    PLA 
    STA $7EA000, X
    LDA $02
    CMP #$00
    BEQ loc_0AF80A
    LDX $00
    JSL $@code_0AF586
    LDA $7EA000, X
    BNE loc_0AF854

  loc_0AF80A:
    LDA $02
    CMP #$01
    BEQ loc_0AF81C
    LDX $00
    JSL $@code_0AF565
    LDA $7EA000, X
    BNE loc_0AF868

  loc_0AF81C:
    LDA $02
    CMP #$02
    BEQ loc_0AF82E
    LDX $00
    JSL $@code_0AF514
    LDA $7EA000, X
    BNE loc_0AF87C

  loc_0AF82E:
    LDA $02
    CMP #$03
    BEQ loc_0AF890
    LDX $00
    JSL $@code_0AF53B
    LDA $7EA000, X
    BEQ loc_0AF890
    PHA 
    TXY 
    LDX $06
    JSL $@code_0AF53B
    STX $06
    TYX 
    STX $00
    LDA #$02
    STA $02
    JMP $&code_0AF7E9

  loc_0AF854:
    PHA 
    TXY 
    LDX $06
    JSL $@code_0AF586
    STX $06
    TYX 
    STX $00
    LDA #$01
    STA $02
    JMP $&code_0AF7E9

  loc_0AF868:
    PHA 
    TXY 
    LDX $06
    JSL $@code_0AF565
    STX $06
    TYX 
    STX $00
    LDA #$00
    STA $02
    JMP $&code_0AF7E9

  loc_0AF87C:
    PHA 
    TXY 
    LDX $06
    JSL $@code_0AF514
    STX $06
    TYX 
    STX $00
    LDA #$03
    STA $02
    JMP $&code_0AF7E9

  loc_0AF890:
    PLP 
    RTS 
}

code_0AF892 {
    PHP 
    REP #$20
    LDA $0962
    JSR $&code_0AFC4D
    STA $14
    LDA $0963
    JSR $&code_0AFC4D
    STA $18
    LDX #$0000
    JSL $@code_0AF4E5
    REP #$20
    TXA 
    CLC 
    ADC $0868
    TAX 
    STX $00
    SEP #$20
    LDA $7EA000, X
    PHA 

  code_0AF8BD:
    LDA $7FA000, X
    PHA 
    REP #$20
    TXA 
    SEC 
    SBC $0868
    TAX 
    SEP #$20
    PLA 
    STA $7FA000, X
    LDA $7EA000, X
    STA $02
    PLA 
    STA $7EA000, X
    LDY #$0000
    LDX $00
    PEA $&code_0AF8FF-1
    LDA $0964
    CMP #$01
    BNE loc_0AF8EE
    JMP $&code_0AF985

  loc_0AF8EE:
    CMP #$00
    BNE loc_0AF8F5
    JMP $&code_0AF9B5

  loc_0AF8F5:
    CMP #$02
    BNE loc_0AF8FC
    JMP $&code_0AF9E5

  loc_0AF8FC:
    JMP $&code_0AFA15
}

code_0AF8FF {
    STX $00
    LDA $0964
    CMP #$00
    BEQ loc_0AF912
    JSL $@code_0AF586
    LDA $7EA000, X
    BNE loc_0AF959

  loc_0AF912:
    LDA $0964
    CMP #$01
    BEQ loc_0AF925
    LDX $00
    JSL $@code_0AF565
    LDA $7EA000, X
    BNE loc_0AF967

  loc_0AF925:
    LDA $0964
    CMP #$02
    BEQ loc_0AF938
    LDX $00
    JSL $@code_0AF514
    LDA $7EA000, X
    BNE loc_0AF975

  loc_0AF938:
    LDA $0964
    CMP #$03
    BEQ loc_0AF983
    LDX $00
    JSL $@code_0AF53B
    LDA $7EA000, X
    BEQ loc_0AF983
    PHA 
    STX $00
    LDA #$02
    STA $0964
    DEC $0962
    JMP $&code_0AF8BD

  loc_0AF959:
    PHA 
    STX $00
    LDA #$01
    STA $0964
    DEC $0963
    JMP $&code_0AF8BD

  loc_0AF967:
    PHA 
    STX $00
    LDA #$00
    STA $0964
    INC $0963
    JMP $&code_0AF8BD

  loc_0AF975:
    PHA 
    STX $00
    LDA #$03
    STA $0964
    INC $0962
    JMP $&code_0AF8BD

  loc_0AF983:
    PLP 
    RTS 
}

code_0AF985 {
    PHP 
    REP #$20
    LDA $7EA000, X
    JSR $&code_0AFC55
    LDA $7E2004, X
    STA $08A6, Y
    LDA $7E2006, X
    STA $08AA, Y
    LDA $02
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2002, X
    STA $08A2, Y
    LDX $00
    JMP $&code_0AFA45
}

code_0AF9B5 {
    PHP 
    REP #$20
    LDA $7EA000, X
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2002, X
    STA $08A2, Y
    LDA $02
    JSR $&code_0AFC55
    LDA $7E2004, X
    STA $08A6, Y
    LDA $7E2006, X
    STA $08AA, Y
    LDX $00
    JMP $&code_0AFA45
}

code_0AF9E5 {
    PHP 
    REP #$20
    LDA $7EA000, X
    JSR $&code_0AFC55
    LDA $7E2002, X
    STA $08A2, Y
    LDA $7E2006, X
    STA $08AA, Y
    LDA $02
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2004, X
    STA $08A6, Y
    LDX $00
    JMP $&code_0AFA45
}

code_0AFA15 {
    PHP 
    REP #$20
    LDA $7EA000, X
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2004, X
    STA $08A6, Y
    LDA $02
    JSR $&code_0AFC55
    LDA $7E2002, X
    STA $08A2, Y
    LDA $7E2006, X
    STA $08AA, Y
    LDX $00
    JMP $&code_0AFA45
}

code_0AFA45 {
    JSR $&code_0AFA72
    PHX 
    LDA $7EA000, X
    JSR $&code_0AFC55
    LDA $7E2000, X
    STA $089E, Y
    LDA $7E2002, X
    STA $08A2, Y
    LDA $7E2004, X
    STA $08A6, Y
    LDA $7E2006, X
    STA $08AA, Y
    PLX 
    JSR $&code_0AFA72
    PLP 
    RTS 
}

code_0AFA72 {
    PHX 
    LDA $0962
    JSR $&code_0AFC4D
    STA $14
    CLC 
    ADC #$0010
    SEC 
    SBC $0812
    CMP #$0111
    BCC loc_0AFA8B
    JMP $&code_0AFACE

  loc_0AFA8B:
    LDA $0963
    JSR $&code_0AFC4D
    STA $18
    CLC 
    ADC #$0010
    SEC 
    SBC $0816
    CMP #$0111
    BCC loc_0AFAA3
    JMP $&code_0AFACE

  loc_0AFAA3:
    LDX #$0000
    JSL $@code_0AF472
    STA $089C, Y
    INC 
    STA $08A0, Y
    CLC 
    ADC #$001F
    STA $08A4, Y
    INC 
    STA $08A8, Y
    LDA #$0000
    STA $08AC, Y
    SEP #$20
    LDA $0967

  loc_0AFAC7:
    JSL $@chunk_008000.code_00804E
    DEC 
    BPL loc_0AFAC7
}

code_0AFACE {
    REP #$20
    PLX 
    RTS 
}

code_0AFAD2 {
    LDX #$0000
    TXY 

  loc_0AFAD6:
    LDA $0798, Y
    INY 
    STA $04
    LDA #$08
    STA $0C

  loc_0AFAE0:
    REP #$20
    LSR $04
    BCC loc_0AFB30
    LDA $&chunk_018000.unk19_01AF7B, X
    BMI loc_0AFB48
    AND #$3FFF
    CMP $05A8
    BNE loc_0AFB30

  loc_0AFAF3:
    PHX 
    PHY 
    LDA $&chunk_018000.unk19_01AF7B+2, X
    CMP #$FFFF
    BEQ loc_0AFB4B
    JSR $&code_0AFC4D
    STA $14
    LDA $&chunk_018000.unk19_01AF7B+3, X
    JSR $&code_0AFC4D
    STA $18
    TXA 
    CLC 
    ADC #$&chunk_018000.unk19_01AF7B+4
    TAX 
    LDY #$0960
    LDA #$0003
    MVN #$81, #$81
    JSR $&code_0AF749

  loc_0AFB1C:
    PLY 
    PLX 
    TXA 
    CLC 
    ADC #$0008
    TAX 
    LDA $&chunk_018000.unk19_01AF7B, X
    BMI loc_0AFB48
    BIT #$4000
    BNE loc_0AFAF3
    BRA loc_0AFB40

  loc_0AFB30:
    TXA 
    CLC 
    ADC #$0008
    TAX 
    LDA $&chunk_018000.unk19_01AF7B, X
    BMI loc_0AFB48
    BIT #$4000
    BNE loc_0AFB30

  loc_0AFB40:
    SEP #$20
    DEC $0C
    BNE loc_0AFAE0
    BRA loc_0AFAD6

  loc_0AFB48:
    SEP #$20
    RTL 

  loc_0AFB4B:
    LDA $&chunk_018000.unk19_01AF7B+4, X
    STA $00
    LDA $&chunk_018000.unk19_01AF7B+6, X
    JSR $&code_0AFC4D
    STA $14
    LDA $&chunk_018000.unk19_01AF7B+7, X
    JSR $&code_0AFC4D
    STA $18
    LDX #$0000
    JSL $@code_0AF4E5
    STX $02
    LDX $00
    LDA $7F0000, X
    LDX $02
    STA $7FA000, X
    LDA $00
    STA $7EA000, X
    REP #$20
    BRA loc_0AFB1C
}

code_0AFB7F {
    LDX #$0000
    TXY 

  loc_0AFB83:
    LDA $07F4, Y
    INY 
    STA $04
    LDA #$08
    STA $0C

  loc_0AFB8D:
    REP #$20
    LDA $&chunk_018000.unk20_01B27D, X
    BMI loc_0AFBCA
    LSR $04
    BCC loc_0AFBBC
    CMP $05A8
    BNE loc_0AFBBC
    PHX 
    PHY 
    LDA $&chunk_018000.unk20_01B27D+2, X
    JSR $&code_0AFC4D
    STA $14
    LDA $&chunk_018000.unk20_01B27D+3, X
    JSR $&code_0AFC4D
    STA $18
    LDA $&chunk_018000.unk20_01B27D+4, X
    AND #$0003
    STA $02
    JSR $&code_0AF7CA
    PLY 
    PLX 

  loc_0AFBBC:
    TXA 
    CLC 
    ADC #$0006
    TAX 
    SEP #$20
    DEC $0C
    BNE loc_0AFB8D
    BRA loc_0AFB83

  loc_0AFBCA:
    SEP #$20
    RTL 
}

code_0AFBCD {
    LDX #$0000
    TXY 

  loc_0AFBD1:
    LDA $07A8, Y
    EOR $07F4, Y
    INY 
    STA $0965
    LDA #$08

  loc_0AFBDD:
    PHA 
    REP #$20
    LDA $&chunk_018000.unk20_01B27D, X
    BMI loc_0AFC41
    LSR $0965
    BCC loc_0AFC31
    CMP #$0000
    BEQ loc_0AFC31
    CMP $05A8
    BNE loc_0AFC31
    SEP #$20
    LDA $&chunk_018000.unk20_01B27D+2, X
    STA $0962
    LDA $&chunk_018000.unk20_01B27D+3, X
    STA $0963
    LDA $&chunk_018000.unk20_01B27D+4, X
    AND #$03
    STA $0964
    LDA $&chunk_018000.unk20_01B27D+4, X
    LSR 
    LSR 
    AND #$3F
    STA $0967
    PHX 
    PHY 
    LDA #$00
    XBA 
    LDA $05, S
    TAX 
    LDA $@byte_0AFC45-1, X
    ORA $07F3, Y
    STA $07F3, Y
    JSR $&code_0AF892
    PLY 
    PLX 
    LDA $&chunk_018000.unk20_01B27D+5, X
    STA $0968

  loc_0AFC31:
    REP #$20
    TXA 
    CLC 
    ADC #$0006
    TAX 
    SEP #$20
    PLA 
    DEC 
    BNE loc_0AFBDD
    BRA loc_0AFBD1

  loc_0AFC41:
    SEP #$20
    PLA 
    RTL 
}

byte_0AFC45 [
  #80   ;00
  #40   ;01
  #20   ;02
  #10   ;03
  #08   ;04
  #04   ;05
  #02   ;06
  #01   ;07
]

code_0AFC4D {
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    RTS 
}

code_0AFC55 {
    AND #$00FF
    ASL 
    ASL 
    ASL 
    TAX 
    RTS 
}

code_0AFC5D {
    PHP 
    SEP #$20
    STA $0674
    STA $APUIO0

  loc_0AFC66:
    CMP $APUIO0
    BNE loc_0AFC66
    LDA #$01
    STA $APUIO0
    PLP 
    RTL 
}

code_0AFC72 {
    PHP 
    SEP #$20
    LDA #$84

  loc_0AFC77:
    PHA 
    STA $0102
    PHA 
    PLB 
    LDY #$8000

  loc_0AFC80:
    LDA #$12
    CMP $0001, Y
    BNE loc_0AFCA5
    LDA #$34
    CMP $0002, Y
    BNE loc_0AFCA5
    LDA $0000, Y
    CMP #$D7
    BCC loc_0AFCA5
    CMP #$DC
    BCS loc_0AFCA5
    PHY 
    PHP 
    STY $0100
    JSL $@chunk_048000.code_049288
    PLP 
    PLY 
    INY 

  loc_0AFCA5:
    INY 
    CPY #$FFF0
    BCC loc_0AFC80
    PLA 
    INC 
    CMP #$8D
    BCC loc_0AFC77

  loc_0AFCB1:
    BRA loc_0AFCB1
}