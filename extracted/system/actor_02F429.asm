?INCLUDE 'unk36_list_10D000'

---------------------------------------------

actor_02F429 [
  actor < #00, #00, #42, #24, #00, {

  code_02F42E:
    STX $0A0E
    COP [spawn_render_child] ( @code_02F51F )
} >
]

code_02F436 {
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02F436

  loc_02F43C:
    COP [branch_party_slot] ( &code_02F444, &code_02F454, &code_02F44C )
}

code_02F444 {
    COP [swap_prev_start] ( &code_02F454 )
    COP [swap_prev_exec]
    BRA loc_02F43C
}

code_02F44C {
    COP [swap_next_start] ( &code_02F454 )
    COP [swap_next_exec]
    BRA loc_02F43C
}

code_02F454 {
    COP [face_toward]
    COP [party_step_start] ( #03, &code_02F463 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F463 {
    COP [branch_party_slot] ( &code_02F46B, &code_02F47B, &code_02F473 )
}

code_02F46B {
    COP [swap_prev_start] ( &code_02F47B )
    COP [swap_prev_exec]
    BRA loc_02F43C
}

code_02F473 {
    COP [swap_next_start] ( &code_02F47B )
    COP [swap_next_exec]
    BRA loc_02F43C
}

code_02F47B {
    COP [face_toward]
    COP [party_step_start] ( #03, &code_02F48A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F48A {
    COP [rng_tick]
    LDA $052A
    LSR 
    BCS loc_02F4A3
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @code_02F53F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_02F4B1

  loc_02F4A3:
    COP [spawn_render_child_offset] ( @code_02F550, #$0018, #$0000 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]

  loc_02F4B1:
    COP [branch_party_slot] ( &code_02F4D1, &code_02F4B9, &code_02F4C1 )
}

code_02F4B9 {
    COP [rng_tick]
    LDA $052A
    LSR 
    BCS code_02F4D1
}

code_02F4C1 {
    COP [swap_prev_start] ( &code_02F4C9 )
    COP [swap_prev_exec]
    BRA code_02F4E1
}

code_02F4C9 {
    COP [swap_next_start] ( &code_02F4E1 )
    COP [swap_next_exec]
    BRA code_02F4E1
}

code_02F4D1 {
    COP [swap_next_start] ( &code_02F4D9 )
    COP [swap_next_exec]
    BRA code_02F4E1
}

code_02F4D9 {
    COP [swap_prev_start] ( &code_02F4E1 )
    COP [swap_prev_exec]
    BRA code_02F4E1
}

code_02F4E1 {
    COP [toggle_facing]
    COP [tile_scan_classify] ( #00, &code_02F50B )
    LDA $30
    COP [face_toward]
    COP [branch_party_near] ( #$0060, &code_02F4FB )
    LDA $052A
    LSR 
    BCS code_02F4FB
    JMP $&code_02F436
}

code_02F4FB {
    COP [party_step_start] ( #88, &code_02F436 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    JMP $&code_02F436
}

code_02F50B {
    COP [toggle_facing]
    COP [party_step_start] ( #08, &code_02F436 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
    COP [face_toward]
    JMP $&code_02F436
}

code_02F51F {
    LDA #$&unk36_list_10D000
    STA $7F2002, X
    LDA #$&loc_02F53C
    STA $7F2006, X
    LDA #$*loc_02F53C
    STA $7F2008, X

  loc_02F534:
    COP [spawn_child] ( #10, #01 )
    COP [child_wait]
    BRA loc_02F534

  loc_02F53C:
    COP [destroy_self]
    RTL 
}

code_02F53F {
    COP [init_party_render] ( #$0020, #$2050, #00 )
    COP [queue_sfx_3] ( #1A )
    COP [set_anim_vx] ( #07, #0F )
    COP [anim_until_interact_destroy]
    RTL 
}

code_02F550 {
    COP [delay_frames] ( #$0020 )
    COP [init_party_render_sfx] ( #01, #08, #07, #21 )
    COP [anim_until_interact_destroy]
    RTL 
}