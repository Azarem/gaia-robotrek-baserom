?INCLUDE 'chunk_038000'

---------------------------------------------

actor_02E9AA [
  actor < #04, #00, #42, #24, #00, {

  code_02E9AF:
    STX $0A0E
    STZ $20
} >
]

code_02E9B4 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02E9B4

  loc_02E9BA:
    LDA $20
    INC 
    STA $20
    CMP #$0006
    BCC code_02E9D5
    STZ $20
    COP [face_toward]
    COP [party_step_start] ( #03, &code_02E9D5 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02E9D5 {
    COP [face_toward]
    COP [branch_party_near] ( #$0020, &code_02EA83 )
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ loc_02EA50
    DEC 
    BEQ loc_02EA2F
    DEC 
    BEQ loc_02EA0E
    LDA #$240F
    STA $7F1012, X
    LDA #$0014
    STA $7F1018, X
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EAAB, #$0008, #$0000, #$0001 )
    JMP $&code_02E9B4

  loc_02EA0E:
    LDA #$220F
    STA $7F1012, X
    LDA #$001A
    STA $7F1018, X
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EAAB, #$0008, #$0000, #$0002 )
    JMP $&code_02E9B4

  loc_02EA2F:
    LDA #$0019
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EAAB, #$0008, #$0000, #$0003 )
    JMP $&code_02E9B4

  loc_02EA50:
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EB0A, #$0008, #$FFE0, #$0006 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EB0A, #$0008, #$FFE0, #$0008 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02EB0A, #$0008, #$FFE0, #$000A )
    JMP $&code_02E9B4
}

code_02EA83 {
    STZ $22
    COP [party_step_start] ( #02, &code_02EA92 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02EA92 {
    COP [queue_sfx_3] ( #15 )
    COP [set_anim_sprmap] ( #00, #05 )
    COP [wait_anim_clear_sprmap]
    COP [party_step_start] ( #82, &code_02E9B4 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    JMP $&code_02E9B4
}

code_02EAAB {
    COP [init_party_render] ( #$0020, #$2000, #02 )
    COP [spawn_render_child] ( @code_02EAE4 )
    COP [queue_sfx_3] ( #26 )
    COP [set_sprite_palette] ( #02 )
    DEC $22
    BEQ loc_02EACB
    COP [set_sprite_palette] ( #04 )
    DEC $22
    BEQ loc_02EACB
    COP [set_sprite_palette] ( #00 )

  loc_02EACB:
    STZ $22

  loc_02EACD:
    COP [set_anim_vx] ( #07, #03 )
    COP [wait_anim_done]
    LDA $22
    CLC 
    ADC $02
    STA $02
    LDA $06
    BIT #$4000
    BEQ loc_02EACD
    COP [destroy_self_and_children]
    RTL 
}

code_02EAE4 {
    LDA $7F0022, X
    STA $7F0036, X
    COP [set_orbit_accum] ( #$0000, #$0000 )
    LDA #$000C
    STA $30
    COP [orbit_step] ( #$0800, #$0400 )

  loc_02EAFD:
    LDA #$0001
    STA $30
    COP [orbit_step] ( #$0000, #$0800 )
    BRA loc_02EAFD
}

code_02EB0A {
    COP [init_party_render] ( #$0030, #$2000, #01 )
    COP [queue_sfx_3] ( #26 )

  loc_02EB14:
    COP [set_anim_vy] ( #09, #08 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_02EB14
    LDA $22
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0816
    STA $36
    COP [rng_tick]
    LDA $052A
    AND #$0070
    ASL 
    BNE loc_02EB3C
    LDA #$0080

  loc_02EB3C:
    CLC 
    ADC $0812
    STA $34
    COP [setup_smooth_move] ( #09, #$FF04 )
    COP [exec_smooth_move]
    COP [register_party_member] ( #FF, #$0000, #$0004, &code_02EB65 )
    COP [init_anim_with_remap] ( #0A )
    COP [probe_blocked]
    LDA $30
    BEQ loc_02EB78
    LDA #$0200
    TSB $08
    COP [goto_far] ( @chunk_038000.code_03B9F8 )
}

code_02EB65 {
    LDA #$0010
    TRB $06
    COP [queue_sfx_3] ( #13 )
    COP [set_sprmap_render] ( #01, @spritemap_138000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 

  loc_02EB78:
    COP [solid_on]
    COP [set_move_profile] ( #09 )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]

  loc_02EB82:
    COP [player_idle_base] ( #0A )
    COP [wait_anim_done]
    BRA loc_02EB82

  loc_02EB89:
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02EBA0 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    COP [branch_party_near] ( #$0010, &code_02EBAA )
    BRA loc_02EB82
}

code_02EBA0 {
    COP [branch_party_near] ( #$0010, &code_02EBAA )
    COP [toggle_facing]
    BRA loc_02EB82
}

code_02EBAA {
    COP [set_anim_sprmap] ( #00, #0F )
    COP [wait_anim_clear_sprmap]
    COP [goto_far] ( @chunk_038000.code_03B9F8 )
}