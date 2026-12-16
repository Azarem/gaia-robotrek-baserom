---------------------------------------------

actor_07DB54 [
  actor < #02, #00, #49, #00, #00, {

  code_07DB59:
    COP [gate_flag] ( #$807F )
    COP [set_flag] ( #$8321 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vx] ( #06, #05, #12 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8001 )

  loc_07DB70:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1002, #$0004, &code_07DB7F )
    BRA loc_07DB70
} >
]

code_07DB7F {
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07DBA6 )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$8004 )
    BRA loc_07DB70
}

string_07DBA6 `[DEF][TPL:2]Flavon,[N]You run. I'll take[N]care of him.[FIN][TPL:F]But... but...[FIN][TPL:2]Wah ha ha. I'm an inventor![FIN]I'm preparing a couple of[N]things that would help[N]at a time like this.[FIN]Well,[PAU:1E] get back, it's[N]dangerous. I can[N]take care of them.[END]`