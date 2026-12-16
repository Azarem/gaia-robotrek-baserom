?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04BADE [
  actor < #00, #00, #68, #00, #00, {

  code_04BAE3:
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_0093AB
    JSL $@chunk_008000.code_008277
    PLX 
    STZ $0553

  loc_04BAF2:
    COP [mark_resume]
    LDA $0BB6
    CLC 
    ADC #$0008
    STA $00
    LDA $0BB8
    CLC 
    ADC #$0010
    STA $02
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [spawn_child_guarded] ( #1A, #00 )
    COP [branch_if_tile] ( #03, &code_04BB27 )
    COP [branch_if_tile] ( #E9, &code_04BB27 )
    COP [branch_if_tile] ( #EA, &code_04BB27 )
    RTL 
} >
]

code_04BB27 {
    COP [set_tile_at] ( #00, #$E800 )
    BRA loc_04BAF2
}