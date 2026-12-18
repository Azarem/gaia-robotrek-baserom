?BANK 06

?INCLUDE 'actor_06BAD7'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06B917 [
  actor < #00, #00, #49, #00, #01, {

  code_06B91C:
    COP [gate_flag] ( #$817E )
    COP [encounter_gate] ( #$0000, #$0001, @code_06B9A2, @code_06B98E )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$807B, &code_06B98E )
    COP [teleport_xy_facing] ( #16, #05, #01 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0005 )
    COP [set_anim_spd] ( #03, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &actor_06BAD7.string_06BD45 )
    COP [set_flag] ( #$8004 )
    COP [set_anim_spd] ( #02, #1E )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #0C )
    COP [set_anim_spd_vy] ( #02, #20, #03 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8003 )
} >
]

code_06B98E {
    COP [solid_on_at] ( #FD, #FE )
    COP [solid_on_at] ( #FE, #FE )
    COP [solid_on_at] ( #FF, #FE )
    COP [solid_on_at] ( #00, #FE )
    COP [solid_on_at] ( #01, #FE )
}

code_06B9A2 {
    COP [set_interact] ( &code_06B9F8 )
    COP [solid_on]

  loc_06B9A8:
    COP [branch_if_flag] ( #$817E, &code_06B9B5 )
    COP [set_anim] ( #16 )
    COP [wait_anim_done]
    BRA loc_06B9A8
}

code_06B9B5 {
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd] ( #00, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #3C )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06BA13 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_06BA26 )
    COP [solid_off]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #0A, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_06B9F8 {
    COP [show_dialog] ( &string_06B9FD )
    RTL 
}

string_06B9FD `[DEF]Ah![N]I... [PAU:1E]I can't move![END]`

string_06BA13 `[DFT]I.... [PAU:1E]I can move![END]`

string_06BA26 `[DFT]Thank you for saving me.[N]That was a narrow escape.[FIN][TPL:0] is the key. I[N]was told that if I bring[N]it, I can be the leader of[N]the Hackers, but...[FIN]I'm quitting the Hackers[N]and going to look[N]for the simple life.[N][PAU:1E]Well, thank you.[END]`