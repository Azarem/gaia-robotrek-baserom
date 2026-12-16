---------------------------------------------

actor_07E2C7 [
  actor < #01, #00, #49, #00, #00, {

  code_07E2CC:
    COP [gate_flag_expr] ( #$1097, #$8098 )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #17, #33, #FF, &code_07E2DC )
    RTL 
} >
]

code_07E2DC {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_07E33B )
    COP [delay_frames] ( #$0014 )
    COP [set_anim_spd_vy] ( #09, #08, #02 )
    COP [wait_anim_frames]
    COP [start_screen_effect] ( #00, #00, #02 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07E362 )
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [start_screen_effect_vx] ( #00, #00, #10, #01 )
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #02, #02 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8098 )
    COP [destroy_self]
    RTL 
}

string_07E33B `[DEF]Ha ha ha.[N]At long last.[N]You've made progress![END]`

string_07E362 `[DEF][TPL:5]Tough, wasn't it?[N][PAU:14]Oh, yeah, it's called[N]the inventor's egg.[FIN]Well, you're looking[N]for a fabulous[N]ancient invention?[FIN]How could a youngster[N]like you find it?[N]Give up![FIN]I'll study the scientific[N]power, and brush up on[N]my great inventing skill![N]Nobody bother me![FIN]Got it? Now[N]get out![N]You're bothering me![END]`