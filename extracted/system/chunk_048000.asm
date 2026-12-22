?BANK 04

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0A8000'
?INCLUDE 'chunk_0B8000'
?INCLUDE 'map_meta'
?INCLUDE 'string_table_0FB654'
?INCLUDE 'unk13_list_0CEDA8'
?INCLUDE 'unk17_table_018000'
?INCLUDE 'unk36_list_10D000'

!L_INIDISP                      002100
!L_NMITIMEN                     004200
!L_WRMPYA                       004202
!L_WRMPYB                       004203
!L_RDNMI                        004210
!L_RDMPYL                       004216
!L_RDMPYH                       004217
!INIDISP                        2100
!OAMADDL                        2102
!BGMODE                         2105
!BG1SC                          2107
!BG2SC                          2108
!BG3SC                          2109
!BG1HOFS                        210D
!BG1VOFS                        210E
!BG3HOFS                        2111
!BG3VOFS                        2112
!VMAIN                          2115
!VMADDL                         2116
!CGADD                          2121
!TM                             212C
!TS                             212D
!TMW                            212E
!TSW                            212F
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132
!APUIO0                         2140
!APUIO1                         2141
!APUIO2                         2142
!APUIO3                         2143
!WRDIVL                         4204
!WRDIVB                         4206
!MDMAEN                         420B
!RDDIVL                         4214
!RDMPYL                         4216
!RDMPYH                         4217
!DMAP0                          4300
!BBAD0                          4301
!A1T0L                          4302
!A1B0                           4304
!DAS0L                          4305

---------------------------------------------

code_048000 {
    PHP 
    SEP #$20
    PHA 
    PHY 
    LDA $L_RDNMI

  loc_048009:
    LDA $L_RDNMI
    BPL loc_048009
    LDA $L_RDNMI
    REP #$20
    LDA $0566
    AND #$000F
    BEQ loc_048020
    STZ $0566

  loc_048020:
    LDA $0568
    AND #$000F
    BEQ loc_04802B
    STZ $0568

  loc_04802B:
    LDA $0566
    AND #$3F00
    STA $0560
    LDA $0566
    BPL loc_048041
    TAY 
    LDA $067C
    TSB $0560
    TYA 

  loc_048041:
    XBA 
    TAY 
    BPL loc_04804C
    LDA $067A
    TSB $0560
    TYA 

  loc_04804C:
    ASL 
    BPL loc_048057
    TAY 
    LDA $067E
    TSB $0560
    TYA 

  loc_048057:
    ASL 
    BPL loc_048062
    TAY 
    LDA $0682
    TSB $0560
    TYA 

  loc_048062:
    ASL 
    BPL loc_04806D
    TAY 
    LDA $0684
    TSB $0560
    TYA 

  loc_04806D:
    XBA 
    LSR 
    LSR 
    BCC loc_048078
    LDA $0680
    TSB $0560

  loc_048078:
    LDA $0560
    AND $056A
    STA $056A
    AND $056C
    STA $056C
    BNE loc_0480A7
    LDA #$001E
    STA $0570

  loc_04808F:
    LDA $056A
    TRB $0560
    LDA $056E
    TRB $0560
    LDA $0560
    STA $0562
    SEP #$20
    PLY 
    PLA 
    PLP 
    RTL 

  loc_0480A7:
    DEC $0570
    BPL loc_04808F
    LDA $056C
    TRB $056A
    LDA #$0007
    STA $0570
    BRA loc_04808F
}

code_0480BA {
    PHP 
    SEP #$20
    PHA 
    LDA $L_RDNMI
    LDA #$81
    STA $L_NMITIMEN
    PLA 
    PLP 
    RTL 
}

code_0480CB {
    PHP 
    SEP #$20
    PHA 
    LDA #$01
    STA $L_NMITIMEN
    PLA 
    PLP 
    RTL 
}

code_0480D8 {
    PHP 
    SEP #$20
    PHA 
    LDA #$00
    STA $L_INIDISP
    PLA 
    PLP 
    RTL 
}

code_0480E5 {
    PHP 
    SEP #$20
    PHA 
    LDA #$80
    STA $L_INIDISP
    PLA 
    PLP 
    RTL 
}

code_0480F2 {
    JSL $@code_048000
    DEC 
    BNE code_0480F2
    RTL 
}

code_0480FA {
    STA $L_WRMPYA
    XBA 
    STA $L_WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $L_RDMPYH
    XBA 
    LDA $L_RDMPYL
    RTL 
}

code_048111 {
    STY $WRDIVL
    STA $WRDIVB
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $RDMPYH
    XBA 
    LDA $RDMPYL
    LDY $RDDIVL
    RTL 
}

code_04812A {
    PHP 
    PHX 
    PHY 
    SEP #$20
    LDX #$000F
    LDA #$00
    XBA 
    CLC 

  loc_048136:
    LDA $052A, X
    ADC $0529, X
    STA $0529, X
    DEX 
    BNE loc_048136
    LDX #$0010

  loc_048145:
    INC $0529, X
    BNE loc_04814D
    DEX 
    BNE loc_048145

  loc_04814D:
    LDA $052A
    PLY 
    PLX 
    PLP 
    RTL 
}

code_048154 {
    PHP 
    PHY 
    REP #$20
    STZ $0047
    LDY #$FFFF
    SEC 

  loc_04815F:
    INC $0047
    SBC #$03E8
    BCS loc_04815F
    ADC #$03E8
    DEC $0047
    ASL $0047
    ASL $0047
    ASL $0047
    ASL $0047
    SEC 

  loc_04817A:
    INC $0047
    SBC #$0064
    BCS loc_04817A
    ADC #$0064
    DEC $0047
    SEP #$20
    LDY #$FFFF
    SEC 

  loc_04818E:
    INY 
    SBC #$0A
    BCS loc_04818E
    ADC #$0A
    STA $0046
    TYA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $0046
    STA $0046
    REP #$20
    LDA $0046
    PLY 
    PLP 
    RTL 
}

code_0481AB {
    PHP 
    PHD 
    REP #$20
    LDA #$0F00
    STA $56
    TCD 
    LDX #$0000
    LDA #$1000

  loc_0481BB:
    STA $00, X
    INX 
    INX 
    CLC 
    ADC #$0038
    CPX #$0090
    BNE loc_0481BB
    STZ $0EF4
    STZ $0EF6
    LDA #$1000
    TCD 
    LDA #$0000
    TAX 

  loc_0481D6:
    STA $00, X
    STA $7F1000, X
    STA $7F2000, X
    STA $7F3000, X
    INX 
    INX 
    CPX #$0FC0
    BNE loc_0481D6
    PLD 
    PLP 
    RTL 
}

code_0481EE {
    LDA #$0000
    TCD 
    LDA ($56)
    BEQ loc_048206
    TAY 
    LDA #$0000
    STA ($56)
    SEP #$20
    INC $56
    INC $56
    REP #$20
    CLC 
    RTL 

  loc_048206:
    SEC 
    LDY #$1FC0
    RTL 
}

code_04820B {
    SEP #$20
    DEC $56
    DEC $56
    REP #$20
    TXA 
    STA ($56)
    RTL 
}

code_048217 {
    LDA $0856
    STA $BG3HOFS
    LDA $0857
    AND #$01
    STA $BG3HOFS
    LDA $0858
    STA $BG3VOFS
    LDA $0859
    AND #$01
    STA $BG3VOFS
    LDA $085E
    BMI loc_048249
    LDX #$0000
    LDY #$0000
    JSR $&code_04825C
    LDX #$0002
    LDY #$0002
    BRA loc_048258

  loc_048249:
    LDX #$0002
    LDY #$0000
    JSR $&code_04825C
    LDX #$0000
    LDY #$0002

  loc_048258:
    JSR $&code_04825C
    RTL 
}

code_04825C {
    LDA $0812, X
    STA $BG1HOFS, Y
    LDA $0813, X
    AND #$03
    STA $BG1HOFS, Y
    LDA $0816, X
    STA $BG1VOFS, Y
    LDA $0817, X
    AND #$03
    STA $BG1VOFS, Y
    RTS 
}

code_048279 {
    PHP 
    PHX 
    SEP #$20
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDA #$7E
    STA $A1B0
    LDA #$81
    STA $VMAIN
    LDX #$3A00
    JSR $&code_0482B1
    LDX #$3C10
    JSR $&code_0482B1
    LDA #$80
    STA $VMAIN
    LDX #$3B08
    JSR $&code_0482B1
    LDX #$3D18
    JSR $&code_0482B1
    PLX 
    PLP 
    RTL 
}

code_0482B1 {
    REP #$20
    LDA $7E0100, X
    BEQ loc_048318
    STX $A1T0L
    STA $VMADDL
    SEP #$20
    LDY #$0040
    STY $DAS0L
    LDA #$01
    STA $MDMAEN
    REP #$20
    LDA $7E0102, X
    STA $VMADDL
    SEP #$20
    LDY #$0040
    STY $DAS0L
    LDA #$01
    STA $MDMAEN
    REP #$20
    LDA $7E0104, X
    STA $VMADDL
    SEP #$20
    LDY #$0040
    STY $DAS0L
    LDA #$01
    STA $MDMAEN
    REP #$20
    LDA $7E0106, X
    STA $VMADDL
    SEP #$20
    LDY #$0040
    STY $DAS0L
    LDA #$01
    STA $MDMAEN
    LDA #$00
    STA $7E0100, X
    STA $7E0101, X

  loc_048318:
    SEP #$20
    RTS 
}

code_04831B {
    STZ $CGADD
    STZ $DMAP0
    LDA #$22
    STA $BBAD0
    LDX #$3800
    STX $A1T0L
    LDA #$7E
    STA $A1B0
    LDX #$0200
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    LDA $7F0C2E
    STA $COLDATA
    LDA $7F0C2F
    STA $COLDATA
    LDA $7F0C30
    STA $COLDATA
    RTL 
}

code_048352 {
    PEI ($00)
    LDX #$E080
    STX $00
    LDX #$0000
    STX $OAMADDL
    LDA #$08
    STA $DMAP0
    LDA #$04
    STA $BBAD0
    STZ $A1B0
    LDX #$0001
    STX $A1T0L
    LDX #$0200
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    PLX 
    STX $00
    LDX #$0000
    STX $OAMADDL
    STZ $DMAP0
    LDX #$0C00
    STX $A1T0L
    LDX $0E20
    BNE loc_048395
    RTL 

  loc_048395:
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    LDX #$0100
    STX $OAMADDL
    LDX #$0E00
    STX $A1T0L
    LDX #$0020
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    RTL 
}

code_0483B5 {
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDY $0E26
    BEQ loc_0483DF
    LDX #$0000
    LDY #$4000
    STY $VMADDL
    JSR $&code_048418
    LDX #$0000
    LDY #$4100
    STY $VMADDL
    JSR $&code_048418
    STY $0E26

  loc_0483DF:
    LDX #$097E
    STX $2A

  loc_0483E4:
    LDY $0000, X
    BEQ loc_048412
    STY $DAS0L
    LDY $0002, X
    STY $VMADDL
    LDY $0004, X
    STY $A1T0L
    LDA $0006, X
    STA $A1B0
    LDA #$01
    STA $MDMAEN
    REP #$20
    STZ $0000, X
    TXA 
    CLC 
    ADC #$0008
    TAX 
    SEP #$20
    BRA loc_0483E4

  loc_048412:
    LDA #$06
    TRB $0EE2
    RTL 
}

code_048418 {
    LDY $0E26, X
    BEQ loc_04843C
    STY $A1T0L
    INC $0E27, X
    INC $0E27, X
    LDA $0E28, X
    STA $A1B0
    LDY #$0040
    STY $DAS0L
    LDA #$01
    STA $MDMAEN
    INX 
    INX 
    INX 
    BRA code_048418

  loc_04843C:
    RTS 
}

code_04843D {
    PHP 
    PHB 
    PHX 
    PHY 
    REP #$20
    LDA [$42]
    INC $42
    INC $42
    STA $95
    CLC 
    ADC $99
    STA $97
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDX #$0300
    STX $91
    STX $93
    LDA #$20

  loc_04845F:
    STA ($91)
    INC $91
    BNE loc_04845F
    LDA #$EF
    STA $91
    LDA #$80
    STA $8F
    LDX $99
    LDY #$0000

  loc_048472:
    LDA [$42], Y
    AND $8F
    STA $9B
    LSR $8F
    BCC loc_04847F
    ROR $8F
    INY 

  loc_04847F:
    LDA $9B
    BNE loc_0484A4
    JSR $&code_0484B8
    STA $93
    JSR $&code_048511
    INC 
    INC 

  loc_04848D:
    XBA 
    LDA ($93)
    INC $93
    STA ($91)
    INC $91
    STA $0000, X
    INX 
    CPX $97
    BEQ loc_0484B3
    XBA 
    DEC 
    BNE loc_04848D
    BRA loc_048472

  loc_0484A4:
    JSR $&code_0484B8
    STA $0000, X
    INX 
    STA ($91)
    INC $91
    CPX $97
    BNE loc_048472

  loc_0484B3:
    PLY 
    PLX 
    PLB 
    PLP 
    RTL 
}

code_0484B8 {
    LDA $8F
    BMI loc_04850B
    ASL 
    BMI loc_048504
    ASL 
    BMI loc_0484FD
    ASL 
    BMI loc_0484F0
    ASL 
    BMI loc_0484E3
    ASL 
    BMI loc_0484DC
    ASL 
    BMI loc_0484D5
    REP #$20
    LDA [$42], Y
    XBA 
    BRA loc_0484EB

  loc_0484D5:
    REP #$20
    LDA [$42], Y
    XBA 
    BRA loc_0484EA

  loc_0484DC:
    REP #$20
    LDA [$42], Y
    XBA 
    BRA loc_0484E9

  loc_0484E3:
    REP #$20
    LDA [$42], Y
    XBA 
    LSR 

  loc_0484E9:
    LSR 

  loc_0484EA:
    LSR 

  loc_0484EB:
    LSR 
    INY 
    SEP #$20
    RTS 

  loc_0484F0:
    REP #$20
    LDA [$42], Y
    XBA 
    ASL 

  loc_0484F6:
    ASL 

  loc_0484F7:
    ASL 
    INY 
    XBA 
    SEP #$20
    RTS 

  loc_0484FD:
    REP #$20
    LDA [$42], Y
    XBA 
    BRA loc_0484F6

  loc_048504:
    REP #$20
    LDA [$42], Y
    XBA 
    BRA loc_0484F7

  loc_04850B:
    LDA [$42], Y
    INY 
    SEP #$20
    RTS 
}

code_048511 {
    LDA $8F
    CMP #$10
    BCC loc_048533
    LSR 
    LSR 
    LSR 
    LSR 
    STA $8F
    XBA 
    LDA [$42], Y
    XBA 
    REP #$20
    LSR 
    BCS loc_04852D
    LSR 
    BCS loc_04852D
    LSR 
    BCS loc_04852D
    LSR 

  loc_04852D:
    SEP #$20
    XBA 
    AND #$0F
    RTS 

  loc_048533:
    LSR 
    BCS loc_04855F
    LSR 
    BCS loc_048552
    LSR 
    BCS loc_048546
    LDA #$80
    STA $8F
    LDA [$42], Y
    INY 
    AND #$0F
    RTS 

  loc_048546:
    LDA #$40
    STA $8F
    REP #$20
    LDA [$42], Y
    XBA 
    ASL 
    BRA loc_04856B

  loc_048552:
    LDA #$20
    STA $8F
    REP #$20
    LDA [$42], Y
    XBA 
    ASL 
    ASL 
    BRA loc_04856B

  loc_04855F:
    LDA #$10
    STA $8F
    REP #$20
    LDA [$42], Y
    XBA 
    ASL 
    ASL 
    ASL 

  loc_04856B:
    INY 
    SEP #$20
    XBA 
    AND #$0F
    RTS 
}

code_048572 {
    PHP 
    SEP #$20
    LDX #$0000
    STX $40
    STX $0558
    JSR $&code_048D2E

  code_048580:
    JSR $&code_048D23
    CMP #$00
    BEQ loc_0485B7
    PEA $&code_048580-1
    ASL 
    BCC loc_048590
    JMP $&code_0485CC

  loc_048590:
    ASL 
    BCC loc_048596
    JMP $&code_0486F7

  loc_048596:
    ASL 
    BCC loc_04859C
    JMP $&code_048724

  loc_04859C:
    ASL 
    BCC loc_0485A2
    JMP $&code_04880C

  loc_0485A2:
    ASL 
    BCC loc_0485A8
    JMP $&code_048A7F

  loc_0485A8:
    ASL 
    BCC loc_0485AE
    JMP $&code_048C7C

  loc_0485AE:
    ASL 
    BCC loc_0485B4
    JMP $&code_048C80

  loc_0485B4:
    JMP $&code_048CF0

  loc_0485B7:
    LDA $05A5
    BNE loc_0485C4
    JSR $&code_048FDB
    JSR $&code_049046
    PLP 
    RTL 

  loc_0485C4:
    JSR $&code_048D95
    STZ $05A5
    BRA code_048580
}

code_0485CC {
    PHP 
    REP #$20
    JSR $&code_048D23
    XBA 
    STA $0800
    JSR $&code_048D23
    XBA 
    ASL 
    STA $0802
    JSR $&code_048D23
    STA $0804
    LDX #$0042
    JSR $&code_048EBE
    LDA $0804
    BEQ loc_048605
    CMP #$0010
    BEQ loc_048610
    CMP #$0020
    BEQ loc_04861B
    CMP #$0030
    BEQ loc_04862D
    CMP #$0040
    BEQ loc_04863F
    BRA loc_048651

  loc_048605:
    LDX #$053A
    JSL $@code_048F31
    BCS loc_048660
    BRA loc_04864F

  loc_048610:
    LDX #$053D
    JSL $@code_048F31
    BCS loc_048660
    BRA loc_04864F

  loc_04861B:
    CLC 
    ADC #$0020
    STA $0804
    LDX #$0540
    JSL $@code_048F31
    BCS loc_048660
    BRA loc_04864F

  loc_04862D:
    CLC 
    ADC #$0020
    STA $0804
    LDX #$0543
    JSL $@code_048F31
    BCS loc_048660
    BRA loc_04864F

  loc_04863F:
    CLC 
    ADC #$0020
    STA $0804
    LDX #$0546
    JSL $@code_048F31
    BCS loc_048660

  loc_04864F:
    PLP 
    RTS 

  loc_048651:
    STZ $053B
    STZ $053E
    STZ $0541
    STZ $0544
    STZ $0547

  loc_048660:
    LDA $0804
    CMP #$00FF
    BEQ loc_0486B6
    ASL $0800
    BCS loc_048680
    LDX #$5000
    STX $99
    JSL $@code_04843D
    LDX #$5000
    STX $42
    LDA #$007E
    STA $44

  loc_048680:
    LDA $0804
    XBA 
    CLC 
    ADC #$0000
    STA $VMADDL
    LDA $42
    CLC 
    ADC $0800
    STA $A1T0L
    LDA $0802
    SEC 
    SBC $0800
    STA $DAS0L
    SEP #$20
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDA $44
    STA $A1B0
    LDA #$01
    STA $MDMAEN
    PLP 
    RTS 

  loc_0486B6:
    ASL $0800
    BCS loc_0486CE
    LDX #$5000
    STX $99
    JSL $@code_04843D
    LDX #$5000
    STX $42
    LDA #$007E
    STA $44

  loc_0486CE:
    SEP #$20
    LDX #$0000
    STX $VMADDL
    LDA #$00
    STA $DMAP0
    LDA #$19
    STA $BBAD0
    LDX $42
    STX $A1T0L
    LDA $44
    STA $A1B0
    LDX #$4000
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    PLP 
    RTS 
}

code_0486F7 {
    PHP 
    REP #$20
    JSR $&code_048D23
    ASL 
    STA $0800
    JSR $&code_048D23
    ASL 
    STA $0802
    JSR $&code_048D23
    ASL 
    STA $0804
    LDX #$0042
    JSR $&code_048EBE
    LDX #$3800
    STX $46
    LDA #$007E
    STA $48
    JSR $&code_048F5A
    PLP 
    RTS 
}

