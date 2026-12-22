?INCLUDE 'chunk_038000'

---------------------------------------------

actor_02EBB5 [
  actor < #04, #00, #42, #24, #00, {

  code_02EBBA:
    STX $0A0E
    STZ $22
    STZ $20
} >
]

code_02EBC1 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02EBC1

  loc_02EBC7:
    CPX $0A0E
    BNE code_02EC38
    COP [rng_tick]
    LDA $052A
    XBA 
    AND #$0006
    CMP #$0006
    BEQ loc_02EBEE
    PHX 
    TAY 

  loc_02EBDC:
    LDA $0A08, Y
    BEQ loc_02EBE6
    CMP $0A0E
    BNE loc_02EBF8

  loc_02EBE6:
    INY 
    INY 
    CPY #$0006
    BCC loc_02EBDC
    PLX 

  loc_02EBEE:
    COP [branch_no_prev_partner] ( &code_02EC1D )
    COP [branch_no_next_partner] ( &code_02EC1D )
    BRA code_02EC38

  loc_02EBF8:
    TAY 
    LDA $7F1000, X
    PHA 
    LDA $7F2000, X
    TYX 
    STA $7F2000, X
    PLA 
    STA $7F1000, X
    STX $0A0E
    PLX 
    LDA #$0001
    STA $7F1000, X
    STA $7F2000, X
    BRA code_02EC38
}

code_02EC1D {
    LDA $7F0008, X
    BEQ loc_02EC30
    CMP #$0002
    BEQ code_02EC38
    COP [swap_prev_start] ( &code_02EC38 )
    COP [swap_prev_exec]
    BRA code_02EC38

  loc_02EC30:
    COP [swap_next_start] ( &code_02EC38 )
    COP [swap_next_exec]
    BRA code_02EC38
}

code_02EC38 {
    COP [face_toward]
    COP [party_step_start] ( #02, &code_02EC47 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02EC47 {
    COP [branch_party_near] ( #$0020, &code_02EC8D )
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ code_02EC8D
    DEC 
    BEQ code_02EC5F
    DEC 
    BEQ loc_02EC70
    BRA loc_02ECAB

  code_02EC5F:
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02ED4C, #$FFD0, #$0000 )
    JMP $&code_02EBC1

  loc_02EC70:
    STZ $22
    LDA $20
    INC 
    STA $20
    CMP #$0004
    BCS code_02EC8D
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02ED65, #$0030, #$0000 )
    JMP $&code_02EBC1
}

code_02EC8D {
    STZ $20
    CPX $0A0E
    BNE loc_02ECAB
    LDA $7F0008, X
    CMP #$0002
    BNE loc_02ECAB
    LDA $052B
    LSR 
    BCC loc_02ECAB
    COP [branch_no_prev_partner] ( &code_02ED2C )
    COP [branch_no_next_partner] ( &code_02ED2C )

  loc_02ECAB:
    LDA $22
    BNE loc_02EC70
    COP [solid_off]
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    LDA $0A
    BIT #$4000
    BNE loc_02ECDB
    LDA $00
    BIT #$0080
    BNE loc_02ECD3
    COP [branch_party_near] ( #$0040, &code_02ECE8 )
    BRA code_02ECF9

  loc_02ECD3:
    COP [branch_party_near] ( #$0040, &code_02ECF9 )
    BRA code_02ECE8

  loc_02ECDB:
    LDA $00
    BIT #$0080
    BEQ loc_02ECF3
    COP [branch_party_near] ( #$0040, &code_02ECF9 )
}

code_02ECE8 {
    LDA $0812
    CLC 
    ADC #$00E0
    STA $00
    BRA loc_02ED02

  loc_02ECF3:
    COP [branch_party_near] ( #$0040, &code_02ECE8 )
}

code_02ECF9 {
    LDA $0812
    CLC 
    ADC #$0020
    STA $00

  loc_02ED02:
    COP [probe_blocked]
    LDA $30
    BEQ loc_02ED19
    LDA $7F1030, X
    STA $00
    LDA $7F1032, X
    STA $02
    COP [solid_on]
    JMP $&code_02EC5F

  loc_02ED19:
    COP [queue_sfx_3] ( #26 )
    COP [face_toward]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [solid_on]
    INC $22
    COP [set_state_yield] ( #02, &code_02EBC1 )
}

code_02ED2C {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02ED9B, #$0000, #$FFE0 )
    COP [spawn_render_child_offset] ( @code_02ED9B, #$0000, #$0020 )
    COP [set_anim_spd] ( #00, #02 )
    COP [wait_anim_frames]
    JMP $&code_02EBC1
}

code_02ED4C {
    COP [init_party_render] ( #$0020, #$0000, #00 )
    COP [queue_sfx_3] ( #0C )
    COP [load_portrait] ( #0B )
    COP [spawn_render_actor] ( #21, #00, @spritemap_14B000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}

code_02ED65 {
    COP [init_party_render] ( #$2020, #$2000, #01 )
    COP [load_portrait] ( #03 )

  loc_02ED6F:
    COP [queue_sfx_3] ( #14 )
    COP [spawn_render_actor] ( #17, #01, @spritemap_13B000 )
    COP [sprmap_render_wait]
    LDA $0A
    ASL 
    ASL 
    LDA #$0020
    BCC loc_02ED88
    EOR #$FFFF
    INC 

  loc_02ED88:
    CLC 
    ADC $00
    STA $00
    SEC 
    SBC $0812
    BMI loc_02ED98
    CMP #$0100
    BCC loc_02ED6F

  loc_02ED98:
    COP [destroy_self]
    RTL 
}

code_02ED9B {
    COP [register_party_member] ( #00, #$0031, #$0004, #$0000 )
    COP [init_anim_with_remap] ( #00 )
    COP [probe_blocked]
    LDA $30
    BEQ loc_02EDC9
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$0200
    TSB $08
    COP [goto_far] ( @chunk_038000.code_03B9F8 )

  loc_02EDC9:
    LDA #$0031
    TRB $06
    COP [solid_on]
    STZ $22
    LDA #$0001
    STA $7F1000, X
    STA $7F2000, X
    COP [goto_far] ( @code_02EBC1 )
}