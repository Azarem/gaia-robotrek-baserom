?BANK 00

?INCLUDE 'actor_04B763'
?INCLUDE 'actor_04B837'
?INCLUDE 'actor_04BB2E'
?INCLUDE 'actor_0AEECD'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0A8000'
?INCLUDE 'chunk_0B8000'
?INCLUDE 'combat_map_table_01ABF7'
?INCLUDE 'music_list_01CA3C'
?INCLUDE 'palettes_026BE8'
?INCLUDE 'script_meta_028000'
?INCLUDE 'unk36_list_108000'

!INIDISP                        2100
!BGMODE                         2105
!MOSAIC                         2106
!BG12NBA                        210B
!VMADDL                         2116
!W12SEL                         2123
!W34SEL                         2124
!WOBJSEL                        2125
!WH0                            2126
!WH1                            2127
!WH2                            2128
!WH3                            2129
!WOBJLOG                        212B
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132
!APUIO0                         2140
!APUIO1                         2141
!WRMPYA                         4202
!WRMPYB                         4203
!WRDIVL                         4204
!WRDIVB                         4206
!MDMAEN                         420B
!HDMAEN                         420C
!RDDIVL                         4214
!RDMPYL                         4216
!DMAP0                          4300
!BBAD0                          4301
!A1T0L                          4302
!A1B0                           4304
!DAS0L                          4305

---------------------------------------------

emulation_mode_reset_008000 {
    SEI 
    CLC 
    XCE 
    STZ $MDMAEN
    STZ $HDMAEN
    JML $@code_00801D
}
---------------------------------------------

native_mode_nmi_00800D {
    JML $@chunk_0B8000.code_0BFB43
}
---------------------------------------------

native_mode_irq_008011 {
    JML $@chunk_0B8000.code_0BFBC8
}
---------------------------------------------

native_mode_cop_008015 {
    JML $@code_009EE8
}
---------------------------------------------

native_mode_brk_008019 {
    JML $@chunk_0B8000.code_0BFBC9
}

code_00801D {
    CLD 
    REP #$30
    LDA #$0000
    TCD 
    LDA #$01FF
    TCS 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    JSL $@code_0082FF
    LDX #$0008
    JSL $@code_008223
    JSL $@code_0081FC

  loc_00803D:
    JSL $@code_0081FC
    JSL $@chunk_048000.code_048000
    JSL $@code_008199
    BRA loc_00803D

  code_00804B:
    INC $00CF

  code_00804E:
    PHB 
    PHA 
    XBA 
    PHA 
    PHX 
    PHY 
    LDA #$81
    PHA 
    PLB 
    LDX #$0006
    LDY $D1, X
    PHY 
    LDY $CD
    PHY 
    JSL $@code_008280
    LDX #$0000
    LDY #$&code_0083F7
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_008591
    JSL $@code_008277
    JSL $@code_0081FC
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480CB
    LDX #$0000
    LDY #$&code_00833F
    JSL $@code_008277
    JSL $@code_008296
    PLY 
    STY $CD
    LDX #$0006
    PLY 
    STY $D1, X
    PLY 
    PLX 
    PLA 
    XBA 
    PLA 
    PLB 
    RTL 
}

code_0080A3 {
    PHB 
    PHA 
    XBA 
    PHA 
    PHX 
    PHY 
    LDA #$81
    PHA 
    PLB 
    LDX #$0006
    LDY $D1, X
    PHY 
    LDY $CD
    PHY 
    JSL $@code_008280
    LDX #$0000
    LDY #$&code_0083F7
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_0085AB
    JSL $@code_008277
    JSL $@code_0081FC
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480CB
    LDX #$0000
    LDY #$&code_00833F
    JSL $@code_008277
    JSL $@code_008296
    PLY 
    STY $CD
    LDX #$0006
    PLY 
    STY $D1, X
    PLY 
    PLX 
    PLA 
    XBA 
    PLA 
    PLB 
    RTL 
}

code_0080F8 {
    PHP 
    SEP #$20
    LDX #$0006
    LDY $D1, X
    PHY 
    LDY $CD
    PHY 
    JSL $@code_008280
    LDX #$0000
    LDY #$&code_0083F7
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_00859E
    JSL $@code_008277
    JSL $@code_0081FC
    LDX #$0000
    LDY #$&code_00833F
    JSL $@code_008277
    JSL $@code_008296
    PLY 
    STY $CD
    LDX #$0006
    PLY 
    STY $D1, X
    PLP 
    RTL 
}

code_008139 {
    PHB 
    PHA 
    XBA 
    PHA 
    PHX 
    PHY 
    LDA #$81
    PHA 
    PLB 
    LDX #$0006
    LDY $D1, X
    PHY 
    LDY $CD
    PHY 
    JSL $@code_008280
    LDX #$0000
    LDY #$&code_0083F7
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_008595
    JSL $@code_008277
    JSL $@code_0081FC
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480CB
    LDX #$0000
    LDY #$&code_00833F
    JSL $@code_008277
    JSL $@code_008296
    PLY 
    STY $CD
    LDX #$0006
    PLY 
    STY $D1, X
    PLY 
    PLX 
    PLA 
    XBA 
    PLA 
    PLB 
    RTL 
}

code_00818E {
    JSR $&code_0081ED
    BNE code_00818E

  loc_008193:
    JSR $&code_0081ED
    BEQ loc_008193
    RTL 
}

code_008199 {
    LDA $0594
    BMI loc_0081EC
    BNE loc_0081E2
    LDA $0561
    BIT #$10
    BEQ loc_0081EC
    INC $0594
    LDA #$0B
    STA $INIDISP
    REP #$20
    LDY #$&chunk_018000.consolestring_01E84D
    JSL $@chunk_0B8000.code_0BCCD1
    SEP #$20

  loc_0081BA:
    JSR $&code_0081ED
    LDA $0EE2
    BIT #$01
    BNE loc_0081BA

  loc_0081C4:
    JSR $&code_0081ED
    BNE loc_0081C4

  loc_0081C9:
    JSR $&code_0081ED
    BEQ loc_0081C9
    LDA #$0F
    STA $INIDISP
    REP #$20
    LDY #$&chunk_018000.consolestring_01E870
    JSL $@chunk_0B8000.code_0BCCD1
    SEP #$20
    JSR $&code_0081ED
    RTL 

  loc_0081E2:
    LDA $0561
    BIT #$10
    BNE loc_0081EC
    STZ $0594

  loc_0081EC:
    RTL 
}

code_0081ED {
    PEI ($32)
    JSL $@chunk_048000.code_048000
    PLY 
    STY $32
    LDA $0567
    BIT #$10
    RTS 
}

code_0081FC {
    JSL $@chunk_048000.code_0480CB

  code_008200:
    LDX $CB
    CPX $C9
    BEQ loc_00821E
    TXA 
    INC 
    AND #$1F
    STA $CB
    LDA #$00
    XBA 
    LDA $A9, X
    STZ $A9, X
    BMI loc_00821E
    TAX 
    STX $CD
    PEA $&code_008200-1
    JMP ($00D1, X)

  loc_00821E:
    JSL $@chunk_048000.code_0480BA
    RTL 
}

code_008223 {
    LDA $00C9
    INC 
    AND #$1F
    CMP $00CB
    BNE loc_008231
    JSR $&code_0082CA

  loc_008231:
    LDY $00C9
    STA $00C9
    TXA 
    STA $00A9, Y
    RTL 
}

code_00823C {
    LDX $CD
    PLY 
    INY 
    STY $D1, X
    PLA 
    RTS 
}

code_008244 {
    LDA $C9
    INC 
    AND #$1F
    CMP $CB
    BNE loc_008250
    JSR $&code_0082CA

  loc_008250:
    LDY $C9
    STA $C9
    LDX $CD
    TXA 
    STA $00A9, Y
    PLY 
    INY 
    STY $D1, X
    PLA 
    RTS 
}

code_008260 {
    LDA $C9
    INC 
    AND #$1F
    CMP $CB
    BNE loc_00826C
    JSR $&code_0082CA

  loc_00826C:
    STY $D1, X
    LDY $C9
    STA $C9
    TXA 
    STA $00A9, Y
    RTL 
}

code_008277 {
    PHP 
    REP #$20
    TYA 
    STA $00D1, X
    PLP 
    RTL 
}

code_008280 {
    LDA $CF
    BNE loc_008285
    RTL 

  loc_008285:
    STZ $CF
    LDA $CB
    DEC 
    AND #$1F
    STA $CB
    LDY #$00A9
    LDA #$12
    STA ($CB), Y
    RTL 
}

code_008296 {
    RTL 
}

code_008297 {
    TXA 
    STA $00D0
    RTL 
}

code_00829C {
    STY $D1, X
    TXA 
    STA $D0
    RTL 
}

code_0082A2 {
    LDX $CD
    TXA 
    STA $D0
    PLY 
    INY 
    STY $D1, X
    PLA 
    RTS 
}

code_0082AD {
    LDA $D0
    BNE loc_0082B2
    RTL 

  loc_0082B2:
    LDA $C9
    INC 
    AND #$1F
    CMP $CB
    BNE loc_0082BE
    JSR $&code_0082CA

  loc_0082BE:
    LDY $C9
    STA $C9
    LDA $D0
    STA $00A9, Y
    STZ $D0
    RTL 
}

code_0082CA {
    PHD 
    PHY 
    PHX 
    PHA 
    LDA #$00
    TCD 
    LDX $CB
    TXA 
    INC 
    AND #$1F
    STA $CB
    LDA #$00
    XBA 
    LDA $A9, X
    BMI loc_0082F8
    STZ $A9, X
    PEI ($CD)
    TAX 
    STX $CD
    JSR ($00D1, X)
    PLX 
    STX $CD
    TSX 
    CPX #$0100
    BCC loc_0082FD
    PLA 
    PLX 
    PLY 
    PLD 
    RTS 

  loc_0082F8:
    PLA 
    PLX 
    PLY 
    PLD 
    RTS 

  loc_0082FD:
    BRA loc_0082FD
}

code_0082FF {
    LDX #$0000
    STX $CB
    STX $C9
    STX $CD
    STZ $CF
    STZ $D0
    LDX #$&code_00833F
    STX $D1
    LDX #$&code_00841C
    STX $D3
    LDX #$&code_00855C
    STX $D5
    LDX #$&code_00856F
    STX $D7
    LDX #$&code_0085B8
    STX $D9
    LDX #$&code_0085F6
    STX $DB
    LDX #$&code_008683
    STX $DD
    LDX #$&code_0086E1
    STX $DF
    LDX #$&code_008775
    STX $E1
    LDX #$&code_008595
    STX $E3
    RTL 
}

code_00833F {
    LDY $05A6
    BEQ loc_008347
    JMP $&code_0083EB

  loc_008347:
    LDX #$0000
    STX $05AC
    STX $05AE
    LDY $05AA
    BNE loc_008358
    JMP $&code_0083F5

  loc_008358:
    CPY #$0398
    BCC loc_008360
    JMP $&code_0083F5

  loc_008360:
    LDX $&chunk_018000.table_0183E8, Y
    BNE loc_008368
    JMP $&code_0083F5

  loc_008368:
    LDA $0000, X
    CMP #$FF
    BNE loc_008372
    JMP $&code_0083F5

  loc_008372:
    LDA $0BB2
    SEC 
    SBC $0000, X
    CMP $0002, X
    BCS loc_00838A
    LDA $0BB4
    SEC 
    SBC $0001, X
    CMP $0003, X
    BCC loc_008396

  loc_00838A:
    REP #$20
    TXA 
    CLC 
    ADC #$0009
    TAX 
    SEP #$20
    BRA loc_008368

  loc_008396:
    REP #$20
    LDA $0000, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $00
    LDA $0001, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $02
    LDA $0002, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$000F
    STA $04
    LDA $0003, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$000F
    STA $06
    LDA $0BA6
    SEC 
    SBC $00
    CMP $04
    BCS code_0083F5
    LDA $0BA8
    SEC 
    SBC $02
    CMP $06
    BCS code_0083F5
    SEP #$20
    JSR $&code_009C6F
    BCS code_0083F5
}

code_0083EB {
    LDX #$0002
    JSL $@code_008223
    INC $05D8
}

code_0083F5 {
    SEP #$20

  code_0083F7:
    JSL $@chunk_0A8000.code_0AF2DB
    LDX #$0006
    JSL $@code_008223
    JSL $@code_0082AD
    LDX #$00FE
    JSL $@code_008223
    LDX #$0000
    JSL $@code_008223
    LDX #$0004
    JSL $@code_008223
    RTS 
}

code_00841C {
    LDA $05B1
    BIT #$01
    BEQ loc_00843C
    LDA $05AC
    CMP #$07
    BNE loc_00843C
    REP #$20
    LDA #$832E
    JSL $@code_00DC12
    SEP #$20
    BCC loc_00843C
    LDA #$04
    STA $05AC

  loc_00843C:
    LDA $05AE
    BNE loc_00844D
    LDX #$FFFF
    STX $056E
    LDA $05AC
    JSR $&code_0096C4

  loc_00844D:
    STZ $66
    STZ $HDMAEN
    JSL $@chunk_048000.code_0480CB
    JSL $@chunk_048000.code_0480E5
    LDY $05A6
    STY $05A8
    STY $05AA
    ASL $05AA
    ROL $05AB
    LDY #$0000
    STY $05A6
    JSR $&code_009955
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480BA
    JSL $@chunk_048000.code_0480D8
    LDA $05AC
    JSR $&code_0097F8
    LDX #$0006
    LDY #$&code_008591
    JSL $@code_008277
    JSL $@chunk_0A8000.code_0AFBCD
    LDX #$0000
    LDY #$&code_0083F7
    JSL $@code_008277
    LDA $05AC
    CMP #$0A
    BCS loc_0084BE
    LDA $05B6
    CMP #$0A
    BCS loc_0084BE
    LDX #$0000
    LDY #$&code_00833F
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_00856F
    JSL $@code_008277

  loc_0084BE:
    LDX #$0000
    STX $0560
    LDX #$70FF
    STX $056A
    RTS 
}

code_0084CB {
    LDX #$FFFF
    STX $056E
    LDA #$1C
    STA $0879
    LDA #$04
    JSR $&code_0096C4
    LDA #$20
    JSL $@chunk_048000.code_0480F2
    STZ $66
    STZ $HDMAEN
    JSL $@chunk_048000.code_0480CB
    JSL $@chunk_048000.code_0480E5
    LDY $05A6
    STY $05A8
    STY $05AA
    ASL $05AA
    ROL $05AB
    LDY #$0000
    STY $05A6
    JSR $&code_009A45
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480BA
    JSL $@chunk_048000.code_0480D8
    LDA #$04
    JSR $&code_0097F8
    LDY #$0000
    STY $05AA
    LDX #$0002
    LDY #$&code_00841C
    JSL $@code_008277
    LDX #$0006
    LDY #$&code_00857C
    JSL $@code_008277
    LDX #$0000
    STX $0560
    LDX #$70FF
    STX $056A
    RTS 
}

code_00853E {
    LDX #$0000
    JSL $@actor_0AEECD.code_0AEEED
    LDA $085E
    BIT #$60
    BNE loc_008550
    JSL $@actor_0AEECD.code_0AF166

  loc_008550:
    LDX #$0002
    JSL $@actor_0AEECD.code_0AEEED
    JSL $@chunk_048000.code_048217
    RTL 
}

code_00855C {
    LDX #$0000
    JSL $@actor_0AEECD.code_0AEF39
    JSL $@actor_0AEECD.code_0AF166
    LDX #$0002
    JSL $@actor_0AEECD.code_0AEF39
    RTS 
}

code_00856F {
    JSL $@code_00E62D
    JSL $@code_00E8D5
    JSL $@code_00E9D3
    RTS 
}

code_00857C {
    JSL $@code_00E6A6
    JSL $@code_00E8D5
    JSL $@code_00E9D3
    JSL $@code_00EAA8
    JSL $@code_00EBF1
    RTS 
}

code_008591 {
    JSL $@code_00E71C

  code_008595:
    JSL $@code_00E8D5
    JSL $@code_00E9D3
    RTS 
}

code_00859E {
    JSL $@code_00E781
    JSL $@code_00E8D5
    JSL $@code_00E9D3
    RTS 
}

code_0085AB {
    JSL $@code_00E7E8
    JSL $@code_00E846
    JSL $@code_00E9D3
    RTS 
}

code_0085B8 {
    JSL $@chunk_048000.code_04A484
    JSL $@chunk_048000.code_04A34F
    JSL $@chunk_048000.code_049104
    JSL $@chunk_08D15C.code_08E950
    LDA #$80
    STA $0594
    LDY #$0000
    STY $05A6
    JSL $@chunk_048000.code_048572
    JSL $@chunk_08D15C.code_08F448
    LDY #$01C1
    STY $05A6
    STY $05A8
    LDY #$0002
    STY $05AC
    JSL $@code_0082FF
    LDX #$0000
    JSL $@code_008223
    RTS 
}

code_0085F6 {
    LDA #$F1
    STA $APUIO0

  loc_0085FB:
    JSL $@code_0082A2
    LDA $APUIO0
    CMP #$F1
    BNE loc_0085FB
    LDA #$01
    STA $APUIO0

  loc_00860B:
    JSL $@code_0082A2
    LDA $APUIO0
    BNE loc_00860B

  code_008614:
    LDA #$F0
    STA $APUIO0

  loc_008619:
    JSL $@code_0082A2
    LDA $APUIO0
    BNE loc_008619
    JSL $@code_0082A2
    LDA #$FF
    STA $APUIO0
    REP #$20
    LDA $0872
    ASL 
    CLC 
    ADC $0872
    STA $0876
    TAX 
    LDA $@music_list_01CA3C-3, X
    STA $4E
    STA $055D
    SEP #$20
    LDA $@music_list_01CA3C-1, X
    STA $50
    STA $055F
    JSL $@chunk_048000.code_0480BA
    INC $087C
    JSL $@chunk_048000.code_049111
    STZ $087C
    JSL $@chunk_048000.code_0480CB
    LDY #$FFFF
    STY $0876
    JSL $@code_0082A2
    JSL $@code_0082A2
    LDA #$01
    STA $APUIO0
    JSL $@code_0082A2
    LDY #$0000
    STY $0878
    STY $0876
    STY $0872
    RTS 
}

code_008683 {
    PHB 
    LDA #$7F
    PHA 
    PLB 
    REP #$20
    STZ $0E38
    LDX #$0016

  loc_008690:
    LDA $0E20, X
    BNE loc_0086AD

  loc_008695:
    DEX 
    DEX 
    BPL loc_008690
    LDA $0E38
    BEQ loc_0086A9
    SEP #$20
    PLB 
    LDX #$000C
    JSL $@code_008223
    RTS 

  loc_0086A9:
    SEP #$20
    PLB 
    RTS 

  loc_0086AD:
    DEC $0D00, X
    BPL loc_0086DC
    DEC $0DC0, X
    BNE loc_0086D2

  loc_0086B7:
    JSL $@chunk_08D15C.code_08E757
    BCC loc_0086D8
    LDA $0D30, X
    AND #$FF00
    BEQ loc_0086CA
    DEC $0D60, X
    BNE loc_0086B7

  loc_0086CA:
    STZ $0E20, X
    STZ $0DD8, X
    BRA loc_008695

  loc_0086D2:
    LDA $0D18, X
    STA $0D00, X

  loc_0086D8:
    JSL $@chunk_08D15C.code_08E805

  loc_0086DC:
    STX $0E38
    BRA loc_008695
}
---------------------------------------------

code_0086E1 {
    LDA $0B72
    BIT #$40
    BNE loc_00871C
    LDA #$80
    STA $0594
    LDA #$80
    TSB $0B72
    LDX #$0006
    LDY #$&code_0085AB
    JSL $@code_008277
    JSL $@chunk_048000.code_04FEDF
    JSL $@code_008244
    JSL $@code_008244
    LDX #$0000
    STX $0ECE
    STX $0ED0
    LDX #$000E
    LDY #$&code_0086E1
    JSL $@code_008277
    RTS 

  loc_00871C:
    LDX #$0000
    STX $0B72
    STX $0B70
    STX $0ECE
    STX $0ED0
    JSL $@chunk_048000.code_04A2DF
    JSL $@chunk_048000.code_04A305
    JSL $@chunk_048000.code_04A323
    JSL $@chunk_048000.code_04FF7B
    JSL $@code_00E7E8
    STZ $0594
    LDX #$0006
    LDY #$&code_00856F
    JSL $@code_008277
    LDX #$000E
    LDY #$&code_0086E1
    JSL $@code_008277
    RTS 
}

code_008757 {
    LDA #$02
    TRB $0B72
    JSL $@chunk_048000.code_04FE22
    RTS 
}

code_008761 {
    LDA #$04
    TRB $0B72
    JSL $@chunk_048000.code_04FE78
    RTS 
}

code_00876B {
    LDA #$08
    TRB $0B72
    JSL $@chunk_048000.code_04FE70
    RTS 
}

code_008775 {
    LDA $0B72
    BIT #$01
    BNE loc_0087CB
    BIT #$02
    BNE code_008757
    BIT #$04
    BNE code_008761
    BIT #$08
    BNE code_00876B
    BIT #$40
    BEQ loc_00878F
    JMP $&code_00882C

  loc_00878F:
    BIT #$20
    BEQ loc_008796
    JMP $&code_008869

  loc_008796:
    LDA #$80
    STA $0594
    LDA #$00
    JSR $&code_0096C4
    LDA #$80
    TSB $0B72
    LDX #$0006
    LDY #$&code_0085AB
    JSL $@code_008277
    JSL $@code_008244
    JSL $@chunk_048000.code_0480E5
    JSL $@code_009D08
    LDX #$001A
    LDY #$&code_008EEB
    JSL $@code_008260
    JSL $@code_008244
    BRA loc_008814

  loc_0087CB:
    LDA #$01
    TRB $0B72
    JSL $@chunk_048000.code_0480E5
    STZ $66
    STZ $HDMAEN
    LDA #$16
    STA $05A0
    LDX #$0000
    STX $0ECE
    STX $0ED0
    STX $0EE8
    STX $0EEA
    LDX #$0002
    JSL $@actor_0AEECD.code_0AEEED
    JSL $@chunk_048000.code_048352
    JSL $@chunk_048000.code_049E53
    JSL $@chunk_048000.code_04A323
    JSL $@chunk_048000.code_04FEA6
    JSL $@chunk_08D15C.code_08E97E
    JSL $@chunk_048000.code_04FEC0
    JSL $@code_008244
    JSL $@code_008244

  loc_008814:
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480D8
    LDA #$0F
    STA $INIDISP
    LDX #$0010
    LDY #$&code_008775
    JSL $@code_008277
    RTS 
}

code_00882C {
    JSL $@chunk_048000.code_0480E5
    JSL $@code_009E27
    JSL $@code_008244
    JSL $@chunk_048000.code_048000
    JSL $@chunk_048000.code_0480D8
    LDA #$00
    JSR $&code_0097F8
    STZ $0594
    LDX #$0006
    LDY #$&code_00856F
    JSL $@code_008277
    LDX #$0010
    LDY #$&code_008775
    JSL $@code_008277
    LDX #$0000
    STX $0560
    LDX #$70FF
    STX $056A
    RTS 
}

code_008869 {
    JSL $@chunk_0B8000.code_0BD870
    JSL $@chunk_048000.code_0480E5
    JSL $@code_009E27
    LDX #$0006
    LDY #$&code_00856F
    JSL $@code_008277
    LDX #$0010
    LDY #$&code_008775
    JSL $@code_008277
    LDA #$00
    STA $05AC
    LDX $05E8
    STX $05A6
    STZ $05E8
    CPX #$01C0
    BEQ loc_00889F
    STZ $0594

  loc_00889F:
    LDX #$0000
    STX $0560
    LDX #$70FF
    STX $056A
    RTS 
}

code_0088AC {
    LDA $0596
    STA $05A0
    LDA #$A1
    STA $05A2
    LDA $059D
    CMP #$E4
    BCS loc_0088C6
    LDA #$E4
    STA $COLDATA
    STA $059D

  loc_0088C6:
    REP #$20
    LDA #$0132
    STA $7E3FA6
    LDA #$0020
    STA $7E3FA8
    LDA #$0020
    STA $7E3FAA
    LDA #$0020
    STA $7E3FAC
    LDA #$0150
    STA $7E3FAE
    LDA #$0000
    STA $7E3FB0
    LDA #$0032
    STA $7E3FB6
    LDA #$FF20
    STA $7E3FB8
    LDA #$FF20
    STA $7E3FBA
    LDA #$FF20
    STA $7E3FBC
    LDA #$0050
    STA $7E3FBE
    LDA #$0000
    STA $7E3FC0
    SEP #$20
    LDX #$0018
    LDY #$&code_008928
    JSL $@code_008277

  code_008928:
    REP #$20
    LDX $0886
    LDA $0020, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $00
    LDA $0000, X
    SEC 
    SBC $0812
    PHA 
    SEC 
    SBC #$0008
    STA $14
    PLA 
    CLC 
    ADC #$0008
    STA $16
    LDX $0884
    LDA $14
    SEC 
    SBC $00
    CLC 
    ADC $@unk33_008A2B, X
    BMI loc_008964
    CMP #$0100
    BCC loc_008967
    LDA #$00FF
    BRA loc_008967

  loc_008964:
    LDA #$0001

  loc_008967:
    SEP #$20
    STA $7E3FA9
    REP #$20
    LDA $16
    CLC 
    ADC $00
    SEC 
    SBC $@unk33_008A2B, X
    BMI loc_008985
    CMP #$0100
    BCC loc_008988
    LDA #$00FF
    BRA loc_008988

  loc_008985:
    LDA #$0001

  loc_008988:
    SEP #$20
    STA $7E3FB9
    REP #$20
    LDA $14
    SEC 
    SBC $00
    CLC 
    ADC $@unk33_008A2B+2, X
    BMI loc_0089A6
    CMP #$0100
    BCC loc_0089A9
    LDA #$00FF
    BRA loc_0089A9

  loc_0089A6:
    LDA #$0001

  loc_0089A9:
    SEP #$20
    STA $7E3FAB
    REP #$20
    LDA $16
    CLC 
    ADC $00
    SEC 
    SBC $@unk33_008A2B+2, X
    BMI loc_0089C7
    CMP #$0100
    BCC loc_0089CA
    LDA #$00FF
    BRA loc_0089CA

  loc_0089C7:
    LDA #$0001

  loc_0089CA:
    SEP #$20
    STA $7E3FBB
    REP #$20
    LDA $14
    SEC 
    SBC $00
    CLC 
    ADC $@unk33_008A2B+4, X
    BMI loc_0089E8
    CMP #$0100
    BCC loc_0089EB
    LDA #$00FF
    BRA loc_0089EB

  loc_0089E8:
    LDA #$0001

  loc_0089EB:
    SEP #$20
    STA $7E3FAD
    REP #$20
    LDA $16
    CLC 
    ADC $00
    SEC 
    SBC $@unk33_008A2B+4, X
    BMI loc_008A09
    CMP #$0100
    BCC loc_008A0C
    LDA #$00FF
    BRA loc_008A0C

  loc_008A09:
    LDA #$0001

  loc_008A0C:
    SEP #$20
    STA $7E3FBD
    LDA #$28
    XBA 
    LDA #$7E
    LDY #$3FA6
    JSL $@actor_0AEECD.code_0AF26D
    LDA #$29
    XBA 
    LDA #$7E
    LDY #$3FB6
    JSL $@actor_0AEECD.code_0AF26D
    RTS 
}
---------------------------------------------

unk33_008A2B [
  unk33 < #$0000, #$0010, #$0020 >   ;00
  unk33 < #$0000, #$0010, #$0000 >   ;01
  unk33 < #$0010, #$0000, #$0020 >   ;02
  unk33 < #$0010, #$0000, #$0000 >   ;03
]
---------------------------------------------

code_008A43 {
    LDA #$2C
    XBA 
    LDA #$80
    LDY #$&binary_008A50
    JSL $@actor_0AEECD.code_0AF26D
    RTS 
}
---------------------------------------------

binary_008A50 #1F157010711500
---------------------------------------------

code_008A57 {
    PHB 
    LDA #$20
    STA $CGWSEL
    LDA #$20
    STA $WOBJSEL
    LDA $0882
    STA $CGADSUB
    STA $05A2
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDX #$0000
    TXY 

  loc_008A75:
    LDA $@unk18_008C49, X
    STA $3F10, Y
    LDA $@unk18_008C49+1, X
    STA $3F11, Y
    INX 
    INX 
    INX 
    INY 
    INY 
    INY 
    CPY #$000F
    BNE loc_008A75
    LDA #$0000
    STA $3F10, Y
    LDY #$0000

  loc_008A97:
    LDA $@unk18_008C49, X
    STA $3F42, Y
    LDA $@unk18_008C49+1, X
    STA $3F43, Y
    INX 
    INX 
    INX 
    INY 
    INY 
    INY 
    CPY #$000F
    BNE loc_008A97
    LDA #$0000
    STA $3F42, Y
    PLB 
    SEP #$20
    LDX #$0014
    LDY #$&code_008AC3
    JSL $@code_008277

  code_008AC3:
    LDA $087E
    BNE loc_008ACB
    JMP $&code_008C48

  loc_008ACB:
    ASL 
    STA $08
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDY #$0002
    STY $5000
    LDX $0880
    LDA $0000, X
    SEC 
    SBC $0812
    STA $16
    LDA $0002, X
    SEC 
    SBC $0816
    SEC 
    SBC #$10
    STA $1A
    SEC 
    SBC $08
    BEQ loc_008B31
    BCS loc_008B33
    LDA #$01
    STA $3F10
    STA $3F42
    STA $3F13
    STA $3F45
    LDA $1A
    BNE loc_008B0B
    INC 

  loc_008B0B:
    ORA #$80
    STA $3F16
    STA $3F48
    LDA $08
    SEC 
    SBC $1A
    REP #$20
    AND #$00FF
    PHA 
    CLC 
    ADC #$5100
    STA $3F17
    PLA 
    CLC 
    ADC #$5300
    STA $3F49
    SEP #$20
    BRA loc_008B68

  loc_008B31:
    LDA #$01

  loc_008B33:
    TAY 
    LDA #$01
    STA $3F10
    STA $3F42
    TYA 
    CMP #$80
    BCC loc_008B4C
    SEC 
    SBC #$7F
    STA $3F10
    STA $3F42
    LDA #$7F

  loc_008B4C:
    STA $3F13
    STA $3F45
    LDA $08
    ORA #$80
    STA $3F16
    STA $3F48
    LDY #$5100
    STY $3F17
    LDY #$5300
    STY $3F49

  loc_008B68:
    LDA #$FF
    CLC 
    ADC $0816
    SEC 
    SBC $0002, X
    SEC 
    SBC $08
    BCS loc_008B8B
    EOR #$FF
    INC 
    STA $0A
    LDA $08
    SEC 
    SBC $0A
    ORA #$80
    STA $3F19
    STA $3F4B
    BRA loc_008B95

  loc_008B8B:
    LDA $08
    ORA #$80
    STA $3F19
    STA $3F4B

  loc_008B95:
    LDY #$5201
    STY $3F1A
    LDY #$5401
    STY $3F4C
    REP #$20
    LDA $08
    AND #$00FF
    STA $14
    STA $0C
    TAX 
    STZ $18
    STZ $0E
    LDY #$0000
    SEP #$20

  code_008BB6:
    LDA $16
    SEC 
    SBC $14
    BCS loc_008BBF
    LDA #$00

  loc_008BBF:
    STA $5100, X
    STA $5200, Y
    LDA $16
    CLC 
    ADC $14
    BCC loc_008BCE
    LDA #$FF

  loc_008BCE:
    DEC 
    STA $5300, X
    STA $5400, Y
    INY 
    DEX 
    LDA $18
    ASL 
    DEC 
    STA $0A
    INC $18
    LDA $08
    SEC 
    SBC $0A
    STA $08
    BCS code_008BB6
    LDA $0A
    CMP #$FF
    BEQ code_008BB6
    PHX 
    PHY 
    LDX $0C
    LDY $0E
    LDA $16
    INC 
    SEC 
    SBC $18
    BCS loc_008BFE
    LDA #$00

  loc_008BFE:
    STA $5100, Y
    STA $5200, X
    LDA $16
    DEC 
    CLC 
    ADC $18
    BCC loc_008C0E
    LDA #$FF

  loc_008C0E:
    DEC 
    STA $5300, Y
    STA $5400, X
    DEC $0C
    INC $0E
    PLY 
    PLX 
    LDA $14
    DEC 
    ASL 
    CLC 
    ADC $08
    STA $08
    DEC $14
    LDA $14
    CMP $18
    BCC loc_008C2F
    JMP $&code_008BB6

  loc_008C2F:
    PLB 
    LDA #$26
    XBA 
    LDA #$7E
    LDY #$3F10
    JSL $@actor_0AEECD.code_0AF257
    LDA #$27
    XBA 
    LDA #$7E
    LDY #$3F42
    JSL $@actor_0AEECD.code_0AF257
}

code_008C48 {
    RTS 
}
---------------------------------------------

unk18_008C49 [
  unk18 < #01, #$5000 >   ;00
  unk18 < #01, #$5000 >   ;01
  unk18 < #FF, #$5100 >   ;02
  unk18 < #FF, #$5200 >   ;03
  unk18 < #01, #$5000 >   ;04
  unk18 < #01, #$5001 >   ;05
  unk18 < #01, #$5001 >   ;06
  unk18 < #FF, #$5300 >   ;07
  unk18 < #FF, #$5400 >   ;08
  unk18 < #01, #$5001 >   ;09
]
---------------------------------------------

code_008C67 {
    REP #$20
    LDX #$0000

  loc_008C6C:
    LDA #$00A0
    STA $7E3F10, X
    LDA #$5000
    STA $7E3F11, X
    INX 
    INX 
    INX 
    CPX #$0018
    BNE loc_008C6C
    LDA #$0000
    STA $7E3F10, X
    SEP #$20
    LDX #$0014
    LDY #$&code_008C95
    JSL $@code_008277

  code_008C95:
    REP #$20
    LDA $0814
    STA $14
    LDA $0818
    STA $18
    LDA $32
    LSR 
    LSR 
    CLC 
    ADC $18
    AND #$001F
    ASL 
    TAX 
    LDY #$0000
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20

  loc_008CB9:
    LDA $@word_008CDC, X
    CLC 
    ADC $14
    STA $5000, Y
    INX 
    INX 
    INY 
    INY 
    CPY #$0040
    BNE loc_008CB9
    PLB 
    SEP #$20
    LDA #$0D
    XBA 
    LDA #$7E
    LDY #$3F10
    JSL $@actor_0AEECD.code_0AF257
    RTS 
}
---------------------------------------------

word_008CDC [
  #$0000   ;00
  #$0000   ;01
  #$0000   ;02
  #$0000   ;03
  #$0001   ;04
  #$0001   ;05
  #$0001   ;06
  #$0001   ;07
  #$0001   ;08
  #$0002   ;09
  #$0002   ;0A
  #$0002   ;0B
  #$0002   ;0C
  #$0003   ;0D
  #$0003   ;0E
  #$0004   ;0F
  #$0004   ;10
  #$0003   ;11
  #$0003   ;12
  #$0002   ;13
  #$0002   ;14
  #$0002   ;15
  #$0002   ;16
  #$0001   ;17
  #$0001   ;18
  #$0001   ;19
  #$0001   ;1A
  #$0001   ;1B
  #$0000   ;1C
  #$0000   ;1D
  #$0000   ;1E
  #$0000   ;1F
  #$0000   ;20
  #$0000   ;21
  #$0000   ;22
  #$0000   ;23
  #$0001   ;24
  #$0001   ;25
  #$0001   ;26
  #$0001   ;27
  #$0001   ;28
  #$0002   ;29
  #$0002   ;2A
  #$0002   ;2B
  #$0002   ;2C
  #$0003   ;2D
  #$0003   ;2E
  #$0004   ;2F
  #$0004   ;30
  #$0003   ;31
  #$0003   ;32
  #$0002   ;33
  #$0002   ;34
  #$0002   ;35
  #$0002   ;36
  #$0001   ;37
  #$0001   ;38
  #$0001   ;39
  #$0001   ;3A
  #$0001   ;3B
  #$0000   ;3C
  #$0000   ;3D
  #$0000   ;3E
  #$0000   ;3F
]
---------------------------------------------

code_008D5C {
    LDA #$FF
    STA $7E3F74
    STA $7E3FA6
    LDA #$E0
    STA $7E3F77
    STA $7E3FA9
    LDA #$00
    STA $7E3F7A
    STA $7E3FAC
    LDX #$0018
    LDY #$&code_008D84
    JSL $@code_008277

  code_008D84:
    LDX $088A
    BMI loc_008DC7
    JSL $@chunk_08D15C.code_08F268
    REP #$20
    LDA $32
    AND #$01FE
    CLC 
    ADC #$6000
    STA $7E3F75
    CLC 
    ADC #$00FE
    STA $7E3F78
    SEP #$20
    LDA $088A
    BNE loc_008DB9
    LDA #$0F
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF257
    BRA loc_008DC7

  loc_008DB9:
    LDA #$0D
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF257
    BRA loc_008DC7

  loc_008DC7:
    LDX $088E
    BMI loc_008E07
    JSL $@chunk_08D15C.code_08F2C5
    REP #$20
    LDA $32
    AND #$01FE
    CLC 
    ADC #$6400
    STA $7E3FA7
    CLC 
    ADC #$00FE
    STA $7E3FAA
    SEP #$20
    LDA $088E
    BNE loc_008DFB
    LDA #$10
    XBA 
    LDA #$7E
    LDY #$3FA6
    JSL $@actor_0AEECD.code_0AF257
    RTS 

  loc_008DFB:
    LDA #$0E
    XBA 
    LDA #$7E
    LDY #$3FA6
    JSL $@actor_0AEECD.code_0AF257

  loc_008E07:
    RTS 
}

