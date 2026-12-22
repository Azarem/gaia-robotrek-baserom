?INCLUDE 'unk36_list_10D000'

---------------------------------------------

actor_02F55D [
  actor < #00, #00, #42, #24, #00, {

  code_02F562:
    STX $0A0E
    COP [spawn_render_child] ( @code_02F695 )
    LDA #$28A2
    STA $7F1012, X
    LDA #$0014
    STA $7F1018, X
} >
]

code_02F578 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02F578

  loc_02F57E:
    COP [branch_party_slot] ( &code_02F586, &code_02F5B4, &code_02F59D )
}

code_02F586 {
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02F595 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F595 {
    COP [swap_prev_start] ( &code_02F5C9 )
    COP [swap_prev_exec]
    BRA loc_02F57E
}

code_02F59D {
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02F5AC )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F5AC {
    COP [swap_next_start] ( &code_02F5C9 )
    COP [swap_next_exec]
    BRA loc_02F57E
}

code_02F5B4 {
    COP [branch_party_near] ( #$0020, &code_02F5C9 )
    COP [face_toward]
    COP [party_step_start] ( #02, &code_02F5C9 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F5C9 {
    COP [face_toward]
    COP [rng_tick]
    LDA $052A
    AND #$0003
    BEQ loc_02F5DB
    DEC 
    BEQ loc_02F5F4
    DEC 
    BEQ loc_02F611

  loc_02F5DB:
    STZ $22
    COP [spawn_render_child] ( @code_02F6B5 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]

  loc_02F5E7:
    COP [yield]
    LDA $22
    BEQ loc_02F5E7
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_02F644

  loc_02F5F4:
    COP [branch_party_near] ( #$0080, &code_02F5FC )
    BRA loc_02F611
}

code_02F5FC {
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F726, #$0010, #$0000 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA loc_02F644

  loc_02F611:
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F737, #$0000 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F737, #$0002 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02F737, #$0004 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]

  loc_02F644:
    COP [branch_party_near] ( #$0020, &code_02F64D )
    JMP $&code_02F578
}

code_02F64D {
    COP [party_step_start] ( #82, &code_02F65D )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    JMP $&code_02F578
}

code_02F65D {
    LDA $052C
    LSR 
    BCS loc_02F673
    COP [swap_prev_start] ( &code_02F66B )
    COP [swap_prev_exec]
    BRA loc_02F683
}

code_02F66B {
    COP [swap_next_start] ( &code_02F578 )
    COP [swap_next_exec]
    BRA loc_02F683

  loc_02F673:
    COP [swap_next_start] ( &code_02F67B )
    COP [swap_next_exec]
    BRA loc_02F683
}

code_02F67B {
    COP [swap_prev_start] ( &code_02F578 )
    COP [swap_prev_exec]
    BRA loc_02F683

  loc_02F683:
    COP [party_step_start] ( #06, &code_02F690 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F690 {
    COP [face_toward]
    JMP $&code_02F578
}

code_02F695 {
    LDA #$&unk36_list_10D000
    STA $7F2002, X
    LDA #$&loc_02F6B2
    STA $7F2006, X
    LDA #$*loc_02F6B2
    STA $7F2008, X

  loc_02F6AA:
    COP [spawn_child] ( #0F, #01 )
    COP [child_wait]
    BRA loc_02F6AA

  loc_02F6B2:
    COP [destroy_self]
    RTL 
}

code_02F6B5 {
    COP [init_party_render] ( #$0020, #$0000, #02 )
    COP [set_anim_spd] ( #0D, #08 )
    COP [wait_anim_frames]
    COP [set_anim_vy] ( #0E, #02 )
    COP [wait_anim_done]
    LDA $00
    STA $7F1030, X
    LDA $02
    STA $7F1032, X
    LDY $0EF0
    LDA $0000, Y
    STA $34
    LDA $0002, Y
    SEC 
    SBC #$0008
    STA $36
    COP [queue_sfx_3] ( #1B )
    COP [face_toward]
    COP [setup_smooth_move] ( #0E, #$FF02 )
    COP [exec_smooth_move]
    LDA $7F1030, X
    STA $34
    LDA $7F1032, X
    STA $36
    COP [queue_sfx_3] ( #1B )
    COP [toggle_facing]
    COP [setup_smooth_move] ( #0E, #$FF02 )
    COP [exec_smooth_move]
    COP [toggle_facing]
    COP [set_anim_vy] ( #0E, #01 )
    COP [wait_anim_done]
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    LDA $7F0022, X
    TAY 
    LDA #$0001
    STA $0022, Y
    COP [yield]
    COP [destroy_self]
    RTL 
}

code_02F726 {
    COP [init_party_render] ( #$0020, #$2050, #00 )
    COP [queue_sfx_3] ( #22 )
    COP [set_anim_vx] ( #0B, #0F )
    COP [anim_until_interact_destroy]
    RTL 
}

code_02F737 {
    COP [init_party_render] ( #$0030, #$2050, #01 )
    COP [set_anim_spd_vy] ( #09, #04, #08 )
    COP [wait_anim_frames]
    COP [queue_sfx_3] ( #0B )
    COP [face_toward]
    COP [calc_target_pos] ( #03, #$0000 )
    COP [adjust_pos_y] ( #$FF70 )
    COP [setup_smooth_move] ( #0A, #$FF04 )
    COP [exec_smooth_move]
    COP [queue_sfx_3] ( #13 )
    LDA #$0010
    TRB $06
    COP [load_portrait] ( #06 )
    COP [set_sprmap_render] ( #02, @spritemap_13E000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}