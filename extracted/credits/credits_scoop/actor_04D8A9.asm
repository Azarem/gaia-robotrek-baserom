?BANK 04

---------------------------------------------

actor_04D8A9 [
  actor < #00, #00, #48, #00, #00, {

  code_04D8AE:
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vy] ( #05, #09, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    INC $09C0
    COP [spawn_render_child] ( @code_04D943 )
    COP [spawn_render_child] ( @code_04D94B )
    COP [spawn_render_child] ( @code_04D953 )
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04D8FB
    RTL 

  loc_04D8FB:
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
} >
]

code_04D90D {
    COP [walk_to_x] ( #07, #01, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04D90D

  loc_04D91A:
    COP [walk_to_y] ( #04, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D91A

  loc_04D927:
    COP [walk_to_x] ( #07, #01, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D927

  loc_04D934:
    COP [walk_to_y] ( #04, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D934

  loc_04D941:
    BRA code_04D90D
}

code_04D943 {
    COP [spawn_child] ( #42, #00 )
    COP [child_wait]
    BRA code_04D943
}

code_04D94B {
    COP [spawn_child] ( #43, #00 )
    COP [child_wait]
    BRA code_04D94B
}

code_04D953 {
    COP [delay_frames] ( #$0078 )

  loc_04D957:
    LDA #$0001
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0001 )
    BRA loc_04D957
}