code_008E08 {
    LDA #$20
    STA $CGWSEL
    LDA #$AF
    STA $WOBJSEL
    LDA #$04
    STA $WOBJLOG
    LDA #$B3
    STA $CGADSUB
    LDA #$FF
    STA $COLDATA
    REP #$20
    LDA #$0001
    STA $7E3F10
    LDA #$0001
    STA $7E3F12
    LDA #$FF7F
    STA $7E3F14
    LDA #$FF7F
    STA $7E3F16
    LDA #$007F
    STA $7E3F18
    LDA #$007F
    STA $7E3F1A
    LDA #$007F
    STA $7E3F1C
    LDA #$0000
    STA $7E3F1E
    INC $0890
    SEP #$20
    LDX #$0014
    LDY #$&code_008E6A
    JSL $@code_008277

  code_008E6A:
    LDA $0890
    BEQ loc_008EDE
    STZ $0890
    LDA $0892
    INC 
    STA $WH2
    LDA $0894
    STA $7E3F15
    STA $7E3F17
    LDA $0896
    BEQ loc_008E8F
    CMP #$80
    BCS loc_008E9D
    BRA loc_008E91

  loc_008E8F:
    LDA #$01

  loc_008E91:
    STA $7E3F10
    LDA #$01
    STA $7E3F12
    BRA loc_008EAD

  loc_008E9D:
    SEC 
    SBC #$7F
    BPL loc_008EA3
    DEC 

  loc_008EA3:
    STA $7E3F10
    LDA #$7F
    STA $7E3F12

  loc_008EAD:
    LDA $0898
    SEC 
    SBC $0896
    BNE loc_008EBE
    LDA #$00
    STA $7E3F14
    BRA loc_008EDE

  loc_008EBE:
    CMP #$80
    BCS loc_008ECE
    STA $7E3F14
    LDA #$01
    STA $7E3F16
    BRA loc_008EDE

  loc_008ECE:
    SEC 
    SBC #$7F
    BPL loc_008ED4
    DEC 

  loc_008ED4:
    STA $7E3F14
    LDA #$7F
    STA $7E3F16

  loc_008EDE:
    LDA #$29
    XBA 
    LDA #$7E
    LDY #$3F10
    JSL $@actor_0AEECD.code_0AF26D
    RTS 
}

code_008EEB {
    REP #$20
    LDX #$0000
    LDY #$6000

  loc_008EF3:
    LDA #$0000
    STA $7E3FD8, X
    TYA 
    STA $7E3FD9, X
    INX 
    INX 
    INX 
    INY 
    INY 
    INY 
    CPY #$6066
    BCC loc_008EF3
    LDA #$0000
    STA $7E3FD8, X

  loc_008F11:
    REP #$20
    LDX #$0000
    LDA #$FFFF
    STA $0C
    STZ $0E
    LDA #$0000
    LDY $0EE8
    JSR $&code_008F71
    LDY $0EEA
    JSR $&code_008F71
    SEP #$20
    LDA #$FF
    STA $7E3FD8, X
    REP #$20
    LDA $0E
    TAY 
    EOR #$FFFF

  loc_008F3C:
    STA $7E6000, X
    DEC 
    INX 
    INX 
    INY 
    CPY #$0100
    BCC loc_008F3C
    SEP #$20
    LDA #$12
    XBA 
    LDA #$7E
    LDY #$3FD8
    JSL $@actor_0AEECD.code_0AF257
    JSL $@code_008244
    LDA $0EE8
    ORA $0EE9
    ORA $0EEA
    ORA $0EEB
    BNE loc_008F11
    LDA $0B72
    BIT #$80
    BNE loc_008F11
    RTS 
}

code_008F71 {
    STY $00
    BEQ loc_008F9B
    LDY #$0010

  loc_008F78:
    ASL $00
    BCS loc_008F82
    CLC 
    ADC #$0008
    BRA loc_008F94

  loc_008F82:
    JSR $&code_008FC3
    CLC 
    ADC #$0004
    INC $0C
    INC $0C
    INC $0C
    INC $0C
    JSR $&code_008FC3

  loc_008F94:
    DEY 
    BNE loc_008F78
    JSR $&code_008FC3
    RTS 

  loc_008F9B:
    SEP #$20
    LDA #$40
    STA $7E3FD8, X
    STA $7E3FDB, X
    REP #$20
    ASL 
    CLC 
    ADC $0E
    STA $0E
    LDA $0C
    STA $7E6000, X
    STA $7E6003, X
    TXA 
    CLC 
    ADC #$0006
    TAX 
    LDA #$0000
    RTS 
}

code_008FC3 {
    CMP #$0000
    BNE loc_008FC9
    RTS 

  loc_008FC9:
    SEP #$20
    STA $7E3FD8, X
    REP #$20
    CLC 
    ADC $0E
    STA $0E
    LDA $0C
    STA $7E6000, X
    INX 
    INX 
    INX 
    LDA #$0000
    RTS 
}

code_008FE3 {
    LDA #$12
    XBA 
    LDA #$80
    LDY #$&unk38_008FF9
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    LDA $0EE8
    BNE code_008FE3
    RTS 
}
---------------------------------------------

unk38_008FF9 [
  unk38 < #64, #FF, #FF >   ;00
  unk38 < #35, #FF, #FF >   ;01
  unk38 < #08, #0F, #00 >   ;02
  unk38 < #0C, #13, #00 >   ;03
  unk38 < #0C, #17, #00 >   ;04
  unk38 < #0C, #1B, #00 >   ;05
  unk38 < #0C, #1F, #00 >   ;06
]
---------------------------------------------

code_00900F {
    PHB 
    LDA #$A0
    STA $WOBJSEL
    LDA #$00
    STA $WOBJLOG
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDX #$0000
    TXY 

  loc_009024:
    LDA $@unk38_0092C6, X
    STA $3F74, Y
    LDA $@unk38_0092C6+1, X
    STA $3F75, Y
    INX 
    INX 
    INX 
    INY 
    INY 
    INY 
    CPY #$000F
    BNE loc_009024
    LDA #$0000
    STA $3F74, Y
    LDY #$0000

  loc_009046:
    LDA $@unk38_0092C6, X
    STA $3FA6, Y
    LDA $@unk38_0092C6+1, X
    STA $3FA7, Y
    INX 
    INX 
    INX 
    INY 
    INY 
    INY 
    CPY #$000F
    BNE loc_009046
    LDA #$0000
    STA $3FA6, Y
    PLB 
    SEP #$20
    LDX #$0016
    LDY #$&code_009072
    JSL $@code_008277

  code_009072:
    LDA $0884
    BNE loc_00907A
    JMP $&code_0092C5

  loc_00907A:
    ASL 
    STA $08
    STZ $09
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDY #$0002
    STY $5800
    REP #$20
    LDX $0886
    LDA $0000, X
    SEC 
    SBC $0812
    STA $16
    LDA $0002, X
    SEC 
    SBC $0816
    SEC 
    SBC #$0010
    STA $1A
    BMI loc_0090FB
    CMP #$00FF
    BCC loc_0090B9
    SEC 
    SBC $08
    CMP #$00FF
    BCS loc_00911F
    SEP #$20
    JMP $&code_00913B

  loc_0090B9:
    SEP #$20
    SEC 
    SBC $08
    BEQ loc_009133
    BCS code_00913B
    LDA $1A
    BNE loc_0090C7
    INC 

  loc_0090C7:
    ORA #$80
    STA $3F7A
    STA $3FAC
    LDA $08
    SEC 
    SBC $1A
    REP #$20
    AND #$00FF
    PHA 
    CLC 
    ADC #$5900
    STA $3F7B
    PLA 
    CLC 
    ADC #$5B00
    STA $3FAD
    SEP #$20
    LDA #$01
    STA $3F74
    STA $3FA6
    STA $3F77
    STA $3FA9
    BRA loc_009166

  loc_0090FB:
    SEP #$20
    LDA #$01
    STA $3F74
    STA $3FA6
    STA $3F77
    STA $3FA9

  loc_00910B:
    STA $3F7A
    STA $3FAC
    LDY #$5800
    STY $3F7B
    LDY #$5801
    STY $3FAD
    BRA loc_009166

  loc_00911F:
    SEP #$20
    LDA #$7F
    STA $3F74
    STA $3FA6
    STA $3F77
    STA $3FA9
    LDA #$01
    BRA loc_00910B

  loc_009133:
    LDA #$01
    STA $3F74
    STA $3FA6
}

code_00913B {
    CMP #$80
    BCC loc_00914A
    SEC 
    SBC #$7F
    STA $3F74
    STA $3FA6
    LDA #$7F

  loc_00914A:
    STA $3F77
    STA $3FA9
    LDA $08
    ORA #$80
    STA $3F7A
    STA $3FAC
    LDY #$5900
    STY $3F7B
    LDY #$5B00
    STY $3FAD

  loc_009166:
    LDA $1B
    BMI loc_00917F
    BNE loc_0091AA
    LDA #$FF
    SEC 
    SBC $1A
    CMP $08
    BCS loc_0091C2
    ORA #$80
    STA $3F7D
    STA $3FAF
    BRA loc_0091CC

  loc_00917F:
    REP #$20
    LDA $1A
    CLC 
    ADC $08
    BMI loc_0091AA
    INC 
    ORA #$0080
    STA $3F7D
    STA $3FAF
    LDA $1A
    EOR #$FFFF
    INC 
    PHA 
    CLC 
    ADC #$5A00
    STA $3F7E
    PLA 
    CLC 
    ADC #$5C00
    STA $3FB0
    BRA loc_0091D8

  loc_0091AA:
    SEP #$20
    LDA #$01
    STA $3F7D
    STA $3FAF
    LDY #$5800
    STY $3F7E
    LDY #$5801
    STY $3FB0
    BRA loc_0091D8

  loc_0091C2:
    LDA $08
    ORA #$80
    STA $3F7D
    STA $3FAF

  loc_0091CC:
    LDY #$5A01
    STY $3F7E
    LDY #$5C01
    STY $3FB0

  loc_0091D8:
    REP #$20
    LDA $08
    AND #$00FF
    STA $14
    STA $0C
    TAX 
    STZ $18
    STZ $0E
    LDY #$0000
    SEP #$20

  code_0091ED:
    LDA $17
    BEQ loc_0091FE
    BMI loc_009205
    LDA $16
    SEC 
    SBC $14
    BCC loc_009207
    LDA #$FF
    BRA loc_009207

  loc_0091FE:
    LDA $16
    SEC 
    SBC $14
    BCS loc_009207

  loc_009205:
    LDA #$01

  loc_009207:
    STA $5900, X
    STA $5A00, Y
    LDA $17
    BEQ loc_009220
    BPL loc_009227
    LDA $16
    CLC 
    ADC $14
    BEQ loc_00922A
    BCS loc_009229
    LDA #$01
    BRA loc_009229

  loc_009220:
    LDA $16
    CLC 
    ADC $14
    BCC loc_009229

  loc_009227:
    LDA #$FF

  loc_009229:
    DEC 

  loc_00922A:
    STA $5B00, X
    STA $5C00, Y
    INY 
    DEX 
    LDA $18
    ASL 
    DEC 
    STA $0A
    INC $18
    LDA $08
    SEC 
    SBC $0A
    STA $08
    BCS code_0091ED
    LDA $0A
    CMP #$FF
    BEQ code_0091ED
    PHX 
    PHY 
    LDX $0C
    LDY $0E
    LDA $17
    BEQ loc_009260
    BMI loc_009267
    LDA $16
    SEC 
    SBC $18
    BCC loc_009269
    LDA #$FF
    BRA loc_009269

  loc_009260:
    LDA $16
    SEC 
    SBC $18
    BCS loc_009269

  loc_009267:
    LDA #$01

  loc_009269:
    STA $5900, Y
    STA $5A00, X
    LDA $17
    BEQ loc_009282
    BPL loc_009289
    LDA $16
    CLC 
    ADC $18
    BEQ loc_00928C
    BCS loc_00928B
    LDA #$01
    BRA loc_00928B

  loc_009282:
    LDA $16
    CLC 
    ADC $18
    BCC loc_00928B

  loc_009289:
    LDA #$FF

  loc_00928B:
    DEC 

  loc_00928C:
    STA $5B00, Y
    STA $5C00, X
    DEC $0C
    INC $0E
    PLY 
    PLX 
    LDA $14
    DEC 
    ASL 
    CLC 
    ADC $08
    STA $08
    DEC $14
    LDA $14
    CMP $18
    BCC loc_0092AC
    JMP $&code_0091ED

  loc_0092AC:
    PLB 
    LDA #$28
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF257
    LDA #$29
    XBA 
    LDA #$7E
    LDY #$3FA6
    JSL $@actor_0AEECD.code_0AF257
}

code_0092C5 {
    RTS 
}
---------------------------------------------

unk38_0092C6 [
  unk38 < #01, #00, #58 >   ;00
  unk38 < #01, #00, #58 >   ;01
  unk38 < #FF, #00, #59 >   ;02
  unk38 < #FF, #00, #5A >   ;03
  unk38 < #01, #00, #58 >   ;04
  unk38 < #01, #01, #58 >   ;05
  unk38 < #01, #01, #58 >   ;06
  unk38 < #FF, #00, #5B >   ;07
  unk38 < #FF, #00, #5C >   ;08
  unk38 < #01, #01, #58 >   ;09
]!
---------------------------------------------

code_0092E4 {
    LDA #$50
    STA $7E3FD8
    LDA #$3F
    STA $7E3FDB
    LDA #$10
    STA $7E3FDE
    LDA #$40
    STA $7E3FE1
    REP #$20
    LDA #$0100
    STA $7E3FD9
    STA $7E3FDC
    LDA #$00E0
    STA $7E3FDF
    LDA #$0120
    STA $7E3FE2
    LDA #$0000
    STA $7E3FE4
    SEP #$20
    LDX #$001A
    LDY #$&loc_00932A
    JSL $@code_008277

  loc_00932A:
    REP #$20
    LDA $7E3FE2
    CLC 
    ADC #$0004
    STA $7E3FE2
    LDA $7E3FDF
    SEC 
    SBC #$0004
    STA $7E3FDF
    SEP #$20
    BEQ loc_00935A
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3FD8
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    BRA loc_00932A

  loc_00935A:
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3FD8
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    LDX $089A
    LDA $0020, X
    BNE loc_00935A

  loc_009372:
    REP #$20
    LDA $7E3FE2
    CLC 
    ADC #$0004
    STA $7E3FE2
    LDA $7E3FDF
    SEC 
    SBC #$0004
    STA $7E3FDF
    SEP #$20
    CMP #$20
    BEQ loc_0093A4
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3FD8
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    BRA loc_009372

  loc_0093A4:
    LDX $089A
    INC $0020, X
    RTS 
}

code_0093AB {
    LDA $0596
    STA $05A0
    LDA $059B
    ORA #$08
    STA $059B
    STA $05A4

  code_0093BC:
    REP #$20
    LDX #$0000

  loc_0093C1:
    LDA #$00C0
    STA $7E3F10, X
    LDA #$5000
    STA $7E3F11, X
    INX 
    INX 
    INX 
    CPX #$000C
    BNE loc_0093C1
    LDA #$0000
    STA $7E3F10, X
    SEP #$20
    LDX #$0014
    LDY #$&code_0093EA
    JSL $@code_008277

  code_0093EA:
    REP #$20
    LDA $0814
    STA $14
    LDA $32
    AND #$003F
    ASL 
    TAX 
    LDY #$0000
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20

  loc_009404:
    LDA $@word_009427, X
    CLC 
    ADC $14
    STA $5000, Y
    INX 
    INX 
    INY 
    INY 
    CPY #$0080
    BNE loc_009404
    PLB 
    SEP #$20
    LDA #$0D
    XBA 
    LDA #$7E
    LDY #$3F10
    JSL $@actor_0AEECD.code_0AF257
    RTS 
}
---------------------------------------------

word_009427 [
  #$0000   ;00
  #$0000   ;01
  #$0000   ;02
  #$0000   ;03
  #$0000   ;04
  #$0000   ;05
  #$0000   ;06
  #$0000   ;07
  #$0000   ;08
  #$0000   ;09
  #$0000   ;0A
  #$0000   ;0B
  #$0000   ;0C
  #$0000   ;0D
  #$0000   ;0E
  #$0000   ;0F
  #$0001   ;10
  #$0001   ;11
  #$0001   ;12
  #$0001   ;13
  #$0001   ;14
  #$0001   ;15
  #$0001   ;16
  #$0001   ;17
  #$0001   ;18
  #$0001   ;19
  #$0001   ;1A
  #$0001   ;1B
  #$0001   ;1C
  #$0001   ;1D
  #$0001   ;1E
  #$0001   ;1F
  #$0001   ;20
  #$0001   ;21
  #$0001   ;22
  #$0001   ;23
  #$0000   ;24
  #$0000   ;25
  #$0000   ;26
  #$0000   ;27
  #$0000   ;28
  #$0000   ;29
  #$0000   ;2A
  #$0000   ;2B
  #$0000   ;2C
  #$0000   ;2D
  #$0000   ;2E
  #$0000   ;2F
  #$0000   ;30
  #$0000   ;31
  #$0000   ;32
  #$0000   ;33
  #$0000   ;34
  #$0000   ;35
  #$0000   ;36
  #$0000   ;37
  #$FFFF   ;38
  #$FFFF   ;39
  #$FFFF   ;3A
  #$FFFF   ;3B
  #$FFFF   ;3C
  #$FFFF   ;3D
  #$FFFF   ;3E
  #$FFFF   ;3F
  #$FFFF   ;40
  #$FFFF   ;41
  #$FFFF   ;42
  #$FFFF   ;43
  #$FFFF   ;44
  #$FFFF   ;45
  #$FFFF   ;46
  #$FFFF   ;47
  #$FFFF   ;48
  #$FFFF   ;49
  #$FFFF   ;4A
  #$FFFF   ;4B
  #$0000   ;4C
  #$0000   ;4D
  #$0000   ;4E
  #$0000   ;4F
  #$0000   ;50
  #$0000   ;51
  #$0000   ;52
  #$0000   ;53
  #$0000   ;54
  #$0000   ;55
  #$0000   ;56
  #$0000   ;57
  #$0000   ;58
  #$0000   ;59
  #$0000   ;5A
  #$0000   ;5B
  #$0000   ;5C
  #$0000   ;5D
  #$0000   ;5E
  #$0000   ;5F
  #$0001   ;60
  #$0001   ;61
  #$0001   ;62
  #$0001   ;63
  #$0001   ;64
  #$0001   ;65
  #$0001   ;66
  #$0001   ;67
  #$0001   ;68
  #$0001   ;69
  #$0001   ;6A
  #$0001   ;6B
  #$0001   ;6C
  #$0001   ;6D
  #$0001   ;6E
  #$0001   ;6F
  #$0001   ;70
  #$0001   ;71
  #$0001   ;72
  #$0001   ;73
  #$0000   ;74
  #$0000   ;75
  #$0000   ;76
  #$0000   ;77
  #$0000   ;78
  #$0000   ;79
  #$0000   ;7A
  #$0000   ;7B
  #$0000   ;7C
  #$0000   ;7D
  #$0000   ;7E
  #$0000   ;7F
]
---------------------------------------------

code_009527 {
    LDA #$1F
    STA $7E3F74
    LDA #$00
    STA $7E3F75
    STA $7E3F76
    LDA #$01
    STA $7E3F77
    LDA #$00
    STA $7E3F78
    STA $7E3F79
    LDA #$00
    STA $7E3F7A
    LDX #$0014
    LDY #$&loc_009557
    JSL $@code_008277

  loc_009557:
    LDA $7E3F75
    INC 
    INC 
    BEQ loc_009575
    STA $7E3F75
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    BRA loc_009557

  loc_009575:
    LDX $089A
    INC $0020, X

  loc_00957B:
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    LDX $089A
    LDA $0020, X
    BNE loc_00957B
    LDA #$F8
    STA $7E3F75

  loc_009599:
    LDA #$11
    XBA 
    LDA #$7E
    LDY #$3F74
    JSL $@actor_0AEECD.code_0AF26D
    JSL $@code_008244
    LDA $7E3F75
    SEC 
    SBC #$08
    BEQ loc_0095B8
    STA $7E3F75
    BRA loc_009599

  loc_0095B8:
    RTS 
}

code_0095B9 {
    LDA #$2C
    XBA 
    LDA #$80
    LDY #$&binary_0095C6
    JSL $@actor_0AEECD.code_0AF26D
    RTS 
}
---------------------------------------------

binary_0095C6 #1F1570155004011500
---------------------------------------------

code_0095CF {
    REP #$20
    LDX #$0000

  loc_0095D4:
    LDA #$00A0
    STA $7E3FA6, X
    LDA #$6200
    STA $7E3FA7, X
    INX 
    INX 
    INX 
    CPX #$0018
    BNE loc_0095D4
    LDA #$0000
    STA $7E3FA6, X
    SEP #$20
    LDX #$0018
    LDY #$&code_0095FD
    JSL $@code_008277

  code_0095FD:
    REP #$20
    LDA $0812
    STA $14
    LDA $0816
    STA $18
    LDA $32
    LSR 
    LSR 
    CLC 
    ADC $18
    AND #$001F
    ASL 
    TAX 
    LDY #$0000
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20

  loc_009621:
    LDA $@word_009644, X
    CLC 
    ADC $14
    STA $6200, Y
    INX 
    INX 
    INY 
    INY 
    CPY #$0040
    BNE loc_009621
    PLB 
    SEP #$20
    LDA #$0F
    XBA 
    LDA #$7E
    LDY #$3FA6
    JSL $@actor_0AEECD.code_0AF257
    RTS 
}
---------------------------------------------

word_009644 [
  #$0000   ;00
  #$0001   ;01
  #$0001   ;02
  #$0002   ;03
  #$0002   ;04
  #$0002   ;05
  #$0001   ;06
  #$0001   ;07
  #$0000   ;08
  #$FFFF   ;09
  #$FFFF   ;0A
  #$FFFE   ;0B
  #$FFFE   ;0C
  #$FFFE   ;0D
  #$FFFF   ;0E
  #$FFFF   ;0F
  #$0000   ;10
  #$0001   ;11
  #$0001   ;12
  #$0002   ;13
  #$0002   ;14
  #$0002   ;15
  #$0001   ;16
  #$0001   ;17
  #$0000   ;18
  #$FFFF   ;19
  #$FFFF   ;1A
  #$FFFE   ;1B
  #$FFFE   ;1C
  #$FFFE   ;1D
  #$FFFF   ;1E
  #$FFFF   ;1F
  #$0000   ;20
  #$0001   ;21
  #$0001   ;22
  #$0002   ;23
  #$0002   ;24
  #$0002   ;25
  #$0001   ;26
  #$0001   ;27
  #$0000   ;28
  #$FFFF   ;29
  #$FFFF   ;2A
  #$FFFE   ;2B
  #$FFFE   ;2C
  #$FFFE   ;2D
  #$FFFF   ;2E
  #$FFFF   ;2F
  #$0000   ;30
  #$0001   ;31
  #$0001   ;32
  #$0002   ;33
  #$0002   ;34
  #$0002   ;35
  #$0001   ;36
  #$0001   ;37
  #$0000   ;38
  #$FFFF   ;39
  #$FFFF   ;3A
  #$FFFE   ;3B
  #$FFFE   ;3C
  #$FFFE   ;3D
  #$FFFF   ;3E
  #$FFFF   ;3F
]
---------------------------------------------

code_0096C4 {
    INC $05AE
    CMP #$00
    BEQ loc_0096EF
    DEC 
    BEQ code_0096FC
    DEC 
    BEQ loc_009710
    DEC 
    BEQ loc_009710
    DEC 
    BEQ loc_009718
    DEC 
    BEQ loc_009718
    DEC 
    BNE loc_0096E0
    JMP $&code_00977A

  loc_0096E0:
    DEC 
    BEQ loc_009736
    DEC 
    BNE loc_0096E9
    JMP $&code_00977A

  loc_0096E9:
    DEC 
    BNE loc_0096EF
    JMP $&code_0097C3

  loc_0096EF:
    LDA #$0F

  loc_0096F1:
    JSL $@code_00804E
    STA $INIDISP
    DEC 
    BPL loc_0096F1
    RTS 

  code_0096FC:
    LDA #$0F

  loc_0096FE:
    PHA 
    LDA #$04

  loc_009701:
    JSL $@code_00804E
    DEC 
    BPL loc_009701
    PLA 
    STA $INIDISP
    DEC 
    BPL loc_0096FE
    RTS 

  loc_009710:
    JSL $@code_00804E
    STZ $INIDISP
    RTS 

  loc_009718:
    LDA #$0F

  loc_00971A:
    JSL $@code_00804E
    JSL $@code_00804E
    STA $INIDISP
    PHA 
    EOR #$0F
    ASL 
    ASL 
    ASL 
    ASL 
    ORA #$03
    STA $MOSAIC
    PLA 
    DEC 
    BPL loc_00971A
    RTS 

  loc_009736:
    LDY $0EEE
    STY $0880
    LDA #$B3
    STA $0882
    LDA #$E3
    STA $COLDATA
    LDX #$0014
    LDY #$&code_008A57
    JSL $@code_008277
    LDA #$3F
    STA $087E

  loc_009755:
    LSR 
    AND #$1E
    EOR #$FE
    STA $COLDATA
    LDX #$0014
    JSL $@code_008223
    JSL $@code_00804E
    LDA $087E
    DEC 
    DEC 
    STA $087E
    CMP #$08
    BCS loc_009755
    LDA #$E0
    STA $COLDATA
    RTS 
}

code_00977A {
    LDA #$00
    STA $0888
    LDA #$86
    STA $0889
    LDY #$0000
    STY $088A
    LDX #$0018
    LDY #$&code_008D5C
    JSL $@code_008277
    LDA #$0F

  loc_009796:
    PHA 

  loc_009797:
    JSL $@code_00804E
    JSL $@code_00804E
    LDX #$0018
    JSL $@code_008223
    LDA #$80
    ORA $0889
    STA $0889
    LDA $0888
    CLC 
    ADC #$02
    STA $0888
    BIT #$0E
    BNE loc_009797
    PLA 
    STA $INIDISP
    DEC 
    BPL loc_009796
    RTS 
}

code_0097C3 {
    LDA #$01
    STA $7F0E3A
    REP #$20
    JSL $@chunk_08D15C.code_08F22B
    SEP #$20
    LDA #$24

  loc_0097D3:
    PHA 
    JSL $@chunk_08D15C.code_08EC9F
    JSL $@code_00804E
    LDA #$02
    JSL $@chunk_048000.code_0480F2
    PLA 
    DEC 
    BPL loc_0097D3
    JSR $&code_0096FC
    REP #$20
    JSL $@chunk_08D15C.code_08F23E
    SEP #$20
    LDA #$00
    STA $7F0E3A
    RTS 
}

code_0097F8 {
    INC $05AE
    CMP #$00
    BEQ loc_009823
    DEC 
    BEQ code_009832
    DEC 
    BEQ loc_009823
    DEC 
    BEQ loc_009848
    DEC 
    BEQ loc_009852
    DEC 
    BNE loc_009811
    JMP $&code_0098DB

  loc_009811:
    DEC 
    BEQ loc_009852
    DEC 
    BEQ loc_009872
    DEC 
    BNE loc_00981D
    JMP $&code_0098DB

  loc_00981D:
    DEC 
    BNE loc_009823
    JMP $&code_00992C

  loc_009823:
    LDA #$00

  loc_009825:
    JSL $@code_00804E
    STA $INIDISP
    INC 
    CMP #$10
    BCC loc_009825
    RTS 

  code_009832:
    LDA #$00

  loc_009834:
    PHA 
    LDA #$04

  loc_009837:
    JSL $@code_00804E
    DEC 
    BPL loc_009837
    PLA 
    STA $INIDISP
    INC 
    CMP #$10
    BCC loc_009834
    RTS 

  loc_009848:
    JSL $@code_00804E
    LDA #$0F
    STA $INIDISP
    RTS 

  loc_009852:
    LDA #$00

  loc_009854:
    JSL $@code_00804E
    JSL $@code_00804E
    STA $INIDISP
    PHA 
    EOR #$0F
    ASL 
    ASL 
    ASL 
    ASL 
    ORA #$03
    STA $MOSAIC
    PLA 
    INC 
    CMP #$10
    BCC loc_009854
    RTS 

  loc_009872:
    LDY $0EEE
    STY $0880
    LDA #$B3
    STA $0882
    LDA #$FF
    STA $COLDATA
    LDA #$08
    STA $087E
    LDX #$0014
    LDY #$&code_008A57
    JSL $@code_008277

  loc_009891:
    LDX #$0014
    JSL $@code_008223
    JSL $@code_00804E
    LDA $087E
    LSR 
    AND #$1E
    EOR #$FE
    STA $COLDATA
    LDA #$0F
    STA $INIDISP
    LDA $087E
    INC 
    INC 
    STA $087E
    CMP #$3F
    BCC loc_009891
    STZ $WOBJSEL
    LDA $0598
    STA $CGWSEL
    LDA $0599
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    JSL $@code_00804E
    LDA #$00
    STA $WH0
    LDA #$FF
    STA $WH1
    RTS 
}

code_0098DB {
    LDA #$D2
    STA $0888
    LDA #$86
    STA $0889
    LDY #$0000
    STY $088A
    LDX #$0018
    LDY #$&code_008D5C
    JSL $@code_008277
    LDA #$00

  loc_0098F7:
    PHA 

  loc_0098F8:
    JSL $@code_00804E
    JSL $@code_00804E
    LDX #$0018
    JSL $@code_008223
    LDA #$80
    ORA $0889
    STA $0889
    LDA $0888
    SEC 
    SBC #$06
    STA $0888
    BEQ loc_00992A
    BIT #$02
    BNE loc_0098F8
    PLA 
    STA $INIDISP
    INC 
    CMP #$10
    BCC loc_0098F7
    DEC 
    BRA loc_0098F7

  loc_00992A:
    PLA 
    RTS 
}

code_00992C {
    LDA #$01
    STA $7F0E3A
    JSL $@chunk_08D15C.code_08ECEA
    JSR $&code_009832
    LDA #$20

  loc_00993B:
    PHA 
    JSL $@chunk_08D15C.code_08EC3C
    JSL $@code_00804E
    LDA #$02
    JSL $@chunk_048000.code_0480F2
    PLA 
    DEC 
    BPL loc_00993B
    LDA #$00
    STA $7F0E3A
    RTS 
}

code_009955 {
    LDX #$0000
    STX $056E
    STX $0566
    STX $0560
    STX $0ECE
    STX $0ED0
    STX $0B70
    STX $0EE8
    STX $0EEA
    STX $05EE
    STX $0968
    STX $0BC0
    STX $085C
    STX $0730
    STZ $0797
    LDA #$00
    STA $7F0C2E
    STA $7F0C2F
    STA $7F0C30
    STA $7E4222
    STA $7E4223
    STA $7FF800
    STA $7FF801
    LDA #$E0
    STA $COLDATA
    STZ $059D
    STZ $MOSAIC
    STZ $BG12NBA
    STZ $W12SEL
    STZ $W34SEL
    STZ $WOBJSEL
    STZ $059C
    LDA #$00
    STA $WH0
    STA $WH2
    STA $WH3
    LDA #$FF
    STA $WH1
    JSL $@chunk_048000.code_048572
    JSL $@code_009CFA
    JSL $@code_009C5F
    JSL $@code_009B0B
    JSL $@code_009B47
    JSL $@code_009C30
    JSL $@code_009C49
    JSL $@chunk_048000.code_0481AB
    JSL $@code_009B1C
    JSL $@code_00F605
    JSL $@chunk_08D15C.code_08F448
    JSL $@chunk_0A8000.code_0AFB7F
    JSL $@chunk_0A8000.code_0AFAD2
    JSL $@chunk_0B8000.code_0BF262
    JSL $@chunk_048000.code_04A2DF
    JSL $@chunk_048000.code_04A305
    JSL $@chunk_048000.code_04A323
    JSL $@chunk_08D15C.code_08EB25
    JSL $@chunk_08D15C.code_08ED38
    JSL $@chunk_048000.code_04F999
    JSL $@code_00E62D
    JSL $@code_00E62D
    JSL $@code_00853E
    LDX $30
    STX $052C
    LDA $7E3820
    STA $7E3800
    LDA $7E3821
    STA $7E3801
    LDX #$0000
    STX $0872
    STX $097A
    RTS 
}

code_009A45 {
    LDX #$0000
    STX $056E
    STX $0566
    STX $0560
    STX $0ECE
    STX $0ED0
    STX $0B70
    STX $0EE8
    STX $0EEA
    STX $085C
    LDA #$00
    STA $7F0C2E
    STA $7F0C2F
    STA $7F0C30
    STA $7E4222
    STA $7E4223
    STA $7FF800
    STA $7FF801
    LDA #$E0
    STA $COLDATA
    STZ $059D
    STZ $MOSAIC
    STZ $BG12NBA
    STZ $W12SEL
    STZ $W34SEL
    STZ $WOBJSEL
    STZ $059C
    LDA #$00
    STA $WH0
    STA $WH2
    STA $WH3
    LDA #$FF
    STA $WH1
    JSL $@chunk_048000.code_048572
    JSL $@code_009CFA
    JSL $@code_009C5F
    JSL $@code_009B0B
    JSL $@code_009B47
    JSL $@chunk_048000.code_0481AB
    JSL $@code_009B1C
    JSL $@code_009C07
    JSL $@code_00F68C
    JSL $@chunk_08D15C.code_08F448
    JSL $@chunk_048000.code_04A2DF
    JSL $@chunk_048000.code_04A323
    JSL $@chunk_08D15C.code_08EBE0
    JSL $@chunk_08D15C.code_08F251
    JSL $@code_00E62D
    JSL $@code_00E62D
    JSL $@code_00853E
    LDX $30
    STX $052C
    LDA $7E3840
    STA $7E3800
    LDA $7E3841
    STA $7E3801
    LDX #$0000
    STX $0872
    RTS 
}

code_009B0B {
    PHP 
    REP #$20
    STZ $9D
    STZ $9F
    STZ $A1
    STZ $A3
    STZ $A5
    STZ $A7
    PLP 
    RTL 
}

code_009B1C {
    PHP 
    REP #$20
    LDA #$0000
    STA $7F0E38
    STA $7F0E3A
    TAX 

  loc_009B2B:
    STA $7F0E20, X
    INX 
    INX 
    CPX #$0018
    BNE loc_009B2B
    LDA #$0000
    TAX 

  loc_009B3A:
    STA $7F0D00, X
    INX 
    INX 
    CPX #$0120
    BNE loc_009B3A
    PLP 
    RTL 
}

code_009B47 {
    PHP 
    REP #$20
    LDA $05BC
    ORA $05C0
    BNE loc_009B88
    LDA #$0000
    TAX 

  loc_009B56:
    STA $7E3E98, X
    STA $7E3E20, X
    STA $7E3E5C, X
    STA $7E3ED4, X
    INX 
    INX 
    CPX #$003C
    BNE loc_009B56
    STZ $05C2
    STZ $05C4
    STZ $05C6
    STZ $05C8
    STZ $05E8
    STZ $05E0
    STZ $05E2
    STZ $05E4
    STZ $05E6

  loc_009B88:
    STZ $0A10
    LDY #$0002

  loc_009B8E:
    LDA $0A10, Y
    AND #$0002
    STA $0A10, Y
    LDA #$FFFF
    STA $0ADA, Y
    INY 
    INY 
    CPY #$0008
    BCC loc_009B8E
    STZ $0A18
    STZ $0A1A
    STZ $0A1C
    STZ $0A1E
    STZ $0A20
    LDA #$0000
    TAX 

  loc_009BB7:
    STA $0A24, X
    STA $0A38, X
    STA $0A46, X
    STA $0A54, X
    STA $0AE8, X
    STA $0AF6, X
    INX 
    INX 
    CPX #$000E
    BNE loc_009BB7
    STZ $0BC0
    STZ $0B12
    STZ $0B04
    STZ $0A02
    STZ $0A04
    STZ $0A06
    STZ $0A08
    STZ $0A0A
    STZ $0A0C
    STZ $05D8
    STZ $05D4
    STZ $0A0E
    STZ $0AB6
    STZ $0AB8
    STZ $0ABA
    LDA $30
    AND #$00FF
    STA $0B06
    PLP 
    RTL 
}

code_009C07 {
    PHP 
    REP #$20
    LDX #$0000

  loc_009C0D:
    LDA #$0000
    STA $7E4800, X
    STA $7E4802, X
    STA $7E4804, X
    STA $7E4806, X
    TXA 
    CLC 
    ADC #$0008
    TAX 
    CPX #$0800
    BNE loc_009C0D
    STZ $09BE
    PLP 
    RTL 
}

code_009C30 {
    PHP 
    REP #$20
    STZ $09C8
    LDA #$0000
    TAX 

  loc_009C3A:
    STA $09CA, X
    STA $09D6, X
    INX 
    INX 
    CPX #$000C
    BNE loc_009C3A
    PLP 
    RTL 
}

code_009C49 {
    PHP 
    REP #$20
    STZ $09E2
    LDA #$0000
    TAX 

  loc_009C53:
    STA $09E4, X
    INX 
    INX 
    CPX #$0010
    BNE loc_009C53
    PLP 
    RTL 
}

code_009C5F {
    LDX #$FFFF
    STX $088A
    STX $088E
    STZ $0889
    STZ $088D
    RTL 
}

