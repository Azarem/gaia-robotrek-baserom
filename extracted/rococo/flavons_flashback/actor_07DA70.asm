---------------------------------------------

actor_07DA70 [
  actor < #03, #00, #49, #00, #00, {

  code_07DA75:
    COP [gate_flag] ( #$807F )
    LDA #$2000
    TSB $06
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$003C )

  loc_07DA86:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1001, #$0003, &code_07DA95 )
    BRA loc_07DA86
} >
]

code_07DA95 {
    LDA #$2000
    TRB $06
    COP [set_anim_spd_vx] ( #0B, #05, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07DAC8 )
    COP [set_flag] ( #$8002 )
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8003 )
    BRA loc_07DA86
}

string_07DAC8 `[DEF]Well, it's Dr.Akihabara[N]and Flavon! It will take[N]both of you to[N]investigate us Hackers![FIN]...Or so he said.[N]If you don't want to[N]get hurt, you'd better[N]come along quietly.[END]`