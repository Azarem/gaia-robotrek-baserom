---------------------------------------------

actor_07D6F3 [
  actor < #00, #00, #49, #00, #00, {

  code_07D6F8:
    COP [gate_flag_expr] ( #$108A, #$8092 )
    COP [set_flag] ( #$8000 )
    COP [branch_if_map] ( #$007E, &code_07D733 )
    COP [set_anim_spd_vx] ( #07, #03, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #06, #11 )
    COP [wait_anim_frames]
    LDA #$0001
    STA $0608
    LDA #$01C0
    STA $060A
    LDA #$0140
    STA $060C
    COP [request_map] ( #$007E, #04, #00, #12, #18 )
    COP [mark_resume]
    RTL 
} >
]

code_07D733 {
    COP [set_anim_spd_vx] ( #08, #04, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #08, #07, #11 )
    COP [wait_anim_frames]
    LDA #$0001
    STA $0608
    LDA #$01C0
    STA $060A
    LDA #$0140
    STA $060C
    COP [request_map] ( #$00B0, #04, #00, #10, #1F )
    COP [mark_resume]
    RTL 
}