code_009C6F {
    LDA $05B0
    BPL loc_009C8E
    LDY $0004, X
    BPL loc_009C7C
    JSR $&code_009CD0

  loc_009C7C:
    STY $05B2
    REP #$20
    TYA 
    ASL 
    TAY 
    LDA $&chunk_018000.word_01B303, Y
    STA $05B4
    SEP #$20
    SEC 
    RTS 

  loc_009C8E:
    LDY $0004, X
    BPL loc_009C96
    JSR $&code_009CD0

  loc_009C96:
    BCC loc_009C99
    RTS 

  loc_009C99:
    STY $05A6
    LDA $0006, X
    AND #$0F
    STA $05B6
    LDA $0006, X
    AND #$F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $05AC
    REP #$20
    LDA $0007, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $05BA
    LDA $0008, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $05BE
    SEP #$20
    CLC 
    RTS 
}

code_009CD0 {
    PHP 
    TYX 
    REP #$20

  loc_009CD4:
    LDA $0000, X
    BEQ loc_009CEC
    CMP #$FFFF
    BEQ loc_009CF4
    JSL $@code_00DC12
    BCS loc_009CEC
    TXA 
    CLC 
    ADC #$0007
    TAX 
    BRA loc_009CD4

  loc_009CEC:
    LDY $0002, X
    DEX 
    DEX 
    PLP 
    CLC 
    RTS 

  loc_009CF4:
    LDY #$0000
    PLP 
    SEC 
    RTS 
}

code_009CFA {
    REP #$20
    LDY $05AA
    LDA $&chunk_018000.word_01B303, Y
    STA $05B0
    SEP #$20
    RTL 
}

code_009D08 {
    PHP 
    STZ $66
    STZ $HDMAEN
    JSL $@code_009B1C
    JSL $@chunk_08D15C.code_08E828
    JSL $@chunk_08D15C.code_08E8A0
    JSL $@chunk_08D15C.code_08E879
    LDA #$16
    STA $05A0
    LDA #$30
    STA $05A4
    LDA #$00
    STA $05A2
    LDA #$01
    STA $BGMODE
    REP #$20
    JSL $@chunk_08D15C.code_08F205
    LDA #$000F
    STA $056E
    JSL $@chunk_08D15C.code_08F22B
    JSL $@chunk_08D15C.code_08EB46
    JSL $@chunk_08D15C.code_08EAE8
    JSL $@chunk_08D15C.code_08F251
    LDA #$4E73
    STA $7E380E
    STA $7E3816
    STA $7E381E
    LDA #$0000
    STA $7E3800
    JSL $@chunk_08D15C.code_08E8F1
    JSL $@chunk_08D15C.code_08EEBD
    JSL $@chunk_0B8000.code_0BF6A7
    JSL $@chunk_048000.code_0481EE
    TYX 
    LDY #$0002
    JSL $@chunk_08D15C.code_08E9B4
    JSL $@chunk_0B8000.code_0BF355
    JSL $@chunk_0B8000.code_0BF5E1
    JSL $@chunk_0B8000.code_0BF65C
    JSL $@chunk_0B8000.code_0BF62F
    LDY #$0004
    JSL $@chunk_08D15C.code_08E9B4
    JSL $@chunk_0B8000.code_0BF355
    JSL $@chunk_0B8000.code_0BF5E1
    JSL $@chunk_0B8000.code_0BF65C
    JSL $@chunk_0B8000.code_0BF62F
    LDY #$0006
    JSL $@chunk_08D15C.code_08E9B4
    JSL $@chunk_0B8000.code_0BF355
    JSL $@chunk_0B8000.code_0BF5E1
    JSL $@chunk_0B8000.code_0BF65C
    JSL $@chunk_0B8000.code_0BF62F
    JSL $@chunk_048000.code_04820B
    LDA #$1000
    STA $0B74
    LDA #$3000
    STA $0838
    LDA $084C
    STA $096A
    STZ $084C
    LDA $0850
    STA $096C
    STZ $0850
    LDA $0824
    STA $096E
    LDA #$0400
    STA $0824
    LDA $0828
    STA $0970
    LDA #$0500
    STA $0828
    LDA $082C
    STA $0972
    LDA #$1400
    STA $082C
    LDA $0814
    STA $0974
    LDA $0818
    STA $0976
    LDA #$0000
    STA $080C
    LDA #$0405
    STA $0810
    LDX #$0002
    JSL $@actor_0AEECD.code_0AEEED
    STZ $0856
    STZ $0858
    PLP 
    RTL 
}

code_009E27 {
    PHP 
    STZ $66
    STZ $HDMAEN
    LDX #$0000
    STX $0B72
    STX $0ECE
    STX $0ED0
    STX $0EE8
    STX $0EEA
    JSL $@chunk_08D15C.code_08E852
    JSL $@chunk_08D15C.code_08E8CA
    JSL $@chunk_048000.code_04A2DF
    JSL $@chunk_048000.code_04A305
    JSL $@chunk_048000.code_04A323
    LDA $0596
    STA $05A0
    LDA $059B
    STA $05A4
    LDA $0599
    STA $05A2
    LDA $059A
    STA $BGMODE
    REP #$20
    JSL $@chunk_08D15C.code_08F218
    LDA #$70FF
    STA $056A
    JSL $@chunk_0B8000.code_0BEC5A
    JSL $@chunk_08D15C.code_08F23E
    JSL $@chunk_08D15C.code_08ED38
    LDA #$2800
    STA $0838
    LDA $096A
    STA $084C
    LDA $096C
    STA $0850
    LDA $096E
    STA $0824
    LDA $0970
    STA $0828
    LDA $0972
    STA $082C
    LDA $085E
    BIT #$0060
    BNE loc_009EC5
    LDA $084C
    ORA $0850
    BEQ loc_009EC5
    LDA $0974
    STA $080C
    LDA $0976
    STA $0810
    BRA loc_009ED9

  loc_009EC5:
    LDA $059E
    AND #$00FF
    XBA 
    STA $080C
    LDA $059F
    AND #$00FF
    XBA 
    STA $0810

  loc_009ED9:
    LDX #$0002
    JSL $@actor_0AEECD.code_0AEEED
    STZ $0856
    STZ $0858
    PLP 
    RTL 
}

code_009EE8 {
    REP #$20
    TXY 
    LDA $04, S
    STA $2E
    LDA $02, S
    DEC 
    STA $2C
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAX 
    JMP ($&code_list_009F10, X)
}

code_009F00 {
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  code_009F07:
    LDA $2C
    CLC 
    ADC #$0004
    STA $02, S
    RTI 
}

code_list_009F10 [
  &code_00A106   ;00
  &code_00A116   ;01
  &code_00A12A   ;02
  &code_00A131   ;03
  &code_00A154   ;04
  &code_00A174   ;05
  &code_00A188   ;06
  &code_00A1A2   ;07
  &code_00A1BC   ;08
  &code_00A1D9   ;09
  &code_00A1F4   ;0A
  &code_00A203   ;0B
  &code_00A220   ;0C
  &code_00A2AB   ;0D
  &code_00A301   ;0E
  &code_00A357   ;0F
  &code_00A3D3   ;10
  &code_00A401   ;11
  &code_00A422   ;12
  &code_00A458   ;13
  &code_00A446   ;14
  &code_00A47C   ;15
  &code_00A48E   ;16
  &code_00A4CE   ;17
  &code_00A4F6   ;18
  &code_00A52B   ;19
  &code_00A55A   ;1A
  &code_00A580   ;1B
  &code_00A597   ;1C
  &code_00A5D3   ;1D
  &code_00A616   ;1E
  &code_00A63F   ;1F
  &code_00A660   ;20
  &code_00A6A3   ;21
  &code_00A6D3   ;22
  &code_00A6E3   ;23
  &code_00A6F3   ;24
  &code_00A733   ;25
  &code_00A762   ;26
  &code_00A793   ;27
  &code_00A7D0   ;28
  &code_00A7B5   ;29
  &code_00A876   ;2A
  &code_00A887   ;2B
  &code_00A8BD   ;2C
  &code_00A95E   ;2D
  &code_00AA9E   ;2E
  &code_00AAD6   ;2F
  &code_00AABA   ;30
  &code_00ACB0   ;31
  &code_00ACBA   ;32
  &code_00ACCF   ;33
  &code_00ACDE   ;34
  &code_00ACF0   ;35
  &code_00AD07   ;36
  &code_00AD17   ;37
  &code_00AE01   ;38
  &code_00AE1D   ;39
  &code_00AE3C   ;3A
  &code_00AE50   ;3B
  &code_00AE64   ;3C
  &code_00AE91   ;3D
  &code_00AEBE   ;3E
  &code_00AEF7   ;3F
  &code_00AF0B   ;40
  &code_00AF1F   ;41
  &code_00AF33   ;42
  &code_00AF47   ;43
  &code_00AF56   ;44
  &code_00AF67   ;45
  &code_00AF78   ;46
  &code_00AF91   ;47
  &code_00AFAA   ;48
  &code_00AFC3   ;49
  &code_00AFD4   ;4A
  &code_00B008   ;4B
  &code_00B044   ;4C
  &code_00B05F   ;4D
  &code_00B0A7   ;4E
  &code_00B0B1   ;4F
  &code_00B109   ;50
  &code_00B19D   ;51
  &code_00B20E   ;52
  &code_00B27B   ;53
  &code_00B2EC   ;54
  &code_00B341   ;55
  &code_00B45D   ;56
  &code_00B476   ;57
  &code_00B49B   ;58
  &code_00B4B9   ;59
  &code_00B4F0   ;5A
  &code_00B51E   ;5B
  &code_00B533   ;5C
  &code_00B543   ;5D
  &code_00B566   ;5E
  &code_00B57F   ;5F
  &code_00B5D2   ;60
  &code_00B61C   ;61
  &code_00B633   ;62
  &code_00B670   ;63
  &code_00B664   ;64
  &code_00B6FD   ;65
  &code_00B717   ;66
  &code_00B731   ;67
  &code_00B744   ;68
  &code_00B7C2   ;69
  &code_00B807   ;6A
  &code_00B906   ;6B
  &code_00B9D2   ;6C
  &code_00BA04   ;6D
  &code_00BA36   ;6E
  &code_00BA4B   ;6F
  &code_00BA82   ;70
  &code_00BAA3   ;71
  &code_00BAC2   ;72
  &code_00BB02   ;73
  &code_00BBA9   ;74
  &code_00BC3A   ;75
  &code_00BC55   ;76
  &code_00BC82   ;77
  &code_00BCB2   ;78
  &code_00BD0B   ;79
  &code_00BD5F   ;7A
  &code_00BD8A   ;7B
  &code_00BDB5   ;7C
  &code_00BDEE   ;7D
  &code_00B4DA   ;7E
  #$FFFF   ;7F
  &code_00BE3E   ;80
  &code_00BE53   ;81
  &code_00BE74   ;82
  &code_00BE95   ;83
  &code_00BEC2   ;84
  &code_00BEE0   ;85
  &code_00BF0A   ;86
  &code_00BF34   ;87
  &code_00BF6A   ;88
  &code_00BF8E   ;89
  &code_00BF85   ;8A
  &code_00BFAD   ;8B
  &code_00BFD2   ;8C
  &code_00BFFB   ;8D
  &code_00C062   ;8E
  &code_00C09C   ;8F
  &code_00C0FD   ;90
  &code_00C138   ;91
  &code_00C12F   ;92
  &code_00C179   ;93
  &code_00C170   ;94
  &code_00C1DA   ;95
  &code_00C1D1   ;96
  &code_00C21F   ;97
  &code_00C232   ;98
  &code_00C249   ;99
  &code_00C261   ;9A
  &code_00C27A   ;9B
  &code_00C2A3   ;9C
  &code_00C2B1   ;9D
  &code_00C2E4   ;9E
  &code_00C305   ;9F
  &code_00C32A   ;A0
  &code_00C339   ;A1
  &code_00C34C   ;A2
  &code_00C396   ;A3
  &code_00C3BC   ;A4
  &code_00C3EB   ;A5
  &code_00C436   ;A6
  &code_00C48A   ;A7
  &code_00C4C2   ;A8
  &code_00C503   ;A9
  &code_00C54A   ;AA
  &code_00C570   ;AB
  &code_00C59F   ;AC
  &code_00C5CE   ;AD
  &code_00C619   ;AE
  &code_00C66D   ;AF
  &code_00C6A5   ;B0
  &code_00C6E6   ;B1
  &code_00C73A   ;B2
  &code_00C744   ;B3
  &code_00C74E   ;B4
  &code_00C762   ;B5
  &code_00C776   ;B6
  &code_00C798   ;B7
  &code_00C7B3   ;B8
  &code_00C7C4   ;B9
  &code_00C7EA   ;BA
  &code_00C803   ;BB
  &code_00C81C   ;BC
  &code_00C835   ;BD
  &code_00C84E   ;BE
  &code_00C8CD   ;BF
  &code_00C94C   ;C0
  &code_00C9C1   ;C1
  &code_00C9E2   ;C2
  &code_00C9FB   ;C3
  &code_00CA1C   ;C4
  &code_00CA39   ;C5
  &code_00CA52   ;C6
  &code_00CA6B   ;C7
  &code_00CA84   ;C8
  &code_00CABB   ;C9
  &code_00CADB   ;CA
  &code_00CB38   ;CB
  &code_00CB44   ;CC
  &code_00CB50   ;CD
  &code_00CB6D   ;CE
  &code_00CB84   ;CF
  &code_00CB9D   ;D0
  &code_00CBB1   ;D1
  &code_00CBEC   ;D2
  &code_00CC31   ;D3
  &code_00CC76   ;D4
  &code_00CC8A   ;D5
  &code_00CCB9   ;D6
  &code_00CCF1   ;D7
  &code_00CD6F   ;D8
  &code_00CED6   ;D9
  &code_00CEF0   ;DA
  &code_00CFF6   ;DB
  &code_00D091   ;DC
  &code_00D17F   ;DD
  &code_00D196   ;DE
  &code_00D1AD   ;DF
  &code_00D1C2   ;E0
  &code_00D1D7   ;E1
  &code_00D241   ;E2
  &code_00D2B9   ;E3
  &code_00D344   ;E4
  &code_00D360   ;E5
  &code_00D3A4   ;E6
  &code_00D3C8   ;E7
  &code_00D3E4   ;E8
  &code_00D474   ;E9
  &code_00D4BA   ;EA
  &code_00D538   ;EB
  &code_00D5B3   ;EC
  &code_00D5DC   ;ED
  &code_00D651   ;EE
  &code_00D68D   ;EF
  &code_00D77E   ;F0
  &code_00D7D7   ;F1
  &code_00D807   ;F2
  &code_00D861   ;F3
  &code_00D8B7   ;F4
  &code_00D8EF   ;F5
  &code_00D9D0   ;F6
  &code_00DACE   ;F7
  &code_00DB08   ;F8
  &code_00DB22   ;F9
  &code_00DB86   ;FA
]

code_00A106 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $02, S
    LDA $2C
    STA $7F001A, X
    RTI 
}

code_00A116 {
    TYX 
    LDA $7F001A, X
    BEQ loc_00A127

  loc_00A11D:
    STA $02, S
    LDA #$0000
    STA $7F001A, X
    RTI 

  loc_00A127:
    PLA 
    PLA 
    RTL 
}

code_00A12A {
    TYX 
    LDA $7F0024, X
    BRA loc_00A11D
}

code_00A131 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $02, S
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $04, S
    REP #$20
    LDA $2C
    STA $7F001C, X
    LDA $2A
    STA $7F001E, X
    RTI 
}

code_00A154 {
    TYX 
    LDA $7F001C, X
    BEQ loc_00A171
    STA $02, S
    SEP #$20
    LDA $7F001E, X
    STA $2A
    STA $04, S
    REP #$20
    LDA #$0000
    STA $7F001C, X
    RTI 

  loc_00A171:
    PLA 
    PLA 
    RTL 
}

code_00A174 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0026, X
    LDA $2C
    STA $7F0024, X
    STA $02, S
    RTI 
}

code_00A188 {
    TYX 
    LDA $7F0026, X
    DEC 
    BEQ loc_00A19D
    STA $7F0026, X
    LDA $7F0024, X
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00A19D:
    LDA $2C
    STA $02, S
    RTI 
}

code_00A1A2 {
    TYX 
    LDA $7F0026, X
    DEC 
    BEQ loc_00A1B7
    STA $7F0026, X
    LDA $7F0024, X
    STA $28
    STA $02, S
    RTI 

  loc_00A1B7:
    LDA $2C
    STA $02, S
    RTI 
}

code_00A1BC {
    TYX 
    LDA [$2C]
    BMI loc_00A1C8
    JSR $&code_00DBEF
    BCC loc_00A1CD
    BRA loc_00A1D6

  loc_00A1C8:
    JSR $&code_00DBEF
    BCC loc_00A1D6

  loc_00A1CD:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00A1D6:
    JMP $&code_009F00
}

code_00A1D9 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    STA $02, S
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $2A
    SEP #$20
    STA $04, S
    REP #$20
    RTI 
}

code_00A1F4 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    JSR $&code_00DBBD
    LDA $2C
    STA $02, S
    RTI 
}

code_00A203 {
    TYX 
    LDA [$2C]
    BMI loc_00A20F
    JSR $&code_00DBEF
    BCS loc_00A214
    BRA loc_00A217

  loc_00A20F:
    JSR $&code_00DBEF
    BCS loc_00A217

  loc_00A214:
    JMP $&code_009F07

  loc_00A217:
    INC $2C
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00A220 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    ROL 

  loc_00A22D:
    AND #$0001
    STA $32
    LDA $30
    BMI loc_00A2A2
    AND #$F800
    BEQ loc_00A299
    BIT #$4000
    BNE loc_00A259
    BIT #$2000
    BNE loc_00A269
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    LDA $32
    ADC #$0000
    BNE loc_00A22D
    BRA loc_00A281

  loc_00A259:
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    ROL 
    ORA $32
    BRA loc_00A22D

  loc_00A269:
    LDA $32
    BEQ loc_00A28A
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    LDA $32
    SBC #$0000
    BNE loc_00A22D
    STZ $32

  loc_00A281:
    LDA $30
    BMI loc_00A2A2
    AND #$F800
    BEQ loc_00A294

  loc_00A28A:
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    BRA loc_00A281

  loc_00A294:
    STZ $32
    JMP $&code_009F00

  loc_00A299:
    LDA $32
    BEQ loc_00A294
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A2A2:
    LDA $32
    BNE loc_00A294
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00A2AB {
    TYX 
    LDA [$2C]
    BMI loc_00A2C8
    STA $05EE
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC #$0400
    ORA #$8000
    JSR $&code_00DBBD
    LDA $2C
    STA $02, S
    RTI 

  loc_00A2C8:
    LDA #$000D
    JSR $&code_00DBEF
    BCS loc_00A2F8
    LDA $30
    BEQ loc_00A2D7
    JMP $&code_009F00

  loc_00A2D7:
    INC $30
    LDA #$800D
    JSR $&code_00DBBD
    LDA [$2C]
    AND #$3FFF
    STA $05EE
    LDA [$2C]
    BIT #$4000
    BEQ loc_00A2F8
    AND #$BFFF
    CLC 
    ADC #$0400
    JSR $&code_00DBBD

  loc_00A2F8:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00A301 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    PHA 
    AND #$007F
    CMP #$007F
    BEQ loc_00A317
    CMP $0BAA
    BNE loc_00A346

  loc_00A317:
    JSR $&code_00E510
    CMP $0BA6
    BEQ loc_00A321
    BCS loc_00A348

  loc_00A321:
    JSR $&code_00E510
    CMP $0BA8
    BEQ loc_00A32B
    BCS loc_00A34A

  loc_00A32B:
    JSR $&code_00E510
    CMP $0BA6
    BMI loc_00A34C
    JSR $&code_00E510
    CMP $0BA8
    BMI loc_00A34E
    PLA 
    BIT #$0080
    BNE loc_00A354

  loc_00A341:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A346:
    INC $2C

  loc_00A348:
    INC $2C

  loc_00A34A:
    INC $2C

  loc_00A34C:
    INC $2C

  loc_00A34E:
    PLA 
    BIT #$0080
    BNE loc_00A341

  loc_00A354:
    JMP $&code_009F00
}

code_00A357 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    PHA 
    AND #$007F
    CMP #$007F
    BEQ loc_00A36D
    CMP $0BAA
    BNE loc_00A3C2

  loc_00A36D:
    JSR $&code_00E510
    SEC 
    SBC #$0008
    CLC 
    ADC $00
    BPL loc_00A37C
    LDA #$0000

  loc_00A37C:
    CMP $0BA6
    BEQ loc_00A383
    BCS loc_00A3C4

  loc_00A383:
    JSR $&code_00E510
    SEC 
    SBC #$0010
    CLC 
    ADC $02
    BPL loc_00A392
    LDA #$0000

  loc_00A392:
    CMP $0BA8
    BEQ loc_00A399
    BCS loc_00A3C6

  loc_00A399:
    JSR $&code_00E510
    SEC 
    SBC #$0008
    CLC 
    ADC $00
    CMP $0BA6
    BMI loc_00A3C8
    JSR $&code_00E510
    SEC 
    SBC #$0010
    CLC 
    ADC $02
    CMP $0BA8
    BMI loc_00A3CA
    PLA 
    BIT #$0080
    BNE loc_00A3D0

  loc_00A3BD:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A3C2:
    INC $2C

  loc_00A3C4:
    INC $2C

  loc_00A3C6:
    INC $2C

  loc_00A3C8:
    INC $2C

  loc_00A3CA:
    PLA 
    BIT #$0080
    BNE loc_00A3BD

  loc_00A3D0:
    JMP $&code_009F00
}

code_00A3D3 {
    TYX 
    JSR $&code_00E510
    CMP $0BA6
    BNE loc_00A3FA
    JSR $&code_00E510
    CMP $0BA8
    BNE loc_00A3FC

  loc_00A3E4:
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP #$00FF
    BEQ loc_00A3F5
    CMP $0BAA
    BNE loc_00A3FE

  loc_00A3F5:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A3FA:
    INC $2C

  loc_00A3FC:
    INC $2C

  loc_00A3FE:
    JMP $&code_009F00
}

code_00A401 {
    TYX 
    JSR $&code_00E510
    SEC 
    SBC #$0008
    CLC 
    ADC $00
    CMP $0BA6
    BNE loc_00A3FA
    JSR $&code_00E510
    SEC 
    SBC #$0010
    CLC 
    ADC $02
    CMP $0BA8
    BNE loc_00A3FC
    BRA loc_00A3E4
}

code_00A422 {
    TYX 
    JSR $&code_00E510
    CMP $0BA6
    BNE loc_00A441

  loc_00A42B:
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP #$00FF
    BEQ loc_00A43C
    CMP $0BAA
    BNE loc_00A443

  loc_00A43C:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A441:
    INC $2C

  loc_00A443:
    JMP $&code_009F00
}

code_00A446 {
    TYX 
    JSR $&code_00E510
    SEC 
    SBC #$0008
    CLC 
    ADC $00
    CMP $0BA6
    BNE loc_00A441
    BRA loc_00A42B
}

code_00A458 {
    TYX 
    JSR $&code_00E510
    CMP $0BA8
    BNE loc_00A477

  loc_00A461:
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP #$00FF
    BEQ loc_00A472
    CMP $0BAA
    BNE loc_00A479

  loc_00A472:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A477:
    INC $2C

  loc_00A479:
    JMP $&code_009F00
}

code_00A47C {
    TYX 
    JSR $&code_00E510
    SEC 
    SBC #$0010
    CLC 
    ADC $02
    CMP $0BA8
    BNE loc_00A477
    BRA loc_00A461
}

code_00A48E {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E524
    TYX 
    JSR $&code_00E510
    CLC 
    ADC #$0008
    CMP $0000, X
    BNE loc_00A4C6
    JSR $&code_00E510
    CMP $0002, X
    BNE loc_00A4C8
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP #$00FF
    BEQ loc_00A4C0
    CMP $000C, X
    BNE loc_00A4CA

  loc_00A4C0:
    PLX 
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A4C6:
    INC $2C

  loc_00A4C8:
    INC $2C

  loc_00A4CA:
    PLX 
    JMP $&code_009F00
}

code_00A4CE {
    TYX 
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E2D2
    JSR $&code_00E510
    CLC 
    ADC #$0008
    STA $00
    JSR $&code_00E510
    STA $02
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0C
    LDA $2C
    STA $02, S
    RTI 
}

code_00A4F6 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $05A6
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $05AC
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $05B6
    JSR $&code_00E510
    STA $05BA
    JSR $&code_00E510
    STA $05BE
    STZ $05BC
    STZ $05C0
    LDA $2C
    STA $02, S
    RTI 
}

code_00A52B {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $05E8
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $05E0
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $05E2
    JSR $&code_00E510
    STA $05E4
    JSR $&code_00E510
    STA $05E6
    LDA $2C
    STA $02, S
    RTI 
}

code_00A55A {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    BIT #$8000
    BNE loc_00A576
    AND #$7FFF
    CMP $05A8
    BEQ loc_00A571

  loc_00A56E:
    JMP $&code_009F00

  loc_00A571:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A576:
    AND #$7FFF
    CMP $05A8
    BNE loc_00A571
    BRA loc_00A56E
}

code_00A580 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    CMP #$0000
    BEQ loc_00A58F
    JSR $&code_00DBBD

  loc_00A58F:
    STZ $0553
    LDA $2C
    STA $02, S
    RTI 
}

code_00A597 {
    TYX 
    PEI ($06)
    PHB 
    LDA #$8800
    TRB $06
    SEP #$20
    LDA $2A
    PHA 
    PLB 
    REP #$20
    LDA [$2C]
    INC $2C
    INC $2C
    JSL $@chunk_048000.code_049B79
    ASL $0EEC
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0EEC
    TAY 
    LDA $0000, Y
    PLB 
    PLY 
    STY $06
    STA $02, S
    LDY $0ED6
    LDA #$0000
    STA $0ECE, Y
    RTI 
}

code_00A5D3 {
    TYX 
    LDA $0ECE
    BNE loc_00A60D
    LDA $05AE
    BNE loc_00A60D
    LDA $0872
    BNE loc_00A60D
    LDA $0610
    STA $05F2
    PEI ($06)
    PHB 
    LDA #$8800
    TRB $06
    SEP #$20
    LDA $2A
    PHA 
    PLB 
    REP #$20
    LDA [$2C]
    INC $2C
    INC $2C
    TAY 
    JSL $@chunk_048000.code_049288
    PLB 
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 

  loc_00A60D:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00A616 {
    TYX 
    PEI ($06)
    LDA #$8800
    TRB $06
    LDA [$2C]
    INC $2C
    INC $2C
    JSL $@chunk_048000.code_049B79
    ASL $0EEC
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0EEC
    TAY 
    LDA $0000, Y
    PLY 
    STY $06
    STA $02, S
    RTI 
}

code_00A63F {
    TYX 
    LDA $0610
    STA $05F2
    PEI ($06)
    LDA #$8800
    TRB $06
    LDA [$2C]
    INC $2C
    INC $2C
    TAY 
    JSL $@chunk_048000.code_049288
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 
}

code_00A660 {
    TYX 
    LDA $0ECE
    BNE loc_00A69A
    LDA $05AE
    BNE loc_00A69A
    LDA $0872
    BNE loc_00A69A
    LDA $0610
    STA $05F2
    PEI ($06)
    PHB 
    LDA #$8800
    TRB $06
    SEP #$20
    LDA #$88
    PHA 
    PLB 
    REP #$20
    LDA [$2C]
    INC $2C
    INC $2C
    TAY 
    JSL $@chunk_048000.code_049288
    PLB 
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 

  loc_00A69A:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00A6A3 {
    TYX 
    LDA $0610
    STA $05F2
    PEI ($06)
    PHB 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    PHA 
    PLB 
    REP #$20
    LDA #$8800
    TRB $06
    LDA [$2C]
    INC $2C
    INC $2C
    TAY 
    JSL $@chunk_048000.code_049288
    PLB 
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 
}

code_00A6D3 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0028, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00A6E3 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F2032, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00A6F3 {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    STA $30
    LDA [$2C]
    INC $2C
    INC $2C
    TAX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    TAY 

  loc_00A70E:
    LDA $7EF000, X
    AND #$E3FF
    ORA $30
    STA $7EF000, X
    LDA $7EF040, X
    AND #$E3FF
    ORA $30
    STA $7EF040, X
    INX 
    INX 
    DEY 
    BPL loc_00A70E
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00A733 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $04
    BCC loc_00A757
    LDA $04
    SEC 
    SBC $30
    CLC 
    ADC $2C
    STA $2C
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A757:
    SEC 
    SBC $30
    CLC 
    ADC $2C
    INC 
    INC 
    STA $02, S
    RTI 
}

code_00A762 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $22
    BCC loc_00A787
    LDA $22
    SEC 
    SBC $30
    ASL 
    CLC 
    ADC $2C
    STA $2C
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00A787:
    SEC 
    SBC $30
    ASL 
    CLC 
    ADC $2C
    INC 
    INC 
    STA $02, S
    RTI 
}

code_00A793 {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAX 
    LDA $@chunk_0B8000.code_list_0BE679, X
    LDX $0EEE
    STA $7F001A, X
    PLX 
    LDA [$2C]
    BEQ loc_00A7B2
    STA $28
    STZ $0E

  loc_00A7B2:
    JMP $&code_009F00
}

code_00A7B5 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEC 
    SBC #$0004
    STA $0004
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0006
    BRA loc_00A7D7
}

code_00A7D0 {
    TYX 
    STZ $0004
    STZ $0006

  loc_00A7D7:
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LSR 
    LSR 
    LSR 
    LSR 
    STA $30
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LSR 
    LSR 
    LSR 
    LSR 
    STA $32
    JSL $@chunk_048000.code_04812A
    BIT #$0004
    BEQ loc_00A7FF
    JMP $&code_00A862

  loc_00A7FF:
    LDY #$0003
    AND #$0003
    STA $0C
    BEQ loc_00A83B
    DEY 
    DEC 
    BEQ loc_00A84B
    LDY #$0000
    DEC 
    BEQ loc_00A824
    INY 
    LDA [$2C], Y
    AND #$00FF
    CMP $30
    BCC code_00A862
    JSR $&code_00DEB5
    BCS code_00A862
    BRA loc_00A832

  loc_00A824:
    LDA [$2C], Y
    AND #$00FF
    CMP $30
    BPL code_00A862
    JSR $&code_00DDF4
    BCS code_00A862

  loc_00A832:
    JSR $&code_00E3BA
    BCS loc_00A865
    STA $1C
    BRA loc_00A869

  loc_00A83B:
    LDA [$2C], Y
    AND #$00FF
    CMP $32
    BCC code_00A862
    JSR $&code_00E045
    BCS code_00A862
    BRA loc_00A859

  loc_00A84B:
    LDA [$2C], Y
    AND #$00FF
    CMP $32
    BPL code_00A862
    JSR $&code_00DF84
    BCS code_00A862

  loc_00A859:
    JSR $&code_00E3BA
    BCS loc_00A865
    STA $1E
    BRA loc_00A869
}

code_00A862 {
    JSR $&code_00E420

  loc_00A865:
    STZ $1C
    STZ $1E

  loc_00A869:
    STZ $10
    LDA $2C
    CLC 
    ADC #$0004
    STA $28
    STA $02, S
    RTI 
}

code_00A876 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F101A, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00A887 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    JSR $&code_00DBEF
    BCS loc_00A896
    JMP $&code_009F00

  loc_00A896:
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E2D2
    LDA $0BA6
    CLC 
    ADC #$0008
    STA $00
    LDA $0BA8
    CLC 
    ADC #$0010
    STA $02
    LDA $0BAA
    STA $0C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00A8BD {
    TYX 
    LDA #$2000
    TRB $06
    LDA #$0000
    STA $7F0028, X
    LDY #$0000
    LDA #$0001

  loc_00A8D0:
    BIT $09C8
    BEQ loc_00A8D9
    ASL 
    INY 
    BRA loc_00A8D0

  loc_00A8D9:
    CPY #$0006
    BCS loc_00A953
    PHA 
    TYA 
    ASL 
    STA $7F1028, X
    TAY 
    BEQ loc_00A921
    LDA $00
    SEC 
    SBC #$0008
    SEC 
    SBC $09CA, Y
    BEQ loc_00A90C
    BPL loc_00A8FA
    EOR #$FFFF
    INC 

  loc_00A8FA:
    CMP #$0011
    BPL loc_00A93C
    LDA $02
    SEC 
    SBC #$0010
    CMP $09D6, Y
    BEQ loc_00A921
    BRA loc_00A93C

  loc_00A90C:
    LDA $02
    SEC 
    SBC #$0010
    SEC 
    SBC $09D6, Y
    BPL loc_00A91C
    EOR #$FFFF
    INC 

  loc_00A91C:
    CMP #$0011
    BPL loc_00A93C

  loc_00A921:
    PHX 
    LDX $0EEE
    LDA $7F101C, X
    PLX 
    STA $7F101C, X
    PLA 
    ORA $09C8
    STA $09C8
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00A93C:
    PLA 
    LDA #$0321
    JSR $&code_00DBEF
    BCC loc_00A94A
    LDA #$2000
    TSB $06

  loc_00A94A:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00A953:
    LDA $2C
    CLC 
    ADC #$000F
    STA $28
    STA $02, S
    RTI 
}

code_00A95E {
    TYX 
    STZ $0004
    STZ $0006

  code_00A965:
    LDA #$2000
    TRB $06
    LDA #$0321
    JSR $&code_00DBEF
    BCC loc_00A977
    LDA #$2000
    TSB $06

  loc_00A977:
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEC 
    SBC #$0004
    STA $0008
    LDA [$2C]
    INC $2C
    INC $2C
    CMP #$FFFF
    BEQ loc_00A998
    JSR $&code_00DBEF
    BCC loc_00A998
    JMP $&code_00AA6F

  loc_00A998:
    LDA $05AE
    BEQ loc_00A9A0
    JMP $&code_00AA37

  loc_00A9A0:
    LDA $0BA6
    ORA $0BA8
    AND #$000F
    BNE loc_00A9AE
    JMP $&code_00AA37

  loc_00A9AE:
    LDA $0BAE
    STA $7F101A, X
    LDA $0BAC
    STA $30
    LDA $7F1028, X
    TAY 
    STZ $32
    LDA $02
    SEC 
    SBC #$0010
    CMP $09D6, Y
    BEQ loc_00A9D2
    BMI loc_00AA0E
    INC $32
    BRA loc_00AA0E

  loc_00A9D2:
    INC $32
    INC $32
    LDA $00
    SEC 
    SBC #$0008
    CMP $09CA, Y
    BEQ code_00AA37
    BPL loc_00A9E5
    INC $32

  loc_00A9E5:
    LDA $32
    STA $0C
    JSR $&code_00E3BA
    BCS code_00AA37
    STA $1C
    LDA $30
    CMP #$0002
    BNE loc_00AA4E
    LDA $0A00
    STA $1E
    LDA $09FE
    BEQ loc_00AA4E
    STA $1C
    LDA $09FA
    XBA 
    AND #$00FF
    STA $12
    BRA loc_00AA4E

  loc_00AA0E:
    LDA $32
    STA $0C
    JSR $&code_00E3BA
    BCS code_00AA37
    STA $1E
    LDA $30
    CMP #$0002
    BNE loc_00AA4E
    LDA $09FE
    STA $1C
    LDA $0A00
    BEQ loc_00AA4E
    STA $1E
    LDA $09FC
    XBA 
    AND #$00FF
    STA $12
    BRA loc_00AA4E
}

