?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0B8000'

!TM                             212C
!COLDATA                        2132

---------------------------------------------

actor_04EB34 [
  actor < #00, #00, #60, #00, #00, {

  code_04EB39:
    STZ $09C0
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_04EBE8 )
    COP [delay_frames] ( #$00C8 )
    COP [show_dialog] ( &string_04EC17 )
    COP [delay_frames] ( #$00A0 )
    COP [mark_resume]
    LDA $09C0
    BNE loc_04EB60
    RTL 

  loc_04EB60:
    LDA #$00E0
    STA $22

  code_04EB65:
    SEP #$20
    LDA $22
    BEQ loc_04EB79
    STA $COLDATA
    INC $22
    REP #$20
    COP [yield_to_delay] ( @code_04EB65, #$0002 )

  loc_04EB79:
    SEP #$20
    LDA #$12
    STA $TM
    REP #$20
    INC $09C0
    JSL $@chunk_08D15C.code_08EAE8
    COP [delay_frames] ( #$0078 )
    LDA #$00FF
    STA $22

  code_04EB92:
    SEP #$20
    LDA $22
    CMP #$DF
    BEQ loc_04EBA8
    STA $COLDATA
    DEC $22
    REP #$20
    COP [yield_to_delay] ( @code_04EB92, #$0002 )

  loc_04EBA8:
    PHX 
    SEP #$20
    LDA #$^palette_030EFF
    STA $0527
    LDA #$7E
    STA $0526
    REP #$20
    LDX #$&palette_030EFF
    LDY #$3900
    LDA #$001F
    JSR $0524
    PLX 
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$000B
    BEQ loc_04EBD2
    RTL 

  loc_04EBD2:
    COP [spawn_effect] ( #22, #13, #2E, #1A, #A0 )
    COP [delay_frames] ( #$0168 )
    COP [request_map] ( #$0004, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

string_04EBE8 `[POS:4,15][BOX:D,2,FF][DLY:6][SFX:0]Into Rococo, the son[N]of an inventor moved...[ESC]`

string_04EC17 `[CLR][DLY:6][SFX:0]His dream was to be an[N]inventor like his father.`