code_048724 {
    PHP 
    REP #$20
    JSR $&code_048D23
    XBA 
    PHA 
    AND #$7FFF
    LSR 
    LSR 
    STA $0800
    JSR $&code_048D23
    XBA 
    LSR 
    LSR 
    STA $0802
    JSR $&code_048D23
    XBA 
    LSR 
    LSR 
    STA $0804
    JSR $&code_048D23
    STA $0806
    LDX #$0042
    JSR $&code_048EBE
    LDA #$0001
    AND $0806
    BEQ loc_048769
    LDX #$0549
    JSL $@code_048F31
    BCS loc_048769
    LDA #$0001
    TRB $0806

  loc_048769:
    LDA #$0002
    AND $0806
    BEQ loc_048780
    LDX #$054C
    JSL $@code_048F31
    BCS loc_048780
    LDA #$0002
    TRB $0806

  loc_048780:
    LDA #$0004
    AND $0806
    BEQ loc_048797
    LDX #$054F
    JSL $@code_048F31
    BCS loc_048797
    LDA #$0004
    TRB $0806

  loc_048797:
    LDA $0806
    BEQ loc_0487ED
    LDA $01, S
    BMI loc_0487A9
    LDX #$5000
    STX $99
    JSL $@code_04843D

  loc_0487A9:
    LSR $0806
    BCC loc_0487CB
    LDX #$5000
    STX $42
    LDA #$007E
    STA $44
    LDX #$2000
    STX $46
    LDA #$007E
    STA $48
    JSR $&code_048F5A
    LDX #$0000
    JSR $&code_048F88

  loc_0487CB:
    LSR $0806
    BCC loc_0487ED
    LDX #$5000
    STX $42
    LDA #$007E
    STA $44
    LDX #$2800
    STX $46
    LDA #$007E
    STA $48
    JSR $&code_048F5A
    LDX #$0002
    JSR $&code_048F88

  loc_0487ED:
    LSR $0806
    BCC loc_048809
    LDX #$5000
    STX $42
    LDA #$007E
    STA $44
    LDX #$3000
    STX $46
    LDA #$007E
    STA $48
    JSR $&code_048F5A

  loc_048809:
    PLA 
    PLP 
    RTS 
}

code_04880C {
    STZ $0800
    STZ $0801
    JSR $&code_048D23
    STA $0806
    LDX #$0042
    JSR $&code_048EBE
    LDA $0806
    BIT #$04
    BNE loc_048864
    AND #$7F
    BEQ loc_04885C
    LDA #$01
    AND $0806
    BEQ loc_04883E
    LDX #$0552
    JSL $@code_048F31
    BCS loc_04883E
    LDA #$01
    TRB $0806

  loc_04883E:
    LDA #$02
    AND $0806
    BEQ loc_048853
    LDX #$0555
    JSL $@code_048F31
    BCS loc_048853
    LDA #$02
    TRB $0806

  loc_048853:
    LDA $0806
    AND #$7F
    BEQ loc_048894
    BRA loc_048864

  loc_04885C:
    LDA $0806
    BMI loc_048864
    STZ $0553

  loc_048864:
    REP #$20
    LDA [$42]
    INC $42
    AND #$00FF
    XBA 
    STA $00
    LDA [$42]
    INC $42
    AND #$00FF
    XBA 
    STA $02
    SEP #$20
    LDA $0806
    BIT #$04
    BEQ loc_048886
    JMP $&code_048994

  loc_048886:
    AND #$7F
    BNE loc_04888D
    JMP $&code_04894B

  loc_04888D:
    LDA $0806
    BMI loc_0488E7
    BRA loc_048895

  loc_048894:
    RTS 

  loc_048895:
    REP #$20
    LDA [$42]
    STA $0802
    SEP #$20
    LDA $0806
    BIT #$01
    BEQ loc_0488CF
    LDX #$0000
    JSR $&code_0488D6
    LDA $0806
    BIT #$02
    BEQ loc_0488D5
    LDX #$A000
    STX $42
    LDA #$7E
    STA $44
    LDX #$D000
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A
    LDX #$0002
    JSR $&code_0490F1
    BRA loc_0488D5

  loc_0488CF:
    LDX #$0002
    JSR $&code_0488D6

  loc_0488D5:
    RTS 
}

code_0488D6 {
    JSR $&code_0490F1
    REP #$20
    LDA $082E, X
    STA $99
    JSL $@code_04843D
    SEP #$20
    RTS 

  loc_0488E7:
    LDA $01
    XBA 
    LDA $03
    JSL $@code_0480FA
    STZ $0802
    STA $0803
    LDA $0806
    BIT #$01
    BEQ loc_048930
    LDX #$A000
    STX $46
    LDA #$7E
    STA $48
    LDX #$0000
    JSR $&code_048940
    LDA $0806
    BIT #$02
    BEQ loc_04893F
    LDX #$A000
    STX $42
    LDA #$7E
    STA $44
    LDX #$D000
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A
    LDX #$0002
    JSR $&code_0490F1
    BRA loc_04893F

  loc_048930:
    LDX #$D000
    STX $46
    LDA #$7E
    STA $48
    LDX #$0002
    JSR $&code_048940

  loc_04893F:
    RTS 
}

code_048940 {
    JSR $&code_0490F1
    REP #$20
    JSR $&code_048F5A
    SEP #$20
    RTS 
}

code_04894B {
    LDA $0806
    BPL loc_04895C
    LDX $42
    STX $A1T0L
    LDA $44
    STA $A1B0
    BRA loc_048970

  loc_04895C:
    LDX #$A000
    STX $99
    JSL $@code_04843D
    LDX #$A000
    STX $A1T0L
    LDA #$7E
    STA $A1B0

  loc_048970:
    STZ $VMAIN
    LDX #$0000
    STX $VMADDL
    LDA #$00
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDX #$4000
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    LDA #$80
    STA $VMAIN
    RTS 
}

code_048994 {
    LDA $0806
    BMI loc_0489E5
    BRA loc_04899B

  loc_04899B:
    REP #$20
    LDA [$42]
    STA $0802
    SEP #$20
    LDA $0806
    BIT #$01
    BEQ loc_0489D2
    INC $0558
    LDX #$F000
    JSR $&code_0489DA
    LDA $0806
    BIT #$02
    BEQ loc_048A34
    LDX #$F000
    STX $42
    LDA #$7E
    STA $44
    LDX #$F800
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A
    BRA loc_048A34

  loc_0489D2:
    LDX #$F800
    JSR $&code_0489DA
    BRA loc_048A34
}

code_0489DA {
    REP #$20
    STX $99
    JSL $@code_04843D
    SEP #$20
    RTS 

  loc_0489E5:
    LDA $01
    XBA 
    LDA $03
    JSL $@code_0480FA
    STZ $0802
    STA $0803
    LDA $0806
    BIT #$01
    BEQ loc_048A28
    INC $0558
    LDX #$F000
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A
    LDA $0806
    BIT #$02
    BEQ loc_048A34
    LDX #$F000
    STX $42
    LDA #$7E
    STA $44
    LDX #$F800
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A
    BRA loc_048A34

  loc_048A28:
    LDX #$F800
    STX $46
    LDA #$7E
    STA $48
    JSR $&code_048F5A

  loc_048A34:
    LDA $0806
    BIT #$01
    BEQ loc_048A45
    LDX #$7800
    CLC 
    JSR $&code_048A51
    LDA $0806

  loc_048A45:
    BIT #$02
    BEQ loc_048A50
    LDX #$7C00
    SEC 
    JSR $&code_048A51

  loc_048A50:
    RTS 
}

code_048A51 {
    LDA #$80
    STA $VMAIN
    STX $VMADDL
    LDA #$7E
    STA $A1B0
    LDX #$F000
    BCC loc_048A66
    LDX #$F800

  loc_048A66:
    STX $A1T0L
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDX #$0800
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    RTS 
}

code_048A7F {
    JSR $&code_048D23
    CMP #$00
    BEQ loc_048AA1
    CMP #$FF
    BEQ loc_048A95
    CMP #$FC
    BEQ loc_048A99
    CMP #$FD
    BEQ loc_048A9D
    INY 
    INY 
    RTS 

  loc_048A95:
    JSR $&code_048D91
    RTS 

  loc_048A99:
    JSR $&code_048E00
    RTS 

  loc_048A9D:
    JSR $&code_048E8B
    RTS 

  loc_048AA1:
    JSR $&code_048D23
    STA $05A5
    JSR $&code_048D23
    PHY 
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@unk13_list_0CEDA8, X
    SEC 
    SBC #$&unk13_list_0CEDA8
    TAX 
    SEP #$20
    LDA $@unk13_list_0CEDA8, X
    STA $00
    STA $0596
    LDA $@unk13_list_0CEDA8+5, X
    BPL loc_048ADF
    LDA $00
    LSR 
    AND #$01
    PHA 
    PHP 
    LDA $00
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $00
    PLA 

  loc_048ADF:
    LDA $00
    STA $TM
    STA $TMW
    LDA $@unk13_list_0CEDA8+1, X
    STA $00
    STA $0597
    STA $05A1
    LDA $@unk13_list_0CEDA8+5, X
    BPL loc_048B0C
    LDA $00
    LSR 
    AND #$01
    PHA 
    PHP 
    LDA $00
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $00
    PLA 

  loc_048B0C:
    LDA $00
    STA $TS
    STA $TSW
    LDA $@unk13_list_0CEDA8+2, X
    STA $CGWSEL
    STA $0598
    LDA $@unk13_list_0CEDA8+3, X
    STA $00
    STA $0599
    STA $05A2
    LDA $@unk13_list_0CEDA8+5, X
    BPL loc_048B43
    LDA $00
    LSR 
    AND #$01
    PHA 
    PHP 
    LDA $00
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $00
    PLA 

  loc_048B43:
    LDA $00
    STA $CGADSUB
    LDA $@unk13_list_0CEDA8+4, X
    AND #$30
    STA $0E23
    LDA $@unk13_list_0CEDA8+4, X
    STZ $0843
    STZ $0845
    LDY #$2000
    ROR 
    BCC loc_048B64
    STY $0842

  loc_048B64:
    ROR 
    BCC loc_048B6A
    STY $0844

  loc_048B6A:
    ROR 
    ROR 
    ROR 
    ROR 
    ROR 
    LDY #$00E0
    BCC loc_048B77
    LDY #$0100

  loc_048B77:
    STY $085A
    ROR 
    BCS loc_048B82
    LDA #$01
    TSB $0845

  loc_048B82:
    REP #$20
    LDA $0842
    CMP $0846
    BEQ loc_048B8F
    STZ $054A

  loc_048B8F:
    STA $0846
    LDA $0844
    CMP $0848
    BEQ loc_048B9D
    STZ $054D

  loc_048B9D:
    STA $0848
    SEP #$20
    LDA $@unk13_list_0CEDA8+5, X
    STA $00
    AND #$C0
    STA $085E
    BMI loc_048BD0
    LDA $00
    AND #$03
    CLC 
    ADC #$20
    STA $BG1SC
    STA $05A3
    LDA $00
    LSR 
    LSR 
    AND #$03
    CLC 
    ADC #$30
    STA $BG2SC
    STA $059B
    STA $05A4
    BRA loc_048BEF

  loc_048BD0:
    LDA $00
    AND #$03
    CLC 
    ADC #$30
    STA $BG1SC
    STA $059B
    STA $05A4
    LDA $00
    LSR 
    LSR 
    AND #$03
    CLC 
    ADC #$20
    STA $BG2SC
    STA $05A3

  loc_048BEF:
    LDA $00
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$03
    CLC 
    ADC #$78
    STA $BG3SC
    LDA $@unk13_list_0CEDA8+6, X
    STA $BGMODE
    STA $059A
    LDA #$01
    STA $084A
    STA $084E
    LDA $00
    BIT #$40
    BEQ loc_048C3E
    REP #$20
    TXY 
    LDA $@unk13_list_0CEDA8+7, X
    AND #$00FF
    ASL 
    TAX 
    LDA $@chunk_018000.unk29_list_01C3B9, X
    STA $084C
    TYX 
    LDA $@unk13_list_0CEDA8+8, X
    AND #$00FF
    ASL 
    TAX 
    LDA $@chunk_018000.unk29_list_01C3B9, X
    STA $0850
    SEP #$20
    TYX 
    BRA loc_048C52

  loc_048C3E:
    LDA $@unk13_list_0CEDA8+7, X
    JSR $&code_048C6E
    STY $084C
    LDA $@unk13_list_0CEDA8+8, X
    JSR $&code_048C6E
    STY $0850

  loc_048C52:
    LDA $@unk13_list_0CEDA8+9, X
    STA $080D
    STA $059E
    STZ $080C
    LDA $@unk13_list_0CEDA8+A, X
    STA $0811
    STA $059F
    STZ $0810
    PLY 
    RTS 
}

code_048C6E {
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    PHA 
    LDA $02, S
    AND #$0F
    STA $02, S
    PLY 
    RTS 
}

code_048C7C {
    INY 
    INY 
    INY 
    RTS 
}

code_048C80 {
    JSR $&code_048D23
    STA $086E
    JSR $&code_048D23
    STA $0870
    LDX #$0042
    JSR $&code_048EBE
    LDA $0872
    CMP $0870
    SEC 
    BEQ loc_048C9C
    RTS 

  loc_048C9C:
    LDX #$055D
    JSL $@code_048F31
    BCS loc_048CA6
    RTS 

  loc_048CA6:
    LDA $0874
    BEQ loc_048CB6
    LDA #$F2
    STA $APUIO0
    LDA #$20
    JSL $@code_0480F2

  loc_048CB6:
    LDA #$F0
    STA $APUIO0

  loc_048CBB:
    LDA $APUIO0
    BNE loc_048CBB
    LDA #$02
    JSL $@code_0480F2
    LDA #$FF
    STA $APUIO0
    LDA #$02
    JSL $@code_0480F2
    LDX $42
    STX $4E
    LDX $44
    STX $50
    JSL $@code_049111
    LDA #$01
    STA $0874
    LDA #$03
    JSL $@code_0480F2
    LDA $086E
    STA $APUIO0
    CLC 
    RTS 
}

code_048CF0 {
    JSR $&code_048D23
    INY 
    INY 
    CMP #$01
    BEQ loc_048D13
    LDX #$0042
    JSR $&code_048EBE
    LDX #$055A
    JSL $@code_048F31
    BCS loc_048D09
    RTS 

  loc_048D09:
    LDX #$7000
    STX $99
    JSL $@code_04843D
    RTS 

  loc_048D13:
    LDX #$0042
    JSR $&code_048EBE
    LDX #$4800
    STX $99
    JSL $@code_04843D
    RTS 
}

code_048D23 {
    PHP 
    SEP #$20
    LDA #$00
    XBA 
    LDA [$3C], Y
    INY 
    PLP 
    RTS 
}

code_048D2E {
    REP #$20
    LDX $40
    LDA $@addr_list_048D8B, X
    STA $3C
    LDA $@addr_list_048D8B+2, X
    STA $3E
    LDY #$0000

  loc_048D41:
    REP #$20
    LDA [$3C], Y
    BMI loc_048D7B
    INY 
    INY 
    CMP $05A8
    BNE loc_048D51
    SEP #$20
    RTS 

  loc_048D51:
    SEP #$20
    JSR $&code_048D23
    CMP #$00
    BEQ loc_048D41
    ASL 
    BCS loc_048D73
    ASL 
    BCS loc_048D73
    ASL 
    BCS loc_048D72
    ASL 
    BCS loc_048D75
    ASL 
    BCS loc_048D76
    ASL 
    BCS loc_048D76
    ASL 
    BCS loc_048D74
    ASL 
    BCS loc_048D73

  loc_048D72:
    INY 

  loc_048D73:
    INY 

  loc_048D74:
    INY 

  loc_048D75:
    INY 

  loc_048D76:
    INY 
    INY 
    INY 
    BRA loc_048D51

  loc_048D7B:
    SEP #$20
    LDA $40
    CLC 
    ADC #$03
    STA $40
    CMP #$06
    BCC code_048D2E
    INY 
    INY 
    RTS 
}
---------------------------------------------

addr_list_048D8B [
  @map_meta.mapMeta_list   ;00
  @map_meta.mapmeta_0004   ;01
]

code_048D91 {
    JSR $&code_048D23
    INY 
}

code_048D95 {
    PHA 
    LDX #$0000
    STX $40

  loc_048D9B:
    REP #$20
    LDX $40
    LDA $@addr_list_048D8B, X
    STA $3C
    LDA $@addr_list_048D8B+2, X
    STA $3E
    LDY #$0000

  loc_048DAE:
    REP #$20
    LDA [$3C], Y
    BMI loc_048DF1
    INY 
    INY 
    SEP #$20

  loc_048DB8:
    LDA [$3C], Y
    INY 
    CMP #$00
    BEQ loc_048DAE
    ASL 
    BCS loc_048DD8
    ASL 
    BCS loc_048DD8
    ASL 
    BCS loc_048DD7
    ASL 
    BCS loc_048DDA
    ASL 
    BCS loc_048DE0
    ASL 
    BCS loc_048DDB
    ASL 
    BCS loc_048DD9
    ASL 
    BCS loc_048DD8

  loc_048DD7:
    INY 

  loc_048DD8:
    INY 

  loc_048DD9:
    INY 

  loc_048DDA:
    INY 

  loc_048DDB:
    INY 

  loc_048DDC:
    INY 
    INY 
    BRA loc_048DB8

  loc_048DE0:
    LDA [$3C], Y
    INY 
    CMP #$FE
    BNE loc_048DDC
    LDA [$3C], Y
    INY 
    INY 
    CMP $01, S
    BNE loc_048DB8
    PLA 
    RTS 

  loc_048DF1:
    SEP #$20
    LDA $40
    CLC 
    ADC #$03
    STA $40
    CMP #$06
    BCC loc_048D9B
    PLA 
    RTS 
}

code_048E00 {
    JSR $&code_048D23
    STA $0872
    INY 
    PHY 
    PEI ($40)
    PEI ($3C)
    PEI ($3E)
    LDX #$0000
    STX $40

  loc_048E13:
    REP #$20
    LDX $40
    LDA $@addr_list_048D8B, X
    STA $3C
    LDA $@addr_list_048D8B+2, X
    STA $3E
    LDY #$0000

  loc_048E26:
    REP #$20
    LDA [$3C], Y
    BMI loc_048E5D
    CMP #$7FFF
    BEQ loc_048E6C
    INY 
    INY 
    SEP #$20

  loc_048E35:
    LDA [$3C], Y
    INY 
    CMP #$00
    BEQ loc_048E26
    ASL 
    BCS loc_048E55
    ASL 
    BCS loc_048E55
    ASL 
    BCS loc_048E54
    ASL 
    BCS loc_048E57
    ASL 
    BCS loc_048E58
    ASL 
    BCS loc_048E58
    ASL 
    BCS loc_048E56
    ASL 
    BCS loc_048E55

  loc_048E54:
    INY 

  loc_048E55:
    INY 

  loc_048E56:
    INY 

  loc_048E57:
    INY 

  loc_048E58:
    INY 
    INY 
    INY 
    BRA loc_048E35

  loc_048E5D:
    SEP #$20
    LDA $40
    CLC 
    ADC #$03
    STA $40
    CMP #$06
    BCC loc_048E13
    BRA loc_048E80

  loc_048E6C:
    SEP #$20
    INY 
    INY 

  loc_048E70:
    INY 
    JSR $&code_048C80
    BCC loc_048E80
    LDA $0870
    CMP #$FF
    BNE loc_048E70
    STZ $0870

  loc_048E80:
    PLY 
    STY $3E
    PLY 
    STY $3C
    PLY 
    STY $40
    PLY 
    RTS 
}

code_048E8B {
    LDA [$3C], Y
    BMI loc_048EA0
    REP #$20
    AND #$007F
    CLC 
    ADC #$01F4
    JSL $@chunk_008000.code_00DC12
    BCS loc_048EAF
    BRA loc_048EB4

  loc_048EA0:
    REP #$20
    AND #$007F
    CLC 
    ADC #$01F4
    JSL $@chunk_008000.code_00DC12
    BCS loc_048EB4

  loc_048EAF:
    SEP #$20
    INY 
    INY 
    RTS 

  loc_048EB4:
    SEP #$20
    INY 
    JSR $&code_048D23
    JSR $&code_048D95
    RTS 
}

code_048EBE {
    PHP 
    REP #$20
    LDA [$3C], Y
    INY 
    INY 
    STA $0000, X
    LDA [$3C], Y
    INY 
    STA $0002, X
    LDA $0001, X
    AND #$007F
    PHA 
    EOR $0001, X
    ASL 
    ORA #$0080
    ORA $01, S
    STA $0001, X
    PLA 
    SEP #$20
    LDA $40
    CMP #$03
    BEQ loc_048F09
    LDA $0002, X
    CLC 
    ADC #$8D
    CMP #$98
    BCS loc_048EF9
    STA $0002, X
    PLP 
    RTS 

  loc_048EF9:
    CLC 
    ADC #$28
    STA $0002, X
    LDA $0001, X
    AND #$7F
    STA $0001, X
    PLP 
    RTS 

  loc_048F09:
    LDA #$C4
    CMP #$98
    BCS loc_048F1E
    LDA $0002, X
    CLC 
    ADC #$C4
    CMP #$98
    BCS loc_048EF9
    STA $0002, X
    PLP 
    RTS 

  loc_048F1E:
    LDA $0002, X
    CLC 
    ADC #$C4
    STA $0002, X
    LDA $0001, X
    AND #$7F
    STA $0001, X
    PLP 
    RTS 
}

