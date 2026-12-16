?INCLUDE 'chunk_048000'

---------------------------------------------

actor_02F770 [
  actor < #00, #00, #42, #24, #00, {

  code_02F775:
    STX $0A0E

  code_02F778:
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02F778

  loc_02F77E:
    COP [branch_no_prev_partner] ( &code_02F788 )
    COP [branch_no_next_partner] ( &code_02F788 )
    BRA code_02F7BE
} >
]

code_02F788 {
    COP [branch_party_slot] ( &code_02F790, &code_02F7BE, &code_02F7A7 )
}

code_02F790 {
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02F79F )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F79F {
    COP [swap_prev_start] ( &code_02F7BE )
    COP [swap_prev_exec]
    BRA code_02F788
}

code_02F7A7 {
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02F7B6 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F7B6 {
    COP [swap_next_start] ( &code_02F7BE )
    COP [swap_next_exec]
    BRA code_02F788
}

code_02F7BE {
    COP [face_toward]
    COP [rng_tick]
    LDA $052A
    LSR 
    BCS loc_02F7CE
    COP [branch_party_near] ( #$0080, &code_02F7DA )

  loc_02F7CE:
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @code_02F850 )
    BRA loc_02F7E8
}

code_02F7DA {
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F83F, #$0030, #$0000 )

  loc_02F7E8:
    COP [branch_party_slot] ( &code_02F82D, &code_02F7F0, &code_02F82D )
}

code_02F7F0 {
    LDA $052C
    AND #$0003
    BEQ code_02F82D
    LSR 
    BCS loc_02F80B
    COP [swap_prev_start] ( &code_02F803 )
    COP [swap_prev_exec]
    BRA loc_02F81B
}

code_02F803 {
    COP [swap_next_start] ( &code_02F82D )
    COP [swap_next_exec]
    BRA loc_02F81B

  loc_02F80B:
    COP [swap_next_start] ( &code_02F813 )
    COP [swap_next_exec]
    BRA loc_02F81B
}

code_02F813 {
    COP [swap_prev_start] ( &code_02F82D )
    COP [swap_prev_exec]
    BRA loc_02F81B

  loc_02F81B:
    COP [party_step_start] ( #08, &code_02F828 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F828 {
    COP [face_toward]
    JMP $&code_02F778
}

code_02F82D {
    COP [party_step_start] ( #88, &code_02F83A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F83A {
    COP [face_toward]
    JMP $&code_02F778
}

code_02F83F {
    COP [init_party_render] ( #$0020, #$2050, #00 )
    COP [queue_sfx_3] ( #1A )
    COP [set_anim_vx] ( #07, #0F )
    COP [anim_until_interact_destroy]
    RTL 
}

code_02F850 {
    COP [init_party_render] ( #$2020, #$0008, #01 )
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [set_sprmap_render] ( #04, @spritemap_138000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}