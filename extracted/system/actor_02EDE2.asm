?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_02EDE2 [
  actor < #00, #00, #42, #24, #00, {

  code_02EDE7:
    STX $0A0E
    STZ $20
    LDA #$0050
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    LDY $04
    LDA $0A10, Y
    ORA #$0080
    STA $0A10, Y
} >
]

code_02EE05 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02EE05

  loc_02EE0B:
    COP [face_toward]
    COP [branch_party_near] ( #$0040, &code_02EE61 )

  code_02EE13:
    LDA $20
    INC 
    STA $20
    CMP #$0003
    BCS code_02EE61
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ loc_02EE2D
    DEC 
    BEQ loc_02EE39
    DEC 
    BEQ loc_02EE45

  loc_02EE2D:
    COP [spawn_render_child] ( @code_02EF35 )
    COP [spawn_render_child] ( @code_02EF3D )
    BRA loc_02EE4F

  loc_02EE39:
    COP [spawn_render_child] ( @code_02EF35 )
    COP [spawn_render_child] ( @code_02EF2D )
    BRA loc_02EE4F

  loc_02EE45:
    COP [spawn_render_child] ( @code_02EF2D )
    COP [spawn_render_child] ( @code_02EF3D )

  loc_02EE4F:
    LDA #$0080
    TSB $08
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    LDA #$0080
    TRB $08
    JMP $&code_02EE05
}

code_02EE61 {
    COP [branch_party_near] ( #$0100, &code_02EE69 )
    BRA loc_02EE94
}

code_02EE69 {
    COP [rng_tick]
    LDA $052A
    LSR 
    BCS loc_02EE94
    STZ $22
    COP [spawn_render_child_offset] ( @code_02EF58, #$FFF8, #$0000 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [set_anim] ( #07 )
    COP [wait_anim_done]

  loc_02EE86:
    COP [yield]
    LDA $22
    BEQ loc_02EE86
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    JMP $&code_02EE05

  loc_02EE94:
    STZ $20
    LDA $0A
    BIT #$4000
    BNE loc_02EEB5
    LDA $00
    AND #$00FF
    CMP #$00D0
    BNE loc_02EEAB
    COP [toggle_facing]
    BRA loc_02EEC3

  loc_02EEAB:
    LDA $00
    AND #$FF00
    ORA #$00D0
    BRA loc_02EECB

  loc_02EEB5:
    LDA $00
    AND #$00FF
    CMP #$0030
    BNE loc_02EEC3
    COP [toggle_facing]
    BRA loc_02EEAB

  loc_02EEC3:
    LDA $00
    AND #$FF00
    ORA #$0030

  loc_02EECB:
    STA $00
    COP [probe_blocked]
    LDA $30
    BEQ loc_02EEE2
    LDA $7F1030, X
    STA $00
    LDA $7F1032, X
    STA $02
    JMP $&code_02EE13

  loc_02EEE2:
    PEI ($00)
    PEI ($02)
    LDA $7F1030, X
    STA $00
    LDA $7F1032, X
    STA $02
    COP [solid_off]
    PLA 
    STA $36
    PLA 
    STA $34
    LDA #$0002
    JSL $@chunk_08D15C.code_08F322
    LDA #$0020
    TSB $06
    COP [queue_sfx_3] ( #1B )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [setup_smooth_move] ( #0A, #$FF04 )
    COP [exec_smooth_move]
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    LDA #$0020
    TRB $06
    COP [solid_on]
    COP [face_toward]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [set_state_yield] ( #01, &code_02EE05 )
}

code_02EF2D {
    COP [adjust_pos_xy] ( #$0020, #$0000 )
    BRA loc_02EF43
}

code_02EF35 {
    COP [adjust_pos_xy] ( #$0030, #$FFE0 )
    BRA loc_02EF43
}

code_02EF3D {
    COP [adjust_pos_xy] ( #$0010, #$0020 )

  loc_02EF43:
    COP [delay_frames] ( #$002C )
    COP [init_party_render] ( #$0020, #$2050, #01 )
    COP [queue_sfx_3] ( #22 )
    COP [set_anim_vx] ( #09, #0F )
    COP [anim_until_interact_destroy]
    RTL 
}

code_02EF58 {
    COP [delay_frames] ( #$0018 )
    COP [init_party_render] ( #$0020, #$2000, #00 )
    COP [queue_sfx_3] ( #26 )
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    COP [calc_target_pos] ( #00, #$0000 )
    COP [setup_smooth_move] ( #08, #$FF04 )
    COP [exec_smooth_move]
    LDA $7F1030, X
    STA $34
    LDA $7F1032, X
    STA $36
    COP [setup_smooth_move] ( #08, #$FF04 )
    COP [exec_smooth_move]
    LDA $7F0022, X
    TAY 
    LDA #$0001
    STA $0022, Y
    COP [destroy_self]
    RTL 
}