code_048F31 {
    PHP 
    REP #$20
    LDA $42
    CMP $0000, X
    BNE loc_048F49
    SEP #$20
    LDA $44
    CMP $0002, X
    BNE loc_048F49
    REP #$20
    PLP 
    CLC 
    RTL 

  loc_048F49:
    SEP #$20
    LDA $44
    STA $0002, X
    REP #$20
    LDA $42
    STA $0000, X
    PLP 
    SEC 
    RTL 
}

code_048F5A {
    PHP 
    PHX 
    PHY 
    SEP #$20
    LDA $44
    STA $0527
    LDA $48
    STA $0526
    REP #$20
    LDA $42
    CLC 
    ADC $0800
    TAX 
    LDA $46
    CLC 
    ADC $0804
    TAY 
    LDA $0802
    SEC 
    SBC $0800
    DEC 
    JSR $0524
    PLY 
    PLX 
    PLP 
    RTS 
}

code_048F88 {
    PHP 
    SEP #$20
    PHB 
    PHY 
    LDA #$7E
    PHA 
    PLB 
    LDY $0852, X
    STY $46
    LDA #$7F
    STA $48
    LDY $0836, X
    LDA #$00
    STA $0C

  loc_048FA1:
    LDA #$04
    STA $0E

  loc_048FA5:
    LDA $0001, Y
    AND #$02
    PHA 
    REP #$20
    LDA $0000, Y
    AND #$FDFF
    ORA $0842, X
    STA $0000, Y
    SEP #$20
    INY 
    INY 
    DEC $0E
    BNE loc_048FA5
    PLA 
    ASL 
    ORA $01, S
    ASL 
    ORA $02, S
    ASL 
    ORA $03, S
    LSR 
    STA [$46]
    INC $46
    PLA 
    PLA 
    PLA 
    DEC $0C
    BNE loc_048FA1
    PLY 
    PLB 
    PLP 
    RTS 
}

code_048FDB {
    LDX #$0000
    JSR $&code_048FF8
    LDX $084C
    CPX #$0101
    BNE loc_048FF7
    LDX $0850
    CPX #$0101
    BNE loc_048FF7
    LDX #$0002
    JSR $&code_04901D

  loc_048FF7:
    RTS 
}

code_048FF8 {
    LDY $0852, X
    STY $42
    LDA #$7F
    STA $44
    LDY $082A, X
    BEQ loc_04901C
    PHY 
    LDY $082E, X
    TYX 
    PLY 

  loc_04900C:
    LDA $7E0000, X
    STA $42
    LDA [$42]
    STA $7F0000, X
    INX 
    DEY 
    BNE loc_04900C

  loc_04901C:
    RTS 
}

code_04901D {
    LDY $0852, X
    STY $42
    LDA #$7F
    STA $44
    LDY $082A, X
    BEQ loc_049045
    PHY 
    LDY $082E, X
    TYX 
    PLY 

  loc_049031:
    LDA $7E0000, X
    STA $42
    LDA $7ED000, X
    ORA [$42]
    STA $7ED000, X
    INX 
    DEY 
    BNE loc_049031

  loc_049045:
    RTS 
}

code_049046 {
    LDX $05AA
    LDA $@unk17_table_018000, X
    CMP #$FF
    BEQ loc_0490C9
    STZ $0860
    STZ $080A
    AND #$0F
    STA $0861
    STA $080B
    LDA $@unk17_table_018000, X
    STZ $0864
    AND #$F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0865
    LDA $@unk17_table_018000+1, X
    STZ $0862
    STZ $080E
    AND #$0F
    STA $0863
    STA $080F
    LDA $@unk17_table_018000+1, X
    STZ $0866
    AND #$F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0867
    LDA $0865
    XBA 
    LDA $0867
    JSL $@code_0480FA
    STZ $0868
    STA $0869
    LDA $0823
    XBA 
    LDA $0863
    JSL $@code_0480FA
    STZ $086A
    STA $086B
    LDA $0823
    XBA 
    LDA $0867
    CLC 
    ADC $0863
    JSL $@code_0480FA
    STZ $086C
    STA $086D
    RTS 

  loc_0490C9:
    LDY #$0000
    STY $0860
    STY $080A
    STY $0862
    STY $080E
    STY $086A
    LDY $0822
    STY $0864
    LDY $0826
    STY $0866
    LDY $082A
    STY $0868
    STY $086C
    RTS 
}

code_0490F1 {
    LDA $01
    STA $0823, X
    XBA 
    LDA $03
    STA $0827, X
    JSL $@code_0480FA
    STA $082B, X
    RTS 
}

code_049104 {
    LDX #$&spc_04A587
    STX $4E
    LDA #$^spc_04A587
    STA $50
    JSR $&code_049212
    RTL 
}

code_049111 {
    PHP 
    PHY 
    JSR $&code_049212
    DEY 
    DEY 
    SEP #$20
    LDA #$FF
    STA $APUIO0
    LDA #$CC
    STA $24
    REP #$20
    LDA #$BBAA

  loc_049128:
    CMP $APUIO0
    BNE loc_049128
    LDA [$4E], Y
    INY 
    INY 
    STA $22
    LDA [$4E], Y
    INY 
    STY $26
    AND #$00FF
    STA $1C
    STZ $20

  code_04913F:
    REP #$20
    LDX #$0000
    STX $52
    SEP #$20
    LDA #$C9
    STA $54
    LDY $26
    LDA [$4E], Y
    INY 
    STY $26
    STA $1E
    STZ $1F
    BIT #$80
    BEQ loc_04915E
    JMP $&code_0491C9

  loc_04915E:
    REP #$20
    LDA $22
    CLC 
    ADC $20
    STA $22

  loc_049167:
    LDA [$52]
    STA $20
    STA $28
    INC $52
    INC $52
    LDA $1E
    BEQ loc_049189
    DEC $1E
    LDA $52
    CLC 
    ADC $20
    STA $52
    BPL loc_049167
    AND #$7FFF
    STA $52
    INC $54
    BRA loc_049167

  loc_049189:
    LDY $52
    STZ $52
    SEP #$20
    LDA $24
    BRA loc_0491D6

  loc_049193:
    LDA [$52], Y
    INY 
    BPL loc_04919D
    LDY #$0000
    INC $54

  loc_04919D:
    XBA 
    LDA #$00
    BRA loc_0491B4

  loc_0491A2:
    XBA 
    LDA [$52], Y
    INY 
    BPL loc_0491AD
    LDY #$0000
    INC $54

  loc_0491AD:
    XBA 

  loc_0491AE:
    CMP $APUIO0
    BNE loc_0491AE
    INC 

  loc_0491B4:
    REP #$20
    STA $APUIO0
    SEP #$20
    DEX 
    BNE loc_0491A2

  loc_0491BE:
    CMP $APUIO0
    BNE loc_0491BE

  loc_0491C3:
    ADC #$03
    BEQ loc_0491C3
    STA $24
}

code_0491C9 {
    DEC $1C
    BEQ loc_0491D0
    JMP $&code_04913F

  loc_0491D0:
    STZ $20
    STZ $21
    LDA $24

  loc_0491D6:
    PHA 
    REP #$20
    LDA $20
    TAX 
    LDA $22
    STA $APUIO2
    SEP #$20
    CPX #$0001
    LDA #$00
    ROL 
    STA $APUIO1
    ADC #$7F
    JSL $@code_0480CB
    PLA 
    STA $APUIO0

  loc_0491F6:
    CMP $APUIO0
    BNE loc_0491F6
    LDA $087C
    BEQ loc_049204
    JSL $@code_0480BA

  loc_049204:
    BVS loc_049193
    STZ $APUIO1
    STZ $APUIO2
    STZ $APUIO3
    PLY 
    PLP 
    RTL 
}

code_049212 {
    PHP 
    REP #$20
    LDY #$0000
    LDA #$BBAA

  loc_04921B:
    CMP $APUIO0
    BNE loc_04921B
    SEP #$20
    LDA #$CC
    BRA loc_04924C

  loc_049226:
    LDA [$4E], Y
    INY 
    XBA 
    LDA #$00
    BRA loc_049239

  loc_04922E:
    XBA 
    LDA [$4E], Y
    INY 
    XBA 

  loc_049233:
    CMP $APUIO0
    BNE loc_049233
    INC 

  loc_049239:
    REP #$20
    STA $APUIO0
    SEP #$20
    DEX 
    BNE loc_04922E

  loc_049243:
    CMP $APUIO0
    BNE loc_049243

  loc_049248:
    ADC #$03
    BEQ loc_049248

  loc_04924C:
    PHA 
    REP #$20
    LDA [$4E], Y
    INY 
    INY 
    TAX 
    LDA [$4E], Y
    INY 
    INY 
    STA $APUIO2
    SEP #$20
    CPX #$0001
    LDA #$00
    ROL 
    STA $APUIO1
    ADC #$7F
    JSL $@code_0480CB
    PLA 
    STA $APUIO0

  loc_049270:
    CMP $APUIO0
    BNE loc_049270
    LDA $087C
    BEQ loc_04927E
    JSL $@code_0480BA

  loc_04927E:
    BVS loc_049226
    STZ $APUIO2
    STZ $APUIO3
    PLP 
    RTS 
}

code_049288 {
    PHP 
    PHD 
    PHX 
    REP #$20
    LDA #$0000
    TCD 
    LDA $0610
    PHA 
    LDX $0ED6
    LDA $0ECA, X
    CLC 
    ADC #$1000
    STA $0ECA, X

  code_0492A2:
    SEP #$20
    LDA $0000, Y
    INY 
    CMP #$C0
    BCS loc_0492C3
    JSR $&code_0499CD
    REP #$20
    LDA $0610
    BNE loc_0492BE
    LDA $0E40
    CMP #$0004
    BCC code_0492A2

  loc_0492BE:
    JSR $&code_049EE0
    BRA code_0492A2

  loc_0492C3:
    REP #$20
    PEA $&code_0492A2-1
    AND #$003F
    ASL 
    TAX 
    LDA $@code_list_0492D4, X
    DEC 
    PHA 
    RTS 
}
---------------------------------------------

code_list_0492D4 [
  &code_04931C   ;00
  &code_04943B   ;01
  &code_049353   ;02
  &code_049475   ;03
  &code_04952E   ;04
  &code_049559   ;05
  &code_0495A0   ;06
  &code_04968F   ;07
  &code_0496DE   ;08
  &code_04973C   ;09
  &code_049749   ;0A
  &code_049750   ;0B
  &code_049327   ;0C
  &code_0493B7   ;0D
  &code_0493FA   ;0E
  &code_04945B   ;0F
  &code_049757   ;10
  &code_0497CE   ;11
  &code_0497ED   ;12
  &code_049814   ;13
  &code_049819   ;14
  &code_049826   ;15
  &code_049833   ;16
  &code_04983E   ;17
  &code_04984A   ;18
  &code_04987F   ;19
  &code_04989C   ;1A
  &code_0498B0   ;1B
  &code_0498C4   ;1C
  &code_0498E1   ;1D
  &code_049348   ;1E
  &code_04957B   ;1F
  &code_049397   ;20
  &code_04934B   ;21
  &code_049651   ;22
  &code_049373   ;23
]

code_04931C {
    JSR $&code_049EDA
    JSR $&code_0497ED
    JSR $&code_0496DE
    BRA loc_04932A
}

code_049327 {
    JSR $&code_049EDA

  loc_04932A:
    LDX $0ED6
    LDA $0ECA, X
    SEC 
    SBC #$1000
    STA $0ECA, X
    BNE loc_04933F
    LDA #$0080
    TRB $0EE2

  loc_04933F:
    PLX 
    PLA 
    STA $0610
    PLX 
    PLD 
    PLP 
    RTL 
}

code_049348 {
    JSR $&code_0497CE
}

code_04934B {
    LDX $0ED6
    STZ $0ECE, X
    BRA code_049327
}

code_049353 {
    LDA $0000, Y
    INY 
    AND #$00FF
    PHP 
    PHB 
    PHY 
    ASL 
    TAY 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    REP #$20
    LDA $&chunk_018000.string_list_01CE51, Y
    TAY 
    JSL $@code_049288
    PLY 
    PLB 
    PLP 
    RTS 
}

code_049373 {
    LDA $0000, Y
    INY 
    AND #$00FF
    PHP 
    PHB 
    PHY 
    ASL 
    TAY 
    SEP #$20
    LDA #$^string_table_0FB654
    PHA 
    PLB 
    REP #$20
    LDA $&string_table_0FB654, Y
    CLC 
    ADC #$&string_table_0FB654
    TAY 
    JSL $@code_049288
    PLY 
    PLB 
    PLP 
    RTS 
}

code_049397 {
    LDA $0000, Y
    INY 
    AND #$00FF
    PHP 
    PHB 
    PHY 
    ASL 
    TAY 
    SEP #$20
    LDA #$^chunk_08D15C.string_list_08D86E
    PHA 
    PLB 
    REP #$20
    LDA $&chunk_08D15C.string_list_08D86E, Y
    TAY 
    JSL $@code_049288
    PLY 
    PLB 
    PLP 
    RTS 
}

code_0493B7 {
    LDX $0ED6
    LDA $0EB2, X
    CLC 
    ADC #$0004
    STA $0EB2, X
    LDA $0EB6, X
    ASL 
    STA $0EAE, X
    LDA #$0000
    STA $0ED2, X
    LDA $0EC2, X
    ASL 
    CLC 
    ADC $0EBA, X
    ASL 
    SEC 
    SBC #$0004
    CMP $0EB2, X
    BCS loc_0493F9
    LDA $0EB2, X
    SEC 
    SBC #$0004
    STA $0EB2, X
    LDX $0ED6
    JSR $&code_049915
    LDX $0ED6
    JSR $&code_049915

  loc_0493F9:
    RTS 
}

code_0493FA {
    LDA $0000, Y
    INY 
    AND #$00FF
    BEQ loc_04943A
    PHA 

  loc_049404:
    LDX $0ED6
    LDA $0EAE, X
    STA $14
    LDA $0EBE, X
    ASL 
    CLC 
    ADC $0EB6, X
    ASL 
    SEC 
    SBC $14
    CMP $01, S
    BCS loc_04942A
    PHA 
    LDA $03, S
    SEC 
    SBC $01, S
    STA $03, S
    PLA 
    JSR $&code_0493B7
    BRA loc_049404

  loc_04942A:
    LDA $0EAE, X
    CLC 
    ADC $01, S
    STA $0EAE, X
    LDA #$0000
    STA $0ED2, X
    PLA 

  loc_04943A:
    RTS 
}

code_04943B {
    LDX $0ED6
    LDA $0000, Y
    INY 
    INY 
    PHA 
    AND #$00FF
    ASL 
    STA $0EAE, X
    PLA 
    XBA 
    AND #$00FF
    ASL 
    STA $0EB2, X
    LDA #$0000
    STA $0ED2, X
    RTS 
}

code_04945B {
    PHY 
    PHB 
    LDA $0000, Y
    PHA 
    SEP #$20
    LDA $0002, Y
    PHA 
    PLB 
    REP #$20
    PLY 
    JSL $@code_049288
    PLB 
    PLY 
    INY 
    INY 
    INY 
    RTS 
}

code_049475 {
    LDX $0ED6
    LDA $0000, Y
    AND #$00FF
    INY 
    PHY 
    XBA 
    ASL 
    ASL 
    STA $0EC6, X
    SEC 
    JSR $&code_0498EE
    LDX $0ED6
    LDA $0ED2, X
    BIT #$0001
    BEQ loc_0494A5
    LDA #$0000
    STA $0ED2, X
    LDA $0EAE, X
    CLC 
    ADC #$0001
    STA $0EAE, X

  loc_0494A5:
    LDA $0EAE, X
    LSR 
    STA $14
    LDA $0EBE, X
    ASL 
    CLC 
    ADC $0EB6, X
    SEC 
    SBC $14
    STA $14
    LDA $0EB2, X
    LSR 
    STA $18
    LDA $0EC2, X
    ASL 
    CLC 
    ADC $0EBA, X
    SEC 
    SBC $18
    LSR 
    STA $18
    LDA $0EB2, X
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    PHA 
    CLC 
    ADC $0EB6, X
    CLC 
    ADC $0EB6, X
    STA $00
    PLA 
    CLC 
    ADC $0EAE, X
    PHA 
    LDA $0EC6, X
    PLX 
    PHA 

  loc_0494EA:
    SEP #$20

  loc_0494EC:
    LDA $7EF001, X
    AND #$E3
    ORA $02, S
    STA $7EF001, X
    LDA $7EF041, X
    AND #$E3
    ORA $02, S
    STA $7EF041, X
    INX 
    INX 
    DEC $14
    BNE loc_0494EC
    REP #$20
    LDX $0ED6
    LDA $0EBE, X
    ASL 
    STA $14
    LDA $00
    CLC 
    ADC #$0080
    STA $00
    TAX 
    DEC $18
    BNE loc_0494EA
    PLA 
    LDA #$0001
    TSB $0EE2
    JSR $&code_049ED5
    PLY 
    RTS 
}

code_04952E {
    LDX $0ED6
    LDA $0EC2, X
    CMP $0ED8
    BEQ loc_049541
    JSR $&code_0493B7
    INC $0ED8
    BRA code_04952E

  loc_049541:
    LDA $0EB6, X
    ASL 
    STA $0EAE, X
    LDA $0EBA, X
    ASL 
    STA $0EB2, X
    LDA #$0000
    STA $0ED2, X
    STA $0ED8
    RTS 
}

code_049559 {
    LDA $0000, Y
    INY 
    INY 
    STA $00
    LDA $0000, Y
    INY 
    INY 
    TAX 
    LDA $0000, X
    PHY 
    ASL 
    CLC 
    ADC $00
    TAX 
    LDA $0000, X
    TAY 
    JSL $@code_049288
    REP #$20
    PLY 
    RTS 
}

code_04957B {
    LDA #$0000
    PHA 
    PHA 
    PHA 
    PHA 
    LDA $0000, Y
    INY 
    AND #$00FF
    PHA 
    LDA $0000, Y
    INY 
    AND #$00FF
    PHA 
    SEC 
    SBC $03, S
    STA $03, S
    LDA $0000, Y
    INY 
    INY 
    PHA 
    PHY 
    BRA loc_0495B7
}

code_0495A0 {
    LDA #$0000
    PHA 
    PHA 
    PHA 
    PHA 
    PHA 
    LDA $0000, Y
    INY 
    AND #$00FF
    PHA 
    LDA $0000, Y
    INY 
    INY 
    PHA 
    PHY 

  loc_0495B7:
    LDA $05, S
    SEC 
    SBC $0B, S
    LDY #$0000

  loc_0495BF:
    SEC 
    SBC #$0004
    BMI loc_0495CA
    BEQ loc_0495CA
    INY 
    BRA loc_0495BF

  loc_0495CA:
    CLC 
    ADC #$0004
    STA $09, S
    TYA 
    STA $0D, S
    ASL 
    CLC 
    ADC $03, S
    TAY 
    LDA $0000, Y
    TAX 
    LDA $09, S
    TAY 
    TXA 

  loc_0495E0:
    DEY 
    BEQ loc_0495E9
    LSR 
    LSR 
    LSR 
    LSR 
    BRA loc_0495E0

  loc_0495E9:
    AND #$000F
    TAX 
    BNE loc_0495FD
    LDA $07, S
    DEC 
    BEQ loc_0495FD
    LDA $09, S
    DEC 
    BEQ loc_0495FD
    LDA $0F, S
    BEQ loc_04960C

  loc_0495FD:
    LDA $@byte_049641, X
    AND #$00FF
    JSR $&code_0499CD
    LDA $0F, S
    INC 
    STA $0F, S

  loc_04960C:
    LDA $0D, S
    BNE loc_049615
    LDA $09, S
    DEC 
    BEQ loc_049635

  loc_049615:
    LDA $0B, S
    INC 
    STA $0B, S
    JSR $&code_049EE0
    LDA $07, S
    DEC 
    STA $07, S
    BNE loc_0495B7
    JSR $&code_049819
    LDA #$002E
    JSR $&code_0499CD
    JSR $&code_049EE0
    JSR $&code_049826
    BRA loc_0495B7

  loc_049635:
    JSR $&code_049ED5
    PLY 
    PLA 
    PLA 
    PLA 
    PLA 
    PLA 
    PLA 
    PLA 
    RTS 
}
---------------------------------------------

byte_049641 [
  #30   ;00
  #31   ;01
  #32   ;02
  #33   ;03
  #34   ;04
  #35   ;05
  #36   ;06
  #37   ;07
  #38   ;08
  #39   ;09
  #41   ;0A
  #42   ;0B
  #43   ;0C
  #44   ;0D
  #45   ;0E
  #46   ;0F
]

