---------------------------------------------

actor_07CF72 [
  actor < #01, #00, #49, #00, #00, {

  code_07CF77:
    COP [branch_if_flags] ( #$108A, #$008E, &code_07CFC1 )
    COP [gate_flag_expr] ( #$1088, #$808E )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8089, &code_07CF8E )
    RTL 
} >
]

code_07CF8E {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_07CFE9 )
    COP [set_anim_spd_vy] ( #05, #07, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07CFF8 )
    COP [set_flag] ( #$8001 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_07D044 )
    COP [set_flag] ( #$808A )
    COP [request_map] ( #$00B7, #04, #00, #07, #05 )
    COP [mark_resume]
    RTL 
}

code_07CFC1 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #07, #07, #00 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0096 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_07CFE9 `[DEF][N]I've heard that story![END]`

string_07CFF8 `[DEF][TPL:4]Interesting![FIN][PAL:0]A [PAL:3]Pretty Girl[PAL:0] is to be[N]sacrificed,[N]but there aren't any here![END]`

string_07D044 `[DEF]Wait! [PAU:14]Did you hear?[FIN]Mint has[N]volunteered to be the[N]sacrifice! We'll find out[N]what the Deity really is![FIN][NAM:0].[N][PAU:14]You should go along. Why[N]the long face? You think[N]she should go alone?[END]`