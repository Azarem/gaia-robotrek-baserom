?BANK 0B

?INCLUDE 'actor_04B29E'
?INCLUDE 'actor_04BB2E'
?INCLUDE 'actor_04BD1D'
?INCLUDE 'actor_0B80B9'
?INCLUDE 'actor_0BD8F4'
?INCLUDE 'actor_0C8000'
?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0A8000'
?INCLUDE 'unk21_0BB58F'
?INCLUDE 'unk27_01BEE7'
?INCLUDE 'unk36_list_10D000'

!INIDISP                        2100
!BG1SC                          2107
!BG2SC                          2108
!VMADDL                         2116
!VMDATAL                        2118
!WOBJSEL                        2125
!WH0                            2126
!WH1                            2127
!TM                             212C
!TS                             212D
!TMW                            212E
!TSW                            212F
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132
!APUIO2                         2142
!MDMAEN                         420B
!HDMAEN                         420C
!HVBJOY                         4212
!JOY1L                          4218
!JOY2L                          421A
!DMAP0                          4300
!BBAD0                          4301
!A1T0L                          4302
!A1B0                           4304
!DAS0L                          4305
!DMAP1                          4310
!BBAD1                          4311
!A1T1H                          4313
!DAS1H                          4316
!DMAP2                          4320
!BBAD2                          4321
!A1T2H                          4323
!DAS2H                          4326
!DMAP3                          4330
!BBAD3                          4331
!A1T3H                          4333
!DAS3H                          4336
!DMAP4                          4340
!BBAD4                          4341
!A1T4H                          4343
!DAS4H                          4346
!DMAP5                          4350
!BBAD5                          4351
!A1T5H                          4353
!DAS5H                          4356
!DMAP6                          4360
!BBAD6                          4361
!A1T6H                          4363
!DAS6H                          4366
!DMAP7                          4370
!BBAD7                          4371
!A1T7H                          4373
!DAS7H                          4376

---------------------------------------------

