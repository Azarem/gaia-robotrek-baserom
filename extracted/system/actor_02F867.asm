---------------------------------------------

actor_02F867 [
  actor < #00, #00, #42, #24, #00, {

  loc_02F86C:
    COP [player_idle]
    COP [wait_anim_done]
    BRA loc_02F86C

  loc_02F872:
    COP [branch_party_slot] ( &code_02F87A, &code_02F88A, &code_02F882 )
} >
]

code_02F87A {
    COP [swap_prev_start] ( &code_02F88A )
    COP [swap_prev_exec]
    BRA loc_02F872
}

code_02F882 {
    COP [swap_next_start] ( &code_02F88A )
    COP [swap_next_exec]
    BRA loc_02F872
}

code_02F88A {
    COP [face_toward]
    COP [party_step_start] ( #04, &code_02F899 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [party_step_tick]
}

code_02F899 {
    COP [branch_party_near] ( #$0100, &code_02F8A1 )
    BRA loc_02F86C
}

code_02F8A1 {
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02F8B1, #$0020, #$0000 )
    BRA loc_02F86C
}

code_02F8B1 {
    COP [init_party_render] ( #$0020, #$2050, #00 )
    COP [queue_sfx_3] ( #22 )
    COP [set_anim_vx] ( #06, #0F )
    COP [anim_until_interact_destroy]
    RTL 
}