code_00AA37 {
    LDA $0C
    CLC 
    ADC $0006
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $1C
    STZ $1E
    PLA 
    PLA 
    RTL 

  loc_00AA4E:
    LDA $7F101A, X
    AND #$0003
    EOR #$0003
    BNE loc_00AA66
    LDA $7F000C, X
    CLC 
    ADC $0008
    STA $7F000C, X

  loc_00AA66:
    STZ $10
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00AA6F {
    LDA $7F1028, X
    TAY 
    LDA #$0001

  loc_00AA77:
    DEY 
    DEY 
    BMI loc_00AA7E
    ASL 
    BRA loc_00AA77

  loc_00AA7E:
    EOR #$FFFF
    AND $09C8
    STA $09C8
    LDA $2C
    CLC 
    ADC #$0004
    STA $2C
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0028, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00AA9E {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEC 
    SBC #$0004
    STA $0004
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0006
    JMP $&code_00A965
}

code_00AABA {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEC 
    SBC #$0004
    STA $0004
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0006
    JMP $&code_00AADD
}

code_00AAD6 {
    TYX 
    STZ $0004
    STZ $0006
}

code_00AADD {
    LDY $20
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LSR 
    LSR 
    LSR 
    LSR 
    SEC 
    SBC $0BB2
    STA $0014
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LSR 
    LSR 
    LSR 
    LSR 
    SEC 
    SBC $0BB4
    STA $0018
    PHX 
    SEP #$20
    LDA $09E4, Y
    STA $30
    BIT #$08
    BEQ loc_00AB14
    JMP $&code_00ABAC

  loc_00AB14:
    BIT #$C0
    BEQ loc_00AB1B
    JMP $&code_00ABA1

  loc_00AB1B:
    LDX #$0003
    LDA $0014
    BEQ loc_00AB90
    BMI loc_00AB26
    DEX 

  loc_00AB26:
    TXA 
    EOR #$01
    CMP $0C
    BEQ loc_00AB7D
    EOR #$01
    STA $0C

  code_00AB31:
    PLX 
    LDA $0C
    LSR 
    BCC loc_00AB51
    REP #$20
    JSR $&code_00DEB5
    BCS loc_00AB43
    JSR $&code_00E3BA
    BCC loc_00AB6B

  loc_00AB43:
    LDY $20
    LDA $09E4, Y
    ORA #$0040
    STA $09E4, Y
    JMP $&code_00AC9A

  loc_00AB51:
    REP #$20
    JSR $&code_00DDF4
    BCS loc_00AB5D
    JSR $&code_00E3BA
    BCC loc_00AB6B

  loc_00AB5D:
    LDY $20
    LDA $09E4, Y
    ORA #$0080
    STA $09E4, Y
    JMP $&code_00AC9A

  loc_00AB6B:
    STA $1C
    LDY $20
    LDA $09E4, Y
    AND #$00C8
    ORA $0C
    STA $09E4, Y
    JMP $&code_00ACA9

  loc_00AB7D:
    LSR 
    LDA $30
    BCS loc_00AB89
    ORA #$44
    STA $09E4, Y
    BRA loc_00ABA6

  loc_00AB89:
    ORA #$84
    STA $09E4, Y
    BRA loc_00ABA6

  loc_00AB90:
    LDA $30
    BIT #$30
    BEQ code_00ABA1
    LDA $0031
    AND #$01
    ORA #$02
    STA $0C
    BRA code_00AB31
}

code_00ABA1 {
    ORA #$08
    STA $09E4, Y

  loc_00ABA6:
    REP #$20
    PLX 
    JMP $&code_00AC9A
}

code_00ABAC {
    BIT #$30
    BEQ loc_00ABB3
    JMP $&code_00AC37

  loc_00ABB3:
    LDX #$0000
    LDA $0018
    BEQ loc_00AC28
    BMI loc_00ABBE
    INX 

  loc_00ABBE:
    TXA 
    EOR #$01
    CMP $0C
    BEQ loc_00AC15
    EOR #$01
    STA $0C

  code_00ABC9:
    PLX 
    LDA $0C
    LSR 
    BCS loc_00ABE9
    REP #$20
    JSR $&code_00E045
    BCS loc_00ABDB
    JSR $&code_00E3BA
    BCC loc_00AC03

  loc_00ABDB:
    LDY $20
    LDA $09E4, Y
    ORA #$0010
    STA $09E4, Y
    JMP $&code_00AC9A

  loc_00ABE9:
    REP #$20
    JSR $&code_00DF84
    BCS loc_00ABF5
    JSR $&code_00E3BA
    BCC loc_00AC03

  loc_00ABF5:
    LDY $20
    LDA $09E4, Y
    ORA #$0020
    STA $09E4, Y
    JMP $&code_00AC9A

  loc_00AC03:
    STA $1E
    LDY $20
    LDA $09E4, Y
    AND #$0038
    ORA $0C
    STA $09E4, Y
    JMP $&code_00ACA9

  loc_00AC15:
    LSR 
    LDA $30
    BCS loc_00AC21
    ORA #$24
    STA $09E4, Y
    BRA loc_00AC40

  loc_00AC21:
    ORA #$14
    STA $09E4, Y
    BRA loc_00AC40

  loc_00AC28:
    LDA $30
    BIT #$C0
    BEQ loc_00AC3B
    LDA $0031
    AND #$01
    STA $0C
    BRA code_00ABC9
}

code_00AC37 {
    BIT #$C0
    BNE loc_00AC45

  loc_00AC3B:
    AND #$F7
    STA $09E4, Y

  loc_00AC40:
    REP #$20
    PLX 
    BRA code_00AC9A

  loc_00AC45:
    LDA $0C
    CMP #$02
    BCC loc_00AC69
    LDA $30
    AND #$F0
    CMP #$F0
    BEQ loc_00AC87
    AND #$30
    CMP #$30
    BEQ loc_00AC77

  loc_00AC59:
    LDY #$0000
    LDA $30
    BIT #$10
    BEQ loc_00AC63
    INY 

  loc_00AC63:
    TYA 
    STA $0C
    JMP $&code_00ABC9

  loc_00AC69:
    LDA $30
    AND #$F0
    CMP #$F0
    BEQ loc_00AC87
    AND #$C0
    CMP #$C0
    BEQ loc_00AC59

  loc_00AC77:
    LDY #$0003
    LDA $30
    BIT #$40
    BEQ loc_00AC81
    DEY 

  loc_00AC81:
    TYA 
    STA $0C
    JMP $&code_00AB31

  loc_00AC87:
    REP #$20
    LDY $20
    LDA $09E4, Y
    EOR #$0001
    AND #$0003
    STA $09E4, Y
    PLX 
    BRA loc_00ACA2
}

code_00AC9A {
    LDA $09E4, Y
    AND #$0003
    STA $0C

  loc_00ACA2:
    JSR $&code_00E420
    STZ $1C
    STZ $1E
}

code_00ACA9 {
    STZ $10
    LDA $2C
    STA $02, S
    RTI 
}

code_00ACB0 {
    TYX 
    JSL $@chunk_048000.code_04812A
    LDA $2C
    STA $02, S
    RTI 
}

code_00ACBA {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    ORA #$0100
    STA $04
    STA $0B70
    LDA $2C
    STA $02, S
    RTI 
}

code_00ACCF {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    TRB $056E
    LDA $2C
    STA $02, S
    RTI 
}

code_00ACDE {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    TSB $056E
    TRB $0560
    LDA $2C
    STA $02, S
    RTI 
}

code_00ACF0 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    TAY 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0574, Y
    LDA $2C
    STA $02, S
    RTI 
}

code_00AD07 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    JSL $@chunk_08D15C.code_08F1A4
    LDA $2C
    STA $02, S
    RTI 
}

code_00AD17 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F001A, X
    LDA $056E
    EOR #$FFFF
    AND $0560
    BEQ loc_00AD85
    LDY #$0010
    BIT #$0080
    BNE loc_00AD8D
    LDY #$0012
    BIT #$0040
    BNE loc_00AD8D
    LDY #$0002
    BIT #$4000
    BNE loc_00AD8D
    LDY #$0008
    BIT #$0800
    BNE loc_00AD8D
    LDY #$000A
    BIT #$0400
    BNE loc_00AD8D
    LDY #$000C
    BIT #$0200
    BNE loc_00AD8D
    LDY #$000E
    BIT #$0100
    BNE loc_00AD8D
    LDY #$0004
    BIT #$2000
    BNE loc_00AD8D
    LDY #$0014
    BIT #$0020
    BNE loc_00AD8D
    LDY #$0016
    BIT #$0010
    BNE loc_00AD8D
    LDY #$0000
    BIT #$8000
    BNE loc_00AD8D

  loc_00AD85:
    STZ $0564
    LDA $2C
    STA $02, S
    RTI 

  loc_00AD8D:
    AND $0572
    TSB $056A
    LDA #$0080
    CPY #$0010
    BEQ loc_00ADEE
    LDA #$0040
    CPY #$0012
    BEQ loc_00ADEE
    LDA #$4000
    CPY #$0002
    BEQ loc_00ADEE
    LDA #$0800
    CPY #$0008
    BEQ loc_00ADEE
    LDA #$0400
    CPY #$000A
    BEQ loc_00ADEE
    LDA #$0200
    CPY #$000C
    BEQ loc_00ADEE
    LDA #$0100
    CPY #$000E
    BEQ loc_00ADEE
    LDA #$2000
    CPY #$0004
    BEQ loc_00ADEE
    LDA #$0020
    CPY #$0014
    BEQ loc_00ADEE
    LDA #$0010
    CPY #$0016
    BEQ loc_00ADEE
    LDA #$8000
    CPY #$0000
    BEQ loc_00ADEE
    LDA #$0000

  loc_00ADEE:
    STA $0564
    LDA $0574, Y
    BEQ loc_00AD85
    STA $02, S
    SEP #$20
    LDA $2A
    STA $04, S
    REP #$20
    RTI 
}