code_0B8172 {
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B817E {
    STZ $0B70
    JSR $&code_0BCD82
    LDA #$FFF0
    STA $056E
    LDA #$0040
    TSB $0B72
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [destroy_self]
    RTL 
}

code_0B81A0 {
    LDY #$0000
    BRA loc_0B81A8
}

code_0B81A5 {
    LDY #$0002

  loc_0B81A8:
    PHX 
    LDX $0B7E, Y
    LDA $0006, X
    BNE loc_0B81C6
    CPY #$0000
    BEQ loc_0B81EF
    LDA $0B7E, Y
    CLC 
    ADC #$000A
    STA $0B7E, Y
    TAX 
    STZ $0E24
    BRA loc_0B821E

  loc_0B81C6:
    CMP #$FFFF
    BEQ loc_0B81EF
    STA $0B7E, Y
    TAX 
    STZ $0E24
    LDA $0B7A, Y
    SEC 
    SBC #$0010
    STA $0B7A, Y
    CMP $0000, X
    BCC loc_0B81F4
    DEC 
    CMP $0002, X
    BCS loc_0B81F3
    PHA 
    LDA $0004, X
    DEC 
    BNE loc_0B8232
    PLA 

  loc_0B81EF:
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B81F3:
    INC 

  loc_0B81F4:
    AND #$000F
    PHA 
    LDA $0000, X
    AND #$00F0
    CLC 
    ADC $01, S
    STA $01, S
    PLA 
    STA $0B7A, Y
    CMP $0000, X
    BCC loc_0B821E
    DEC 
    CMP $0002, X
    BCS loc_0B8228
    PHA 
    LDA $0004, X
    DEC 
    BNE loc_0B8232
    PLA 
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B821E:
    LDA $0000, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B8228:
    LDA $0002, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B8232:
    PLA 
    INC 
    PHY 
    LDY #$0000

  loc_0B8238:
    INY 
    SEC 
    SBC $0004, X
    CMP $0000, X
    BPL loc_0B8238
    LDA $0000, X

  loc_0B8245:
    DEY 
    BEQ loc_0B8251
    CLC 
    ADC $0004, X
    CMP $0002, X
    BCC loc_0B8245

  loc_0B8251:
    PLY 
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8259 {
    LDY #$0000
    BRA loc_0B8261
}

code_0B825E {
    LDY #$0002

  loc_0B8261:
    PHX 
    LDX $0B7E, Y
    LDA $0008, X
    BNE loc_0B827F
    CPY #$0000
    BEQ loc_0B82A8
    LDA $0B7E, Y
    CLC 
    ADC #$000A
    STA $0B7E, Y
    TAX 
    STZ $0E24
    BRA loc_0B82D7

  loc_0B827F:
    CMP #$FFFF
    BEQ loc_0B82A8
    STA $0B7E, Y
    TAX 
    STZ $0E24
    LDA $0B7A, Y
    CLC 
    ADC #$0010
    STA $0B7A, Y
    CMP $0000, X
    BCC loc_0B82AD
    DEC 
    CMP $0002, X
    BCS loc_0B82AC
    PHA 
    LDA $0004, X
    DEC 
    BNE loc_0B82EB
    PLA 

  loc_0B82A8:
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B82AC:
    INC 

  loc_0B82AD:
    AND #$000F
    PHA 
    LDA $0000, X
    AND #$00F0
    CLC 
    ADC $01, S
    STA $01, S
    PLA 
    STA $0B7A, Y
    CMP $0000, X
    BCC loc_0B82D7
    DEC 
    CMP $0002, X
    BCS loc_0B82E1
    PHA 
    LDA $0004, X
    DEC 
    BNE loc_0B82EB
    PLA 
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B82D7:
    LDA $0000, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B82E1:
    LDA $0002, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B82EB:
    PLA 
    INC 
    PHY 
    LDY #$0000

  loc_0B82F1:
    INY 
    SEC 
    SBC $0004, X
    CMP $0000, X
    BPL loc_0B82F1
    LDA $0000, X

  loc_0B82FE:
    DEY 
    BEQ loc_0B830A
    CLC 
    ADC $0004, X
    CMP $0002, X
    BCC loc_0B82FE

  loc_0B830A:
    PLY 
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8312 {
    LDY #$0000
    BRA loc_0B831A
}

code_0B8317 {
    LDY #$0002

  loc_0B831A:
    PHX 
    STZ $0E24
    LDX $0B7E, Y
    LDA $0B7A, Y
    CLC 
    ADC $0004, X
    STA $0B7A, Y
    DEC 
    CMP $0002, X
    BCS loc_0B8335
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B8335:
    LDA $0000, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B833F {
    LDY #$0000
    BRA loc_0B8347
}

code_0B8344 {
    LDY #$0002

  loc_0B8347:
    PHX 
    STZ $0E24
    LDX $0B7E, Y
    LDA $0B7A, Y
    SEC 
    SBC $0004, X
    STA $0B7A, Y
    CMP $0000, X
    BCC loc_0B8361
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B8361:
    LDA $0002, X
    STA $0B7A, Y
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B836B {
    LDA #$0000
    STA $7E3804
    LDA #$2100
    STA $7E3822
    LDA #$0040
    STA $7E3824

  code_0B8380:
    COP [set_focus_id] ( #64 )
    COP [spawn_render_child_flags] ( @code_0B860E, #$A000 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
}

code_0B8391 {
    COP [show_dialog_far] ( ^chunk_018000.string_01D75E, &chunk_018000.string_01D75E )
    LDA #$0003
    JSR $&code_0BD839
}

code_list_0B839C [
  &code_0B83A4   ;00
  &code_0B83A9   ;01
  &code_0B83FE   ;02
  &code_0B84A1   ;03
]

code_0B83A4 {
    COP [yield_to] ( @code_0B8391 )
}

code_0B83A9 {
    COP [set_focus_id] ( #65 )
    COP [spawn_render_child_flags] ( @code_0B860E, #$A000 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
    LDY #$&chunk_018000.string_01D787
    LDA #$0000
    JSR $&code_0B8650
    COP [spawn_render_child_flags] ( @code_0B8545, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B83D1 {
    LDA $05DE
    DEC 
    STA $05DC
    JSL $@chunk_0A8000.code_0AF34D
    BCC loc_0B83E1
    JSR $&code_0B87DA

  loc_0B83E1:
    COP [set_focus_id] ( #64 )
    COP [spawn_render_child_flags] ( @code_0B8647, #$A000 )
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [goto_far] ( @actor_04B29E.code_04B2F8 )
}

code_0B83F4 {
    COP [set_focus_id] ( #64 )
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP $&code_0B8380
}

code_0B83FE {
    COP [set_focus_id] ( #66 )
    COP [spawn_render_child_flags] ( @code_0B860E, #$A000 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
    LDY #$&chunk_018000.string_01D7C4
    LDA #$0001
    JSR $&code_0B8650
    COP [spawn_render_child_flags] ( @code_0B8545, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F )
    COP [bind_pad_handler] ( #10, &code_0B842B )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B842B {
    COP [set_focus_id] ( #67 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
    LDA $05DE
    AND #$00FF
    STA $32
    COP [spawn_render_child_flags] ( @code_0B8545, #$8000 )
    COP [spawn_render_child_flags] ( @code_0B8583, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F )
    COP [bind_pad_handler] ( #10, &code_0B8460 )
    COP [bind_pad_handler] ( #00, &code_0B83FE )
    COP [show_dialog_now] ( &chunk_018000.string_01D867 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8460 {
    LDA $05DE
    AND #$00FF
    CMP $32
    BNE loc_0B846D
    JMP $&code_0B85D0

  loc_0B846D:
    COP [show_dialog_now] ( &chunk_018000.string_01D88D )
    LDA #$0902
    JSR $&code_0BD839
}

code_list_0B8477 [
  &code_0B83FE   ;00
  &code_0B83FE   ;01
  &code_0B847D   ;02
]

code_0B847D {
    LDA $32
    DEC 
    XBA 
    PHA 
    LDA $05DE
    DEC 
    AND #$00FF
    ORA $01, S
    JSL $@chunk_0A8000.code_0AF38E
    BCS loc_0B8499
    PLA 
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP $&code_0B83FE

  loc_0B8499:
    PLA 
    COP [show_dialog_now] ( &chunk_018000.string_01D8B3 )
    JMP $&code_0B83FE
}

code_0B84A1 {
    COP [set_focus_id] ( #68 )
    COP [spawn_render_child_flags] ( @code_0B860E, #$A000 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
    LDY #$&chunk_018000.string_01D8D9
    LDA #$0001
    JSR $&code_0B8650
    COP [spawn_render_child_flags] ( @code_0B8545, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F )
    COP [bind_pad_handler] ( #10, &code_0B84CE )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B84CE {
    PHX 
    LDA $05DE
    DEC 
    AND #$00FF
    XBA 
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    JSL $@chunk_0A8000.code_0AF417
    PLX 
    BCC loc_0B84E9
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B84E9:
    COP [set_focus_id] ( #69 )
    COP [spawn_render_child_flags] ( @code_0B861A, #$A000 )
    COP [spawn_render_child_flags] ( @code_0B8545, #$8000 )
    COP [show_dialog_now] ( &chunk_018000.string_01D916 )
    LDA #$0902
    JSR $&code_0BD839
}

code_list_0B8504 [
  &code_0B853B   ;00
  &code_0B853B   ;01
  &code_0B850A   ;02
]

code_0B850A {
    PHX 
    LDA $05DE
    DEC 
    AND #$00FF
    XBA 
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA #$FFFE
    STA $306100, X
    XBA 
    STA $307100, X
    PLX 
    COP [set_focus_id] ( #68 )
    COP [spawn_render_child_flags] ( @code_0B8560, #$8000 )
    COP [delay_frames] ( #$0050 )
    COP [yield_to] ( @code_0B84A1 )
}

code_0B853B {
    STZ $05DE
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP $&code_0B84A1
}

code_0B8545 {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #0E )
    STX $0EEE
    JSR $&code_0B85DD

  loc_0B8559:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_0B8559
}

code_0B8560 {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #0E )
    STX $0EEE
    JSR $&code_0B85DD
    COP [set_anim_spd] ( #1A, #03 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #19, #20 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

code_0B8583 {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    LDA #$1000
    TSB $08
    COP [set_sprite_palette] ( #0E )
    LDY $0EEE
    LDA $0000, Y
    STA $00
    LDA $0002, Y
    STA $02

  loc_0B85A3:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0B85A3
}

code_0B85AA {
    LDA $05DE
    DEC 
    CMP #$0001
    BPL loc_0B85B6
    LDA #$0003

  loc_0B85B6:
    STA $05DE
    JSR $&code_0B85DD
    BRA code_0B85D0
}

code_0B85BE {
    LDA $05DE
    INC 
    CMP #$0004
    BCC loc_0B85CA
    LDA #$0001

  loc_0B85CA:
    STA $05DE
    JSR $&code_0B85DD

  code_0B85D0:
    LDA $0560
    ORA $056A
    STA $056A
    JSR $&code_0B8762
    RTL 
}

code_0B85DD {
    LDA $05DE
    BNE loc_0B85E3
    RTS 

  loc_0B85E3:
    PHX 
    AND #$00FF
    DEC 
    ASL 
    ASL 
    TAX 
    LDA $@unk32_0B8602, X
    PHA 
    LDA $@unk32_0B8602+2, X
    LDX $0EEE
    STA $0002, X
    LDA $01, S
    STA $0000, X
    PLA 
    PLX 
    RTS 
}

unk32_0B8602 [
  unk32 < #$0030, #$005E >   ;00
  unk32 < #$0030, #$007E >   ;01
  unk32 < #$0030, #$009E >   ;02
]

code_0B860E {
    COP [delay_frames] ( #$012C )
    COP [spawn_child] ( #02, #00 )
    COP [child_wait]
    BRA code_0B860E
}

code_0B861A {
    COP [spawn_child_w] ( #07, #02, #00 )
    COP [child_wait]

  loc_0B8621:
    COP [spawn_child] ( #04, #00 )
    COP [child_wait]
    COP [spawn_child] ( #04, #00 )
    COP [child_wait]
    COP [spawn_child] ( #04, #00 )
    COP [child_wait]
    COP [spawn_child] ( #05, #00 )
    COP [child_wait]
    COP [spawn_child] ( #05, #00 )
    COP [child_wait]
    COP [spawn_child] ( #05, #00 )
    COP [child_wait]
    BRA loc_0B8621
}

code_0B8647 {
    COP [spawn_child] ( #07, #00 )
    COP [child_wait]
    COP [destroy_self]
    RTL 
}

code_0B8650 {
    PHA 
    PHY 
    LDA #$8000
    TRB $06
    LDA #$0003
    TRB $05DE
    COP [spawn_child_guarded] ( #03, #00 )
    LDY #$&chunk_018000.string_01CE1F
    JSL $@chunk_048000.code_049288
    PLY 
    JSL $@chunk_048000.code_049288
    PHX 
    PHB 
    SEP #$20
    LDA #$^chunk_08D15C.string_08DA29
    PHA 
    PLB 
    REP #$20
    JSR $&code_0B8690
    PLB 
    PLX 
    PLA 
    BNE loc_0B8684
    LDA $307FFE
    INC 

  loc_0B8684:
    STA $05DE
    JSR $&code_0B8762
    LDA #$8000
    TSB $06
    RTS 
}

code_0B8690 {
    PHD 
    LDA #$0000
    TCD 
    LDY #$&chunk_08D15C.string_08DA29
    LDA #$0000
    PHA 
    LDX #$0000

  code_0B869F:
    JSL $@chunk_0A8000.code_0AF417
    BCS loc_0B86C0
    PHX 
    PHY 
    PHB 
    TXA 
    CLC 
    ADC #$6100
    TAX 
    TXY 
    TYA 
    CLC 
    ADC #$1000
    TAY 
    LDA #$04FD
    MVN #$30, #$30
    PLB 
    PLY 
    PLX 
    BRA loc_0B86F1

  loc_0B86C0:
    PHX 
    PHY 
    PHB 
    TXA 
    CLC 
    ADC #$6100
    TAX 
    TXY 
    TXA 
    CLC 
    ADC #$1000
    TAX 
    LDA #$04FD
    MVN #$30, #$30
    PLB 
    PLY 
    PLX 
    JSL $@chunk_0A8000.code_0AF417
    BCC loc_0B86F1
    PHY 
    TYA 
    SEC 
    SBC #$&chunk_08D15C.string_08DA29
    CLC 
    ADC #$&chunk_08D15C.string_08DA74
    TAY 
    JSL $@chunk_048000.code_049288
    PLY 
    BRA loc_0B873B

  loc_0B86F1:
    PHX 
    PHY 
    LDA $306400, X
    STA $0600
    LDA $306412, X
    STA $0612
    LDA $306414, X
    STA $0614
    LDA $306416, X
    STA $0616
    LDA $306418, X
    STA $0618
    LDA $30641A, X
    STA $061A
    LDA $30641C, X
    STA $061C
    LDA $306486, X
    JSL $@chunk_048000.code_048154
    STA $0686
    LDA $01, S
    TAY 
    JSL $@chunk_048000.code_049288
    PLY 
    PLX 
    PLA 
    INC 
    PHA 

  loc_0B873B:
    TXA 
    CLC 
    ADC #$0500
    TAX 
    TYA 
    CLC 
    ADC #$0019
    TAY 
    CPX #$0F00
    BCS loc_0B874F
    JMP $&code_0B869F

  loc_0B874F:
    STZ $05DC
    PLA 
    BEQ loc_0B875C
    LDA $307FFE
    AND #$0003

  loc_0B875C:
    STA $307FFE
    PLD 
    RTS 
}

code_0B8762 {
    PHX 
    LDX #$1000
    LDA $05DE
    AND #$00FF
    CMP #$0001
    BNE loc_0B8774
    LDX #$0000

  loc_0B8774:
    STX $30
    LDX #$00FE

  loc_0B8779:
    LDA $7EF1C0, X
    AND #$E3FF
    ORA $30
    STA $7EF1C0, X
    DEX 
    DEX 
    BPL loc_0B8779
    LDX #$1000
    LDA $05DE
    CMP #$0002
    BNE loc_0B8798
    LDX #$0000

  loc_0B8798:
    STX $30
    LDX #$00FE

  loc_0B879D:
    LDA $7EF2C0, X
    AND #$E3FF
    ORA $30
    STA $7EF2C0, X
    DEX 
    DEX 
    BPL loc_0B879D
    LDX #$1000
    LDA $05DE
    CMP #$0003
    BNE loc_0B87BC
    LDX #$0000

  loc_0B87BC:
    STX $30
    LDX #$00FE

  loc_0B87C1:
    LDA $7EF3C0, X
    AND #$E3FF
    ORA $30
    STA $7EF3C0, X
    DEX 
    DEX 
    BPL loc_0B87C1
    LDA #$0001
    TSB $0EE2
    PLX 
    RTS 
}

code_0B87DA {
    PHX 
    LDX #$0000
    LDA #$0000

  loc_0B87E1:
    STA $000600, X
    STA $7E4100, X
    INX 
    INX 
    CPX #$0200
    BNE loc_0B87E1

  loc_0B87F0:
    STA $7E4100, X
    INX 
    INX 
    CPX #$0300
    BNE loc_0B87F0
    JSL $@chunk_048000.code_04A3B3
    PLX 
    RTS 
}

code_0B8801 {
    STZ $20
}

code_0B8803 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #C8 )
    COP [yield]
}

code_0B880E {
    COP [set_focus_id] ( #C8 )
    LDY #$&chunk_018000.unk34_01CC99
    STY $0B7E
    LDA $0000, Y
    CLC 
    ADC $20
    STA $0B7A
    STZ $0BA0
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC3B0 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB65F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8860 {
    LDA $0B82
    STA $0BA0
    AND #$0007
    STA $20
    ASL 
    PHX 
    TAX 
    LDA $@code_list_0B8876, X
    DEC 
    PLX 
    PHA 
    RTS 
}

code_list_0B8876 [
  &code_0B9513   ;00
  &code_0B90CE   ;01
  &code_0B8F31   ;02
  &code_0B8C85   ;03
  &code_0B8884   ;04
  &code_0B817E   ;05
  &code_0B817E   ;06
]

code_0B8884 {
    JSR $&code_0BCD59
    COP [set_focus_id] ( #C9 )
    COP [yield]
}

code_0B888C {
    COP [set_focus_id] ( #C9 )
    COP [spawn_render_child] ( @code_0B8A5D )

  code_0B8894:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB679 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B88AA {
    STZ $0E24
    LDA $0610
    CMP #$0001
    BNE loc_0B88B8
    LDA #$0007

  loc_0B88B8:
    DEC 
    DEC 
    STA $0610
    STA $05F2
    JMP $&code_0B8894
}

code_0B88C3 {
    STZ $0E24
    LDA $0610
    CMP #$0005
    BNE loc_0B88D1
    LDA #$FFFF

  loc_0B88D1:
    INC 
    INC 
    STA $0610
    STA $05F2
    JMP $&code_0B8894
}

code_0B88DC {
    COP [set_focus_id] ( #CA )
    COP [spawn_render_child] ( @code_0B8A68 )

  code_0B88E4:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB693 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B88FA {
    STZ $0E24
    LDA $0674
    CMP #$0091
    BEQ loc_0B890F
    LDA #$0091
    JSL $@chunk_0A8000.code_0AFC5D
    JMP $&code_0B88E4

  loc_0B890F:
    LDA #$0090
    JSL $@chunk_0A8000.code_0AFC5D
    JMP $&code_0B88E4
}

code_0B8919 {
    COP [set_focus_id] ( #CB )
    LDA #$0408
    STA $0B7C
    LDA #$0080
    STA $0BA2
    COP [spawn_render_child] ( @code_0B8A7E )
    COP [spawn_render_child] ( @code_0B8C17 )

  loc_0B8932:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB6AD )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8948 {
    JSR $&code_0B8BCE
    BRA loc_0B8932
}

code_0B894D {
    JSR $&code_0B8BE7
    BRA loc_0B8932
}

code_0B8952 {
    COP [set_focus_id] ( #CC )
    LDA #$0488
    STA $0B7C
    LDA #$8000
    STA $0BA2
    COP [spawn_render_child] ( @code_0B8A7E )
    COP [spawn_render_child] ( @code_0B8C17 )

  loc_0B896B:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB6C7 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8981 {
    JSR $&code_0B8BCE
    BRA loc_0B896B
}

code_0B8986 {
    JSR $&code_0B8BE7
    BRA loc_0B896B
}

code_0B898B {
    COP [set_focus_id] ( #CD )
    LDA #$0508
    STA $0B7C
    LDA #$0040
    STA $0BA2
    COP [spawn_render_child] ( @code_0B8A7E )
    COP [spawn_render_child] ( @code_0B8C17 )

  loc_0B89A4:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB6E1 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B89BA {
    JSR $&code_0B8BCE
    BRA loc_0B89A4
}

code_0B89BF {
    JSR $&code_0B8BE7
    BRA loc_0B89A4
}

code_0B89C4 {
    COP [set_focus_id] ( #CE )
    LDA #$0588
    STA $0B7C
    LDA #$4000
    STA $0BA2
    COP [spawn_render_child] ( @code_0B8A7E )
    COP [spawn_render_child] ( @code_0B8C17 )

  loc_0B89DD:
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB6FB )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B89F3 {
    JSR $&code_0B8BCE
    BRA loc_0B89DD
}

code_0B89F8 {
    JSR $&code_0B8BE7
    BRA loc_0B89DD
}

code_0B89FD {
    COP [set_focus_id] ( #CF )
    LDA #$0608
    STA $0B7C
    COP [spawn_render_child] ( @code_0B8A7E )
    COP [spawn_render_child] ( @code_0B8AB8 )
    COP [spawn_render_child] ( @code_0B8B03 )
    COP [spawn_render_child] ( @code_0B8B2F )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB715 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8A21 {
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    LDA $067A
    BEQ loc_0B8A3E
    LDA $067C
    BEQ loc_0B8A3E
    LDA $067E
    BEQ loc_0B8A3E
    LDA $0680
    BNE loc_0B8A5A

  loc_0B8A3E:
    LDY #$&chunk_018000.consolestring_01E94C
    JSR $&code_0BCCB0
    COP [set_focus_id] ( #D0 )
    COP [delay_frames] ( #$0010 )
    STZ $0560
    COP [wait_pad_ack] ( #$C0C0 )
    LDY #$&chunk_018000.consolestring_01E971
    JSR $&code_0BCCB0
    BRA code_0B89FD

  loc_0B8A5A:
    JMP $&code_0B8803
}

code_0B8A5D {
    STZ $0E24
    COP [mark_resume]
    PHX 
    LDX $0B7E
    BRA loc_0B8A87
}

code_0B8A68 {
    STZ $0E24
    COP [mark_resume]
    PHX 
    LDX $0B80
    BRA loc_0B8A87

  loc_0B8A73:
    STZ $0E24
    COP [mark_resume]
    PHX 
    LDX $0B7A
    BRA loc_0B8A87
}

code_0B8A7E {
    STZ $0E24
    COP [mark_resume]
    PHX 
    LDX $0B7C

  loc_0B8A87:
    LDA $0E24
    BNE loc_0B8A91
    INC $0E24
    BRA loc_0B8AA4

  loc_0B8A91:
    INC $0E24
    LDA $0E24
    CMP #$0018
    BEQ loc_0B8AA9
    CMP #$0020
    BCC loc_0B8AB6
    STZ $0E24

  loc_0B8AA4:
    LDA #$247B
    BRA loc_0B8AAC

  loc_0B8AA9:
    LDA #$2420

  loc_0B8AAC:
    STA $7EF000, X
    LDA #$0001
    TSB $0EE2

  loc_0B8AB6:
    PLX 
    RTL 
}

code_0B8AB8 {
    LDY #$&chunk_018000.consolestring_01E89E
    JSR $&code_0BCCB0
    LDA $0610
    CMP #$0001
    BEQ loc_0B8AE5
    CMP #$0003
    BEQ loc_0B8AD6
    CMP #$0005
    BEQ loc_0B8AF4
    LDA #$0003
    STA $0610

  loc_0B8AD6:
    COP [paint_tile_attrs] ( #0C, #$00E6, #03 )
    LDA #$0124
    STA $0B7E
    COP [destroy_self]
    RTL 

  loc_0B8AE5:
    COP [paint_tile_attrs] ( #0C, #$00DA, #03 )
    LDA #$0118
    STA $0B7E
    COP [destroy_self]
    RTL 

  loc_0B8AF4:
    COP [paint_tile_attrs] ( #0C, #$00F0, #03 )
    LDA #$012E
    STA $0B7E
    COP [destroy_self]
    RTL 
}

code_0B8B03 {
    LDY #$&chunk_018000.consolestring_01E8BF
    JSR $&code_0BCCB0
    LDA $0674
    CMP #$0091
    BEQ loc_0B8B20
    COP [paint_tile_attrs] ( #0C, #$0228, #07 )
    LDA #$0266
    STA $0B80
    COP [destroy_self]
    RTL 

  loc_0B8B20:
    COP [paint_tile_attrs] ( #0C, #$0218, #05 )
    LDA #$0256
    STA $0B80
    COP [destroy_self]
    RTL 
}

code_0B8B2F {
    LDY #$&chunk_018000.consolestring_01E8E0
    JSR $&code_0BCCB0
    LDY #$0015
    LDA $067A
    JSR $&code_0B8B5C
    LDY #$0017
    LDA $067C
    JSR $&code_0B8B5C
    LDY #$0019
    LDA $067E
    JSR $&code_0B8B5C
    LDY #$001B
    LDA $0680
    JSR $&code_0B8B5C
    COP [destroy_self]
    RTL 
}

code_0B8B5C {
    PHX 
    PHA 
    TYA 
    ASL 
    CLC 
    ADC #$0400
    TAX 
    LDA $01, S
    BIT #$0080
    BEQ loc_0B8B7A
    LDA $7EF000, X
    AND #$E3FF
    ORA #$0C00
    STA $7EF000, X

  loc_0B8B7A:
    TXA 
    CLC 
    ADC #$0080
    TAX 
    LDA $01, S
    BIT #$8000
    BEQ loc_0B8B95
    LDA $7EF000, X
    AND #$E3FF
    ORA #$0C00
    STA $7EF000, X

  loc_0B8B95:
    TXA 
    CLC 
    ADC #$0080
    TAX 
    LDA $01, S
    BIT #$0040
    BEQ loc_0B8BB0
    LDA $7EF000, X
    AND #$E3FF
    ORA #$0C00
    STA $7EF000, X

  loc_0B8BB0:
    TXA 
    CLC 
    ADC #$0080
    TAX 
    LDA $01, S
    BIT #$4000
    BEQ loc_0B8BCB
    LDA $7EF000, X
    AND #$E3FF
    ORA #$0C00
    STA $7EF000, X

  loc_0B8BCB:
    PLA 
    PLX 
    RTS 
}

code_0B8BCE {
    JSR $&code_0B8C00
    CPY #$0000
    BNE loc_0B8BDB
    LDY #$0006
    BRA loc_0B8BDD

  loc_0B8BDB:
    DEY 
    DEY 

  loc_0B8BDD:
    LDA $067A, Y
    ORA $0BA2
    STA $067A, Y
    RTS 
}

code_0B8BE7 {
    JSR $&code_0B8C00
    CPY #$0006
    BNE loc_0B8BF4
    LDY #$0000
    BRA loc_0B8BF6

  loc_0B8BF4:
    INY 
    INY 

  loc_0B8BF6:
    LDA $067A, Y
    ORA $0BA2
    STA $067A, Y
    RTS 
}

code_0B8C00 {
    LDY #$0000

  loc_0B8C03:
    LDA $067A, Y
    BIT $0BA2
    BNE loc_0B8C0F
    INY 
    INY 
    BRA loc_0B8C03

  loc_0B8C0F:
    SEC 
    SBC $0BA2
    STA $067A, Y
    RTS 
}

code_0B8C17 {
    LDA $0566
    AND #$C0C0
    BNE loc_0B8C20
    RTL 

  loc_0B8C20:
    JSR $&code_0B8C00
    LDA $0566
    AND #$C0C0
    BIT #$0080
    BEQ loc_0B8C3D
    LDA $067A
    ORA $0BA2
    STA $067A
    COP [spawn_render_child] ( @code_0B8B2F )
    RTL 

  loc_0B8C3D:
    BIT #$8000
    BEQ loc_0B8C51
    LDA $067C
    ORA $0BA2
    STA $067C
    COP [spawn_render_child] ( @code_0B8B2F )
    RTL 

  loc_0B8C51:
    BIT #$0040
    BEQ loc_0B8C65
    LDA $067E
    ORA $0BA2
    STA $067E
    COP [spawn_render_child] ( @code_0B8B2F )
    RTL 

  loc_0B8C65:
    BIT #$4000
    BEQ loc_0B8C79
    LDA $0680
    ORA $0BA2
    STA $0680
    COP [spawn_render_child] ( @code_0B8B2F )
    RTL 

  loc_0B8C79:
    RTL 
}

code_0B8C7A {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #D2 )
    COP [yield]
}

code_0B8C85 {
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8C8B {
    COP [set_focus_id] ( #D2 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE1D, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB72F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8CBE {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #D3 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8CCF {
    COP [set_focus_id] ( #D3 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE5C, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB749 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8D02 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #D4 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8D13 {
    COP [set_focus_id] ( #D4 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBE9B, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB763 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8D46 {
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0000
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #D5 )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F2A1
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [spawn_render_child_offset_flags] ( @code_0BBF04, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB77D )
    COP [show_dialog_now] ( &chunk_018000.string_01D1FC )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8DE6 {
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0002
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #D6 )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F2DC
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [spawn_render_child_offset_flags] ( @code_0BBF6A, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB797 )
    COP [show_dialog_now] ( &chunk_018000.string_01D1FC )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8E86 {
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0004
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #D7 )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F317
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [spawn_render_child_offset_flags] ( @code_0BBFD0, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB7B1 )
    COP [show_dialog_now] ( &chunk_018000.string_01D1FC )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8F26 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #00 )
    COP [yield]
}

code_0B8F31 {
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8F37 {
    COP [set_focus_id] ( #00 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBDFD, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB7CB )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8F6A {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #01 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8F7B {
    COP [set_focus_id] ( #01 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE1D, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB7E5 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8FAE {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #02 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B8FBF {
    COP [set_focus_id] ( #02 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE5C, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB7FF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B8FF2 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #03 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B9003 {
    COP [set_focus_id] ( #03 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBE9B, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB819 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9036 {
    LDA #$0202
    JSR $&code_0BCD38
    JSR $&code_0BCE19
    JSR $&code_0BD76F
    COP [set_focus_id] ( #04 )
    COP [yield]
    COP [set_focus_id] ( #04 )
    COP [spawn_render_child_offset_flags] ( @code_0BBEDA, #$003A, #$005A, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB833 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B905C {
    LDA #$08F8
    JSR $&code_0BCD38
    LDY #$0000
    JSR $&code_0BCEB5
    COP [set_focus_id] ( #05 )
    COP [yield]
    COP [set_focus_id] ( #05 )
    COP [spawn_render_child_offset_flags] ( @code_0BBEFE, #$0038, #$004E, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB84D )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9082 {
    LDA #$08F8
    JSR $&code_0BCD38
    LDY #$0002
    JSR $&code_0BCEB5
    COP [set_focus_id] ( #06 )
    COP [yield]
    COP [set_focus_id] ( #06 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF64, #$0038, #$004E, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB867 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B90A8 {
    LDA #$08F8
    JSR $&code_0BCD38
    LDY #$0004
    JSR $&code_0BCEB5
    COP [set_focus_id] ( #07 )
    COP [yield]
    COP [set_focus_id] ( #07 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFCA, #$0038, #$004E, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB881 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B90CE {
    LDA #$00FE
    JSR $&code_0BCD38
    JSR $&code_0BCEDB
    COP [set_focus_id] ( #08 )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+96
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
}

code_0B90E8 {
    COP [set_focus_id] ( #08 )
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )

  code_0B911B:
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB89B )
    COP [show_dialog_now] ( &chunk_018000.string_01D04C )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9126 {
    LDA $0B82
    CMP #$0048
    BNE loc_0B9131
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9131:
    CMP #$008E
    BNE loc_0B9164
    SEP #$20
    LDA $070C
    STA $7E43F2
    LDA $070E
    STA $7E43F3
    LDA $0710
    STA $7E43F4
    REP #$20
    LDA #$000F
    STA $070C
    STA $070E
    STA $0710
    LDA #$0001
    STA $0BA4
    JMP $&code_0B93B8

  loc_0B9164:
    COP [set_focus_id] ( #3B )
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC16F, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
}

code_0B9197 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8B5 )
    COP [show_dialog_now] ( &chunk_018000.string_01D085 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B91A2 {
    COP [set_focus_id] ( #3B )
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC16F, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8B5 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B91D3 {
    COP [show_dialog_now] ( &chunk_018000.string_01D0BD )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B91DD [
  &code_0B9197   ;00
  &code_0B91E3   ;01
  &code_0B9197   ;02
]

code_0B91E3 {
    LDA $0B82
    STA $05EA
    LDY #$0000
    JSL $@chunk_08D15C.code_08F09C
    BCS loc_0B920B
    JSL $@chunk_08D15C.code_08EF7C
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    LDA #$0002
    STA $22
    COP [gosub] ( &code_0B936E )
    JMP $&code_0B90E8

  loc_0B920B:
    COP [show_dialog_now] ( &chunk_018000.string_01D099 )
    JMP $&code_0B9197
}

code_0B9212 {
    COP [set_focus_id] ( #3C )
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1B2, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
}

code_0B9245 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8CF )
    COP [show_dialog_now] ( &chunk_018000.string_01D085 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9250 {
    COP [set_focus_id] ( #3C )
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1B2, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8CF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9281 {
    COP [show_dialog_now] ( &chunk_018000.string_01D0BD )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B928B [
  &code_0B9245   ;00
  &code_0B9291   ;01
  &code_0B9245   ;02
]

code_0B9291 {
    LDA $0B82
    STA $05EA
    LDY #$0002
    JSL $@chunk_08D15C.code_08F09C
    BCS loc_0B92B9
    JSL $@chunk_08D15C.code_08EF7C
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    LDA #$0004
    STA $22
    COP [gosub] ( &code_0B936E )
    JMP $&code_0B90E8

  loc_0B92B9:
    COP [show_dialog_now] ( &chunk_018000.string_01D099 )
    JMP $&code_0B9245
}

code_0B92C0 {
    COP [set_focus_id] ( #3D )
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1F5, #$00D0, #$006E )
}

code_0B92F3 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8E9 )
    COP [show_dialog_now] ( &chunk_018000.string_01D085 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B92FE {
    COP [set_focus_id] ( #3D )
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1F5, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB8E9 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B932F {
    COP [show_dialog_now] ( &chunk_018000.string_01D0BD )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B9339 [
  &code_0B92F3   ;00
  &code_0B933F   ;01
  &code_0B92F3   ;02
]

code_0B933F {
    LDA $0B82
    STA $05EA
    LDY #$0004
    JSL $@chunk_08D15C.code_08F09C
    BCS loc_0B9367
    JSL $@chunk_08D15C.code_08EF7C
    JSR $&code_0BD5F1
    LDY #$&chunk_018000.consolestring_01ED62
    JSR $&code_0BCCB0
    LDA #$0006
    STA $22
    COP [gosub] ( &code_0B936E )
    JMP $&code_0B90E8

  loc_0B9367:
    COP [show_dialog_now] ( &chunk_018000.string_01D099 )
    JMP $&code_0B92F3
}

code_0B936E {
    LDA #$&unk36_list_10D000
    STA $7F2002, X
    PEI ($04)
    LDA $22
    STA $04
    COP [spawn_child_guarded_w] ( #00, #03, #01 )
    PLA 
    STA $04
    COP [mark_resume]
    COP [child_wait]
    PEI ($04)
    LDA $22
    STA $04
    COP [copy_oam_block] ( #00 )
    PLA 
    STA $04
    COP [return]
}

code_0B9395 {
    LDA $0B82
    STA $0B9E
    SEC 
    SBC #$0048
    BCS loc_0B93A4
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B93A4:
    CMP #$0046
    BEQ loc_0B93B1
    CMP #$0032
    BCC loc_0B93B1
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B93B1:
    COP [show_dialog_now] ( &chunk_018000.string_01D147 )
    JMP $&code_0B911B

  code_0B93B8:
    COP [set_focus_id] ( #3F )
    LDY #$0000
    STY $0BA2
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC16F, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB903 )
    COP [show_dialog_now] ( &chunk_018000.string_01D0D6 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B93F3 {
    COP [set_focus_id] ( #3F )
    LDY #$0000
    STY $0BA2
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC16F, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB903 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B942A {
    LDY $0BA2
    LDA $&chunk_018000.word_01CC89+2, Y
    BIT $060F
    BEQ loc_0B948E
    LDA $070C, Y
    CMP #$0003
    BCC loc_0B948E
    LDA $0BA4
    STA $070C, Y
    INC 
    STA $0BA4
    CMP #$0003
    BCS loc_0B9452
    STY $0B9E
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9452:
    LDY #$0000

  loc_0B9455:
    LDA $070C, Y
    CMP #$0003
    BCS loc_0B9461
    INY 
    INY 
    BRA loc_0B9455

  loc_0B9461:
    LDA #$0003
    STA $070C, Y
    LDA $0B9E
    INC 
    INC 
    STA $070A
    JMP $&code_0B90E8
}

code_0B9472 {
    SEP #$20
    LDA $7E43F2
    STA $070C
    LDA $7E43F3
    STA $070E
    LDA $7E43F4
    STA $0710
    REP #$20
    JMP $&code_0B90E8

  loc_0B948E:
    SEP #$20
    LDA #$09
    STA $0879
    REP #$20
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B949A {
    COP [set_focus_id] ( #40 )
    LDY #$0002
    STY $0BA2
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1B2, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC21B, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB91D )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B94D1 {
    COP [set_focus_id] ( #41 )
    LDY #$0004
    STY $0BA2
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child_offset] ( @code_0BC195, #$0040, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1D8, #$0088, #$006E )
    COP [spawn_render_child_offset] ( @code_0BC1F5, #$00D0, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB937 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9508 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #32 )
    COP [yield]
}

code_0B9513 {
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B9519 {
    COP [set_focus_id] ( #32 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBDFD, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB951 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B954C {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #33 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B955D {
    COP [set_focus_id] ( #33 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE1D, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB96B )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9590 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #34 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B95A1 {
    COP [set_focus_id] ( #34 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE5C, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBEBD, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB985 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B95D4 {
    JSR $&code_0BCD59
    JSR $&code_0BCDAA
    COP [set_focus_id] ( #35 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01E99D
    JSR $&code_0BCCF6
}

code_0B95E5 {
    COP [set_focus_id] ( #35 )
    COP [spawn_render_child] ( @code_0BC3D8 )
    COP [spawn_render_child_offset] ( @code_0BBE0D, #$0028, #$0046 )
    COP [spawn_render_child_offset] ( @code_0BBE3F, #$0028, #$0078 )
    COP [spawn_render_child_offset] ( @code_0BBE7E, #$0028, #$00A8 )
    COP [spawn_render_child_offset] ( @code_0BBE9B, #$0028, #$00D8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB99F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9618 {
    JSR $&code_0BCD59
    JSR $&code_0BCF4B
    JSR $&code_0BCF60
    COP [set_focus_id] ( #36 )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0

  code_0B9638:
    COP [set_focus_id] ( #36 )
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child] ( @code_0BC3F8 )
}

code_0B964C {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB9B9 )
    COP [show_dialog_now] ( &chunk_018000.string_01D0F3 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9657 {
    COP [set_focus_id] ( #36 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [spawn_render_child] ( @code_0BC3F8 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB9B9 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9674 {
    COP [show_dialog_now] ( &chunk_018000.string_01D1BB )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B967E [
  &code_0B964C   ;00
  &code_0B9684   ;01
  &code_0B964C   ;02
]

code_0B9684 {
    LDA #$4102
    LDY #$4192
    JSR $&code_0BD633
    JSR $&code_0BCF60
    BRA code_0B964C
}

code_0B9692 {
    COP [show_dialog_now] ( &chunk_018000.string_01D1DB )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B969C [
  &code_0B964C   ;00
  &code_0B96A2   ;01
  &code_0B964C   ;02
]

code_0B96A2 {
    LDA #$4102
    LDY #$0048
    JSR $&code_0BD68D
    JSR $&code_0BCF60
    BRA code_0B964C
}

code_0B96B0 {
    COP [set_focus_id] ( #37 )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+46
    STY $0B80
    LDA $0000, Y
    STA $0B7C
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB9D3 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B96D4 {
    COP [set_focus_id] ( #37 )
    COP [yield]
    LDA $0B7E
    STA $0B80
    LDA $0B7A
    STA $0B7C
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC360 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB9D3 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B96F8 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDY #$0002
    JSR $&code_0BD1B4
    TAY 
    STA $30
    CPX $30
    BEQ loc_0B976E
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $4100, Y
    STA $30
    STA $000B82
    CMP #$0087
    BEQ loc_0B9776

  loc_0B9724:
    LDA $4100, X
    STA $4100, Y
    STA $000B84
    LDA $30
    STA $4100, X
    CPY #$0000
    BNE loc_0B9753
    LDA $4100, Y
    CMP #$0087
    BNE loc_0B9753
    LDA $4100, Y
    STA $30
    LDA $4100, X
    STA $4100, Y
    LDA $30
    STA $4100, X
    PLB 
    BRA loc_0B976E

  loc_0B9753:
    LDA $4100
    STA $000676
    PLB 
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72

  loc_0B976E:
    PLX 
    JSL $@code_0BEC5A
    JMP $&code_0B9657

  loc_0B9776:
    LDA $4100, X
    BEQ loc_0B9724
    STA $000B82
    LDA #$008F
    STA $000B84
    LDA $4100, X
    JSR $&code_0BD531
    LDA $@chunk_018000.unk28_01BEE6, X
    BPL loc_0B979B
    PLB 
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01D172 )
    JMP $&code_0B9638

  loc_0B979B:
    PLB 
    PLX 
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    COP [show_dialog_now] ( &chunk_018000.string_01D151 )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B97BA [
  &code_0B97C0   ;00
  &code_0B97C0   ;01
  &code_0B97D1   ;02
]

code_0B97C0 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4100, X
    STA $0B82
    BRA loc_0B97E3
}

code_0B97D1 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA #$0000
    STA $7E4100, X
    STA $0B82

  loc_0B97E3:
    LDY #$0002
    JSR $&code_0BD1B4
    TAX 
    LDA #$0087
    STA $7E4100, X
    STA $0B84
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    PLX 
    JMP $&code_0B9638
}

code_0B980B {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4100, X
    STA $0B9E
    PLX 
    CMP #$0087
    BEQ loc_0B9831
    SEC 
    SBC #$0048
    BCS loc_0B9829
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9829:
    CMP #$0032
    BCC loc_0B9831
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9831:
    COP [show_dialog_now] ( &chunk_018000.string_01D147 )
    JMP $&code_0B964C
}

code_0B9838 {
    JSR $&code_0BCD59
    LDY #$0000
    STY $0BA2
    JSR $&code_0BD16F
    JSR $&code_0BCFDC
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
}

code_0B9859 {
    LDY #$&chunk_018000.consolestring_01EE54
    JSR $&code_0BCCB0
}

code_0B985F {
    COP [set_focus_id] ( #38 )
    COP [spawn_render_child_offset_flags] ( @code_0BC030, #$0040, #$00C0, #$8000 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB9ED )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9882 {
    COP [bind_pad_handler] ( #00, &code_0B985F )
    JMP $&code_0B99C7
}

code_0B988A {
    COP [bind_pad_handler] ( #00, &code_0B985F )
    JMP $&code_0B9A17
}

code_0B9892 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    AND #$00FF
    STA $0B9E
    BEQ loc_0B98B9
    LDA $7E4191, X
    AND #$00FF
    STA $0BA0
    PLX 
    COP [bind_pad_handler] ( #00, &code_0B9859 )
    JMP $&code_0B9CC2

  loc_0B98B9:
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B98BD {
    JSR $&code_0BCD59
    LDY #$0002
    STY $0BA2
    JSR $&code_0BD16F
    JSR $&code_0BCFDC
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
}

code_0B98DE {
    LDY #$&chunk_018000.consolestring_01EE8A
    JSR $&code_0BCCB0
}

code_0B98E4 {
    COP [set_focus_id] ( #39 )
    COP [spawn_render_child_offset_flags] ( @code_0BC03A, #$0040, #$00C0, #$8000 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA07 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9907 {
    COP [bind_pad_handler] ( #00, &code_0B98E4 )
    JMP $&code_0B99C7
}

code_0B990F {
    COP [bind_pad_handler] ( #00, &code_0B98E4 )
    JMP $&code_0B9A17
}

code_0B9917 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    AND #$00FF
    STA $0B9E
    BEQ loc_0B993E
    LDA $7E4191, X
    AND #$00FF
    STA $0BA0
    PLX 
    COP [bind_pad_handler] ( #00, &code_0B98DE )
    JMP $&code_0B9CC2

  loc_0B993E:
    PLX 
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9942 {
    JSR $&code_0BCD59
    LDY #$0004
    STY $0BA2
    JSR $&code_0BD16F
    JSR $&code_0BCFDC
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
}

code_0B9963 {
    LDY #$&chunk_018000.consolestring_01EEC0
    JSR $&code_0BCCB0
}

code_0B9969 {
    COP [set_focus_id] ( #3A )
    COP [spawn_render_child_offset_flags] ( @code_0BC044, #$0040, #$00C0, #$8000 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA21 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B998C {
    COP [bind_pad_handler] ( #00, &code_0B9969 )
    JMP $&code_0B99C7
}

code_0B9994 {
    COP [bind_pad_handler] ( #00, &code_0B9969 )
    JMP $&code_0B9A17
}

code_0B999C {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    AND #$00FF
    STA $0B9E
    BEQ loc_0B99C3
    LDA $7E4191, X
    AND #$00FF
    STA $0BA0
    PLX 
    COP [bind_pad_handler] ( #00, &code_0B9963 )
    JMP $&code_0B9CC2

  loc_0B99C3:
    PLX 
    JMP $&actor_0B80B9.code_0B80DF

  code_0B99C7:
    LDA $0B82
    JSR $&code_0BD5BC
    LDY #$&chunk_018000.unk34_01CC99+AA
    CMP #$0000
    BEQ loc_0B99ED
    CMP #$0003
    BEQ loc_0B99ED
    LDY #$&chunk_018000.unk34_01CC99+F0
    CMP #$0001
    BEQ loc_0B99ED
    LDY #$&chunk_018000.unk34_01CC99+136
    CMP #$0002
    BEQ loc_0B99ED
    LDY #$&chunk_018000.unk34_01CC99+A

  loc_0B99ED:
    STY $0B80
    LDA $0000, Y
    STA $0B7C
    COP [set_focus_id] ( #3E )
    COP [spawn_render_child_offset_flags] ( @code_0BC063, #$0040, #$00C0, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA3B )
    JMP $&actor_0B80B9.code_0B80DF

  code_0B9A17:
    LDA $0B7E
    STA $0B80
    LDA $0B7A
    STA $0B7C
    COP [set_focus_id] ( #3E )
    COP [spawn_render_child_offset_flags] ( @code_0BC063, #$0040, #$00C0, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA3B )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9A44 {
    LDA #$4192
    LDY #$4222
    JSR $&code_0BD633
    JSR $&code_0BCFDC
    COP [delay_frames] ( #$0002 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9A57 {
    LDA #$4192
    LDY #$0000
    JSR $&code_0BD68D
    JSR $&code_0BCFDC
    COP [delay_frames] ( #$0002 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9A6A {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDY #$0002
    JSR $&code_0BD1B4
    TAY 
    STA $30
    CPX $30
    BEQ code_0B9AC1
    CPY #$0091
    BCC loc_0B9A87
    JMP $&code_0B9B8A

  loc_0B9A87:
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $4190, Y
    STA $30
    STA $000B82
    CMP #$0087
    BEQ loc_0B9AC5

  loc_0B9A9E:
    LDA $4190, X
    STA $4190, Y
    STA $000B84
    LDA $30
    STA $4190, X
    PLB 

  code_0B9AAE:
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72

  code_0B9AC1:
    PLX 
    JMP ($0574)

  loc_0B9AC5:
    LDA $4190, X
    BEQ loc_0B9A9E
    STA $000B82
    LDA #$008F
    STA $000B84
    LDA $4190, X
    JSR $&code_0BD531
    LDA $@chunk_018000.unk28_01BEE6, X
    BPL loc_0B9B02
    PLB 
    PLX 
    COP [set_focus_id] ( #42 )
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [spawn_render_child] ( @code_0B9CD5 )
    COP [show_dialog_now] ( &chunk_018000.string_01D491 )
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP ($0574)

  loc_0B9B02:
    PLB 
    PLX 
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    COP [set_focus_id] ( #42 )
    COP [spawn_render_child_flags] ( @code_0BC27A, #$8000 )
    COP [spawn_render_child] ( @code_0BC41B )
    COP [spawn_render_child] ( @code_0B9CD5 )
    COP [show_dialog_now] ( &chunk_018000.string_01D487 )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0B9B35 [
  &code_0B9B3B   ;00
  &code_0B9B3B   ;01
  &code_0B9B4C   ;02
]

code_0B9B3B {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    STA $0B82
    BRA loc_0B9B5E
}

code_0B9B4C {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA #$0000
    STA $7E4190, X
    STA $0B82

  loc_0B9B5E:
    LDY #$0002
    JSR $&code_0BD1B4
    TAX 
    LDA #$0087
    STA $7E4190, X
    STA $0B84
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP ($0574)

  code_0B9B8A:
    LDA $7E4190, X
    BNE loc_0B9B93
    JMP $&code_0B9AC1

  loc_0B9B93:
    LDA $0B7C
    CMP #$00A2
    BNE loc_0B9B9E
    JMP $&code_0B9BB9

  loc_0B9B9E:
    CMP #$00A5
    BNE loc_0B9BA6
    JMP $&code_0B9BDF

  loc_0B9BA6:
    CMP #$00C2
    BNE loc_0B9BAE
    JMP $&code_0B9C05

  loc_0B9BAE:
    CMP #$00C5
    BNE loc_0B9BB6
    JMP $&code_0B9C2B

  loc_0B9BB6:
    JMP $&code_0B9AC1

  code_0B9BB9:
    LDA $7E4190, X
    STA $30
    STA $0B84
    JSR $&code_0BD5BC
    BCC loc_0B9BCA
    JMP $&code_0B9AC1

  loc_0B9BCA:
    LDY $0BA2
    LDA $06C6, Y
    STA $7E4190, X
    STA $0B82
    LDA $30
    STA $06C6, Y
    JMP $&code_0B9AAE

  code_0B9BDF:
    LDA $7E4190, X
    STA $30
    STA $0B84
    JSR $&code_0BD5BC
    BCC loc_0B9BF0
    JMP $&code_0B9AC1

  loc_0B9BF0:
    LDY $0BA2
    LDA $06CC, Y
    STA $7E4190, X
    STA $0B82
    LDA $30
    STA $06CC, Y
    JMP $&code_0B9AAE

  code_0B9C05:
    LDA $7E4190, X
    STA $30
    STA $0B84
    JSR $&code_0BD5BC
    BCC loc_0B9C16
    JMP $&code_0B9AC1

  loc_0B9C16:
    LDY $0BA2
    LDA $06D2, Y
    STA $7E4190, X
    STA $0B82
    LDA $30
    STA $06D2, Y
    JMP $&code_0B9AAE

  code_0B9C2B:
    LDA $7E4190, X
    STA $30
    STA $0B84
    JSR $&code_0BD5BC
    BCC loc_0B9C3C
    JMP $&code_0B9AC1

  loc_0B9C3C:
    LDY $0BA2
    LDA $06D8, Y
    STA $7E4190, X
    STA $0B82
    LDA $30
    STA $06D8, Y
    JMP $&code_0B9AAE
}

code_0B9C51 {
    LDA $0B9E
    CMP #$0087
    BEQ loc_0B9CBC
    BNE loc_0B9C5E
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9C5E:
    CMP #$0048
    BNE loc_0B9C66
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9C66:
    CMP #$007A
    BCC loc_0B9C6E
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9C6E:
    CMP #$0022
    BCS loc_0B9CA1
    LDA $0BA0
    BNE loc_0B9C7B
    LDA #$0001

  loc_0B9C7B:
    XBA 
    ORA $0B9E
    JSL $@code_0BF529
    LDA $7F100E, X
    STA $0B9A
    LDA $0B9E
    ORA #$0900
    JSL $@code_0BF529
    LDA $7F100E, X
    STA $0B9C
    COP [show_dialog_now] ( &chunk_018000.string_01D417 )
    COP [return]

  loc_0B9CA1:
    LDA $0B9E
    JSL $@code_0BF529
    LDA $7F100E, X
    STA $0B9A
    LDA $7F100A, X
    STA $0B9C
    COP [show_dialog_now] ( &chunk_018000.string_01D44C )
    COP [return]

  loc_0B9CBC:
    COP [show_dialog_now] ( &chunk_018000.string_01D47D )
    COP [return]

  code_0B9CC2:
    COP [set_focus_id] ( #42 )
    COP [spawn_render_child] ( @code_0B9CD5 )
    COP [gosub] ( &code_0B9C51 )
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP ($0574)
}

code_0B9CD5 {
    SEP #$20
    PHX 
    LDX #$001C
    LDY #$&chunk_008000.code_0095B9
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$001C
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

code_0B9CF5 {
    STZ $20
}

code_0B9CF7 {
    JSR $&code_0BCD59
    JSR $&code_0BD070
    COP [set_focus_id] ( #0A )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A0
    STY $0B7E
    LDA $0000, Y
    CLC 
    ADC $20
    STA $0B7A
    STZ $0B82
    LDY #$&chunk_018000.consolestring_01EF37
    JSR $&code_0BCCB0
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA55 )
    COP [spawn_render_child_offset_flags] ( @code_0BB441, #$0070, #$0070, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BB42C, #$0080, #$0070, #$8000 )
    COP [spawn_render_child] ( @code_0BC3B0 )
    COP [branch_if_flag] ( #$81B8, &code_0B9D49 )
    COP [show_dialog_now] ( &chunk_018000.string_01D274 )
    COP [set_flag] ( #$81B8 )
    BRA code_0B9D5B
}

code_0B9D49 {
    COP [branch_if_flag] ( #$032F, &code_0B9D5B )
    COP [set_flag] ( #$032F )
    COP [set_flag] ( #$833A )
    COP [show_dialog_now] ( &chunk_018000.string_01D2B1 )
}

code_0B9D5B {
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )

  code_0B9D62:
    COP [show_dialog_now] ( &chunk_018000.string_01D230 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9D69 {
    COP [branch_if_flag] ( #$833A, &code_0B9D82 )
    LDA $0B82
    AND #$0007
    STA $20
    ASL 
    PHX 
    TAX 
    LDA $@code_list_0B9D95, X
    DEC 
    PLX 
    PHA 
    RTS 
}

code_0B9D82 {
    LDA $0B82
    AND #$0007
    STA $20
    ASL 
    PHX 
    TAX 
    LDA $@code_list_0B9DA3, X
    DEC 
    PLX 
    PHA 
    RTS 
}

code_list_0B9D95 [
  &code_0B9DBF   ;00
  &code_0B9F62   ;01
  &code_0BA208   ;02
  &code_0BA39A   ;03
  &code_0BA5EC   ;04
  &code_0BA81A   ;05
  &code_0B9DB1   ;06
]

code_list_0B9DA3 [
  &code_0B9DBF   ;00
  &code_0B9F62   ;01
  &code_0BA208   ;02
  &code_0B9DB8   ;03
  &code_0BA5EC   ;04
  &code_0BA81A   ;05
  &code_0B9DB1   ;06
]

code_0B9DB1 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP $&code_0B817E
}

code_0B9DB8 {
    COP [show_dialog_now] ( &chunk_018000.string_01D2E5 )
    JMP $&code_0B9D62
}

code_0B9DBF {
    JSR $&code_0BCD59
    JSR $&code_0BD0A9
    COP [set_focus_id] ( #0B )
    COP [yield]

  code_0B9DCA:
    COP [set_focus_id] ( #0B )
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$8001 )
}

code_0B9DE7 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA6F )
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    STZ $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D311 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9E01 {
    LDA $0B82
    CMP #$0048
    BNE loc_0B9E0C
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9E0C:
    JSR $&code_0BD207
    BCC loc_0B9E14
    JMP $&code_0B9E95

  loc_0B9E14:
    JSR $&code_0BD1E3
    COP [show_dialog_now] ( &chunk_018000.string_01D32D )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0B9E21 [
  &code_0B9DE7   ;00
  &code_0B9E27   ;01
  &code_0B9DE7   ;02
]

code_0B9E27 {
    COP [set_focus_id] ( #0C )
    COP [spawn_render_child_counter] ( @code_0BC303, #$8001 )
    LDA $0B82
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0B9E69
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0B9E70
    LDA $0B82
    STA $05EA
    JSL $@chunk_08D15C.code_08EF28
    COP [spawn_render_child_offset_flags] ( @code_0BC9DA, #$0080, #$0078, #$A000 )
    COP [delay_frames] ( #$0168 )
    COP [show_dialog_now] ( &chunk_018000.string_01D356 )
    JMP $&code_0B9DCA

  loc_0B9E69:
    COP [show_dialog_now] ( &chunk_018000.string_01D36C )
    JMP $&code_0B9DCA

  loc_0B9E70:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7
}

code_0B9E77 {
    LDA $0B82
    STA $0B9E
    SEC 
    SBC #$0048
    BNE loc_0B9E86
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9E86:
    CMP #$0032
    BCC loc_0B9E8E
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9E8E:
    COP [show_dialog_now] ( &chunk_018000.string_01D147 )
    JMP $&code_0B9DE7

  code_0B9E95:
    COP [show_dialog_now] ( &chunk_018000.string_01D388 )
    JMP $&code_0B9DE7
}

code_0B9E9C {
    JSR $&code_0BCD59
    JSR $&code_0BD10F
    COP [set_focus_id] ( #0D )
    COP [yield]

  code_0B9EA7:
    COP [set_focus_id] ( #0D )
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$8002 )
}

code_0B9EC4 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBA89 )
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    LDA #$0001
    STA $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D311 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9EE1 {
    LDA $0B82
    CMP #$0048
    BNE loc_0B9EEC
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9EEC:
    JSR $&code_0BD1E3
    COP [show_dialog_now] ( &chunk_018000.string_01D32D )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0B9EF9 [
  &code_0B9EC4   ;00
  &code_0B9EFF   ;01
  &code_0B9EC4   ;02
]

code_0B9EFF {
    COP [set_focus_id] ( #0E )
    COP [spawn_render_child_counter] ( @code_0BC303, #$8002 )
    LDA $0B82
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0B9F41
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0B9F48
    LDA $0B82
    STA $05EA
    JSL $@chunk_08D15C.code_08EF28
    COP [spawn_render_child_offset_flags] ( @code_0BC9DA, #$0080, #$0078, #$A000 )
    COP [delay_frames] ( #$0168 )
    COP [show_dialog_now] ( &chunk_018000.string_01D356 )
    JMP $&code_0B9EA7

  loc_0B9F41:
    COP [show_dialog_now] ( &chunk_018000.string_01D36C )
    JMP $&code_0B9EA7

  loc_0B9F48:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7
}

code_0B9F4F {
    LDA $0B82
    AND #$00FF
    STA $0B9E
    STZ $0BA0
    COP [gosub] ( &code_0B9C51 )
    JMP $&code_0B9EC4
}

code_0B9F62 {
    LDA #$0017
    STA $0B7C
    STZ $0B86
    STZ $0B88
    STZ $0B8A
    STZ $0B8C
    STZ $0B8E
    STZ $0B90
}

code_0B9F7A {
    JSR $&code_0BCD59
    JSR $&code_0BCF60
    JSR $&code_0BD058
    LDA $0B7C
    CMP #$0018
    BCS loc_0B9F90
    COP [set_focus_id] ( #0F )
    BRA loc_0B9F93

  loc_0B9F90:
    COP [set_focus_id] ( #10 )

  loc_0B9F93:
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )

  code_0B9FBB:
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBAA3 )
    STZ $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D49B )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0B9FC9 {
    JSR $&code_0BD35A
    BCC loc_0B9FD1
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9FD1:
    LDA $0B7C
    CMP #$0018
    BCS loc_0B9FF2
    COP [set_focus_id] ( #10 )
    COP [yield]
    INC $0B7C
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&actor_0B80B9.code_0B80DF

  loc_0B9FF2:
    COP [set_focus_id] ( #09 )
    COP [yield]
    INC $0B7C
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JSR $&code_0BD239
    BCS loc_0BA049
    COP [show_dialog_now] ( &chunk_018000.string_01D4BB )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA010 [
  &code_0BA04D   ;00
  &code_0BA04D   ;01
  &code_0BA016   ;02
]

code_0BA016 {
    LDA $0BA0
    XBA 
    ORA $0B9E
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0BA043
    JSL $@chunk_08D15C.code_08EF28
    COP [spawn_render_child_offset_flags] ( @code_0BCA72, #$0080, #$0078, #$A000 )
    COP [delay_frames] ( #$0244 )
    COP [show_dialog_now] ( &chunk_018000.string_01D4F4 )
    JMP $&code_0B9F62

  loc_0BA043:
    COP [show_dialog_now] ( &chunk_018000.string_01D518 )
    BRA code_0BA04D

  loc_0BA049:
    COP [show_dialog_now] ( &chunk_018000.string_01D505 )
}

code_0BA04D {
    JSR $&code_0BD3D2
    BPL loc_0BA055
    JMP $&code_0B9CF7

  loc_0BA055:
    BCS loc_0BA076
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    COP [set_focus_id] ( #10 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&code_0B9FBB

  loc_0BA076:
    COP [set_focus_id] ( #0F )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA08C {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4100, X
    STA $0B9E
    STZ $0BA0
    PLX 
    SEC 
    SBC #$0048
    BNE loc_0BA0A8
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA0A8:
    CMP #$0032
    BCC loc_0BA0B0
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA0B0:
    COP [show_dialog_now] ( &chunk_018000.string_01D147 )
    JMP $&code_0B9FBB

  code_0BA0B7:
    LDA #$0017
    STA $0B7C
    STZ $0B86
    STZ $0B88
    STZ $0B8A
    STZ $0B8C
    STZ $0B8E
    STZ $0B90
}

code_0BA0CF {
    JSR $&code_0BCD59
    JSR $&code_0BCFDC
    JSR $&code_0BD058
    LDA $0B7C
    CMP #$0018
    BCS loc_0BA0E5
    COP [set_focus_id] ( #11 )
    BRA loc_0BA0E8

  loc_0BA0E5:
    COP [set_focus_id] ( #12 )

  loc_0BA0E8:
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )

  code_0BA110:
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBABD )
    LDA #$0001
    STA $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D49B )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA121 {
    JSR $&code_0BD35A
    BCC loc_0BA129
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA129:
    LDA $0B7C
    CMP #$0018
    BCS loc_0BA14A
    COP [set_focus_id] ( #12 )
    COP [yield]
    INC $0B7C
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA14A:
    COP [set_focus_id] ( #09 )
    COP [yield]
    INC $0B7C
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JSR $&code_0BD239
    BCS loc_0BA1A1
    COP [show_dialog_now] ( &chunk_018000.string_01D4BB )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA168 [
  &code_0BA1A5   ;00
  &code_0BA1A5   ;01
  &code_0BA16E   ;02
]

code_0BA16E {
    LDA $0BA0
    XBA 
    ORA $0B9E
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0BA19B
    JSL $@chunk_08D15C.code_08EF28
    COP [spawn_render_child_offset_flags] ( @code_0BCA72, #$0080, #$0078, #$A000 )
    COP [delay_frames] ( #$0244 )
    COP [show_dialog_now] ( &chunk_018000.string_01D4F4 )
    JMP $&code_0BA0B7

  loc_0BA19B:
    COP [show_dialog_now] ( &chunk_018000.string_01D518 )
    BRA code_0BA1A5

  loc_0BA1A1:
    COP [show_dialog_now] ( &chunk_018000.string_01D505 )
}

code_0BA1A5 {
    JSR $&code_0BD3D2
    BPL loc_0BA1AD
    JMP $&code_0B9CF7

  loc_0BA1AD:
    BCS loc_0BA1CE
    SEP #$20
    LDA #$29
    STA $0879
    REP #$20
    COP [set_focus_id] ( #12 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&code_0BA110

  loc_0BA1CE:
    COP [set_focus_id] ( #11 )
    COP [yield]
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0000 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA1E4 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    AND #$00FF
    STA $0B9E
    LDA $7E4191, X
    AND #$00FF
    STA $0BA0
    PLX 
    COP [gosub] ( &code_0B9C51 )
    JMP $&code_0BA110
}

code_0BA208 {
    JSR $&code_0BCD59
    JSR $&code_0BCF60
    COP [set_focus_id] ( #13 )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0001 )
}

code_0BA22D {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBAD7 )
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0

  code_0BA23D:
    STZ $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D52E )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA247 {
    LDA $0B82
    CMP #$0048
    BNE loc_0BA252
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA252:
    PHX 
    JSR $&code_0BD531
    LDA $@unk27_01BEE7+3, X
    BMI loc_0BA2A0
    STA $0B84
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01D54C )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA26A [
  &code_0BA22D   ;00
  &code_0BA22D   ;01
  &code_0BA270   ;02
]

code_0BA270 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA #$0000
    STA $7E4100, X
    STA $0B82
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0004
    TSB $0B72
    PLX 
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE75
    JMP $&code_0BA22D

  loc_0BA2A0:
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01D57D )
    JMP $&code_0BA23D
}

code_0BA2A8 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4100, X
    STA $0B9E
    STZ $0BA0
    PLX 
    SEC 
    SBC #$0048
    BNE loc_0BA2C4
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA2C4:
    CMP #$0032
    BCC loc_0BA2CC
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA2CC:
    COP [show_dialog_now] ( &chunk_018000.string_01D147 )
    JMP $&code_0BA22D
}

code_0BA2D3 {
    JSR $&code_0BCD59
    JSR $&code_0BCFDC
    COP [set_focus_id] ( #14 )
    COP [yield]
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    COP [spawn_render_child_flags] ( @code_0BC23B, #$8000 )
    COP [spawn_render_child_counter] ( @code_0BC303, #$0002 )
}

code_0BA2F8 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBAF1 )
    LDY #$&chunk_018000.consolestring_01ED2F
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0

  code_0BA308:
    LDA #$0001
    STA $0BA2
    COP [show_dialog_now] ( &chunk_018000.string_01D52E )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA315 {
    LDA $0B82
    CMP #$0048
    BNE loc_0BA320
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BA320:
    PHX 
    JSR $&code_0BD531
    LDA $@unk27_01BEE7+3, X
    BMI loc_0BA36E
    STA $0B84
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01D54C )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA338 [
  &code_0BA2F8   ;00
  &code_0BA2F8   ;01
  &code_0BA33E   ;02
]

code_0BA33E {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA #$0000
    STA $7E4190, X
    STA $0B82
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0004
    TSB $0B72
    PLX 
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE75
    JMP $&code_0BA2F8

  loc_0BA36E:
    PLX 
    COP [show_dialog_now] ( &chunk_018000.string_01D57D )
    JMP $&code_0BA308
}

code_0BA376 {
    PHX 
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4190, X
    AND #$00FF
    STA $0B9E
    LDA $7E4191, X
    AND #$00FF
    STA $0BA0
    PLX 
    COP [gosub] ( &code_0B9C51 )
    JMP $&code_0BA2F8
}

code_0BA39A {
    JSR $&code_0BCD59
    COP [set_focus_id] ( #15 )
    COP [yield]
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    COP [spawn_render_child_offset_flags] ( @code_0BB479, #$0070, #$0070, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BB464, #$0080, #$0070, #$8000 )
    LDA $0672
    CMP #$0004
    BCC loc_0BA3CD
    COP [show_dialog_now] ( &chunk_018000.string_01D5CD )
    JMP $&code_0B9CF7

  loc_0BA3CD:
    INC 
    ASL 
    ASL 
    ASL 
    ASL 
    XBA 
    STA $0B84
    COP [show_dialog_now] ( &chunk_018000.string_01D59A )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA3E0 [
  &code_0B9CF7   ;00
  &code_0BA3E6   ;01
  &code_0B9CF7   ;02
]

code_0BA3E6 {
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0BA423
    COP [set_flag] ( #$8001 )
    COP [show_dialog_now] ( &chunk_018000.string_01D5FB )
    COP [delay_frames] ( #$0030 )
    STZ $0B70
    JSR $&code_0BCD82
    LDA #$FFF0
    STA $056E
    LDA #$01C0
    STA $05E8
    LDA #$0020
    TSB $0B72
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [destroy_self]
    RTL 

  loc_0BA423:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7
}

code_0BA42A {
    JSL $@code_0BCDA6
    LDA $0A
    AND #$F000
    STA $0A
    COP [set_focus_id] ( #F6 )
    COP [yield]
    LDA $0672
    DEC 
    BEQ loc_0BA470
    DEC 
    BEQ loc_0BA487
    DEC 
    BEQ loc_0BA49E
    STZ $0B70
}

code_0BA449 {
    COP [request_map] ( #$000C, #00, #01, #08, #08 )
    LDA #$000C
    STA $05E8
    STZ $05A6
    LDA #$0020
    TSB $0B72
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [destroy_self]
    RTL 

  loc_0BA470:
    LDY #$0000
    JSL $@code_0BF569
    COP [spawn_render_child_offset_flags] ( @code_0BA4B5, #$0024, #$006C, #$8000 )
    COP [open_status_menu]
    JMP $&code_0BA4D2

  loc_0BA487:
    LDY #$0002
    JSL $@code_0BF569
    COP [spawn_render_child_offset_flags] ( @code_0BA4BD, #$0024, #$006C, #$8000 )
    COP [open_status_menu]
    JMP $&code_0BA530

  loc_0BA49E:
    LDY #$0004
    JSL $@code_0BF569
    COP [spawn_render_child_offset_flags] ( @code_0BA4C5, #$0024, #$006C, #$8000 )
    COP [open_status_menu]
    JMP $&code_0BA58E
}

code_0BA4B5 {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    BRA loc_0BA4CB
}

code_0BA4BD {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    BRA loc_0BA4CB
}

code_0BA4C5 {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )

  loc_0BA4CB:
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA loc_0BA4CB

  code_0BA4D2:
    JSR $&code_0BCD59
    LDA #$0000
    STA $0BA2
    COP [set_focus_id] ( #F7 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F187
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF2E, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF52, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB0B )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF

  code_0BA530:
    JSR $&code_0BCD59
    LDA #$0002
    STA $0BA2
    COP [set_focus_id] ( #F8 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F1BD
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF94, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFB8, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB25 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF

  code_0BA58E:
    JSR $&code_0BCD59
    LDA #$0004
    STA $0BA2
    COP [set_focus_id] ( #F9 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F1F3
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFFA, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC01E, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB3F )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA5EC {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    COP [set_focus_id] ( #16 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC466, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB59 )
    COP [show_dialog_now] ( &chunk_018000.string_01D67E )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA61D {
    COP [set_focus_id] ( #16 )
    COP [spawn_render_child_offset] ( @code_0BC466, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB59 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA642 {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    COP [set_focus_id] ( #17 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4A5, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB73 )
    COP [show_dialog_now] ( &chunk_018000.string_01D67E )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA673 {
    COP [set_focus_id] ( #17 )
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4A5, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB73 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA698 {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    COP [set_focus_id] ( #18 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC4E4, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB8D )
    COP [show_dialog_now] ( &chunk_018000.string_01D67E )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA6C9 {
    COP [set_focus_id] ( #18 )
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC4E4, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBB8D )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA6EE {
    JSR $&code_0BCD59
    LDY #$0000
    JSR $&code_0BCF25
    COP [set_focus_id] ( #19 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC523, #$0044, #$0052 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBBA7 )
    LDY #$0000
    JSR $&code_0BD546
    BCS loc_0BA74B
    COP [show_dialog_now] ( &chunk_018000.string_01D612 )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA71B [
  &code_0BA5EC   ;00
  &code_0BA721   ;01
  &code_0BA5EC   ;02
]

code_0BA721 {
    LDA $0B82
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0BA744
    LDY #$0000
    JSR $&code_0BD590
    JSL $@code_0BF65C
    LDA #$0002
    STA $22
    COP [gosub] ( &code_0B936E )
    COP [show_dialog_now] ( &chunk_018000.string_01D646 )
    JMP $&code_0BA5EC

  loc_0BA744:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7

  loc_0BA74B:
    COP [show_dialog_now] ( &chunk_018000.string_01D65C )
    JMP $&code_0BA5EC
}

code_0BA752 {
    JSR $&code_0BCD59
    LDY #$0002
    JSR $&code_0BCF25
    COP [set_focus_id] ( #1A )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC539, #$0044, #$0052 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBBC1 )
    LDY #$0002
    JSR $&code_0BD546
    BCS loc_0BA7AF
    COP [show_dialog_now] ( &chunk_018000.string_01D612 )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA77F [
  &code_0BA642   ;00
  &code_0BA785   ;01
  &code_0BA642   ;02
]

code_0BA785 {
    LDA $0B82
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0BA7A8
    LDY #$0002
    JSR $&code_0BD590
    JSL $@code_0BF65C
    LDA #$0004
    STA $22
    COP [gosub] ( &code_0B936E )
    COP [show_dialog_now] ( &chunk_018000.string_01D646 )
    JMP $&code_0BA642

  loc_0BA7A8:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7

  loc_0BA7AF:
    COP [show_dialog_now] ( &chunk_018000.string_01D65C )
    JMP $&code_0BA642
}

code_0BA7B6 {
    JSR $&code_0BCD59
    LDY #$0004
    JSR $&code_0BCF25
    COP [set_focus_id] ( #1B )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC54F, #$0044, #$0052 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBBDB )
    LDY #$0004
    JSR $&code_0BD546
    BCS loc_0BA813
    COP [show_dialog_now] ( &chunk_018000.string_01D612 )
    LDA #$0221
    JSR $&code_0BD839
}

code_list_0BA7E3 [
  &code_0BA698   ;00
  &code_0BA7E9   ;01
  &code_0BA698   ;02
]

code_0BA7E9 {
    LDA $0B82
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0BA80C
    LDY #$0004
    JSR $&code_0BD590
    JSL $@code_0BF65C
    LDA #$0006
    STA $22
    COP [gosub] ( &code_0B936E )
    COP [show_dialog_now] ( &chunk_018000.string_01D646 )
    JMP $&code_0BA698

  loc_0BA80C:
    COP [show_dialog_now] ( &chunk_018000.string_01CE25 )
    JMP $&code_0B9CF7

  loc_0BA813:
    COP [show_dialog_now] ( &chunk_018000.string_01D65C )
    JMP $&code_0BA698
}

code_0BA81A {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    LDA #$4192
    STA $0BA2
    COP [set_focus_id] ( #1C )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC466, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBBF5 )
    COP [show_dialog_now] ( &chunk_018000.string_01D69F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA851 {
    COP [set_focus_id] ( #1C )
    COP [spawn_render_child_offset] ( @code_0BC466, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBBF5 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA876 {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    LDA #$4192
    STA $0BA2
    COP [set_focus_id] ( #1D )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4A5, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC0F )
    COP [show_dialog_now] ( &chunk_018000.string_01D69F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA8AD {
    COP [set_focus_id] ( #1D )
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4A5, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC506, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC0F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA8D2 {
    JSR $&code_0BCD59
    JSR $&code_0BCEEB
    LDA #$4192
    STA $0BA2
    COP [set_focus_id] ( #1E )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC4E4, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC29 )
    COP [show_dialog_now] ( &chunk_018000.string_01D69F )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA909 {
    COP [set_focus_id] ( #1E )
    COP [spawn_render_child_offset] ( @code_0BC488, #$0028, #$0038 )
    COP [spawn_render_child_offset] ( @code_0BC4C7, #$0028, #$0068 )
    COP [spawn_render_child_offset] ( @code_0BC4E4, #$0028, #$0098 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC29 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA92E {
    JSR $&code_0BCD59
    LDY #$0000
    STY $0BA2
    COP [set_focus_id] ( #1F )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC565, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC43 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA950 {
    COP [set_focus_id] ( #1F )
    COP [spawn_render_child_offset] ( @code_0BC565, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC43 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA963 {
    JSR $&code_0BCD59
    LDY #$0000
    STY $0BA2
    COP [set_focus_id] ( #20 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC59D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC5D )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA985 {
    COP [set_focus_id] ( #20 )
    COP [spawn_render_child_offset] ( @code_0BC59D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC5D )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA998 {
    JSR $&code_0BCD59
    LDY #$0002
    STY $0BA2
    COP [set_focus_id] ( #21 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC5D5, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC77 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA9BA {
    COP [set_focus_id] ( #21 )
    COP [spawn_render_child_offset] ( @code_0BC5D5, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC77 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA9CD {
    JSR $&code_0BCD59
    LDY #$0002
    STY $0BA2
    COP [set_focus_id] ( #22 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC60D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC91 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BA9EF {
    COP [set_focus_id] ( #22 )
    COP [spawn_render_child_offset] ( @code_0BC60D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBC91 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAA02 {
    JSR $&code_0BCD59
    LDY #$0004
    STY $0BA2
    COP [set_focus_id] ( #23 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC645, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCAB )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAA24 {
    COP [set_focus_id] ( #23 )
    COP [spawn_render_child_offset] ( @code_0BC645, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCAB )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAA37 {
    JSR $&code_0BCD59
    LDY #$0004
    STY $0BA2
    COP [set_focus_id] ( #24 )
    COP [yield]
    COP [spawn_render_child_offset] ( @code_0BC67D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCC5 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6BF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAA59 {
    COP [set_focus_id] ( #24 )
    COP [spawn_render_child_offset] ( @code_0BC67D, #$0080, #$006E )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCC5 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAA6C {
    JSR $&code_0BCD59
    LDA #$0000
    STA $0BA2
    COP [set_focus_id] ( #25 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F187
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF2E, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF52, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCDF )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAACA {
    JSR $&code_0BCD59
    LDA #$0002
    STA $0BA2
    COP [set_focus_id] ( #26 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F1BD
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF94, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFB8, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBCF9 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAB28 {
    JSR $&code_0BCD59
    LDA #$0004
    STA $0BA2
    COP [set_focus_id] ( #27 )
    COP [yield]
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    JSR $&code_0BD742
    LDY #$&chunk_018000.consolestring_01F1F3
    STY $0B82
    JSR $&code_0BCCB0
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFFA, #$00B0, #$0050, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC01E, #$00D0, #$0050, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEA1, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAECB, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BAEF8, #$8000 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD13 )
    COP [show_dialog_now] ( &chunk_018000.string_01D6DF )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAB86 {
    LDA $0B7A
    BNE loc_0BAB8E
    JMP $&code_0BAC52

  loc_0BAB8E:
    DEC $0B7A
    LDA $0B7E
    SEC 
    SBC #$0080
    STA $0B7E
    BRA code_0BABB7
}

code_0BAB9D {
    LDA $0B7A
    CMP #$0004
    BCC loc_0BABA8
    JMP $&code_0BAC47

  loc_0BABA8:
    INC $0B7A
    LDA $0B7E
    CLC 
    ADC #$0080
    STA $0B7E
    BRA code_0BABB7

  code_0BABB7:
    STZ $0E24
    LDY $0B82
    JSR $&code_0BCCB0
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BABC3 {
    PHX 
    LDA $0B7A
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0BA2
    TAX 
    PLA 
    LDA $0B7A
    BNE loc_0BABE2
    LDA $0690, X
    CMP #$03E7
    BCS loc_0BABF5
    BRA loc_0BABEA

  loc_0BABE2:
    LDA $0690, X
    CMP #$0063
    BCS loc_0BABF5

  loc_0BABEA:
    INC $0690, X
    JSR $&code_0BD742
    BCC loc_0BABF5
    DEC $0690, X

  loc_0BABF5:
    PLX 
    LDY $0BA2
    INY 
    INY 
    JSL $@code_0BF65C
    JMP $&code_0BABB7
}

code_0BAC02 {
    PHX 
    LDA $0B7A
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0BA2
    TAX 
    PLA 
    LDA $0B7A
    BNE loc_0BAC1F
    LDA $0690, X
    CMP #$0002
    BCC loc_0BAC2A

  loc_0BAC1F:
    DEC $0690, X
    BPL loc_0BAC27
    INC $0690, X

  loc_0BAC27:
    JSR $&code_0BD742

  loc_0BAC2A:
    LDA $0B7A
    BNE loc_0BAC3A
    LDA $0690, X
    CMP $068A, X
    BCS loc_0BAC3A
    STA $068A, X

  loc_0BAC3A:
    PLX 
    LDY $0BA2
    INY 
    INY 
    JSL $@code_0BF65C
    JMP $&code_0BABB7

  code_0BAC47:
    LDA #$0366
    STA $0B7E
    STZ $0B7A
    BRA loc_0BAC5E

  code_0BAC52:
    LDA #$0466
    STA $0B7E
    LDA #$0002
    STA $0B7A

  loc_0BAC5E:
    STZ $0E24
    LDY $0B82
    JSR $&code_0BCCB0
    PHX 
    LDX #$0444
    LDA #$247B
    STA $7EF000, X
    PLX 
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD2D )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAC7A {
    LDA $0B7A
    BEQ loc_0BAC8E
    DEC $0B7A
    LDA $0B7E
    SEC 
    SBC #$0080
    STA $0B7E
    BRA loc_0BAC5E

  loc_0BAC8E:
    LDA #$03C4
    STA $0B7E
    LDA #$0004
    STA $0B7A
    COP [bind_pad_handler] ( #08, &code_0BAB86 )
    COP [bind_pad_handler] ( #0A, &code_0BAB9D )
    COP [bind_pad_handler] ( #0C, &code_0BAC02 )
    COP [bind_pad_handler] ( #0E, &code_0BABC3 )
    JMP $&code_0BABB7
}

code_0BACB1 {
    LDA $0B7A
    CMP #$0002
    BCS loc_0BACC8
    INC $0B7A
    LDA $0B7E
    CLC 
    ADC #$0080
    STA $0B7E
    BRA loc_0BAC5E

  loc_0BACC8:
    LDA #$01C4
    STA $0B7E
    STZ $0B7A
    COP [bind_pad_handler] ( #08, &code_0BAB86 )
    COP [bind_pad_handler] ( #0A, &code_0BAB9D )
    COP [bind_pad_handler] ( #0C, &code_0BAC02 )
    COP [bind_pad_handler] ( #0E, &code_0BABC3 )
    JMP $&code_0BABB7
}

code_0BACE8 {
    PHX 
    LDA $0BA2
    LSR 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA $0B7A
    BNE loc_0BACFD
    JMP $&code_0BAD63

  loc_0BACFD:
    DEC 
    BNE loc_0BAD03
    JMP $&code_0BADC3

  loc_0BAD03:
    LDA $06F8, X
    AND #$03FF
    STA $30
    LDA $06F8, X
    AND #$7C00
    CLC 
    ADC #$0400
    CMP #$8000
    BCC loc_0BAD1D
    LDA #$7C00

  loc_0BAD1D:
    STA $32
    ORA $30
    STA $06F8, X

  code_0BAD24:
    LDA $06FA, X
    AND #$03FF
    STA $30
    LDA $32
    CLC 
    ADC #$0C00
    CMP #$8000
    BCC loc_0BAD3A
    LDA #$7C00

  loc_0BAD3A:
    ORA $30
    STA $06FA, X
    LDA $06F6, X
    AND #$03FF
    STA $30
    LDA $32
    SEC 
    SBC #$2400
    BCS loc_0BAD52
    LDA #$0000

  loc_0BAD52:
    ORA $30
    STA $06F6, X
    PLX 
    JSL $@chunk_08D15C.code_08EBE0
    JSL $@chunk_08D15C.code_08F251
    JMP $&actor_0B80B9.code_0B80DF

  code_0BAD63:
    LDA $06F8, X
    AND #$7FE0
    STA $30
    LDA $06F8, X
    AND #$001F
    CLC 
    ADC #$0001
    CMP #$0020
    BCC loc_0BAD7D
    LDA #$001F

  loc_0BAD7D:
    STA $32
    ORA $30
    STA $06F8, X

  code_0BAD84:
    LDA $06FA, X
    AND #$7FE0
    STA $30
    LDA $32
    CLC 
    ADC #$0003
    CMP #$0020
    BCC loc_0BAD9A
    LDA #$001F

  loc_0BAD9A:
    ORA $30
    STA $06FA, X
    LDA $06F6, X
    AND #$7FE0
    STA $30
    LDA $32
    SEC 
    SBC #$0009
    BCS loc_0BADB2
    LDA #$0000

  loc_0BADB2:
    ORA $30
    STA $06F6, X
    PLX 
    JSL $@chunk_08D15C.code_08EBE0
    JSL $@chunk_08D15C.code_08F251
    JMP $&actor_0B80B9.code_0B80DF

  code_0BADC3:
    LDA $06F8, X
    AND #$7C1F
    STA $30
    LDA $06F8, X
    AND #$03E0
    CLC 
    ADC #$0020
    CMP #$0400
    BCC loc_0BADDD
    LDA #$03E0

  loc_0BADDD:
    STA $32
    ORA $30
    STA $06F8, X

  code_0BADE4:
    LDA $06FA, X
    AND #$7C1F
    STA $30
    LDA $32
    CLC 
    ADC #$0060
    CMP #$0400
    BCC loc_0BADFA
    LDA #$03E0

  loc_0BADFA:
    ORA $30
    STA $06FA, X
    LDA $06F6, X
    AND #$7C1F
    STA $30
    LDA $32
    SEC 
    SBC #$0120
    BCS loc_0BAE12
    LDA #$0000

  loc_0BAE12:
    ORA $30
    STA $06F6, X
    PLX 
    JSL $@chunk_08D15C.code_08EBE0
    JSL $@chunk_08D15C.code_08F251
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAE23 {
    PHX 
    LDA $0BA2
    LSR 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA $0B7A
    BNE loc_0BAE38
    JMP $&code_0BAE5F

  loc_0BAE38:
    DEC 
    BNE loc_0BAE3E
    JMP $&code_0BAE80

  loc_0BAE3E:
    LDA $06F8, X
    AND #$03FF
    STA $30
    LDA $06F8, X
    AND #$7C00
    SEC 
    SBC #$0400
    BCS loc_0BAE55
    LDA #$0000

  loc_0BAE55:
    STA $32
    ORA $30
    STA $06F8, X
    JMP $&code_0BAD24

  code_0BAE5F:
    LDA $06F8, X
    AND #$7FE0
    STA $30
    LDA $06F8, X
    AND #$001F
    SEC 
    SBC #$0001
    BCS loc_0BAE76
    LDA #$0000

  loc_0BAE76:
    STA $32
    ORA $30
    STA $06F8, X
    JMP $&code_0BAD84

  code_0BAE80:
    LDA $06F8, X
    AND #$7C1F
    STA $30
    LDA $06F8, X
    AND #$03E0
    SEC 
    SBC #$0020
    BCS loc_0BAE97
    LDA #$0000

  loc_0BAE97:
    STA $32
    ORA $30
    STA $06F8, X
    JMP $&code_0BADE4
}

code_0BAEA1 {
    LDA #$0072
    STA $02
    PHX 
    LDA $0BA2
    LSR 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA $06F8, X
    AND #$001F
    ASL 
    CLC 
    ADC #$00AB
    STA $00
    PLX 
    COP [init_anim_spritemap] ( #1E, @spritemap_12A000 )
    COP [wait_anim_done]
    BRA code_0BAEA1
}

code_0BAECB {
    LDA #$0082
    STA $02
    PHX 
    LDA $0BA2
    LSR 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA $06F8, X
    AND #$03E0
    LSR 
    LSR 
    LSR 
    LSR 
    CLC 
    ADC #$00AB
    STA $00
    PLX 
    COP [init_anim_spritemap] ( #1E, @spritemap_12A000 )
    COP [wait_anim_done]
    BRA code_0BAECB
}

code_0BAEF8 {
    LDA #$0092
    STA $02
    PHX 
    LDA $0BA2
    LSR 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    LDA $06F9, X
    AND #$007C
    LSR 
    CLC 
    ADC #$00AB
    STA $00
    PLX 
    COP [init_anim_spritemap] ( #1E, @spritemap_12A000 )
    COP [wait_anim_done]
    BRA code_0BAEF8
}

code_0BAF22 {
    LDA #$0288
    STA $0B7E
    STZ $0B7A
    STZ $0B7C

  code_0BAF2E:
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0000
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #28 )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF2E, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )

  code_0BAFB6:
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F2A1
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD47 )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BAFD3 {
    COP [show_dialog_now] ( &chunk_018000.string_01D747 )
    LDA #$0021
    JSR $&code_0BD839
}

code_list_0BAFDD [
  &code_0BB03B   ;00
  &code_0BAFE3   ;01
  &code_0BAFFE   ;02
]

code_0BAFE3 {
    STZ $0B7C
    LDA $0B7E
    CLC 
    ADC #$0026
    STA $0B7E
    JSR $&code_0BC7F3
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD61 )
    COP [show_dialog_now] ( &chunk_018000.string_01D720 )
    JMP $&code_0BB12F
}

code_0BAFFE {
    JSR $&code_0BC8BF
    JSR $&code_0BC868
    JMP $&code_0BAFB6
}

code_0BB007 {
    LDA $0B7C
    BEQ loc_0BB02E
    DEC $0B7C
    PHX 
    SEP #$20
    LDA $0B7C
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAX 
    LDA #$00
    STA $7E43AA, X
    REP #$20
    PLX 
    JMP $&code_0BB12F

  loc_0BB02E:
    LDA $0B7E
    SEC 
    SBC #$0026
    STA $0B7E
    JSR $&code_0BC833
}

code_0BB03B {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD47 )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&code_0BB12F
}

code_0BB046 {
    LDA $0B7C
    BNE loc_0BB04E
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB04E:
    COP [show_dialog_now] ( &chunk_018000.string_01D738 )
    STZ $0560
    COP [wait_pad_ack] ( #$8080 )
    LDA $0560
    BIT #$8000
    BNE loc_0BB02E
    JSR $&code_0BCD59
    COP [set_focus_id] ( #29 )
    COP [yield]
    COP [spawn_render_child_offset_flags] ( @code_0BBF40, #$0024, #$006C, #$8000 )
    COP [open_robot_config_menu]
    JMP $&code_0BAF2E
}

code_0BB079 {
    LDA $0B7C
    CMP #$0003
    BCC loc_0BB084
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB084:
    JSR $&code_0BC755
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7C
    STA $30
    LDY #$0001
    LDA $0562
    BIT #$0010
    BNE loc_0BB0B3
    INY 
    BIT #$0020
    BNE loc_0BB0B3
    INY 
    BIT #$0040
    BNE loc_0BB0B3
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB0B3:
    PHX 
    SEP #$20
    TYA 
    LDX $30
    STA $7E43AA, X
    REP #$20
    INC $0B7C
    LDA $0B7A
    JSL $@code_0BC970
    BCC loc_0BB0DD
    DEC $0B7C
    SEP #$20
    LDA #$00
    STA $7E43AA, X
    LDA #$09
    STA $0879
    REP #$20

  loc_0BB0DD:
    PLX 
    BRA code_0BB12F
}

code_0BB0E0 {
    LDA $0B7A
    BEQ loc_0BB0F4
    DEC $0B7A
    LDA $0B7E
    SEC 
    SBC #$0080
    STA $0B7E
    BRA code_0BB12F

  loc_0BB0F4:
    LDA #$0007
    STA $0B7A
    LDA $0B7E
    CLC 
    ADC #$0380
    STA $0B7E
    BRA code_0BB12F
}

code_0BB106 {
    LDA $0B7A
    CMP #$0007
    BCC loc_0BB111
    JMP $&code_0BB120

  loc_0BB111:
    INC $0B7A
    LDA $0B7E
    CLC 
    ADC #$0080
    STA $0B7E
    BRA code_0BB12F

  code_0BB120:
    STZ $0B7A
    LDA $0B7E
    SEC 
    SBC #$0380
    STA $0B7E
    BRA code_0BB12F

  code_0BB12F:
    STZ $0E24
    JSR $&code_0BC896
    LDY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BB144 {
    LDA #$0288
    STA $0B7E
    STZ $0B7A
    STZ $0B7C

  code_0BB150:
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0002
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #2A )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBF94, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )

  code_0BB1D8:
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F2DC
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD7B )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BB1F5 {
    COP [show_dialog_now] ( &chunk_018000.string_01D747 )
    LDA #$0021
    JSR $&code_0BD839
}

code_list_0BB1FF [
  &code_0BB25D   ;00
  &code_0BB205   ;01
  &code_0BB220   ;02
]

code_0BB205 {
    STZ $0B7C
    LDA $0B7E
    CLC 
    ADC #$0026
    STA $0B7E
    JSR $&code_0BC7F3
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD95 )
    COP [show_dialog_now] ( &chunk_018000.string_01D720 )
    JMP $&code_0BB12F
}

code_0BB220 {
    JSR $&code_0BC8BF
    JSR $&code_0BC868
    JMP $&code_0BB1D8
}

code_0BB229 {
    LDA $0B7C
    BEQ loc_0BB250
    DEC $0B7C
    PHX 
    SEP #$20
    LDA $0B7C
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAX 
    LDA #$00
    STA $7E43C2, X
    REP #$20
    PLX 
    JMP $&code_0BB12F

  loc_0BB250:
    LDA $0B7E
    SEC 
    SBC #$0026
    STA $0B7E
    JSR $&code_0BC833
}

code_0BB25D {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBD7B )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&code_0BB12F
}

code_0BB268 {
    LDA $0B7C
    BNE loc_0BB270
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB270:
    COP [show_dialog_now] ( &chunk_018000.string_01D738 )
    STZ $0560
    COP [wait_pad_ack] ( #$8080 )
    LDA $0560
    BIT #$8000
    BNE loc_0BB250
    JSR $&code_0BCD59
    COP [set_focus_id] ( #2B )
    COP [yield]
    COP [spawn_render_child_offset_flags] ( @code_0BBFA6, #$0024, #$006C, #$8000 )
    COP [open_robot_config_menu]
    JMP $&code_0BB150
}

code_0BB29B {
    LDA #$0288
    STA $0B7E
    STZ $0B7A
    STZ $0B7C

  code_0BB2A7:
    LDA #$0408
    JSR $&code_0BCD38
    LDY #$0004
    STY $0BA2
    JSR $&code_0BD195
    COP [set_focus_id] ( #2C )
    COP [yield]
    LDA #$0015
    STA $0EE8
    LDA #$5500
    STA $0EEA
    COP [spawn_render_child] ( @code_0BB3F2 )
    COP [spawn_render_child_offset_flags] ( @code_0BBFFA, #$0038, #$0046, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6B5, #$009C, #$0051, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6BB, #$009C, #$005D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6C5, #$009C, #$0069, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6CF, #$009C, #$0075, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6D9, #$009C, #$0081, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6E3, #$009C, #$008D, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6ED, #$009C, #$0099, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BC6F7, #$009C, #$00A5, #$8000 )

  code_0BB32F:
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F317
    STY $0B82
    JSR $&code_0BCCB0
    JSR $&code_0BC761
    JSR $&code_0BC8F7
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBDAF )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BB34C {
    COP [show_dialog_now] ( &chunk_018000.string_01D747 )
    LDA #$0021
    JSR $&code_0BD839
}

code_list_0BB356 [
  &code_0BB3B4   ;00
  &code_0BB35C   ;01
  &code_0BB377   ;02
]

code_0BB35C {
    STZ $0B7C
    LDA $0B7E
    CLC 
    ADC #$0026
    STA $0B7E
    JSR $&code_0BC7F3
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBDC9 )
    COP [show_dialog_now] ( &chunk_018000.string_01D720 )
    JMP $&code_0BB12F
}

code_0BB377 {
    JSR $&code_0BC8BF
    JSR $&code_0BC868
    JMP $&code_0BB32F
}

code_0BB380 {
    LDA $0B7C
    BEQ loc_0BB3A7
    DEC $0B7C
    PHX 
    SEP #$20
    LDA $0B7C
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAX 
    LDA #$00
    STA $7E43DA, X
    REP #$20
    PLX 
    JMP $&code_0BB12F

  loc_0BB3A7:
    LDA $0B7E
    SEC 
    SBC #$0026
    STA $0B7E
    JSR $&code_0BC833
}

code_0BB3B4 {
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBDAF )
    COP [show_dialog_now] ( &chunk_018000.string_01D708 )
    JMP $&code_0BB12F
}

code_0BB3BF {
    LDA $0B7C
    BNE loc_0BB3C7
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB3C7:
    COP [show_dialog_now] ( &chunk_018000.string_01D738 )
    STZ $0560
    COP [wait_pad_ack] ( #$8080 )
    LDA $0560
    BIT #$8000
    BNE loc_0BB3A7
    JSR $&code_0BCD59
    COP [set_focus_id] ( #2D )
    COP [yield]
    COP [spawn_render_child_offset_flags] ( @code_0BC00C, #$0024, #$006C, #$8000 )
    COP [open_robot_config_menu]
    JMP $&code_0BB2A7
}

code_0BB3F2 {
    STZ $0E24
    COP [mark_resume]
    PHX 
    LDX $0B7E
    LDA $0E24
    BNE loc_0BB405
    INC $0E24
    BRA loc_0BB418

  loc_0BB405:
    INC $0E24
    LDA $0E24
    CMP #$0018
    BEQ loc_0BB41D
    CMP #$0020
    BCC loc_0BB42A
    STZ $0E24

  loc_0BB418:
    LDA #$247B
    BRA loc_0BB420

  loc_0BB41D:
    LDA #$2420

  loc_0BB420:
    STA $7EF000, X
    LDA #$0001
    TSB $0EE2

  loc_0BB42A:
    PLX 
    RTL 
}

code_0BB42C {
    COP [branch_if_flag] ( #$833A, &code_0BB43A )
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BB43A {
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    BRA code_0BB43A
}

code_0BB441 {
    COP [branch_if_flag] ( #$833A, &code_0BB44F )
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BB44F {
    COP [set_anim] ( #1C )
    COP [wait_anim_done]
    BRA code_0BB44F

  loc_0BB456:
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    BRA loc_0BB456

  loc_0BB45D:
    COP [set_anim] ( #1C )
    COP [wait_anim_done]
    BRA loc_0BB45D
}

code_0BB464 {
    COP [branch_if_flag] ( #$8001, &code_0BB471 )
    COP [set_anim] ( #0F )
    COP [wait_anim_done]
    BRA code_0BB464
}

code_0BB471 {
    COP [set_anim] ( #12 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BB479 {
    COP [branch_if_flag] ( #$8001, &code_0BB486 )
    COP [set_anim] ( #18 )
    COP [wait_anim_done]
    BRA code_0BB479
}

code_0BB486 {
    COP [set_anim] ( #1B )
    COP [wait_anim_done]
    COP [set_flag] ( #$0001 )
    COP [mark_resume]
    RTL 
}

code_0BB492 {
    COP [set_focus_id] ( #64 )
    LDY #$&chunk_018000.unk34_01CC99+17C
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    STZ $0B82
    COP [spawn_render_child_flags] ( @code_0BC9AC, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BC9B6, #$8000 )
    COP [spawn_render_child_flags] ( @code_0BC238, #$8000 )
    COP [spawn_render_child] ( @code_0BC388 )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BBDE3 )
}

code_0BB4C2 {
    LDY #$&chunk_018000.consolestring_01E97B
    JSR $&code_0BCCB0
    COP [show_dialog_now] ( &chunk_018000.string_01CFC1 )
    JMP $&actor_0B80B9.code_0B80DF
}

code_0BB4CF {
    COP [show_dialog_now] ( &chunk_018000.string_01CFD1 )
    COP [set_flag] ( #$000E )
    STZ $0B70
    JSR $&code_0BCD82
    LDA #$FFF0
    STA $056E
    LDA #$0040
    TSB $0B72
    SEP #$20
    PHX 
    LDX #$000E
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [destroy_self]
    RTL 
}

code_0BB4F9 {
    LDA $0B7A
    CMP #$0017
    BEQ code_0BB4CF
    LDA $0B82
    CMP #$0048
    BNE loc_0BB50C
    JMP $&actor_0B80B9.code_0B80DF

  loc_0BB50C:
    JSR $&code_0BD1E3
    SED 
    LDY #$0003
    LDA $0B84
    AND #$FFF0
    BEQ loc_0BB52E
    LSR 
    LSR 
    LSR 
    LSR 
    PHA 
    CLC 
    ADC $01, S
    CLC 
    ADC $01, S
    CLC 
    ADC $01, S
    CLC 
    ADC $01, S
    TAY 
    PLA 

  loc_0BB52E:
    PHY 
    LDA $0B90
    BEQ loc_0BB54A
    BMI loc_0BB541
    LDA $0B84
    CLC 
    ADC $01, S
    STA $0B84
    BRA loc_0BB54A

  loc_0BB541:
    LDA $0B84
    SEC 
    SBC $01, S
    STA $0B84

  loc_0BB54A:
    CLD 
    PLA 
    COP [show_dialog_now] ( &chunk_018000.string_01CFE6 )
    LDA #$0102
    JSR $&code_0BD839
}

code_list_0BB556 [
  &code_0BB4C2   ;00
  &code_0BB55C   ;01
  &code_0BB4C2   ;02
]

code_0BB55C {
    LDA $0B82
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0BB581
    LDA $0B84
    JSL $@chunk_08D15C.code_08EE99
    BCS loc_0BB588
    LDA $0B82
    STA $05EA
    JSL $@chunk_08D15C.code_08EF28
    JMP $&code_0BB4C2

  loc_0BB581:
    COP [show_dialog_now] ( &chunk_018000.string_01D010 )
    JMP $&code_0BB4C2

  loc_0BB588:
    COP [show_dialog_now] ( &chunk_018000.string_01D02A )
    JMP $&code_0BB4C2
}
---------------------------------------------

code_0BBDFD {
    COP [spawn_render_child_flags] ( @code_0BBEE0, #$8000 )
    LDY #$&chunk_018000.consolestring_01E9A5
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BBE0D {
    COP [spawn_render_child_flags] ( @code_0BBEEF, #$8000 )
    LDY #$&chunk_018000.consolestring_01E9A5
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BBE1D {
    LDA $060E
    BIT #$0100
    BEQ loc_0BBE31
    COP [spawn_render_child_flags] ( @code_0BBF04, #$8000 )
    LDY #$&chunk_018000.consolestring_01E9D2
    BRA loc_0BBE39

  loc_0BBE31:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EA5F

  loc_0BBE39:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BBE3F {
    LDA $060E
    BIT #$0100
    BEQ loc_0BBE53
    COP [spawn_render_child_flags] ( @code_0BBF19, #$8000 )
    LDY #$&chunk_018000.consolestring_01E9D2
    BRA loc_0BBE56

  loc_0BBE53:
    LDY #$&chunk_018000.consolestring_01EA5F

  loc_0BBE56:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BBE5C {
    LDA $060E
    BIT #$0200
    BEQ loc_0BBE70
    COP [spawn_render_child_flags] ( @code_0BBF6A, #$8000 )
    LDY #$&chunk_018000.consolestring_01EA01
    BRA loc_0BBE78

  loc_0BBE70:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EA6F

  loc_0BBE78:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BBE7E {
    LDA $060E
    BIT #$0200
    BEQ loc_0BBE92
    COP [spawn_render_child_flags] ( @code_0BBF7F, #$8000 )
    LDY #$&chunk_018000.consolestring_01EA01
    BRA loc_0BBE95

  loc_0BBE92:
    LDY #$&chunk_018000.consolestring_01EA6F

  loc_0BBE95:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BBE9B {
    LDA $060E
    BIT #$0400
    BEQ loc_0BBEAF
    COP [spawn_render_child_flags] ( @code_0BBFD0, #$8000 )
    LDY #$&chunk_018000.consolestring_01EA30
    BRA loc_0BBEB7

  loc_0BBEAF:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EA7F

  loc_0BBEB7:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BBEBD {
    LDA $060E
    BIT #$0400
    BEQ loc_0BBED1
    COP [spawn_render_child_flags] ( @code_0BBFE5, #$8000 )
    LDY #$&chunk_018000.consolestring_01EA30
    BRA loc_0BBED4

  loc_0BBED1:
    LDY #$&chunk_018000.consolestring_01EA7F

  loc_0BBED4:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BBEDA {
    LDY #$&chunk_018000.consolestring_01EA8F
    JSR $&code_0BCCB0
}

code_0BBEE0 {
    JSR $&code_0BD7BE
    COP [load_bitmap] ( $7FD000 )

  loc_0BBEE8:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_0BBEE8
}

code_0BBEEF {
    JSR $&code_0BD7BE
    COP [load_bitmap] ( $7FD000 )

  loc_0BBEF7:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0BBEF7
}

code_0BBEFE {
    LDY #$&chunk_018000.consolestring_01EB2C
    JSR $&code_0BCCB0
}

code_0BBF04 {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0002
    JSR $&code_0BD7F6
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBF04
}

code_0BBF19 {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0002
    JSR $&code_0BD7FB
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBF19
}

code_0BBF2E {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_left]
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0BBF2E
}

code_0BBF40 {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0BBF40
}

code_0BBF52 {
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0BBF52
}

code_0BBF64 {
    LDY #$&chunk_018000.consolestring_01EBAE
    JSR $&code_0BCCB0
}

code_0BBF6A {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0004
    JSR $&code_0BD7F6
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBF6A
}

code_0BBF7F {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0004
    JSR $&code_0BD7FB
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBF7F
}

code_0BBF94 {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_left]
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0BBF94
}

code_0BBFA6 {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0BBFA6
}

code_0BBFB8 {
    COP [load_spritemap] ( @spritemap_0FA000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0BBFB8
}

code_0BBFCA {
    LDY #$&chunk_018000.consolestring_01EC30
    JSR $&code_0BCCB0
}

code_0BBFD0 {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0006
    JSR $&code_0BD7F6
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBFD0
}

code_0BBFE5 {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDY #$0006
    JSR $&code_0BD7FB
    COP [mark_resume]
    COP [wait_anim_done]
    BRA code_0BBFE5
}

code_0BBFFA {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_left]
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0BBFFA
}

code_0BC00C {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0BC00C
}

code_0BC01E {
    COP [load_spritemap] ( @spritemap_0FC000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [face_right]
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0BC01E
}

code_0BC030 {
    LDA #$&chunk_018000.consolestring_01EE63
    STA $30
    LDY #$0002
    BRA loc_0BC04E
}

code_0BC03A {
    LDA #$&chunk_018000.consolestring_01EE99
    STA $30
    LDY #$0004
    BRA loc_0BC04E
}

code_0BC044 {
    LDA #$&chunk_018000.consolestring_01EECF
    STA $30
    LDY #$0006
    BRA loc_0BC04E

  loc_0BC04E:
    JSL $@code_0BF355
    JSL $@code_0BF5E1
    JSL $@code_0BF65C
    JSL $@code_0BF62F
    LDY $30
    JSR $&code_0BCCB0
}

code_0BC063 {
    COP [load_spritemap] ( @spritemap_12D800, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDA $0B82
    JSR $&code_0BD5BC
    BCS loc_0BC094
    CMP #$0000
    BNE loc_0BC07C
    JMP $&code_0BC0BF

  loc_0BC07C:
    CMP #$0001
    BNE loc_0BC084
    JMP $&code_0BC0EB

  loc_0BC084:
    CMP #$0002
    BNE loc_0BC08C
    JMP $&code_0BC117

  loc_0BC08C:
    CMP #$0003
    BNE loc_0BC094
    JMP $&code_0BC143

  loc_0BC094:
    COP [paint_tile_attrs] ( #04, #$04DC, #06 )
    COP [paint_tile_attrs] ( #04, #$055C, #06 )
    COP [paint_tile_attrs] ( #04, #$05DC, #06 )
    COP [paint_tile_attrs] ( #04, #$04EC, #06 )
    COP [paint_tile_attrs] ( #04, #$056C, #06 )
    COP [paint_tile_attrs] ( #04, #$05EC, #06 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0BC063

  code_0BC0BF:
    COP [paint_tile_attrs] ( #08, #$04DC, #06 )
    COP [paint_tile_attrs] ( #04, #$055C, #06 )
    COP [paint_tile_attrs] ( #04, #$05DC, #06 )
    COP [paint_tile_attrs] ( #08, #$04EC, #06 )
    COP [paint_tile_attrs] ( #04, #$056C, #06 )
    COP [paint_tile_attrs] ( #04, #$05EC, #06 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    JMP $&code_0BC063

  code_0BC0EB:
    COP [paint_tile_attrs] ( #04, #$04DC, #06 )
    COP [paint_tile_attrs] ( #08, #$055C, #06 )
    COP [paint_tile_attrs] ( #04, #$05DC, #06 )
    COP [paint_tile_attrs] ( #04, #$04EC, #06 )
    COP [paint_tile_attrs] ( #04, #$056C, #06 )
    COP [paint_tile_attrs] ( #04, #$05EC, #06 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    JMP $&code_0BC063

  code_0BC117:
    COP [paint_tile_attrs] ( #04, #$04DC, #06 )
    COP [paint_tile_attrs] ( #04, #$055C, #06 )
    COP [paint_tile_attrs] ( #04, #$05DC, #06 )
    COP [paint_tile_attrs] ( #04, #$04EC, #06 )
    COP [paint_tile_attrs] ( #08, #$056C, #06 )
    COP [paint_tile_attrs] ( #04, #$05EC, #06 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    JMP $&code_0BC063

  code_0BC143:
    COP [paint_tile_attrs] ( #08, #$04DC, #06 )
    COP [paint_tile_attrs] ( #04, #$055C, #06 )
    COP [paint_tile_attrs] ( #08, #$05DC, #06 )
    COP [paint_tile_attrs] ( #08, #$04EC, #06 )
    COP [paint_tile_attrs] ( #04, #$056C, #06 )
    COP [paint_tile_attrs] ( #04, #$05EC, #06 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    JMP $&code_0BC063
}

code_0BC16F {
    LDA $060E
    BIT #$0100
    BEQ loc_0BC187
    COP [spawn_render_child_flags] ( @code_0BBF04, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01ED7D
    JSR $&code_0BCCB0
    RTL 

  loc_0BC187:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EE0A
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC195 {
    LDA $060E
    BIT #$0100
    BEQ loc_0BC1A9
    COP [spawn_render_child_flags] ( @code_0BBF19, #$8000 )
    LDY #$&chunk_018000.consolestring_01ED7D
    BRA loc_0BC1AC

  loc_0BC1A9:
    LDY #$&chunk_018000.consolestring_01EE0A

  loc_0BC1AC:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC1B2 {
    LDA $060E
    BIT #$0200
    BEQ loc_0BC1CA
    COP [spawn_render_child_flags] ( @code_0BBF6A, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01EDAC
    JSR $&code_0BCCB0
    RTL 

  loc_0BC1CA:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EE1A
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC1D8 {
    LDA $060E
    BIT #$0200
    BEQ loc_0BC1EC
    COP [spawn_render_child_flags] ( @code_0BBF7F, #$8000 )
    LDY #$&chunk_018000.consolestring_01EDAC
    BRA loc_0BC1EF

  loc_0BC1EC:
    LDY #$&chunk_018000.consolestring_01EE1A

  loc_0BC1EF:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC1F5 {
    LDA $060E
    BIT #$0400
    BEQ loc_0BC20D
    COP [spawn_render_child_flags] ( @code_0BBFD0, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01EDDB
    JSR $&code_0BCCB0
    RTL 

  loc_0BC20D:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EE2A
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC21B {
    LDA $060E
    BIT #$0400
    BEQ loc_0BC22F
    COP [spawn_render_child_flags] ( @code_0BBFE5, #$8000 )
    LDY #$&chunk_018000.consolestring_01EDDB
    BRA loc_0BC232

  loc_0BC22F:
    LDY #$&chunk_018000.consolestring_01EE2A

  loc_0BC232:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC238 {
    COP [set_sprite_palette] ( #0E )
}

code_0BC23B {
    COP [set_sprite_priority] ( #30 )
    COP [set_sprite_nametable] ( #00 )
    COP [load_spritemap] ( @spritemap_128000, #00 )

  loc_0BC247:
    LDA $0B7A
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0008
    CLC 
    ADC $0812
    SEC 
    SBC $0B76
    STA $00
    LDA $0B7A
    AND #$00F0
    CLC 
    ADC #$000B
    CLC 
    ADC $0816
    SEC 
    SBC $0B78
    STA $02
    COP [set_anim_step] ( #12 )
    COP [anim_step_tick]
    BRA loc_0BC247
}

code_0BC27A {
    COP [set_sprite_priority] ( #30 )
    COP [set_sprite_nametable] ( #00 )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [spawn_render_child_flags] ( @code_0BC2C4, #$8000 )

  loc_0BC28D:
    LDA $0B7C
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0008
    CLC 
    ADC $0812
    SEC 
    SBC $0B76
    STA $00
    LDA $0B7C
    AND #$00F0
    CLC 
    ADC #$000B
    CLC 
    ADC $0816
    SEC 
    SBC $0B78
    CLC 
    ADC #$0004
    STA $02
    COP [set_anim_step] ( #12 )
    COP [anim_step_tick]
    BRA loc_0BC28D
}

code_0BC2C4 {
    COP [set_sprite_priority] ( #30 )
    COP [set_sprite_nametable] ( #00 )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    LDA $0B7A
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0008
    CLC 
    ADC $0812
    SEC 
    SBC $0B76
    STA $00
    LDA $0B7A
    AND #$00F0
    CLC 
    ADC #$000B
    CLC 
    ADC $0816
    SEC 
    SBC $0B78
    STA $02

  loc_0BC2FC:
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    BRA loc_0BC2FC
}

code_0BC303 {
    JSR $&code_0BD896
    PHX 
    STZ $0BA4
    LDA $0B7A
    CLC 
    ADC $0B74
    TAX 
    LDA $7ED000, X
    AND #$00FF
    BEQ loc_0BC320
    CMP #$007A
    BCC loc_0BC323

  loc_0BC320:
    LDA #$0048

  loc_0BC323:
    STA $0B82
    CMP #$0022
    BCS loc_0BC340
    LDA $22
    BMI loc_0BC340
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4191, X
    AND #$00FF
    STA $0BA4

  loc_0BC340:
    PLX 
    LDY #$&chunk_018000.consolestring_01EF4E
    JSR $&code_0BCCB0
    LDA $22
    AND #$00FF
    BNE loc_0BC34F
    RTL 

  loc_0BC34F:
    DEC 
    BNE loc_0BC359
    LDY #$&chunk_018000.consolestring_01EF62
    JSR $&code_0BCCB0
    RTL 

  loc_0BC359:
    LDY #$&chunk_018000.consolestring_01EF6E
    JSR $&code_0BCCB0
    RTL 
}

code_0BC360 {
    JSR $&code_0BD896
    PHX 
    LDA $0B7A
    CLC 
    ADC $0B74
    TAX 
    LDA $7ED000, X
    AND #$00FF
    BEQ loc_0BC37A
    CMP #$0090
    BCC loc_0BC37D

  loc_0BC37A:
    LDA #$0048

  loc_0BC37D:
    STA $0B82
    PLX 
    LDY #$&chunk_018000.consolestring_01ED37
    JSR $&code_0BCCB0
    RTL 
}

code_0BC388 {
    JSR $&code_0BD896
    PHX 
    LDA $0B7A
    CLC 
    ADC $0B74
    TAX 
    LDA $7ED000, X
    AND #$00FF
    BEQ loc_0BC3A2
    CMP #$0090
    BCC loc_0BC3A5

  loc_0BC3A2:
    LDA #$0048

  loc_0BC3A5:
    STA $0B82
    PLX 
    LDY #$&chunk_018000.consolestring_01ED45
    JSR $&code_0BCCB0
    RTL 
}

code_0BC3B0 {
    JSR $&code_0BD896
    PHX 
    LDA $0B7A
    CLC 
    ADC $0B74
    TAX 
    LDA $7ED000, X
    AND #$00FF
    BEQ loc_0BC3CA
    CMP #$0090
    BCC loc_0BC3CD

  loc_0BC3CA:
    LDA #$0048

  loc_0BC3CD:
    STA $0B82
    PLX 
    LDY #$&chunk_018000.consolestring_01ED53
    JSR $&code_0BCCB0
    RTL 
}

code_0BC3D8 {
    JSR $&code_0BD896
    LDA $0BA0
    STA $0B82
    LDY #$&chunk_018000.consolestring_01ED53
    JSR $&code_0BCCB0
    RTL 
}

code_0BC3E8 {
    JSR $&code_0BD896
    LDA $0BA0
    STA $0B82
    LDY #$&chunk_018000.consolestring_01ED37
    JSR $&code_0BCCB0
    RTL 
}

code_0BC3F8 {
    JSR $&code_0BD896
    PHX 
    LDX $0B74
    LDA $7ED014, X
    AND #$00FF
    BEQ loc_0BC40D
    CMP #$007A
    BCC loc_0BC410

  loc_0BC40D:
    LDA #$0048

  loc_0BC410:
    STA $0B84
    PLX 
    LDY #$&chunk_018000.consolestring_01EE3A
    JSR $&code_0BCCB0
    RTL 
}

code_0BC41B {
    JSR $&code_0BD896
    PHX 
    STZ $0BA4
    LDA $0B7A
    CLC 
    ADC $0B74
    TAX 
    LDA $7ED000, X
    AND #$00FF
    BEQ loc_0BC442
    CMP #$0087
    BEQ loc_0BC445
    CMP #$008F
    BEQ loc_0BC445
    CMP #$0033
    BCC loc_0BC445

  loc_0BC442:
    LDA #$0048

  loc_0BC445:
    STA $0B82
    CMP #$0022
    BCS loc_0BC45E
    LDY #$0000
    JSR $&code_0BD1B4
    TAX 
    LDA $7E4191, X
    AND #$00FF
    STA $0BA4

  loc_0BC45E:
    PLX 
    LDY #$&chunk_018000.consolestring_01EEF6
    JSR $&code_0BCCB0
    RTL 
}

code_0BC466 {
    LDA $060E
    BIT #$0100
    BEQ loc_0BC47A
    COP [spawn_render_child_flags] ( @code_0BBF04, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF79
    BRA loc_0BC482

  loc_0BC47A:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EF9D

  loc_0BC482:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC488 {
    LDA $060E
    BIT #$0100
    BEQ loc_0BC49C
    COP [spawn_render_child_flags] ( @code_0BBF19, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF79
    BRA loc_0BC49F

  loc_0BC49C:
    LDY #$&chunk_018000.consolestring_01EF9D

  loc_0BC49F:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC4A5 {
    LDA $060E
    BIT #$0200
    BEQ loc_0BC4B9
    COP [spawn_render_child_flags] ( @code_0BBF6A, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF85
    BRA loc_0BC4C1

  loc_0BC4B9:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EFAD

  loc_0BC4C1:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC4C7 {
    LDA $060E
    BIT #$0200
    BEQ loc_0BC4DB
    COP [spawn_render_child_flags] ( @code_0BBF7F, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF85
    BRA loc_0BC4DE

  loc_0BC4DB:
    LDY #$&chunk_018000.consolestring_01EFAD

  loc_0BC4DE:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC4E4 {
    LDA $060E
    BIT #$0400
    BEQ loc_0BC4F8
    COP [spawn_render_child_flags] ( @code_0BBFD0, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF91
    BRA loc_0BC500

  loc_0BC4F8:
    COP [bind_pad_handler] ( #10, &code_0B8172 )
    LDY #$&chunk_018000.consolestring_01EFBD

  loc_0BC500:
    JSR $&code_0BCCB0
    COP [mark_resume]
    RTL 
}

code_0BC506 {
    LDA $060E
    BIT #$0400
    BEQ loc_0BC51A
    COP [spawn_render_child_flags] ( @code_0BBFE5, #$8000 )
    LDY #$&chunk_018000.consolestring_01EF91
    BRA loc_0BC51D

  loc_0BC51A:
    LDY #$&chunk_018000.consolestring_01EFBD

  loc_0BC51D:
    JSR $&code_0BCCF6
    COP [mark_resume]
    RTL 
}

code_0BC523 {
    COP [spawn_render_child_flags] ( @code_0BBF04, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01EFCD
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    RTL 
}

code_0BC539 {
    COP [spawn_render_child_flags] ( @code_0BBF6A, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01F014
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    RTL 
}

code_0BC54F {
    COP [spawn_render_child_flags] ( @code_0BBFD0, #$8000 )
    COP [mark_resume]
    LDY #$&chunk_018000.consolestring_01F05B
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01EF3F
    JSR $&code_0BCCB0
    RTL 
}

code_0BC565 {
    COP [spawn_render_child_flags] ( @code_0BBF2E, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F0A2
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F0D0
    JSR $&code_0BCCF6

  loc_0BC57B:
    LDY #$&chunk_018000.consolestring_01F0B0
    JSR $&code_0BCCB0
    LDA #$029A
    JSR $&code_0BCD22
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F0B0
    JSR $&code_0BCCF6
    LDA #$029A
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC57B
}

code_0BC59D {
    COP [spawn_render_child_flags] ( @code_0BBF40, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F0A2
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F0B0
    JSR $&code_0BCCF6

  loc_0BC5B3:
    LDY #$&chunk_018000.consolestring_01F0D0
    JSR $&code_0BCCB0
    LDA #$02A4
    JSR $&code_0BCD17
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F0D0
    JSR $&code_0BCCF6
    LDA #$02A4
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC5B3
}

code_0BC5D5 {
    COP [spawn_render_child_flags] ( @code_0BBF94, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F0D5
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F103
    JSR $&code_0BCCF6

  loc_0BC5EB:
    LDY #$&chunk_018000.consolestring_01F0E3
    JSR $&code_0BCCB0
    LDA #$029A
    JSR $&code_0BCD22
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F0E3
    JSR $&code_0BCCF6
    LDA #$029A
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC5EB
}

code_0BC60D {
    COP [spawn_render_child_flags] ( @code_0BBFA6, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F0D5
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F0E3
    JSR $&code_0BCCF6

  loc_0BC623:
    LDY #$&chunk_018000.consolestring_01F103
    JSR $&code_0BCCB0
    LDA #$02A4
    JSR $&code_0BCD17
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F103
    JSR $&code_0BCCF6
    LDA #$02A4
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC623
}

code_0BC645 {
    COP [spawn_render_child_flags] ( @code_0BBFFA, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F108
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F136
    JSR $&code_0BCCF6

  loc_0BC65B:
    LDY #$&chunk_018000.consolestring_01F116
    JSR $&code_0BCCB0
    LDA #$029A
    JSR $&code_0BCD22
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F116
    JSR $&code_0BCCF6
    LDA #$029A
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC65B
}

code_0BC67D {
    COP [spawn_render_child_flags] ( @code_0BC00C, #$8000 )
    JSR $&code_0BC896
    LDY #$&chunk_018000.consolestring_01F108
    JSR $&code_0BCCB0
    LDY #$&chunk_018000.consolestring_01F116
    JSR $&code_0BCCF6

  loc_0BC693:
    LDY #$&chunk_018000.consolestring_01F136
    JSR $&code_0BCCB0
    LDA #$02A4
    JSR $&code_0BCD17
    COP [delay_frames] ( #$0018 )
    LDY #$&chunk_018000.consolestring_01F136
    JSR $&code_0BCCF6
    LDA #$02A4
    JSR $&code_0BCD2D
    COP [delay_frames] ( #$0010 )
    BRA loc_0BC693
}

code_0BC6B5 {
    PHX 
    JSR $&code_0BC755
    BRA loc_0BC701
}

code_0BC6BB {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$0003
    BRA loc_0BC701
}

code_0BC6C5 {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$0006
    BRA loc_0BC701
}

code_0BC6CF {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$0009
    BRA loc_0BC701
}

code_0BC6D9 {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$000C
    BRA loc_0BC701
}

code_0BC6E3 {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$000F
    BRA loc_0BC701
}

code_0BC6ED {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$0012
    BRA loc_0BC701
}

code_0BC6F7 {
    PHX 
    JSR $&code_0BC755
    CLC 
    ADC #$0015
    BRA loc_0BC701

  loc_0BC701:
    TAX 
    LDY $0BA2
    INY 
    INY 
    STZ $32
    LDA $7E43AA, X
    JSL $@chunk_08D15C.code_08F13B
    LDA $7E43AB, X
    JSL $@chunk_08D15C.code_08F13B
    LDA $7E43AC, X
    JSL $@chunk_08D15C.code_08F13B
    PLX 
    COP [load_spritemap] ( @spritemap_12A000, #00 )
    COP [set_sprite_nametable] ( #00 )
    LDA $32
    ASL 
    ASL 
    STA $32
    CMP #$0019
    BCS loc_0BC747
    LDA #$001C
    SEC 
    SBC $32
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    RTL 

  loc_0BC747:
    LDA #$0004
    STA $7F000C, X
    STZ $10
    JSL $@chunk_048000.code_04FC71
    RTL 
}

code_0BC755 {
    LDA $0BA2
    ASL 
    ASL 
    STA $30
    ASL 
    CLC 
    ADC $30
    RTS 
}

code_0BC761 {
    PHB 
    PHX 
    LDA $0BA2
    ASL 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    LDA #$0000
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA #$2A
    STA $43F5
    LDA #$52
    STA $43F6
    LDA #$4C
    STA $43F7
    LDX #$0040
    LDA #$41
    CPX $067A
    BEQ loc_0BC7A1
    LDA #$42
    CPX $067C
    BEQ loc_0BC7A1
    LDA #$58
    CPX $067E
    BEQ loc_0BC7A1
    LDA #$59

  loc_0BC7A1:
    STA $43F8
    LDX #$01DA
    STA $7EF000, X
    LDX #$02B0

  loc_0BC7AE:
    LDA $43AA, Y
    JSR $&code_0BC7EC
    STA $7EF000, X
    INX 
    INX 
    LDA $43AB, Y
    JSR $&code_0BC7EC
    STA $7EF000, X
    INX 
    INX 
    LDA $43AC, Y
    JSR $&code_0BC7EC
    STA $7EF000, X
    INX 
    INX 
    INY 
    INY 
    INY 
    REP #$20
    TXA 
    CLC 
    ADC #$007A
    TAX 
    LDA #$0000
    SEP #$20
    CPX #$06B0
    BCC loc_0BC7AE
    REP #$20
    PLX 
    PLB 
    RTS 
}

code_0BC7EC {
    PHX 
    TAX 
    LDA $43F5, X
    PLX 
    RTS 
}

code_0BC7F3 {
    PHB 
    LDA $0BA2
    ASL 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAY 
    PLA 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $43AA, Y
    STA $43F2
    LDA $43AB, Y
    STA $43F3
    LDA $43AC, Y
    STA $43F4
    LDA #$00
    STA $43AA, Y
    STA $43AB, Y
    STA $43AC, Y
    REP #$20
    PLB 
    RTS 
}

code_0BC833 {
    PHB 
    LDA $0BA2
    ASL 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAY 
    PLA 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $43F2
    STA $43AA, Y
    LDA $43F3
    STA $43AB, Y
    LDA $43F4
    STA $43AC, Y
    REP #$20
    PLB 
    RTS 
}

code_0BC868 {
    PHB 
    LDA $0BA2
    ASL 
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    CLC 
    ADC $0B7A
    TAY 
    PLA 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA #$00
    STA $43AA, Y
    STA $43AB, Y
    STA $43AC, Y
    REP #$20
    PLB 
    RTS 
}

code_0BC896 {
    SEP #$20
    LDA $0BA2
    ASL 
    ASL 
    STA $0B86
    INC 
    STA $0B87
    INC 
    STA $0B88
    INC 
    STA $0B89
    INC 
    STA $0B8A
    INC 
    STA $0B8B
    INC 
    STA $0B8C
    INC 
    STA $0B8D
    REP #$20
    RTS 
}

code_0BC8BF {
    PHB 
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $0BA2
    ASL 
    ASL 
    CLC 
    ADC $0B7A
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$422A
    TAY 
    LDA #$0000
    STA $0000, Y
    STA $0002, Y
    STA $0004, Y
    STA $0006, Y
    STA $0008, Y
    STA $000A, Y
    STA $000C, Y
    STA $000E, Y
    PLB 
    RTS 
}

code_0BC8F7 {
    LDA #$0000
    JSL $@code_0BC970
    BCC loc_0BC906
    COP [paint_tile_attrs] ( #0C, #$0250, #06 )

  loc_0BC906:
    LDA #$0001
    JSL $@code_0BC970
    BCC loc_0BC915
    COP [paint_tile_attrs] ( #0C, #$02D0, #06 )

  loc_0BC915:
    LDA #$0002
    JSL $@code_0BC970
    BCC loc_0BC924
    COP [paint_tile_attrs] ( #0C, #$0350, #06 )

  loc_0BC924:
    LDA #$0003
    JSL $@code_0BC970
    BCC loc_0BC933
    COP [paint_tile_attrs] ( #0C, #$03D0, #06 )

  loc_0BC933:
    LDA #$0004
    JSL $@code_0BC970
    BCC loc_0BC942
    COP [paint_tile_attrs] ( #0C, #$0450, #06 )

  loc_0BC942:
    LDA #$0005
    JSL $@code_0BC970
    BCC loc_0BC951
    COP [paint_tile_attrs] ( #0C, #$04D0, #06 )

  loc_0BC951:
    LDA #$0006
    JSL $@code_0BC970
    BCC loc_0BC960
    COP [paint_tile_attrs] ( #0C, #$0550, #06 )

  loc_0BC960:
    LDA #$0007
    JSL $@code_0BC970
    BCC loc_0BC96F
    COP [paint_tile_attrs] ( #0C, #$05D0, #06 )

  loc_0BC96F:
    RTS 
}

code_0BC970 {
    PHX 
    PHA 
    JSR $&code_0BC755
    CLC 
    ADC $01, S
    CLC 
    ADC $01, S
    CLC 
    ADC $01, S
    TAX 
    LDY $0BA2
    INY 
    INY 
    STZ $32
    LDA $7E43AA, X
    JSL $@chunk_08D15C.code_08F13B
    LDA $7E43AB, X
    JSL $@chunk_08D15C.code_08F13B
    LDA $7E43AC, X
    JSL $@chunk_08D15C.code_08F13B
    LDA $32
    ASL 
    ASL 
    STA $32
    CMP #$0019
    STA $01, S
    PLA 
    PLX 
    RTL 
}

code_0BC9AC {
    COP [set_sprite_priority] ( #30 )

  loc_0BC9AF:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0BC9AF
}

code_0BC9B6 {
    JSR $&code_0BD7BE
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #0E )
    LDA $0BA6
    CLC 
    ADC #$0008
    STA $00
    LDA $0BA8
    CLC 
    ADC #$0010
    STA $02

  loc_0BC9D3:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0BC9D3
}

code_0BC9DA {
    COP [set_sprite_priority] ( #00 )
    COP [spawn_actor_head] ( @code_0BCC26, #$A800 )
    COP [spawn_render_child_offset_flags] ( @code_0BCA09, #$0000, #$0010, #$8000 )
    COP [delay_frames] ( #$0001 )
    LDA #$2000
    TRB $06
    COP [spawn_render_child_offset_flags] ( @code_0BCA35, #$FFD0, #$FFE0, #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    RTL 
}

code_0BCA09 {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0118 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #0F )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCA35 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd] ( #03, #06 )
    COP [wait_anim_frames]
    COP [spawn_render_child_offset_flags] ( @code_0BCA52, #$0000, #$FFD0, #$8000 )
    COP [mark_resume]
    RTL 
}

code_0BCA52 {
    LDA #$3000
    TSB $08
    COP [set_anim_accel] ( #1D, #00, #19 )
    COP [wait_anim_done]
    LDA #$2000
    TRB $08
    COP [delay_frames] ( #$0020 )
    COP [queue_sfx_3] ( #0D )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCA72 {
    COP [set_sprite_priority] ( #00 )
    COP [spawn_actor_head] ( @code_0BCC26, #$A800 )
    COP [delay_frames] ( #$0001 )
    LDA #$2000
    TRB $06
    COP [spawn_render_child_offset_flags] ( @code_0BCADE, #$FFD0, #$FFE0, #$8000 )
    LDA $0B90
    AND #$00FF
    CMP #$0048
    BEQ loc_0BCAC2
    COP [spawn_render_child_offset_flags] ( @code_0BCB61, #$0000, #$0010, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BCB0C, #$FFD8, #$0000, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BCB1C, #$FFC8, #$0000, #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    RTL 

  loc_0BCAC2:
    COP [spawn_render_child_offset_flags] ( @code_0BCBCA, #$0000, #$0010, #$8000 )
    COP [spawn_render_child_offset_flags] ( @code_0BCB0C, #$FFD0, #$0000, #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    RTL 
}

code_0BCADE {
    STX $09C0
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$00A0 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #03, #06 )
    COP [wait_anim_frames]
    COP [spawn_render_child_offset_flags] ( @code_0BCA52, #$0000, #$FFD0, #$8000 )
    COP [mark_resume]
    RTL 
}

code_0BCB0C {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [delay_frames] ( #$0030 )
    COP [destroy_self]
    RTL 
}

code_0BCB1C {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [delay_frames] ( #$0030 )
    COP [delay_frames] ( #$0030 )
    COP [delay_frames] ( #$0010 )
    COP [destroy_self]
    RTL 
}

code_0BCB34 {
    TXY 
    LDX $09C0
    LDA $0000, X
    STA $34
    LDA $0002, X
    STA $36
    LDA $7F0000, X
    PHA 
    LDA $7F0002, X
    PHA 
    TYX 
    PLA 
    STA $7F0002, X
    PLA 
    STA $7F0000, X
    COP [setup_smooth_move] ( #06, #$FF02 )
    COP [exec_smooth_move]
    COP [destroy_self]
    RTL 
}

code_0BCB61 {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [set_anim] ( #22 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_0BCB34, #$8000 )
    COP [set_anim] ( #23 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim] ( #22 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_0BCB34, #$8000 )
    COP [set_anim] ( #23 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0118 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCBCA {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #06, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #22 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_0BCB34, #$8000 )
    COP [set_anim] ( #23 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0158 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCC16 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCC1E {
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_0BCC26 {
    STX $0880
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    PHX 
    LDX #$0016
    LDY #$&chunk_008000.code_008A43
    JSL $@chunk_008000.code_008277
    PLX 
    LDA #$00FF
    STA $COLDATA
    LDA #$0001
    STA $087E
    LDA #$0090
    STA $0882
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    PHX 
    LDX #$0016
    JSL $@chunk_008000.code_008223
    PLX 
    LDA $087E
    LSR 
    AND #$1E
    EOR #$FE
    STA $COLDATA
    LDA $087E
    INC 
    STA $087E
    CMP #$3F
    BCS loc_0BCC82
    REP #$20
    RTL 

  loc_0BCC82:
    STZ $WOBJSEL
    LDA $0598
    STA $CGWSEL
    LDA $0599
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0016
    JSL $@chunk_008000.code_008223
    PLX 
    LDA #$00
    STA $WH0
    LDA #$FF
    STA $WH1
    REP #$20
    RTL 
}

code_0BCCB0 {
    PHP 
    PHX 
    PHD 
    PHB 
    LDA #$0000
    TCD 
    SEP #$20
    LDA #$20
    STA $0EE7
    LDA #$81
    PHA 
    PLB 
    JSL $@chunk_048000.code_049F2D
    LDA #$01
    TSB $0EE2
    PLB 
    PLD 
    PLX 
    PLP 
    RTS 
}

code_0BCCD1 {
    JSR $&code_0BCCB0
    RTL 
}

code_0BCCD5 {
    PHP 
    PHX 
    PHD 
    PHB 
    LDA #$0000
    TCD 
    SEP #$20
    LDA #$20
    STA $0EE7
    LDA #$82
    PHA 
    PLB 
    JSL $@chunk_048000.code_049F2D
    LDA #$01
    TSB $0EE2
    PLB 
    PLD 
    PLX 
    PLP 
    RTL 
}

code_0BCCF6 {
    PHP 
    PHX 
    PHD 
    PHB 
    LDA #$0000
    TCD 
    SEP #$20
    LDA #$30
    STA $0EE7
    LDA #$81
    PHA 
    PLB 
    JSL $@chunk_048000.code_049F2D
    LDA #$01
    TSB $0EE2
    PLB 
    PLD 
    PLX 
    PLP 
    RTS 
}

code_0BCD17 {
    PHX 
    TAX 
    LDA #$247B
    STA $7EF000, X
    PLX 
    RTS 
}

code_0BCD22 {
    PHX 
    TAX 
    LDA #$647B
    STA $7EF000, X
    PLX 
    RTS 
}

code_0BCD2D {
    PHX 
    TAX 
    LDA #$2420
    STA $7EF000, X
    PLX 
    RTS 
}

code_0BCD38 {
    PHA 
    AND #$00FF
    BIT #$0080
    BEQ loc_0BCD44
    ORA #$FF00

  loc_0BCD44:
    STA $0B78
    PLA 
    XBA 
    AND #$00FF
    BIT #$0080
    BEQ loc_0BCD54
    ORA #$FF00

  loc_0BCD54:
    STA $0B76
    BRA loc_0BCD5F
}

code_0BCD59 {
    STZ $0B76
    STZ $0B78

  loc_0BCD5F:
    LDA #$0000
    STA $080C
    LDA #$0405
    STA $0810
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0001
    TSB $0B72
    JSL $@chunk_048000.code_04A2DF
}

code_0BCD82 {
    PHX 
    LDX $0B74

  loc_0BCD86:
    LDA #$0000
    STA $7ED000, X
    STA $7ED002, X
    STA $7ED004, X
    STA $7ED006, X
    TXA 
    CLC 
    ADC #$0008
    TAX 
    BIT #$00FF
    BNE loc_0BCD86
    PLX 
    RTS 
}

code_0BCDA6 {
    JSR $&code_0BCD59
    RTL 
}

code_0BCDAA {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA #$88
    STA $7ED012, X
    LDA #$89
    STA $7ED013, X
    LDA #$8A
    STA $7ED014, X
    LDA #$8B
    STA $7ED015, X
    LDA #$8C
    STA $7ED016, X
    LDA #$86
    STA $7ED017, X
    LDA $0676
    STA $7ED04D, X
    LDY #$0000
    REP #$20
    TXA 
    CLC 
    ADC #$0070
    TAX 
    SEP #$20

  loc_0BCDE9:
    LDA $06C6, Y
    STA $7ED00A, X
    LDA $06CC, Y
    STA $7ED00B, X
    LDA $06D2, Y
    STA $7ED00C, X
    LDA $06D8, Y
    STA $7ED00D, X
    REP #$20
    TXA 
    CLC 
    ADC #$0030
    TAX 
    SEP #$20
    INY 
    INY 
    CPY #$0006
    BCC loc_0BCDE9
    PLX 
    PLP 
    RTS 
}

code_0BCE19 {
    PHP 
    PHD 
    PHX 
    LDA #$0000
    TCD 
    LDX $0B74
    SEP #$20
    LDA $0676
    STA $7ED03A, X
    REP #$20
    LDA #$D067
    CLC 
    ADC $0B74
    STA $42
    LDA #$007E
    STA $44
    SEP #$20
    LDX #$0000

  loc_0BCE41:
    LDY #$0000
    LDA $@byte_0BCE85, X
    STA $02

  loc_0BCE4A:
    CMP #$08
    BCC loc_0BCE54
    SEC 
    SBC #$08
    INY 
    BRA loc_0BCE4A

  loc_0BCE54:
    STA $00
    LDA $07B0, Y

  loc_0BCE59:
    LSR 
    DEC $00
    BPL loc_0BCE59
    BCC loc_0BCE64
    LDA $02
    STA [$42]

  loc_0BCE64:
    REP #$20
    INC $42
    TXA 
    AND #$0007
    CMP #$0007
    BNE loc_0BCE79
    LDA $42
    CLC 
    ADC #$0008
    STA $42

  loc_0BCE79:
    SEP #$20
    INX 
    CPX #$0030
    BCC loc_0BCE41
    PLX 
    PLD 
    PLP 
    RTS 
}

byte_0BCE85 [
  #56   ;00
  #50   ;01
  #4E   ;02
  #57   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #2D   ;08
  #01   ;09
  #18   ;0A
  #1E   ;0B
  #22   ;0C
  #0C   ;0D
  #12   ;0E
  #2E   ;0F
  #05   ;10
  #24   ;11
  #28   ;12
  #02   ;13
  #13   ;14
  #0F   ;15
  #29   ;16
  #2C   ;17
  #1F   ;18
  #2A   ;19
  #79   ;1A
  #4C   ;1B
  #74   ;1C
  #75   ;1D
  #76   ;1E
  #77   ;1F
  #1B   ;20
  #08   ;21
  #09   ;22
  #20   ;23
  #1A   ;24
  #26   ;25
  #32   ;26
  #21   ;27
  #1D   ;28
  #2B   ;29
  #0B   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
]

code_0BCEB5 {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA $06C6, Y
    STA $7ED098, X
    LDA $06CC, Y
    STA $7ED0A8, X
    LDA $06D2, Y
    STA $7ED0B8, X
    LDA $06D8, Y
    STA $7ED0C8, X
    PLX 
    PLP 
    RTS 
}

code_0BCEDB {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA #$8E
    STA $7ED012, X
    PLX 
    PLP 
    RTS 
}

code_0BCEEB {
    PHP 
    PHX 
    LDX $0B74
    LDY #$0000
    SEP #$20

  loc_0BCEF5:
    LDA $06C6, Y
    STA $7ED03A, X
    LDA $06CC, Y
    STA $7ED03B, X
    LDA $06D2, Y
    STA $7ED03C, X
    LDA $06D8, Y
    STA $7ED03D, X
    REP #$20
    TXA 
    CLC 
    ADC #$0030
    TAX 
    SEP #$20
    INY 
    INY 
    CPY #$0006
    BCC loc_0BCEF5
    PLX 
    PLP 
    RTS 
}

code_0BCF25 {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA $06C6, Y
    STA $7ED038, X
    LDA $06CC, Y
    STA $7ED048, X
    LDA $06D2, Y
    STA $7ED058, X
    LDA $06D8, Y
    STA $7ED068, X
    PLX 
    PLP 
    RTS 
}

code_0BCF4B {
    PHP 
    PHX 
    LDX $0B74
    LDA $0676
    STA $7E4100
    SEP #$20
    STA $7ED014, X
    PLX 
    PLP 
    RTS 
}

code_0BCF60 {
    PHP 
    PHX 
    PHB 
    LDX $0B74
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDY #$0000

  loc_0BCF6F:
    LDA $4102, Y
    STA $7ED032, X
    LDA $4104, Y
    STA $7ED033, X
    LDA $4106, Y
    STA $7ED034, X
    LDA $4108, Y
    STA $7ED035, X
    LDA $410A, Y
    STA $7ED036, X
    LDA $410C, Y
    STA $7ED037, X
    LDA $410E, Y
    STA $7ED038, X
    LDA $4110, Y
    STA $7ED039, X
    LDA $4112, Y
    STA $7ED03A, X
    LDA $4114, Y
    STA $7ED03B, X
    LDA $4116, Y
    STA $7ED03C, X
    LDA $4118, Y
    STA $7ED03D, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    TYA 
    CLC 
    ADC #$0018
    TAY 
    SEP #$20
    CPY #$008E
    BCC loc_0BCF6F
    PLB 
    PLX 
    PLP 
    RTS 
}

code_0BCFDC {
    PHP 
    PHX 
    PHB 
    LDX $0B74
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDY #$0000

  loc_0BCFEB:
    LDA $4192, Y
    STA $7ED032, X
    LDA $4194, Y
    STA $7ED033, X
    LDA $4196, Y
    STA $7ED034, X
    LDA $4198, Y
    STA $7ED035, X
    LDA $419A, Y
    STA $7ED036, X
    LDA $419C, Y
    STA $7ED037, X
    LDA $419E, Y
    STA $7ED038, X
    LDA $41A0, Y
    STA $7ED039, X
    LDA $41A2, Y
    STA $7ED03A, X
    LDA $41A4, Y
    STA $7ED03B, X
    LDA $41A6, Y
    STA $7ED03C, X
    LDA $41A8, Y
    STA $7ED03D, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    TYA 
    CLC 
    ADC #$0018
    TAY 
    SEP #$20
    CPY #$008E
    BCC loc_0BCFEB
    PLB 
    PLX 
    PLP 
    RTS 
}

code_0BD058 {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA $0B8A
    STA $7ED017, X
    LDA $0B90
    STA $7ED018, X
    PLX 
    PLP 
    RTS 
}

code_0BD070 {
    PHP 
    PHX 
    LDX $0B74
    LDA #$0080
    STA $7ED012, X
    LDA #$0081
    STA $7ED013, X
    LDA #$0082
    STA $7ED014, X
    LDA #$0083
    STA $7ED015, X
    LDA #$0084
    STA $7ED016, X
    LDA #$0085
    STA $7ED017, X
    LDA #$0086
    STA $7ED018, X
    PLX 
    PLP 
    RTS 
}

code_0BD0A9 {
    PHP 
    PHD 
    PHX 
    LDA #$0000
    TCD 
    LDA #$D032
    CLC 
    ADC $0B74
    STA $42
    LDA #$007E
    STA $44
    LDA #$0048
    STA $02
    LDX #$0000
    TXY 

  loc_0BD0C7:
    LDA $07B9, X
    STA $00
    PHX 
    LDX #$0000

  loc_0BD0D0:
    LDA $02
    CMP #$0048
    BNE loc_0BD0DC
    INC $02
    LSR $00
    INX 

  loc_0BD0DC:
    LSR $00
    BCC loc_0BD0F5
    LDA $02
    STA [$42], Y
    INY 
    CPY #$000C
    BNE loc_0BD0F5
    LDA $42
    CLC 
    ADC #$0010
    STA $42
    LDY #$0000

  loc_0BD0F5:
    INX 
    INC $02
    LDA $02
    CMP #$007A
    BCS loc_0BD10A
    TXA 
    BIT #$0010
    BEQ loc_0BD0D0
    PLX 
    INX 
    INX 
    BRA loc_0BD0C7

  loc_0BD10A:
    PLX 
    PLX 
    PLD 
    PLP 
    RTS 
}

code_0BD10F {
    PHP 
    PHD 
    PHX 
    LDA #$0000
    TCD 
    LDA #$D032
    CLC 
    ADC $0B74
    STA $42
    LDA #$007E
    STA $44
    STZ $02
    LDX #$0000
    TXY 

  loc_0BD12A:
    LDA $07B0, X
    STA $00
    PHX 
    LDX #$0000

  loc_0BD133:
    LDA $02
    BNE loc_0BD13C
    INC $02
    LSR $00
    INX 

  loc_0BD13C:
    LSR $00
    BCC loc_0BD155
    LDA $02
    STA [$42], Y
    INY 
    CPY #$000C
    BNE loc_0BD155
    LDA $42
    CLC 
    ADC #$0010
    STA $42
    LDY #$0000

  loc_0BD155:
    INX 
    INC $02
    LDA $02
    CMP #$0033
    BCS loc_0BD16A
    TXA 
    BIT #$0010
    BEQ loc_0BD133
    PLX 
    INX 
    INX 
    BRA loc_0BD12A

  loc_0BD16A:
    PLX 
    PLX 
    PLD 
    PLP 
    RTS 
}

code_0BD16F {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA $06C6, Y
    STA $7ED0A2, X
    LDA $06CC, Y
    STA $7ED0A5, X
    LDA $06D2, Y
    STA $7ED0C2, X
    LDA $06D8, Y
    STA $7ED0C5, X
    PLX 
    PLP 
    RTS 
}

code_0BD195 {
    PHP 
    PHX 
    LDX $0B74
    SEP #$20
    LDA $06C6, Y
    STA $7ED028, X
    LDA $06CC, Y
    STA $7ED038, X
    LDA $06D2, Y
    STA $7ED048, X
    PLX 
    PLP 
    RTS 
}

code_0BD1B4 {
    LDA $0B7A, Y

  code_0BD1B7:
    SEC 
    SBC #$0032
    BMI loc_0BD1DF
    PHA 
    AND #$00F0
    ASL 
    ASL 
    ASL 
    ASL 
    SEP #$20
    LDA #$0C
    JSL $@chunk_048000.code_0480FA
    REP #$20
    TAY 
    PLA 
    AND #$000F
    PHY 
    CLC 
    ADC $01, S
    ASL 
    STA $01, S
    PLA 
    INC 
    INC 
    RTS 

  loc_0BD1DF:
    LDA #$0000
    RTS 
}

code_0BD1E3 {
    PHX 
    LDA $0B82
    JSR $&code_0BD531
    SED 
    LDA $@unk27_01BEE7+3, X
    BMI loc_0BD1FD
    CLC 
    ADC $@unk27_01BEE7+3, X
    STA $0B84
    CLD 
    PLX 
    CLC 
    RTS 

  loc_0BD1FD:
    LDA #$9999
    STA $0B84
    CLD 
    PLX 
    SEC 
    RTS 
}

code_0BD207 {
    PHX 
    LDA $0B82
    JSR $&code_0BD531
    LDA $@unk27_01BEE7, X
    LSR 
    BCC loc_0BD22F
    LDA $0B82
    SEP #$20
    CMP $0676
    BEQ loc_0BD234
    LDX #$0000

  loc_0BD222:
    CMP $7E4102, X
    BEQ loc_0BD234
    INX 
    INX 
    CPX #$0090
    BNE loc_0BD222

  loc_0BD22F:
    REP #$20
    PLX 
    CLC 
    RTS 

  loc_0BD234:
    REP #$20
    PLX 
    SEC 
    RTS 
}

code_0BD239 {
    PHD 
    PHX 
    PHP 
    LDA #$0000
    TCD 
    STZ $00
    STZ $02
    STZ $10
    STZ $0B9E
    STZ $0BA0
    SEP #$20
    LDA $0B8A
    STA $00
    CMP #$7A
    BCS code_0BD28C
    CMP #$22
    BCC loc_0BD291

  loc_0BD25B:
    LDA $00
    JSR $&code_0BD531
    TAX 
    BEQ code_0BD28C
    LDA $0B90
    STA $02
    CMP #$48
    BNE loc_0BD26E
    STZ $02

  loc_0BD26E:
    LDA $@chunk_018000.addr_01C16C, X
    CMP #$FF
    BEQ code_0BD28C
    CMP $02
    BEQ loc_0BD27E
    INX 
    INX 
    BRA loc_0BD26E

  loc_0BD27E:
    LDA $@chunk_018000.addr_01C16C+1, X
    BEQ code_0BD28C
    STA $0B9E
    PLP 
    PLX 
    PLD 
    CLC 
    RTS 

  code_0BD28C:
    PLP 
    PLX 
    PLD 
    SEC 
    RTS 

  loc_0BD291:
    LDA $0B90
    STA $02
    CMP #$22
    BCS loc_0BD25B
    LDX $00
    LDA $@chunk_018000.byte_01C39B, X
    STA $0C
    LDX $02
    LDA $@chunk_018000.byte_01C39B, X
    STA $0E
    EOR $0C
    STA $10

  loc_0BD2AE:
    LSR $0C
    BCS loc_0BD2B8
    LSR $0E
    BCS loc_0BD306
    BRA loc_0BD2AE

  loc_0BD2B8:
    LDA $00
    JSR $&code_0BD531
    TAX 
    BEQ code_0BD28C

  loc_0BD2C0:
    LDA $@chunk_018000.addr_01C16C, X
    CMP #$FF
    BEQ code_0BD28C
    CMP $02
    BEQ loc_0BD2D0
    INX 
    INX 
    BRA loc_0BD2C0

  loc_0BD2D0:
    LDA $@chunk_018000.addr_01C16C+1, X
    STA $0B9E
    REP #$20
    LDA $0B8B
    AND #$000F
    PHA 
    LDA $0B91
    AND #$000F
    LDX $10
    BEQ loc_0BD2F0
    LSR 
    BNE loc_0BD2F0
    LDA #$0001

  loc_0BD2F0:
    SED 
    CLC 
    ADC $01, S
    BIT #$00F0
    BEQ loc_0BD2FC
    LDA #$0009

  loc_0BD2FC:
    STA $0BA0
    CLD 
    PLA 
    PLP 
    PLX 
    PLD 
    CLC 
    RTS 

  loc_0BD306:
    LDA $02
    JSR $&code_0BD531
    TAX 
    BNE loc_0BD311
    JMP $&code_0BD28C

  loc_0BD311:
    LDA $@chunk_018000.addr_01C16C, X
    CMP #$FF
    BNE loc_0BD31C
    JMP $&code_0BD28C

  loc_0BD31C:
    CMP $00
    BEQ loc_0BD324
    INX 
    INX 
    BRA loc_0BD311

  loc_0BD324:
    LDA $@chunk_018000.addr_01C16C+1, X
    STA $0B9E
    REP #$20
    LDA $0B91
    AND #$000F
    PHA 
    LDA $0B8B
    AND #$000F
    LDX $10
    BEQ loc_0BD344
    LSR 
    BNE loc_0BD344
    LDA #$0001

  loc_0BD344:
    SED 
    CLC 
    ADC $01, S
    BIT #$00F0
    BEQ loc_0BD350
    LDA #$0009

  loc_0BD350:
    STA $0BA0
    CLD 
    PLA 
    PLP 
    PLX 
    PLD 
    CLC 
    RTS 
}

code_0BD35A {
    PHX 
    LDA $0B7C
    SEC 
    SBC #$0017
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    LDA $0B7A
    STA $0B86, Y
    LDA $0B7E
    STA $0B88, Y
    SEP #$20
    LDA $0B82
    CMP #$48
    BEQ loc_0BD3CF
    STA $0B8A, Y
    LDA $0BA4
    STA $0B8B, Y
    REP #$20
    LDA $0B8A, Y
    AND #$00FF
    PHA 
    LDA $0B86, Y
    AND #$00FF
    JSR $&code_0BD1B7
    TAX 
    PLA 
    CMP #$0048
    BEQ loc_0BD3B0
    LDA #$0000
    BCC loc_0BD3AC
    STA $7E4100, X
    BRA loc_0BD3B0

  loc_0BD3AC:
    STA $7E4190, X

  loc_0BD3B0:
    PLX 
    LDA $0B82
    STA $0B84
    STZ $0B82
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    CLC 
    RTS 

  loc_0BD3CF:
    PLX 
    SEC 
    RTS 
}

code_0BD3D2 {
    PHX 
    LDA $0B7C
    CMP #$0017
    BNE loc_0BD3DE
    JMP $&code_0BD52B

  loc_0BD3DE:
    LDA $0B8C
    AND #$00FF
    JSR $&code_0BD1B7
    TAX 
    LDA $0B90
    BNE loc_0BD3F0
    JMP $&code_0BD483

  loc_0BD3F0:
    AND #$00FF
    CMP #$0048
    BEQ loc_0BD415
    LDA $0B90
    BCC loc_0BD40A
    STA $7E4100, X
    TAY 
    LDA $0BA2
    BNE loc_0BD44F
    TYA 
    BRA loc_0BD415

  loc_0BD40A:
    STA $7E4190, X
    TAY 
    LDA $0BA2
    BEQ loc_0BD44F
    TYA 

  loc_0BD415:
    AND #$00FF
    STA $0B82
    STZ $0B84
    LDA $0B8C
    STA $0B7A
    LDA $0B8E
    STA $0B7E
    DEC $0B7C
    STZ $0B8C
    STZ $0B8E
    STZ $0B90
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    PLX 
    LDA #$0000
    CLC 
    RTS 

  loc_0BD44F:
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    STZ $0B84
    DEC $0B7C
    STZ $0B8C
    STZ $0B8E
    STZ $0B90
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0008
    TSB $0B72
    PLX 
    LDA #$0000
    CLC 
    RTS 

  code_0BD483:
    LDA $0B86
    AND #$00FF
    JSR $&code_0BD1B7
    TAX 
    LDA $0B8A
    BNE loc_0BD495
    JMP $&code_0BD52B

  loc_0BD495:
    AND #$00FF
    CMP #$0048
    BNE loc_0BD4A0
    JMP $&code_0BD52B

  loc_0BD4A0:
    LDA $0B8A
    BCC loc_0BD4B2
    STA $7E4100, X
    TAY 
    LDA $0BA2
    BNE loc_0BD4F7
    TYA 
    BRA loc_0BD4BD

  loc_0BD4B2:
    STA $7E4190, X
    TAY 
    LDA $0BA2
    BEQ loc_0BD4F7
    TYA 

  loc_0BD4BD:
    AND #$00FF
    STA $0B82
    STZ $0B84
    LDA $0B86
    STA $0B7A
    LDA $0B88
    STA $0B7E
    DEC $0B7C
    STZ $0B86
    STZ $0B88
    STZ $0B8A
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0002
    TSB $0B72
    PLX 
    LDA #$0000
    SEC 
    RTS 

  loc_0BD4F7:
    LDY #$&chunk_018000.unk34_01CC99+A
    STY $0B7E
    LDA $0000, Y
    STA $0B7A
    STZ $0B84
    DEC $0B7C
    STZ $0B86
    STZ $0B88
    STZ $0B8A
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0008
    TSB $0B72
    PLX 
    LDA #$0000
    SEC 
    RTS 

  code_0BD52B:
    PLX 
    LDA #$FFFF
    SEC 
    RTS 
}

code_0BD531 {
    PHP 
    REP #$20
    AND #$00FF
    PHA 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $01, S
    PLX 
    LDA $@unk27_01BEE7+1, X
    PLP 
    RTS 
}

code_0BD546 {
    PHX 
    LDX #$0000
    LDA $&chunk_018000.word_01CC89+2, Y
    BIT $060E
    BNE loc_0BD560
    SED 
    LDA $0686
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0010
    TAX 
    CLD 

  loc_0BD560:
    LDA $0690, Y
    SEC 
    SBC $068A, Y
    BEQ loc_0BD576
    JSL $@chunk_048000.code_048154
    SED 
    PHA 
    TXA 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    CLD 

  loc_0BD576:
    LDA $0A12, Y
    BIT #$0002
    BEQ loc_0BD586
    SED 
    TXA 
    CLC 
    ADC #$0050
    TAX 
    CLD 

  loc_0BD586:
    SEC 
    TXA 
    STA $0B82
    BEQ loc_0BD58E
    CLC 

  loc_0BD58E:
    PLX 
    RTS 
}

code_0BD590 {
    LDA $&chunk_018000.word_01CC89+2, Y
    ORA $060E
    STA $060E
    LDA $0690, Y
    STA $068A, Y
    JSL $@chunk_048000.code_048154
    STA $0B16, Y
    LDA #$0000
    STA $06EA, Y
    LDA $0A12, Y
    AND #$FFFD
    STA $0A12, Y
    LDA #$0000
    STA $06F0, Y
    RTS 
}

code_0BD5BC {
    PHP 
    PHX 
    SEP #$20
    STA $32
    LDX #$0000

  loc_0BD5C5:
    LDA $@unk41_0BD5E2, X
    BMI loc_0BD5DE
    CMP $32
    BCS loc_0BD5D3
    INX 
    INX 
    BRA loc_0BD5C5

  loc_0BD5D3:
    LDA #$00
    XBA 
    LDA $@unk41_0BD5E2-1, X
    PLX 
    PLP 
    CLC 
    RTS 

  loc_0BD5DE:
    PLX 
    PLP 
    SEC 
    RTS 
}

unk41_0BD5E2 [
  unk41 < #00, #FF >   ;00
  unk41 < #00, #00 >   ;01
  unk41 < #1D, #01 >   ;02
  unk41 < #21, #03 >   ;03
  unk41 < #26, #01 >   ;04
  unk41 < #2C, #02 >   ;05
  unk41 < #33, #FF >   ;06
]

code_0BD5F1 {
    PHP 
    PHX 
    PHD 
    LDA #$0000
    TCD 
    LDA #$0000
    JSL $@chunk_08D15C.code_08F00D
    REP #$20
    LDA $0B74
    CLC 
    ADC #$0014
    STA $02
    LDY #$0000
    STZ $00
    SEP #$20

  loc_0BD611:
    LDA $0B87, Y
    BPL loc_0BD618
    LDA #$00

  loc_0BD618:
    LDX $02
    PHY 
    LDY $00
    JSL $@chunk_0A8000.code_0AF6C8
    STY $00
    INX 
    INX 
    STX $02
    PLY 
    INY 
    INY 
    CPY #$0006
    BCC loc_0BD611
    PLD 
    PLX 
    PLP 
    RTS 
}

code_0BD633 {
    PHB 
    PHX 
    TAX 
    STY $30
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    REP #$20

  loc_0BD640:
    LDA $0000, X
    BEQ loc_0BD64E
    INX 
    INX 
    CPX $30
    BCC loc_0BD640
    PLX 
    PLB 
    RTS 

  loc_0BD64E:
    TXY 

  loc_0BD64F:
    LDA $0000, X
    BEQ loc_0BD659
    STA $0000, Y
    INY 
    INY 

  loc_0BD659:
    INX 
    INX 
    CPX $30
    BCC loc_0BD64F
    LDA #$0000

  loc_0BD662:
    STA $0000, Y
    INY 
    INY 
    CPY $30
    BCC loc_0BD662
    PLX 
    PLB 
    LDA #$0000
    STA $080C
    LDA #$0405
    STA $0810
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0001
    TSB $0B72
    RTS 
}

code_0BD68D {
    PHB 
    PHX 
    PHD 
    TAX 
    TSC 
    STA $0000
    STY $0002
    LDA #$0200
    TCD 
    TXA 
    DEC 
    DEC 
    STA $FC
    LDA #$007E
    STA $FE
    LDY #$0300
    LDA #$008F
    MVN #$00, #$7E
    LDA #$0000
    PHA 
    PLB 
    LDY #$0000
    LDA #$0000
    SEP #$20

  loc_0BD6BC:
    LDA $0300, Y
    BEQ loc_0BD6C4
    TAX 
    INC $00, X

  loc_0BD6C4:
    INY 
    INY 
    CPY #$0090
    BCC loc_0BD6BC
    LDA #$FF
    STA $0301, Y
    SEP #$30
    LDA #$00
    LDX $0002

  loc_0BD6D7:
    INX 
    CPX #$88
    BCS loc_0BD6E7
    LDY $00, X
    BEQ loc_0BD6D7
    CLC 
    ADC $00, X
    STA $00, X
    BRA loc_0BD6D7

  loc_0BD6E7:
    REP #$20
    STA $0004
    LDA #$02FF
    TCS 

  loc_0BD6F0:
    PLA 
    BMI loc_0BD702
    BEQ loc_0BD6F0
    PHA 
    TAX 
    LDA $00, X
    DEC $00, X
    ASL 
    TAY 
    PLA 
    STA [$FC], Y
    BRA loc_0BD6F0

  loc_0BD702:
    LDA $0004
    INC 
    ASL 
    TAY 
    LDA #$0000

  loc_0BD70B:
    CPY #$92
    BCS loc_0BD715
    STA [$FC], Y
    INY 
    INY 
    BRA loc_0BD70B

  loc_0BD715:
    REP #$30
    LDX $0000
    TXS 
    JSL $@chunk_08D15C.code_08F448
    PLD 
    PLX 
    PLB 
    LDA #$0000
    STA $080C
    LDA #$0405
    STA $0810
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    LDA #$0001
    TSB $0B72
    RTS 
}

code_0BD742 {
    LDY $0BA2
    LDA $0688
    SEC 
    SBC $0690, Y
    SEC 
    SBC $0696, Y
    SEC 
    SBC $069C, Y
    SEC 
    SBC $06A2, Y
    SEC 
    SBC $06A8, Y
    BPL loc_0BD766
    LDA #$0000
    STA $0B86
    SEC 
    RTS 

  loc_0BD766:
    JSL $@chunk_048000.code_048154
    STA $0B86
    CLC 
    RTS 
}

code_0BD76F {
    LDY #$0000
    STZ $0B86
    STZ $0B88
    SED 

  loc_0BD779:
    LDA $07B0, Y
    STA $30
    LDA $0B86
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    LSR $30
    ADC #$0000
    STA $0B86
    INY 
    CPY #$0010
    BCC loc_0BD779
    CLD 
    LDA $0688
    JSL $@chunk_048000.code_048154
    STA $0B88
    RTS 
}

code_0BD7BE {
    TXY 
    LDX $0EEE
    LDA $7F0000, X
    PHA 
    LDA $7F0002, X
    PHA 
    TYX 
    PLA 
    STA $7F0002, X
    PLA 
    STA $7F0000, X
    LDA $0678
    CMP #$004D
    BEQ loc_0BD7F5
    LDA $0676
    CMP #$004C
    BNE loc_0BD7F5
    LDA #$&spritemap_0EA000
    STA $7F0000, X
    LDA #$*spritemap_0EA000
    STA $7F0002, X

  loc_0BD7F5:
    RTS 
}

code_0BD7F6 {
    LDA #$0005
    BRA loc_0BD7FE
}

code_0BD7FB {
    LDA #$0002

  loc_0BD7FE:
    STA $7F000C, X
    LDA #$4000
    TSB $0A
    LDA $&chunk_018000.word_01CC89, Y
    BIT $060E
    BEQ loc_0BD815
    COP [set_sprite_palette] ( #00 )
    STZ $10
    RTS 

  loc_0BD815:
    PHY 
    COP [load_spritemap] ( @spritemap_12A000, #00 )
    PLY 
    CPY #$0002
    BEQ loc_0BD82F
    CPY #$0004
    BEQ loc_0BD82C
    COP [set_sprite_palette] ( #04 )
    BRA loc_0BD82F

  loc_0BD82C:
    COP [set_sprite_palette] ( #06 )

  loc_0BD82F:
    LDA #$0001
    STA $7F000C, X
    STZ $10
    RTS 
}

code_0BD839 {
    PHA 
    LDA #$8000
    TRB $06
    PLA 
    JSL $@chunk_048000.code_049B79
    LDA $0EEC
    ASL 
    CLC 
    ADC $01, S
    INC 
    TAY 
    PHB 
    SEP #$20
    LDA $2A
    PHA 
    PLB 
    REP #$20
    LDA $0000, Y
    DEC 
    PLB 
    STA $01, S
    LDA #$8000
    TSB $06
    RTS 
}

code_0BD863 {
    LDA #$0F

  loc_0BD865:
    JSL $@chunk_008000.code_008139
    STA $INIDISP
    DEC 
    BPL loc_0BD865
    RTL 
}

code_0BD870 {
    INC $05AE
    LDA #$0F

  loc_0BD875:
    PHA 
    LDA #$04

  loc_0BD878:
    JSL $@chunk_008000.code_0080A3
    DEC 
    BPL loc_0BD878
    PLA 
    STA $INIDISP
    DEC 
    BPL loc_0BD875
    RTL 
}

code_0BD887 {
    LDA #$00

  loc_0BD889:
    JSL $@chunk_008000.code_008139
    STA $INIDISP
    INC 
    CMP #$10
    BCC loc_0BD889
    RTL 
}

code_0BD896 {
    LDA $0EE2
    BIT #$0018
    BNE loc_0BD89F
    RTS 

  loc_0BD89F:
    PLA 
    RTL 
}
---------------------------------------------

code_0BD9BA {
    COP [solid_on_at] ( #00, #FF )
    COP [set_anim_vy] ( #12, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #01 )
    COP [return]

  loc_0BD9CA:
    COP [solid_off]
    COP [set_anim_vy] ( #05, #02 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BD9E2:
    COP [solid_off]
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]
}

code_0BD9EA {
    LDA #$0001
    STA $0C
    COP [check_tile_right]
    COP [move_response_horiz] ( #FF, &actor_0BD8F4.code_0BD937 )
    LDA $30
    STA $0BAC
    CMP #$000B
    BEQ code_0BD9BA
    CMP #$0007
    BEQ loc_0BD9CA
    CMP #$0006
    BEQ loc_0BD9CA
    CMP #$0002
    BEQ loc_0BD9E2
    COP [solid_on_at] ( #00, #FF )
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [solid_off_at] ( #00, #01 )
    COP [return]

  loc_0BDA1D:
    COP [solid_on_at] ( #00, #FF )
    COP [set_anim_vy] ( #05, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #01 )
    COP [return]

  loc_0BDA2D:
    COP [solid_on_at] ( #00, #01 )
    COP [set_anim_vy] ( #12, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #FF )
    COP [return]

  loc_0BDA3D:
    COP [solid_off]
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim_vy] ( #15, #01 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BDA56:
    COP [solid_off]
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BDA6E:
    COP [solid_off]
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]
}

code_0BDA76 {
    STZ $0C
    COP [check_tile_left]
    COP [move_response_horiz] ( #FF, &actor_0BD8F4.code_0BD937 )
    LDA $30
    STA $0BAC
    CMP #$000B
    BEQ loc_0BDA2D
    CMP #$0007
    BEQ loc_0BDA3D
    CMP #$0006
    BEQ loc_0BDA56
    CMP #$0002
    BEQ loc_0BDA6E
    COP [solid_on_at] ( #00, #01 )
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [solid_off_at] ( #00, #FF )
    COP [return]

  loc_0BDAA6:
    COP [solid_on_at] ( #00, #01 )
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #FF )
    COP [return]

  loc_0BDAB6:
    COP [solid_off]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BDACE:
    COP [solid_off]
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]
}

code_0BDAD6 {
    LDA #$0002
    STA $0C
    COP [check_tile_up]
    COP [move_response_vert] ( #FF, &actor_0BD8F4.code_0BD937 )
    LDA $30
    STA $0BAC
    CMP #$0007
    BEQ loc_0BDAB6
    CMP #$0006
    BEQ loc_0BDAB6
    CMP #$0002
    BEQ loc_0BDACE
    COP [solid_on_at] ( #FF, #00 )
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [solid_off_at] ( #01, #00 )
    COP [return]

  loc_0BDB04:
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [return]

  loc_0BDB14:
    COP [solid_off]
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BDB2C:
    COP [solid_off]
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]
}

code_0BDB34 {
    LDA #$0003
    STA $0C
    COP [check_tile_down]
    COP [move_response_vert] ( #FF, &actor_0BD8F4.code_0BD937 )
    LDA $30
    STA $0BAC
    CMP #$0007
    BEQ loc_0BDB14
    CMP #$0006
    BEQ loc_0BDB14
    CMP #$0002
    BEQ loc_0BDB2C
    COP [solid_on_at] ( #01, #00 )
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [solid_off_at] ( #FF, #00 )
    COP [return]

  loc_0BDB62:
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [return]
}

code_0BDB72 {
    LDA $05AC
    CMP #$000A
    BEQ loc_0BDB8E
    LDA $05B6
    CMP #$000B
    BNE loc_0BDB85
    JMP $&code_0BDC1C

  loc_0BDB85:
    COP [branch_if_tile_at] ( #00, #FF, #F4, &code_0BE84A )
    COP [return]

  loc_0BDB8E:
    LDA #$FFF0
    STA $056E
    INC $0ECE
    INC $05D8
    LDA #$0800
    TSB $06
    LDA #$2000
    TSB $08
    COP [set_sprite_priority] ( #30 )
    COP [delay_frames] ( #$0002 )
    COP [spawn_render_head] ( @code_0BDC80, #$2800 )
    COP [adjust_pos_y] ( #$FF00 )
    COP [delay_frames] ( #$001C )
    COP [set_anim_spd_vy] ( #1A, #04, #07 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #1F )
    STZ $0C
    LDA #$0800
    TRB $06
    LDA #$2000
    TRB $08
    COP [set_sprite_priority] ( #20 )
    PHX 
    LDX #$0000
    LDY #$&chunk_008000.code_00833F
    JSL $@chunk_008000.code_008277
    PLX 
    PHX 
    LDX #$0006
    LDY #$&chunk_008000.code_00856F
    JSL $@chunk_008000.code_008277
    PLX 
    COP [spawn_render_head] ( @code_0BDC6F, #$2000 )
    COP [set_anim] ( #18 )
    COP [wait_anim_done]

  loc_0BDBFC:
    LDA #$000F
    STA $056E
    STZ $0ECE
    STX $0880
    COP [set_flag] ( #$8338 )
    COP [delay_frames] ( #$0002 )
    STZ $0560
    COP [wait_pad] ( #$0F00 )
    STZ $05D8
    COP [return]

  code_0BDC1C:
    LDA #$FFF0
    STA $056E
    INC $0ECE
    INC $05D8
    LDA #$0800
    TSB $06
    LDA #$2000
    TSB $08
    COP [delay_frames] ( #$0002 )
    COP [spawn_render_head] ( @code_0BDC97, #$2800 )
    COP [set_anim_spd] ( #1A, #0C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #B4 )
    COP [wait_anim_frames]
    STZ $0C
    LDA #$0800
    TRB $06
    LDA #$2000
    TRB $08
    PHX 
    LDX #$0000
    LDY #$&chunk_008000.code_00833F
    JSL $@chunk_008000.code_008277
    PLX 
    PHX 
    LDX #$0006
    LDY #$&chunk_008000.code_00856F
    JSL $@chunk_008000.code_008277
    PLX 
    BRA loc_0BDBFC
}

code_0BDC6F {
    LDA #$000A
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0010 )
    COP [queue_sfx_3] ( #0D )
    COP [destroy_self]
    RTL 
}

code_0BDC80 {
    STX $0EF2
    STX $0880
    COP [mark_resume]
    CPX $0880
    BNE loc_0BDC8E
    RTL 

  loc_0BDC8E:
    LDA $0EEE
    STA $0EF2
    COP [destroy_self]
    RTL 
}

code_0BDC97 {
    SEP #$20
    LDA #$FF
    STA $COLDATA
    LDA #$A3
    STA $0882
    REP #$20
    LDA #$0008
    STA $087E
    LDA $0EEE
    STA $0880
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    COP [branch_if_flag] ( #$8338, &code_0BDCD8 )
    SEP #$20
    LDA #$03
    STA $WOBJSEL
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

code_0BDCD8 {
    STZ $WOBJSEL
    REP #$20
    COP [destroy_self]
    RTL 
}

code_0BDCE0 {
    COP [mark_resume]
    LDY #$&chunk_018000.unk31_01C7C0

  loc_0BDCE5:
    LDA $0000, Y
    BMI loc_0BDCF5
    CMP $05A8
    BEQ loc_0BDD07
    INY 
    INY 
    INY 
    INY 
    BRA loc_0BDCE5

  loc_0BDCF5:
    STZ $09F8
    STZ $09FA
    STZ $09FC
    STZ $09FE
    STZ $0A00
    COP [destroy_self]
    RTL 

  loc_0BDD07:
    LDA $0002, Y
    STA $09F4
    COP [mark_resume]
    PHX 
    STZ $09F8
    STZ $09FA
    STZ $09FC
    STZ $09FE
    STZ $0A00
    LDY $09F4

  loc_0BDD22:
    LDA $0000, Y
    BEQ loc_0BDD35
    CMP #$FFFF
    BNE loc_0BDD2F
    JMP $&code_0BDE07

  loc_0BDD2F:
    JSL $@chunk_008000.code_00DC12
    BCC loc_0BDD4F

  loc_0BDD35:
    SEP #$20
    LDA $0BB2
    SEC 
    SBC $0002, Y
    CMP $0004, Y
    BCS loc_0BDD4F
    LDA $0BB4
    SEC 
    SBC $0003, Y
    CMP $0005, Y
    BCC loc_0BDD59

  loc_0BDD4F:
    REP #$20
    TYA 
    CLC 
    ADC #$000C
    TAY 
    BRA loc_0BDD22

  loc_0BDD59:
    REP #$20
    LDA $0002, Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $34
    LDA $0003, Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $36
    LDA $0004, Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$000F
    STA $30
    LDA $0005, Y
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$000F
    STA $32
    LDA $0BA6
    SEC 
    SBC $34
    CMP $30
    BCS code_0BDE07
    LDA $0BA8
    SEC 
    SBC $36
    CMP $32
    BCS code_0BDE07
    LDA #$60F0
    TRB $0560
    LDA $0006, Y
    STA $09F8
    JSR $&code_0BDE0B
    BCS loc_0BDDCD
    LDA $0006, Y
    AND #$0003
    CMP $30
    BEQ loc_0BDDCD
    DEX 
    DEX 
    EOR #$0001
    CMP $30
    BEQ loc_0BDDCD
    DEX 
    DEX 

  loc_0BDDCD:
    LDA $0008, Y
    BEQ loc_0BDDEA
    PHX 
    CLC 
    ADC $01, S
    TAX 
    LDA $0000, X
    STA $09FA
    AND #$00FF
    ASL 
    TAX 
    LDA $@chunk_018000.unk29_list_01C3B9, X
    STA $09FE
    PLX 

  loc_0BDDEA:
    LDA $000A, Y
    BEQ code_0BDE07
    PHX 
    CLC 
    ADC $01, S
    TAX 
    LDA $0000, X
    STA $09FC
    AND #$00FF
    ASL 
    TAX 
    LDA $@chunk_018000.unk29_list_01C3B9, X
    STA $0A00
    PLX 

  code_0BDE07:
    REP #$20
    PLX 
    RTL 
}

code_0BDE0B {
    LDA $0566
    BIT #$0F00
    BEQ loc_0BDE47
    LDX #$0001
    BIT #$0800
    BNE loc_0BDE2E
    LDX #$0000
    BIT #$0400
    BNE loc_0BDE2E
    LDX #$0002
    BIT #$0200
    BNE loc_0BDE2E
    LDX #$0003

  loc_0BDE2E:
    STX $30
    LDX #$0006
    BIT #$8000
    BEQ loc_0BDE45
    TXA 
    CLC 
    ADC #$0008
    TAX 
    LDA $09F8
    XBA 
    STA $09F8

  loc_0BDE45:
    CLC 
    RTS 

  loc_0BDE47:
    LDX #$0000
    SEC 
    RTS 
}

code_0BDE4C {
    LDA $0EEE
    STA $0EF2
    LDA $05B0
    BIT #$0080
    BNE loc_0BDE87
    COP [spawn_render_child_flags] ( @code_0BEF0E, #$2800 )
    COP [spawn_render_child_flags] ( @code_0BEFBA, #$2800 )
    LDA $05B0
    BIT #$0200
    BEQ loc_0BDE75
    COP [spawn_render_child] ( @actor_04BB2E.code_04BBD9 )

  loc_0BDE75:
    LDA $05B0
    BIT #$0100
    BEQ loc_0BDE82
    COP [spawn_render_child] ( @actor_04BD1D.code_04BD83 )

  loc_0BDE82:
    LDA #$0800
    TSB $06

  loc_0BDE87:
    COP [spawn_render_child_flags] ( @code_0BEEC9, #$2800 )
    COP [spawn_render_child] ( @code_0BEEFA )
    COP [spawn_render_child] ( @code_0BEE54 )
    COP [spawn_render_child_flags] ( @code_0BDEFE, #$2800 )
}

code_0BDE9F {
    COP [mark_resume]
    TXY 
    LDA $085C
    BNE loc_0BDEFC
    LDX $0EF2
    LDA $0000, X
    SEC 
    SBC $0860
    SEC 
    SBC #$0080
    BPL loc_0BDEBC
    LDA #$0000
    BRA loc_0BDECC

  loc_0BDEBC:
    CLC 
    ADC #$0100
    CMP $0864
    BCC loc_0BDEC8
    LDA $0864

  loc_0BDEC8:
    SEC 
    SBC #$0100

  loc_0BDECC:
    CLC 
    ADC $0860
    STA $080A
    LDA $0002, X
    SEC 
    SBC $0862
    SEC 
    SBC #$0070
    BPL loc_0BDEE5
    LDA #$0000
    BRA loc_0BDEF5

  loc_0BDEE5:
    CLC 
    ADC $085A
    CMP $0866
    BCC loc_0BDEF1
    LDA $0866

  loc_0BDEF1:
    SEC 
    SBC $085A

  loc_0BDEF5:
    CLC 
    ADC $0862
    STA $080E

  loc_0BDEFC:
    TYX 
    RTL 
}

code_0BDEFE {
    COP [mark_resume]
    TXY 
    LDX $0EEE
    LDA $0000, X
    SEC 
    SBC #$0008
    STA $0BA6
    BIT #$000F
    BNE loc_0BDF16
    STA $0BB6

  loc_0BDF16:
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0BB2
    LDA $0002, X
    SEC 
    SBC #$0010
    STA $0BA8
    BIT #$000F
    BNE loc_0BDF2F
    STA $0BB8

  loc_0BDF2F:
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0BB4
    LDA $000C, X
    STA $0BAA
    TYX 
    RTL 
}

code_0BDF3E {
    COP [gate_flag] ( #$032A )
    LDA #$0400
    STA $06
    LDA #$2000
    STA $08
    COP [load_spritemap] ( @spritemap_12B000, #01 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    STX $0EEE
    COP [spawn_render_child] ( @code_0BDE4C )

  code_0BDF60:
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB611 )
}

code_0BDF69 {
    LDA $0C
    CLC 
    ADC #$0007
    STA $7F000C, X
    STZ $10
    STZ $1C
    STZ $1E
    COP [mark_resume]
    COP [dispatch_pad] ( &code_0BDF69 )
}

code_0BDF7F {
    JSL $@chunk_048000.code_04FC71
    BCS code_0BDF69
    RTL 
}

code_0BDF86 {
    STZ $0C
    COP [branch_screen_bottom] ( #00, &code_0BDF7F )
    COP [set_anim_vy] ( #07, #07 )
    COP [wait_anim_done]
    BRA code_0BDF69
}

code_0BDF95 {
    LDA #$0001
    STA $0C
    COP [branch_screen_top] ( #20, &code_0BDF7F )
    COP [set_anim_vy] ( #08, #08 )
    COP [wait_anim_done]
    BRA code_0BDF69
}

code_0BDFA7 {
    LDA #$0002
    STA $0C
    COP [branch_screen_left] ( #00, &code_0BDF7F )
    COP [set_anim_vx] ( #09, #08 )
    COP [wait_anim_done]
    BRA code_0BDF69
}

code_0BDFB9 {
    LDA #$0003
    STA $0C
    COP [branch_screen_right] ( #00, &code_0BDF7F )
    COP [set_anim_vx] ( #0A, #07 )
    COP [wait_anim_done]
    BRA code_0BDF69
}

code_0BDFCB {
    LDA $05B2
    BEQ code_0BDF7F
    COP [set_anim] ( #12 )
    COP [wait_anim_done]
    LDA $05B4
    BIT #$0004
    BNE loc_0BDFE0
    JMP $&code_0BDF60

  loc_0BDFE0:
    LDA #$0080
    TRB $05B0
    LDA $05A8
    STA $0608
    LDA $0BA6
    STA $060A
    LDA $0BA8
    STA $060C
    COP [mark_resume]
    RTL 
}

code_0BDFFB {
    COP [gate_flag] ( #$032B )
    LDA #$0400
    STA $06
    LDA #$2000
    STA $08
    COP [load_spritemap] ( @spritemap_12B000, #01 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    COP [branch_if_map] ( #$0003, &code_0BE093 )
    LDA #$FFF0
    STA $056E
    COP [branch_if_flag] ( #$832C, &code_0BE050 )
    COP [set_flag] ( #$8000 )
    COP [spawn_render_child] ( @code_0BE125 )
    COP [set_anim_spd_vy] ( #0B, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0B, #08, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0B, #10, #08 )
    COP [wait_anim_frames]
    COP [request_map] ( #$0003, #00, #00, #03, #1A )
    COP [mark_resume]
    RTL 
}

code_0BE050 {
    COP [set_flag] ( #$8000 )
    COP [set_flag] ( #$032C )
    COP [spawn_render_child] ( @code_0BE125 )
    COP [adjust_pos_y] ( #$FF00 )
    COP [set_anim_spd_vy] ( #0B, #08, #07 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0B, #0F, #03 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0B, #02, #01 )
    COP [wait_anim_frames]
    LDA $05A8
    STA $0608
    LDA $0BA6
    STA $060A
    LDA $0BA8
    STA $060C
    COP [request_map] ( #$000A, #00, #00, #17, #2C )
    COP [mark_resume]
    RTL 
}

code_0BE093 {
    COP [set_flag] ( #$832C )
    STX $0EEE
    COP [spawn_render_child] ( @code_0BDE4C )
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB62B )
}

code_0BE0A3 {
    LDA $0C
    CLC 
    ADC #$000B
    STA $7F000C, X
    STZ $10
    STZ $1C
    STZ $1E
    COP [mark_resume]
    COP [dispatch_pad] ( &code_0BE0A3 )
}

code_0BE0B9 {
    JSL $@chunk_048000.code_04FC71
    BCS code_0BE0A3
    RTL 
}

code_0BE0C0 {
    STZ $0C
    COP [branch_screen_bottom] ( #10, &code_0BE0B9 )
    COP [set_anim_vy] ( #0B, #07 )
    COP [wait_anim_done]
    BRA code_0BE0A3
}

code_0BE0CF {
    LDA #$0001
    STA $0C
    COP [branch_screen_top] ( #10, &code_0BE0B9 )
    COP [set_anim_vy] ( #0C, #08 )
    COP [wait_anim_done]
    BRA code_0BE0A3
}

code_0BE0E1 {
    LDA #$0002
    STA $0C
    COP [branch_screen_left] ( #10, &code_0BE0B9 )
    COP [set_anim_vx] ( #0D, #08 )
    COP [wait_anim_done]
    BRA code_0BE0A3
}

code_0BE0F3 {
    LDA #$0003
    STA $0C
    COP [branch_screen_right] ( #10, &code_0BE0B9 )
    COP [set_anim_vx] ( #0E, #07 )
    COP [wait_anim_done]
    BRA code_0BE0A3
}

code_0BE105 {
    LDA $05B2
    BEQ code_0BE0B9
    LDA #$0080
    TRB $05B0
    LDA $05A8
    STA $0608
    LDA $0BA6
    STA $060A
    LDA $0BA8
    STA $060C
    COP [mark_resume]
    RTL 
}

code_0BE125 {
    LDA #$0800
    TSB $06
    COP [spawn_render_child] ( @code_0BDE9F )
    STX $0EF2
    COP [mark_resume]
    RTL 
}

code_0BE135 {
    COP [branch_if_map] ( #$0162, &code_0BE144 )
    COP [branch_if_map] ( #$0163, &code_0BE144 )
    COP [destroy_self]
    RTL 
}

code_0BE144 {
    LDA #$0400
    STA $06
    LDA #$2000
    STA $08
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #0E )
    STX $0EEE
    COP [spawn_render_child] ( @code_0BE1C7 )
    COP [spawn_render_child] ( @code_0BDE4C )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB645 )
}

code_0BE16C {
    LDA $0C
    STA $7F000C, X
    STZ $10
    STZ $1C
    STZ $1E
    COP [mark_resume]
    COP [dispatch_pad] ( &code_0BE16C )
}

code_0BE17E {
    JSL $@chunk_048000.code_04FC71
    BCS code_0BE16C
    RTL 
}

code_0BE185 {
    STZ $0C
    COP [branch_screen_bottom] ( #00, &code_0BE17E )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0BE16C
}

code_0BE193 {
    LDA #$0001
    STA $0C
    COP [branch_screen_top] ( #10, &code_0BE17E )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    BRA code_0BE16C
}

code_0BE1A5 {
    LDA #$0002
    STA $0C
    COP [branch_screen_left] ( #00, &code_0BE17E )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0BE16C
}

code_0BE1B6 {
    LDA #$0003
    STA $0C
    COP [branch_screen_right] ( #00, &code_0BE17E )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_0BE16C
}

code_0BE1C7 {
    LDA #$0800
    TSB $06
    LDA #$0000
    STA $7E3800
    STA $7E3820
    COP [delay_frames] ( #$0002 )
    SEP #$20
    LDA $059B
    ORA #$04
    STA $BG1SC
    STA $BG2SC
    PHX 
    LDX #$0018
    LDY #$&chunk_008000.code_008D5C
    JSL $@chunk_008000.code_008277
    PLX 
    LDA #$64
    STA $0888
    LDA #$82
    STA $0889
    LDY #$0000
    STY $088A
    LDA #$03
    STA $088C
    LDA #$BC
    STA $088D
    LDY #$0002
    STY $088E
    REP #$20
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    LDA $088D
    ORA #$80
    STA $088D
    REP #$20
    RTL 
}

code_0BE22E {
    LDA $0ECE
    BNE loc_0BE267
    LDA #$0010
    BIT $05B0
    BNE loc_0BE267
    INC $0ECE
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [spawn_render_child_flags] ( @code_0B8801, #$A000 )
    PHX 
    TYX 
    LDA $0812
    STA $0000, X
    LDA $0816
    STA $0002, X
    LDA $0E22
    STA $000A, X
    PLX 

  loc_0BE267:
    JMP $&actor_0BD8F4.code_0BD937
}

code_0BE26A {
    STZ $05D8
    LDA $7F0036, X
    STA $7F001A, X

  loc_0BE275:
    JMP $&actor_0BD8F4.code_0BD937
}

code_0BE278 {
    LDA $0ECE
    BNE loc_0BE275
    LDA #$0F00
    BIT $056E
    BNE loc_0BE275
    TRB $0560
    PHX 
    LDA $7F001A, X
    STA $7F0036, X
    LDA #$&code_0BE26A
    STA $7F001A, X
    STA $7F0024, X
    INC $05D8
    LDA $0BAA
    BNE loc_0BE2A7
    JMP $&code_0BE37F

  loc_0BE2A7:
    DEC 
    BNE loc_0BE2AD
    JMP $&code_0BE3DD

  loc_0BE2AD:
    DEC 
    BNE loc_0BE2B3
    JMP $&code_0BE319

  loc_0BE2B3:
    LDA $00
    CLC 
    ADC #$0010
    STA $34
    LDA $02
    SEC 
    SBC #$0008
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE30F-1
    BCC loc_0BE2CE
    JMP $&code_0BE478

  loc_0BE2CE:
    JSR $&code_0BF1E2
    BCC loc_0BE2D6
    JMP $&code_0BE4D8

  loc_0BE2D6:
    LDA $00
    CLC 
    ADC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    CMP #$D001
    ORA $20C2, X
    LDA $34
    CLC 
    ADC #$0028
    STA $34
    LDA $36
    CLC 
    ADC #$0008
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE30F-1
    BCC loc_0BE30F
    JMP $&code_0BE478

  loc_0BE30F:
    REP #$20
    PLX 
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [return]

  code_0BE319:
    LDA $00
    SEC 
    SBC #$0010
    STA $34
    LDA $02
    SEC 
    SBC #$0008
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE375-1
    BCC loc_0BE334
    JMP $&code_0BE478

  loc_0BE334:
    JSR $&code_0BF1E2
    BCC loc_0BE33C
    JMP $&code_0BE4D8

  loc_0BE33C:
    LDA $00
    SEC 
    SBC #$0018
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    CMP #$D001
    ORA $20C2, X
    LDA $34
    SEC 
    SBC #$0018
    STA $34
    LDA $36
    CLC 
    ADC #$0008
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE375-1
    BCC loc_0BE375
    JMP $&code_0BE478

  loc_0BE375:
    REP #$20
    PLX 
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [return]

  code_0BE37F:
    LDA $00
    STA $34
    LDA $02
    CLC 
    ADC #$0008
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE3D3-1
    BCC loc_0BE396
    JMP $&code_0BE478

  loc_0BE396:
    JSR $&code_0BF1E2
    BCC loc_0BE39E
    JMP $&code_0BE4D8

  loc_0BE39E:
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    CMP #$D001
    ORA $20C2, X
    LDA $34
    CLC 
    ADC #$0008
    STA $34
    LDA $36
    CLC 
    ADC #$0028
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE3D3-1
    BCC loc_0BE3D3
    JMP $&code_0BE478

  loc_0BE3D3:
    REP #$20
    PLX 
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [return]

  code_0BE3DD:
    LDA $00
    STA $34
    LDA $02
    SEC 
    SBC #$0018
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE435-1
    BCC loc_0BE3F4
    JMP $&code_0BE478

  loc_0BE3F4:
    JSR $&code_0BF1E2
    BCC loc_0BE3FC
    JMP $&code_0BE4D8

  loc_0BE3FC:
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0020
    STA $36
    JSL $@chunk_0A8000.code_0AF4B6
    LDA $7FA000, X
    CMP #$D001
    ORA $20C2, X
    LDA $34
    CLC 
    ADC #$0008
    STA $34
    LDA $36
    SEC 
    SBC #$0018
    STA $36
    JSR $&code_0BF183
    LDY #$&loc_0BE435-1
    BCC loc_0BE435
    JMP $&code_0BE478

  loc_0BE435:
    REP #$20
    PLX 
    COP [branch_if_tile_at] ( #00, #FF, #FC, &code_0BE809 )
    COP [branch_if_tile_at] ( #00, #FF, #F4, &code_0BE819 )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [branch_if_tile_at] ( #00, #FF, #FA, &code_0BE46C )
    COP [branch_if_tile_at] ( #00, #FF, #F8, &code_0BE472 )
    COP [sample_tile_at] ( #00, #FF )
    LDA $30
    CMP #$0004
    BEQ loc_0BE466
    COP [return]

  loc_0BE466:
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E53F )
    COP [return]
}

code_0BE46C {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E55F )
    COP [return]
}

code_0BE472 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E58A )
    COP [return]

  code_0BE478:
    PHY 
    TXA 
    TCD 
    LDA $7F0028, X
    BEQ loc_0BE4C4
    TAY 
    LDA $08
    BIT #$0100
    BNE loc_0BE498
    BIT #$0080
    BEQ loc_0BE4BE
    LDA $0C
    EOR #$0001
    CMP $0BAA
    BNE loc_0BE4C4

  loc_0BE498:
    PLA 
    LDA $06
    BIT #$2000
    BNE loc_0BE4B0
    LDA $0678
    CMP #$004D
    BEQ loc_0BE4B0
    LDA $0676
    CMP #$004C
    BEQ loc_0BE4C8

  loc_0BE4B0:
    PHK 
    PEA $&code_0BE4BF-1
    SEP #$20
    LDA $2A
    PHA 
    REP #$20
    DEY 
    PHY 
    RTL 

  loc_0BE4BE:
    PLA 
}

code_0BE4BF {
    PLX 
    TXA 
    TCD 
    COP [return]

  loc_0BE4C4:
    LDA $03, S
    TCD 
    RTS 

  loc_0BE4C8:
    LDA $7F2032, X
    TAY 
    BNE loc_0BE4B0
    PLX 
    TXA 
    TCD 
    COP [show_dialog_now] ( &chunk_018000.string_01DA73 )
    COP [return]

  code_0BE4D8:
    LDA #$0000
    TCD 
    STY $05EC
    LDX #$0000
    JSL $@chunk_0A8000.code_0AF4E5
    LDA $7EA000, X
    CMP #$FE
    BNE loc_0BE4F1
    JMP $&code_0BE570

  loc_0BE4F1:
    REP #$20
    PLX 
    TXA 
    TCD 
    LDA $0BAA
    CLC 
    ADC #$0008
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    PHX 
    LDX $05EC
    LDA $0005, X
    AND #$03FF
    BEQ loc_0BE519
    JSL $@chunk_008000.code_00DC12
    BCC loc_0BE558

  loc_0BE519:
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    JSL $@chunk_008000.code_00DC12
    BCS loc_0BE558
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    ORA #$8000
    JSL $@chunk_008000.code_00DC18
    LDA $0003, X
    STA $05EA
    BNE loc_0BE545
    JMP $&code_0BE60E

  loc_0BE545:
    BPL loc_0BE54A
    JMP $&code_0BE61A

  loc_0BE54A:
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCC loc_0BE556
    JMP $&code_0BE5F4

  loc_0BE556:
    BRA loc_0BE55D

  loc_0BE558:
    PLX 
    TXA 
    TCD 
    COP [return]

  loc_0BE55D:
    JSL $@chunk_08D15C.code_08EF28
    BCC loc_0BE566
    JMP $&code_0BE5F4

  loc_0BE566:
    LDY #$&chunk_018000.string_01D969
    JSL $@chunk_048000.code_049288
    JMP $&code_0BE63E

  code_0BE570:
    REP #$20
    TYX 
    LDA $0005, X
    AND #$03FF
    BEQ loc_0BE584
    JSL $@chunk_008000.code_00DC12
    BCS loc_0BE584
    JMP $&code_0BE632

  loc_0BE584:
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    JSL $@chunk_008000.code_00DC12
    BCS loc_0BE558
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    ORA #$8000
    JSL $@chunk_008000.code_00DC18
    LDA $0003, X
    STA $05EA
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS code_0BE5F4
    STZ $00
    LDY #$0000
    LDA #$00FF
    JSL $@chunk_0A8000.code_0AF5A4
    PLX 
    TXA 
    TCD 
    COP [queue_sfx_3] ( #0D )
    LDA $0BAA
    CLC 
    ADC #$000D
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    PHX 
    LDX $05EC
    LDA $0003, X
    STA $05EA
    BEQ code_0BE60E
    BMI code_0BE61A
    JSL $@chunk_08D15C.code_08EF28
    BCS code_0BE5F4
    LDY #$&chunk_018000.string_01D953
    JSL $@chunk_048000.code_049288
    BRA code_0BE63E

  code_0BE5F4:
    LDY #$&chunk_018000.string_01D9A9
    JSL $@chunk_048000.code_049288
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    JSL $@chunk_008000.code_00DC18
    PLX 
    TXA 
    TCD 
    COP [return]

  code_0BE60E:
    LDY #$&chunk_018000.string_01D981
    JSL $@chunk_048000.code_049288
    PLX 
    TXA 
    TCD 
    COP [return]

  code_0BE61A:
    REP #$20
    LDA $05EA
    AND #$7FFF
    STA $05EA
    JSL $@chunk_08D15C.code_08EE75
    LDY #$&chunk_018000.string_01D98B
    JSL $@chunk_048000.code_049288
    BRA code_0BE63E

  code_0BE632:
    LDY #$&chunk_018000.string_01D9BC
    JSL $@chunk_048000.code_049288
    PLX 
    TXA 
    TCD 
    COP [return]

  code_0BE63E:
    LDX $05EC
    LDA $0005, X
    BPL loc_0BE66A
    PLX 
    TXA 
    TCD 
    LDA #$0080
    STA $0594
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0BE661
    RTL 

  loc_0BE661:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    STZ $0594
    COP [return]

  loc_0BE66A:
    COP [queue_sfx_2] ( #16 )
    LDY #$&chunk_018000.string_01D9DB
    JSL $@chunk_048000.code_049288
    PLX 
    TXA 
    TCD 
    COP [return]
}

code_list_0BE679 [
  &code_0BE693   ;00
  &code_0BE6B0   ;01
  &code_0BE6BB   ;02
  &code_0BE6CC   ;03
  &code_0BE73E   ;04
  &code_0BE761   ;05
  &code_0BE784   ;06
  &code_0BE78B   ;07
  &code_0BE796   ;08
  &code_0BE7A1   ;09
  &code_0BE7B4   ;0A
  &code_0BE7BC   ;0B
  &code_0BE7D6   ;0C
]

code_0BE693 {
    COP [branch_if_tile_at] ( #00, #FF, #FD, &code_0BE7A1 )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #08 )
    COP [delay_frames] ( #$0020 )
    COP [set_tile_at] ( #00, #$FDFF )
    COP [queue_sfx_3] ( #10 )
    COP [return_main]
}

code_0BE6B0 {
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0010 )
    COP [return_main]
}

code_0BE6BB {
    COP [branch_if_tile_at] ( #00, #FF, #FD, &code_0BE7A1 )
    COP [set_tile_at] ( #00, #$FDFF )
    COP [queue_sfx_3] ( #10 )
    COP [return_main]
}

code_0BE6CC {
    LDA $05EA
    BEQ loc_0BE6DC
    BMI loc_0BE6DC
    LDA #$0001
    JSL $@chunk_08D15C.code_08EFC3
    BCS loc_0BE70F

  loc_0BE6DC:
    COP [queue_sfx_3] ( #0D )
    LDA $0C
    CLC 
    ADC #$000D
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    LDA $05EA
    BEQ loc_0BE718
    BMI loc_0BE721
    JSL $@chunk_08D15C.code_08EF28
    BCS loc_0BE70F
    COP [queue_sfx_2] ( #16 )
    LDY #$&chunk_018000.string_01D953
    JSL $@chunk_048000.code_049288
    LDY #$&chunk_018000.string_01D9DB
    JSL $@chunk_048000.code_049288
    COP [return_main]

  loc_0BE70F:
    LDY #$&chunk_018000.string_01D9A9
    JSL $@chunk_048000.code_049288
    COP [return_main]

  loc_0BE718:
    LDY #$&chunk_018000.string_01D981
    JSL $@chunk_048000.code_049288
    COP [return_main]

  loc_0BE721:
    AND #$7FFF
    STA $05EA
    JSL $@chunk_08D15C.code_08EE75
    COP [queue_sfx_2] ( #16 )
    LDY #$&chunk_018000.string_01D98B
    JSL $@chunk_048000.code_049288
    LDY #$&chunk_018000.string_01D9DB
    JSL $@chunk_048000.code_049288
    COP [return_main]
}

code_0BE73E {
    COP [spawn_render_head] ( @code_0BE7E3, #$0000 )
    COP [yield]
    COP [queue_sfx_2] ( #08 )
    LDA $05EE
    CMP #$0080
    BCS loc_0BE759
    LDY #$&chunk_018000.string_01D9DE
    JSL $@chunk_048000.code_049288

  loc_0BE759:
    COP [set_flag] ( #$000D )
    COP [yield]
    COP [return_main]
}

code_0BE761 {
    COP [spawn_render_head] ( @code_0BE7F6, #$0000 )
    COP [yield]
    COP [queue_sfx_2] ( #08 )
    LDA $05EE
    CMP #$0080
    BCS loc_0BE77C
    LDY #$&chunk_018000.string_01DA03
    JSL $@chunk_048000.code_049288

  loc_0BE77C:
    COP [set_flag] ( #$000D )
    COP [yield]
    COP [return_main]
}

code_0BE784 {
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    COP [return_main]
}

code_0BE78B {
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$000D )
    BRA code_0BE73E
}

code_0BE796 {
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$000D )
    BRA code_0BE761
}

code_0BE7A1 {
    LDA $0BAA
    CLC 
    ADC #$0008
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    COP [return_main]
}

code_0BE7B4 {
    COP [set_anim_spd] ( #16, #03 )
    COP [wait_anim_frames]
    COP [return_main]
}

code_0BE7BC {
    COP [queue_sfx_3] ( #0D )
    LDA $0BAA
    CLC 
    ADC #$000D
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    COP [set_flag] ( #$000D )
    COP [return_main]
}

code_0BE7D6 {
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #1D, #03 )
    COP [wait_anim_frames]
    COP [return_main]
}

code_0BE7E3 {
    LDA #$2000
    TSB $08
    COP [set_sprite_priority] ( #30 )
    COP [init_anim_spritemap] ( #0B, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}

code_0BE7F6 {
    LDA #$2000
    TSB $08
    COP [set_sprite_priority] ( #30 )
    COP [init_anim_spritemap] ( #0C, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}

code_0BE809 {
    LDA #$00A0
    TRB $0560
    COP [set_tile_at] ( #00, #$FDFF )
    COP [queue_sfx_3] ( #10 )
    COP [return]
}

code_0BE819 {
    LDA #$00A0
    TRB $0560
    LDA $0BB0
    BIT #$0004
    BEQ loc_0BE82E
    COP [spawn_render_head] ( @code_0BE830, #$2800 )

  loc_0BE82E:
    COP [return]
}

code_0BE830 {
    COP [queue_sfx_3] ( #22 )
    COP [set_bitmap_overlay] ( #00, #01 )
    COP [bitmap_render_wait]
    COP [set_tile_at] ( #00, #$F5FF )
    COP [set_bitmap_overlay] ( #02, #01 )
    COP [bitmap_render_wait]
    STZ $0553
    COP [destroy_self]
    RTL 
}

code_0BE84A {
    LDA $0BB0
    BIT #$0004
    BEQ loc_0BE859
    COP [spawn_render_head] ( @code_0BE85B, #$2800 )

  loc_0BE859:
    COP [return]
}

code_0BE85B {
    COP [queue_sfx_3] ( #22 )
    COP [set_bitmap_overlay] ( #01, #01 )
    COP [bitmap_render_wait]
    COP [destroy_self]
    RTL 

  code_0BE867:
    JMP $&actor_0BD8F4.code_0BD937
}

code_0BE86A {
    LDA $0ECE
    BNE code_0BE867
    LDA $05AE
    BNE code_0BE867
    LDA $0872
    BNE code_0BE867
    LDA $0676
    BEQ code_0BE867
    SEC 
    SBC #$0049
    BCC code_0BE867
    CMP #$0031
    BCS code_0BE867
    INC $05D8
    PHX 
    JSR $&code_0BF239
    LDA $0BAA
    BEQ loc_0BE8D4
    DEC 
    BNE loc_0BE89B
    JMP $&code_0BE8EB

  loc_0BE89B:
    DEC 
    BEQ loc_0BE8B9
    LDA $00
    CLC 
    ADC #$0010
    STA $34
    LDA $02
    SEC 
    SBC #$0008
    STA $36
    JSR $&code_0BF183
    BCC loc_0BE8B6
    JMP $&code_0BE902

  loc_0BE8B6:
    JMP $&code_0BE930

  loc_0BE8B9:
    LDA $00
    SEC 
    SBC #$0010
    STA $34
    LDA $02
    SEC 
    SBC #$0008
    STA $36
    JSR $&code_0BF183
    BCC loc_0BE8D1
    JMP $&code_0BE902

  loc_0BE8D1:
    JMP $&code_0BE930

  loc_0BE8D4:
    LDA $00
    STA $34
    LDA $02
    CLC 
    ADC #$0008
    STA $36
    JSR $&code_0BF183
    BCC loc_0BE8E8
    JMP $&code_0BE902

  loc_0BE8E8:
    JMP $&code_0BE930

  code_0BE8EB:
    LDA $00
    STA $34
    LDA $02
    SEC 
    SBC #$0018
    STA $36
    JSR $&code_0BF183
    BCC loc_0BE8FF
    JMP $&code_0BE902

  loc_0BE8FF:
    JMP $&code_0BE930

  code_0BE902:
    TXA 
    TCD 
    LDA $7F002C, X
    AND #$00FF
    BEQ loc_0BE920
    CMP $0676
    BNE loc_0BE920
    LDA $7F002C, X
    BMI loc_0BE926
    LDA $7F002A, X
    BPL loc_0BE920
    STA $28

  loc_0BE920:
    LDA $01, S
    TCD 
    JMP $&code_0BE930

  loc_0BE926:
    LDA $7F002A, X
    STA $7F1036, X
    BRA loc_0BE920

  code_0BE930:
    LDA $0560
    AND #$F0FF
    STA $056A
    LDA $0676
    SEC 
    SBC #$0049
    ASL 
    TAX 
    LDA $@code_list_0BE94A, X
    PLX 
    DEC 
    PHA 
    RTS 
}

code_list_0BE94A [
  &code_0BE9B9   ;00
  &code_0BE9C3   ;01
  &code_0BE9CD   ;02
  &code_0BE9B3   ;03
  &code_0BE9B3   ;04
  &code_0BE9B3   ;05
  &code_0BE9F5   ;06
  &code_0BE9B3   ;07
  &code_0BE9B3   ;08
  &code_0BE9B3   ;09
  &code_0BEA18   ;0A
  &code_0BEAD0   ;0B
  &code_0BEBC1   ;0C
  &code_0BE9B3   ;0D
  &code_0BE9B3   ;0E
  &code_0BE9B3   ;0F
  &code_0BE9B3   ;10
  &code_0BE9B3   ;11
  &code_0BE9B3   ;12
  &code_0BE9B3   ;13
  &code_0BE9B3   ;14
  &code_0BE9B3   ;15
  &code_0BE9B3   ;16
  &code_0BE9B3   ;17
  &code_0BE9B3   ;18
  &code_0BE9B3   ;19
  &code_0BE9AC   ;1A
  &code_0BE9AC   ;1B
  &code_0BE9AC   ;1C
  &code_0BE9AC   ;1D
  &code_0BE9AC   ;1E
  &code_0BE9AC   ;1F
  &code_0BE9AC   ;20
  &code_0BE9AC   ;21
  &code_0BE9AC   ;22
  &code_0BE9AC   ;23
  &code_0BE9AC   ;24
  &code_0BE9AC   ;25
  &code_0BE9AC   ;26
  &code_0BE9AC   ;27
  &code_0BE9B3   ;28
  &code_0BE9B3   ;29
  &code_0BE9B3   ;2A
  &code_0BEC05   ;2B
  &code_0BE9AC   ;2C
  &code_0BE9AC   ;2D
  &code_0BE9AC   ;2E
  &code_0BE9AC   ;2F
  &code_0BEC16   ;30
]

code_0BE9AC {
    COP [queue_sfx_2] ( #09 )
    COP [show_dialog_now] ( &chunk_018000.string_01D18B )
}

code_0BE9B3 {
    STZ $05D8

  code_0BE9B6:
    JMP $&actor_0BD8F4.code_0BD937
}

code_0BE9B9 {
    PHB 
    COP [gosub_far] ( @actor_0C8000.code_0C82CA )
    PLB 
    JMP $&code_0BE9B3
}

code_0BE9C3 {
    COP [queue_sfx_2] ( #13 )
    COP [delay_frames] ( #$0005 )
    JMP $&code_0BE9B3
}

code_0BE9CD {
    LDA $0C
    CMP #$0001
    BNE loc_0BE9DB
    COP [branch_if_tile_at] ( #00, #FF, #FA, &code_0BE9DE )

  loc_0BE9DB:
    JMP $&code_0BE9AC
}

code_0BE9DE {
    COP [queue_sfx_3] ( #17 )
    COP [set_anim_spd] ( #0C, #02 )
    COP [wait_anim_frames]
    COP [set_tile_at] ( #00, #$FBFF )
    COP [set_anim_spd] ( #0C, #03 )
    COP [wait_anim_frames]
    JMP $&code_0BE9B3
}

code_0BE9F5 {
    LDA $0C
    CMP #$0001
    BNE loc_0BEA03
    COP [branch_if_tile_at] ( #00, #FF, #F8, &code_0BEA06 )

  loc_0BEA03:
    JMP $&code_0BE9AC
}

code_0BEA06 {
    COP [set_tile_at] ( #00, #$F9FF )
    COP [queue_sfx_2] ( #10 )
    STZ $0676
    COP [show_dialog_now] ( &chunk_018000.string_01D1A8 )
    JMP $&code_0BE9B3
}

code_0BEA18 {
    LDA $05B0
    BIT #$0004
    BEQ loc_0BEA3D
    COP [branch_if_flag] ( #$8339, &actor_0BD8F4.code_0BD937 )
    COP [spawn_render_child_offset] ( @code_0BEA40, #$00A0, #$FF00 )
    LDA #$FFF0
    STA $056E
    LDA #$0000
    STA $0C
    JMP $&code_0BE9B6

  loc_0BEA3D:
    JMP $&code_0BE9AC
}

code_0BEA40 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_flag] ( #$832A )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_accel] ( #19, #1B, #1C )
    COP [wait_anim_done]
    COP [set_flag] ( #$8321 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_accel] ( #1B, #1D, #1E )
    COP [wait_anim_done]
    LDA $0608
    STA $05A6
    LDA #$0002
    STA $05B6
    LDA $060A
    STA $05BA
    LDA $060C
    STA $05BE
    LDA #$0000
    STA $05AC
    COP [destroy_self]
    RTL 
}

code_0BEA93 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_accel] ( #1B, #1B, #1C )
    COP [wait_anim_done]
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$032A )
    COP [set_flag] ( #$8339 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_accel] ( #19, #1D, #1E )
    COP [wait_anim_done]
    COP [set_flag] ( #$0339 )
    COP [destroy_self]
    RTL 
}

code_0BEAD0 {
    LDA $05B0
    BIT #$0002
    BEQ loc_0BEAF5
    COP [branch_if_flag] ( #$8339, &actor_0BD8F4.code_0BD937 )
    COP [spawn_render_child_offset] ( @code_0BEAF8, #$0000, #$FF00 )
    LDA #$FFF0
    STA $056E
    LDA #$0000
    STA $0C
    JMP $&code_0BE9B6

  loc_0BEAF5:
    JMP $&code_0BE9AC
}

code_0BEAF8 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_flag] ( #$832B )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_spd_vy] ( #1D, #07, #03 )
    COP [wait_anim_frames]
    COP [set_anim_vy] ( #1D, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #1D, #02, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8321 )
    COP [set_anim_spd] ( #1E, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vy] ( #1F, #12 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_spd_vy] ( #1F, #08, #04 )
    COP [wait_anim_frames]
    LDA $0608
    STA $05A6
    LDA #$0002
    STA $05B6
    LDA $060A
    STA $05BA
    LDA $060C
    STA $05BE
    LDA #$0000
    STA $05AC
    COP [destroy_self]
    RTL 
}

code_0BEB64 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_palette] ( #00 )
    COP [set_sprite_priority] ( #30 )
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_spd_vy] ( #1F, #07, #03 )
    COP [wait_anim_frames]
    COP [set_anim_vy] ( #1F, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #1F, #02, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$032B )
    COP [set_flag] ( #$8339 )
    COP [set_anim_spd] ( #1C, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vy] ( #1D, #12 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #1B )
    COP [set_anim_spd_vy] ( #1D, #08, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #1D, #08, #08 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0339 )
    COP [destroy_self]
    RTL 
}

code_0BEBC1 {
    LDA $05B0
    BIT #$0020
    BEQ loc_0BEC02
    LDA $0608
    CMP #$0003
    BNE loc_0BEBD9
    COP [set_flag] ( #$8321 )
    COP [set_flag] ( #$832B )

  loc_0BEBD9:
    LDA $0608
    BEQ loc_0BEC02
    STA $05A6
    LDA #$0000
    STA $05B6
    LDA $060A
    STA $05BA
    LDA $060C
    STA $05BE
    LDA #$0008
    STA $05AC
    COP [queue_sfx_3] ( #26 )
    STZ $0676
    COP [mark_resume]
    RTL 

  loc_0BEC02:
    JMP $&code_0BE9AC
}

code_0BEC05 {
    LDA #$0258
    STA $097A
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    STZ $0676
    JMP $&code_0BE9B3
}

code_0BEC16 {
    COP [sample_tile_at] ( #00, #00 )
    LDA $30
    CMP #$000B
    BEQ loc_0BEC57
    CMP #$0002
    BEQ loc_0BEC57
    CMP #$0007
    BEQ loc_0BEC57
    CMP #$0006
    BEQ loc_0BEC57
    COP [set_anim] ( #24 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #25, #08 )
    COP [wait_anim_frames]
    LDA $05B0
    BIT #$0040
    BEQ loc_0BEC57
    COP [branch_if_flag] ( #$800F, &code_0BEC50 )
    COP [set_flag] ( #$800F )
    JMP $&code_0BE9B3
}

code_0BEC50 {
    COP [set_flag] ( #$000F )
    JMP $&code_0BE9B3

  loc_0BEC57:
    JMP $&code_0BE9AC
}

code_0BEC5A {
    PHX 
    LDA #$0324
    JSL $@chunk_008000.code_00DC18
    LDA #$8325
    JSL $@chunk_008000.code_00DC18
    LDA #$832A
    JSL $@chunk_008000.code_00DC12
    BCC loc_0BEC75
    JMP $&code_0BED72

  loc_0BEC75:
    LDA #$832B
    JSL $@chunk_008000.code_00DC12
    BCC loc_0BEC81
    JMP $&code_0BED90

  loc_0BEC81:
    LDA $0678
    BNE loc_0BEC90
    LDA $0676
    BEQ code_0BEC9F
    CMP #$0051
    BCS code_0BEC9F

  loc_0BEC90:
    SEC 
    SBC #$0049
    BCC code_0BEC9F
    ASL 
    TAX 
    LDA $@code_list_0BECFC, X
    DEC 
    PHA 
    RTS 
}

code_0BEC9F {
    LDX $0EEE
    LDA #$0004
    STA $7F101C, X
    LDA #$&spritemap_0E8000
    STA $7F0000, X
    LDA #$*spritemap_0E8000
    STA $7F0002, X

  code_0BECB7:
    PHD 
    TXA 
    TCD 
    STZ $10
    JSL $@chunk_048000.code_04FC71
    STZ $0E
    JSL $@chunk_048000.code_04FCE6
    PLD 
    PLX 
    LDA #$0009
    STA $0BAE
    STA $7F101A, X
    JSL $@chunk_048000.code_04F999
    LDA $0B72
    BIT #$0080
    BEQ loc_0BECDF
    RTL 

  loc_0BECDF:
    LDA $0676
    CMP #$004E
    BNE loc_0BECE8
    RTL 

  loc_0BECE8:
    LDA $05A8
    CMP #$0159
    BEQ loc_0BECF1
    RTL 

  loc_0BECF1:
    SEP #$20
    LDA $0596
    STA $05A0
    REP #$20
    RTL 
}

code_list_0BECFC [
  &code_0BEC9F   ;00
  &code_0BEC9F   ;01
  &code_0BEC9F   ;02
  &code_0BED0C   ;03
  &code_0BED27   ;04
  &code_0BED42   ;05
  &code_0BEC9F   ;06
  &code_0BED61   ;07
]

code_0BED0C {
    LDX $0EEE
    LDA #$0005
    STA $7F101C, X
    LDA #$&spritemap_0EA000
    STA $7F0000, X
    LDA #$*spritemap_0EA000
    STA $7F0002, X
    JMP $&code_0BECB7
}

code_0BED27 {
    LDX $0EEE
    LDA #$0006
    STA $7F101C, X
    LDA #$&spritemap_0EC000
    STA $7F0000, X
    LDA #$*spritemap_0EC000
    STA $7F0002, X
    JMP $&code_0BECB7
}

code_0BED42 {
    LDA $0B72
    BIT #$0080
    BNE loc_0BED5E
    LDA $05A8
    CMP #$0159
    BNE loc_0BED5E
    SEP #$20
    LDA $0596
    ORA #$03
    STA $05A0
    REP #$20

  loc_0BED5E:
    JMP $&code_0BEC9F
}

code_0BED61 {
    LDA #$8324
    JSL $@chunk_008000.code_00DC18
    LDA #$0325
    JSL $@chunk_008000.code_00DC18
    JMP $&code_0BEC9F

  code_0BED72:
    LDA $05B0
    BIT #$0004
    BNE loc_0BED7D
    JMP $&code_0BEC9F

  loc_0BED7D:
    PHD 
    LDA $0EEE
    TAX 
    TCD 
    COP [spawn_actor_child_offset] ( @code_0BEA93, #$00A0, #$FF00 )
    PLD 
    JMP $&code_0BEC9F

  code_0BED90:
    LDA $05B0
    BIT #$0002
    BNE loc_0BED9B
    JMP $&code_0BEC9F

  loc_0BED9B:
    PHD 
    LDA $0EEE
    TAX 
    TCD 
    COP [spawn_actor_child_offset] ( @code_0BEB64, #$0000, #$FF00 )
    PLD 
    JMP $&code_0BEC9F
}

code_0BEDAE {
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_priority] ( #30 )
    LDA #$0030
    TSB $06
    COP [face_right]

  code_0BEDBE:
    COP [mark_resume]
    PHX 
    LDA $7F0022, X
    TAX 
    LDA $0006, X
    BIT #$0080
    BNE loc_0BEDEC
    LDY $0004, X
    LDA $0A10, Y
    AND #$0003
    STA $06EE, Y
    LDA $0A10, Y
    BIT #$0040
    BNE loc_0BEE35
    BIT #$0003
    BNE loc_0BEE16
    LDA $06E8, Y
    BNE loc_0BEDF8

  loc_0BEDEC:
    PLX 
    RTL 
}

code_0BEDEE {
    LDA #$0000
    STA $06EE, Y
    PLX 
    COP [destroy_self]
    RTL 

  loc_0BEDF8:
    STX $30
    PLX 
    COP [spawn_render_child] ( @code_0BEE9F )
    LDA $30
    STA $0022, Y
    LDA #$2000
    TRB $06
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    LDA #$2000
    TSB $06
    BRA code_0BEDBE

  loc_0BEE16:
    STX $30
    PLX 
    COP [spawn_render_child] ( @code_0BEE9F )
    LDA $30
    STA $0022, Y
    LDA #$2000
    TRB $06
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    LDA #$2000
    TSB $06
    JMP $&code_0BEDBE

  loc_0BEE35:
    STX $30
    PLX 
    COP [spawn_render_child] ( @code_0BEE9F )
    LDA $30
    STA $0022, Y
    LDA #$2000
    TRB $06
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    LDA #$2000
    TSB $06
    JMP $&code_0BEDBE
}

code_0BEE54 {
    COP [load_spritemap] ( @spritemap_128000, #00 )
    LDA #$0030
    TSB $06

  loc_0BEE5F:
    COP [mark_resume]
    PHX 
    LDX $0EEE
    LDY $0004, X
    LDA $0006, X
    BIT #$0080
    BNE loc_0BEE7A
    LDA $0A10, Y
    BIT #$0010
    BNE loc_0BEE7E
    PLX 
    RTL 

  loc_0BEE7A:
    PLX 
    COP [destroy_self]
    RTL 

  loc_0BEE7E:
    STX $30
    PLX 
    COP [spawn_render_child] ( @code_0BEE9F )
    LDA $30
    STA $0022, Y
    COP [queue_sfx_3] ( #06 )
    LDA #$2000
    TRB $06
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    LDA #$2000
    TSB $06
    BRA loc_0BEE5F
}

code_0BEE9F {
    COP [repeat_begin] ( #$0010 )
    PHX 
    LDA $0022, X
    TAX 
    LDA $0000, X
    STA $34
    LDA $0002, X
    STA $36
    PLX 
    PHX 
    LDA $7F0022, X
    TAX 
    LDA $34
    STA $0000, X
    LDA $36
    STA $0002, X
    PLX 
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}

code_0BEEC9 {
    LDY #$000A
    LDA $0BB6
    CMP $09CA
    BNE loc_0BEEDD
    LDA $0BB8
    CMP $09D6
    BNE loc_0BEEDD
    RTL 

  loc_0BEEDD:
    LDA $09C8, Y
    STA $09CA, Y
    LDA $09D4, Y
    STA $09D6, Y
    DEY 
    DEY 
    BNE loc_0BEEDD
    LDA $0BB6
    STA $09CA
    LDA $0BB8
    STA $09D6
    RTL 
}

code_0BEEFA {
    COP [yield]
    LDA $0A10
    BIT #$0020
    BNE loc_0BEF05
    RTL 

  loc_0BEF05:
    COP [queue_sfx_3] ( #11 )
    COP [delay_frames] ( #$0010 )
    BRA code_0BEEFA
}

code_0BEF0E {
    COP [mark_resume]
    LDA $0678
    CMP #$004D
    BEQ loc_0BEF20
    LDA $0676
    CMP #$004C
    BEQ loc_0BEF27

  loc_0BEF20:
    LDA #$0708
    STA $097C
    RTL 

  loc_0BEF27:
    DEC $097C
    LDA $097C
    CMP #$00B5
    BCC loc_0BEF33
    RTL 

  loc_0BEF33:
    LDA #$00B4
    STA $097C
    COP [mark_resume]
    PHX 
    LDX $0EEE
    LDA $7F000C, X
    CMP #$000C
    BCC loc_0BEF4A
    PLX 
    RTL 

  loc_0BEF4A:
    PLX 
    COP [spawn_actor_head] ( @code_0BEF83, #$2800 )
    COP [repeat_begin] ( #$005A )
    LDY $0EEE
    LDA $0006, Y
    ORA #$2000
    STA $0006, Y
    LDA $0676
    CMP #$004C
    BNE loc_0BEF73
    COP [yield]
    COP [repeat_yield]
    STZ $0676
    BRA loc_0BEF7D

  loc_0BEF73:
    LDA #$004C
    STA $05EA
    JSL $@chunk_08D15C.code_08EF7C

  loc_0BEF7D:
    COP [set_resume] ( @code_0BEF0E )
    RTL 
}

code_0BEF83 {
    COP [repeat_begin] ( #$00B4 )
    LDA $0676
    CMP #$004C
    BNE loc_0BEFB7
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
    DEC $097C
    COP [repeat_yield]

  loc_0BEFB7:
    COP [destroy_self]
    RTL 
}

code_0BEFBA {
    STZ $05DA
    LDA $05DE
    BEQ loc_0BEFE6
    STZ $05DE
    INC $05DA
    COP [spawn_actor_head] ( @code_0BEFE9, #$2800 )
    COP [repeat_begin] ( #$001E )
    LDY $0EEE
    LDA $0006, Y
    ORA #$2000
    STA $0006, Y
    COP [yield]
    COP [repeat_yield]
    STZ $05DA

  loc_0BEFE6:
    COP [destroy_self]
    RTL 
}

code_0BEFE9 {
    COP [repeat_begin] ( #$003C )
    LDY $0EEE
    LDA $0006, Y
    AND #$DFFF
    STA $0006, Y
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}
---------------------------------------------

code_0BF123 {
    COP [yield]
    COP [gate_flag] ( #$8000 )
    LDA $0ECE
    BNE code_0BF123
    LDA $0ED0
    BNE code_0BF123
    LDY $0EEE
    LDA $0002, Y
    SEC 
    SBC $0816
    CMP #$0050
    BCC loc_0BF149
    COP [show_dialog_far] ( ^chunk_08D15C.string_08DAD1, &chunk_08D15C.string_08DAD1 )
    BRA loc_0BF14E

  loc_0BF149:
    COP [show_dialog_far] ( ^chunk_08D15C.string_08DAE3, &chunk_08D15C.string_08DAE3 )

  loc_0BF14E:
    LDA $0006, X
    AND #$F7FF
    STA $0006, X
    COP [yield]
    LDA $0560
    BIT #$8F80
    BNE loc_0BF162
    RTL 

  loc_0BF162:
    PHX 
    LDX $0EEE
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    STZ $05B2
    LDA $0006, X
    AND #$F7FF
    STA $0006, X
    PLX 
    COP [destroy_self]
    RTL 
}

code_0BF183 {
    LDA $0EF4
    BEQ loc_0BF1D8

  loc_0BF188:
    TAX 
    LDA $0006, X
    BIT #$0100
    BEQ loc_0BF1D3
    LDA $7F000E, X
    CLC 
    ADC $0000, X
    STA $0014
    LDA $7F0010, X
    CLC 
    ADC $0002, X
    STA $0018
    LDA $7F0012, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0016
    LDA $7F0014, X
    ASL 
    ASL 
    ASL 
    ASL 
    STA $001A
    LDA $34
    SEC 
    SBC $0014
    CMP $0016
    BCS loc_0BF1D3
    LDA $36
    SEC 
    SBC $0018
    CMP $001A
    BCC loc_0BF1DA

  loc_0BF1D3:
    LDA $0026, X
    BNE loc_0BF188

  loc_0BF1D8:
    CLC 
    RTS 

  loc_0BF1DA:
    LDA #$00A0
    TRB $0560
    SEC 
    RTS 
}

code_0BF1E2 {
    LDA $34
    SEC 
    SBC #$0008
    STA $0014
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0016
    LDA $36
    SEC 
    SBC #$0008
    STA $0018
    LSR 
    LSR 
    LSR 
    LSR 
    STA $001A
    SEP #$20
    LDY $05AA
    LDX $&chunk_018000.unk28_list_01B6EB, Y

  loc_0BF20A:
    LDA $0000, X
    CMP #$FF
    BEQ loc_0BF22A
    CMP $0016
    BNE loc_0BF21E
    LDA $0001, X
    CMP $001A
    BEQ loc_0BF22E

  loc_0BF21E:
    REP #$20
    TXA 
    CLC 
    ADC #$0007
    TAX 
    SEP #$20
    BRA loc_0BF20A

  loc_0BF22A:
    REP #$20
    CLC 
    RTS 

  loc_0BF22E:
    REP #$20
    LDA #$00A0
    TRB $0560
    TXY 
    SEC 
    RTS 
}

code_0BF239 {
    PHX 
    LDA $0EF4
    BEQ loc_0BF260

  loc_0BF23F:
    TAX 
    LDA $7F002C, X
    AND #$00FF
    BEQ loc_0BF25B
    CMP $0676
    BNE loc_0BF25B
    LDA $7F002A, X
    BMI loc_0BF25B
    ORA #$8000
    JSL $@chunk_008000.code_00DC18

  loc_0BF25B:
    LDA $0026, X
    BNE loc_0BF23F

  loc_0BF260:
    PLX 
    RTS 
}

code_0BF262 {
    PHP 
    LDY $05AA
    LDX $&chunk_018000.unk28_list_01B6EB, Y

  loc_0BF269:
    LDA $0000, X
    CMP #$FF
    BEQ loc_0BF2BF
    REP #$20
    LDA $0002, X
    AND #$00FF
    CLC 
    ADC #$0500
    JSL $@chunk_008000.code_00DC12
    BCC loc_0BF2B3
    PHX 
    LDA $0000, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $14
    LDA $0001, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $18
    LDX #$0000
    JSL $@chunk_0A8000.code_0AF4E5
    SEP #$20
    LDA $7EA000, X
    CMP #$FE
    BNE loc_0BF2B2
    LDA #$FF
    STA $7EA000, X

  loc_0BF2B2:
    PLX 

  loc_0BF2B3:
    REP #$20
    TXA 
    CLC 
    ADC #$0007
    TAX 
    SEP #$20
    BRA loc_0BF269

  loc_0BF2BF:
    PLP 
    RTL 
}

code_0BF2C1 {
    PHB 
    SEP #$20
    LDA #$83
    PHA 
    PLB 
    REP #$20
    LDA $7F0006, X
    AND #$00FF
    DEC 
    ASL 
    PHA 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    LDA $&chunk_038000.unk16_03F591, Y
    STA $7F1000, X
    STA $7F1002, X
    LDA $&chunk_038000.unk16_03F591+2, Y
    STA $7F2000, X
    LDA $&chunk_038000.unk16_03F591+4, Y
    AND #$00FF
    STA $7F100A, X
    LDA $&chunk_038000.unk16_03F591+6, Y
    STA $7F100E, X
    LDA $&chunk_038000.unk16_03F591+8, Y
    STA $7F1014, X
    LDA $&chunk_038000.unk16_03F591+A, Y
    STA $7F1010, X
    LDA $&chunk_038000.unk16_03F591+C, Y
    STA $7F1016, X
    LDA $&chunk_038000.unk16_03F591+E, Y
    AND #$00F8
    XBA 
    PHA 
    LDA $&chunk_038000.unk16_03F591+E, Y
    AND #$0307
    ORA $01, S
    STA $7F1022, X
    PLA 
    LDA $&chunk_038000.unk16_03F591+10, Y
    AND #$00F8
    XBA 
    PHA 
    LDA $&chunk_038000.unk16_03F591+10, Y
    AND #$0307
    ORA $01, S
    STA $7F1024, X
    PLA 
    LDA $&chunk_038000.unk16_03F591+5, Y
    AND #$00FF
    STA $7F1020, X
    LDA #$0000
    STA $7F1012, X
    STA $7F1018, X
    PLB 
    RTL 
}

code_0BF355 {
    PHY 
    LDA $0688, Y
    STA $7F1000, X
    LDA $068E, Y
    STA $7F1002, X
    LDA $0694, Y
    STA $7F1004, X
    STA $7F100E, X
    STA $7F1010, X
    STA $7F1012, X
    LDA $069A, Y
    STA $7F100A, X
    LDA $06A0, Y
    STA $7F1020, X
    LDA #$0000
    STA $7F101E, X
    STA $7F100C, X
    PLY 
    LDA $06C4, Y
    JSR $&code_0BF46C
    CLC 
    ADC $7F100E, X
    STA $7F100E, X
    LDA $0004
    STA $7F1014, X
    LDA $0002
    BEQ loc_0BF3B5
    LDA $0A10, Y
    ORA #$0080
    STA $0A10, Y

  loc_0BF3B5:
    LDA $06CA, Y
    JSR $&code_0BF46C
    CLC 
    ADC $7F1010, X
    STA $7F1010, X
    LDA $0004
    STA $7F1016, X
    LDA $0002
    BEQ loc_0BF3D9
    LDA $0A10, Y
    ORA #$0080
    STA $0A10, Y

  loc_0BF3D9:
    LDA $06D6, Y
    SEC 
    SBC #$002D
    STA $7F101C, X
    LDA $06D6, Y
    JSR $&code_0BF46C
    LDA $06D0, Y
    JSR $&code_0BF46C
    LDA $06D0, Y
    AND #$00FF
    CMP #$0027
    LDA $0000
    BEQ loc_0BF426
    BCS loc_0BF412
    CLC 
    ADC $7F1012, X
    STA $7F1012, X
    LDA $0004
    STA $7F1018, X
    BRA loc_0BF426

  loc_0BF412:
    PHA 
    CLC 
    ADC $7F100E, X
    STA $7F100E, X
    PLA 
    CLC 
    ADC $7F1010, X
    STA $7F1010, X

  loc_0BF426:
    LDA $&chunk_018000.word_01CC89, Y
    BIT $060E
    BNE loc_0BF434
    LDA #$0001
    STA $06E8, Y

  loc_0BF434:
    PHX 
    LDX #$0000
    LDA $06A6, Y

  loc_0BF43B:
    CMP #$0018
    BCC loc_0BF447
    SEC 
    SBC #$0018
    INX 
    BRA loc_0BF43B

  loc_0BF447:
    STA $0000
    TXA 
    STA $0002
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0002
    STA $0002
    LDA #$0030
    SEC 
    SBC $0002
    PLX 
    STA $7F102A, X
    LDA $0000
    STA $7F102C, X
    RTL 
}

code_0BF46C {
    PHY 
    PHX 
    PHA 
    AND #$00FF
    ASL 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    TAX 
    PLA 
    PLA 
    XBA 
    AND #$00FF
    DEC 
    TAY 
    STZ $0000
    STZ $0002
    LDA $@chunk_08D15C.unk33_08D2EC, X
    BEQ loc_0BF4CB
    BMI loc_0BF4B8
    STA $0000
    LDA $@chunk_08D15C.unk33_08D2EC+2, X
    STA $0004
    LDA $@chunk_08D15C.unk33_08D2EC+4, X
    BMI loc_0BF4B2
    TAX 

  loc_0BF4A0:
    LDA $@chunk_08D15C.unk33_08D2EC, X
    AND #$00FF
    CLC 
    ADC $0000
    STA $0000
    INX 
    DEY 
    BPL loc_0BF4A0

  loc_0BF4B2:
    LDA $0000
    PLX 
    PLY 
    RTS 

  loc_0BF4B8:
    AND #$00FF
    STA $0002
    TXY 
    PLX 
    CLC 
    ADC $7F100A, X
    STA $7F100A, X
    PHX 
    TYX 

  loc_0BF4CB:
    LDA $@chunk_08D15C.unk33_08D2EC+4, X
    BIT #$00FF
    BNE loc_0BF4F6
    PHA 
    LDA $@chunk_08D15C.unk33_08D2EC+2, X
    AND #$00FF
    STA $0004
    PLA 
    PLX 
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $7F1020, X
    STA $7F1020, X
    LDA #$0000
    PLY 
    RTS 

  loc_0BF4F6:
    PHA 
    LDA $@chunk_08D15C.unk33_08D2EC+2, X
    AND #$00FF
    STA $0004
    PLA 
    PLX 
    PHA 
    AND #$00FF
    STA $7F101E, X
    LDA $0004
    STA $7F101A, X
    PLA 
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $7F1020, X
    STA $7F1020, X
    LDA #$0000
    PLY 
    RTS 
}

code_0BF529 {
    PHA 
    LDA #$0000
    STA $7F1004, X
    STA $7F100E, X
    STA $7F1010, X
    STA $7F1012, X
    STA $7F100A, X
    STA $7F1020, X
    STA $7F101E, X
    STA $7F100C, X
    PLA 
    JSR $&code_0BF46C
    AND #$01FF
    JSL $@chunk_048000.code_048154
    STA $7F100E, X
    LDA $7F100A, X
    JSL $@chunk_048000.code_048154
    STA $7F100A, X
    RTL 
}

code_0BF569 {
    LDA #$0101
    STA $06C6, Y
    LDA #$0118
    STA $06CC, Y
    LDA #$011E
    STA $06D2, Y
    LDA #$002D
    STA $06D8, Y
    LDA #$0000
    STA $06EA, Y
    STA $06F0, Y
    STA $0696, Y
    STA $069C, Y
    STA $06A2, Y
    STA $06A8, Y
    LDA $@chunk_018000.word_01CBC1+2
    STA $068A, Y
    STA $0690, Y
    INY 
    INY 
    LDA $&chunk_018000.word_01CC89, Y
    TSB $060E
    XBA 
    TSB $060E
    JSL $@chunk_08D15C.code_08E9B4
    JSL $@code_0BF355
    JSL $@code_0BF5E1
    JSL $@code_0BF65C
    PHB 
    PHX 
    PHY 
    TYA 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$&palette_030FFF+18
    TAX 
    TYA 
    DEC 
    DEC 
    PHA 
    ASL 
    CLC 
    ADC $01, S
    CLC 
    ADC #$06F6
    TAY 
    LDA #$0005
    MVN #$00, #$^palette_030FFF
    PLA 
    PLY 
    PLX 
    PLB 
    RTL 
}

code_0BF5E1 {
    PHP 
    LDA $7F100E, X
    AND #$00FF
    JSL $@chunk_048000.code_048154
    STA $0B1A, Y
    LDA $7F1010, X
    AND #$00FF
    JSL $@chunk_048000.code_048154
    STA $0B20, Y
    LDA $7F1012, X
    AND #$00FF
    JSL $@chunk_048000.code_048154
    STA $0B26, Y
    LDA $7F100A, X
    JSL $@chunk_048000.code_048154
    STA $0B2C, Y
    LDA $7F1020, X
    JSL $@chunk_048000.code_048154
    STA $0B32, Y
    LDA $7F101E, X
    JSL $@chunk_048000.code_048154
    STA $0B38, Y
    PLP 
    RTL 
}

code_0BF62F {
    PHP 
    LDA $7F1014, X
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0B5C, Y
    LDA $7F1016, X
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0B62, Y
    LDA $7F1018, X
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0B68, Y
    PLP 
    RTL 
}

code_0BF65C {
    PHX 
    LDX $0688, Y
    LDA $&chunk_018000.word_01CC89, Y
    BIT $060E
    BNE loc_0BF66B
    LDX #$0000

  loc_0BF66B:
    TXA 
    JSL $@chunk_048000.code_048154
    STA $0B14, Y
    LDA $068E, Y
    JSL $@chunk_048000.code_048154
    STA $0B3E, Y
    LDA $0694, Y
    JSL $@chunk_048000.code_048154
    STA $0B44, Y
    LDA $069A, Y
    JSL $@chunk_048000.code_048154
    STA $0B4A, Y
    LDA $06A0, Y
    JSL $@chunk_048000.code_048154
    STA $0B50, Y
    LDA $06A6, Y
    JSL $@chunk_048000.code_048154
    STA $0B56, Y
    PLX 
    RTL 
}

code_0BF6A7 {
    LDA $0686
    JSL $@chunk_048000.code_048154
    STA $0B14
    RTL 
}

code_0BF6B2 {
    PHP 
    PHX 
    LDA $0561
    AND #$000F
    ASL 
    ASL 
    TAX 
    LDA $@unk32_0BF714, X
    CLC 
    ADC $080A
    SEC 
    SBC $0860
    BPL loc_0BF6D0
    LDA #$0000
    BRA loc_0BF6E0

  loc_0BF6D0:
    CLC 
    ADC #$0100
    CMP $0864
    BCC loc_0BF6DC
    LDA $0864

  loc_0BF6DC:
    SEC 
    SBC #$0100

  loc_0BF6E0:
    CLC 
    ADC $0860
    STA $080A
    LDA $@unk32_0BF714+2, X
    CLC 
    ADC $080E
    SEC 
    SBC $0862
    BPL loc_0BF6FA
    LDA #$0000
    BRA loc_0BF70A

  loc_0BF6FA:
    CLC 
    ADC $085A
    CMP $0866
    BCC loc_0BF706
    LDA $0866

  loc_0BF706:
    SEC 
    SBC $085A

  loc_0BF70A:
    CLC 
    ADC $0862
    STA $080E
    PLX 
    PLP 
    RTS 
}

unk32_0BF714 [
  unk32 < #$0000, #$0000 >   ;00
  unk32 < #$0002, #$0000 >   ;01
  unk32 < #$FFFE, #$0000 >   ;02
  unk32 < #$0000, #$0000 >   ;03
  unk32 < #$0000, #$0002 >   ;04
  unk32 < #$0002, #$0002 >   ;05
  unk32 < #$FFFE, #$0002 >   ;06
  unk32 < #$0000, #$0002 >   ;07
  unk32 < #$0000, #$FFFE >   ;08
  unk32 < #$0002, #$FFFE >   ;09
  unk32 < #$FFFE, #$FFFE >   ;0A
  unk32 < #$0000, #$FFFE >   ;0B
  unk32 < #$0000, #$0000 >   ;0C
  unk32 < #$0002, #$0000 >   ;0D
  unk32 < #$FFFE, #$0000 >   ;0E
  unk32 < #$0000, #$0000 >   ;0F
]
---------------------------------------------

code_0BFB43 {
    PHP 
    PHB 
    REP #$30
    PHA 
    PHX 
    PHY 
    PHD 
    CLD 
    LDA #$0000
    TCD 
    SEP #$20
    LDA #$81
    PHA 
    PLB 
    STZ $HDMAEN
    JSL $@chunk_048000.code_048217
    JSL $@chunk_048000.code_048279
    JSL $@chunk_048000.code_04831B
    JSL $@chunk_048000.code_048352
    JSL $@chunk_048000.code_049E53
    JSL $@code_0BFC78
    JSL $@code_0BFCCE
    JSL $@chunk_048000.code_0483B5
    JSR $&code_0BFC5B
    JSR $&code_0BFBD0
    LDA $66
    BEQ loc_0BFB86
    JSR $&code_0BFD22

  loc_0BFB86:
    LDA $66
    STA $HDMAEN

  loc_0BFB8B:
    LDA $HVBJOY
    ROR 
    BCS loc_0BFB8B
    REP #$20
    LDA $JOY1L
    STA $0566
    LDA $JOY2L
    STA $0568
    LDA $0876
    BEQ loc_0BFBAC
    BMI loc_0BFBBD
    JSL $@chunk_008000.code_0080F8
    BRA loc_0BFBBD

  loc_0BFBAC:
    LDA $30
    LSR 
    LDA #$0000
    BCS loc_0BFBBA
    LDA $0878
    STZ $0878

  loc_0BFBBA:
    STA $APUIO2

  loc_0BFBBD:
    INC $30
    INC $32
    PLD 
    PLY 
    PLX 
    PLA 
    PLB 
    PLP 
    RTI 
}

code_0BFBC8 {
    RTI 
}

code_0BFBC9 {
    NOP 
    NOP 
    STA $@FF8000
    RTI 
}

code_0BFBD0 {
    LDA $05A0
    BNE loc_0BFBD6
    RTS 

  loc_0BFBD6:
    LDA $085E
    BPL loc_0BFC33
    LDA $05A0
    LSR 
    AND #$01
    PHA 
    PHP 
    LDA $05A0
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $TM
    STA $TMW
    STZ $05A0
    LDA $05A1
    LSR 
    AND #$01
    STA $01, S
    PHP 
    LDA $05A1
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $TS
    STA $TSW
    LDA $05A2
    LSR 
    AND #$01
    STA $01, S
    PHP 
    LDA $05A2
    LSR 
    LSR 
    PLP 
    ROL 
    ASL 
    ORA $01, S
    STA $CGADSUB
    LDA $05A3
    STA $BG2SC
    LDA $05A4
    STA $BG1SC
    PLA 
    RTS 

  loc_0BFC33:
    LDA $05A0
    STA $TM
    STA $TMW
    STZ $05A0
    LDA $05A1
    STA $TS
    STA $TSW
    LDA $05A2
    STA $CGADSUB
    LDA $05A3
    STA $BG1SC
    LDA $05A4
    STA $BG2SC
    RTS 
}

code_0BFC5B {
    REP #$20
    TSX 
    LDA #$089B
    TCS 

  loc_0BFC62:
    PLA 
    BEQ loc_0BFC6E
    STA $VMADDL
    PLA 
    STA $VMDATAL
    BRA loc_0BFC62

  loc_0BFC6E:
    TXS 
    STZ $089C
    STZ $095E
    SEP #$20
    RTS 
}

code_0BFC78 {
    LDA $095E
    BEQ loc_0BFC7E
    RTL 

  loc_0BFC7E:
    LDA #$10
    BIT $0EE2
    BNE loc_0BFC86
    RTL 

  loc_0BFC86:
    TRB $0EE2
    LDA #$09
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDX #$0000
    STX $A1T0L
    LDA #$00
    STA $A1B0
    PEI ($0C)
    PEI ($00)
    LDX #$FFFF
    STX $00
    LDA $0E42
    STA $0C
    LDY #$0000

  loc_0BFCAF:
    LDX $0E4E, Y
    STX $VMADDL
    LDA #$20
    STA $DAS0L
    LDA #$01
    STA $MDMAEN
    INY 
    INY 
    INY 
    INY 
    DEC $0C
    BNE loc_0BFCAF
    PLX 
    STX $00
    PLX 
    STX $0C
    RTL 
}

code_0BFCCE {
    LDA #$08
    BIT $0EE2
    BNE loc_0BFCD6
    RTL 

  loc_0BFCD6:
    TRB $0EE2
    LDA #$01
    STA $DMAP0
    LDA #$18
    STA $BBAD0
    LDA #$^rawbitmap_080000
    STA $A1B0
    REP #$20
    LDX #$0000

  loc_0BFCED:
    LDA $7FF800, X
    BEQ loc_0BFD12
    INX 
    INX 
    STA $VMADDL
    LDA $7FF800, X
    INX 
    INX 
    STA $A1T0L
    LDA #$0010
    STA $DAS0L
    SEP #$20
    LDA #$01
    STA $MDMAEN
    REP #$20
    BRA loc_0BFCED

  loc_0BFD12:
    LDA #$0000
    STA $0E3E
    STA $0E40
    STA $7FF800
    SEP #$20
    RTL 
}

code_0BFD22 {
    REP #$20
    LDA $6D
    STA $BBAD1
    LDA $6F
    STA $A1T1H
    STA $DAS1H
    LDA $72
    STA $BBAD2
    LDA $74
    STA $A1T2H
    STA $DAS2H
    LDA $77
    STA $BBAD3
    LDA $79
    STA $A1T3H
    STA $DAS3H
    LDA $7C
    STA $BBAD4
    LDA $7E
    STA $A1T4H
    STA $DAS4H
    LDA $81
    STA $BBAD5
    LDA $83
    STA $A1T5H
    STA $DAS5H
    LDA $86
    STA $BBAD6
    LDA $88
    STA $A1T6H
    STA $DAS6H
    LDA $8B
    STA $BBAD7
    LDA $8D
    STA $A1T7H
    STA $DAS7H
    SEP #$20
    LDA $6C
    STA $DMAP1
    LDA $71
    STA $DMAP2
    LDA $76
    STA $DMAP3
    LDA $7B
    STA $DMAP4
    LDA $80
    STA $DMAP5
    LDA $85
    STA $DMAP6
    LDA $8A
    STA $DMAP7
    RTS 
}