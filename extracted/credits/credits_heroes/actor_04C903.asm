?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04C903 [
  actor < #00, #00, #68, #00, #00, {

  code_04C908:
    LDA #$0000
    STA $7E3800
    STA $7E3820
    STZ $0BA2
    PHB 
    PHX 
    LDX #$&palette_030FFF
    LDY #$39E0
    LDA #$001F
    MVN #$7E, #$^palette_030FFF
    PLX 
    PLB 
    COP [spawn_render_child] ( @code_04C97D )
    COP [branch_if_flag] ( #$832D, &code_04C972 )
    COP [delay_frames] ( #$0140 )
    LDY $002A
    LDA #$F000
    STA $0004, Y
    LDA #$007E
    STA $0006, Y
    LDA #$7C00
    STA $0002, Y
    LDA #$0800
    STA $0000, Y
    LDA #$0000
    STA $0008, Y
    TYA 
    CLC 
    ADC #$0008
    TAY 
    STY $002A
    COP [delay_frames] ( #$00D4 )
    COP [request_map] ( #$00BF, #01, #01, #00, #00 )
    COP [set_flag] ( #$832D )
    COP [mark_resume]
    RTL 
} >
]

code_04C972 {
    COP [delay_frames] ( #$0180 )
    COP [set_flag] ( #$032D )
    COP [mark_resume]
    RTL 
}

code_04C97D {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_0093BC
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}