?INCLUDE 'chunk_038000'

!CGADSUB                        2131
!COLDATA                        2132

---------------------------------------------

actor_0CAB41 [
  actor < #00, #00, #60, #00, #00, {

  loc_0CAB46:
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #01, &code_0CAB51 )
    BRA loc_0CAB46
} >
]

code_0CAB51 {
    COP [branch_if_focus_id] ( #57, &code_0CAB58 )
    BRA loc_0CAB46
}

code_0CAB58 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #27 )
    COP [branch_if_map] ( #$01B9, &code_0CABE7 )
    COP [branch_if_map] ( #$018A, &code_0CABDC )
    COP [branch_if_map] ( #$0185, &code_0CABD1 )
    COP [branch_if_map] ( #$017F, &code_0CABC6 )
    COP [branch_if_map] ( #$00F9, &code_0CAB9A )
    COP [branch_if_map] ( #$00FD, &code_0CABA5 )
    COP [branch_if_map] ( #$0100, &code_0CABB0 )
    COP [branch_if_map] ( #$0123, &code_0CABBB )
    COP [request_map] ( #$0127, #08, #01, #11, #19 )
    COP [mark_resume]
    RTL 
}

code_0CAB9A {
    COP [request_map] ( #$0127, #08, #01, #03, #19 )
    COP [mark_resume]
    RTL 
}

code_0CABA5 {
    COP [request_map] ( #$0127, #08, #01, #11, #0D )
    COP [mark_resume]
    RTL 
}

code_0CABB0 {
    COP [request_map] ( #$0127, #08, #01, #2B, #19 )
    COP [mark_resume]
    RTL 
}

code_0CABBB {
    COP [request_map] ( #$0127, #08, #01, #1E, #19 )
    COP [mark_resume]
    RTL 
}

code_0CABC6 {
    COP [request_map] ( #$01A4, #08, #01, #18, #19 )
    COP [mark_resume]
    RTL 
}

code_0CABD1 {
    COP [request_map] ( #$01A3, #08, #01, #04, #0E )
    COP [mark_resume]
    RTL 
}

code_0CABDC {
    COP [request_map] ( #$01A4, #08, #01, #04, #18 )
    COP [mark_resume]
    RTL 
}

code_0CABE7 {
    COP [request_map] ( #$01A3, #08, #01, #1A, #19 )
    COP [mark_resume]
    RTL 
}

code_0CABF2 {
    SEP #$20
    LDA #$A3
    STA $CGADSUB
    LDA #$FF
    STA $COLDATA
    REP #$20
    COP [destroy_self]
    RTL 
}

code_0CAC03 {
    SEP #$20
    LDA #$B3
    STA $CGADSUB
    LDA #$FF
    STA $COLDATA
    REP #$20
    COP [destroy_self]
    RTL 
}

code_0CAC14 {
    SEP #$20
    LDA #$FF
    STA $30
    STA $COLDATA
    REP #$20
    COP [repeat_begin] ( #$000A )
    SEP #$20
    LDA $30
    SEC 
    SBC #$03
    STA $30
    STA $COLDATA
    COP [delay_frames] ( #$0020 )
    COP [repeat_yield]
    SEP #$20
    LDA $0599
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    REP #$20
    COP [return_far]
}

code_0CAC46 {
    LDA #$00E0
    STA $30
    LDA #$003F
    STA $32

  loc_0CAC50:
    COP [yield]
    SEP #$20
    LDA $30
    BEQ loc_0CAC5D
    STA $COLDATA
    INC $30

  loc_0CAC5D:
    REP #$20
    LDA $32
    STA $087E
    DEC $32
    CMP #$0009
    BCS loc_0CAC50
    SEP #$20
    LDA #$FF
    STA $COLDATA
    REP #$20
    COP [delay_frames] ( #$0032 )
    COP [return_far]
}

code_0CAC7A {
    LDA #$0008
    STA $32
    SEP #$20
    LDA #$FF
    STA $30
    STA $COLDATA
    REP #$20
    COP [delay_frames] ( #$003C )

  loc_0CAC8E:
    COP [delay_frames] ( #$0001 )
    SEP #$20
    LDA $30
    CMP #$E0
    BCC loc_0CAC9F
    STA $COLDATA
    DEC $30

  loc_0CAC9F:
    REP #$20
    LDA $32
    STA $087E
    INC $32
    CMP #$003F
    BCC loc_0CAC8E
    SEP #$20
    LDA #$E0
    STA $COLDATA
    REP #$20
    COP [return_far]
    BRK #$00
    EOR #$0000
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [set_interact] ( &code_0CACE2 )

  code_0CACD4:
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_0CACD4 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CACD4
}

code_0CACE2 {
    STZ $0B86

  code_0CACE5:
    COP [show_dialog] ( &string_0CADCF )
    COP [choice_menu] ( #$010B, &code_list_0CACEF )
}

code_list_0CACEF [
  &code_0CAD49   ;00
  &code_0CAD49   ;01
  &code_0CAD07   ;02
  &code_0CAD0C   ;03
  &code_0CAD11   ;04
  &code_0CAD16   ;05
  &code_0CAD1B   ;06
  &code_0CAD20   ;07
  &code_0CAD25   ;08
  &code_0CAD2A   ;09
  &code_0CAD2F   ;0A
  &code_0CAD34   ;0B
]

code_0CAD07 {
    LDA #$0000
    BRA loc_0CAD39
}

code_0CAD0C {
    LDA #$0001
    BRA loc_0CAD39
}

code_0CAD11 {
    LDA #$0002
    BRA loc_0CAD39
}

code_0CAD16 {
    LDA #$0003
    BRA loc_0CAD39
}

code_0CAD1B {
    LDA #$0004
    BRA loc_0CAD39
}

code_0CAD20 {
    LDA #$0005
    BRA loc_0CAD39
}

code_0CAD25 {
    LDA #$0006
    BRA loc_0CAD39
}

code_0CAD2A {
    LDA #$0007
    BRA loc_0CAD39
}

code_0CAD2F {
    LDA #$0008
    BRA loc_0CAD39
}

code_0CAD34 {
    LDA #$0009
    BRA loc_0CAD39

  loc_0CAD39:
    PHA 
    LDA $0B86
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $01, S
    STA $0B86
    PLA 
    BRA code_0CACE5
}

code_0CAD49 {
    STZ $20
    LDA $0B86
    BEQ code_0CACE5
    CMP #$0200
    BEQ loc_0CAD8A
    CMP #$0201
    BEQ loc_0CAD8A
    CMP #$0202
    BEQ loc_0CAD8A
    CMP #$0203
    BEQ loc_0CAD8A
    CMP #$0204
    BEQ loc_0CAD8A
    CMP #$0205
    BEQ loc_0CAD8A
    CMP #$0206
    BEQ loc_0CAD8A
    CMP #$0207
    BEQ loc_0CAD8A
    CMP #$0208
    BEQ loc_0CAD8A
    CMP #$0209
    BEQ loc_0CAD8A
    CMP #$0181
    BCC loc_0CAD8A
    JMP $&code_0CACE5

  loc_0CAD8A:
    STA $30

  loc_0CAD8C:
    LDA $30
    SEC 
    SBC #$0100
    BCC loc_0CADA0
    STA $30
    LDA $20
    CLC 
    ADC #$0064
    STA $20
    BRA loc_0CAD8C

  loc_0CADA0:
    LDA $30
    SEC 
    SBC #$0010
    BCC loc_0CADB4
    STA $30
    LDA $20
    CLC 
    ADC #$000A
    STA $20
    BRA loc_0CADA0

  loc_0CADB4:
    LDA $30

  loc_0CADB6:
    DEC 
    BMI loc_0CADBD
    INC $20
    BRA loc_0CADB6

  loc_0CADBD:
    LDA $20
    STA $7F000A, X
    COP [show_dialog] ( &string_0CAE09 )
    COP [mark_resume]
    LDA #$0201
    TSB $06
    RTL 
}

string_0CADCF `[POS:2,1][BOX:5,C,0]      [POS:2,1]No[NUM:4,B86][N] End[N] 0[N] 1[N] 2[N] 3[N] 4[N] 5[N] 6[N] 7[N] 8[N] 9`

string_0CAE09 `[DES][DEF]Party No.[NUM:4,B86] You fought with [END]`