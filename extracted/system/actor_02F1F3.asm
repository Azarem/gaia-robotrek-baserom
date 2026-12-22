?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_02F1F3 [
  actor < #00, #00, #42, #24, #00, {

  code_02F1F8:
    STX $0A0E
    LDA #$0C5F
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
} >
]

code_02F209 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02F209

  loc_02F20F:
    COP [face_toward]
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ loc_02F227
    DEC 
    BNE loc_02F221
    JMP $&code_02F2EC

  loc_02F221:
    DEC 
    BNE loc_02F227
    JMP $&code_02F320

  loc_02F227:
    COP [branch_party_near] ( #$0020, &code_02F28D )
    COP [branch_party_near] ( #$0100, &code_02F236 )
    JMP $&code_02F28D
}

code_02F236 {
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    LDA #$0030
    TSB $06
    LDA #$2000
    TSB $08
    COP [set_anim_vy] ( #03, #0A )
    COP [wait_anim_done]
    COP [calc_target_pos] ( #02, #$FF00 )
    COP [calc_target_pos] ( #00, #$FFF8 )
    COP [setup_smooth_move] ( #00, #$FF08 )
    COP [exec_smooth_move]
    LDA #$0010
    TRB $06
    LDA #$0002
    JSL $@chunk_08D15C.code_08F322
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    LDA $7F1030, X
    STA $00
    LDA $7F1032, X
    STA $02
    LDA #$0020
    TRB $06
    LDA #$2000
    TRB $08
    JMP $&code_02F209
}

code_02F28D {
    COP [branch_party_slot] ( &code_02F2C7, &code_02F295, &code_02F2C7 )
}

code_02F295 {
    COP [swap_prev_start] ( &code_02F29D )
    COP [swap_prev_exec]
    BRA code_02F2BA
}

code_02F29D {
    COP [swap_next_start] ( &code_02F2BA )
    COP [swap_next_exec]
    BRA code_02F2BA
}

code_02F2A5 {
    COP [party_step_start] ( #82, &code_02F2D4 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    COP [branch_party_near] ( #$0100, &code_02F236 )
    BRA code_02F2D4
}

code_02F2BA {
    COP [party_step_start] ( #02, &code_02F2A5 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F2C7 {
    COP [party_step_start] ( #03, &code_02F2D4 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F2D4 {
    COP [branch_party_slot] ( &code_02F2DC, &code_02F2EC, &code_02F2E4 )
}

code_02F2DC {
    COP [swap_prev_start] ( &code_02F2EC )
    COP [swap_prev_exec]
    BRA code_02F2D4
}

code_02F2E4 {
    COP [swap_next_start] ( &code_02F2EC )
    COP [swap_next_exec]
    BRA code_02F2D4
}

code_02F2EC {
    COP [face_toward]
    COP [gosub] ( &code_02F35C )
    COP [branch_party_slot] ( &code_02F2FA, &code_02F209, &code_02F30D )
}

code_02F2FA {
    COP [swap_prev_start] ( &code_02F209 )
    COP [swap_prev_exec]
    COP [gosub] ( &code_02F35C )
    COP [swap_next_start] ( &code_02F209 )
    COP [swap_next_exec]
    JMP $&code_02F209
}

code_02F30D {
    COP [swap_next_start] ( &code_02F209 )
    COP [swap_next_exec]
    COP [gosub] ( &code_02F35C )
    COP [swap_prev_start] ( &code_02F209 )
    COP [swap_prev_exec]
    JMP $&code_02F209

  code_02F320:
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F381, #$0010, #$FFC0 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F38F, #$0010, #$0000 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F388, #$0010, #$0040 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    JMP $&code_02F209
}

code_02F35C {
    COP [repeat_begin] ( #$0006 )
    COP [set_anim_spd] ( #05, #02 )
    COP [wait_anim_frames]
    COP [spawn_render_child_offset] ( @code_02F378, #$0020, #$0000 )
    COP [repeat_yield]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [return]
}

code_02F378 {
    COP [init_party_render_sfx] ( #00, #09, #0F, #13 )
    COP [anim_until_interact_destroy]
    RTL 
}

code_02F381 {
    COP [spawn_render_child] ( @code_02F3CD )
    BRA loc_02F394
}

code_02F388 {
    COP [spawn_render_child] ( @code_02F3F9 )
    BRA loc_02F394
}

code_02F38F {
    COP [spawn_render_child] ( @code_02F425 )

  loc_02F394:
    STY $22
    COP [init_party_render] ( #$0020, #$2050, #01 )
    COP [queue_sfx_3] ( #26 )
    LDA #$&code_02F3B7
    STA $7F2014, X

  loc_02F3A7:
    COP [set_anim_vx] ( #08, #05 )
    COP [wait_anim_done]
    LDA $06
    BIT #$4000
    BEQ loc_02F3A7
    COP [destroy_self_and_children]
    RTL 
}

code_02F3B7 {
    LDY $22
    LDA #$0001
    STA $0022, Y
    COP [load_portrait] ( #06 )
    COP [set_sprmap_render] ( #01, @spritemap_13E000 )
    COP [sprmap_render_wait]
    COP [destroy_self_and_children]
    RTL 
}

code_02F3CD {
    LDA $7F0022, X
    STA $7F0036, X
    COP [set_orbit_accum] ( #$7F00, #$0000 )
    STZ $22
    LDA #$000A
    STA $30
    COP [orbit_step] ( #$0000, #$0200 )

  loc_02F3E8:
    LDA #$0010
    STA $30
    COP [orbit_step] ( #$0000, #$0100 )
    LDA $22
    BEQ loc_02F3E8
    BRA code_02F425
}

code_02F3F9 {
    LDA $7F0022, X
    STA $7F0036, X
    COP [set_orbit_accum] ( #$7F00, #$8000 )
    STZ $22
    LDA #$000A
    STA $30
    COP [orbit_step] ( #$0000, #$0200 )

  loc_02F414:
    LDA #$0010
    STA $30
    COP [orbit_step] ( #$0000, #$0100 )
    LDA $22
    BEQ loc_02F414
    BRA code_02F425
}

code_02F425 {
    COP [yield]
    BRA code_02F425
}