code_049651 {
    LDA $0000, Y
    INY 
    INY 
    PHA 
    PHY 
    LDX #$0000
    LDA $067A
    AND $03, S
    BNE loc_04967B
    INX 
    LDA $067C
    AND $03, S
    BNE loc_04967B
    INX 
    LDA $067E
    AND $03, S
    BNE loc_04967B
    INX 
    LDA $0680
    AND $03, S
    BNE loc_04967B
    INX 

  loc_04967B:
    LDA $@byte_04968B, X
    AND #$00FF
    JSR $&code_0499CD
    JSR $&code_049EE0
    PLY 
    PLA 
    RTS 
}
---------------------------------------------

byte_04968B [
  #41   ;00
  #42   ;01
  #58   ;02
  #59   ;03
]

code_04968F {
    LDX $0ED6
    LDA #$0001
    STA $0ECE, X
    LDA $0000, Y
    AND #$00FF
    INY 
    STA $0EBE, X
    LDA $0000, Y
    INY 
    AND #$00FF
    STA $0EC2, X
    LDA $0000, Y
    INY 
    AND #$00FF
    STA $04
    LDA #$0004
    STA $087A

  code_0496BB:
    PHY 
    LDA $0EAE, X
    LSR 
    STA $0EB6, X
    LDA $0EB2, X
    LSR 
    STA $0EBA, X
    LDA #$0000
    STA $0EC6, X
    STA $0ED2, X
    JSR $&code_0499F7
    JSR $&code_049DB8
    JSR $&code_049ED5
    PLY 
    RTS 
}

code_0496DE {
    PHY 
    LDX $0ED6
    PHB 
    LDA $0EB6, X
    DEC 
    STA $00
    LDA $0EBA, X
    DEC 
    STA $02
    JSR $&code_049E47
    PHA 
    LDA $0EBE, X
    INC 
    ASL 
    PHA 
    LDA $0EC2, X
    INC 
    ASL 
    TAY 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $03, S
    TAX 
    LDA $01, S

  loc_04970C:
    STZ $F000, X
    STZ $F040, X
    INX 
    INX 
    DEC 
    BNE loc_04970C
    LDA $03, S
    CLC 
    ADC #$0040
    STA $03, S
    TAX 
    LDA $01, S
    DEY 
    BNE loc_04970C
    PLA 
    PLA 
    PLB 
    LDA #$0001
    TSB $0EE2
    JSR $&code_049ED5
    JSR $&code_049E8C
    PLY 
    LDX $0ED6
    STZ $0ECE, X
    RTS 
}

code_04973C {
    PHY 
    LDA $0000, Y
    AND #$00FF
    JSR $&code_049EEE
    PLY 
    INY 
    RTS 
}

code_049749 {
    LDA #$0000
    STA $0ED6
    RTS 
}

code_049750 {
    LDA #$0002
    STA $0ED6
    RTS 
}

code_049757 {
    PHY 
    LDX $0ED6
    LDA $0EB6, X
    ASL 
    STA $0EAE, X
    LDA $0EBA, X
    ASL 
    STA $0EB2, X
    LDA $0EBE, X
    ASL 
    STA $14
    LDA $0EC2, X
    STA $18
    LDA $0EBA, X
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0EB6, X
    ASL 
    STA $00
    TAX 

  loc_049784:
    LDA #$2020
    STA $7EF000, X
    LDA #$2020
    STA $7EF040, X
    INX 
    INX 
    DEC $14
    BNE loc_049784
    LDX $0ED6
    LDA $0EBE, X
    ASL 
    STA $14
    LDA $00
    CLC 
    ADC #$0080
    STA $00
    TAX 
    DEC $18
    BNE loc_049784
    LDA #$0001
    TSB $0EE2
    JSR $&code_049ED5
    LDX $0ED6
    JSR $&code_049E8C
    JSR $&code_049DB8
    LDX $0ED6
    LDA #$0000
    STA $0ED2, X
    JSR $&code_049ED5
    PLY 
    RTS 
}

code_0497CE {
    LDA #$FFF0
    STA $056A

  loc_0497D4:
    JSR $&code_049ED5
    LDA $0560
    BIT #$00A0
    BNE loc_0497E5
    SEC 
    JSR $&code_049ABC
    BRA loc_0497D4

  loc_0497E5:
    CLC 
    JSR $&code_049ABC
    JSR $&code_049757
    RTS 
}

code_0497ED {
    LDA #$FFF0
    STA $056A

  loc_0497F3:
    JSR $&code_049ED5
    LDA $0560
    AND #$CFFF
    BEQ loc_0497F3
    LDA $0560
    ORA $056A
    AND #$F0FF
    STA $056A
    STZ $0560
    LDA #$8000
    TRB $056A
    RTS 
}

code_049814 {
    LDA $0000, Y
    TAY 
    RTS 
}

code_049819 {
    LDX $0ED6
    LDA $0ECA, X
    ORA #$0001
    STA $0ECA, X
    RTS 
}

code_049826 {
    LDX $0ED6
    LDA $0ECA, X
    AND #$FFFE
    STA $0ECA, X
    RTS 
}

code_049833 {
    LDA $0000, Y
    AND #$00FF
    STA $087A
    INY 
    RTS 
}

code_04983E {
    LDA $0BA8
    SEC 
    SBC $0816
    CMP #$0080
    BCS code_04987F
}

code_04984A {
    LDA #$0004
    STA $087A

  loc_049850:
    LDX $0ED6
    LDA #$0001
    STA $0ECE, X
    LDA #$0004
    STA $0EAE, X
    LDA #$0022
    STA $0EB2, X

  loc_049865:
    LDA #$000E
    STA $0EBE, X
    LDA #$0004
    STA $0EC2, X
    LDA #$0000
    STA $0ED2, X
    LDA #$0000
    STA $04
    JMP $&code_0496BB
}

code_04987F {
    LDA #$0004
    STA $087A

  loc_049885:
    LDX $0ED6
    LDA #$0001
    STA $0ECE, X
    LDA #$0004
    STA $0EAE, X
    LDA #$0004
    STA $0EB2, X
    BRA loc_049865
}

code_04989C {
    LDA #$0004
    STA $087A
    LDA $0BA8
    SEC 
    SBC $0816
    CMP #$0080
    BCS loc_049885
    BRA loc_049850
}

code_0498B0 {
    LDA #$0004
    STA $087A
    LDA $0BA8
    SEC 
    SBC $0816
    CMP #$0080
    BCS loc_049885
    BRA loc_049850
}

code_0498C4 {
    LDA $0000, Y
    AND #$00FF
    BEQ loc_0498D9
    CMP #$0001
    BNE loc_0498D4
    LDA #$0000

  loc_0498D4:
    STA $0610
    INY 
    RTS 

  loc_0498D9:
    LDA $05F2
    STA $0610
    INY 
    RTS 
}

code_0498E1 {
    LDA #$0080
    TSB $0EE2
    LDA #$0000
    STA $0610
    RTS 
}

code_0498EE {
    BCC loc_0498F7
    LDA #$0003
    STA $00
    BRA loc_0498FC

  loc_0498F7:
    LDA #$0004
    STA $00

  loc_0498FC:
    LDA $0EAE, X
    STA $14
    LDA $0EBE, X
    ASL 
    CLC 
    ADC $0EB6, X
    ASL 
    SEC 
    SBC $14
    CMP $00
    BCS loc_049914
    JSR $&code_0493B7

  loc_049914:
    RTS 
}

code_049915 {
    LDA $0EBE, X
    ASL 
    STA $14
    STA $16
    LDA $0EC2, X
    ASL 
    STA $18
    LDA $0EBA, X
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0EB6, X
    CLC 
    ADC $0EB6, X
    STA $00
    TAX 
    PHY 
    LDY #$0000

  loc_04993B:
    LDA $7EF000, X
    STA $0E4E, Y
    INX 
    INX 
    INY 
    INY 
    DEC $14
    BNE loc_04993B
    PLY 
    LDA $16
    STA $14
    LDX $00

  loc_049951:
    LDA $7EF040, X
    STA $7EF000, X
    INX 
    INX 
    DEC $14
    BNE loc_049951
    DEC $18
    BEQ loc_049972
    LDA $16
    STA $14
    LDA $00
    CLC 
    ADC #$0040
    STA $00
    TAX 
    BRA loc_049951

  loc_049972:
    LDX $0ED6
    LDA $0EC6, X
    STA $02
    LDX $00
    LDA $16
    STA $14
    PHY 
    LDY #$0000

  loc_049984:
    LDA $0E4E, Y
    AND #$E3FF
    ORA $02
    STA $7EF000, X
    INX 
    INX 
    INY 
    INY 
    DEC $14
    BNE loc_049984
    PLY 
    LDX #$0000
    LDA $16
    LSR 
    STA $16
    STA $0E42

  loc_0499A4:
    LDA $0E4E, X
    AND #$03FF
    ASL 
    ASL 
    ASL 
    ORA #$6000
    STA $0E4E, X
    INX 
    INX 
    INX 
    INX 
    DEC $16
    BNE loc_0499A4
    LDA #$0011
    TSB $0EE2

  loc_0499C1:
    JSR $&code_049ED5
    LDA $0EE2
    BIT #$0010
    BNE loc_0499C1
    RTS 
}

code_0499CD {
    REP #$20
    PHY 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $46
    LDA #$*rawbitmap_080000
    STA $48
    SEC 
    LDX $0ED6
    JSR $&code_0498EE
    JSR $&code_049B03
    LDX $0ED6
    LDA $0EAE, X
    CLC 
    ADC #$0002
    STA $0EAE, X
    PLY 
    RTS 
}

code_0499F7 {
    LDA $04
    CMP #$00FF
    BEQ loc_049A3D
    ASL 
    TAX 
    LDA $@byte_049A3E, X
    STA $00
    LDX $0ED6
    LDA $0EBE, X
    ASL 
    STA $14
    PHA 
    LDA $0EC2, X
    ASL 
    STA $18
    LDA $0EB2, X
    DEC 
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0EAE, X
    SEC 
    SBC #$0002
    TAX 
    LDA $00
    STX $00
    JSR $&code_049A44
    PLX 
    PHX 
    STX $14
    JSR $&code_049A5C
    PLY 
    STY $14
    JSR $&code_049A44

  loc_049A3D:
    RTS 
}
---------------------------------------------

byte_049A3E [
  #10   ;00
  #20   ;01
  #18   ;02
  #24   ;03
  #10   ;04
  #20   ;05
]

code_049A44 {
    STA $7EF000, X
    INX 
    INX 
    INC 

  loc_049A4B:
    STA $7EF000, X
    INX 
    INX 
    DEC $14
    BNE loc_049A4B
    INC 
    STA $7EF000, X
    INC 
    RTS 
}

code_049A5C {
    STA $02

  loc_049A5E:
    LDA $00
    CLC 
    ADC #$0040
    STA $00
    TAX 
    LDA $02
    STA $7EF000, X
    INX 
    INX 
    TXA 
    CLC 
    ADC $14
    CLC 
    ADC $14
    TAX 
    LDA $02
    INC 
    STA $7EF000, X
    DEC $18
    BNE loc_049A5E
    LDA $04
    CMP #$0002
    BEQ loc_049AAE
    LDA $00
    CLC 
    ADC #$0040
    STA $00
    TAX 
    LDA $02
    STA $7EF000, X
    INX 
    INX 
    LDA #$2020

  loc_049A9D:
    STA $7EF000, X
    INX 
    INX 
    DEC $14
    BNE loc_049A9D
    LDA $02
    INC 
    STA $7EF000, X

  loc_049AAE:
    LDA $00
    CLC 
    ADC #$0040
    STA $00
    TAX 
    LDA $02
    INC 
    INC 
    RTS 
}

code_049ABC {
    PHP 
    LDX $0ED6
    LDA $0EBE, X
    LSR 
    ASL 
    PHA 
    LDA $0EC2, X
    ASL 
    CLC 
    ADC $0EBA, X
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0EB6, X
    ASL 
    TAX 
    PLA 
    PLP 
    BCC loc_049AF5
    LDA $30
    BIT #$000F
    BNE loc_049AEA
    INC $0EE0

  loc_049AEA:
    LDA $0EE0
    LSR 
    BCC loc_049AF5
    LDA #$205E
    BRA loc_049AF8

  loc_049AF5:
    LDA #$2020

  loc_049AF8:
    STA $7EF000, X
    LDA #$0001
    TSB $0EE2
    RTS 
}

code_049B03 {
    LDX $0ED6
    LDA #$0000
    STA $0ED2, X
    LDX $0E3E
    LDY $0ED6
    LDA $46
    STA $7FF802, X
    CLC 
    ADC #$1000
    STA $7FF806, X
    LDA $0EB2, Y
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0EAE, Y
    AND #$FFFE
    PHX 
    TAX 
    LDA $7EF000, X
    AND #$03FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$6000
    PLX 
    STA $7FF800, X
    CLC 
    ADC #$0080
    STA $7FF804, X
    LDA #$0000
    STA $7FF808, X
    INC $0E40
    TXA 
    CLC 
    ADC #$0008
    STA $0E3E
    LDA #$0008
    TSB $0EE2
    LDA $0EE2
    BIT #$0080
    BNE loc_049B78
    LDA $087A
    BEQ loc_049B78
    SEP #$20
    STA $0879
    REP #$20

  loc_049B78:
    RTS 
}

code_049B79 {
    PHD 
    PHX 
    LDY $056E
    PHY 
    PHA 
    LDA #$0000
    TCD 
    PHA 
    STZ $0EE0
    LDA #$705F
    STA $056E

  code_049B8E:
    JSR $&code_049C95
    JSR $&code_049ED5
    LDA $0560
    BIT #$8FA0
    BEQ code_049B8E
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    LDA $0560
    STA $056A
    AND #$0F00
    STA $056C
    LDA $0560
    STZ $0560
    BIT #$0800
    BNE loc_049BFC
    BIT #$0400
    BNE loc_049C29
    BIT #$0300
    BEQ loc_049BC9
    JMP $&code_049C5E

  loc_049BC9:
    BIT #$00A0
    BNE loc_049BDC
    BIT #$8000
    BEQ code_049B8E
    JSR $&code_049D3F
    PLA 
    STZ $0EEC
    BRA loc_049BED

  loc_049BDC:
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    JSR $&code_049D3F
    PLA 
    INC 
    STA $0EEC

  loc_049BED:
    JSR $&code_049ED5
    STZ $0EE0
    PLY 
    PLY 
    STY $056E
    PLX 
    PLD 
    SEC 
    RTL 

  loc_049BFC:
    STZ $0EE0
    SEP #$20
    LDA $03, S
    AND #$0F
    STA $18
    LDA $03, S
    LSR 
    LSR 
    LSR 
    LSR 
    STA $14
    LDA $01, S
    DEC 
    BMI loc_049C1B
    STA $01, S
    REP #$20
    JMP $&code_049B8E

  loc_049C1B:
    LDA $14
    BNE loc_049C21
    LDA $18

  loc_049C21:
    DEC 
    STA $01, S
    REP #$20
    JMP $&code_049B8E

  loc_049C29:
    STZ $0EE0
    SEP #$20
    LDA $03, S
    AND #$0F
    STA $18
    LDA $03, S
    LSR 
    LSR 
    LSR 
    LSR 
    STA $14
    LDA $01, S
    INC 
    CMP $14
    BCS loc_049C4A
    STA $01, S
    REP #$20
    JMP $&code_049B8E

  loc_049C4A:
    LDA $14
    BNE loc_049C55
    LDA $01, S
    INC 
    CMP $18
    BCC loc_049C57

  loc_049C55:
    LDA #$00

  loc_049C57:
    STA $01, S
    REP #$20
    JMP $&code_049B8E
}

code_049C5E {
    STZ $0EE0
    SEP #$20
    LDA $03, S
    AND #$0F
    STA $18
    LDA $03, S
    LSR 
    LSR 
    LSR 
    LSR 
    STA $14
    LDA $01, S
    CMP $18
    BCS loc_049C89
    CLC 
    ADC $18
    CMP $14
    BCC loc_049C80
    LDA $01, S

  loc_049C80:
    STA $01, S
    CMP $18
    REP #$20
    JMP $&code_049B8E

  loc_049C89:
    SEC 
    SBC $18
    STA $01, S
    CMP $18
    REP #$20
    JMP $&code_049B8E
}

code_049C95 {
    LDA $0EE0
    INC 
    STA $0EE0
    BIT #$0010
    BNE loc_049CAD
    LDA #$2022
    STA $00
    LDA #$2023
    STA $02
    BRA loc_049CB4

  loc_049CAD:
    LDA #$2020
    STA $00
    STA $02

  loc_049CB4:
    LDA $0EDC
    BEQ loc_049CCA
    LDX $0EDA
    LDA $0EDC
    STA $7EF000, X
    LDA $0EDE
    STA $7EF040, X

  loc_049CCA:
    SEP #$20
    LDA $05, S
    AND #$0F
    STA $18
    LDA $05, S
    LSR 
    LSR 
    LSR 
    LSR 
    STA $14
    LDA $03, S
    CMP $18
    BCC loc_049CEE
    SEC 
    SBC $18
    STA $18
    STZ $19
    LDX #$0018
    STX $14
    BRA loc_049CF7

  loc_049CEE:
    STA $18
    STZ $19
    LDX #$0000
    STX $14

  loc_049CF7:
    REP #$20
    LDX $0ED6
    LDA $06, S
    AND #$00FF
    CLC 
    ADC $18
    ASL 
    CLC 
    ADC $0EBA, X
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0EB6, X
    ASL 
    CLC 
    ADC $14
    TAX 
    LDA $7EF000, X
    PHA 
    LDA $00
    STA $7EF000, X
    LDA $7EF040, X
    PHA 
    LDA $02
    STA $7EF040, X
    STX $0EDA
    PLA 
    STA $0EDE
    PLA 
    STA $0EDC
    LDA #$0001
    TSB $0EE2
    RTS 
}

code_049D3F {
    PHY 
    LDX $0ED6
    LDA #$0000
    STA $0ED2, X
    LDX $0EDA
    LDA $0EDC
    STA $7EF000, X
    AND #$03FF
    ASL 
    ASL 
    ASL 
    ORA #$6000
    PHA 
    LDA $0EDE
    STA $7EF040, X
    AND #$03FF
    ASL 
    ASL 
    ASL 
    ORA #$6000
    LDX $0E3E
    STA $7FF800, X
    PLA 
    STA $7FF804, X
    LDA #$0270
    STA $7FF806, X
    CLC 
    ADC #$1000
    STA $7FF802, X
    STZ $0EDC
    STZ $0EDE
    LDA #$0000
    STA $7FF808, X
    INC $0E40
    TXA 
    CLC 
    ADC #$0008
    STA $0E3E
    LDA #$0009
    TSB $0EE2
    PLY 
    RTS 
}

byte_049DA8 [
  #FF   ;00
  #FF   ;01
  #FF   ;02
  #9F   ;03
  #8F   ;04
  #87   ;05
  #83   ;06
  #81   ;07
  #81   ;08
  #83   ;09
  #87   ;0A
  #8F   ;0B
  #9F   ;0C
  #FF   ;0D
  #FF   ;0E
  #FF   ;0F
]

code_049DB8 {
    LDX $0ED6
    LDA $0EBE, X
    TAY 
    PHA 
    LDA $0EC2, X
    PHA 
    LDA $0EB6, X
    STA $00
    LDA $0EBA, X
    STA $02
    JSR $&code_049E47
    PHA 
    STA $00
    LDX $0ED6
    BEQ loc_049DE2
    LDA #$2200
    ORA $0EC6, X
    PHA 
    BRA loc_049DF8

  loc_049DE2:
    LDA #$2100
    ORA $0EC6, X
    PHA 
    BRA loc_049DF8

  loc_049DEB:
    LDA $01, S
    BIT #$000F
    BNE loc_049DF8
    CLC 
    ADC #$0010
    STA $01, S

  loc_049DF8:
    LDA $03, S
    TAX 
    LDA $01, S
    STA $7EF000, X
    CLC 
    ADC #$0010
    STA $7EF040, X
    LDA $01, S
    INC 
    INX 
    INX 
    STA $7EF000, X
    CLC 
    ADC #$0010
    STA $7EF040, X
    LDA $01, S
    INC 
    INC 
    STA $01, S
    INX 
    INX 
    TXA 
    STA $03, S
    DEY 
    BNE loc_049DEB
    LDA $07, S
    TAY 
    LDA $00
    CLC 
    ADC #$0080
    STA $00
    STA $03, S
    LDA $05, S
    DEC 
    STA $05, S
    BNE loc_049DEB
    LDA #$0001
    TSB $0EE2
    PLA 
    PLA 
    PLA 
    PLA 
    RTS 
}

code_049E47 {
    LDA $02
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $00
    ASL 
    RTS 
}