code_00AE01 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    AND $0560
    BEQ loc_00AE12
    LDA $2C
    STA $02, S
    RTI 

  loc_00AE12:
    LDA $2C
    SEC 
    SBC #$0004
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00AE1D {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    AND $0560
    BEQ loc_00AE31
    STA $056A
    LDA $2C
    STA $02, S
    RTI 

  loc_00AE31:
    LDA $2C
    SEC 
    SBC #$0004
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00AE3C {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    BIT $0560
    BNE loc_00AE4B
    JMP $&code_009F00

  loc_00AE4B:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00AE50 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    BIT $0560
    BEQ loc_00AE5F
    JMP $&code_009F00

  loc_00AE5F:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00AE64 {
    TYX 
    SEP #$20
    PHX 
    LDX #$000A
    JSL $@code_008297
    LDY #$&code_008614
    JSL $@code_008277
    PLX 
    REP #$20
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0872
    DEC 
    CMP #$0016
    BEQ loc_00AE8C
    STA $0870

  loc_00AE8C:
    LDA $2C
    STA $02, S
    RTI 
}

code_00AE91 {
    TYX 
    SEP #$20
    PHX 
    LDX #$000A
    JSL $@code_008297
    LDY #$&code_0085F6
    JSL $@code_008277
    PLX 
    REP #$20
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0872
    DEC 
    CMP #$0016
    BEQ loc_00AEB9
    STA $0870

  loc_00AEB9:
    LDA $2C
    STA $02, S
    RTI 
}

code_00AEBE {
    TYX 
    SEP #$20
    PHX 
    LDX #$000A
    JSL $@code_008297
    LDY #$&code_008614
    JSL $@code_008277
    PLX 
    REP #$20
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP #$00FF
    BNE loc_00AEEB
    LDA $0870
    INC 
    STA $0872
    LDA $2C
    STA $02, S
    RTI 

  loc_00AEEB:
    STA $0870
    INC 
    STA $0872
    LDA $2C
    STA $02, S
    RTI 
}

code_00AEF7 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $APUIO0
    REP #$20
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF0B {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $APUIO1
    REP #$20
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF1F {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $0879
    REP #$20
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF33 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $0878
    REP #$20
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF47 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0878
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF56 {
    TYX 
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E257
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF67 {
    TYX 
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E2D2
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF78 {
    TYX 
    JSR $&code_00E510
    CLC 
    ADC $00
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $02
    STA $36
    JSR $&code_00E257
    LDA $2C
    STA $02, S
    RTI 
}

code_00AF91 {
    TYX 
    JSR $&code_00E510
    CLC 
    ADC $00
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $02
    STA $36
    JSR $&code_00E2D2
    LDA $2C
    STA $02, S
    RTI 
}

code_00AFAA {
    TYX 
    JSR $&code_00E510
    CLC 
    ADC $00
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $02
    STA $36
    JSR $&code_00E114
    LDA $2C
    STA $02, S
    RTI 
}

code_00AFC3 {
    TYX 
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E1AD
    LDA $2C
    STA $02, S
    RTI 
}

code_00AFD4 {
    TYX 
    PHX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7EA000, X
    CMP [$2C]
    BEQ loc_00AFFE
    REP #$20
    PLX 
    LDA $2C
    CLC 
    ADC #$0003
    STA $02, S
    RTI 

  loc_00AFFE:
    REP #$20
    PLX 
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B008 {
    TYX 
    PHX 
    JSR $&code_00E510
    CLC 
    ADC $00
    SEC 
    SBC #$0008
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $02
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7EA000, X
    CMP [$2C]
    BEQ loc_00B03A
    REP #$20
    PLX 
    LDA $2C
    CLC 
    ADC #$0003
    STA $02, S
    RTI 

  loc_00B03A:
    REP #$20
    PLX 
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B044 {
    TYX 
    PHD 
    STZ $0000
    LDY $095E
    CPY #$0080
    BCS loc_00B09D
    JSR $&code_00E510
    STA $0014
    JSR $&code_00E510
    STA $0018
    BRA loc_00B086
}

code_00B05F {
    TYX 
    PHD 
    STZ $0000

  loc_00B064:
    LDY $095E
    CPY #$0080
    BCS loc_00B09D
    JSR $&code_00E510
    CLC 
    ADC $00
    SEC 
    SBC #$0008
    STA $0014
    JSR $&code_00E510
    CLC 
    ADC $02
    SEC 
    SBC #$0010
    STA $0018

  loc_00B086:
    LDA [$2C]
    INC $2C
    AND #$00FF
    PHA 
    LDA #$0000
    TCD 
    PLA 
    JSL $@chunk_0A8000.code_0AF5A4
    PLD 
    LDA $2C
    STA $02, S
    RTI 

  loc_00B09D:
    PLD 
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00B0A7 {
    TYX 
    PHD 
    LDA #$0001
    STA $0000
    BRA loc_00B064
}

code_00B0B1 {
    TYX 
    PHX 
    PHD 
    LDA #$0001
    STA $0000
    LDY $095E
    CPY #$0080
    BCS loc_00B0FE
    JSR $&code_00E510
    CLC 
    ADC $00
    SEC 
    SBC #$0008
    STA $0014
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $02
    SEC 
    SBC #$0010
    STA $0018
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7EA000, X
    REP #$20
    AND #$00FF
    PHA 
    LDA #$0000
    TCD 
    PLA 
    JSL $@chunk_0A8000.code_0AF5A4
    PLD 
    PLX 
    LDA $2C
    STA $02, S
    RTI 

  loc_00B0FE:
    PLD 
    PLX 
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00B109 {
    TYX 
    LDY $095E
    CPY #$0080
    BCS loc_00B126
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $30
    BCS loc_00B12F
    LDA $2C
    CLC 
    ADC #$0005
    STA $02, S
    RTI 

  loc_00B126:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00B12F:
    PHD 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $000C
    JSR $&code_00E510
    STA $34
    JSR $&code_00E510
    CLC 
    ADC $30
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STX $0002
    REP #$20
    JSR $&code_00E510
    STA $0014
    JSR $&code_00E510
    CLC 
    ADC $30
    STA $0018
    LDA #$0000
    TCD 

  loc_00B164:
    SEP #$20
    STZ $00
    LDX $02
    LDA $7EA000, X
    JSL $@chunk_0A8000.code_0AF5A4
    REP #$20
    LDX $02
    JSL $@chunk_0A8000.code_0AF514
    STX $02
    LDA $14
    CLC 
    ADC #$0010
    STA $14
    DEC $0C
    BPL loc_00B164
    PLX 
    PLD 
    LDA $30
    CLC 
    ADC #$0010
    STA $30
    LDA $2C
    SEC 
    SBC #$0008
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00B19D {
    TYX 
    LDA $1C
    ORA $1E
    BEQ loc_00B207
    LDA $7F0012, X
    PHA 
    LDA $7F0014, X
    PHA 
    LDA $0C
    AND #$0003
    BEQ loc_00B1D9
    DEC 
    BEQ loc_00B1E2
    DEC 
    BEQ loc_00B1C0
    JSR $&code_00E34D
    BRA loc_00B1C7

  loc_00B1C0:
    JSR $&code_00E34D
    EOR #$FFFF
    INC 

  loc_00B1C7:
    CLC 
    ADC $00
    STA $34
    LDA #$0001
    STA $7F0012, X
    LDA $02
    STA $36
    BRA loc_00B1F5

  loc_00B1D9:
    LDA $7F0014, X
    JSR $&code_00E517
    BRA loc_00B1E5

  loc_00B1E2:
    LDA #$FFF0

  loc_00B1E5:
    CLC 
    ADC $02
    STA $36
    LDA #$0001
    STA $7F0012, X
    LDA $00
    STA $34

  loc_00B1F5:
    JSR $&code_00E257
    LDA #$8000
    TSB $0C
    PLA 
    STA $7F0014, X
    PLA 
    STA $7F0012, X

  loc_00B207:
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00B20E {
    TYX 
    LDA $0C
    BPL loc_00B276
    LDA $7F0012, X
    PHA 
    LDA $7F0014, X
    PHA 
    LDA $0C
    AND #$7FFF
    STA $0C
    AND #$0003
    BEQ loc_00B24D
    DEC 
    BEQ loc_00B252
    DEC 
    BEQ loc_00B238
    JSR $&code_00E34D
    EOR #$FFFF
    INC 
    BRA loc_00B23B

  loc_00B238:
    JSR $&code_00E34D

  loc_00B23B:
    CLC 
    ADC $00
    STA $34
    LDA #$0001
    STA $7F0012, X
    LDA $02
    STA $36
    BRA loc_00B269

  loc_00B24D:
    LDA #$FFF0
    BRA loc_00B259

  loc_00B252:
    LDA $7F0014, X
    JSR $&code_00E517

  loc_00B259:
    CLC 
    ADC $02
    STA $36
    LDA #$0001
    STA $7F0014, X
    LDA $00
    STA $34

  loc_00B269:
    JSR $&code_00E2D2
    PLA 
    STA $7F0014, X
    PLA 
    STA $7F0012, X

  loc_00B276:
    LDA $2C
    STA $02, S
    RTI 
}

code_00B27B {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $32
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    JSR $&code_00E510
    CLC 
    ADC #$0008
    CMP $00
    BEQ loc_00B2D4
    BPL loc_00B2AB
    LDY #$0002
    LDA $30
    BIT #$0001
    BEQ loc_00B2B9
    INC $30
    DEC $32
    BRA loc_00B2B9

  loc_00B2AB:
    LDY #$0003
    LDA $30
    BIT #$0001
    BNE loc_00B2B9
    DEC $30
    INC $32

  loc_00B2B9:
    LDA $32
    AND #$FF7F
    STA $7F000C, X
    STY $0C
    STZ $10
    LDA $30
    JSR $&code_00E398
    STA $1C
    LDA $2C
    STA $28
    STA $02, S
    RTI 

  loc_00B2D4:
    LDA $32
    BIT #$0080
    BEQ loc_00B2E3
    INC $2C
    INC $2C
    INC $2C
    INC $2C

  loc_00B2E3:
    LDA $2C
    CLC 
    ADC #$0008
    STA $02, S
    RTI 
}

code_00B2EC {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $32
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    JSR $&code_00E510
    CMP $02
    BEQ loc_00B2D4
    BPL loc_00B318
    LDY #$0001
    LDA $30
    BIT #$0001
    BEQ loc_00B326
    INC $30
    INC $32
    BRA loc_00B326

  loc_00B318:
    LDY #$0000
    LDA $30
    BIT #$0001
    BNE loc_00B326
    DEC $30
    DEC $32

  loc_00B326:
    LDA $32
    AND #$FF7F
    STA $7F000C, X
    STY $0C
    STZ $10
    LDA $30
    JSR $&code_00E398
    STA $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00B341 {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LDA $30
    BNE loc_00B364
    LDA [$2C]
    JSR $&code_00B438
    BCS loc_00B360
    JMP $&code_00B428

  loc_00B360:
    STZ $30
    STZ $20

  loc_00B364:
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0000
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0002
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0004
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $32
    LDA $30
    BNE loc_00B3A5
    LDA $0002
    JSR $&code_00B438
    BCC loc_00B3A5
    LDA $0002
    EOR #$0001
    STA $0002
    LDA #$0008
    TSB $06

  loc_00B3A5:
    LDA $30
    BEQ loc_00B3D0
    DEC 
    BEQ loc_00B3E9
    DEC 
    BEQ loc_00B3E9
    CMP #$0002
    BCS loc_00B430
    LDA $06
    BIT #$0008
    BNE loc_00B3C4
    LDA $0002
    EOR #$0001
    STA $0002

  loc_00B3C4:
    LDA $20
    BEQ loc_00B3D0
    DEC $20
    BRA loc_00B3CE

  loc_00B3CC:
    INC $20

  loc_00B3CE:
    DEC $30

  loc_00B3D0:
    LDA $0004
    CLC 
    ADC $0002
    STA $7F000C, X
    LDA $0002
    BEQ loc_00B408
    CMP #$0003
    BEQ loc_00B408
    INC $32
    BRA loc_00B408

  loc_00B3E9:
    LDA $0000
    JSR $&code_00B438
    BCS loc_00B3CC
    LDA $0004
    CLC 
    ADC $0000
    STA $7F000C, X
    LDA $0000
    BEQ loc_00B408
    CMP #$0003
    BEQ loc_00B408
    INC $32

  loc_00B408:
    INC $30
    BIT #$0002
    BEQ loc_00B418
    LDA $32
    JSR $&code_00E398
    STA $1C
    BRA loc_00B41F

  loc_00B418:
    LDA $32
    JSR $&code_00E398
    STA $1E

  loc_00B41F:
    STZ $10
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00B428 {
    INC $2C
    INC $2C
    INC $2C
    INC $2C

  loc_00B430:
    LDA #$0008
    TRB $06
    JMP $&code_009F07
}

code_00B438 {
    PEI ($30)
    PEI ($32)
    PEA $&code_00B456-1
    AND #$00FF
    BNE loc_00B447
    JMP $&code_00E045

  loc_00B447:
    DEC 
    BNE loc_00B44D
    JMP $&code_00DF84

  loc_00B44D:
    DEC 
    BNE loc_00B453
    JMP $&code_00DDF4

  loc_00B453:
    JMP $&code_00DEB5
}

code_00B456 {
    PLA 
    STA $32
    PLA 
    STA $30
    RTS 
}

code_00B45D {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $05EA
    JSL $@chunk_08D15C.code_08EF28
    BCS loc_00B471
    JMP $&code_009F00

  loc_00B471:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B476 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $0676
    BNE loc_00B488
    STZ $0676
    BRA loc_00B496

  loc_00B488:
    STA $05EA
    JSL $@chunk_08D15C.code_08EF7C
    BCS loc_00B496
    LDA $2C
    STA $02, S
    RTI 

  loc_00B496:
    LDA $2C
    STA $02, S
    RTI 
}

code_00B49B {
    TYX 
    LDA #$0048
    STA $05EA
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_00B4B4
    JMP $&code_009F00

  loc_00B4B4:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B4B9 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F002C, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F002A, X
    LDA #$0000
    STA $7F1036, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00B4DA {
    TYX 
    LDA $7F1036, X
    BNE loc_00B4E6
    LDA $2C
    STA $02, S
    RTI 

  loc_00B4E6:
    STA $02, S
    LDA #$0000
    STA $7F1036, X
    RTI 
}

code_00B4F0 {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    CMP $0676
    BEQ loc_00B516
    LDX #$0000

  loc_00B503:
    CMP $7E4102, X
    BEQ loc_00B516
    INX 
    INX 
    CPX #$0090
    BNE loc_00B503
    REP #$20
    PLX 
    JMP $&code_009F00

  loc_00B516:
    REP #$20
    PLX 
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B51E {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $0676
    BEQ loc_00B52E
    JMP $&code_009F00

  loc_00B52E:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B533 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    JSL $@chunk_08D15C.code_08EE75
    LDA $2C
    STA $02, S
    RTI 
}

code_00B543 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    CMP #$FFFF
    BEQ loc_00B55D
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_00B558
    JMP $&code_009F00

  loc_00B558:
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00B55D:
    STZ $06E6
    STZ $06E8
    JMP $&code_009F00
}

code_00B566 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_00B57C
    JSL $@chunk_08D15C.code_08EE75
    LDA [$2C]
    STA $02, S
    RTI 

  loc_00B57C:
    JMP $&code_009F00
}

code_00B57F {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B86
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B88
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B8A
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B8C
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B8E
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    STA $0B90
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0B92
    LDA #$800E
    JSR $&code_00DBBD
    LDA $2C
    STA $02, S
    RTI 
}

code_00B5D2 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    ASL 
    ASL 
    ASL 
    ASL 
    STA $05EA
    PEI ($06)
    LDA #$8800
    TRB $06
    LDY #$&chunk_018000.string_01DA4C
    JSL $@chunk_048000.code_049288
    PLA 
    STA $06
    LDA $05EA
    JSL $@chunk_08D15C.code_08EE51
    JSL $@chunk_08D15C.code_08EEBD
    BCS loc_00B617
    PHX 
    LDX #$0014
    LDA $@chunk_0B8000.code_list_0BE679, X
    LDX $0EEE
    STA $7F001A, X
    PLX 
    SEP #$20
    LDA #$16
    STA $0879
    REP #$20

  loc_00B617:
    LDA $2C
    STA $02, S
    RTI 
}

code_00B61C {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $0686
    BEQ loc_00B62E
    BCC loc_00B62E
    JMP $&code_009F00

  loc_00B62E:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B633 {
    TYX 
    LDY #$0002
    LDA #$004D
    CMP $0678
    BEQ loc_00B653
    CMP $0676
    BEQ loc_00B653
    DEY 
    LDA #$004C
    CMP $0678
    BEQ loc_00B653
    CMP $0676
    BEQ loc_00B653
    DEY 

  loc_00B653:
    TYA 
    CMP [$2C]
    BEQ loc_00B65B
    JMP $&code_009F07

  loc_00B65B:
    INC $2C
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00B664 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    BRA loc_00B673
}

code_00B670 {
    TYX 
    STZ $30

  loc_00B673:
    LDA $00
    SEC 
    SBC #$0008
    LSR 
    LSR 
    LSR 
    LSR 
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    LSR 
    LSR 
    LSR 
    LSR 
    STA $36
    LDY #$0003
    LDA $34
    SEC 
    SBC $0BB2
    BEQ loc_00B6BA
    CMP #$0001
    BEQ loc_00B69F
    DEY 
    INC 
    BNE loc_00B6A6

  loc_00B69F:
    LDA $36
    CMP $0BB4
    BEQ loc_00B6D5

  loc_00B6A6:
    LDA #$0100
    TRB $08
    LDA $7F000C, X
    SEC 
    SBC $30
    AND #$0003
    STA $0C
    JMP $&code_009F00

  loc_00B6BA:
    LDY #$0000
    LDA $36
    SEC 
    SBC $0BB4
    BEQ loc_00B6A6
    CMP #$0001
    BEQ loc_00B6CE
    INY 
    INC 
    BNE loc_00B6A6

  loc_00B6CE:
    LDA $34
    CMP $0BB2
    BNE loc_00B6A6

  loc_00B6D5:
    TYA 
    CMP $0BAA
    BNE loc_00B6A6
    EOR #$0001
    STA $0C
    CLC 
    ADC $30
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    LDA #$0100
    TSB $08
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00B6FD {
    TYX 
    PEI ($06)
    LDA #$8800
    TRB $06
    LDA #$000F
    STA $056E
    JSL $@chunk_048000.code_04BF87
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 
}

code_00B717 {
    TYX 
    PEI ($06)
    LDA #$8800
    TRB $06
    LDA #$000F
    STA $056E
    JSL $@chunk_048000.code_04C305
    PLA 
    STA $06
    LDA $2C
    STA $02, S
    RTI 
}

code_00B731 {
    TYX 
    SEP #$20
    LDA #$28
    STA $0878
    REP #$20
    JSL $@chunk_0A8000.code_0AF2E4
    LDA $2C
    STA $02, S
    RTI 
}

code_00B744 {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    BNE loc_00B772
    LDX $0EF4
    JSR $&code_00E55E
    TYX 
    LDA $080A
    STA $7F1030, X
    LDA $080E
    STA $7F1032, X
    LDA #$&chunk_048000.code_04BC6C
    STA $0028, X
    LDA #$*chunk_048000.code_04BC6C
    STA $002A, X
    BRA loc_00B77C

  loc_00B772:
    LDA $7F200E, X
    TAX 
    LDA $0022, X
    BEQ loc_00B7B7

  loc_00B77C:
    JSR $&code_00E510
    CLC 
    ADC $080A
    STA $0034, X
    JSR $&code_00E510
    CLC 
    ADC $080E
    STA $0036, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $0030, X
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    STZ $0032, X
    STZ $0022, X
    TXA 
    PLX 
    STA $7F200E, X
    LDA $2C
    STA $02, S
    RTI 

  loc_00B7B7:
    PLX 
    LDA $2C
    DEC 
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00B7C2 {
    TYX 
    PHX 
    LDA $7F200E, X
    TAX 
    LDA $0032, X
    BNE loc_00B7F6
    LDA $7F1030, X
    STA $0034, X
    LDA $7F1032, X
    STA $0036, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $0030, X
    INC $0032, X
    STZ $0022, X
    LDA $2C
    DEC 
    DEC 
    DEC 
    STA $28

  loc_00B7F6:
    LDA $0022, X
    BNE loc_00B7FF
    PLX 
    PLA 
    PLA 
    RTL 

  loc_00B7FF:
    PLX 
    INC $2C
    LDA $2C
    STA $02, S
    RTI 
}

code_00B807 {
    TYX 
    LDA $30
    DEC 
    BPL loc_00B850
    SEP #$20
    LDY #$0006
    LDA [$2C], Y
    STA $0892
    INY 
    LDA [$2C], Y
    STA $0894
    INY 
    LDA [$2C], Y
    STA $0896
    INY 
    LDA [$2C], Y
    STA $0898
    LDA [$2C]
    REP #$20
    AND #$00FF
    STA $30
    PHX 
    LDX $0EF4
    JSR $&code_00E535
    TYX 
    LDA #$&chunk_048000.code_04BC40
    STA $0028, X
    LDA #$*chunk_048000.code_04BC40
    STA $002A, X
    PLX 
    LDA #$8322
    JSR $&code_00DBBD
    LDA #$0000

  loc_00B850:
    BEQ loc_00B85D
    STA $30
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00B85D:
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    STZ $32
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $34
    INC $0890
    SEP #$20
    LDY #$0000
    LDA [$2C], Y
    CMP $0892
    BCS loc_00B894
    INC $32
    LDA $0892
    SEC 
    SBC $34
    STA $0892
    CMP [$2C], Y
    BCS loc_00B894
    LDA [$2C], Y
    STA $0892

  loc_00B894:
    INY 
    LDA [$2C], Y
    CMP $0894
    BEQ loc_00B8B2
    BCC loc_00B8B2
    INC $32
    LDA $0894
    CLC 
    ADC $34
    STA $0894
    CMP [$2C], Y
    BCC loc_00B8B2
    LDA [$2C], Y
    STA $0894

  loc_00B8B2:
    INY 
    LDA [$2C], Y
    CMP $0896
    BCS loc_00B8CE
    INC $32
    LDA $0896
    SEC 
    SBC $34
    STA $0896
    CMP [$2C], Y
    BCS loc_00B8CE
    LDA [$2C], Y
    STA $0896

  loc_00B8CE:
    INY 
    LDA [$2C], Y
    CMP $0898
    BEQ loc_00B8EC
    BCC loc_00B8EC
    INC $32
    LDA $0898
    CLC 
    ADC $34
    STA $0898
    CMP [$2C], Y
    BCC loc_00B8EC
    LDA [$2C], Y
    STA $0898

  loc_00B8EC:
    REP #$20
    LDA $32
    BEQ loc_00B8FD
    LDA $2C
    SEC 
    SBC #$0004
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00B8FD:
    LDA $2C
    CLC 
    ADC #$0008
    STA $02, S
    RTI 
}

code_00B906 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    CMP #$FFFF
    BEQ loc_00B917
    JSR $&code_00DBEF
    BCC loc_00B91E

  loc_00B917:
    LDA $30
    DEC 
    BEQ loc_00B929
    STA $30

  loc_00B91E:
    LDA $2C
    SEC 
    SBC #$0004
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00B929:
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    STZ $32
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $34
    INC $0890
    SEP #$20
    LDY #$0000
    LDA [$2C], Y
    CMP $0892
    BEQ loc_00B962
    BCC loc_00B962
    INC $32
    LDA $0892
    CLC 
    ADC $34
    STA $0892
    CMP [$2C], Y
    BCC loc_00B962
    LDA [$2C], Y
    STA $0892

  loc_00B962:
    INY 
    LDA [$2C], Y
    CMP $0894
    BCS loc_00B97E
    INC $32
    LDA $0894
    SEC 
    SBC $34
    STA $0894
    CMP [$2C], Y
    BCS loc_00B97E
    LDA [$2C], Y
    STA $0894

  loc_00B97E:
    INY 
    LDA [$2C], Y
    CMP $0896
    BEQ loc_00B99C
    BCC loc_00B99C
    INC $32
    LDA $0896
    CLC 
    ADC $34
    STA $0896
    CMP [$2C], Y
    BCC loc_00B99C
    LDA [$2C], Y
    STA $0896

  loc_00B99C:
    INY 
    LDA [$2C], Y
    CMP $0898
    BCS loc_00B9B8
    INC $32
    LDA $0898
    SEC 
    SBC $34
    STA $0898
    CMP [$2C], Y
    BCS loc_00B9B8
    LDA [$2C], Y
    STA $0898

  loc_00B9B8:
    REP #$20
    LDA $32
    BEQ loc_00B9C9
    LDA $2C
    SEC 
    SBC #$0006
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00B9C9:
    LDA #$0322
    JSR $&code_00DBBD
    JMP $&code_009F07
}

code_00B9D2 {
    TYX 
    PHX 
    LDX $0EF4
    JSR $&code_00E535
    TYX 
    LDA #$&actor_04BB2E.code_04BB8D
    STA $0028, X
    LDA #$*actor_04BB2E.code_04BB8D
    STA $002A, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0022, X
    LDA $01, S
    STA $7F0022, X
    LDA #$8323
    JSR $&code_00DBBD
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00BA04 {
    DEC $30
    BMI loc_00BA24
    LDA $30
    AND #$0003
    ASL 
    TAX 
    LDA $080E
    CLC 
    ADC $@word_00BA2A, X
    STA $080E
    TYX 
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00BA24:
    TYX 
    LDA $2C
    STA $02, S
    RTI 
}
---------------------------------------------

word_00BA2A [
  #$0001   ;00
  #$0000   ;01
  #$0002   ;02
  #$0000   ;03
  #$0001   ;04
  #$0000   ;05
]

code_00BA36 {
    TYX 
    LDA #$000F
    JSR $&code_00DBEF
    BCS loc_00BA44
    LDA $2C
    STA $02, S
    RTI 

  loc_00BA44:
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00BA4B {
    TYX 
    LDA #$000F
    JSR $&code_00DBEF
    BCS loc_00BA6E
    LDA $06
    BIT #$4000
    BNE loc_00BA60
    LDA $2C
    STA $02, S
    RTI 

  loc_00BA60:
    LDA $2C
    DEC 
    DEC 
    STA $28
    LDA #$0008
    STA $0E
    PLA 
    PLA 
    RTL 

  loc_00BA6E:
    LDA #$&chunk_048000.code_04BE0E
    STA $28
    LDA #$*chunk_048000.code_04BE0E
    STA $2A
    STZ $0E
    LDA #$0100
    TRB $06
    PLA 
    PLA 
    RTL 
}

code_00BA82 {
    TYX 
    LDA $06
    BIT #$4000
    BNE loc_00BA91
    INC $2C
    LDA $2C
    STA $02, S
    RTI 

  loc_00BA91:
    LDA $2C
    DEC 
    DEC 
    STA $28
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0E
    PLA 
    PLA 
    RTL 
}

code_00BAA3 {
    TYX 
    LDA $06
    BIT #$4000
    BNE loc_00BAB0
    LDA $2C
    STA $02, S
    RTI 

  loc_00BAB0:
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E2D2
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00BAC2 {
    LDX $04
    CPX #$003D

  loc_00BAC7:
    BCS loc_00BAC7
    LDA $00
    STA $7E3E20, X
    LDA $02
    STA $7E3E5C, X
    LDA $7E3ED4, X
    TYX 
    CMP #$0000
    BNE loc_00BAE6
    LDA $06
    BIT #$4000
    BNE loc_00BAED

  loc_00BAE6:
    INC $2C
    LDA $2C
    STA $02, S
    RTI 

  loc_00BAED:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00BAF6 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0E
    PLA 
    PLA 
    RTL 
}

code_00BB02 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $20
    LDA [$2C]
    INC $2C
    INC $2C
    STA $22
    ASL 
    TAX 
    BEQ loc_00BB19
    BPL loc_00BB36

  loc_00BB19:
    LDX $04
    LDA $7E3E20, X
    BEQ loc_00BB36
    STA $00
    LDA $7E3E5C, X
    STA $02
    LDA $7E3E98, X
    BEQ loc_00BB36
    CMP #$FFFF
    BEQ loc_00BBA1
    BRA loc_00BB6E

  loc_00BB36:
    CPX $05C4
    BEQ loc_00BB54
    LDA $22
    BPL loc_00BB48
    AND #$3FFF
    JSL $@code_00DC12
    BCS loc_00BBA1

  loc_00BB48:
    TYX 
    LDA $2C
    CLC 
    ADC #$000B
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00BB54:
    LDA $05C8
    BIT #$4000
    BNE loc_00BB76
    LDA $22
    BPL loc_00BB6A
    AND #$3FFF
    ORA #$8000
    JSL $@code_00DC18

  loc_00BB6A:
    LDA [$2C]
    BNE loc_00BB89

  loc_00BB6E:
    INC $2C
    INC $2C
    INC $2C
    BRA loc_00BB80

  loc_00BB76:
    INC $2C
    INC $2C
    INC $2C
    LDA [$2C]
    BNE loc_00BB89

  loc_00BB80:
    LDA $2C
    INC 
    INC 
    INC 
    STA $02, S
    TYX 
    RTI 

  loc_00BB89:
    TYX 
    LDA #$8000
    TRB $05C8
    LDA [$2C]
    STA $02, S
    INC $2C
    INC $2C
    SEP #$20
    LDA [$2C]
    STA $04, S
    REP #$20
    RTI 

  loc_00BBA1:
    TYX 
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00BBA9 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    ROL 

  loc_00BBB6:
    AND #$0001
    STA $32
    LDA $30
    BMI loc_00BC2F
    AND #$F800
    BEQ loc_00BC24
    BIT #$4000
    BNE loc_00BBE2
    BIT #$2000
    BNE loc_00BBF2
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    LDA $32
    ADC #$0000
    BNE loc_00BBB6
    BRA loc_00BC0A

  loc_00BBE2:
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    ROL 
    ORA $32
    BRA loc_00BBB6

  loc_00BBF2:
    LDA $32
    BEQ loc_00BC13
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    JSR $&code_00DBEF
    LDA $32
    SBC #$0000
    BNE loc_00BBB6
    STZ $32

  loc_00BC0A:
    LDA $30
    BMI loc_00BC2F
    AND #$F800
    BEQ loc_00BC1D

  loc_00BC13:
    LDA [$2C]
    INC $2C
    INC $2C
    STA $30
    BRA loc_00BC0A

  loc_00BC1D:
    STZ $32
    LDA $2C
    STA $02, S
    RTI 

  loc_00BC24:
    LDA $32
    BEQ loc_00BC1D
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 

  loc_00BC2F:
    LDA $32
    BNE loc_00BC1D
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00BC3A {
    TYX 
    LDA [$2C]
    BMI loc_00BC46
    JSR $&code_00DBEF
    BCS loc_00BC4B
    BRA loc_00BC4E

  loc_00BC46:
    JSR $&code_00DBEF
    BCS loc_00BC4E

  loc_00BC4B:
    JMP $&code_009F00

  loc_00BC4E:
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00BC55 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    BIT #$8000
    BNE loc_00BC75
    AND #$7FFF
    CMP $05A8
    BEQ loc_00BC6E
    LDA $2C
    STA $02, S
    RTI 

  loc_00BC6E:
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 

  loc_00BC75:
    AND #$7FFF
    CMP $05A8
    BNE loc_00BC6E
    LDA $2C
    STA $02, S
    RTI 
}

code_00BC82 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0000
    AND #$FF7F
    TAX 
    LDA [$2C]
    INC $2C
    INC $2C
    SED 
    CMP $7E4222, X
    CLD 
    BEQ loc_00BCAC
    BCC loc_00BCA4

  loc_00BCA0:
    TYX 
    JMP $&code_009F00

  loc_00BCA4:
    LDA $0000
    BIT #$0080
    BEQ loc_00BCA0

  loc_00BCAC:
    TYX 
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00BCB2 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    BIT #$00C0
    BNE loc_00BCCF
    TAX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7E4222, X
    TYX 
    LDA $2C
    STA $02, S
    RTI 

  loc_00BCCF:
    BIT #$0040
    BNE loc_00BCEF
    AND #$FF7F
    TAX 
    LDA [$2C]
    INC $2C
    INC $2C
    SED 
    CLC 
    ADC $7E4222, X
    STA $7E4222, X
    CLD 
    TYX 
    LDA $2C
    STA $02, S
    RTI 

  loc_00BCEF:
    AND #$FFBF
    TAX 
    SED 
    LDA $7E4222, X
    SEC 
    SBC [$2C]
    BCS loc_00BD00
    LDA #$0000

  loc_00BD00:
    STA $7E4222, X
    CLD 
    TYX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00BD0B {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA #$&chunk_048000.loc_04C7E5
    STA $0028, X
    LDA #$*chunk_048000.loc_04C7E5
    STA $002A, X
    JSR $&code_00E510
    STA $0000, X
    JSR $&code_00E510
    STA $0002, X
    JSR $&code_00E510
    CMP #$0000
    BEQ loc_00BD35
    SEC 
    SBC $0000, X

  loc_00BD35:
    STA $0034, X
    JSR $&code_00E510
    CMP #$0000
    BEQ loc_00BD44
    SEC 
    SBC $0002, X

  loc_00BD44:
    STA $0036, X
    LDA [$2C]
    AND #$0080
    STA $0032, X
    LDA [$2C]
    AND #$007F
    STA $0030, X
    INC $2C
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00BD5F {
    TYX 
    LDY #$0004
    LDA $0BA6
    CLC 
    ADC #$0008
    SEC 
    SBC $00
    BEQ loc_00BD85
    BPL loc_00BD7D
    EOR #$FFFF
    CMP [$2C]
    BCC loc_00BD85
    LDY #$0002
    BRA loc_00BD85

  loc_00BD7D:
    DEC 
    CMP [$2C]
    BCC loc_00BD85
    LDY #$0006

  loc_00BD85:
    LDA [$2C], Y
    STA $02, S
    RTI 
}

code_00BD8A {
    TYX 
    LDY #$0004
    LDA $0BA8
    CLC 
    ADC #$0010
    SEC 
    SBC $02
    BEQ loc_00BDB0
    BPL loc_00BDA8
    EOR #$FFFF
    CMP [$2C]
    BCC loc_00BDB0
    LDY #$0002
    BRA loc_00BDB0

  loc_00BDA8:
    DEC 
    CMP [$2C]
    BCC loc_00BDB0
    LDY #$0006

  loc_00BDB0:
    LDA [$2C], Y
    STA $02, S
    RTI 
}

code_00BDB5 {
    TYX 
    LDA $0676
    CMP #$004C
    BEQ loc_00BDC3
    LDA $2C
    STA $02, S
    RTI 

  loc_00BDC3:
    STZ $0676
    PHX 
    LDX $0EEE
    LDA $0006, X
    AND #$DFFF
    STA $0006, X
    LDA #$0004
    STA $7F101C, X
    LDA #$&spritemap_0E8000
    STA $7F0000, X
    LDA #$*spritemap_0E8000
    STA $7F0002, X
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00BDEE {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    BNE loc_00BE1A
    LDX $0EEE
    LDA #$0004
    STA $7F101C, X
    LDA #$&spritemap_0E8000
    STA $7F0000, X
    LDA #$*spritemap_0E8000
    STA $7F0002, X
    STZ $0678
    PLX 
    LDA $2C
    STA $02, S
    RTI 

  loc_00BE1A:
    LDX $0EEE
    LDA #$0006
    STA $7F101C, X
    LDA #$&spritemap_0EC000
    STA $7F0000, X
    LDA #$*spritemap_0EC000
    STA $7F0002, X
    LDA #$004D
    STA $0678
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00BE3E {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BE53 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BE74 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BE95 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BEC2 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BEE0 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BF0A {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BF34 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BF6A {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA #$0001
    STA $0E24
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BF85 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
}

code_00BF8E {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    TAY 
    LDA $0A
    BIT #$4000
    BNE loc_00BF9F
    INY 

  loc_00BF9F:
    TYA 
    STA $7F000C, X
    STZ $10
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BFAD {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSL $@chunk_08D15C.code_08F322
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA #$0800
    TSB $08
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BFD2 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E39E
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E3AC
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00BFFB {
    TYX 
    JSR $&code_00E616
    BCC loc_00C004
    JMP $&code_009F00

  loc_00C004:
    PHX 
    LDA $7F2002, X
    PHA 
    JSL $@chunk_048000.code_04FDDD
    PLA 
    BNE loc_00C014
    LDA #$&unk36_list_108000

  loc_00C014:
    STA $7F0DF0, X
    LDA #$*unk36_list_108000
    STA $7F0E08, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0D30, X

  code_00C02A:
    LDA $01, S
    STA $7F0E20, X
    LDA #$0000
    STA $7F0D48, X
    STA $7F0DD8, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C04E
    LDA $04
    ASL 
    ASL 
    ASL 
    ASL 
    STA $7F0DD8, X

  loc_00C04E:
    JSL $@chunk_08D15C.code_08E757
    JSL $@chunk_08D15C.code_08E805
    TXA 
    PLX 
    INC 
    STA $7F0020, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00C062 {
    TYX 
    JSR $&code_00E616
    BCC loc_00C06B
    JMP $&code_009F00

  loc_00C06B:
    PHX 
    LDA $7F2002, X
    PHA 
    JSL $@chunk_048000.code_04FDDD
    PLA 
    BNE loc_00C07B
    LDA #$&unk36_list_108000

  loc_00C07B:
    STA $7F0DF0, X
    LDA #$*unk36_list_108000
    STA $7F0E08, X
    LDA [$2C]
    STA $7F0D30, X
    INC $2C
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0D60, X
    JMP $&code_00C02A
}

code_00C09C {
    TYX 
    PHX 
    LDA $7F2002, X
    PHA 
    JSL $@chunk_048000.code_04FDDD
    PLA 
    BNE loc_00C0AD
    LDA #$&unk36_list_108000

  loc_00C0AD:
    STA $7F0DF0, X
    LDA #$*unk36_list_108000
    STA $7F0E08, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0D30, X

  code_00C0C3:
    LDA $01, S
    STA $7F0E20, X
    LDA #$0000
    STA $7F0D48, X
    STA $7F0DD8, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C0E7
    LDA $04
    ASL 
    ASL 
    ASL 
    ASL 
    STA $7F0DD8, X

  loc_00C0E7:
    JSL $@chunk_08D15C.code_08E757
    JSL $@chunk_08D15C.code_08E805
    LDA $2C
    STA $28
    TXA 
    PLX 
    INC 
    STA $7F0020, X
    PLA 
    PLA 
    RTL 
}

code_00C0FD {
    TYX 
    PHX 
    LDA $7F2002, X
    PHA 
    JSL $@chunk_048000.code_04FDDD
    PLA 
    BNE loc_00C10E
    LDA #$&unk36_list_108000

  loc_00C10E:
    STA $7F0DF0, X
    LDA #$*unk36_list_108000
    STA $7F0E08, X
    LDA [$2C]
    STA $7F0D30, X
    INC $2C
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0D60, X
    JMP $&code_00C0C3
}

code_00C12F {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
}

code_00C138 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0000, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0002, X
    STZ $1C
    STZ $1E
    LDA #$4000
    TSB $08
    LDA #$2000
    TRB $06
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00C170 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
}

code_00C179 {
    PHY 
    LDX $0EF6
    JSR $&code_00E55E
    TYX 
    LDA #$&actor_04B763.loc_04B7C3
    STA $0028, X
    LDA #$*actor_04B763.loc_04B7C3
    STA $002A, X
    LDA $01, S
    STA $7F0022, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0022, X
    PLX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0000, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0002, X
    LDA #$4000
    TSB $08
    LDA #$2000
    TRB $06
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00C1D1 {
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
}

code_00C1DA {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAX 
    LDA $@actor_04B837.word_04B879, X
    CLC 
    ADC #$&rawbitmap_128FAE
    PLX 
    STA $7F002E, X
    LDA #$*rawbitmap_128FAE
    STA $7F0030, X
    LDA #$4800
    STA $7F0000, X
    LDA #$007E
    STA $7F0002, X
    STZ $1C
    STZ $1E
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00C21F {
    TYX 
    JSL $@chunk_048000.code_04FC71
    BCC loc_00C22F
    STZ $1C
    STZ $1E
    LDA $2C
    STA $02, S
    RTI 

  loc_00C22F:
    PLA 
    PLA 
    RTL 
}

code_00C232 {
    TYX 

  loc_00C233:
    JSL $@chunk_048000.code_04FC71
    BCC loc_00C246
    DEC $12
    BNE loc_00C233
    STZ $1C
    STZ $1E
    LDA $2C
    STA $02, S
    RTI 

  loc_00C246:
    PLA 
    PLA 
    RTL 
}

code_00C249 {
    TYX 
    JSL $@chunk_048000.code_04FC71
    BCC loc_00C25E
    STZ $1C
    STZ $1E
    LDA #$0800
    TRB $08
    LDA $2C
    STA $02, S
    RTI 

  loc_00C25E:
    PLA 
    PLA 
    RTL 
}

code_00C261 {
    TYX 

  loc_00C262:
    JSL $@chunk_048000.code_04FC71
    BCC loc_00C277
    LDA $06
    BIT #$4000
    BEQ loc_00C262
    STZ $1C
    STZ $1E
    JSL $@chunk_048000.code_04FD4E

  loc_00C277:
    PLA 
    PLA 
    RTL 
}

code_00C27A {
    TYX 
    DEC $0E24
    BMI loc_00C28A
    BEQ loc_00C284
    DEC $10

  loc_00C284:
    JSL $@chunk_048000.code_04FC71
    BCC loc_00C293

  loc_00C28A:
    STZ $1C
    STZ $1E
    LDA $2C
    STA $02, S
    RTI 

  loc_00C293:
    LDA $0E24
    BNE loc_00C29E
    LDA $0E
    INC 
    STA $0E24

  loc_00C29E:
    STZ $0E
    PLA 
    PLA 
    RTL 
}

code_00C2A3 {
    TYX 
    JSR $&code_00E616
    BCS loc_00C2AE
    LDA $2C
    STA $02, S
    RTI 

  loc_00C2AE:
    PLA 
    PLA 
    RTL 
}

code_00C2B1 {
    TYX 
    PHB 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C2C2
    AND #$FFFE
    BRA loc_00C2C7

  loc_00C2C2:
    LDA $04
    ORA #$0010

  loc_00C2C7:
    ASL 
    ASL 
    ASL 
    ASL 
    PHA 
    CLC 
    ADC #$0A00
    TAX 
    PLA 
    CLC 
    ADC #$3800
    TAY 
    LDA #$001F
    MVN #$7E, #$7F
    PLX 
    PLB 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C2E4 {
    TYX 
    JSL $@chunk_08D15C.code_08E665
    JSL $@chunk_08D15C.code_08E59D
    BCC loc_00C302
    STZ $1C
    STZ $1E
    LDA #$2000
    TSB $06
    LDA #$4000
    TRB $08
    LDA $2C
    STA $02, S
    RTI 

  loc_00C302:
    PLA 
    PLA 
    RTL 
}

code_00C305 {
    TYX 
    JSL $@chunk_08D15C.code_08E665

  loc_00C30A:
    JSL $@chunk_08D15C.code_08E59D
    BCC loc_00C327
    DEC $12
    BNE loc_00C30A
    STZ $1C
    STZ $1E
    LDA #$2000
    TSB $06
    LDA #$4000
    TRB $08
    LDA $2C
    STA $02, S
    RTI 

  loc_00C327:
    PLA 
    PLA 
    RTL 
}

code_00C32A {
    TYX 
    JSL $@chunk_08D15C.code_08E69B
    BCC loc_00C336
    LDA $2C
    STA $02, S
    RTI 

  loc_00C336:
    PLA 
    PLA 
    RTL 
}

code_00C339 {
    TYX 

  loc_00C33A:
    JSL $@chunk_08D15C.code_08E69B
    BCC loc_00C349
    DEC $12
    BNE loc_00C33A
    LDA $2C
    STA $02, S
    RTI 

  loc_00C349:
    PLA 
    PLA 
    RTL 
}

code_00C34C {
    TYX 
    PHX 
    PHD 
    JSL $@chunk_048000.code_0481EE
    LDX $0EF4
    TYA 
    TCD 
    STX $26
    STA $0024, X
    STZ $24
    STA $0EF4
    LDA $03, S
    TAX 
    JSR $&code_00E587
    PLD 
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    ORA #$2000
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C396 {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C3BC {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C3EB {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $000A, X
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C415
    EOR #$FFFF
    INC 

  loc_00C415:
    CLC 
    ADC $0000, X
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $0002, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C436 {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $000A, X
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C460
    EOR #$FFFF
    INC 

  loc_00C460:
    CLC 
    ADC $0000, X
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $0002, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C48A {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0002, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C4C2 {
    TYX 
    PHX 
    JSR $&code_00E535
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0002, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C503 {
    TYX 
    PHX 
    PHD 
    JSL $@chunk_048000.code_0481EE
    LDX $0EF6
    TYA 
    TCD 
    STX $24
    STA $0026, X
    STZ $26
    STA $0EF6
    LDA $03, S
    TAX 
    JSR $&code_00E587
    PLD 
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C54A {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C570 {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0022, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C59F {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C5CE {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $000A, X
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C5F8
    EOR #$FFFF
    INC 

  loc_00C5F8:
    CLC 
    ADC $0000, X
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $0002, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C619 {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $000A, X
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C643
    EOR #$FFFF
    INC 

  loc_00C643:
    CLC 
    ADC $0000, X
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $0002, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C66D {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0002, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C6A5 {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0002, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0006, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C6E6 {
    TYX 
    PHX 
    JSR $&code_00E55E
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0028, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $002A, X
    LDA $000A, X
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C710
    EOR #$FFFF
    INC 

  loc_00C710:
    CLC 
    ADC $0000, X
    STA $0000, X
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $0002, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0022, X
    LDA $01, S
    STA $7F0022, X
    TXY 
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00C73A {
    TYX 
    JSL $@chunk_048000.code_04FD4E
    LDA $2C
    STA $02, S
    RTI 
}

code_00C744 {
    TYX 
    JSL $@chunk_048000.code_04FD85
    LDA $2C
    STA $02, S
    RTI 
}

code_00C74E {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1C
    LDA $2C
    STA $02, S
    RTI 
}

code_00C762 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1E
    LDA $2C
    STA $02, S
    RTI 
}

code_00C776 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1C
    LDA [$2C]
    INC $2C
    AND #$00FF
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1E
    LDA $2C
    STA $02, S
    RTI 
}

code_00C798 {
    TYX 
    LDA $0A
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C7A9
    EOR #$FFFF
    INC 

  loc_00C7A9:
    CLC 
    ADC $00
    STA $00
    LDA $2C
    STA $02, S
    RTI 
}

code_00C7B3 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $02
    STA $02
    LDA $2C
    STA $02, S
    RTI 
}

code_00C7C4 {
    TYX 
    LDA $0A
    ASL 
    ASL 
    LDA [$2C]
    INC $2C
    INC $2C
    BCC loc_00C7D5
    EOR #$FFFF
    INC 

  loc_00C7D5:
    CLC 
    ADC $00
    STA $00
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $02
    STA $02
    LDA $2C
    STA $02, S
    RTI 
}

code_00C7EA {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSR $&code_00DF84
    LDA $2C
    STA $02, S
    RTI 
}

code_00C803 {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSR $&code_00E045
    LDA $2C
    STA $02, S
    RTI 
}

code_00C81C {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSR $&code_00DDF4
    LDA $2C
    STA $02, S
    RTI 
}

code_00C835 {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSR $&code_00DEB5
    LDA $2C
    STA $02, S
    RTI 
}

code_00C84E {
    TYX 
    LDA $30
    CMP #$000F
    BEQ loc_00C8C6
    STZ $0006
    STZ $0004
    LDA #$0009
    STA $0BAE
    STA $7F101A, X
    LDA $0560
    BIT #$8000
    BEQ loc_00C87E
    LDA #$000B
    STA $0BAE
    STA $7F101A, X
    LDA #$0018
    STA $0004

  loc_00C87E:
    JSR $&code_00E4E1
    JSR $&code_00E3BA
    STA $1E
    STZ $10
    BCS loc_00C8C6
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C8BD
    LDA $30
    CMP #$0002
    BNE loc_00C8BD
    LDA $09F8
    LSR 
    LSR 
    AND #$003F
    BEQ loc_00C8A8
    STA $7F000C, X

  loc_00C8A8:
    LDA $09FE
    STA $1C
    LDA $0A00
    BEQ loc_00C8BD
    STA $1E
    LDA $09FC
    XBA 
    AND #$00FF
    STA $12

  loc_00C8BD:
    INC $2C
    INC $2C
    LDA $2C
    STA $02, S
    RTI 

  loc_00C8C6:
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00C8CD {
    TYX 
    LDA $30
    CMP #$000F
    BEQ loc_00C945
    STZ $0006
    STZ $0004
    LDA #$0009
    STA $0BAE
    STA $7F101A, X
    LDA $0560
    BIT #$8000
    BEQ loc_00C8FD
    LDA #$000B
    STA $0BAE
    STA $7F101A, X
    LDA #$0018
    STA $0004

  loc_00C8FD:
    JSR $&code_00E4E1
    JSR $&code_00E3BA
    STA $1C
    STZ $10
    BCS loc_00C945
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C93C
    LDA $30
    CMP #$0002
    BNE loc_00C93C
    LDA $09F8
    LSR 
    LSR 
    AND #$003F
    BEQ loc_00C927
    STA $7F000C, X

  loc_00C927:
    LDA $0A00
    STA $1E
    LDA $09FE
    BEQ loc_00C93C
    STA $1C
    LDA $09FA
    XBA 
    AND #$00FF
    STA $12

  loc_00C93C:
    INC $2C
    INC $2C
    LDA $2C
    STA $02, S
    RTI 

  loc_00C945:
    INC $2C
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00C94C {
    TYX 
    STZ $0004
    STZ $0006
    LDA #$0009
    STA $0BAE
    STA $7F101A, X
    LDY $04
    LDA $0A10, Y
    AND #$FFC3
    STA $0A10, Y
    JSR $&code_00E420
    STZ $10
    STZ $1C
    STZ $1E
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00C9BC
    LDA $30
    CMP #$0002
    BNE loc_00C9BC
    LDA $09FE
    STA $1C
    LDA $0A00
    STA $1E
    LDA $09F8
    LSR 
    LSR 
    AND #$003F
    BNE loc_00C9B8
    LDA $09FA
    ORA $09FC
    BEQ loc_00C9BC
    AND #$00FF
    TAY 
    LDA $09FA
    ORA $09FC
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CPY #$0003
    BCS loc_00C9B4
    ASL 

  loc_00C9B4:
    STA $12
    BRA loc_00C9BC

  loc_00C9B8:
    STA $7F000C, X

  loc_00C9BC:
    LDA $2C
    STA $02, S
    RTI 
}

code_00C9C1 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $02
    SEC 
    SBC #$0010
    DEC 
    CMP $0862
    BMI loc_00C9DD
    JMP $&code_009F00

  loc_00C9DD:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00C9E2 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CLC 
    ADC $02
    INC 
    CMP $0866
    BCS loc_00C9F6
    JMP $&code_009F00

  loc_00C9F6:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00C9FB {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $00
    SEC 
    SBC #$0008
    DEC 
    CMP $0860
    BMI loc_00CA17
    JMP $&code_009F00

  loc_00CA17:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00CA1C {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CLC 
    ADC $00
    CLC 
    ADC #$0008
    INC 
    CMP $0864
    BCS loc_00CA34
    JMP $&code_009F00

  loc_00CA34:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00CA39 {
    TYX 
    LDA $0A
    AND #$CFFF
    PHA 
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    ORA $01, S
    STA $0A
    PLA 
    LDA $2C
    STA $02, S
    RTI 
}

code_00CA52 {
    TYX 
    LDA $0A
    AND #$F1FF
    PHA 
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    ORA $01, S
    STA $0A
    PLA 
    LDA $2C
    STA $02, S
    RTI 
}

code_00CA6B {
    TYX 
    LDA $0A
    AND #$FEFF
    PHA 
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    ORA $01, S
    STA $0A
    PLA 
    LDA $2C
    STA $02, S
    RTI 
}

code_00CA84 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0000, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0002, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00CAB6
    LDA #$0000
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $0E
    JSL $@chunk_048000.code_04FCE6

  loc_00CAB6:
    LDA $2C
    STA $02, S
    RTI 
}

code_00CABB {
    TYX 
    LDA #$8000
    TSB $08
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F002E, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0030, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00CADB {
    TYX 
    PHX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $09BE
    BEQ loc_00CB2B
    STA $09BE
    DEC 
    ASL 
    ASL 
    ASL 
    PHA 
    XBA 
    ASL 
    PHP 
    LSR 
    CLC 
    ADC #$&rawbitmap_158000
    STA $7F002E, X
    LDA #$0000
    PLP 
    ADC #$*rawbitmap_158000
    STA $7F0030, X
    JSL $@chunk_08D15C.code_08E62D
    SEP #$20
    LDA #$^palettes_026BE8
    STA $0527
    LDA #$7E
    STA $0526
    REP #$20
    PLA 
    ASL 
    ASL 
    CLC 
    ADC #$&palettes_026BE8
    TAX 
    LDY #$38E0
    LDA #$001F
    JSR $0524

  loc_00CB2B:
    LDA $2C
    STA $28
    LDA #$2000
    TSB $06
    PLX 
    PLA 
    PLA 
    RTL 
}

code_00CB38 {
    TYX 
    LDA $2E
    STA $2A
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00CB44 {
    TYX 
    LDA $2E
    STA $2A
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CB50 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $2A
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0E
    PLA 
    PLA 
    RTL 
}

code_00CB6D {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $2A
    STZ $0E
    PLA 
    PLA 
    RTL 
}

code_00CB84 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $2A
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 
}

code_00CB9D {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0E
    LDA $2E
    STA $2A
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CBB1 {
    TYX 
    LDA $0BC0
    BNE loc_00CBE3
    LDA [$2C]
    INC $2C
    AND #$00FF
    ORA #$8000
    STA $0BC0
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC2
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC4
    STZ $0BC6
    STZ $0BC8
    LDA $2C
    STA $02, S
    RTI 

  loc_00CBE3:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CBEC {
    TYX 
    LDA $0BC0
    BNE loc_00CC28
    LDA [$2C]
    INC $2C
    AND #$00FF
    ORA #$8000
    STA $0BC0
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC2
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC4
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $0BC6
    STZ $0BC8
    LDA $2C
    STA $02, S
    RTI 

  loc_00CC28:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CC31 {
    TYX 
    LDA $0BC0
    BNE loc_00CC6D
    LDA [$2C]
    INC $2C
    AND #$00FF
    ORA #$8000
    STA $0BC0
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC2
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $0BC4
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $0BC8
    STZ $0BC6
    LDA $2C
    STA $02, S
    RTI 

  loc_00CC6D:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CC76 {
    TYX 
    LDA $0BC0
    BNE loc_00CC81
    LDA $2C
    STA $02, S
    RTI 

  loc_00CC81:
    LDA $2C
    DEC 
    DEC 
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00CC8A {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0000, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0002, X
    LDA #$0100
    TRB $0A
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00CCB9 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $12
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0000, X
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F0002, X
    LDA #$0100
    TRB $0A
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00CCF1 {
    TYX 
    LDA #$0000
    STA $7F002C, X
    LDA $2C
    DEC 
    DEC 
    STA $28
    STA $7F200E, X
    LDA $2A
    STA $7F2010, X
    LDA $05D8
    BNE loc_00CD26
    LDA $7F100C, X
    BEQ loc_00CD3F
    LDA #$0001
    TRB $06
    LDA $05CA
    AND #$00FF
    CMP $04
    BNE loc_00CD26
    STZ $05CC

  loc_00CD26:
    LDY #$0002
    LDA $0A
    BIT #$4000
    BNE loc_00CD31
    INY 

  loc_00CD31:
    TYA 
    STA $7F000C, X
    STZ $10
    LDA $2C
    STA $28
    STA $02, S
    RTI 

  loc_00CD3F:
    JSL $@chunk_038000.code_03CD92
    BCS loc_00CD26
    LDA #$4000
    TSB $05CC
    LDA #$0000
    STA $7F0028, X
    LDA #$0018
    TRB $06
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    JSR $&code_00CDFB
    LDA $2C
    CLC 
    ADC #$0004
    STA $02, S
    RTI 
}

code_00CD6F {
    TYX 
    LDA #$0000
    STA $7F002C, X
    LDA $2C
    DEC 
    DEC 
    STA $28
    STA $7F200E, X

  code_00CD81:
    LDA $2A
    STA $7F2010, X
    LDA $05D8
    BNE loc_00CDA4
    LDA $7F100C, X
    BEQ loc_00CDC2
    LDA #$0001
    TRB $06
    LDA $05CA
    AND #$00FF
    CMP $04
    BNE loc_00CDA4
    STZ $05CE

  loc_00CDA4:
    LDA #$0000
    CLC 
    ADC $7F002C, X
    STA $7F000C, X
    STZ $10
    LDA $7F100C, X
    DEC 
    STA $7F100C, X
    LDA $2C
    STA $28
    STA $02, S
    RTI 

  loc_00CDC2:
    LDA $7F100C, X
    INC 
    STA $7F100C, X
    JSL $@chunk_038000.code_03CD92
    BCS loc_00CDA4
    LDA #$4000
    TSB $05CE
    LDA #$0000
    STA $7F0028, X
    LDA #$0018
    TRB $06
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    JSR $&code_00CDFB
    LDA $2C
    CLC 
    ADC #$0004
    STA $02, S
    RTI 
}

code_00CDFB {
    LDY $04
    LDA $0A10, Y
    AND #$01FF
    STA $0A10, Y
    LDA $0A24, Y
    AND #$1C00
    BEQ loc_00CE1A
    SEC 
    SBC #$0400
    STA $0A24, Y
    BIT #$1C00
    BNE loc_00CE20

  loc_00CE1A:
    LDA #$FFFF
    STA $0ADA, Y

  loc_00CE20:
    LDA $0A10, Y
    BIT #$0141
    BNE loc_00CE29
    RTS 

  loc_00CE29:
    LDA #$2000
    TSB $0EE2
    LDA $0A10, Y
    BIT #$0100
    BEQ loc_00CE54
    LDA $0A24, Y
    BIT #$0380
    BEQ loc_00CE4B
    SEC 
    SBC #$0080
    STA $0A24, Y
    BIT #$0380
    BNE loc_00CE54

  loc_00CE4B:
    LDA $0A10, Y
    AND #$FEFF
    STA $0A10, Y

  loc_00CE54:
    LDA $0A10, Y
    BIT #$0040
    BEQ loc_00CE85
    LDA #$0004
    STA $0ADA, Y
    LDA $0A24, Y
    BIT #$000E
    BEQ loc_00CE76
    SEC 
    SBC #$0002
    STA $0A24, Y
    BIT #$000E
    BNE loc_00CE85

  loc_00CE76:
    LDA $0A10, Y
    AND #$FFBF
    STA $0A10, Y
    LDA #$FFFF
    STA $0ADA, Y

  loc_00CE85:
    LDA $0A10, Y
    BIT #$0001
    BEQ loc_00CEA1
    LDA $0A24, Y
    BIT #$0070
    BEQ loc_00CEA1
    SEC 
    SBC #$0010
    STA $0A24, Y
    BIT #$0070
    BNE loc_00CEBD

  loc_00CEA1:
    LDA $0A10, Y
    AND #$FFFE
    STA $0A10, Y
    LDA $0006, X
    BIT #$0400
    BNE loc_00CEB3
    RTS 

  loc_00CEB3:
    LDA $0A10, Y
    AND #$0003
    STA $06EE, Y
    RTS 

  loc_00CEBD:
    LDA $0008, X
    BIT #$0004
    BEQ loc_00CEC6
    RTS 

  loc_00CEC6:
    PLA 
    LDA #$&chunk_038000.code_03B8E1
    STA $02, S
    LDA #$*chunk_038000.code_03B8E1
    SEP #$20
    STA $04, S
    REP #$20
    RTI 
}

code_00CED6 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F002C, X
    LDA $2C
    DEC 
    DEC 
    DEC 
    STA $28
    STA $7F200E, X
    JMP $&code_00CD81
}

code_00CEF0 {
    TYX 
    PHX 
    LDA $0B12
    BPL loc_00CEFA
    JMP $&code_00CF7E

  loc_00CEFA:
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00CF0C
    TYA 
    CLC 
    ADC #$0006
    TAY 

  loc_00CF0C:
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    LSR 
    BCC loc_00CF1A
    LDY $22

  loc_00CF1A:
    LDX $0A02, Y
    BEQ loc_00CF33
    LDA [$2C]
    INC $2C
    INC $2C
    CLC 
    ADC $0002, X
    STA $36
    LDA $0000, X
    STA $34
    PLX 
    BRA loc_00CF6A

  loc_00CF33:
    PLX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $36
    TYA 
    CMP #$0006
    BCS loc_00CF46
    CLC 
    ADC #$0006

  loc_00CF46:
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0816
    CLC 
    ADC $36
    STA $36
    LDA $0A
    BIT #$4000
    PHP 
    LDA $0812
    CLC 
    ADC #$0020
    PLP 
    BNE loc_00CF68
    CLC 
    ADC #$00C0

  loc_00CF68:
    STA $34

  loc_00CF6A:
    LDA $30
    BIT #$0002
    BEQ loc_00CF79
    LDA $34
    STA $00
    LDA $36
    STA $02

  loc_00CF79:
    LDA $2C
    STA $02, S
    RTI 
}

code_00CF7E {
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00CF90
    TYA 
    CLC 
    ADC #$0006
    TAY 

  loc_00CF90:
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    LSR 
    BCC loc_00CF9E
    LDY $22

  loc_00CF9E:
    LDA [$2C]
    INC $2C
    INC $2C
    TYA 
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0816
    STA $36
    JSL $@chunk_048000.code_04812A
    AND #$00C0
    CLC 
    ADC $0812
    CLC 
    ADC #$0020
    STA $34
    STZ $30
    CMP $00
    LDA #$0000
    ADC $30
    STA $30
    LDA $0A
    ASL 
    ASL 
    LDA #$0000
    ADC $30
    EOR #$0001
    BEQ loc_00CFE1
    LDA $0A
    EOR #$4000
    STA $0A

  loc_00CFE1:
    LDA $30
    BIT #$0002
    BEQ loc_00CFF0
    LDA $34
    STA $00
    LDA $36
    STA $02

  loc_00CFF0:
    PLX 
    LDA $2C
    STA $02, S
    RTI 
}

code_00CFF6 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDY #$0000
    LDA $34
    SEC 
    SBC $00
    BPL loc_00D015
    LDY #$4000
    EOR #$FFFF
    INC 

  loc_00D015:
    STA $34
    TYA 
    STA $32
    LDY #$0000
    LDA $36
    SEC 
    SBC $02
    BPL loc_00D02B
    LDY #$8000
    EOR #$FFFF
    INC 

  loc_00D02B:
    STA $36
    CMP $34
    BCS loc_00D033
    LDA $34

  loc_00D033:
    PHA 
    TYA 
    ORA $32
    STA $32
    LDA #$0000
    STA $7F0036, X
    PLA 

  loc_00D041:
    BIT #$FF00
    BEQ loc_00D058
    LSR 
    PHA 
    LSR $34
    LSR $36
    LDA $7F0036, X
    INC 
    STA $7F0036, X
    PLA 
    BRA loc_00D041

  loc_00D058:
    STA $WRDIVL
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    STA $WRDIVB
    REP #$20
    LDA [$2C]
    INC $2C
    AND #$00FF
    XBA 
    STA $7F0034, X
    LDA $RDDIVL
    INC 
    ORA $32
    STA $32
    LDA #$0000
    STA $1C
    STA $1E
    STA $30
    STA $7F0032, X
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00D091 {
    TYX 

  code_00D092:
    LDA $32
    AND #$3FFF
    CMP $30
    BNE loc_00D09E
    JMP $&code_00D135

  loc_00D09E:
    SEP #$20
    LDA $30
    STA $WRMPYA
    LDA $36
    JSR $&code_00D155
    SBC $7F0033, X
    BEQ loc_00D0D4
    PHA 
    LDA $32
    ASL 
    PLA 
    BCC loc_00D0BB
    EOR #$FFFF
    INC 

  loc_00D0BB:
    AND #$00FF
    BIT #$0080
    BEQ loc_00D0C6
    ORA #$FF00

  loc_00D0C6:
    CLC 
    ADC $02
    STA $02
    SEP #$20
    LDA $0000
    STA $7F0033, X

  loc_00D0D4:
    SEP #$20
    LDA $34
    JSR $&code_00D155
    SBC $7F0032, X
    BEQ loc_00D106
    PHA 
    LDA $32
    ASL 
    ASL 
    PLA 
    BCC loc_00D0ED
    EOR #$FFFF
    INC 

  loc_00D0ED:
    AND #$00FF
    BIT #$0080
    BEQ loc_00D0F8
    ORA #$FF00

  loc_00D0F8:
    CLC 
    ADC $00
    STA $00
    SEP #$20
    LDA $0000
    STA $7F0032, X

  loc_00D106:
    SEP #$20
    LDA $7F0035, X
    BMI loc_00D115
    DEC 
    BEQ code_00D135
    STA $7F0035, X

  loc_00D115:
    LDA $7F0034, X
    DEC 
    BPL loc_00D128
    REP #$20

  loc_00D11E:
    JSL $@chunk_048000.code_04FC71
    BCS loc_00D11E
    SEP #$20
    LDA $0E

  loc_00D128:
    STA $7F0034, X
    REP #$20
    STZ $0E
    INC $30
    PLA 
    PLA 
    RTL 
}

code_00D135 {
    REP #$20
    LDA $7F0036, X
    BEQ loc_00D14E
    DEC 
    STA $7F0036, X
    LDA #$0000
    STA $7F0032, X
    STA $30
    JMP $&code_00D092

  loc_00D14E:
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00D155 {
    STA $WRMPYB
    LDA $32
    DEC 
    NOP 
    LDY $RDMPYL
    STY $WRDIVL
    STA $WRDIVB
    BEQ loc_00D175
    NOP 
    NOP 
    NOP 
    NOP 
    REP #$20
    SEC 
    LDA $RDDIVL
    STA $0000
    RTS 

  loc_00D175:
    REP #$20
    SEC 
    LDA #$0000
    STA $0000
    RTS 
}

code_00D17F {
    TYX 
    LDA $0A
    EOR #$4000
    STA $0A
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $10
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 
}

code_00D196 {
    TYX 
    LDA $0A
    EOR #$8000
    STA $0A
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $10
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 
}

code_00D1AD {
    TYX 
    LDA #$4000
    TRB $0A
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $10
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 
}

code_00D1C2 {
    TYX 
    LDA #$4000
    TSB $0A
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $10
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 
}

code_00D1D7 {
    TYX 
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00D1EB
    LDA $0A08, Y
    BEQ loc_00D21A
    BRA loc_00D202

  loc_00D1EB:
    LDA $0A02, Y
    BNE loc_00D202
    LDY #$0000
    LDA $0A02, Y
    BNE loc_00D202
    LDA $0A04, Y
    BNE loc_00D202
    LDA $0A06, Y
    BEQ loc_00D21A

  loc_00D202:
    TAY 
    LDA $0000, Y
    CMP $00
    BEQ loc_00D229
    BCS loc_00D213
    LDA $0A
    ORA #$4000
    BRA loc_00D218

  loc_00D213:
    LDA $0A
    AND #$BFFF

  loc_00D218:
    STA $0A

  loc_00D21A:
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $10
    STZ $0E
    LDA $2C
    STA $02, S
    RTI 

  loc_00D229:
    LDA $00
    AND #$00FF
    CMP #$0021
    BCC loc_00D238
    CMP #$00E0
    BCC loc_00D21A

  loc_00D238:
    LDA $0A
    EOR #$4000
    STA $0A
    BRA loc_00D21A
}

code_00D241 {
    TYX 
    PHX 
    LDA $00
    CLC 
    ADC $7F000E, X
    STA $30
    CLC 
    ADC $7F0016, X
    STA $32
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00D266
    LDX $0A08, Y
    BEQ loc_00D2AF
    BRA loc_00D26B

  loc_00D266:
    LDX $0A02, Y
    BEQ loc_00D2AF

  loc_00D26B:
    LDY #$0004
    LDA $0000, X
    CMP $00
    BEQ loc_00D2A7
    BPL loc_00D294
    CLC 
    ADC $7F000E, X
    CLC 
    ADC $7F0016, X
    SEC 
    SBC $30
    SEC 
    SBC #$0010
    EOR #$FFFF
    CMP [$2C]
    BCC loc_00D2A7
    LDY #$0002
    BRA loc_00D2A7

  loc_00D294:
    CLC 
    ADC $7F000E, X
    SEC 
    SBC $32
    CLC 
    ADC #$0010
    CMP [$2C]
    BCC loc_00D2A7
    LDY #$0006

  loc_00D2A7:
    STX $30
    PLX 
    LDA [$2C], Y
    STA $02, S
    RTI 

  loc_00D2AF:
    PLX 
    LDA $2C
    CLC 
    ADC #$0008
    STA $02, S
    RTI 
}

code_00D2B9 {
    TYX 
    LDA $7F0008, X
    STA $30
    JSR $&code_00D31C
    BCC loc_00D306
    LDA $30
    BEQ loc_00D2D2
    DEC 
    DEC 
    STA $30
    JSR $&code_00D31C
    BCC loc_00D30C

  loc_00D2D2:
    LDA $7F0008, X
    CMP #$0004
    BEQ loc_00D2F6
    INC 
    INC 
    STA $30
    JSR $&code_00D31C
    BCC loc_00D312
    LDA $7F0008, X
    BNE loc_00D2FD
    LDA #$0004
    STA $30
    JSR $&code_00D31C
    BCC loc_00D312
    BRA loc_00D2FD

  loc_00D2F6:
    STZ $30
    JSR $&code_00D31C
    BCC loc_00D30C

  loc_00D2FD:
    LDA $2C
    CLC 
    ADC #$0006
    STA $02, S
    RTI 

  loc_00D306:
    PHY 
    LDY #$0002
    BRA loc_00D316

  loc_00D30C:
    PHY 
    LDY #$0000
    BRA loc_00D316

  loc_00D312:
    PHY 
    LDY #$0004

  loc_00D316:
    LDA [$2C], Y
    PLY 
    STA $02, S
    RTI 
}

code_00D31C {
    PHX 
    LDY #$0000
    BRA loc_00D329

  loc_00D322:
    INY 
    INY 
    CPY #$0006
    BCS loc_00D342

  loc_00D329:
    LDX $0A02, Y
    BEQ loc_00D322
    LDA $0006, X
    BIT #$0080
    BNE loc_00D322
    LDA $7F0008, X
    CMP $30
    BNE loc_00D322
    CLC 
    TXY 
    PLX 
    RTS 

  loc_00D342:
    PLX 
    RTS 
}

code_00D344 {
    TYX 
    LDA $7F0008, X
    BEQ loc_00D354
    DEC 
    DEC 
    STA $30
    JSR $&code_00D37F
    BCS loc_00D35B

  loc_00D354:
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  loc_00D35B:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00D360 {
    TYX 
    LDA $7F0008, X
    CMP #$0004
    BEQ loc_00D373
    INC 
    INC 
    STA $30
    JSR $&code_00D37F
    BCS loc_00D37A

  loc_00D373:
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  loc_00D37A:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00D37F {
    PHX 
    LDY #$0006
    BRA loc_00D38C

  loc_00D385:
    INY 
    INY 
    CPY #$000C
    BCS loc_00D3A2

  loc_00D38C:
    LDA $0A02, Y
    BEQ loc_00D385
    CMP $01, S
    BEQ loc_00D385
    TAX 
    LDA $7F0008, X
    CMP $30
    BNE loc_00D385
    TXY 
    CLC 
    PLX 
    RTS 

  loc_00D3A2:
    PLX 
    RTS 
}

code_00D3A4 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    SEP #$20
    CMP $7F0006, X
    BEQ loc_00D3BD
    REP #$20
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  loc_00D3BD:
    REP #$20
    LDA [$2C]
    INC $2C
    INC $2C
    STA $02, S
    RTI 
}

code_00D3C8 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F100C, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $28
    LDA #$0002
    STA $0E
    PLA 
    PLA 
    RTL 
}

code_00D3E4 {
    TYX 
    PHX 
    LDA $0A
    BIT #$4000
    PHP 
    LDA $00
    CLC 
    ADC $7F000E, X
    PLP 
    BNE loc_00D3FB
    CLC 
    ADC $7F0016, X

  loc_00D3FB:
    STA $34
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00D410
    LDX $0A08, Y
    BEQ loc_00D46A
    BRA loc_00D415

  loc_00D410:
    LDX $0A02, Y
    BEQ loc_00D46A

  loc_00D415:
    LDA $0006, X
    BIT #$0080
    BNE loc_00D46A
    LDY #$0002
    LDA $0A
    BIT #$4000
    BNE loc_00D445

  code_00D427:
    LDA $0000, X
    CLC 
    ADC $7F000E, X
    SEC 
    SBC $34
    CLC 
    ADC #$0010
    BEQ loc_00D464
    BMI loc_00D46A
    DEC 
    CMP [$2C]
    BCS loc_00D46A
    PLX 
    LDA [$2C], Y
    STA $02, S
    RTI 

  loc_00D445:
    LDA $0000, X
    CLC 
    ADC $7F000E, X
    CLC 
    ADC $7F0016, X
    SEC 
    SBC $34
    SEC 
    SBC #$0010
    BEQ loc_00D464
    BPL loc_00D46A
    EOR #$FFFF
    CMP [$2C]
    BCS loc_00D46A

  loc_00D464:
    PLX 
    LDA [$2C], Y
    STA $02, S
    RTI 

  loc_00D46A:
    PLX 
    LDA $2C
    CLC 
    ADC #$0004
    STA $02, S
    RTI 
}

code_00D474 {
    TYX 
    PHX 
    LDA $0A
    BIT #$4000
    PHP 
    LDA $00
    CLC 
    ADC $7F000E, X
    PLP 
    BEQ loc_00D48B
    CLC 
    ADC $7F0016, X

  loc_00D48B:
    STA $34
    LDA $7F0008, X
    TAY 
    LDA $06
    BIT #$0400
    BEQ loc_00D4A0
    LDX $0A08, Y
    BEQ loc_00D46A
    BRA loc_00D4A5

  loc_00D4A0:
    LDX $0A02, Y
    BEQ loc_00D46A

  loc_00D4A5:
    LDA $0006, X
    BIT #$0080
    BNE loc_00D46A
    LDY #$0002
    LDA $0A
    BIT #$4000
    BEQ loc_00D445
    JMP $&code_00D427
}

code_00D4BA {
    TYX 
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LDA [$2C]
    INC $2C
    AND #$00FF
    BNE loc_00D520
    LDA $0A
    BIT #$4000
    BNE loc_00D4E2
    JSR $&code_00DEB5
    BCS loc_00D515
    BRA loc_00D4E7

  loc_00D4E2:
    JSR $&code_00DDF4
    BCS loc_00D515

  loc_00D4E7:
    LDY #$0000
    LDA $32
    BIT #$00F0
    BNE loc_00D50C
    AND #$000F
    INY 
    CMP #$000F
    BEQ loc_00D50C
    INY 
    CMP #$0006
    BEQ loc_00D50C
    INY 
    CMP #$0007
    BEQ loc_00D50C
    INY 
    CMP #$000B
    BEQ loc_00D50C

  loc_00D50C:
    STY $30
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  loc_00D515:
    LDA [$2C]
    INC $2C
    INC $2C
    BEQ loc_00D4E7
    STA $02, S
    RTI 

  loc_00D520:
    STA $0010
    LDA $0A
    BIT #$4000
    BNE loc_00D531
    JSR $&code_00DD06
    BCS loc_00D515
    BRA loc_00D4E7

  loc_00D531:
    JSR $&code_00DC26
    BCS loc_00D515
    BRA loc_00D4E7
}

code_00D538 {
    TYX 
    LDA $2C
    DEC 
    DEC 
    STA $7F002A, X
    STZ $000A
    LDA $7F0028, X
    BNE loc_00D553
    LDA [$2C]
    AND #$00FF
    STA $7F0028, X

  loc_00D553:
    BIT #$0080
    BEQ loc_00D55B
    INC $000A

  loc_00D55B:
    INC $2C
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LDA $0A
    BIT #$4000
    BNE loc_00D585
    LDA $000A
    BNE loc_00D58A

  loc_00D579:
    JSR $&code_00DEB5
    BCS loc_00D5A7
    LDA #$0003
    STA $0C
    BRA loc_00D594

  loc_00D585:
    LDA $000A
    BNE loc_00D579

  loc_00D58A:
    JSR $&code_00DDF4
    BCS loc_00D5A7
    LDA #$0002
    STA $0C

  loc_00D594:
    JSR $&code_00E4E1
    JSR $&code_00E462
    STA $1C
    STZ $10
    BCS loc_00D5A7
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 

  loc_00D5A7:
    LDA #$0000
    STA $7F0028, X
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00D5B3 {
    TYX 
    SEP #$20
    LDA $7F0028, X
    BEQ loc_00D5D1
    ASL 
    DEC 
    DEC 
    BEQ loc_00D5D1
    ROR 
    STA $7F0028, X
    REP #$20
    LDA $7F002A, X
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00D5D1:
    STA $7F0028, X
    REP #$20
    LDA $2C
    STA $02, S
    RTI 
}

code_00D5DC {
    TYX 
    PHX 
    LDY #$0000
    LDA $06
    BIT #$0400
    BNE loc_00D5EB
    LDY #$0006

  loc_00D5EB:
    STY $0000
    TYA 
    CLC 
    ADC #$0006
    STA $0002
    JSL $@chunk_048000.code_04FE07
    LDA $7F0008, X
    BEQ loc_00D63B
    DEC 
    DEC 
    CLC 
    ADC $0000
    TAY 
    LDA $0A02, Y
    BEQ code_00D628

  code_00D60C:
    PHA 
    TAY 
    LDA $0008, Y
    BIT #$0002
    BNE loc_00D63A
    LDY $0000
    LDA $0004, X
    STA $0AF6, Y
    INY 
    INY 
    PLX 
    LDA $0004, X
    STA $0AF6, Y

  code_00D628:
    PLX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F2004, X
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00D63A:
    PLA 

  loc_00D63B:
    PLX 
    LDA $06
    BIT #$0400
    BEQ loc_00D64C
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20

  loc_00D64C:
    LDA [$2C]
    STA $02, S
    RTI 
}

code_00D651 {
    TYX 
    PHX 
    LDY #$0000
    LDA $06
    BIT #$0400
    BNE loc_00D660
    LDY #$0006

  loc_00D660:
    STY $0000
    TYA 
    CLC 
    ADC #$0006
    STA $0002
    JSL $@chunk_048000.code_04FE07
    LDA $7F0008, X
    STA $0004
    CMP #$0004
    BCS loc_00D63B
    INC 
    INC 
    CLC 
    ADC $0000
    TAY 
    LDA $0A02, Y
    BNE loc_00D68A
    JMP $&code_00D628

  loc_00D68A:
    JMP $&code_00D60C
}

code_00D68D {
    TYX 
    PHX 
    LDY #$0000
    LDA $06
    BIT #$0400
    BNE loc_00D69C
    LDY #$0006

  loc_00D69C:
    STY $0000
    TYA 
    CLC 
    ADC #$0006
    STA $0002
    LDA $0AF6, Y
    ORA $0AF8, Y
    BEQ loc_00D6B2
    JMP $&code_00D77A

  loc_00D6B2:
    LDA #$F000
    TSB $0EE2
    LDA $7F0008, X
    STA $0004
    BNE loc_00D6C4
    JMP $&code_00D772

  loc_00D6C4:
    DEC 
    DEC 
    PHA 
    CLC 
    ADC $0000
    TAY 
    LDA $0A02, Y
    BNE code_00D711
    LDA $00
    STA $34
    LDA $02
    SEC 
    SBC #$0020
    STA $36

  code_00D6DD:
    PEI ($34)
    PEI ($36)
    JSR $&code_00E1AD
    BCC loc_00D6E9
    JMP $&code_00D76B

  loc_00D6E9:
    JSR $&code_00E45F
    BCC loc_00D6F1
    JMP $&code_00D76B

  loc_00D6F1:
    PLA 
    STA $36
    PLA 
    STA $34
    PEI ($34)
    PEI ($36)
    JSR $&code_00E257
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E2D2
    PLA 
    STA $36
    PLA 
    STA $34
    BRA loc_00D71C

  code_00D711:
    TAX 
    LDA $0AC2, Y
    STA $34
    LDA $0ACE, Y
    STA $36

  loc_00D71C:
    PHY 
    LDX $0A02, Y
    LDA $0004
    CLC 
    ADC $0000
    TAY 
    TXA 
    STA $0A02, Y
    BEQ loc_00D73F
    LDA $0004
    STA $7F0008, X
    LDA $00
    STA $0000, X
    LDA $02
    STA $0002, X

  loc_00D73F:
    LDA $34
    STA $00
    LDA $36
    STA $02
    PLY 
    PLA 
    PLX 
    STA $7F0008, X
    TXA 
    STA $0A02, Y
    LDY $0000
    JSR $&code_00E375
    LDA $06
    BIT #$0400
    BNE loc_00D764
    LDA #$0008
    STA $0E

  loc_00D764:
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 
}

code_00D76B {
    PLA 
    STA $36
    PLA 
    STA $34
    PLA 
}

code_00D772 {
    PLX 
    LDA $7F2004, X
    STA $02, S
    RTI 
}

code_00D77A {
    PLX 
    PLA 
    PLA 
    RTL 
}

code_00D77E {
    TYX 
    PHX 
    LDY #$0000
    LDA $06
    BIT #$0400
    BNE loc_00D78D
    LDY #$0006

  loc_00D78D:
    STY $0000
    TYA 
    CLC 
    ADC #$0006
    STA $0002
    LDA $0AF6, Y
    ORA $0AF8, Y
    BEQ loc_00D7A3
    JMP $&code_00D77A

  loc_00D7A3:
    LDA #$F000
    TSB $0EE2
    LDA $7F0008, X
    STA $0004
    CMP #$0004
    BCC loc_00D7B8
    JMP $&code_00D772

  loc_00D7B8:
    INC 
    INC 
    PHA 
    CLC 
    ADC $0000
    TAY 
    LDA $0A02, Y
    BEQ loc_00D7C8
    JMP $&code_00D711

  loc_00D7C8:
    LDA $00
    STA $34
    LDA $02
    CLC 
    ADC #$0020
    STA $36
    JMP $&code_00D6DD
}

code_00D7D7 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    DEC 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $04
    TAY 
    PLA 
    LDA $06C5, Y
    AND #$00FF
    LDY #$0000
    CMP #$0004
    BCC loc_00D802
    INY 
    INY 
    CMP #$0007
    BCC loc_00D802
    INY 
    INY 

  loc_00D802:
    LDA [$2C], Y
    STA $02, S
    RTI 
}

code_00D807 {
    TYX 
    LDA $06
    AND #$0700
    ORA #$0021
    STA $06
    LDA #$2010
    STA $08
    PHX 
    LDA $7F0022, X
    TAX 
    LDA $05F8
    JSL $@chunk_08D15C.code_08F3EA
    PLX 
    JSL $@chunk_08D15C.code_08F34B
    LDA [$2C]
    INC $2C
    AND #$00FF
    TAY 
    LDA $0A
    BIT #$4000
    BNE loc_00D839
    INY 

  loc_00D839:
    TYA 
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00D85A
    LDA #$0010
    TRB $08

  loc_00D85A:
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00D861 {
    TYX 
    LDA $06
    AND #$0700
    ORA #$0021
    STA $06
    LDA #$2010
    STA $08
    PHX 
    LDA $7F0022, X
    TAX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSL $@chunk_08D15C.code_08F3EA
    PLX 
    JSL $@chunk_08D15C.code_08F34B
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $7F000C, X
    STZ $10
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSR $&code_00E398
    STA $1C
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00D8B0
    SEP #$20
    STA $0879
    REP #$20

  loc_00D8B0:
    LDA $2C
    STA $28
    STA $02, S
    RTI 
}

code_00D8B7 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    PHA 
    LDA $06
    AND #$0700
    ORA #$0001
    ORA $01, S
    STA $06
    PLA 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $08
    PHX 
    LDA $7F0022, X
    TAX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    JSL $@chunk_08D15C.code_08F3EA
    PLX 
    JSL $@chunk_08D15C.code_08F34B
    LDA $2C
    STA $02, S
    RTI 
}

code_00D8EF {
    TYX 
    STZ $0000
    LDY #$0008
    LDA #$0100
    BIT $05C8
    BEQ loc_00D915
    INY 
    INY 
    LDA #$0200
    BIT $05C8
    BEQ loc_00D915
    INY 
    INY 
    LDA #$0400
    BIT $05C8
    BEQ loc_00D915
    JMP $&code_00D9B4

  loc_00D915:
    STY $04
    TSB $05C8
    STA $0000
    LDY #$0000
    LDA $02
    CMP #$0050
    BEQ loc_00D935
    INY 
    INY 
    CMP #$0070
    BEQ loc_00D935
    INY 
    INY 
    CMP #$0090
    BNE code_00D9B4

  loc_00D935:
    LDA $0A08, Y
    BNE code_00D9B4
    TXA 
    STA $0A08, Y
    TYA 
    STA $7F0008, X
    LDA #$0000
    STA $0A18, Y
    STA $0A2C, Y
    STA $0A5C, Y
    STZ $0000
    LDA [$2C]
    INC $2C
    AND #$00FF
    BEQ loc_00D963
    CMP #$00FF
    BNE loc_00D986
    INC $0000

  loc_00D963:
    TXY 
    LDA $7F0022, X
    TAX 
    LDA $7F0006, X
    CLC 
    ADC $0000
    PHA 
    LDA $7F101A, X
    PHA 
    LDA $7F101C, X
    TYX 
    STA $7F101C, X
    PLA 
    STA $7F101A, X
    PLA 

  loc_00D986:
    STA $7F0006, X
    JSL $@chunk_038000.code_03C544
    JSL $@chunk_0B8000.code_0BF2C1
    LDA [$2C]
    INC $2C
    INC $2C
    ORA #$0200
    STA $0006, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $0008, X
    LDA #$F000
    TSB $0EE2
    LDA $2C
    INC 
    INC 
    STA $02, S
    RTI 
}

code_00D9B4 {
    LDA $0000
    TRB $05C8
    LDA $2C
    CLC 
    ADC #$0005
    STA $2C
    LDA [$2C]
    BEQ loc_00D9C9
    STA $02, S
    RTI 

  loc_00D9C9:
    JSL $@chunk_048000.code_04FD4E
    PLA 
    PLA 
    RTL 
}

code_00D9D0 {
    TYX 
    LDA [$2C]
    INC $2C
    AND #$00FF
    STA $30
    BIT #$0080
    BEQ loc_00D9E2
    JSR $&code_00D9FC

  loc_00D9E2:
    LDA $30
    AND #$007F
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $0E
    JSL $@chunk_048000.code_04FCE6
    LDA $2C
    STA $02, S
    RTI 
}

code_00D9FC {
    PHB 
    PHY 
    PHD 
    PHX 
    SEP #$20
    LDA $04
    STA $0003
    STZ $0002
    SEC 
    SBC #$08
    ASL 
    STA $0046
    ASL 
    CLC 
    ADC $0046
    REP #$20
    AND #$00FF
    XBA 
    CLC 
    ADC #$7000
    STA $0046
    STA $7F0000, X
    LDA #$007E
    STA $7F0002, X
    LDA $7F0022, X
    TAX 
    LDA $7F0000, X
    STA $0042
    LDA $04
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0004
    LDA $0004, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0006
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA #$0000
    TCD 
    LDA ($42)
    DEC 
    DEC 
    CLC 
    ADC $42
    TAY 
    LDA $0000, Y
    DEC 
    LDX $42
    LDY $46
    MVN #$7E, #$7E

  loc_00DA6C:
    LDA #$000B
    MVN #$7E, #$7E
    LDA $0000, X
    STA $0000, Y
    INX 
    INY 
    AND #$00FF
    DEC 
    STA $0C

  loc_00DA80:
    LDA #$0004
    MVN #$7E, #$7E
    LDA $0000, X
    AND #$F1FF
    ORA $02
    STA $0000, Y
    INX 
    INX 
    INY 
    INY 
    DEC $0C
    BPL loc_00DA80
    LDA $0000, X
    BPL loc_00DA6C
    STA $0000, Y
    LDA $06
    CLC 
    ADC #$0B00
    TAX 
    LDA $04
    CLC 
    ADC #$3900
    TAY 
    LDA #$001F
    MVN #$7E, #$7F
    LDA $06
    CLC 
    ADC #$0B00
    TAX 
    LDA $04
    CLC 
    ADC #$0B00
    TAY 
    LDA #$001F
    MVN #$7F, #$7F
    PLX 
    PLD 
    PLY 
    PLB 
    RTS 
}

code_00DACE {
    TYX 
    LDA #$0000
    STA $000E, X
    STA $001C, X
    STA $001E, X
    STA $7F1026, X
    STA $7F1028, X
    STA $7F0020, X
    STA $7F2002, X
    STA $7F200E, X
    STA $7F200A, X
    STA $7F2012, X
    STA $7F2014, X
    STA $7F2016, X
    STA $7F2018, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00DB08 {
    TYX 
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0032, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $7F0034, X
    LDA $2C
    STA $02, S
    RTI 
}

code_00DB22 {
    TYX 
    DEC $30
    BMI loc_00DB7D
    LDA $2C
    DEC 
    DEC 
    STA $000028, X
    LDA [$2C]
    INC $2C
    INC $2C
    STA $32
    LDA [$2C]
    INC $2C
    INC $2C
    SEP #$20
    CLC 
    ADC $7F0034, X
    STA $7F0034, X
    STA $34
    XBA 
    CLC 
    ADC $7F0035, X
    STA $7F0035, X
    STA $35
    LDA $33
    CLC 
    ADC $7F0033, X
    STA $7F0033, X
    XBA 
    LDA $32
    CLC 
    ADC $7F0032, X
    STA $7F0032, X
    REP #$20
    STA $36
    LDA $7F0036, X
    TAY 
    JSL $@chunk_038000.code_03CE6D
    PLA 
    PLA 
    RTL 

  loc_00DB7D:
    LDA $2C
    CLC 
    ADC #$0004
    STA $02, S
    RTI 
}

code_00DB86 {
    TYX 
    LDA $7F0022, X
    TAY 
    LDA $0006, Y
    BIT #$0080
    BNE loc_00DBB5
    LDY $30
    LDA [$2C]
    INC $2C
    AND #$00FF
    CMP $32
    BCS loc_00DBA8
    TYA 
    SEC 
    SEC 
    SBC #$0008
    TAY 

  loc_00DBA8:
    STY $0E
    LDA $2E
    STA $2A
    LDA $2C
    STA $28
    PLA 
    PLA 
    RTL 

  loc_00DBB5:
    TXY 
    JSL $@chunk_048000.code_04FD85
    PLA 
    PLA 
    RTL 
}

code_00DBBD {
    PHX 
    STA $0000
    AND #$0007
    TAX 
    LDA $0000
    AND #$07FF
    LSR 
    LSR 
    LSR 
    TAY 
    SEP #$20
    LDA $0001
    BPL loc_00DBDF
    LDA $@byte_00DC1E, X
    ORA $0730, Y
    BRA loc_00DBE8

  loc_00DBDF:
    LDA $@byte_00DC1E, X
    EOR #$FF
    AND $0730, Y

  loc_00DBE8:
    STA $0730, Y
    PLX 
    REP #$20
    RTS 
}

code_00DBEF {
    PHX 
    STA $0000
    AND #$0007
    TAX 
    LDA $0000
    AND #$07FF
    LSR 
    LSR 
    LSR 
    TAY 
    SEP #$20
    LDA $@byte_00DC1E, X
    AND $0730, Y
    SEC 
    BNE loc_00DC0E
    CLC 

  loc_00DC0E:
    PLX 
    REP #$20
    RTS 
}

code_00DC12 {
    PHY 
    JSR $&code_00DBEF
    PLY 
    RTL 
}

code_00DC18 {
    PHY 
    JSR $&code_00DBBD
    PLY 
    RTL 
}
---------------------------------------------

byte_00DC1E [
  #01   ;00
  #02   ;01
  #04   ;02
  #08   ;03
  #10   ;04
  #20   ;05
  #40   ;06
  #80   ;07
]
---------------------------------------------

code_00DC26 {
    PHX 
    STZ $30
    STZ $32
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00DC7E
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    AND #$0F
    CMP #$05
    BEQ loc_00DC75

  loc_00DC47:
    JSL $@chunk_08D15C.code_08F4AA
    BCS loc_00DC75
    LDA $32
    BNE loc_00DC57
    LDA $7FA000, X
    STA $32

  loc_00DC57:
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00DC75
    AND #$0F
    STA $30
    CMP #$0A
    BEQ loc_00DC75
    CMP #$0F
    BEQ loc_00DC79
    DEC $0010
    BNE loc_00DC47
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DC75:
    LDA #$0F
    STA $30

  loc_00DC79:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00DC7E:
    REP #$20
    LDA $7F0014, X
    STA $000C
    STA $000E
    LDA $7F000E, X
    CLC 
    ADC $00
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00DCA0:
    LDA $7FA000, X
    AND #$0F
    CMP #$05
    BEQ loc_00DCFC
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DCFC
    DEC $000C
    BNE loc_00DCA0
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00DCBB:
    LDA $000E
    STA $000C
    JSL $@chunk_08D15C.code_08F4AA
    BCS loc_00DCFC
    PHX 

  loc_00DCC8:
    LDA $32
    BNE loc_00DCD2
    LDA $7FA000, X
    STA $32

  loc_00DCD2:
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00DCFC
    AND #$0F
    STA $30
    CMP #$0A
    BEQ loc_00DCFC
    CMP #$0F
    BEQ loc_00DD00
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DCFC
    DEC $000C
    BNE loc_00DCC8
    PLX 
    DEC $0010
    BNE loc_00DCBB
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DCFC:
    LDA #$0F
    STA $30

  loc_00DD00:
    REP #$20
    PLX 
    PLX 
    SEC 
    RTS 
}

code_00DD06 {
    PHX 
    STZ $30
    STZ $32
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00DD5E
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    AND #$0F
    CMP #$0A
    BEQ loc_00DD55

  loc_00DD27:
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00DD55
    LDA $32
    BNE loc_00DD37
    LDA $7FA000, X
    STA $32

  loc_00DD37:
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00DD55
    AND #$0F
    STA $30
    CMP #$05
    BEQ loc_00DD55
    CMP #$0F
    BEQ loc_00DD59
    DEC $0010
    BNE loc_00DD27
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DD55:
    LDA #$0F
    STA $30

  loc_00DD59:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00DD5E:
    REP #$20
    LDA $7F0014, X
    STA $000C
    STA $000E
    LDA $7F0012, X
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $34
    LDA $7F000E, X
    CLC 
    ADC $00
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00DD8E:
    LDA $7FA000, X
    AND #$0F
    CMP #$0A
    BEQ loc_00DDEA
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DDEA
    DEC $000C
    BNE loc_00DD8E
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00DDA9:
    LDA $000E
    STA $000C
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00DDEA
    PHX 

  loc_00DDB6:
    LDA $32
    BNE loc_00DDC0
    LDA $7FA000, X
    STA $32

  loc_00DDC0:
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00DDEA
    AND #$0F
    STA $30
    CMP #$05
    BEQ loc_00DDEA
    CMP #$0F
    BEQ loc_00DDEE
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DDEA
    DEC $000C
    BNE loc_00DDB6
    PLX 
    DEC $0010
    BNE loc_00DDA9
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DDEA:
    LDA #$0F
    STA $30

  loc_00DDEE:
    REP #$20
    PLX 
    PLX 
    SEC 
    RTS 
}

code_00DDF4 {
    PHX 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00DE3F
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33
    LDA $7FA000, X
    AND #$0F
    CMP #$05
    BEQ loc_00DE36
    JSL $@chunk_08D15C.code_08F4AA
    BCS loc_00DE36
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00DE36
    AND #$0F
    STA $30
    CMP #$0A
    BEQ loc_00DE36
    CMP #$0F
    BEQ loc_00DE3A
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DE36:
    LDA #$0F
    STA $30

  loc_00DE3A:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00DE3F:
    REP #$20
    LDA $7F0014, X
    STA $000C
    STA $000E
    LDA $7F000E, X
    CLC 
    ADC $00
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33

  loc_00DE65:
    LDA $7FA000, X
    AND #$0F
    CMP #$05
    BEQ loc_00DEAC
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DEAC
    DEC $000C
    BNE loc_00DE65
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6
    JSL $@chunk_08D15C.code_08F4AA
    BCS loc_00DEAC

  loc_00DE86:
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00DEAC
    AND #$0F
    STA $30
    CMP #$0A
    BEQ loc_00DEAC
    CMP #$0F
    BEQ loc_00DEB0
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DEAC
    DEC $000E
    BNE loc_00DE86
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DEAC:
    LDA #$0F
    STA $30

  loc_00DEB0:
    REP #$20
    PLX 
    SEC 
    RTS 
}

code_00DEB5 {
    PHX 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00DF00
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33
    LDA $7FA000, X
    AND #$0F
    CMP #$0A
    BEQ loc_00DEF7
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00DEF7
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00DEF7
    AND #$0F
    STA $30
    CMP #$05
    BEQ loc_00DEF7
    CMP #$0F
    BEQ loc_00DEFB
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DEF7:
    LDA #$0F
    STA $30

  loc_00DEFB:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00DF00:
    REP #$20
    LDA $7F0014, X
    STA $000C
    STA $000E
    LDA $7F0012, X
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $34
    LDA $7F000E, X
    CLC 
    ADC $00
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33

  loc_00DF34:
    LDA $7FA000, X
    AND #$0F
    CMP #$0A
    BEQ loc_00DF7B
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DF7B
    DEC $000C
    BNE loc_00DF34
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00DF7B

  loc_00DF55:
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00DF7B
    AND #$0F
    STA $30
    CMP #$05
    BEQ loc_00DF7B
    CMP #$0F
    BEQ loc_00DF7F
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00DF7B
    DEC $000E
    BNE loc_00DF55
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DF7B:
    LDA #$0F
    STA $30

  loc_00DF7F:
    REP #$20
    PLX 
    SEC 
    RTS 
}

code_00DF84 {
    PHX 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00DFCF
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33
    LDA $7FA000, X
    AND #$0F
    CMP #$03
    BEQ loc_00DFC6
    JSL $@chunk_08D15C.code_08F4FE
    BCS loc_00DFC6
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00DFC6
    AND #$0F
    STA $30
    CMP #$0C
    BEQ loc_00DFC6
    CMP #$0F
    BEQ loc_00DFCA
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00DFC6:
    LDA #$0F
    STA $30

  loc_00DFCA:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00DFCF:
    REP #$20
    LDA $7F0012, X
    STA $000C
    STA $000E
    LDA $7F000E, X
    CLC 
    ADC $00
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33

  loc_00DFF5:
    LDA $7FA000, X
    AND #$0F
    CMP #$03
    BEQ loc_00E03C
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E03C
    DEC $000C
    BNE loc_00DFF5
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6
    JSL $@chunk_08D15C.code_08F4FE
    BCS loc_00E03C

  loc_00E016:
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00E03C
    AND #$0F
    STA $30
    CMP #$0C
    BEQ loc_00E03C
    CMP #$0F
    BEQ loc_00E040
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E03C
    DEC $000E
    BNE loc_00E016
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00E03C:
    LDA #$0F
    STA $30

  loc_00E040:
    REP #$20
    PLX 
    SEC 
    RTS 
}

code_00E045 {
    PHX 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00E090
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33
    LDA $7FA000, X
    AND #$0F
    CMP #$0C
    BEQ loc_00E087
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00E087
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00E087
    AND #$0F
    STA $30
    CMP #$03
    BEQ loc_00E087
    CMP #$0F
    BEQ loc_00E08B
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00E087:
    LDA #$0F
    STA $30

  loc_00E08B:
    REP #$20
    PLX 
    SEC 
    RTS 

  loc_00E090:
    REP #$20
    LDA $7F0012, X
    STA $000C
    STA $000E
    LDA $7F000E, X
    CLC 
    ADC $00
    STA $34
    LDA $7F0014, X
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $36
    LDA $7F0010, X
    CLC 
    ADC $02
    CLC 
    ADC $36
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    STZ $33

  loc_00E0C4:
    LDA $7FA000, X
    AND #$0F
    CMP #$0C
    BEQ loc_00E10B
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E10B
    DEC $000C
    BNE loc_00E0C4
    REP #$20
    JSL $@chunk_0A8000.code_0AF4B6
    JSL $@chunk_08D15C.code_08F4DD
    BCS loc_00E10B

  loc_00E0E5:
    LDA $7FA000, X
    STA $32
    BIT #$F0
    BNE loc_00E10B
    AND #$0F
    STA $30
    CMP #$03
    BEQ loc_00E10B
    CMP #$0F
    BEQ loc_00E10F
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E10B
    DEC $000E
    BNE loc_00E0E5
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_00E10B:
    LDA #$0F
    STA $30

  loc_00E10F:
    REP #$20
    PLX 
    SEC 
    RTS 
}

code_00E114 {
    PHX 
    PHY 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00E152
    LDA $34
    SEC 
    SBC #$0008
    STA $34
    LDA $36
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    LDA $7FA000, X
    AND #$0F
    STA $30
    CMP #$0F
    BEQ loc_00E14C

  loc_00E146:
    REP #$20
    PLY 
    PLX 
    CLC 
    RTS 

  loc_00E14C:
    REP #$20
    PLY 
    PLX 
    SEC 
    RTS 

  loc_00E152:
    LDA $7F0014, X
    STA $32
    LDA $7F0012, X
    STA $000C
    STA $000E
    STZ $30
    LDA $7F000E, X
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $36

  loc_00E174:
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00E17A:
    LDA $30
    BNE loc_00E186
    LDA $7FA000, X
    AND #$0F
    STA $30

  loc_00E186:
    LDA $7FA000, X
    CMP #$0F
    BEQ loc_00E14C
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E14C
    DEC $000C
    BNE loc_00E17A
    REP #$20
    LDA $000E
    STA $000C
    LDA $36
    CLC 
    ADC #$0010
    DEC $32
    BNE loc_00E174
    BRA loc_00E146
}

code_00E1AD {
    PHX 
    PHY 
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00E1F8
    LDA $34
    SEC 
    SBC #$0008
    STA $34
    LDA $36
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    STZ $31
    LDA $7FA000, X
    AND #$0F
    STA $30
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00E1ED
    CMP #$0F
    BEQ loc_00E1ED

  loc_00E1E7:
    REP #$20
    PLY 
    PLX 
    CLC 
    RTS 

  loc_00E1ED:
    REP #$20
    LDA #$000F
    STA $30
    PLY 
    PLX 
    SEC 
    RTS 

  loc_00E1F8:
    LDA $7F0014, X
    STA $32
    LDA $7F0012, X
    STA $000C
    STA $000E
    STZ $30
    LDA $7F000E, X
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $36

  loc_00E21A:
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6

  loc_00E220:
    LDA $30
    BNE loc_00E22C
    LDA $7FA000, X
    AND #$0F
    STA $30

  loc_00E22C:
    LDA $7FA000, X
    BIT #$F0
    BNE loc_00E1ED
    CMP #$0F
    BEQ loc_00E1ED
    JSL $@chunk_08D15C.code_08F479
    BCS loc_00E1ED
    DEC $000C
    BNE loc_00E220
    REP #$20
    LDA $000E
    STA $000C
    LDA $36
    CLC 
    ADC #$0010
    DEC $32
    BNE loc_00E21A
    BRA loc_00E1E7
}

code_00E257 {
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00E288
    PHX 
    LDA $34
    SEC 
    SBC #$0008
    STA $34
    LDA $36
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    ORA #$F0
    STA $7FA000, X
    REP #$20
    PLX 
    RTS 

  loc_00E288:
    PHX 
    LDA $7F0014, X
    STA $30
    LDA $7F0012, X
    STA $000C
    LDA $7F000E, X
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $36

  loc_00E2A6:
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    REP #$20
    LDA $000C
    STA $32

  loc_00E2B3:
    LDA $7FA000, X
    ORA #$00F0
    STA $7FA000, X
    JSL $@chunk_08D15C.code_08F479
    DEC $32
    BNE loc_00E2B3
    LDA $36
    CLC 
    ADC #$0010
    DEC $30
    BNE loc_00E2A6
    PLX 
    RTS 
}

code_00E2D2 {
    LDA $7F0012, X
    CLC 
    ADC $7F0014, X
    CMP #$0003
    BCS loc_00E303
    PHX 
    LDA $34
    SEC 
    SBC #$0008
    STA $34
    LDA $36
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    AND #$0F
    STA $7FA000, X
    REP #$20
    PLX 
    RTS 

  loc_00E303:
    PHX 
    LDA $7F0014, X
    STA $30
    LDA $7F0012, X
    STA $000C
    LDA $7F000E, X
    CLC 
    ADC $34
    STA $34
    LDA $7F0010, X
    CLC 
    ADC $36

  loc_00E321:
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    REP #$20
    LDA $000C
    STA $32

  loc_00E32E:
    LDA $7FA000, X
    AND #$FF0F
    STA $7FA000, X
    JSL $@chunk_08D15C.code_08F479
    DEC $32
    BNE loc_00E32E
    LDA $36
    CLC 
    ADC #$0010
    DEC $30
    BNE loc_00E321
    PLX 
    RTS 
}

code_00E34D {
    STZ $34
    LDA $7F0012, X
    BIT #$0001
    BNE loc_00E360
    LDA $34
    CLC 
    ADC #$0008
    STA $34

  loc_00E360:
    LDA $7F0012, X
    DEC 

  loc_00E365:
    TAY 
    LDA $34
    CLC 
    ADC #$0010
    STA $34
    TYA 
    LSR 
    BNE loc_00E365
    LDA $34
    RTS 
}

code_00E375 {
    PHX 
    PHD 

  loc_00E377:
    LDA $0A02, Y
    BEQ loc_00E38E
    TAX 
    TCD 
    LDA $00
    STA $34
    LDA $02
    STA $36
    JSR $&code_00E114
    PHY 
    JSR $&code_00E4E1
    PLY 

  loc_00E38E:
    INY 
    INY 
    CPY $0002
    BCC loc_00E377
    PLD 
    PLX 
    RTS 
}

code_00E398 {
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    RTS 
}

code_00E39E {
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1C
    TAY 
    LDA $0002, Y
    STA $34
    RTS 
}

code_00E3AC {
    ASL 
    TAY 
    LDA $&chunk_018000.unk29_list_01C3B9, Y
    STA $1E
    TAY 
    LDA $0002, Y
    STA $36
    RTS 
}

code_00E3BA {
    PHY 
    TXY 
    LDA $7F101A, X
    STA $0000
    LDA $30
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $7F101C, X
    TAX 
    LDA $@chunk_018000.byte_01C645, X
    AND #$00FF
    BEQ loc_00E429
    DEC 
    LSR $0000
    BCC loc_00E3EA
    CLC 
    ADC #$0018
    LSR $0000
    BCC loc_00E3EA
    CLC 
    ADC #$0018

  loc_00E3EA:
    PHA 
    TYX 
    LDA $0C
    CLC 
    ADC #$0004
    CLC 
    ADC $0004
    STA $7F000C, X
    LDA $0C
    ASL 
    CLC 
    ADC $01, S
    TAX 
    LDA $@chunk_018000.word_01C745, X
    STA $01, S
    AND #$00FF
    STA $12
    CPY $0EEE
    BNE loc_00E414
    STA $0BBE

  loc_00E414:
    TYX 
    PLA 
    XBA 
    AND #$00FF
    JSR $&code_00E398
    PLY 
    CLC 
    RTS 
}

code_00E420 {
    PHY 
    TXY 
    LDA $7F101A, X
    STA $0000

  loc_00E429:
    LDA $0000
    AND #$FFFC
    ASL 
    PHA 
    LDA $0C
    ASL 
    CLC 
    ADC $01, S
    TAX 
    LDA $@chunk_018000.word_01C78D, X
    STA $01, S
    TYX 
    AND #$00FF
    CLC 
    ADC $0006
    STA $7F000C, X
    PLA 
    XBA 
    AND #$00FF
    STA $12
    CPY $0EEE
    BNE loc_00E459
    STA $0BBE

  loc_00E459:
    LDA #$0000
    PLY 
    SEC 
    RTS 
}

code_00E45F {
    STZ $000A
}

code_00E462 {
    PHY 
    LDA $7F101A, X
    STA $0008
    LDY $04
    LDA $0A10, Y
    BIT #$0040
    BNE loc_00E4C4
    TXY 
    LDA $30
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $7F101C, X
    TAX 
    LDA $@chunk_018000.byte_01C6C5, X
    AND #$00FF
    BEQ loc_00E4C5
    DEC 
    LSR $0008
    BCC loc_00E49C
    CLC 
    ADC #$0006
    LSR $0008
    BCC loc_00E49C
    CLC 
    ADC #$0006

  loc_00E49C:
    TAX 
    LDA $@chunk_018000.word_01C7AD, X
    PHA 
    AND #$00FF
    STA $12
    TYX 
    LDA #$0003
    CLC 
    ADC $7F002C, X
    STA $7F000C, X
    PLA 
    XBA 
    AND #$00FF
    CLC 
    ADC $000A
    JSR $&code_00E398
    PLY 
    CLC 
    RTS 
}

code_00E4C3 {
    PHY 

  loc_00E4C4:
    TXY 

  loc_00E4C5:
    LDA $@chunk_018000.byte_01C7BF
    AND #$00FF
    STA $12
    TYX 
    LDA #$0001
    CLC 
    ADC $7F002C, X
    STA $7F000C, X
    LDA #$0000
    PLY 
    SEC 
    RTS 
}

code_00E4E1 {
    PHX 
    LDY $04
    LDA $0A10, Y
    AND #$FFC3
    PHA 
    LDA $30
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $7F101C, X
    TAX 
    LDA $05B0
    LSR 
    BCC loc_00E502
    TXA 
    CLC 
    ADC #$0080
    TAX 

  loc_00E502:
    PLA 
    SEP #$20
    ORA $@chunk_08D15C.byte_08D454, X
    REP #$20
    STA $0A10, Y
    PLX 
    RTS 
}

code_00E510 {
    LDA [$2C]
    INC $2C
    AND #$00FF
}

code_00E517 {
    BIT #$0080
    BEQ loc_00E51F
    ORA #$FF00

  loc_00E51F:
    ASL 
    ASL 
    ASL 
    ASL 
    RTS 
}

code_00E524 {
    SEP #$20
    XBA 
    LDA #$38
    JSL $@chunk_048000.code_0480FA
    REP #$20
    CLC 
    ADC #$1000
    TAY 
    RTS 
}

code_00E535 {
    PHD 
    JSL $@chunk_048000.code_0481EE
    BCS loc_00E55C
    TYA 
    TCD 
    TXA 
    STA $26
    LDA $0024, X
    STA $24
    TYA 
    STA $0024, X
    PHX 
    LDX $24
    BNE loc_00E554
    STY $0EF4
    BRA loc_00E558

  loc_00E554:
    TYA 
    STA $0026, X

  loc_00E558:
    PLX 
    JSR $&code_00E587

  loc_00E55C:
    PLD 
    RTS 
}

code_00E55E {
    PHD 
    JSL $@chunk_048000.code_0481EE
    BCS loc_00E585
    TYA 
    TCD 
    TXA 
    STA $24
    LDA $0026, X
    STA $26
    TYA 
    STA $0026, X
    PHX 
    LDX $26
    BEQ loc_00E57E
    TYA 
    STA $0024, X
    BRA loc_00E581

  loc_00E57E:
    STY $0EF6

  loc_00E581:
    PLX 
    JSR $&code_00E587

  loc_00E585:
    PLD 
    RTS 
}

code_00E587 {
    PHB 
    PHX 
    LDA $0000, X
    STA $00
    LDA $0002, X
    STA $02
    LDA $0004, X
    STA $04
    LDA $0006, X
    STA $06
    LDA $0008, X
    STA $08
    LDA $000A, X
    STA $0A
    LDA $000C, X
    STA $0C
    LDA #$0009
    MVN #$7F, #$7F
    TDC 
    TAX 
    LDA $06
    ORA #$2000
    AND #$F7FF
    STA $06
    LDA #$BF80
    TRB $08
    LDA #$0000
    STA $0E
    STA $22
    STA $7F1026, X
    STA $7F1028, X
    STA $7F2000, X
    STA $7F0020, X
    STA $7F2002, X
    STA $7F001A, X
    STA $7F001C, X
    STA $7F0028, X
    STA $7F2032, X
    STA $7F002A, X
    STA $7F002C, X
    STA $7F200A, X
    STA $7F200C, X
    STA $7F200E, X
    STA $7F2012, X
    STA $7F2014, X
    STA $7F2016, X
    STA $7F2018, X
    TXY 
    PLX 
    PLB 
    RTS 
}

code_00E616 {
    PHX 
    LDA $7F0020, X
    DEC 
    TAX 
    LDA $7F0E20, X
    BEQ loc_00E62A
    CMP $01, S
    BNE loc_00E62A
    PLX 
    SEC 
    RTS 

  loc_00E62A:
    PLX 
    CLC 
    RTS 
}

code_00E62D {
    PHP 
    PHB 
    PHD 
    REP #$20
    DEC $097A
    BPL loc_00E63A
    STZ $097A

  loc_00E63A:
    LDA $0EF4
    BEQ loc_00E6A2

  loc_00E63F:
    TAX 
    TCD 
    LDA $06
    BMI loc_00E69E
    BIT #$0200
    BEQ loc_00E64F
    LDY $097A
    BNE loc_00E68F

  loc_00E64F:
    BIT #$2000
    BEQ loc_00E66A
    DEC $0E
    BPL code_00E680
    STZ $0E
    PHK 
    PEA $&code_00E680-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E66A:
    DEC $0E
    BPL code_00E68C
    STZ $0E
    PHK 
    PEA $&code_00E68C-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 
}

code_00E680 {
    LDA $06
    BIT #$2000
    BEQ code_00E68C
    BIT #$1000
    BEQ loc_00E69E
}

code_00E68C {
    JSR $&code_00F4A1

  loc_00E68F:
    LDA $06
    BIT #$4000
    BNE loc_00E69E
    BIT #$0200
    BEQ loc_00E69E
    JSR $&code_00F501

  loc_00E69E:
    LDA $26
    BNE loc_00E63F

  loc_00E6A2:
    PLD 
    PLB 
    PLP 
    RTL 
}

code_00E6A6 {
    PHP 
    PHB 
    PHD 
    REP #$20
    LDA $05CA
    BPL loc_00E6BB
    LDA $05CC
    ORA $05CE
    BMI loc_00E6BB
    STZ $05CA

  loc_00E6BB:
    STZ $005A
    LDA $0EF4
    BEQ loc_00E712

  loc_00E6C3:
    TAX 
    TCD 
    LDA $06
    BMI loc_00E70E
    BIT #$2000
    BEQ loc_00E6E4
    DEC $0E
    BPL loc_00E706
    STZ $0E
    PHK 
    PEA $&code_00E6FA-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E6E4:
    DEC $0E
    BPL code_00E701
    STZ $0E
    PHK 
    PEA $&code_00E701-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 
}

code_00E6FA {
    LDA $06
    BIT #$2000
    BNE loc_00E706
}

code_00E701 {
    JSR $&code_00F4A1
    LDA $06

  loc_00E706:
    BIT #$0001
    BEQ loc_00E70E
    INC $005A

  loc_00E70E:
    LDA $26
    BNE loc_00E6C3

  loc_00E712:
    LDA $005A
    STA $005C
    PLD 
    PLB 
    PLP 
    RTL 
}

code_00E71C {
    PHP 
    PHB 
    PHD 
    REP #$20
    LDA $0EF4
    BEQ loc_00E77D

  loc_00E726:
    TAX 
    TCD 
    LDA $06
    BIT #$0800
    BEQ loc_00E779
    BIT #$0200
    BEQ loc_00E739
    LDY $097A
    BNE loc_00E779

  loc_00E739:
    BIT #$2000
    BEQ loc_00E754
    DEC $0E
    BPL code_00E76A
    STZ $0E
    PHK 
    PEA $&code_00E76A-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E754:
    DEC $0E
    BPL code_00E776
    STZ $0E
    PHK 
    PEA $&code_00E776-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 
}

code_00E76A {
    LDA $06
    BIT #$2000
    BEQ code_00E776
    BIT #$1000
    BEQ loc_00E779
}

code_00E776 {
    JSR $&code_00F4A1

  loc_00E779:
    LDA $26
    BNE loc_00E726

  loc_00E77D:
    PLD 
    PLB 
    PLP 
    RTL 
}

code_00E781 {
    PHP 
    PHB 
    PHD 
    REP #$20
    LDA $0EF4
    BEQ loc_00E7E4

  loc_00E78B:
    TAX 
    TCD 
    LDA $08
    BIT #$0200
    BNE loc_00E7E0
    LDA $06
    BIT #$0200
    BEQ loc_00E7A0
    LDY $097A
    BNE loc_00E7E0

  loc_00E7A0:
    BIT #$2000
    BEQ loc_00E7BB
    DEC $0E
    BPL loc_00E7E0
    STZ $0E
    PHK 
    PEA $&code_00E7D1-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E7BB:
    DEC $0E
    BPL code_00E7DD
    STZ $0E
    PHK 
    PEA $&code_00E7DD-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 
}

code_00E7D1 {
    LDA $06
    BIT #$2000
    BEQ code_00E7DD
    BIT #$1000
    BEQ code_00E776
}

code_00E7DD {
    JSR $&code_00F4A1

  loc_00E7E0:
    LDA $26
    BNE loc_00E78B

  loc_00E7E4:
    PLD 
    PLB 
    PLP 
    RTL 
}

code_00E7E8 {
    PHP 
    PHB 
    PHD 
    REP #$20
    LDA $0EF4
    BEQ loc_00E842

  loc_00E7F2:
    TAX 
    TCD 
    LDA $06
    BPL loc_00E83E
    LDY $0B70
    CPY $04
    BNE loc_00E830
    BIT #$2000
    BEQ loc_00E81A
    DEC $0E
    BPL loc_00E83E
    STZ $0E
    PHK 
    PEA $&code_00E834-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E81A:
    DEC $0E
    BPL code_00E83B
    STZ $0E
    PHK 
    PEA $&code_00E83B-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    LDA $28
    DEC 
    PHA 
    RTL 

  loc_00E830:
    COP [destroy_self]
    BRA loc_00E83E
}

code_00E834 {
    LDA $06
    BIT #$2000
    BNE loc_00E83E
}

code_00E83B {
    JSR $&code_00F4A1

  loc_00E83E:
    LDA $26
    BNE loc_00E7F2

  loc_00E842:
    PLD 
    PLB 
    PLP 
    RTL 
}

code_00E846 {
    PHP 
    PHD 
    REP #$20
    LDY #$0000
    LDA $0EF6

  code_00E850:
    TCD 
    BNE loc_00E856
    JMP $&code_00E972

  loc_00E856:
    LDA $00
    SEC 
    SBC $0812
    TAX 
    SEC 
    SBC $14
    CMP #$0100
    BCC loc_00E870
    BPL loc_00E8CB
    TXA 
    CLC 
    ADC $18
    CMP #$0100
    BCS loc_00E8CB

  loc_00E870:
    LDA $02
    SEC 
    SBC $0816
    TAX 
    SEC 
    SBC $16
    CMP #$00E0
    BCC loc_00E88A
    BPL loc_00E8CB
    TXA 
    CLC 
    ADC $1A
    CMP #$00E0
    BCS loc_00E8CB

  loc_00E88A:
    LDA $06
    BPL loc_00E8C1
    BIT #$2000
    BNE loc_00E8C1
    LDA $08
    BIT #$3000
    BEQ loc_00E8A4
    BIT #$2000
    BNE loc_00E8AA
    LDA #$01FE
    BRA loc_00E8B1

  loc_00E8A4:
    TXA 
    CMP #$0100
    BCC loc_00E8AD

  loc_00E8AA:
    LDA #$00FF

  loc_00E8AD:
    EOR #$00FF
    ASL 

  loc_00E8B1:
    CMP #$0200
    BCS loc_00E8B1
    STA $0402, Y
    TDC 
    STA $0404, Y
    INY 
    INY 
    INY 
    INY 

  loc_00E8C1:
    LDA #$4000
    TRB $06
    LDA $24
    JMP $&code_00E850

  loc_00E8CB:
    LDA #$4000
    TSB $06
    LDA $24
    JMP $&code_00E850
}

code_00E8D5 {
    PHP 
    PHD 
    JSR $&code_00EA2E
    REP #$20
    LDY #$0000
    LDA $0EF6

  code_00E8E2:
    TCD 
    BNE loc_00E8E8
    JMP $&code_00E972

  loc_00E8E8:
    LDA $00
    SEC 
    SBC $0812
    TAX 
    SEC 
    SBC $14
    CMP #$0100
    BCC loc_00E902
    BPL loc_00E968
    TXA 
    CLC 
    ADC $18
    CMP #$0100
    BCS loc_00E968

  loc_00E902:
    LDA $02
    SEC 
    SBC $0816
    TAX 
    SEC 
    SBC $16
    CMP #$00E0
    BCC loc_00E91C
    BPL loc_00E968
    TXA 
    CLC 
    ADC $1A
    CMP #$00E0
    BCS loc_00E968

  loc_00E91C:
    LDA $06
    BIT #$A000
    BNE loc_00E95E
    LDA $08
    BIT #$3C00
    BEQ loc_00E941
    BIT #$2000
    BNE loc_00E947
    BIT #$0800
    BNE loc_00E940
    BIT #$0400
    BNE loc_00E93E
    LDA #$01FE
    BRA loc_00E94E

  loc_00E93E:
    DEX 
    DEX 

  loc_00E940:
    INX 

  loc_00E941:
    TXA 
    CMP #$0100
    BCC loc_00E94A

  loc_00E947:
    LDA #$00FF

  loc_00E94A:
    EOR #$00FF
    ASL 

  loc_00E94E:
    CMP #$0200
    BCS loc_00E94E
    STA $0402, Y
    TDC 
    STA $0404, Y
    INY 
    INY 
    INY 
    INY 

  loc_00E95E:
    LDA #$4000
    TRB $06
    LDA $24
    JMP $&code_00E8E2

  loc_00E968:
    LDA #$4000
    TSB $06
    LDA $24
    JMP $&code_00E8E2
}

code_00E972 {
    LDA #$FFFF
    STA $0402, Y
    TSC 
    STA $0000
    LDA #$0401
    TCS 
    LDA #$0C00

  loc_00E983:
    PLX 
    BMI loc_00E9AB
    LDY $0200, X
    BNE loc_00E99B
    STA $0200, X
    TCD 
    PLA 
    STA $00
    STZ $02
    TDC 
    INC 
    INC 
    INC 
    INC 
    BRA loc_00E983

  loc_00E99B:
    STA $0200, X
    TCD 
    PLA 
    STA $00
    STY $02
    TDC 
    INC 
    INC 
    INC 
    INC 
    BRA loc_00E983

  loc_00E9AB:
    LDA #$01FF
    TCS 
    LDX #$0000
    BRA loc_00E9B6

  loc_00E9B4:
    PHA 
    PLA 

  loc_00E9B6:
    PLD 
    BEQ loc_00E9B6
    BMI loc_00E9C9

  loc_00E9BB:
    LDA $00
    STA $0402, X
    INX 
    INX 
    LDA $02
    BEQ loc_00E9B4
    TCD 
    BRA loc_00E9BB

  loc_00E9C9:
    STZ $0402, X
    LDA $0000
    TCS 
    PLD 
    PLP 
    RTL 
}

code_00E9D3 {
    PHP 
    REP #$20
    LDA $0812
    SEC 
    SBC #$0010
    STA $16
    LDA $0816
    SEC 
    SBC #$0010
    STA $1A
    LDX #$0E26
    STX $0A
    STZ $10
    LDA #$0E00
    STA $60
    LDA #$0004
    STA $62
    STZ $64
    LDY #$0000
    JSR $&code_00F399
    LDX #$0000

  loc_00EA04:
    LDA $0402, X
    BEQ loc_00EA15
    INX 
    INX 
    PHX 
    TAX 
    JSR $&code_00F208
    PLX 
    BCC loc_00EA04
    BRA loc_00EA21

  loc_00EA15:
    SEP #$20
    LDA $64

  loc_00EA19:
    LSR 
    LSR 
    DEC $62
    BNE loc_00EA19
    STA ($60)

  loc_00EA21:
    REP #$20
    TYA 
    STA $0E20
    LDA #$0000
    STA ($0A)
    PLP 
    RTL 
}

code_00EA2E {
    LDA #$02
    BIT $0EE2
    BNE loc_00EA36
    RTS 

  loc_00EA36:
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDY #$0028
    LDA #$00
    XBA 
    LDA #$00

  loc_00EA43:
    TAX 
    STZ $4800, X
    STZ $4802, X
    STZ $4804, X
    STZ $4806, X
    STZ $4808, X
    STZ $480A, X
    STZ $480C, X
    STZ $480E, X
    STZ $4810, X
    STZ $4812, X
    STZ $4814, X
    STZ $4816, X
    STZ $4818, X
    STZ $481A, X
    STZ $481C, X
    STZ $481E, X
    REP #$20
    CLC 
    ADC #$0020
    SEP #$20
    DEY 
    BNE loc_00EA43
    PLB 
    RTS 
}

code_00EA81 {
    ORA #$0080
    STA $0008, X
    LDA $0816
    CLC 
    ADC #$0030
    STA $00
    CLC 
    ADC #$0070
    STA $02
    LDA $0812
    STA $04
    CLC 
    ADC #$0100
    STA $06
    PLB 
    JMP $&code_00EB73
}

code_00EAA5 {
    PLB 
    PLP 
    RTL 
}

code_00EAA8 {
    PHP 
    PHB 
    REP #$20
    LDA $05D8
    BNE code_00EAA5
    LDY #$0000

  code_00EAB4:
    LDX $0402, Y
    BEQ code_00EAA5
    INY 
    INY 
    LDA $0006, X
    BIT #$0090
    BNE code_00EAB4
    AND #$0700
    BEQ code_00EAB4
    STA $0A
    STX $58
    PHY 
    BIT #$0100
    BNE loc_00EAD5
    JSR $&code_00F164

  loc_00EAD5:
    PHB 
    LDA $7F0004, X
    TAY 
    SEP #$20
    LDA $7F0002, X
    PHA 
    PLB 
    LDA $0005, Y
    BMI loc_00EAEB
    JMP $&code_00EBC0

  loc_00EAEB:
    REP #$20
    LDA $0008, X
    BIT #$0008
    BNE code_00EA81
    LDA $0005, Y
    ORA #$FF00
    CLC 
    ADC $0002, X
    STA $00
    LDA $0007, Y
    AND #$00FF
    CLC 
    ADC $00
    DEC 
    STA $02
    LDA $000A, X
    ASL 
    BMI loc_00EB40
    LDA $0003, Y
    BMI loc_00EB1D
    AND #$FF00
    BRA loc_00EB20

  loc_00EB1D:
    ORA #$00FF

  loc_00EB20:
    XBA 
    CLC 
    ADC $0000, X
    STA $04
    LDA $0006, Y
    AND #$00FF
    CLC 
    ADC $04
    DEC 
    BPL loc_00EB36
    LDA #$0000

  loc_00EB36:
    STA $06
    LDA $04
    BPL loc_00EB72
    STZ $04
    BRA loc_00EB72

  loc_00EB40:
    LDA $0003, Y
    BMI loc_00EB4A
    AND #$FF00
    BRA loc_00EB4D

  loc_00EB4A:
    ORA #$00FF

  loc_00EB4D:
    XBA 
    SEC 
    SBC $0000, X
    PHA 
    EOR #$FFFF
    BPL loc_00EB5B
    LDA #$0000

  loc_00EB5B:
    STA $06
    LDA $0006, Y
    AND #$00FF
    CLC 
    ADC $01, S
    EOR #$FFFF
    INC 
    BPL loc_00EB6F
    LDA #$0000

  loc_00EB6F:
    STA $04
    PLA 

  loc_00EB72:
    PLB 
}

code_00EB73 {
    LDY #$0000

  loc_00EB76:
    LDX $0402, Y
    BEQ code_00EBC3
    INY 
    INY 
    LDA $0006, X
    BIT $0A
    BNE loc_00EB76
    BIT #$01E0
    BNE loc_00EB76
    LDA $7F1026, X
    BNE loc_00EB76
    LDA $7F000E, X
    CLC 
    ADC $0000, X
    CMP $06
    BCS loc_00EB76
    CLC 
    ADC $7F0016, X
    DEC 
    CMP $04
    BCC loc_00EB76
    LDA $7F0010, X
    CLC 
    ADC $0002, X
    CMP $02
    BCS loc_00EB76
    CLC 
    ADC $7F0018, X
    DEC 
    CMP $00
    BCC loc_00EB76
    JSR $&code_00ECFB
    BRA loc_00EB76
}

code_00EBC0 {
    REP #$20
    PLB 

  code_00EBC3:
    PLY 
    JMP $&code_00EAB4
}

code_00EBC7 {
    AND #$FFF7
    ORA #$0080
    STA $0008, X
    LDA $0816
    CLC 
    ADC #$0030
    STA $00
    CLC 
    ADC #$0070
    STA $02
    LDA $0812
    STA $04
    CLC 
    ADC #$0100
    STA $06
    PLB 
    JMP $&code_00ECAB
}

code_00EBEE {
    PLB 
    PLP 
    RTL 
}

code_00EBF1 {
    PHP 
    PHB 
    REP #$20
    LDA $05D8
    BNE code_00EBEE
    LDY #$0000

  code_00EBFD:
    LDX $0402, Y
    BEQ code_00EBEE
    INY 
    INY 
    LDA $0006, X
    BIT #$0600
    BEQ code_00EBFD
    BIT #$0090
    BNE code_00EBFD
    BIT #$8000
    BEQ loc_00EC1F
    AND #$7FFF
    ORA #$0010
    STA $0006, X

  loc_00EC1F:
    STX $58
    PHY 
    PHB 
    LDA $7F0004, X
    TAY 
    SEP #$20
    LDA $7F0002, X
    PHA 
    PLB 
    LDA $0005, Y
    BMI loc_00EC38
    JMP $&code_00ECF4

  loc_00EC38:
    REP #$20
    LDA $0008, X
    BIT #$0008
    BNE code_00EBC7
    LDA $0005, Y
    ORA #$FF00
    CLC 
    ADC $0002, X
    STA $00
    LDA $0007, Y
    AND #$00FF
    CLC 
    ADC $00
    DEC 
    STA $02
    LDA $000A, X
    ASL 
    BMI loc_00EC82
    LDA $0003, Y
    BMI loc_00EC6A
    AND #$FF00
    BRA loc_00EC6D

  loc_00EC6A:
    ORA #$00FF

  loc_00EC6D:
    XBA 
    CLC 
    ADC $0000, X
    STA $04
    LDA $0006, Y
    AND #$00FF
    CLC 
    ADC $04
    DEC 
    STA $06
    BRA loc_00ECAA

  loc_00EC82:
    LDA $0003, Y
    BMI loc_00EC8C
    AND #$FF00
    BRA loc_00EC8F

  loc_00EC8C:
    ORA #$00FF

  loc_00EC8F:
    XBA 
    SEC 
    SBC $0000, X
    PHA 
    EOR #$FFFF
    STA $06
    LDA $0006, Y
    AND #$00FF
    CLC 
    ADC $01, S
    EOR #$FFFF
    INC 
    STA $04
    PLA 

  loc_00ECAA:
    PLB 
}

code_00ECAB {
    LDY #$0000

  loc_00ECAE:
    LDX $0402, Y
    BEQ loc_00ECF7
    INY 
    INY 
    LDA $0006, X
    BIT #$06E0
    BNE loc_00ECAE
    LDA $7F1026, X
    BNE loc_00ECAE
    LDA $7F000E, X
    CLC 
    ADC $0000, X
    CMP $06
    BCS loc_00ECAE
    CLC 
    ADC $7F0016, X
    DEC 
    CMP $04
    BCC loc_00ECAE
    LDA $7F0010, X
    CLC 
    ADC $0002, X
    CMP $02
    BCS loc_00ECAE
    CLC 
    ADC $7F0018, X
    DEC 
    CMP $00
    BCC loc_00ECAE
    JSR $&code_00EE7F
    BRA loc_00ECAE
}

code_00ECF4 {
    REP #$20
    PLB 

  loc_00ECF7:
    PLY 
    JMP $&code_00EBFD
}

code_00ECFB {
    PHY 
    STZ $08
    LDY $0004, X
    LDA $0006, X
    PHX 
    LDX $58
    BIT #$0008
    BEQ loc_00ED1B
    LDA $7F2018, X
    BEQ loc_00ED1B
    STA $000028, X
    STZ $000E, X
    INC $08

  loc_00ED1B:
    STZ $0C
    LDA $0008, X
    BIT #$0010
    BEQ loc_00ED2E
    INC $0C
    BIT #$0040
    BEQ loc_00ED2E
    INC $0C

  loc_00ED2E:
    LDA $0A10, Y
    BIT #$0080
    BEQ loc_00ED73
    LDA $30
    BIT #$0018
    BNE loc_00ED73
    LDA $0C
    BEQ loc_00ED61
    DEC 
    BNE loc_00ED73
    LDA $7F2016, X
    BNE loc_00ED54
    LDA #$*chunk_038000.code_03BB79
    STA $00002A, X
    LDA #$&chunk_038000.code_03BB79

  loc_00ED54:
    STA $000028, X
    STZ $000E, X
    STZ $001C, X
    STZ $001E, X

  loc_00ED61:
    LDA $0006, X
    ORA #$8000
    STA $0006, X
    PLX 
    LDA #$0025
    JSR $&code_00FED2
    PLY 
    RTS 

  loc_00ED73:
    LDY $0004, X
    LDA $0A10, Y
    BIT #$0800
    BEQ loc_00ED87
    LDA $0006, X
    ORA #$0010
    STA $0006, X

  loc_00ED87:
    PLX 
    LDA $0006, X
    ORA #$0040
    STA $0006, X
    LDY $0004, X
    JSR $&code_00EF8F
    LDA $0008, X
    BIT #$0004
    BNE loc_00EDE3
    LDA $0A10, Y
    BIT #$0100
    BEQ loc_00EDE3
    LDA $0A39, Y
    AND #$003E
    CMP #$0010
    BEQ loc_00EDD0
    CMP #$0012
    BEQ loc_00EDD0
    CMP #$0014
    BEQ loc_00EDD0
    CMP #$0016
    BEQ loc_00EDD0
    CMP #$0030
    BEQ loc_00EDD0
    CMP #$0032
    BEQ loc_00EDD0
    CMP #$0034
    BNE loc_00EDE3

  loc_00EDD0:
    LSR 
    STA $0AE8, Y
    LDA $0A10, Y
    BIT #$2000
    BNE loc_00EDE3
    COP [spawn_render_head] ( @chunk_038000.code_03BC0A, #$2001 )

  loc_00EDE3:
    COP [spawn_render_head] ( @chunk_038000.code_03B7BA, #$2001 )
    PHX 
    LDX $58
    LDA $000A, X
    STA $000A, Y
    PLX 
    PHX 
    LDX $58
    LDA $0C
    BEQ loc_00EE1B
    DEC 
    BNE loc_00EE48
    LDA $08
    BNE loc_00EE5E
    LDA $7F2014, X
    BNE loc_00EE48
    LDA #$*chunk_038000.code_03BB52
    STA $00002A, X
    LDA #$&chunk_038000.code_03BB52
    STA $000028, X
    STZ $000E, X
    BRA loc_00EE5E

  loc_00EE1B:
    LDA $0008, X
    BIT #$0080
    BNE loc_00EE48
    LDA $04
    CLC 
    ADC $06
    LSR 
    CLC 
    ADC $16
    LSR 
    STA $14
    LDA $00
    CLC 
    ADC $02
    LSR 
    STA $18
    COP [spawn_actor_head] ( @chunk_038000.code_03BB88, #$0000 )
    LDA $14
    STA $0000, Y
    LDA $18
    STA $0002, Y

  loc_00EE48:
    LDA $08
    BNE loc_00EE5E
    LDA $7F2014, X
    BEQ loc_00EE5E
    STA $0028, X
    STZ $000E, X
    STZ $001C, X
    STZ $001E, X

  loc_00EE5E:
    PLX 
    LDA $7F2012, X
    BEQ loc_00EE73
    STA $0028, X
    STZ $000E, X
    LDA #$0003
    JSR $&code_00FED2
    BRA loc_00EE76

  loc_00EE73:
    JSR $&code_00F1DE

  loc_00EE76:
    LDA #$0010
    STA $7F1026, X
    PLY 
    RTS 
}

code_00EE7F {
    PHY 
    PHX 
    LDX $58
    LDA $7F0008, X
    STA $0C
    LDA $0006, X
    PLX 
    BIT #$0200
    BEQ loc_00EE95
    JMP $&code_00EF15

  loc_00EE95:
    LDY $0C
    LDA $0A02, Y
    BEQ code_00EF15
    TAY 
    LDA $0000, Y
    SEC 
    SBC $0000, X
    BCS loc_00EEAA
    EOR #$FFFF
    INC 

  loc_00EEAA:
    CMP #$0020
    BCS loc_00EF23
    PHX 
    LDX $58
    LDA $7F1007, X
    AND #$00FF
    CMP #$0009
    BEQ loc_00EECD
    CMP #$000A
    BEQ loc_00EECD
    CMP #$000B
    BEQ loc_00EECD
    CMP #$000C
    BNE loc_00EF32

  loc_00EECD:
    LDA $7F2014, X
    BEQ loc_00EEE1
    STA $0028, X
    STZ $000E, X
    STZ $001C, X
    STZ $001E, X
    BRA loc_00EEFF

  loc_00EEE1:
    LDA $0008, X
    BIT #$0010
    BEQ loc_00EEFF
    BIT #$0040
    BNE loc_00EEFF
    LDA #$&chunk_038000.code_03BB52
    STA $000028, X
    LDA #$*chunk_038000.code_03BB52
    STA $00002A, X
    STZ $000E, X

  loc_00EEFF:
    PLX 
    LDA $0006, X
    ORA #$0081
    STA $0006, X
    LDA $7F2012, X
    STA $0028, X
    STZ $000E, X
    PLY 
    RTS 
}

code_00EF15 {
    LDA #$0220
    STA $0006, X
    LDA #$0000
    STA $0008, X
    BRA loc_00EF3F

  loc_00EF23:
    PHX 
    LDX $58
    LDA $7F1007, X
    AND #$00FF
    CMP #$0013
    BEQ loc_00EECD

  loc_00EF32:
    PLX 
    LDA #$0420
    STA $0006, X
    LDA #$0000
    STA $0008, X

  loc_00EF3F:
    PHX 
    LDX $58
    LDA $7F2014, X
    BEQ loc_00EF56
    STA $0028, X
    STZ $000E, X
    STZ $001C, X
    STZ $001E, X
    BRA loc_00EF74

  loc_00EF56:
    LDA $0008, X
    BIT #$0010
    BEQ loc_00EF74
    BIT #$0040
    BNE loc_00EF74
    LDA #$&chunk_038000.code_03BB52
    STA $000028, X
    LDA #$*chunk_038000.code_03BB52
    STA $00002A, X
    STZ $000E, X

  loc_00EF74:
    PLX 
    LDA $7F200A, X
    STA $0028, X
    LDA $7F200C, X
    STA $002A, X
    LDA #$0000
    STA $7F200A, X
    STZ $000E, X
    PLY 
    RTS 
}

code_00EF8F {
    PHX 
    LDA $0000, X
    STA $16
    LDA $0002, X
    STA $1A
    LDA $000A, X
    LDX $58
    EOR $000A, X
    BIT #$4000
    BNE loc_00EFB7
    LDA $7F1004, X
    AND #$01FF
    LSR 
    LSR 
    CLC 
    ADC $7F1004, X
    BRA loc_00EFBB

  loc_00EFB7:
    LDA $7F1004, X

  loc_00EFBB:
    AND #$01FF
    STA $0E
    LDA $7F1004, X
    AND #$FE00
    STA $10
    LDA $000A, X
    STA $0A9A, Y
    LDA $0B12
    BEQ loc_00EFD9
    LDA #$0081
    BRA loc_00EFE0

  loc_00EFD9:
    LDA $7F1007, X
    AND #$00FF

  loc_00EFE0:
    STA $12
    LDA $7F1006, X
    AND #$00FF
    BEQ loc_00EFF0
    AND $052C
    BNE loc_00F05C

  loc_00EFF0:
    LDA $7F1005, X
    AND #$003E
    BEQ loc_00F05C
    PHX 
    TAX 
    LDA $@word_00F124, X
    ORA $0A10, Y
    STA $0A10, Y
    LDA $@word_00F124, X
    BIT #$0002
    BEQ loc_00F01E
    LDA $03, S
    TAX 
    JSL $@chunk_038000.code_03C657
    BCS loc_00F01E
    LDA #$0078
    STA $7F1028, X

  loc_00F01E:
    PLX 
    LDA $7F1005, X
    AND #$003E
    BEQ loc_00F05C
    CMP #$0030
    BEQ loc_00F039
    CMP #$0032
    BEQ loc_00F044
    CMP #$0034
    BEQ loc_00F04C
    BRA loc_00F052

  loc_00F039:
    LDA $052D
    AND #$0007
    STA $0ADA, Y
    BRA loc_00F052

  loc_00F044:
    LDA #$0008
    STA $0ADA, Y
    BRA loc_00F052

  loc_00F04C:
    LDA #$0004
    STA $0ADA, Y

  loc_00F052:
    LDA $7F1008, X
    ORA $0A24, Y
    STA $0A24, Y

  loc_00F05C:
    TXA 
    STA $0A70, Y
    LDA $0C
    BEQ loc_00F06F
    LDA $7F0022, X
    TAX 
    LDA #$0000
    STA $0A70, Y

  loc_00F06F:
    LDA $0000, X
    SEC 
    SBC $16
    BPL loc_00F07B
    EOR #$FFFF
    INC 

  loc_00F07B:
    STA $0A7E, Y
    LDA $0002, X
    SEC 
    SBC $1A
    BPL loc_00F08A
    EOR #$FFFF
    INC 

  loc_00F08A:
    STA $0A8C, Y
    LDA $7F1020, X
    STA $0A62, Y
    PLX 
    LDA $0A10, Y
    BIT #$4000
    BNE loc_00F0F8
    SEP #$20
    LDA $12
    BEQ loc_00F0F8
    AND #$F8
    AND $7F1023, X
    BEQ loc_00F0D1
    LDA $7F1022, X
    BEQ loc_00F0BB
    LDA $12
    AND #$07
    CMP $7F1022, X
    BNE loc_00F0D1

  loc_00F0BB:
    REP #$20
    LSR $0E
    LDA $7F1023, X
    BIT #$0001
    BEQ loc_00F0D1
    LSR $0E
    BIT #$0002
    BEQ loc_00F0D1
    LSR $0E

  loc_00F0D1:
    SEP #$20
    LDA $12
    AND #$F8
    AND $7F1025, X
    BEQ loc_00F0F8
    LDA $7F1024, X
    BEQ loc_00F0ED
    LDA $12
    AND #$07
    CMP $7F1024, X
    BNE loc_00F0F8

  loc_00F0ED:
    REP #$20
    LDA $0E
    LSR $0E
    CLC 
    ADC $0E
    STA $0E

  loc_00F0F8:
    REP #$20
    LDA $0E
    AND #$01FF
    ORA $10
    STA $0A38, Y
    LDA $0B12
    BEQ loc_00F11F
    LDA $0A38, Y
    AND #$01FF
    CLC 
    ADC $0A46, Y
    STA $0A46, Y
    LDA $0006, X
    ORA #$0004
    STA $0006, X

  loc_00F11F:
    JSL $@chunk_038000.code_03C67C
    RTS 
}
---------------------------------------------

word_00F124 [
  #$0000   ;00
  #$0040   ;01
  #$0002   ;02
  #$0001   ;03
  #$4000   ;04
  #$0000   ;05
  #$1000   ;06
  #$0000   ;07
  #$0100   ;08
  #$0100   ;09
  #$0100   ;0A
  #$0100   ;0B
  #$0000   ;0C
  #$0000   ;0D
  #$0000   ;0E
  #$0000   ;0F
  #$0000   ;10
  #$0040   ;11
  #$0002   ;12
  #$0001   ;13
  #$4000   ;14
  #$0000   ;15
  #$1000   ;16
  #$0000   ;17
  #$0100   ;18
  #$0100   ;19
  #$0100   ;1A
  #$0000   ;1B
  #$0000   ;1C
  #$0000   ;1D
  #$0000   ;1E
  #$0000   ;1F
]

code_00F164 {
    LDY $0004, X
    LDA $0A10, Y
    BIT #$0002
    BNE loc_00F170
    RTS 

  loc_00F170:
    LDA $05C8
    BIT #$2000
    BEQ loc_00F179
    RTS 

  loc_00F179:
    LDA $0B12
    BEQ loc_00F17F
    RTS 

  loc_00F17F:
    CPY $070A
    BEQ loc_00F185
    RTS 

  loc_00F185:
    LDA $7F1028, X
    DEC 
    BMI loc_00F190
    STA $7F1028, X

  loc_00F190:
    LDA $000C, X
    BPL loc_00F196
    RTS 

  loc_00F196:
    LDA $7F0008, X
    TAY 
    TXA 
    CMP $0A02, Y
    BEQ loc_00F1A7
    CMP $0A08, Y
    BEQ loc_00F1A7
    RTS 

  loc_00F1A7:
    STZ $08
    LDA $7F1028, X
    BEQ loc_00F1B0
    RTS 

  loc_00F1B0:
    LDA $7F1000, X
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$003F
    CLC 
    ADC #$0002
    STA $08
    LDA #$0258
    STA $7F1028, X
    JSL $@chunk_038000.code_03C918
    LDA #$0003
    JSR $&code_00FED2
    LDA #$0010
    STA $7F1026, X
    PLA 
    PEA $&code_00EBC3-1
    RTS 
}

code_00F1DE {
    LDA $7F001C, X
    BNE loc_00F1F2
    LDA $0028, X
    STA $7F001C, X
    LDA $002A, X
    STA $7F001E, X

  loc_00F1F2:
    LDA #$&chunk_038000.code_03BBA2
    STA $0028, X
    LDA #$*chunk_038000.code_03BBA2
    STA $002A, X
    STZ $001C, X
    STZ $001E, X
    STZ $000E, X
    RTS 
}

code_00F208 {
    PHB 
    SEP #$20
    LDA $7F0002, X
    PHA 
    PLB 
    REP #$20
    JSR $&code_00F40D
    LDA $0000, X
    SEC 
    SBC $0014, X
    SEC 
    SBC $16
    STA $14
    LDA $0002, X
    SEC 
    SBC $0016, X
    SEC 
    SBC $1A
    STA $18
    LDA $000A, X
    STA $04
    LDA $7F1026, X
    BEQ loc_00F248
    DEC 
    STA $7F1026, X
    LSR 
    BCS loc_00F248
    LDA #$0E00
    STA $02
    BRA loc_00F24A

  loc_00F248:
    STZ $02

  loc_00F24A:
    LDA $0008, X
    BPL loc_00F252
    JMP $&code_00F2DA

  loc_00F252:
    LDA $7F0004, X
    CLC 
    ADC #$0008
    TAX 
    LDA $0000, X
    AND #$00FF
    STA $0E

  loc_00F263:
    LDA $04
    ASL 
    PHP 
    LDA $0004, X
    BCC loc_00F26E
    XBA 
    CLC 

  loc_00F26E:
    AND #$00FF
    ADC $18
    CMP #$00F0
    BCS loc_00F2D1
    SBC #$0010
    STA $0C01, Y
    LDA $0006, X
    EOR $04
    ORA $02
    STA $0C02, Y
    LDA $0002, X
    PLP 
    BPL loc_00F28F
    XBA 

  loc_00F28F:
    AND #$00FF
    CLC 
    ADC $14
    CMP #$0110
    BCS loc_00F2D2
    SBC #$000F
    SEP #$20
    STA $0C00, Y
    XBA 
    LSR 
    ROR $64
    LDA $0001, X
    LSR 
    ROR $64
    DEC $62
    BNE loc_00F2BA
    LDA $64
    STA ($60)
    INC $60
    LDA #$04
    STA $62

  loc_00F2BA:
    REP #$20
    INY 
    INY 
    INY 
    INY 
    CPY #$0200
    BEQ loc_00F2CF

  loc_00F2C5:
    TXA 
    CLC 
    ADC #$0007
    TAX 
    DEC $0E
    BNE loc_00F263

  loc_00F2CF:
    PLB 
    RTS 

  loc_00F2D1:
    PLP 

  loc_00F2D2:
    LDA #$E080
    STA $0C00, Y
    BRA loc_00F2C5
}

code_00F2DA {
    LDA $7F002E, X
    STA $4A
    LDA $7F0030, X
    STA $4C
    LDA $7F0004, X
    CLC 
    ADC #$0008
    TAX 
    LDA $0000, X
    AND #$00FF
    STA $0E

  code_00F2F7:
    LDA $04
    ASL 
    PHP 
    LDA $0004, X
    BCC loc_00F302
    XBA 
    CLC 

  loc_00F302:
    AND #$00FF
    ADC $18
    CMP #$00F0
    BCC loc_00F30F
    JMP $&code_00F390

  loc_00F30F:
    SBC #$0010
    STA $0C01, Y
    LDA $0006, X
    AND #$01FF
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ADC $4A
    STA ($0A)
    INC $0A
    INC $0A
    LDA $4C
    STA ($0A)
    INC $0A
    LDA $10
    ASL 
    STA $08
    LDA $0006, X
    EOR $04
    ORA $02
    AND #$FE00
    ORA $08
    STA $0C02, Y
    LDA $0002, X
    PLP 
    BPL loc_00F349
    XBA 

  loc_00F349:
    AND #$00FF
    CLC 
    ADC $14
    CMP #$0110
    BCS loc_00F391
    SBC #$000F
    SEP #$20
    STA $0C00, Y
    XBA 
    LSR 
    ROR $64
    LDA $0001, X
    LSR 
    ROR $64
    DEC $62
    BNE loc_00F374
    LDA $64
    STA ($60)
    INC $60
    LDA #$04
    STA $62

  loc_00F374:
    REP #$20
    INC $10
    INY 
    INY 
    INY 
    INY 
    CPY #$0200
    BEQ loc_00F38E

  loc_00F381:
    TXA 
    CLC 
    ADC #$0007
    TAX 
    DEC $0E
    BEQ loc_00F38E
    JMP $&code_00F2F7

  loc_00F38E:
    PLB 
    RTS 
}

code_00F390 {
    PLP 

  loc_00F391:
    LDA #$E080
    STA $0C00, Y
    BRA loc_00F381
}

code_00F399 {
    LDX #$0200

  loc_00F39C:
    LDA $7F0000, X
    BMI loc_00F400
    SEC 
    SBC $1A
    CMP #$00F0
    BCS loc_00F3F2
    SBC #$0010
    STA $0C01, Y
    LDA $7F0004, X
    STA $0C02, Y
    LDA $7F0002, X
    SEC 
    SBC $16
    CMP #$0110
    BCS loc_00F3F2
    SBC #$000F
    SEP #$20
    STA $0C00, Y
    XBA 
    LSR 
    ROR $64
    LDA $7F0006, X
    LSR 
    ROR $64
    DEC $62
    BNE loc_00F3E4
    LDA $64
    STA ($60)
    INC $60
    LDA #$04
    STA $62

  loc_00F3E4:
    REP #$20
    INY 
    INY 
    INY 
    INY 
    TXA 
    CLC 
    ADC #$0008
    TAX 
    BRA loc_00F39C

  loc_00F3F2:
    LDA #$E080
    STA $0C00, Y
    TXA 
    CLC 
    ADC #$0008
    TAX 
    BRA loc_00F39C

  loc_00F400:
    LDA #$FFFF
    STA $7F0200
    LDA #$0200
    STA $5E
    RTS 
}

code_00F40D {
    LDA $0008, X
    BIT #$4000
    BNE loc_00F416
    RTS 

  loc_00F416:
    PHX 
    PHY 
    TSC 
    STA $06
    LDA $0000, X
    SEC 
    SBC $0812
    SEC 
    SBC $0014, X
    AND #$FFF8
    STA $14
    LDA $0002, X
    SEC 
    SBC $0816
    SEC 
    SBC $0016, X
    AND #$FFF8
    STA $18
    LDA $000A, X
    AND #$E000
    TCS 
    STZ $02
    LDA $7F0004, X
    CLC 
    ADC #$0008
    TAY 
    LDA $0000, Y
    AND #$00FF
    STA $0E

  loc_00F455:
    TSC 
    ASL 
    ASL 
    LDA $0001, Y
    BCC loc_00F45F
    XBA 
    CLC 

  loc_00F45F:
    AND #$00FF
    ADC $14
    BMI loc_00F48F
    CMP #$0100
    BCS loc_00F48F
    LSR 
    LSR 
    LSR 
    STA $08
    LDA $0003, Y
    AND #$00FF
    CLC 
    ADC $18
    BMI loc_00F48F
    CMP #$00A0
    BCS loc_00F48F
    ASL 
    ASL 
    CLC 
    ADC $08
    ASL 
    TAX 
    TSC 
    EOR $0004, Y
    STA $7E4800, X

  loc_00F48F:
    TYA 
    CLC 
    ADC #$0005
    TAY 
    DEC $0E
    BNE loc_00F455
    LDX $06
    TXS 
    PLY 
    PLX 
    PLA 
    PLB 
    RTS 
}

code_00F4A1 {
    LDY $1C
    BEQ loc_00F4D2
    LDA $0A
    BIT #$4000
    BEQ loc_00F4B5
    LDA $0000, Y
    EOR #$FFFF
    INC 
    BRA loc_00F4B8

  loc_00F4B5:
    LDA $0000, Y

  loc_00F4B8:
    CLC 
    ADC $00
    STA $00
    LDA $0002, Y
    BMI loc_00F4D0
    DEC $34
    BPL loc_00F4D2
    INY 
    INY 
    INY 
    INY 
    LDA $0002, Y
    STA $34
    TYA 

  loc_00F4D0:
    STA $1C

  loc_00F4D2:
    LDY $1E
    BEQ loc_00F500
    LDA $0A
    BPL loc_00F4E3
    LDA $0000, Y
    EOR #$FFFF
    INC 
    BRA loc_00F4E6

  loc_00F4E3:
    LDA $0000, Y

  loc_00F4E6:
    CLC 
    ADC $02
    STA $02
    LDA $0002, Y
    BMI loc_00F4FE
    DEC $36
    BPL loc_00F500
    INY 
    INY 
    INY 
    INY 
    LDA $0002, Y
    STA $36
    TYA 

  loc_00F4FE:
    STA $1E

  loc_00F500:
    RTS 
}

code_00F501 {
    LDA $7F000A, X
    BNE loc_00F508
    RTS 

  loc_00F508:
    LDA $05C8
    BPL loc_00F50E
    RTS 

  loc_00F50E:
    LDA $05D8
    ORA $05DA
    ORA $05A6
    ORA $0ECE
    BEQ loc_00F51D
    RTS 

  loc_00F51D:
    LDA $06
    BIT #$0001
    BNE loc_00F58F
    LDA $0678
    CMP #$004D
    BEQ loc_00F535
    LDA $0676
    CMP #$004C
    BNE loc_00F535
    RTS 

  loc_00F535:
    LDA $00
    SEC 
    SBC #$0008
    SEC 
    SBC $0BA6
    STA $0014
    CMP #$0011
    BCC loc_00F54D
    CMP #$FFF0
    BCS loc_00F54D
    RTS 

  loc_00F54D:
    LDA $02
    SEC 
    SBC #$0010
    SEC 
    SBC $0BA8
    STA $0018
    CMP #$0011
    BCC loc_00F565
    CMP #$FFF0
    BCS loc_00F565
    RTS 

  loc_00F565:
    LDA $0014
    ORA $0018
    BNE loc_00F56E
    RTS 

  loc_00F56E:
    LDA $0014
    BEQ loc_00F58F
    BPL loc_00F579
    EOR #$FFFF
    INC 

  loc_00F579:
    CMP #$0009
    BCC loc_00F58F
    LDA $0018
    BEQ loc_00F58F
    BPL loc_00F589
    EOR #$FFFF
    INC 

  loc_00F589:
    CMP #$0009
    BCC loc_00F58F
    RTS 

  loc_00F58F:
    PHX 
    LDA $05A8
    STA $05C2
    ASL 
    TAX 
    LDA $@combat_map_table_01ABF7, X
    BEQ loc_00F601
    STA $05A6
    STZ $05B6
    LDA #$0120
    STA $05BA
    LDA #$0080
    STA $05BE
    SEP #$20
    PHX 
    LDX #$0002
    LDY #$&code_0084CB
    JSL $@code_008277
    PLX 
    REP #$20
    PLX 
    LDA $7F000A, X
    STA $05C6
    STZ $05CA
    STZ $05CC
    STZ $05CE
    STZ $05D0
    STZ $05D2
    LDA #$8000
    STA $05C8
    LDA $0678
    CMP #$004D
    BEQ loc_00F5F3
    LDA $0676
    CMP #$004C
    BNE loc_00F5F3
    STZ $0676
    STZ $097C

  loc_00F5F3:
    PHX 
    LDA #$0801
    TRB $06
    JSL $@chunk_048000.code_04F9D2
    JSL $@chunk_048000.code_04FAF3

  loc_00F601:
    REP #$20
    PLX 
    RTS 
}

code_00F605 {
    PHP 
    REP #$20
    STZ $0EF4
    STZ $0EF6
    LDX $05AA
    LDA $@script_meta_028000, X
    BEQ loc_00F687
    STA $4A
    LDA #$0082
    STA $4C
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BEQ loc_00F687
    JSL $@chunk_048000.code_0481EE
    STY $0EF4
    BRA loc_00F64F

  loc_00F631:
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BEQ loc_00F687
    CMP #$00FC
    BEQ loc_00F663
    LDX $0EF6
    JSL $@chunk_048000.code_0481EE
    TYA 
    STA $0026, X
    TXA 
    STA $0024, Y

  loc_00F64F:
    TYX 
    JSR $&code_00F75E
    STX $0EF6
    LDA $0006, X
    BIT #$0400
    BEQ loc_00F631
    JSR $&code_00F9BD
    BRA loc_00F631

  loc_00F663:
    INC $4A
    LDX $0EEE
    JSL $@chunk_048000.code_0481EE
    LDA $0026, X
    PHA 
    TYA 
    STA $0026, X
    TXA 
    STA $0024, Y
    PLA 
    STA $0026, Y
    TAX 
    TYA 
    STA $0024, X
    TYX 
    JSR $&code_00F75E
    BRA loc_00F631

  loc_00F687:
    STZ $0544
    PLP 
    RTL 
}

code_00F68C {
    PHP 
    REP #$20
    STZ $0EF4
    STZ $0EF6
    LDX #$0000
    LDA $@chunk_038000.addr_list_038000, X
    STA $4A
    LDA #$0083
    STA $4C
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BNE loc_00F6B0
    JMP $&code_00F751

  loc_00F6B0:
    JSL $@chunk_048000.code_0481EE
    STY $0EF4
    TYX 
    JSR $&code_00F8EA
    JSR $&code_00F9A4

  loc_00F6BE:
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BEQ loc_00F6E7
    JSL $@chunk_048000.code_0481EE
    TYA 
    STA $0026, X
    TXA 
    STA $0024, Y
    TYX 

  loc_00F6D5:
    JSR $&code_00F8EA
    LDA $0006, X
    BIT #$0400
    BEQ loc_00F6BE
    JSR $&code_00FABA
    BCS loc_00F6D5
    BRA loc_00F6BE

  loc_00F6E7:
    TXY 
    LDA $05C6
    ASL 
    TAX 
    LDA $@chunk_038000.addr_list_038000, X
    BEQ loc_00F74E
    STA $4A
    LDA #$0083
    STA $4C
    LDA #$0008
    STA $5A
    TYX 

  loc_00F700:
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BEQ loc_00F71F
    JSL $@chunk_048000.code_0481EE
    TYA 
    STA $0026, X
    TXA 
    STA $0024, Y
    TYX 
    JSR $&code_00F8EA
    JSR $&code_00FB05
    BCC loc_00F700

  loc_00F71F:
    TXY 
    LDX $05AA
    LDA $@script_meta_028000, X
    BEQ loc_00F74E
    STA $4A
    LDA #$0082
    STA $4C
    TYX 

  loc_00F731:
    LDA [$4A]
    AND #$00FF
    CMP #$00FF
    BEQ loc_00F74D
    JSL $@chunk_048000.code_0481EE
    TYA 
    STA $0026, X
    TXA 
    STA $0024, Y
    TYX 
    JSR $&code_00F75E
    BRA loc_00F731

  loc_00F74D:
    TXY 

  loc_00F74E:
    STY $0EF6
}

code_00F751 {
    STZ $0544
    JSL $@chunk_048000.code_04FB85
    JSL $@chunk_048000.code_04FBFE
    PLP 
    RTL 
}

code_00F75E {
    LDY #$0000
    LDA [$4A], Y
    AND #$00FF
    CMP #$00FE
    BNE loc_00F76E
    JMP $&code_00F844

  loc_00F76E:
    CMP #$00FD
    BNE loc_00F776
    JMP $&code_00F84D

  loc_00F776:
    AND #$00C1
    XBA 
    ORA $0E22
    STA $000A, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0000, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0002, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    STA $0004, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    STA $7F000A, X
    INY 

  code_00F7AE:
    LDA [$4A], Y
    STA $46
    INY 
    INY 
    LDA [$4A], Y
    STA $48
    INY 
    LDA [$4A], Y
    STA $42
    STA $7F0000, X
    INY 
    INY 
    LDA [$4A], Y
    AND #$00FF
    STA $44
    STA $7F0002, X
    INY 
    TYA 
    CLC 
    ADC $4A
    STA $4A

  code_00F7D5:
    LDY #$0000
    LDA [$46], Y
    AND #$00FF
    STA $7F000C, X
    STZ $0010, X
    INY 
    LDA [$46], Y
    STA $0006, X
    INY 
    INY 
    LDA [$46], Y
    STA $0008, X
    INY 
    INY 
    TYA 
    CLC 
    ADC $46
    STA $0028, X
    LDA $48
    STA $002A, X
    LDA $44
    BEQ loc_00F807
    CMP $4C
    BNE loc_00F80A

  loc_00F807:
    JSR $&code_00FB41

  loc_00F80A:
    PHD 
    TXA 
    TCD 
    JSL $@chunk_048000.code_04FC71
    LDA $00
    CLC 
    ADC #$0008
    STA $00
    STZ $0E
    JSL $@chunk_048000.code_04FCE6
    LDA $06
    BIT #$2000
    BNE loc_00F839
    LDA $7F0012, X
    BEQ loc_00F839
    BIT #$0001
    BNE loc_00F839
    LDA $00
    CLC 
    ADC #$0008
    STA $00

  loc_00F839:
    LDA $08
    BIT #$0020
    BEQ loc_00F842
    COP [solid_on]

  loc_00F842:
    PLD 
    RTS 
}

code_00F844 {
    INY 
    STZ $0000, X
    STZ $0002, X
    BRA loc_00F868
}

code_00F84D {
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0000, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0002, X
    INY 

  loc_00F868:
    LDA [$4A], Y
    AND #$00FF
    STA $0022, X
    INY 
    STZ $0004, X

  code_00F874:
    LDA [$4A], Y
    STA $46
    INY 
    INY 
    LDA [$4A], Y
    STA $48
    INY 
    TYA 
    CLC 
    ADC $4A
    STA $4A
    LDY #$0000
    LDA [$46], Y
    AND #$00FF
    STA $7F000C, X
    STZ $0010, X
    INY 
    LDA [$46], Y
    STA $0006, X
    INY 
    INY 
    LDA [$46], Y
    STA $0008, X
    INY 
    INY 
    TYA 
    CLC 
    ADC $46
    STA $0028, X
    LDA $48
    STA $002A, X
    LDA $0E22
    STA $000A, X
    LDA #$&spritemap_12C000
    STA $7F0000, X
    LDA #$*spritemap_12C000
    STA $7F0002, X
    PHD 
    TXA 
    TCD 
    JSL $@chunk_048000.code_04FC71
    LDA $00
    CLC 
    ADC #$0008
    STA $00
    STZ $0E
    LDA #$0000
    STA $7F000A, X
    JSL $@chunk_048000.code_04FCE6
    LDA $08
    BIT #$0020
    BEQ loc_00F8E8
    COP [solid_on]

  loc_00F8E8:
    PLD 
    RTS 
}

code_00F8EA {
    STZ $00
    LDY #$0000
    LDA [$4A], Y
    AND #$00FF
    CMP #$00FE
    BNE loc_00F8FC
    JMP $&code_00F94E

  loc_00F8FC:
    CMP #$00FC
    BCC loc_00F90E
    INC $00
    CMP #$00FD
    BNE loc_00F90B
    JMP $&code_00F94E

  loc_00F90B:
    LDA #$0000

  loc_00F90E:
    AND #$00C1
    XBA 
    ORA $0E22
    STA $000A, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    STA $0004, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0860
    STA $0000, X
    INY 
    LDA [$4A], Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0862
    STA $0002, X
    INY 
    LDA $00
    BNE loc_00F94B
    JMP $&code_00F7AE

  loc_00F94B:
    JMP $&code_00F874
}

code_00F94E {
    INY 
    LDA $5A
    STA $0004, X
    INC $5A
    INC $5A
    SEC 
    SBC #$0003
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0862
    STA $0002, X
    LDA #$0020
    CLC 
    ADC $0860
    STA $0000, X
    LDA $0E22
    ORA #$0100
    STA $000A, X
    LDA $00
    BNE loc_00F981
    JMP $&code_00F7AE

  loc_00F981:
    LDA [$4A], Y
    STA $46
    INY 
    INY 
    LDA [$4A], Y
    STA $48
    INY 
    TYA 
    CLC 
    ADC $4A
    STA $4A
    LDA #$0000
    STA $42
    STA $7F0000, X
    STA $44
    STA $7F0002, X
    JMP $&code_00F7D5
}

code_00F9A4 {
    LDY #$0000
    LDA $0000, X
    SEC 
    SBC #$0008
    STA $05BA
    LDA $0002, X
    SEC 
    SBC #$0010
    STA $05BE
    BRA loc_00F9D6
}

code_00F9BD {
    LDY #$0002
    LDA $05BC
    ORA $05C0
    BNE loc_00F9D6
    LDY #$0000
    LDA $05BA
    ORA $05BE
    BNE loc_00F9D6
    JMP $&code_00FA5E

  loc_00F9D6:
    LDA $05BA, Y
    CLC 
    ADC #$0008
    STA $0000, X
    SEC 
    SBC $0860
    SEC 
    SBC #$0080
    BPL loc_00F9EF
    LDA #$0000
    BRA loc_00F9FF

  loc_00F9EF:
    CLC 
    ADC #$0100
    CMP $0864
    BCC loc_00F9FB
    LDA $0864

  loc_00F9FB:
    SEC 
    SBC #$0100

  loc_00F9FF:
    CLC 
    ADC $0860
    STA $080A
    STA $0812
    LDA $05BE, Y
    CLC 
    ADC #$0010
    STA $0002, X
    SEC 
    SBC $0862
    SEC 
    SBC #$0070
    BPL loc_00FA22
    LDA #$0000
    BRA loc_00FA32

  loc_00FA22:
    CLC 
    ADC $085A
    CMP $0866
    BCC loc_00FA2E
    LDA $0866

  loc_00FA2E:
    SEC 
    SBC $085A

  loc_00FA32:
    CLC 
    ADC $0862
    STA $080E
    STA $0816
    LDA $05B6, Y
    STA $000C, X
    LDA $05BC
    ORA $05C0
    BEQ loc_00FA55
    LDA $0022, X
    BIT #$0001
    BEQ loc_00FA55
    DEC $0022, X

  loc_00FA55:
    LDA #$0000
    STA $05BA, Y
    STA $05BE, Y
}

code_00FA5E {
    STX $0EEE
    LDA $0000, X
    SEC 
    SBC #$0008
    STA $0BA6
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0BB2
    LDA $0002, X
    SEC 
    SBC #$0010
    STA $0BA8
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0BB4
    LDA $000C, X
    STA $0BAA
    STZ $09FE
    STZ $0A00
    STZ $0BBA
    STZ $0BBC
    STZ $0BBE
    JSL $@chunk_0B8000.code_0BEC5A
    LDA $0022, X
    BIT #$0002
    BNE loc_00FAAD
    LDA $000A, X
    ORA #$0E00
    STA $000A, X

  loc_00FAAD:
    LDA $0022, X
    STA $0BB0
    AND #$0001
    STA $0022, X
    RTS 
}

code_00FABA {
    LDY $0004, X
    JSL $@chunk_08D15C.code_08E9B4
    JSL $@chunk_08D15C.code_08EEBD
    JSL $@chunk_0B8000.code_0BF355
    JSL $@chunk_0B8000.code_0BF5E1
    JSL $@chunk_0B8000.code_0BF65C
    JSL $@chunk_0B8000.code_0BF62F
    LDA $060E
    XBA 
    AND $&chunk_018000.word_01CC89, Y
    BEQ loc_00FB03
    LDA $060E
    AND $&chunk_018000.word_01CC89, Y
    BNE loc_00FAEF
    LDA $0006, X
    ORA #$0080
    STA $0006, X

  loc_00FAEF:
    LDA $0B0E
    STA $7F100C, X
    LDA #$0258
    STA $7F1028, X
    JSL $@chunk_038000.code_03CE41
    CLC 
    RTS 

  loc_00FB03:
    SEC 
    RTS 
}

code_00FB05 {
    JSL $@chunk_0B8000.code_0BF2C1
    LDY $0004, X
    TXA 
    STA $0A00, Y
    TYA 
    SEC 
    SBC #$0008
    STA $7F0008, X
    LDA $&chunk_018000.word_01CC89, Y
    TSB $05C8
    LDA $05D4
    CLC 
    ADC #$000A
    STA $05D4
    LDA #$0000
    STA $7F100C, X
    LDA $0008, X
    BIT #$0004
    BNE loc_00FB3F
    JSL $@chunk_048000.code_04812A
    LSR 
    LSR 
    RTS 

  loc_00FB3F:
    CLC 
    RTS 
}

code_00FB41 {
    PHX 
    LDY #$0000
    JSR $&code_00FB55
    BCS loc_00FB53
    JSR $&code_00FC0B
    JSR $&code_00FCE5
    JSR $&code_00FE4B

  loc_00FB53:
    PLX 
    RTS 
}

code_00FB55 {
    LDA $42
    BNE loc_00FB5C
    JMP $&code_00FBE6

  loc_00FB5C:
    STA $46
    LDA $44
    STA $48
    LDA #$007E
    STA $7F0002, X
    LDA #$7000
    CLC 
    ADC $9D
    STA $7F0000, X
    STA $99
    LDA [$46], Y
    INY 
    INY 
    CMP #$FFFF
    BEQ loc_00FBD3
    STA $42
    LDA [$46], Y
    STA $44
    INY 
    JSL $@chunk_048000.code_04843D
    LDA $05B0
    LSR 
    BCC loc_00FBA3
    LDA $0008, X
    BIT #$0004
    BNE loc_00FBA3
    LDA $9D
    STA $9F
    CLC 
    ADC #$0C00
    STA $9D
    BRA loc_00FBAC

  loc_00FBA3:
    LDA $9D
    STA $9F
    CLC 
    ADC $95
    STA $9D

  loc_00FBAC:
    LDA [$46], Y
    AND #$000F
    STA $7F101C, X
    STA $34
    LDA [$46], Y
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $7F101A, X
    STA $36
    INY 
    LDA [$46], Y
    AND #$00FF
    STA $7F0006, X
    STA $38
    INY 

  loc_00FBD3:
    LDA $000A, X
    AND #$0100
    BNE loc_00FBDE
    STZ $0541

  loc_00FBDE:
    ASL 
    ASL 
    ASL 
    ASL 
    STA $3A
    CLC 
    RTS 
}

code_00FBE6 {
    LDA #$007E
    STA $7F0002, X
    LDA #$7000
    CLC 
    ADC $9F
    STA $7F0000, X
    LDA $34
    STA $7F101C, X
    LDA $36
    STA $7F101A, X
    LDA $38
    STA $7F0006, X
    SEC 
    RTS 
}

code_00FC0B {
    LDA [$46], Y
    INY 
    INY 
    CMP #$FFFF
    BEQ loc_00FC7B
    STA $04
    BIT #$0080
    BNE loc_00FC7C
    XBA 
    STA $42
    XBA 
    AND #$003F
    PHA 
    LDA [$46], Y
    STA $43
    INY 
    INY 

  loc_00FC29:
    LDA [$46], Y
    INY 
    AND #$000E
    PHA 
    XBA 
    STA $A1
    LDA $04
    BIT #$0040
    BNE loc_00FC3C
    STZ $A1

  loc_00FC3C:
    PLA 
    SEC 
    SBC $01, S
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $42
    TAX 
    PLA 
    LDA [$46], Y
    INY 
    INY 
    PHY 
    PHA 
    AND #$0E00

  loc_00FC52:
    STA $A3
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$3900
    TAY 
    LDA $44
    XBA 
    AND #$FF00
    CLC 
    ADC #$007E
    STA $0526
    PLA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    DEC 
    JSR $0524
    PLY 

  loc_00FC7B:
    RTS 

  loc_00FC7C:
    DEY 
    AND #$003F
    STA $02
    LDA #$0000
    PHA 
    LDA $0004, X
    STA $00
    LDX $02
    LDA $@addr_list_00FCCA, X
    STA $42
    LDA $@addr_list_00FCCA+2, X
    STA $44
    LDA $05B0
    LSR 
    BCC loc_00FC29
    LDA [$46], Y
    INY 
    AND #$000E
    PHA 
    XBA 
    STA $A1
    LDA $04
    BIT #$0040
    BNE loc_00FCB2
    STZ $A1

  loc_00FCB2:
    PLA 
    SEC 
    SBC $01, S
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $42
    TAX 
    PLA 
    LDA [$46], Y
    INY 
    INY 
    PHY 
    PHA 
    LDA $00
    XBA 
    BRA loc_00FC52
}
---------------------------------------------

addr_list_00FCCA [
  @palette_1675AB   ;00
  @palette_1676AB   ;01
  @palette_1677AB   ;02
  @palette_166FAB   ;03
  @palette_1670AB   ;04
  @palette_1671AB   ;05
  @palette_1672AB   ;06
  @palette_1673AB   ;07
  @palette_1674AB   ;08
]

code_00FCE5 {
    LDA [$46], Y
    CMP #$FFFF
    BNE loc_00FCEF
    JMP $&code_00FD84

  loc_00FCEF:
    JSR $&code_00FDF9
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $A5
    PLA 
    CLC 
    ADC #$5000
    STA $00
    JSR $&code_00FDF9
    LSR 
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $A7
    PLA 
    CLC 
    ADC #$4000
    CLC 
    ADC $3A
    STA $02
    JSR $&code_00FDF9
    PHA 
    AND #$1FFF
    STA $04
    PLA 
    BIT #$2000
    BNE loc_00FD87
    LDA [$46], Y
    STA $42
    INY 
    INY 
    LDA [$46], Y
    STA $44
    INY 

  loc_00FD30:
    LDX #$0543
    JSL $@chunk_048000.code_048F31
    BCC loc_00FD42
    LDX #$5000
    STX $99
    JSL $@chunk_048000.code_04843D

  loc_00FD42:
    LDA $00
    EOR #$0200
    EOR #$FFFF
    INC 
    AND #$03FF
    CMP $04
    BCC loc_00FD54
    LDA $04

  loc_00FD54:
    STA $06

  loc_00FD56:
    JSR $&code_00FE03
    LDA $04
    SEC 
    SBC $06
    BEQ loc_00FD86
    STA $04
    CMP #$0200
    BMI loc_00FD6A
    LDA #$0200

  loc_00FD6A:
    STA $06
    LDA $00
    CLC 
    ADC #$0400
    AND #$FC00
    STA $00
    LDA $02
    CLC 
    ADC #$0200
    AND #$FE00
    STA $02
    BRA loc_00FD56
}

code_00FD84 {
    INY 
    INY 

  loc_00FD86:
    RTS 

  loc_00FD87:
    LDA [$46], Y
    INY 
    AND #$00FF
    TAX 
    LDA $@addr_list_00FD9C, X
    STA $42
    LDA $@addr_list_00FD9C+2, X
    STA $44
    BRA loc_00FD30
}
---------------------------------------------

addr_list_00FD9C [
  @bitmap_076E15   ;00
  @bitmap_115A80   ;01
  @bitmap_07164C   ;02
  @bitmap_120000   ;03
  @bitmap_100000   ;04
  @bitmap_0835C5   ;05
  @bitmap_124ED5   ;06
  @bitmap_0672B0   ;07
  @bitmap_056563   ;08
  @bitmap_045EAA   ;09
  @bitmap_0444F9   ;0A
  @bitmap_082000   ;0B
  @bitmap_042B26   ;0C
  @bitmap_0532E4   ;0D
  @bitmap_054C54   ;0E
  @bitmap_0410A2   ;0F
  @bitmap_0E3F22   ;10
  @bitmap_0860EF   ;11
  @bitmap_0E540D   ;12
  @bitmap_0F64F3   ;13
  @bitmap_104C69   ;14
  @bitmap_0E1514   ;15
  @bitmap_065C54   ;16
  @bitmap_0E0000   ;17
  @bitmap_072C6E   ;18
  @bitmap_0F5100   ;19
  @bitmap_1148A9   ;1A
  @bitmap_070000   ;1B
  @bitmap_084B5C   ;1C
  @bitmap_0F148B   ;1D
  @bitmap_0E68F6   ;1E
]

code_00FDF9 {
    LDA [$46], Y
    INY 
    AND #$00FF
    XBA 
    LSR 
    LSR 
    RTS 
}

code_00FE03 {
    SEP #$20
    LDA #$18
    STA $BBAD0
    LDA #$01
    STA $DMAP0
    LDA #$7E
    STA $A1B0
    LDX $00
    STX $A1T0L
    LDX $02
    STX $VMADDL
    LDX $06
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    REP #$20
    LDA $00
    CLC 
    ADC #$0200
    STA $A1T0L
    LDA $02
    CLC 
    ADC #$0100
    STA $VMADDL
    LDX $06
    STX $DAS0L
    SEP #$20
    LDA #$01
    STA $MDMAEN
    REP #$20
    RTS 
}

code_00FE4B {
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $9F
    CLC 
    ADC #$7000
    TAY 
    CLC 
    ADC $0000, Y
    DEC 
    DEC 
    TAX 
    TYA 
    CLC 
    ADC $0000, X
    TAX 
    LDA $A3
    ORA $A7
    STA $A7
    LDA $A1
    BEQ loc_00FE78
    ORA $A5
    STA $A5
    BRA loc_00FE89

  loc_00FE78:
    LDA $A5
    AND #$01FF
    PHA 
    LDA $0012, X
    AND #$0E00
    ORA $01, S
    STA $A5
    PLA 

  loc_00FE89:
    LDA $A5
    CMP $A7
    BEQ loc_00FEBA

  loc_00FE8F:
    TXA 
    CLC 
    ADC #$000C
    TAX 
    LDA $0000, X
    AND #$00FF
    TAY 

  loc_00FE9C:
    LDA $0006, X
    SEC 
    SBC $A5
    CLC 
    ADC $A7
    STA $0006, X
    TXA 
    CLC 
    ADC #$0007
    TAX 
    DEY 
    BNE loc_00FE9C
    INX 
    LDA $0000, X
    CMP #$FFFF
    BNE loc_00FE8F

  loc_00FEBA:
    PLB 
    LDA $A5
    AND #$01FF
    STA $A5
    LDA $A7
    AND #$01FF
    STA $A7
    RTS 
}

code_00FECA {
    SEP #$20
    STA $0879
    REP #$20
    RTS 
}

code_00FED2 {
    SEP #$20
    STA $0878
    REP #$20
    RTS 
}