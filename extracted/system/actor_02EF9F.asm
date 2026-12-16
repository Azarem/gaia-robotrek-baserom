?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'unk36_list_10D000'

---------------------------------------------

actor_02EF9F [
  actor < #00, #00, #42, #24, #00, {

  code_02EFA4:
    STX $0A0E
    LDA #$0005
    STA $20
    COP [spawn_render_child] ( @code_02F0F3 )

  code_02EFB1:
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02EFB1

  loc_02EFB7:
    INC $20
    COP [face_toward]
    COP [branch_party_near] ( #$0010, &code_02F0BF )
    COP [branch_party_near] ( #$0040, &code_02EFD4 )
    COP [party_step_start] ( #03, &code_02EFD4 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
} >
]

code_02EFD4 {
    COP [face_toward]
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ loc_02EFE9
    DEC 
    BEQ loc_02F00C
    DEC 
    BNE loc_02EFE9
    JMP $&code_02F08C

  loc_02EFE9:
    COP [spawn_render_child_offset] ( @code_02F113, #$0000, #$FFE0 )
    COP [spawn_render_child_offset] ( @code_02F113, #$0020, #$0000 )
    COP [spawn_render_child_offset] ( @code_02F113, #$0000, #$0020 )
    COP [set_anim_spd] ( #05, #02 )
    COP [wait_anim_frames]
    BRA code_02EFB1

  loc_02F00C:
    LDA #$008C
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    LDA $20
    CMP #$0005
    BCC code_02F08C
    STZ $20
    COP [repeat_begin] ( #$0002 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F134, #$0000, #$FFB8, #$0006 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F134, #$0000, #$FFB8, #$0008 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F134, #$0000, #$FFB8, #$000A )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F132, #$0000, #$FFB8, #$0006 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F132, #$0000, #$FFB8, #$0008 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset_counter] ( @code_02F132, #$0000, #$FFB8, #$000A )
    COP [repeat_yield]
    JMP $&code_02EFB1
}

code_02F08C {
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F1C1, #$0004 )
    COP [delay_frames] ( #$0010 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F1C1, #$0002 )
    COP [delay_frames] ( #$0010 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F1C1, #$0000 )
    COP [delay_frames] ( #$0010 )
    JMP $&code_02EFB1
}

code_02F0BF {
    LDA #$0CAC
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    LDA #$0020
    TSB $06
    LDA #$0002
    JSL $@chunk_08D15C.code_08F322
    COP [set_anim_vx] ( #03, #12 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #02, #03 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #02, #02 )
    COP [wait_anim_done]
    LDA #$0020
    TRB $06
    JMP $&code_02EFB1
}

code_02F0F3 {
    LDA #$&unk36_list_10D000
    STA $7F2002, X
    LDA #$&loc_02F110
    STA $7F2006, X
    LDA #$*loc_02F110
    STA $7F2008, X

  loc_02F108:
    COP [spawn_child] ( #0D, #01 )
    COP [child_wait]
    BRA loc_02F108

  loc_02F110:
    COP [destroy_self]
    RTL 
}

code_02F113 {
    COP [init_party_render] ( #$0020, #$0000, #00 )

  loc_02F11A:
    COP [queue_sfx_3] ( #13 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BNE loc_02F12F
    COP [adjust_pos_x] ( #$0010 )
    BRA loc_02F11A

  loc_02F12F:
    COP [destroy_self]
    RTL 
}

code_02F132 {
    COP [toggle_facing]
}

code_02F134 {
    COP [init_party_render] ( #$0030, #$2010, #02 )
    LDA #$&code_02F1B9
    STA $7F2006, X
    LDA #$*code_02F1B9
    STA $7F2008, X
    COP [queue_sfx_3] ( #26 )
    COP [set_anim_spd_vy] ( #0C, #05, #08 )
    COP [wait_anim_frames]
    COP [adjust_pos_x] ( #$0020 )
    LDA $00
    STA $34
    LDA $22
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0816
    STA $36
    COP [setup_smooth_move] ( #09, #$FF02 )
    COP [exec_smooth_move]
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    LDA #$0010
    TRB $06
    LDA #$2000
    TRB $08
    LDY $0EF0
    LDA $0006, Y
    BIT #$0040
    BNE loc_02F190
    COP [set_anim_vx] ( #0B, #11 )
    COP [anim_until_interact_destroy]
    RTL 

  loc_02F190:
    LDY $0EF0
    LDA $0002, Y
    SEC 
    SBC $02
    BNE loc_02F1AC
    LDA $0000, Y
    SEC 
    SBC $00
    BPL loc_02F1A7
    EOR #$FFFF
    INC 

  loc_02F1A7:
    CMP #$0019
    BCC loc_02F1BC

  loc_02F1AC:
    COP [set_anim_vx] ( #0B, #11 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_02F190
}

code_02F1B9 {
    COP [destroy_self]
    RTL 

  loc_02F1BC:
    COP [goto_far] ( @chunk_038000.code_03BB52 )
}

code_02F1C1 {
    COP [init_party_render] ( #$0030, #$2050, #01 )
    COP [set_anim_spd_vy] ( #08, #05, #08 )
    COP [wait_anim_frames]
    COP [queue_sfx_3] ( #0B )
    COP [face_toward]
    COP [calc_target_pos] ( #03, #$0000 )
    COP [adjust_pos_y] ( #$FFC0 )
    LDA #$0010
    TRB $06
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render] ( #00, @spritemap_14C000 )
    COP [sprmap_render_wait]
    COP [queue_sfx_3] ( #13 )
    COP [destroy_self]
    RTL 
}