code_049E53 {
    LDA $0EE2
    BIT #$01
    BNE loc_049E5B
    RTL 

  loc_049E5B:
    BIT #$86
    BEQ loc_049E60
    RTL 

  loc_049E60:
    AND #$FE
    STA $0EE2
    LDX #$7800
    STX $VMADDL
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDX #$F000
    STX $A1T0L
    LDA #$7E
    STA $A1B0
    LDX #$0800
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    RTL 
}

code_049E8C {
    LDA #$0007
    PHA 
    LDX $0ED6
    BNE loc_049E9B
    LDA #$6800
    PHA 
    BRA loc_049E9F

  loc_049E9B:
    LDA #$7000
    PHA 

  loc_049E9F:
    LDA $01, S
    LDX #$0010
    STX $0E42
    LDY #$0000

  loc_049EAA:
    STA $0E4E, Y
    INY 
    INY 
    INY 
    INY 
    CLC 
    ADC #$0010
    DEX 
    BNE loc_049EAA
    STA $01, S
    LDA #$0010
    TSB $0EE2

  loc_049EC0:
    JSR $&code_049ED5
    LDA $0EE2
    BIT #$0010
    BNE loc_049EC0
    LDA $03, S
    DEC 
    STA $03, S
    BNE loc_049E9F
    PLA 
    PLA 
    RTS 
}

code_049ED5 {
    LDA #$0001
    BRA code_049EEE
}

code_049EDA {
    LDA $0610
    BEQ code_049EE0
    RTS 
}

code_049EE0 {
    LDA $0EE2
    BIT #$0080
    BNE code_049ED5
    LDA $0610
    BNE code_049EEE
    INC 
}

code_049EEE {
    PHP 
    SEP #$20
    PHA 
    LDA $05AE
    BNE loc_049F12
    LDA $0B72
    BIT #$80
    BNE loc_049F08
    PLA 

  loc_049EFF:
    JSL $@chunk_008000.code_00804B
    DEC 
    BNE loc_049EFF
    PLP 
    RTS 

  loc_049F08:
    PLA 

  loc_049F09:
    JSL $@chunk_008000.code_0080A3
    DEC 
    BNE loc_049F09
    PLP 
    RTS 

  loc_049F12:
    PLA 
    PHB 
    PHA 
    XBA 
    PHA 
    PHX 
    PHY 
    JSL $@code_049E53
    JSL $@chunk_0B8000.code_0BFC78
    JSL $@chunk_0B8000.code_0BFCCE
    PLY 
    PLX 
    PLA 
    XBA 
    PLA 
    PLB 
    PLP 
    RTS 
}

code_049F2D {
    PHP 
    PHD 
    PHB 

  loc_049F30:
    SEP #$20
    LDA $0000, Y
    INY 
    CMP #$0F
    BCC loc_049F4A
    STA $7EF000, X
    XBA 
    LDA $0EE7
    STA $7EF001, X
    INX 
    INX 
    BNE loc_049F30

  loc_049F4A:
    REP #$20
    PHX 
    AND #$00FF
    ASL 
    TAX 
    JSR ($&code_list_049F58, X)
    PLX 
    BRA loc_049F30
}

code_list_049F58 [
  &code_049F76   ;00
  &code_049F96   ;01
  &code_049FA1   ;02
  &code_049FC0   ;03
  &code_049FD1   ;04
  &code_04A04B   ;05
  &code_04A020   ;06
  &code_04A0EA   ;07
  &code_04A1AA   ;08
  &code_04A202   ;09
  &code_04A22B   ;0A
  &code_04A284   ;0B
  &code_049F7C   ;0C
  &code_049F89   ;0D
  &code_049F7C   ;0E
]

code_049F76 {
    PLA 
    PLX 
    PLB 
    PLD 
    PLP 
    RTL 
}

code_049F7C {
    LDA $0EE4
    CLC 
    ADC #$0040
    STA $0EE4
    STA $03, S
    RTS 
}

code_049F89 {
    LDA $0EE4
    CLC 
    ADC #$0080
    STA $0EE4
    STA $03, S
    RTS 
}

code_049F96 {
    LDA $0000, Y
    INY 
    INY 
    STA $0EE4
    STA $03, S
    RTS 
}

code_049FA1 {
    LDA $03, S
    TAX 
    PHY 
    PHB 
    SEP #$20
    LDA $0002, Y
    PHA 
    PLB 
    REP #$20
    LDA $0000, Y
    TAY 
    JSL $@code_049F2D
    PLB 
    PLY 
    INY 
    INY 
    INY 
    TXA 
    STA $03, S
    RTS 
}

code_049FC0 {
    SEP #$20
    LDA $0EE7
    AND #$F3
    ORA $0000, Y
    INY 
    STA $0EE7
    REP #$20
    RTS 
}

code_049FD1 {
    PHY 
    PHB 
    LDX $0003, Y
    LDA $0000, X
    AND #$00FF
    ASL 
    CLC 
    ADC $0000, Y
    PHA 
    SEP #$20
    LDA $0002, Y
    PHA 
    PLB 
    REP #$20
    PLY 
    LDA $0000, Y
    TAY 
    LDA $06, S
    TAX 
    PHY 

  loc_049FF4:
    LDA $0000, Y
    AND #$00FF
    CMP #$0000
    BEQ loc_04A010
    CMP #$000E
    BEQ loc_04A007
    INY 
    BRA loc_049FF4

  loc_04A007:
    TXA 
    SEC 
    SBC #$0040
    TAX 
    STA $0EE4

  loc_04A010:
    PLY 
    JSL $@code_049F2D
    PLB 
    PLA 
    CLC 
    ADC #$0005
    TAY 
    TXA 
    STA $03, S
    RTS 
}

code_04A020 {
    LDA $03, S
    TAX 
    LDA $0000, Y
    AND #$00FF
    STA $10
    INY 
    PHY 
    LDA $0000, Y
    AND #$00FF
    STA $0C
    PHX 
    INC 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    TAX 
    LDA $0001, Y
    TAY 
    LDA $0C
    SEC 
    SBC $10
    STA $0E
    BRA loc_04A067
}

code_04A04B {
    LDA $03, S
    TAX 
    PHY 
    LDA $0000, Y
    AND #$00FF
    STA $0C
    STA $0E
    STZ $10
    PHX 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    TAX 
    LDA $0001, Y
    TAY 

  loc_04A067:
    LDA $0EE6
    SEP #$20

  loc_04A06C:
    LDA $0000, Y
    AND #$0F
    CLC 
    ADC #$30
    CMP #$3A
    BCC loc_04A07A
    LDA #$2D

  loc_04A07A:
    REP #$20
    DEX 
    DEX 
    STA $7EF000, X
    SEP #$20
    DEC $10
    BNE loc_04A094
    LDA #$2E
    REP #$20
    DEX 
    DEX 
    STA $7EF000, X
    SEP #$20

  loc_04A094:
    DEC $0C
    BEQ loc_04A0C9
    LDA $0000, Y
    INY 
    AND #$F0
    LSR 
    LSR 
    LSR 
    LSR 
    CLC 
    ADC #$30
    CMP #$3A
    BCC loc_04A0AB
    LDA #$2D

  loc_04A0AB:
    REP #$20
    DEX 
    DEX 
    STA $7EF000, X
    SEP #$20
    DEC $10
    BNE loc_04A0C5
    LDA #$2E
    REP #$20
    DEX 
    DEX 
    STA $7EF000, X
    SEP #$20

  loc_04A0C5:
    DEC $0C
    BNE loc_04A06C

  loc_04A0C9:
    DEC $0E
    BEQ loc_04A0DF
    LDA $7EF000, X
    CMP #$30
    BNE loc_04A0DF
    LDA #$20
    STA $7EF000, X
    INX 
    INX 
    BRA loc_04A0C9

  loc_04A0DF:
    REP #$20
    PLX 
    PLY 
    INY 
    INY 
    INY 
    TXA 
    STA $03, S
    RTS 
}

code_04A0EA {
    PHY 
    LDA $0000, Y
    AND #$00FF
    STA $00
    LDA $0001, Y
    AND #$00FF
    STA $02
    LDA $0002, Y
    TAX 
    PHA 
    LDA $0EE6
    CLC 
    ADC #$0010
    STA $7EF000, X
    LDA $00
    STA $0C
    LDA $0EE6
    CLC 
    ADC #$0011

  loc_04A116:
    STA $7EF002, X
    INX 
    INX 
    DEC $0C
    BNE loc_04A116
    LDA $0EE6
    CLC 
    ADC #$0012
    STA $7EF002, X
    LDA $01, S
    CLC 
    ADC #$0040
    TAX 
    LDA $02
    STA $0C

  loc_04A136:
    PHX 
    LDA $0EE6
    CLC 
    ADC #$0013
    STA $7EF000, X
    LDA $00
    STA $0E
    LDA $0EE7
    AND #$00FF
    XBA 
    ORA #$0020

  loc_04A150:
    STA $7EF002, X
    INX 
    INX 
    DEC $0E
    BNE loc_04A150
    LDA $0EE6
    CLC 
    ADC #$0014
    STA $7EF002, X
    PLA 
    CLC 
    ADC #$0040
    TAX 
    DEC $0C
    BNE loc_04A136
    LDA $0EE6
    CLC 
    ADC #$0015
    STA $7EF000, X
    LDA $00
    STA $0C
    LDA $0EE6
    CLC 
    ADC #$0016

  loc_04A185:
    STA $7EF002, X
    INX 
    INX 
    DEC $0C
    BNE loc_04A185
    LDA $0EE6
    CLC 
    ADC #$0017
    STA $7EF002, X
    PLA 
    PLY 
    CLC 
    ADC #$0082
    STA $0EE4
    STA $03, S
    INY 
    INY 
    INY 
    INY 
    RTS 
}

code_04A1AA {
    PHY 
    LDX $0000, Y
    STZ $00
    PHX 
    SEP #$20

  loc_04A1B3:
    LDA $7EF000, X
    SEC 
    SBC $0EE6
    CMP #$12
    BEQ loc_04A1C5
    INX 
    INX 
    INC $00
    BRA loc_04A1B3

  loc_04A1C5:
    REP #$20
    PLX 

  loc_04A1C8:
    LDA $00
    STA $0C
    PHX 
    LDA #$0000

  loc_04A1D0:
    STA $7EF000, X
    INX 
    INX 
    DEC $0C
    BNE loc_04A1D0
    LDA $7EF000, X
    TAY 
    LDA #$0000
    STA $7EF000, X
    PLX 
    TXA 
    CLC 
    ADC #$0040
    TAX 
    TYA 
    AND #$00FF
    SEP #$20
    SEC 
    SBC $0EE6
    REP #$20
    CMP #$0017
    BNE loc_04A1C8
    PLY 
    INY 
    INY 
    RTS 
}

code_04A202 {
    PHY 
    LDX $0001, Y
    LDA $0000, X
    PHA 
    LDA $07, S
    TAX 
    LDA $0EE6
    SEP #$20
    LDA $0000, Y
    REP #$20
    PLY 
    BEQ loc_04A223

  loc_04A21A:
    STA $7EF000, X
    INX 
    INX 
    DEY 
    BNE loc_04A21A

  loc_04A223:
    PLY 
    INY 
    INY 
    INY 
    TXA 
    STA $03, S
    RTS 
}

code_04A22B {
    LDA $03, S
    TAX 
    LDA #$0000
    PHA 
    PHY 

  loc_04A233:
    SEP #$20
    LDA $0000, Y
    BMI loc_04A277
    REP #$20
    AND #$00FF
    CMP #$0008
    BCS loc_04A24A
    ASL 
    ORA #$01E0
    BRA loc_04A252

  loc_04A24A:
    SEC 
    SBC #$0008
    ASL 
    ORA #$02E0

  loc_04A252:
    ORA $0EE6
    INX 
    INX 
    STA $7EEFBE, X
    INC 
    STA $7EEFC0, X
    CLC 
    ADC #$000F
    STA $7EEFFE, X
    INC 
    STA $7EF000, X
    INX 
    INX 
    INY 
    LDA $01, S
    INC 
    STA $01, S
    BRA loc_04A233

  loc_04A277:
    REP #$20
    PLA 
    CLC 
    ADC $01, S
    INC 
    TAY 
    PLA 
    TXA 
    STA $03, S
    RTS 
}

code_04A284 {
    SEP #$20
    LDA $0000, Y
    STA $0EE6
    INY 
    REP #$20
    RTS 
}

code_04A290 {
    PHP 
    PHY 

  loc_04A292:
    LDA $0000, Y
    AND #$00FF
    CMP #$0000
    BEQ loc_04A2AB
    CMP #$000D
    BEQ loc_04A2A5
    INY 
    BRA loc_04A292

  loc_04A2A5:
    TXA 
    SEC 
    SBC #$0040
    TAX 

  loc_04A2AB:
    PLY 
    PHX 

  loc_04A2AD:
    LDA $0000, Y
    INY 
    AND #$00FF
    CMP #$0000
    BEQ loc_04A2DC
    CMP #$000D
    BEQ loc_04A2D2
    SEP #$20
    STA $7EF000, X
    XBA 
    LDA $0EE7
    STA $7EF001, X
    INX 
    INX 
    REP #$20
    BRA loc_04A2AD

  loc_04A2D2:
    PLX 
    TXA 
    CLC 
    ADC #$0040
    TAX 
    PHX 
    BRA loc_04A2AD

  loc_04A2DC:
    PLA 
    PLP 
    RTS 
}

code_04A2DF {
    PHP 
    PHX 
    REP #$20
    LDA $0558
    BNE loc_04A2FF
    LDA #$0000
    LDX #$0000

  loc_04A2EE:
    STA $7EF000, X
    INX 
    INX 
    CPX #$0800
    BNE loc_04A2EE
    LDA #$0001
    TSB $0EE2

  loc_04A2FF:
    STZ $0559
    PLX 
    PLP 
    RTL 
}

code_04A305 {
    PHP 
    PHX 
    REP #$20
    LDA #$2020
    LDX #$0700

  loc_04A30F:
    STA $7EF000, X
    INX 
    INX 
    CPX #$0740
    BNE loc_04A30F
    LDA #$0001
    TSB $0EE2
    PLX 
    PLP 
    RTL 
}

code_04A323 {
    LDX #$FFFF
    STX $00
    LDX #$6800
    STX $VMADDL
    LDA #$09
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDX #$0000
    STX $A1T0L
    LDA #$00
    STA $A1B0
    LDX #$2000
    STX $DAS0L
    LDA #$01
    STA $MDMAEN
    RTL 
}

code_04A34F {
    PHP 
    REP #$20
    LDA #$0000
    LDX #$0000

  loc_04A358:
    STA $7E0000, X
    INX 
    INX 
    CPX #$0100
    BNE loc_04A358
    LDX #$0200

  loc_04A366:
    STA $7E0000, X
    INX 
    INX 
    BNE loc_04A366
    LDX #$0000

  loc_04A371:
    STA $7F0000, X
    INX 
    INX 
    BNE loc_04A371

  loc_04A379:
    PHB 
    LDX #$0000

  loc_04A37D:
    LDA $@const_04A3B8, X
    BMI loc_04A391
    TAY 
    LDA $@const_04A3B8+2, X
    STA $0000, Y
    INX 
    INX 
    INX 
    INX 
    BRA loc_04A37D

  loc_04A391:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDX #$0000

  loc_04A39C:
    LDA $@const_04A422, X
    BMI loc_04A3B0
    TAY 
    LDA $@const_04A422+2, X
    STA $0000, Y
    INX 
    INX 
    INX 
    INX 
    BRA loc_04A39C

  loc_04A3B0:
    PLB 
    PLP 
    RTL 
}

code_04A3B3 {
    PHP 
    REP #$20
    BRA loc_04A379
}
---------------------------------------------

const_04A3B8 [
  const < #$082E, #$A000 >   ;00
  const < #$0830, #$D000 >   ;01
  const < #$0832, #$2000 >   ;02
  const < #$0834, #$3000 >   ;03
  const < #$0836, #$2000 >   ;04
  const < #$0838, #$2800 >   ;05
  const < #$083A, #$3A00 >   ;06
  const < #$083C, #$3C10 >   ;07
  const < #$083E, #$3B08 >   ;08
  const < #$0840, #$3D18 >   ;09
  const < #$0852, #$0000 >   ;0A
  const < #$0854, #$0100 >   ;0B
  const < #$003C, &map_meta.mapMeta_list >   ;0C
  const < #$003E, *map_meta.mapMeta_list >   ;0D
  const < #$0524, #$548B >   ;0E
  const < #$0528, #$60AB >   ;0F
  const < #$067A, #$0080 >   ;10
  const < #$067C, #$8000 >   ;11
  const < #$067E, #$0040 >   ;12
  const < #$0680, #$4000 >   ;13
  const < #$0682, #$0020 >   ;14
  const < #$0684, #$0010 >   ;15
  const < #$0674, #$0091 >   ;16
  const < #$0610, #$0001 >   ;17
  const < #$05F2, #$0001 >   ;18
  const < #$0EE6, #$0008 >   ;19
]

const_04A422 [
  const < #$4040, #$422A >   ;00
  const < #$4042, #$423A >   ;01
  const < #$4044, #$424A >   ;02
  const < #$4046, #$425A >   ;03
  const < #$4048, #$426A >   ;04
  const < #$404A, #$427A >   ;05
  const < #$404C, #$428A >   ;06
  const < #$404E, #$429A >   ;07
  const < #$4050, #$42AA >   ;08
  const < #$4052, #$42BA >   ;09
  const < #$4054, #$42CA >   ;0A
  const < #$4056, #$42DA >   ;0B
  const < #$4058, #$42EA >   ;0C
  const < #$405A, #$42FA >   ;0D
  const < #$405C, #$430A >   ;0E
  const < #$405E, #$431A >   ;0F
  const < #$4060, #$432A >   ;10
  const < #$4062, #$433A >   ;11
  const < #$4064, #$434A >   ;12
  const < #$4066, #$435A >   ;13
  const < #$4068, #$436A >   ;14
  const < #$406A, #$437A >   ;15
  const < #$406C, #$438A >   ;16
  const < #$406E, #$439A >   ;17
]
---------------------------------------------

code_04A484 {
    PHP 
    LDX #$0000

  loc_04A488:
    REP #$20
    LDA $@unk10_04A4A1, X
    BMI loc_04A49F
    TAY 
    SEP #$20
    LDA $@unk10_04A4A1+2, X
    STA $0000, Y
    INX 
    INX 
    INX 
    BRA loc_04A488

  loc_04A49F:
    PLP 
    RTL 
}
---------------------------------------------

unk10_04A4A1 [
  unk10 < #$420B, #00 >   ;00
  unk10 < #$420C, #00 >   ;01
  unk10 < #$2100, #80 >   ;02
  unk10 < #$2101, #02 >   ;03
  unk10 < #$2102, #00 >   ;04
  unk10 < #$2103, #00 >   ;05
  unk10 < #$2105, #09 >   ;06
  unk10 < #$2106, #00 >   ;07
  unk10 < #$2107, #23 >   ;08
  unk10 < #$2108, #33 >   ;09
  unk10 < #$2109, #78 >   ;0A
  unk10 < #$210A, #00 >   ;0B
  unk10 < #$210B, #00 >   ;0C
  unk10 < #$210C, #06 >   ;0D
  unk10 < #$210D, #00 >   ;0E
  unk10 < #$210D, #00 >   ;0F
  unk10 < #$210E, #00 >   ;10
  unk10 < #$210E, #00 >   ;11
  unk10 < #$210F, #00 >   ;12
  unk10 < #$210F, #00 >   ;13
  unk10 < #$2110, #00 >   ;14
  unk10 < #$2110, #00 >   ;15
  unk10 < #$2111, #00 >   ;16
  unk10 < #$2111, #00 >   ;17
  unk10 < #$2112, #00 >   ;18
  unk10 < #$2112, #00 >   ;19
  unk10 < #$2113, #00 >   ;1A
  unk10 < #$2113, #00 >   ;1B
  unk10 < #$2114, #00 >   ;1C
  unk10 < #$2114, #00 >   ;1D
  unk10 < #$2115, #80 >   ;1E
  unk10 < #$2116, #00 >   ;1F
  unk10 < #$2117, #00 >   ;20
  unk10 < #$211A, #80 >   ;21
  unk10 < #$211B, #01 >   ;22
  unk10 < #$211B, #00 >   ;23
  unk10 < #$211C, #00 >   ;24
  unk10 < #$211C, #00 >   ;25
  unk10 < #$211D, #00 >   ;26
  unk10 < #$211D, #00 >   ;27
  unk10 < #$211E, #00 >   ;28
  unk10 < #$211E, #00 >   ;29
  unk10 < #$211F, #00 >   ;2A
  unk10 < #$211F, #00 >   ;2B
  unk10 < #$2120, #00 >   ;2C
  unk10 < #$2120, #00 >   ;2D
  unk10 < #$2121, #00 >   ;2E
  unk10 < #$2123, #33 >   ;2F
  unk10 < #$2124, #33 >   ;30
  unk10 < #$2125, #33 >   ;31
  unk10 < #$2126, #00 >   ;32
  unk10 < #$2127, #FF >   ;33
  unk10 < #$2128, #00 >   ;34
  unk10 < #$2129, #00 >   ;35
  unk10 < #$212A, #00 >   ;36
  unk10 < #$212B, #00 >   ;37
  unk10 < #$212C, #04 >   ;38
  unk10 < #$212D, #00 >   ;39
  unk10 < #$212E, #00 >   ;3A
  unk10 < #$212F, #00 >   ;3B
  unk10 < #$2130, #82 >   ;3C
  unk10 < #$2131, #00 >   ;3D
  unk10 < #$2132, #E0 >   ;3E
  unk10 < #$2133, #00 >   ;3F
  unk10 < #$4200, #00 >   ;40
  unk10 < #$4201, #FF >   ;41
  unk10 < #$4202, #00 >   ;42
  unk10 < #$4203, #00 >   ;43
  unk10 < #$4204, #00 >   ;44
  unk10 < #$4205, #00 >   ;45
  unk10 < #$4206, #00 >   ;46
  unk10 < #$4207, #00 >   ;47
  unk10 < #$4208, #00 >   ;48
  unk10 < #$4209, #00 >   ;49
  unk10 < #$420A, #00 >   ;4A
  unk10 < #$420D, #01 >   ;4B
]
---------------------------------------------

