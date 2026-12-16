---------------------------------------------

actor_07DC5A [
  actor < #02, #00, #49, #00, #00, {

  code_07DC5F:
    COP [gate_flag] ( #$807F )
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [screen_shake] ( #01, #10, #20, #E0, #20, #C0, #20, #E0, #20, #C0 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vx] ( #06, #05, #12 )
    COP [wait_anim_frames]

  loc_07DC80:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8004, &code_07DCB4 )
    COP [branch_if_flags] ( #$1002, #$0005, &code_07DC95 )
    BRA loc_07DC80
} >
]

code_07DC95 {
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8005 )
    BRA loc_07DC80
}

code_07DCB4 {
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #02, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$807F )
    COP [delay_frames] ( #$0064 )
    COP [request_map] ( #$006E, #04, #00, #08, #0B )
    COP [mark_resume]
    RTL 
}