spc_04A587 #C80B000420CDCFBDE8005DAFC8F0D0FBC248BC3F6F0AA248E8008D0C3F01068D1C3F01068D2C3F01068D3C3F0106E8108D5D3F0106E830C4F1E810C4FAE810C4FBC453E803C4F1E43648FF244AC4388D0AAD05F007B008694D4CD00FE34C0CF63D0EC4F2F6470E5DE6C4F3FEE4CB45CB46EBFDF0FCE840CF608443C4439015E5FD0F6814F007E431F0033F800E694D4CF002AB4CE453EBFEF0FCCF608451C451B004AD00F0443F2C07E431F035EB61E431CFE8FFCFCB6BEB63E431CFE8FFCFCB6C8D60E431CFE8FFCFDD8D0C3F01068D1C3F0106E430F00A8B31D0068F00043F3106CD003FFF045F4304E404F012CD008F0147F4D5F0033F5C0D3D3D0B47D0F35F4304F404D4F4F4F474F4D0FAD4006FADCA90053F91088DA4ADC8B0F2E41A2447D0ECDD287F6084506095F002D57D03F5A503D57C03F5A1025CE8007CD58C02E800D4ACD50001D5C802D4C009475E094745F56402D498F01EF56502D499F57802D00AF57D0380B57902D57D03F5790260957D033F030B3F1B0B8D00E41180A834B009E41180A813B006DC1C7A10DA104DE4111C8D00CD189E5DF6530EC415F6520EC414F6550E2DF6540EEE9A14EB10CFDD8D007A14CB151C2B15C4142F044B157C3DC806D0F8C414CEF52802EB15CFDA16F52802EB14CF6DF52902EB14CF7A16DA16F52902EB15CFFDAE7A16DA16F56C0E0802FDE4163FF905FCE4172DE447241AAED004CBF2C4F36F8D00F7403A402DF7403A40FDAE6F8FFF308FFF31C4046F2DE5FE0FECFF0FDA3BE8005DC73B3A3BD0FAAE6FE4D5F044E800C46BC46C8FFF5C8FFF0E8F0004E8008D0C3F01068D1C3F01068D2C3F01068D3C3F0106A248E800C4D5C4D7C4D9C4DBC4DDC4DFC4E1C4E3C4E5C4E7C431E8013F6F0A6F8FFF0E6F3F870FC408C4046F68F0F0A768F1F08668F2F0E868FFF0E86FE4F46890F0126891F01280A8106870B0061CC43E8FFF5E6F8F01326F8F00326FC4041CF0326802D0D73F1D06E5FC0FECFD0FDA403A403A408F020CE800C4308F0031C45FC439C436C4E5C4E7C43DC43EC4F58F000ED248E41A48FF0E46006FCD0E8F8047E800D50503E80A3FFD08D51502D5A503D5F002D56402D4ADD4C11D1D4B47D0E0C45AC468C454C450C4428F00598F20536FEB08E40068F090035F8606C4087E00F0035FB706E404F0E78F000EE40CF05E6E0CA8FA3DF53F0606D020FDD0098FFF3D8FFFF55FB7068B421005C4428F003D3F0606F842F0DCDA402FD8AB3DDA168D0FF716D6D400DC10F8CD008F0147F4D5F00AF51502D005E8003F9108E800D5B803D484D485BCD4703D3D0B47D0E0CD00D85E8F0147D844F4D5F06C9B70D0623F8708D01DF5B803F08A3F070AF5B8039CD5B803D0EAF53C02D4D4F53D02D4D52FDE3020D500023F870830182D9F2807FDF60013D50102AE280FFDF60813D514023F870868E090053F75082FB33F0C05F50002D470FDF50102CFDDD001BCD4712F033F6B0C3FE30A3D3D0B47D088E454F00BBA567A526E5402BA54DA52E468F015BA647A60DA60BA667A626E6806BA68DA60EB6ADA62E45AF00EBA5C7A586E5A02BA5ADA588FFF5ECD008F0147F4D5F0033FA20B3D3D0B47D0F36F1CFDF6830A2DF6820A2DDD5CFDF6220BF008E7D4BBD4D002BBD5FD6FD51502EB34D011FD100680A8CA60845F4D5DF5E00FCE2F09FD100680A8CA6084398D06CFDA1460980014981215E41A2447D0384DF56C0E08045D8D00F714100E281F3820480E4800094749DD2F07E4474E4900F714D8F2C4F33DFCAD04D0F4CEF714D52902FCF714D528026FD56903281FD54103E800D540036FD4852D3F8708D5680380B54103CE3F260BD55403DDD555036FD5A0023F8708D58D023F8708D4ADD5B502E800D5A1026FD5A1022D8D00F4ADCE9EF844D5B4026FDD80A81EFDE800DA58E431D0038FFF316FC45A3F8708C45B80A459F85A3F260BDA5C6FE434D004E800DA526FC4543F8708C45580A453F8543F260BDA566FC4506FD5F0026FD5DC023F8708D5C9023F8708D4C16FE8012F02E800D57802DDD565023F8708D564023F8708D579026FD564026FEB34F00780A800B002E800D50503E800D504036FD4842D3F8708D52C0380B50503CE3F260BD51803DDD519036FD5A5036FD550023F8708D551023F8708D5B803F4D4D53C02F4D5D53D02F55002D4D4F55102D4D56FC44A3F8708E800DA603F8708E800DA62B2486FC4683F8708C46980A461F8683F260BDA643F8708C46A80A463F8683F260BDA666FDA60DA62A2486F3F6F0A3F8708C44E3F87088D08CF5D8D0FF51E0E3F01063DDD608810FD10F2F8446FC44D8D7DCBF2E4F3644DF029280F48FFF34C0360844CC44C8D04F63D0EC4F2E800C4F3FEF5E44808208D6C3F0106E44D8D7D3F01061C1C1C48FF8088FF8D6D5F01062D7D6810900380A8049F5C608805FDAE08803FF905FC6D3F8708C43F3F87089F1C043FEE3FF9056FEB34D003C45F6FC4396FF498D033E7D468F9D02D3F89083F8708D4993F8708D4983F870860845095F002287FD5A40380B57D03FB986DCE3F260BD59003DDD591036FF57D03C411F57C03C4106FED6B12100348FFBC8D009E2DE8009EEEF844F31206DA14BA1C9A146F9108FD080B09240930094B095C096E09770989098C0990099C09BD09D109EE093B099F09A309B909EA09120A460A4D0A250AF30AD90A0000000000000000B10A0101020300010201020101030001020301030300010300030303010000000001F484F009E8048D039B843F420CFBC1F023F5DC02DEC01B09475EF5C8021007FCD004E8802F046095C902D5C8023FE80D2F07BBC0E8FF3FF30DF485F009E8408D039B853F420CE447245EF053F54103FDF54003DA10F56C0EC412E432F0098F0A118F00108F0A11EB11F60A0E80B6090EEB10CFDDEB116096090EFDF52D03CFF569031C1312011CDD900348FFBCEB123FF9058D14E8009A10DA10AB123312C86F09475EDA14DA164DEE60D00F982716687CF01560E800D714FC2F099814163F640CFCF7149716D7146FF471F0649B71F005E802DE705BF5B803C417F4D4FBD5DA148D00F714F01C3005FCF71410FB68C8F03F68EFF02968E090306DFDAE96A20AFD2FE0E417F0238B17D00AF53D022DF53C02EE2FCAF551022DF55002EE2FC0FCF7142DFCF714FDAE2FB5E4478D5C3FF905F213F498F02CF499F0049B992F24E2139B98D00BF5A503D57C03F5A4032F1060F57C03959003D57C03F57D03959103D57D033F1B0BF4ADF04CF5A002DEAC44F5000175A102D005F5B5022F0D40BB0020FDF002F4AD6095B402D4ADF58C0260958D02D58C02C4121C1C900248FFFDF4AD68F19005280FCF2F04CFDD8D003FD30D5F7605BBACE313F86FF213F4C1F009F5DC02DEC0033FDB0DF54103FDF54003DA10F485F00AF55503FDF554033FBD0DF313033FF70BF213F57D03FDF57C03DA10F498F00EF499D00AF59103FDF590033FBD0DF4ADF0AFF5A002DEACA9EB51F58D02CFDD60958C025F380DE213CB123F380B6DEB51CFCB148F0015EB51AECF7A143F380B7A10DA106FE213EB51F5C902CFDD6095C8021C900248FFFBC1CFDD48FFEB34D003EB59CFF51402CFF50503CFDDCFDDD52D036F000103070D151E293442515E676E73777A7C7D7E7F7F0000000000000058BFDBF0FE070C0C0C212B2B13FEF3F9343300D9E501FCEB2C3C0D4D6C4C5C3D2D5C6B6C4E3848450E494B465F08DE086509F4098C0A2C0BD60B8B0C4A0D140EEA0ECD0FBE100000100020003000400050006000700060007000FA1A37383F1A8FFF348F005E8F4047CD10E4F6F00C0947460947370947363FC30E3F2E0F8F8047CD12E4F7F00C0947460947370947363FC30E3F2E0F8F0034FA371A6F1C4D5DF50114FDF50014CED4D4DBD5E896D50503E80A3FFD08E8003F9108E800D51502D5A503D5F002D56402D4ADD4C1D5B803D484D485E802D4706FE44748FFFD2437C437DD2436C43609475EFA475C0947468F00344D7D80A8045DF515023F9108CE8FFF34E800D4D56FF4D5F054D8449B70D0453F8708F0C23020D500023F870830182D9F2807FDF60013D50102AE280FFDF60813D514023F870868E090053F75082FD03F0C05F50002D470FDF50102CFDDD001BCD4712F033F6B0C3FE30A3FA20B6F8DBBE8AADAF4E4F468CCD0FA2F1EEBF4D0FC7EF4D010CBF4E4F5D60000FCD0F2ACA30F5F990F10EA7EF410E6BAF6C5A20FCCA30FEBF4E4F5CBF4D0D2CD33D8F16F00000004
---------------------------------------------

code_04B157 {
    BRK #$00
    RTS 
}

code_04B15A {
    BRK #$02
    STZ $0872

  loc_04B15F:
    COP [mark_resume]
    LDA $0872
    BNE loc_04B167
    RTL 

  loc_04B167:
    SEP #$20
    PHX 
    LDX #$000A
    JSL $@chunk_008000.code_008297
    LDY #$&chunk_008000.code_008614
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    COP [delay_frames] ( #$003C )
    LDA $0872
    BEQ loc_04B185
    RTL 

  loc_04B185:
    BRA loc_04B15F
}
---------------------------------------------

code_04B58B {
    LDA #$0000
    STA $06
    LDA #$1000
    STA $08
    COP [load_spritemap] ( @spritemap_12B000, #01 )
    COP [set_sprite_palette] ( #00 )
    COP [branch_if_flag] ( #$8328, &code_04B5AD )
    COP [branch_if_flag] ( #$8329, &code_04B66C )
    COP [destroy_self]
    RTL 
}

code_04B5AD {
    LDA #$FFF0
    STA $056E
    STX $0EF2
    COP [branch_if_at_xy_facing] ( #18, #19, #00, &code_04B61B )

  loc_04B5BD:
    COP [walk_to_y] ( #03, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5BD

  loc_04B5CA:
    COP [walk_to_x] ( #06, #01, #02 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5CA

  loc_04B5D7:
    COP [walk_to_y] ( #03, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5D7

  loc_04B5E4:
    COP [walk_to_x] ( #06, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5E4

  loc_04B5F1:
    COP [walk_to_y] ( #03, #01, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5F1

  loc_04B5FE:
    COP [walk_to_x] ( #06, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B5FE

  loc_04B60B:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [request_map] ( #$0078, #04, #03, #02, #07 )
    JMP $&code_04B742
}

code_04B61B {
    COP [walk_to_x] ( #06, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04B61B

  loc_04B628:
    COP [walk_to_y] ( #03, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B628

  loc_04B635:
    COP [walk_to_x] ( #06, #01, #02 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B635

  loc_04B642:
    COP [walk_to_y] ( #03, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B642

  loc_04B64F:
    COP [walk_to_x] ( #06, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B64F

  loc_04B65C:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [request_map] ( #$0018, #04, #03, #25, #16 )
    JMP $&code_04B742
}

code_04B66C {
    LDA #$FFF0
    STA $056E
    STX $0EF2
    COP [branch_if_at_xy_facing] ( #25, #13, #00, &code_04B6E7 )

  loc_04B67C:
    COP [walk_to_y] ( #03, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B67C

  loc_04B689:
    COP [walk_to_x] ( #06, #01, #02 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B689

  loc_04B696:
    COP [walk_to_y] ( #03, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B696

  loc_04B6A3:
    COP [walk_to_x] ( #06, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B6A3

  loc_04B6B0:
    COP [walk_to_y] ( #03, #01, #1E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B6B0

  loc_04B6BD:
    COP [walk_to_x] ( #06, #01, #25 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B6BD

  loc_04B6CA:
    COP [walk_to_y] ( #03, #01, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B6CA

  loc_04B6D7:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [request_map] ( #$00E7, #04, #02, #0D, #05 )
    JMP $&code_04B742
}

code_04B6E7 {
    COP [walk_to_y] ( #03, #01, #1E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04B6E7

  loc_04B6F4:
    COP [walk_to_x] ( #06, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B6F4

  loc_04B701:
    COP [walk_to_y] ( #03, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B701

  loc_04B70E:
    COP [walk_to_x] ( #06, #01, #02 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B70E

  loc_04B71B:
    COP [walk_to_y] ( #03, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B71B

  loc_04B728:
    COP [walk_to_x] ( #06, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04B728

  loc_04B735:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [request_map] ( #$0018, #04, #02, #29, #16 )
}

code_04B742 {
    LDA $05A8
    STA $0608
    LDA $00
    SEC 
    SBC #$0008
    STA $060A
    LDA $02
    SEC 
    SBC #$0030
    STA $060C
    COP [set_anim_spd] ( #04, #08 )
    COP [wait_anim_frames]
    COP [mark_resume]
    RTL 
}
---------------------------------------------

code_04BC40 {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008E08
    JSL $@chunk_008000.code_008277
    PLX 

  code_04BC56:
    COP [gate_flag] ( #$0322 )
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [yield_to] ( @code_04BC56 )
}
---------------------------------------------

code_04BC6C {
    INC $085C
    COP [mark_resume]
    LDY $30
    LDA $080A
    CMP $34
    PHP 
    BEQ loc_04BC8A
    BPL loc_04BC83
    CLC 
    ADC $0000, Y
    BRA loc_04BC87

  loc_04BC83:
    SEC 
    SBC $0000, Y

  loc_04BC87:
    STA $080A

  loc_04BC8A:
    LDA $080E
    CMP $36
    BEQ loc_04BCA7
    BPL loc_04BC99
    CLC 
    ADC $0000, Y
    BRA loc_04BC9D

  loc_04BC99:
    SEC 
    SBC $0000, Y

  loc_04BC9D:
    STA $080E
    PLP 

  loc_04BCA1:
    LDA $0002, Y
    STA $30
    RTL 

  loc_04BCA7:
    PLP 
    BNE loc_04BCA1
    INC $22
    LDA $32
    BNE loc_04BCB1
    RTL 

  loc_04BCB1:
    STZ $085C
    COP [destroy_self]
    RTL 
}
---------------------------------------------

code_04BE0E {
    COP [solid_off]
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd] ( #00, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #08 )
    COP [wait_anim_frames]
    LDA $00
    CMP $0BA6
    BEQ loc_04BE5B
    BMI loc_04BE4B

  loc_04BE3B:
    COP [set_anim_vx] ( #07, #07 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_04BE3B
    COP [destroy_self]
    RTL 

  loc_04BE4B:
    COP [set_anim_vx] ( #06, #08 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_04BE4B
    COP [destroy_self]
    RTL 

  loc_04BE5B:
    LDA $02
    CMP $0BA8
    BMI loc_04BE72

  loc_04BE62:
    COP [set_anim_vy] ( #04, #07 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_04BE62
    COP [destroy_self]
    RTL 

  loc_04BE72:
    COP [set_anim_vy] ( #05, #08 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_04BE72
    COP [destroy_self]
    RTL 
}

code_04BE82 {
    COP [solid_on]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F9FF )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_04BEB0 {
    COP [solid_on]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$FDFF )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_04BEDE {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_2] ( #13 )
    COP [init_anim_spritemap] ( #0A, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}

code_04BEF9 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_2] ( #1E )
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}

code_04BF14 {
    COP [mark_resume]
    LDA #$000F
    STA $20
    COP [repeat_begin] ( #$000F )
    SEP #$20
    DEC $20
    LDA $20
    STA $INIDISP
    REP #$20
    COP [delay_frames] ( #$0004 )
    COP [repeat_yield]
    COP [return_far]

  code_04BF32:
    COP [mark_resume]
    STZ $20
    COP [repeat_begin] ( #$000F )
    SEP #$20
    INC $20
    LDA $20
    STA $INIDISP
    REP #$20
    COP [delay_frames] ( #$0004 )
    COP [repeat_yield]
    COP [return_far]
}

code_04BF4D {
    PEI ($06)
    LDA #$0800
    TRB $06
    PHX 
    PHD 
    LDA #$0000
    TCD 
    JSL $@chunk_08D15C.code_08F22B
    SEP #$20
    LDA #$14

  loc_04BF62:
    PHA 
    JSL $@chunk_08D15C.code_08EC9F
    JSL $@chunk_008000.code_00804E
    PLA 
    DEC 
    BPL loc_04BF62
    LDA #$20

  loc_04BF71:
    PHA 
    JSL $@chunk_08D15C.code_08EC3C
    JSL $@chunk_008000.code_00804E
    PLA 
    DEC 
    BPL loc_04BF71
    REP #$20
    PLD 
    PLX 
    PLA 
    STA $06
    COP [return_far]
}

code_04BF87 {
    PHX 
    PHY 
    PHD 
    LDA #$0000
    TCD 
    LDA #$0080
    TSB $0B72
    LDA #$0055
    STA $0EE8
    LDA #$5500
    STA $0EEA
    SEP #$20
    PHX 
    LDX #$001A
    JSL $@chunk_008000.code_008223
    LDY #$&chunk_008000.code_008EEB
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20

  code_04BFB4:
    STZ $05F6
    STZ $05F8
    STZ $0E24
    LDX #$0212
    LDA $0672
    ASL 
    CLC 
    ADC $0672
    ASL 
    ASL 
    CLC 
    ADC #$0642
    STA $0B7E
    TAY 
    LDA #$0007
    STA $0B7A
    LDA #$0000
    STA $0000, Y
    STA $0002, Y
    STA $0004, Y
    STA $0006, Y
    STA $0008, Y
    STA $000A, Y

  code_04BFED:
    PHX 
    PHY 
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20

  code_04BFF8:
    LDY #$&chunk_018000.consolestring_01E766
    JSL $@chunk_0B8000.code_0BCCD1
    LDY #$&chunk_018000.consolestring_01E78B
    JSL $@chunk_0B8000.code_0BCCD1
    PLY 
    PLX 
    LDA #$247B
    STA $7EF000, X
    LDA $0ECE
    BNE loc_04C01D
    PHY 
    LDY #$&chunk_018000.string_01CE69
    JSL $@code_049288
    PLY 

  loc_04C01D:
    JSR $&code_04C27C
    CMP #$0000
    BNE loc_04C01D

  code_04C025:
    JSR $&code_04C27C
    BIT #$0800
    BEQ loc_04C030
    JMP $&code_04C062

  loc_04C030:
    BIT #$0400
    BEQ loc_04C038
    JMP $&code_04C082

  loc_04C038:
    BIT #$0200
    BEQ loc_04C040
    JMP $&code_04C0A2

  loc_04C040:
    BIT #$0100
    BEQ loc_04C048
    JMP $&code_04C0B4

  loc_04C048:
    BIT #$8000
    BEQ loc_04C050
    JMP $&code_04C0C9

  loc_04C050:
    BIT #$0080
    BEQ loc_04C058
    JMP $&code_04C0DE

  loc_04C058:
    BIT #$1000
    BEQ loc_04C060
    JMP $&code_04C0FF

  loc_04C060:
    BRA code_04C025
}

code_04C062 {
    LDA $05F8
    BEQ loc_04C073
    DEC $05F8
    TXA 
    SEC 
    SBC #$0080
    TAX 
    JMP $&code_04BFED

  loc_04C073:
    LDA #$0008
    STA $05F8
    TXA 
    CLC 
    ADC #$0400
    TAX 
    JMP $&code_04BFED
}

code_04C082 {
    LDA $05F8
    CMP #$0008
    BCS loc_04C096
    INC $05F8
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JMP $&code_04BFED

  loc_04C096:
    STZ $05F8
    TXA 
    SEC 
    SBC #$0400
    TAX 
    JMP $&code_04BFED
}

code_04C0A2 {
    LDA $05F6
    BNE loc_04C0AA
    JMP $&code_04C17B

  loc_04C0AA:
    DEC $05F6
    DEX 
    DEX 
    DEX 
    DEX 
    JMP $&code_04BFED
}

code_04C0B4 {
    LDA $05F6
    CMP #$0009
    BCC loc_04C0BF
    JMP $&code_04C17B

  loc_04C0BF:
    INC $05F6
    INX 
    INX 
    INX 
    INX 
    JMP $&code_04BFED
}

code_04C0C9 {
    CPY $0B7E
    BNE loc_04C0D1
    JMP $&code_04C025

  loc_04C0D1:
    DEY 
    LDA #$0000
    STA $0000, Y
    INC $0B7A
    JMP $&code_04BFED
}

code_04C0DE {
    LDA $0B7A
    BNE loc_04C0E6
    JMP $&code_04C025

  loc_04C0E6:
    SEP #$20
    LDA $7EF002, X
    STA $0000, Y
    INY 
    LDA #$29
    STA $0879
    REP #$20
    DEC $0B7A
    PHX 
    PHY 
    JMP $&code_04BFF8
}

code_04C0FF {
    CPY $0B7E
    BNE code_04C112
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    PHX 
    PHY 
    JMP $&code_04BFF8

  code_04C112:
    LDA #$0000
    STA $0000, Y
    JSR $&code_04C2D7

  loc_04C11B:
    LDA $0B7A
    BEQ loc_04C12F
    LDA #$2020
    AND #$00FF
    STA $0000, Y
    INY 
    DEC $0B7A
    BRA loc_04C11B

  loc_04C12F:
    INC $0672
    LDA $0672
    CMP #$0001
    BNE loc_04C16E
    SEP #$20
    LDA #$0F

  loc_04C13E:
    JSL $@chunk_008000.code_0080A3
    STA $INIDISP
    DEC 
    BPL loc_04C13E
    REP #$20
    LDA #$0080
    TRB $0B72
    LDY #$&chunk_018000.consolestring_01E82A
    JSL $@chunk_0B8000.code_0BCCD1
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    REP #$20
    LDY #$&chunk_018000.string_01CE1F
    JSL $@code_049288
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    REP #$20

  loc_04C16E:
    STZ $0E24
    STZ $0EE8
    STZ $0EEA
    PLD 
    PLY 
    PLX 
    RTL 
}

code_04C17B {
    LDX #$0504
    STZ $05F6
    STZ $05F8

  code_04C184:
    PHX 
    PHY 
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20

  code_04C18F:
    LDY #$&chunk_018000.consolestring_01E766
    JSL $@chunk_0B8000.code_0BCCD1
    LDY #$&chunk_018000.consolestring_01E78B
    JSL $@chunk_0B8000.code_0BCCD1
    PLY 
    PLX 
    STZ $0E24
    LDA #$247B
    STA $7EF000, X

  loc_04C1A9:
    JSR $&code_04C27C
    CMP #$0000
    BNE loc_04C1A9

  code_04C1B1:
    JSR $&code_04C27C
    BIT #$0800
    BEQ loc_04C1BC
    JMP $&code_04C1E6

  loc_04C1BC:
    BIT #$0400
    BEQ loc_04C1C4
    JMP $&code_04C206

  loc_04C1C4:
    BIT #$0200
    BEQ loc_04C1CC
    JMP $&code_04C226

  loc_04C1CC:
    BIT #$0100
    BEQ loc_04C1D4
    JMP $&code_04C235

  loc_04C1D4:
    BIT #$0080
    BEQ loc_04C1DC
    JMP $&code_04C256

  loc_04C1DC:
    BIT #$8000
    BEQ loc_04C1E4
    JMP $&code_04C241

  loc_04C1E4:
    BRA code_04C1B1
}

code_04C1E6 {
    LDA $05F8
    BEQ loc_04C1F7
    DEC $05F8
    TXA 
    SEC 
    SBC #$0080
    TAX 
    JMP $&code_04C184

  loc_04C1F7:
    LDA #$0002
    STA $05F8
    TXA 
    CLC 
    ADC #$0100
    TAX 
    JMP $&code_04C184
}

code_04C206 {
    LDA $05F8
    CMP #$0002
    BCS loc_04C21A
    INC $05F8
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JMP $&code_04C184

  loc_04C21A:
    STZ $05F8
    TXA 
    SEC 
    SBC #$0100
    TAX 
    JMP $&code_04C184
}

code_04C226 {
    LDX #$0236
    LDA #$0009
    STA $05F6
    STZ $05F8
    JMP $&code_04BFED
}

code_04C235 {
    LDX #$0212
    STZ $05F6
    STZ $05F8
    JMP $&code_04BFED
}

code_04C241 {
    CPY $0B7E
    BNE loc_04C249
    JMP $&code_04C1B1

  loc_04C249:
    DEY 
    LDA #$0000
    STA $0000, Y
    INC $0B7A
    JMP $&code_04C184
}

code_04C256 {
    CPX #$0504
    BNE loc_04C25E
    JMP $&code_04BFB4

  loc_04C25E:
    CPX #$0584
    BNE loc_04C266
    JMP $&code_04C241

  loc_04C266:
    CPY $0B7E
    BEQ loc_04C26E
    JMP $&code_04C112

  loc_04C26E:
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    PHX 
    PHY 
    JMP $&code_04C18F
}

code_04C27C {
    PHP 
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    PLP 
    INC $0E24
    LDA $0E24
    CMP #$0018
    BEQ loc_04C29C
    CMP #$0020
    BCC loc_04C2A9
    STZ $0E24
    LDA #$247B
    BRA loc_04C29F

  loc_04C29C:
    LDA #$2420

  loc_04C29F:
    STA $7EF000, X
    LDA #$0001
    TSB $0EE2

  loc_04C2A9:
    LDA $0560
    AND #$0F00
    ORA $056A
    STA $056A
    STA $056C
    LDA $0560
    RTS 
}

code_04C2BC {
    PHP 
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    PLP 
    LDA $0566
    AND #$0F00
    ORA $056A
    STA $056A
    STA $056C
    LDA $0566
    RTS 
}

code_04C2D7 {
    PHP 
    PHY 
    LDA $0672
    ASL 
    CLC 
    ADC $0672
    ASL 
    ASL 
    PHA 
    CLC 
    ADC #$0642
    TAY 
    PLA 
    CLC 
    ADC #$0612
    TAX 
    SEP #$20

  loc_04C2F1:
    LDA $0000, Y
    BEQ loc_04C2FD
    INY 
    STA $0000, X
    INX 
    BRA loc_04C2F1

  loc_04C2FD:
    LDA #$CC
    STA $0000, X
    PLY 
    PLP 
    RTS 
}

code_04C305 {
    PHB 
    PHX 
    PHY 
    PHD 
    LDA $0B7E
    PHA 
    LDA $0B7A
    PHA 
    LDA #$0000
    TCD 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA #$0055
    STA $0EE8
    LDA #$5500
    STA $0EEA
    LDA $0BA2
    ASL 
    ASL 
    CLC 
    ADC $0B7A
    STA $0BA4

  code_04C335:
    STZ $05F6
    STZ $05F8
    STZ $0E24
    LDX #$0212
    LDA $0BA4
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$422A
    STA $0B7E
    TAY 
    LDA #$0007
    STA $0B7A
    LDA #$0000
    STA $0000, Y
    STA $0002, Y
    STA $0004, Y
    STA $0006, Y
    STA $0008, Y
    STA $000A, Y
    STA $000C, Y
    STA $000E, Y

  code_04C371:
    PHX 
    PHY 
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20

  code_04C37C:
    LDY #$&chunk_018000.consolestring_01E779
    JSR $&code_04C5EE
    LDY #$&chunk_018000.consolestring_01E78B
    JSR $&code_04C5EE
    PLY 
    PLX 
    LDA #$247B
    STA $7EF000, X
    LDA $0ECE
    BNE loc_04C39E
    PHY 
    LDY #$&chunk_018000.string_01CE84
    JSR $&code_04C5FD
    PLY 

  loc_04C39E:
    JSR $&code_04C60C
    CMP #$0000
    BNE loc_04C39E

  code_04C3A6:
    JSR $&code_04C60C
    BIT #$0800
    BEQ loc_04C3B1
    JMP $&code_04C3E3

  loc_04C3B1:
    BIT #$0400
    BEQ loc_04C3B9
    JMP $&code_04C403

  loc_04C3B9:
    BIT #$0200
    BEQ loc_04C3C1
    JMP $&code_04C423

  loc_04C3C1:
    BIT #$0100
    BEQ loc_04C3C9
    JMP $&code_04C435

  loc_04C3C9:
    BIT #$8000
    BEQ loc_04C3D1
    JMP $&code_04C44A

  loc_04C3D1:
    BIT #$0080
    BEQ loc_04C3D9
    JMP $&code_04C45F

  loc_04C3D9:
    BIT #$1000
    BEQ loc_04C3E1
    JMP $&code_04C480

  loc_04C3E1:
    BRA code_04C3A6
}

code_04C3E3 {
    LDA $05F8
    BEQ loc_04C3F4
    DEC $05F8
    TXA 
    SEC 
    SBC #$0080
    TAX 
    JMP $&code_04C371

  loc_04C3F4:
    LDA #$0008
    STA $05F8
    TXA 
    CLC 
    ADC #$0400
    TAX 
    JMP $&code_04C371
}

code_04C403 {
    LDA $05F8
    CMP #$0008
    BCS loc_04C417
    INC $05F8
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JMP $&code_04C371

  loc_04C417:
    STZ $05F8
    TXA 
    SEC 
    SBC #$0400
    TAX 
    JMP $&code_04C371
}

code_04C423 {
    LDA $05F6
    BNE loc_04C42B
    JMP $&code_04C4EF

  loc_04C42B:
    DEC $05F6
    DEX 
    DEX 
    DEX 
    DEX 
    JMP $&code_04C371
}

code_04C435 {
    LDA $05F6
    CMP #$0009
    BCC loc_04C440
    JMP $&code_04C4EF

  loc_04C440:
    INC $05F6
    INX 
    INX 
    INX 
    INX 
    JMP $&code_04C371
}

code_04C44A {
    CPY $0B7E
    BNE loc_04C452
    JMP $&code_04C3A6

  loc_04C452:
    DEY 
    LDA #$0000
    STA $0000, Y
    INC $0B7A
    JMP $&code_04C371
}

code_04C45F {
    LDA $0B7A
    BNE loc_04C467
    JMP $&code_04C3A6

  loc_04C467:
    SEP #$20
    LDA $7EF002, X
    STA $0000, Y
    INY 
    LDA #$29
    STA $0879
    REP #$20
    DEC $0B7A
    PHX 
    PHY 
    JMP $&code_04C37C
}

code_04C480 {
    CPY $0B7E
    BNE code_04C493
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    PHX 
    PHY 
    JMP $&code_04C37C

  code_04C493:
    LDA #$0000
    STA $0000, Y

  loc_04C499:
    LDA $0B7A
    BEQ loc_04C4AD
    LDA #$2020
    AND #$00FF
    STA $0000, Y
    INY 
    DEC $0B7A
    BRA loc_04C499

  loc_04C4AD:
    STZ $0E24
    STZ $0EE8
    STZ $0EEA
    PLA 
    STA $0B7A
    PLA 
    SEC 
    SBC #$0026
    STA $0B7E
    LDA $05, S
    TAX 
    LDA #$0100
    STA $0004, X
    STA $0B70
    LDY #$&chunk_018000.consolestring_01E82A
    JSR $&code_04C5EE
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    REP #$20
    LDY #$&chunk_018000.string_01CE1F
    JSR $&code_04C5FD
    SEP #$20
    JSL $@chunk_008000.code_0080A3
    REP #$20
    PLD 
    PLY 
    PLX 
    PLB 
    RTL 
}

code_04C4EF {
    LDX #$0504
    STZ $05F6
    STZ $05F8

  code_04C4F8:
    PHX 
    PHY 
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20

  code_04C503:
    LDY #$&chunk_018000.consolestring_01E779
    JSR $&code_04C5EE
    LDY #$&chunk_018000.consolestring_01E78B
    JSR $&code_04C5EE
    PLY 
    PLX 
    STZ $0E24
    LDA #$247B
    STA $7EF000, X

  loc_04C51B:
    JSR $&code_04C60C
    CMP #$0000
    BNE loc_04C51B

  code_04C523:
    JSR $&code_04C60C
    BIT #$0800
    BEQ loc_04C52E
    JMP $&code_04C558

  loc_04C52E:
    BIT #$0400
    BEQ loc_04C536
    JMP $&code_04C578

  loc_04C536:
    BIT #$0200
    BEQ loc_04C53E
    JMP $&code_04C598

  loc_04C53E:
    BIT #$0100
    BEQ loc_04C546
    JMP $&code_04C5A7

  loc_04C546:
    BIT #$0080
    BEQ loc_04C54E
    JMP $&code_04C5C8

  loc_04C54E:
    BIT #$8000
    BEQ loc_04C556
    JMP $&code_04C5B3

  loc_04C556:
    BRA code_04C523
}

code_04C558 {
    LDA $05F8
    BEQ loc_04C569
    DEC $05F8
    TXA 
    SEC 
    SBC #$0080
    TAX 
    JMP $&code_04C4F8

  loc_04C569:
    LDA #$0002
    STA $05F8
    TXA 
    CLC 
    ADC #$0100
    TAX 
    JMP $&code_04C4F8
}

code_04C578 {
    LDA $05F8
    CMP #$0002
    BCS loc_04C58C
    INC $05F8
    TXA 
    CLC 
    ADC #$0080
    TAX 
    JMP $&code_04C4F8

  loc_04C58C:
    STZ $05F8
    TXA 
    SEC 
    SBC #$0100
    TAX 
    JMP $&code_04C4F8
}

code_04C598 {
    LDX #$0236
    LDA #$0009
    STA $05F6
    STZ $05F8
    JMP $&code_04C371
}

code_04C5A7 {
    LDX #$0212
    STZ $05F6
    STZ $05F8
    JMP $&code_04C371
}

code_04C5B3 {
    CPY $0B7E
    BNE loc_04C5BB
    JMP $&code_04C523

  loc_04C5BB:
    DEY 
    LDA #$0000
    STA $0000, Y
    INC $0B7A
    JMP $&code_04C4F8
}

code_04C5C8 {
    CPX #$0504
    BNE loc_04C5D0
    JMP $&code_04C335

  loc_04C5D0:
    CPX #$0584
    BNE loc_04C5D8
    JMP $&code_04C5B3

  loc_04C5D8:
    CPY $0B7E
    BEQ loc_04C5E0
    JMP $&code_04C493

  loc_04C5E0:
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    PHX 
    PHY 
    JMP $&code_04C503
}

code_04C5EE {
    PHB 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    REP #$20
    JSL $@chunk_0B8000.code_0BCCD1
    PLB 
    RTS 
}

code_04C5FD {
    PHB 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    REP #$20
    JSL $@code_049288
    PLB 
    RTS 
}

code_04C60C {
    PHB 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    REP #$20
    JSR $&code_04C27C
    PLB 
    RTS 
}

code_04C61A {
    LDA #$2801
    STA $06
    LDA #$0000
    STA $08
    LDA #$1000
    TSB $05C8
    LDA $0B04
    BEQ loc_04C636
    COP [spawn_render_child_flags] ( @code_04C728, #$2801 )

  loc_04C636:
    COP [set_sprite_priority] ( #30 )
    COP [adjust_pos_y] ( #$FFF4 )
    LDA $20
    XBA 
    ASL 
    STA $20
    LDA #$0003
    STA $30
    LDA $22
    BNE code_04C651
    LDA #$00AB
    BRA loc_04C655

  code_04C651:
    JSL $@code_048154

  loc_04C655:
    STA $22
    LDY #$FFF4
    CMP #$0100
    BCC loc_04C667
    TYA 
    CLC 
    ADC $00
    STA $00
    BRA loc_04C682

  loc_04C667:
    LDY #$FFF8
    CMP #$0010
    BCC loc_04C677
    TYA 
    CLC 
    ADC $00
    STA $00
    BRA loc_04C688

  loc_04C677:
    LDY #$FFFC
    TYA 
    CLC 
    ADC $00
    STA $00
    BRA loc_04C68E

  loc_04C682:
    COP [gosub] ( &code_04C6A9 )
    LSR $30

  loc_04C688:
    COP [gosub] ( &code_04C6A9 )
    LSR $30

  loc_04C68E:
    COP [gosub] ( &code_04C6A9 )
    LSR $30
    COP [repeat_begin] ( #$0028 )
    JSR $&code_04C6C5
    COP [repeat_yield]
    STZ $0B04
    LDA #$1000
    TRB $05C8
    COP [destroy_self]
    RTL 
}

code_04C6A9 {
    COP [repeat_begin] ( #$0004 )
    INC $02
    JSR $&code_04C6C5
    COP [repeat_yield]
    COP [yield]
    COP [repeat_begin] ( #$0004 )
    DEC $02
    JSR $&code_04C6C5
    COP [repeat_yield]
    COP [yield]
    COP [return]
}

code_04C6C5 {
    LDA $00
    STA $34
    LDA $02
    STA $36
    STZ $10
    LDA #$0004
    STA $32
    LDA $23
    BIT #$00F0
    BNE loc_04C6EE
    BIT #$000F
    BNE loc_04C6F3
    LDA $22
    BIT #$00F0
    BNE loc_04C6F8
    BIT #$000F
    BNE loc_04C6FD
    BRA loc_04C700

  loc_04C6EE:
    JSR $&code_04C701
    LDA $23

  loc_04C6F3:
    JSR $&code_04C705
    LDA $22

  loc_04C6F8:
    JSR $&code_04C701
    LDA $22

  loc_04C6FD:
    JSR $&code_04C705

  loc_04C700:
    RTS 
}

code_04C701 {
    LSR 
    LSR 
    LSR 
    LSR 
}

code_04C705 {
    AND #$000F
    CLC 
    ADC #$0020
    ORA $20
    PHA 
    LDA $0A
    AND #$3000
    ORA $01, S
    STA $0A
    PLA 
    JSL $@chunk_08D15C.code_08E723
    LDA $34
    CLC 
    ADC #$0007
    STA $34
    LSR $32
    RTS 
}

code_04C728 {
    LDA #$&unk36_list_10D000
    STA $7F2002, X

  loc_04C72F:
    COP [yield]
    COP [spawn_child_guarded] ( #23, #00 )
    LDA $0B04
    BNE loc_04C72F
    LDA $7F0020, X
    DEC 
    PHX 
    TAX 
    LDA #$0000
    STA $7F0E20, X
    PLX 
    LDA #$739C
    STA $7E39F6
    COP [destroy_self]
    RTL 
}

code_04C753 {
    LDA #$2801
    STA $06
    LDA #$0000
    STA $08
    COP [set_sprite_priority] ( #30 )
    COP [adjust_pos_y] ( #$FFF0 )
    LDA $20
    XBA 
    ASL 
    STA $20
    LDA #$0003
    STA $30
    LDA $22
    JMP $&code_04C651
}

code_04C774 {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    COP [set_sprite_priority] ( #20 )
    LDA $20
    XBA 
    ASL 
    STA $20
    STZ $30
    LDA $00
    STA $7F1030, X

  loc_04C78F:
    LDA $7F1030, X
    STA $00
    LDA $05D4
    JSL $@code_048154
    STA $22
    LDY #$FFF8
    CMP #$0010
    BCS loc_04C7A9
    LDY #$FFFC

  loc_04C7A9:
    TYA 
    CLC 
    ADC $00
    STA $00
    COP [repeat_begin] ( #$003C )
    LDA $05D8
    BNE loc_04C7D6
    JSR $&code_04C6C5
    COP [repeat_yield]
    LDA $05D4
    DEC 
    BMI loc_04C7D3
    STA $05D4
    LDA $0878
    BIT #$00FF
    BNE loc_04C78F
    COP [queue_sfx_2] ( #0F )
    BRA loc_04C78F

  loc_04C7D3:
    COP [destroy_self]
    RTL 

  loc_04C7D6:
    COP [repeat_begin] ( #$0010 )
    JSR $&code_04C6C5
    COP [repeat_yield]
    COP [delay_frames] ( #$0010 )
    BRA loc_04C7D6

  loc_04C7E5:
    STZ $0014
    STZ $0018
    LDA $34
    BEQ loc_04C801
    COP [rng_tick]
    LDA $052A
    AND #$03FF
    BEQ loc_04C801

  loc_04C7F9:
    CMP $34
    BCC loc_04C801
    SBC $34
    BRA loc_04C7F9

  loc_04C801:
    STA $0014
    LDA $36
    BEQ loc_04C81A
    COP [rng_tick]
    LDA $052A
    AND #$03FF
    BEQ loc_04C81A

  loc_04C812:
    CMP $36
    BCC loc_04C81A
    SBC $36
    BRA loc_04C812

  loc_04C81A:
    STA $0018
    COP [spawn_render_child] ( @code_04C84C )
    LDA $0014
    CLC 
    ADC $00
    STA $0000, Y
    LDA $0018
    CLC 
    ADC $02
    STA $0002, Y
    LDA $32
    BNE loc_04C841
    LDA $052A
    LSR 
    BCS loc_04C841
    COP [queue_sfx_3] ( #13 )

  loc_04C841:
    COP [delay_frames] ( #$0008 )
    DEC $30
    BPL loc_04C7E5
    COP [destroy_self]
    RTL 
}

code_04C84C {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [init_anim_spritemap] ( #00, @spritemap_128000 )
    COP [wait_anim_done]
    LDA $0006, X
    BIT #$4000
    BNE loc_04C871
    COP [set_sprite_priority] ( #30 )
    COP [init_anim_spritemap] ( #09, @spritemap_128000 )
    COP [wait_anim_done]

  loc_04C871:
    COP [destroy_self]
    RTL 
}

code_04C874 {
    PHB 
    PHX 
    LDX #$0000

  loc_04C879:
    LDA $@const_04C8AF, X
    BMI loc_04C88D
    TAY 
    LDA $@const_04C8AF+2, X
    STA $0000, Y
    INX 
    INX 
    INX 
    INX 
    BRA loc_04C879

  loc_04C88D:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDX #$0000

  loc_04C898:
    LDA $@const_04C8F9, X
    BMI loc_04C8AC
    TAY 
    LDA $@const_04C8F9+2, X
    STA $0000, Y
    INX 
    INX 
    INX 
    INX 
    BRA loc_04C898

  loc_04C8AC:
    PLX 
    PLB 
    RTL 
}
---------------------------------------------

const_04C8AF [
  const < #$0686, #$0000 >   ;00
  const < #$0678, #$0000 >   ;01
  const < #$060E, #$0000 >   ;02
  const < #$05C8, #$0000 >   ;03
  const < #$061E, #$00CC >   ;04
  const < #$062A, #$00CC >   ;05
  const < #$0636, #$00CC >   ;06
  const < #$05A8, #$000B >   ;07
  const < #$0BAA, #$0000 >   ;08
  const < #$0BA6, #$0030 >   ;09
  const < #$0BA8, #$0280 >   ;0A
  const < #$0608, #$0001 >   ;0B
  const < #$060A, #$0070 >   ;0C
  const < #$060C, #$0070 >   ;0D
  const < #$070A, #$0002 >   ;0E
  const < #$070C, #$0001 >   ;0F
  const < #$070E, #$0002 >   ;10
  const < #$0710, #$0003 >   ;11
]
---------------------------------------------

const_04C8F9 [
  const < #$4190, #$0087 >   ;00
  const < #$4220, #$0087 >   ;01
]
---------------------------------------------

code_04F999 {
    PHP 
    PHX 
    REP #$20
    LDA $0EF4
    BEQ loc_04F9CF

  loc_04F9A2:
    TAX 
    LDA $0006, X
    AND #$1200
    EOR #$1200
    BNE loc_04F9CA
    LDA $0676
    CMP #$004E
    BNE loc_04F9C1
    LDA $0006, X
    AND #$DFFF
    STA $0006, X
    BRA loc_04F9CA

  loc_04F9C1:
    LDA $0006, X
    ORA #$2000
    STA $0006, X

  loc_04F9CA:
    LDA $0026, X
    BNE loc_04F9A2

  loc_04F9CF:
    PLX 
    PLP 
    RTL 
}

code_04F9D2 {
    PHX 
    LDA $0BAA
    STA $05B8
    BEQ loc_04FA0C
    DEC 
    BEQ loc_04FA1D
    DEC 
    BEQ loc_04F9F2
    LDA $0BA6
    BIT #$000F
    BEQ loc_04FA01
    LDA $0BB6
    CLC 
    ADC #$0010
    BRA loc_04FA01

  loc_04F9F2:
    LDA $0BA6
    BIT #$000F
    BEQ loc_04FA01
    LDA $0BB6
    SEC 
    SBC #$0010

  loc_04FA01:
    STA $05BC
    LDA $0BA8
    STA $05C0
    BRA loc_04FA35

  loc_04FA0C:
    LDA $0BA8
    BIT #$000F
    BEQ loc_04FA2C
    LDA $0BB8
    CLC 
    ADC #$0010
    BRA loc_04FA2C

  loc_04FA1D:
    LDA $0BA8
    BIT #$000F
    BEQ loc_04FA2C
    LDA $0BB8
    SEC 
    SBC #$0010

  loc_04FA2C:
    STA $05C0
    LDA $0BA6
    STA $05BC

  loc_04FA35:
    LDX $04
    STX $05C4
    LDA $0C
    AND #$0003
    BEQ loc_04FA95
    DEC 
    BEQ loc_04FAB5
    DEC 
    BEQ loc_04FA6E
    LDA $00
    AND #$000F
    CMP #$0008
    BEQ loc_04FA5B

  loc_04FA51:
    LDA $7E3E20, X
    CLC 
    ADC #$0010
    BRA loc_04FA5D

  loc_04FA5B:
    LDA $00

  loc_04FA5D:
    STA $7E3E20, X
    LDA $02
    STA $7E3E5C, X
    JSR $&code_04FAD5
    BCS loc_04FA78
    BRA loc_04FAD3

  loc_04FA6E:
    LDA $00
    AND #$000F
    CMP #$0008
    BEQ loc_04FA82

  loc_04FA78:
    LDA $7E3E20, X
    SEC 
    SBC #$0010
    BRA loc_04FA84

  loc_04FA82:
    LDA $00

  loc_04FA84:
    STA $7E3E20, X
    LDA $02
    STA $7E3E5C, X
    JSR $&code_04FAD5
    BCS loc_04FA51
    BRA loc_04FAD3

  loc_04FA95:
    LDA $02
    BIT #$000F
    BEQ loc_04FAA4

  loc_04FA9C:
    LDA $7E3E5C, X
    CLC 
    ADC #$0010

  loc_04FAA4:
    STA $7E3E5C, X
    LDA $00
    STA $7E3E20, X
    JSR $&code_04FAD5
    BCS loc_04FABC
    BRA loc_04FAD3

  loc_04FAB5:
    LDA $02
    BIT #$000F
    BEQ loc_04FAC4

  loc_04FABC:
    LDA $7E3E5C, X
    SEC 
    SBC #$0010

  loc_04FAC4:
    STA $7E3E5C, X
    LDA $00
    STA $7E3E20, X
    JSR $&code_04FAD5
    BCS loc_04FA9C

  loc_04FAD3:
    PLX 
    RTL 
}

code_04FAD5 {
    LDA $7E3E20, X
    SEC 
    SBC #$0008
    CMP $05BC
    BNE loc_04FAF1
    LDA $7E3E5C, X
    SEC 
    SBC #$0010
    CMP $05C0
    BNE loc_04FAF1
    SEC 
    RTS 

  loc_04FAF1:
    CLC 
    RTS 
}

code_04FAF3 {
    STZ $0B0E
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LDA $0BAA
    BEQ loc_04FB4B
    DEC 
    BEQ loc_04FB68
    DEC 
    BEQ loc_04FB2E
    LDA $0BA6
    SEC 
    SBC $34
    BPL loc_04FB1F
    CMP #$FFF9
    BCS loc_04FB1F
    RTL 

  loc_04FB1F:
    INC $0B0E
    LDA $0BA8
    CMP $36
    BEQ loc_04FB2A
    RTL 

  loc_04FB2A:
    INC $0B0E
    RTL 

  loc_04FB2E:
    LDA $34
    SEC 
    SBC $0BA6
    BPL loc_04FB3C
    CMP #$FFF9
    BCS loc_04FB3C
    RTL 

  loc_04FB3C:
    INC $0B0E
    LDA $0BA8
    CMP $36
    BEQ loc_04FB47
    RTL 

  loc_04FB47:
    INC $0B0E
    RTL 

  loc_04FB4B:
    LDA $0BA8
    SEC 
    SBC $36
    BPL loc_04FB59
    CMP #$FFF9
    BCS loc_04FB59
    RTL 

  loc_04FB59:
    INC $0B0E
    LDA $0BA6
    CMP $34
    BEQ loc_04FB64
    RTL 

  loc_04FB64:
    INC $0B0E
    RTL 

  loc_04FB68:
    LDA $36
    SEC 
    SBC $0BA8
    BPL loc_04FB76
    CMP #$FFF9
    BCS loc_04FB76
    RTL 

  loc_04FB76:
    INC $0B0E
    LDA $0BA6
    CMP $34
    BEQ loc_04FB81
    RTL 

  loc_04FB81:
    INC $0B0E
    RTL 
}

code_04FB85 {
    LDY #$0000
    LDA #$0001
    CMP $070C
    BEQ loc_04FB9F
    INY 
    CMP $070E
    BEQ loc_04FB9F
    INY 
    CMP $0710
    BEQ loc_04FB9F
    LDY #$0000

  loc_04FB9F:
    TYA 
    INC 
    ASL 
    TAY 
    LDA $060E
    AND $&chunk_018000.word_01CC89, Y
    BNE loc_04FBFA
    LDY #$0000
    LDA #$0002
    CMP $070C
    BEQ loc_04FBC5
    INY 
    CMP $070E
    BEQ loc_04FBC5
    INY 
    CMP $0710
    BEQ loc_04FBC5
    LDY #$0000

  loc_04FBC5:
    TYA 
    INC 
    ASL 
    TAY 
    LDA $060E
    AND $&chunk_018000.word_01CC89, Y
    BNE loc_04FBFA
    LDY #$0000
    LDA #$0003
    CMP $070C
    BEQ loc_04FBEB
    INY 
    CMP $070E
    BEQ loc_04FBEB
    INY 
    CMP $0710
    BEQ loc_04FBEB
    LDY #$0000

  loc_04FBEB:
    TYA 
    INC 
    ASL 
    TAY 
    LDA $060E
    AND $&chunk_018000.word_01CC89, Y
    BNE loc_04FBFA
    LDY #$0002

  loc_04FBFA:
    STY $070A
    RTL 
}

code_04FBFE {
    LDY #$0000
    LDA $0A08
    BEQ loc_04FC07
    INY 

  loc_04FC07:
    LDA $0A0A
    BEQ loc_04FC0D
    INY 

  loc_04FC0D:
    LDA $0A0C
    BEQ loc_04FC13
    INY 

  loc_04FC13:
    CPY #$0003
    BCC loc_04FC19
    RTL 

  loc_04FC19:
    CPY #$0002
    BCS loc_04FC45
    LDX $0A08
    BNE loc_04FC24
    RTL 

  loc_04FC24:
    PHD 
    TXA 
    TCD 
    COP [solid_off]
    LDA $02
    CLC 
    ADC #$0020
    STA $02
    COP [solid_on]
    STZ $0A08
    STX $0A0A
    LDA $7F0008, X
    INC 
    INC 
    STA $7F0008, X
    PLD 
    RTL 

  loc_04FC45:
    LDX $0A0A
    BNE loc_04FC4B
    RTL 

  loc_04FC4B:
    PHD 
    TXA 
    TCD 
    COP [solid_off]
    LDA $02
    CLC 
    ADC #$0020
    STA $02
    COP [solid_on]
    STZ $0A0A
    STX $0A0C
    LDA $7F0008, X
    INC 
    INC 
    STA $7F0008, X
    PLD 
    RTL 
}

code_04FC6C {
    STZ $10
    SEC 
    PLB 
    RTL 
}

code_04FC71 {
    PHB 
    SEP #$20
    LDA $7F0002, X
    PHA 
    PLB 
    REP #$20
    LDA $7F000C, X
    ASL 
    CLC 
    ADC $7F0000, X
    TAY 
    LDA $10
    ASL 
    ASL 
    CLC 
    ADC $0000, Y
    CLC 
    ADC $7F0000, X
    TAY 
    LDA $0000, Y
    BMI code_04FC6C
    STA $0E
    LDA $0002, Y
    CLC 
    ADC $7F0000, X
    TAY 
    CLC 
    ADC #$0004
    STA $7F0004, X
    LDA $0A
    ASL 
    PHP 
    LDA $0002, Y
    BCC loc_04FCB7
    XBA 

  loc_04FCB7:
    SEP #$20
    STA $16
    XBA 
    STA $1A
    REP #$20
    LDA $0000, Y
    PLP 
    BPL loc_04FCC7
    XBA 

  loc_04FCC7:
    PHA 
    AND #$00FF
    BIT #$0080
    BEQ loc_04FCD3
    ORA #$FF00

  loc_04FCD3:
    STA $14
    PLA 
    AND #$FF00
    BPL loc_04FCDE
    ORA #$00FF

  loc_04FCDE:
    XBA 
    STA $18
    INC $10
    CLC 
    PLB 
    RTL 
}

code_04FCE6 {
    PHP 
    PHB 
    LDA $7F0004, X
    TAY 
    SEP #$20
    LDA $7F0002, X
    PHA 
    PLB 
    LDA $0000, Y
    STA $7F000E, X
    BMI loc_04FD02
    LDA #$00
    BRA loc_04FD04

  loc_04FD02:
    LDA #$FF

  loc_04FD04:
    STA $7F000F, X
    LDA $0001, Y
    STA $7F0010, X
    BMI loc_04FD15
    LDA #$00
    BRA loc_04FD17

  loc_04FD15:
    LDA #$FF

  loc_04FD17:
    STA $7F0011, X
    LDA $0002, Y
    STA $7F0012, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $7F0016, X
    LDA $0003, Y
    STA $7F0014, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $7F0018, X
    LDA #$00
    STA $7F0013, X
    STA $7F0015, X
    STA $7F0017, X
    STA $7F0019, X
    PLB 
    PLP 
    RTL 
}

code_04FD4E {
    LDY $24
    BNE loc_04FD61
    LDY $26
    STY $0EF4
    BEQ loc_04FD73
    LDA #$0000
    STA $0024, Y
    BRA loc_04FD73

  loc_04FD61:
    LDA $26
    STA $0026, Y
    BNE loc_04FD6D
    STY $0EF6
    BRA loc_04FD73

  loc_04FD6D:
    TAY 
    LDA $24
    STA $0024, Y

  loc_04FD73:
    PHD 
    LDA #$0000
    TCD 
    SEP #$20
    DEC $56
    DEC $56
    REP #$20
    TXA 
    STA ($56)
    PLD 
    RTL 
}

code_04FD85 {
    PHD 
    LDA #$0000
    TCD 

  loc_04FD8A:
    LDA $0026, X
    TAX 
    BEQ loc_04FDA4
    TYA 
    CMP $7F0022, X
    BNE loc_04FDA4
    SEP #$20
    DEC $56
    DEC $56
    REP #$20
    TXA 
    STA ($56)
    BRA loc_04FD8A

  loc_04FDA4:
    PLD 
    LDY $24
    BNE loc_04FDB9
    STX $0EF4
    CPX #$0000
    BEQ loc_04FDC9
    LDA #$0000
    STA $0024, X
    BRA loc_04FDC9

  loc_04FDB9:
    TXA 
    STA $0026, Y
    BNE loc_04FDC4
    STY $0EF6
    BRA loc_04FDC9

  loc_04FDC4:
    LDA $24
    STA $0024, X

  loc_04FDC9:
    TDC 
    TAX 
    PHD 
    LDA #$0000
    TCD 
    SEP #$20
    DEC $56
    DEC $56
    REP #$20
    TXA 
    STA ($56)
    PLD 
    RTL 
}

code_04FDDD {
    LDA $7F0E38
    BNE loc_04FDF7
    ORA #$0001
    STA $7F0E38
    SEP #$20
    PHX 
    LDX #$000C
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20

  loc_04FDF7:
    LDX #$0016

  loc_04FDFA:
    LDA $7F0E20, X
    BEQ loc_04FE06
    DEX 
    DEX 
    BPL loc_04FDFA
    INX 
    INX 

  loc_04FE06:
    RTL 
}

code_04FE07 {
    PHX 

  loc_04FE08:
    LDX $0A02, Y
    BEQ loc_04FE19
    LDA $0000, X
    STA $0AC2, Y
    LDA $0002, X
    STA $0ACE, Y

  loc_04FE19:
    INY 
    INY 
    CPY $0002
    BCC loc_04FE08
    PLX 
    RTL 
}

code_04FE22 {
    PHP 
    REP #$20
    LDY #$0000
    LDA $0B7A
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0814
    STA $14
    LDA $0B7A
    AND #$00F0
    CLC 
    ADC $0818
    STA $18
    LDA $0B82
    JSL $@chunk_0A8000.code_0AF6EA
    LDA $0B7C
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0814
    STA $14
    LDA $0B7C
    AND #$00F0
    CLC 
    ADC $0818
    STA $18
    LDA $0B84
    JSL $@chunk_0A8000.code_0AF6EA
    PLP 
    RTL 
}

code_04FE70 {
    PHP 
    REP #$20
    LDX #$0002
    BRA loc_04FE7E
}

code_04FE78 {
    PHP 
    REP #$20
    LDX #$0000

  loc_04FE7E:
    LDY #$0000
    LDA $0B7A, X
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0814
    STA $14
    LDA $0B7A, X
    AND #$00F0
    CLC 
    ADC $0818
    STA $18
    LDA $0B82, X
    JSL $@chunk_0A8000.code_0AF6EA
    PLP 
    RTL 
}

code_04FEA6 {
    PHP 
    REP #$20
    LDY #$0002
    JSL $@chunk_08D15C.code_08E9B4
    LDY #$0004
    JSL $@chunk_08D15C.code_08E9B4
    LDY #$0006
    JSL $@chunk_08D15C.code_08E9B4
    PLP 
    RTL 
}

code_04FEC0 {
    PHP 
    REP #$20
    LDA $080C
    CLC 
    ADC $0B76
    STA $080C
    STA $0814
    LDA $0810
    CLC 
    ADC $0B78
    STA $0810
    STA $0818
    PLP 
    RTL 
}

code_04FEDF {
    PHP 
    LDA #$17
    STA $05A0
    REP #$20
    JSL $@chunk_08D15C.code_08F205
    LDA #$000F
    STA $056E
    JSL $@chunk_08D15C.code_08F22B
    JSL $@chunk_08D15C.code_08EB81
    LDA #$4E73
    STA $7E380E
    STA $7E3816
    STA $7E381E
    LDA $7E3820
    STA $7E3800
    LDA #$3000
    STA $0838
    LDA #$0000
    STA $080C
    LDA #$0408
    STA $0810
    LDA #$0000
    STA $0B76
    LDA #$0003
    STA $0B78
    STZ $0856
    STZ $0858
    LDY #$0000
    LDA #$1000
    STA $0B74
    CLC 
    ADC #$0011
    TAX 
    SEP #$20
    LDA #$7E
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA $0B86
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA $0B88
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA $0B8A
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA $0B8C
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA $0B8E
    JSL $@chunk_0A8000.code_0AF6C8
    INX 
    LDA #$86
    JSL $@chunk_0A8000.code_0AF6C8
    PLP 
    RTL 
}

code_04FF7B {
    PHP 
    LDA $0596
    STA $05A0
    REP #$20
    JSL $@chunk_08D15C.code_08F218
    LDA #$70FF
    STA $056A
    JSL $@chunk_08D15C.code_08F23E
    LDA #$2800
    STA $0838
    LDA $059E
    AND #$00FF
    XBA 
    STA $080C
    LDA $059F
    AND #$00FF
    XBA 
    STA $0810
    STZ $0856
    STZ $0858
    PLP 
    RTL 
}