---------------------------------------------

actor_08A802 [
  actor < #00, #00, #49, #00, #00, {

  code_08A807:
    COP [gate_flag_expr] ( #$1154, #$812F )
    COP [solid_on_at] ( #00, #0C )
} >
]

code_08A811 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #07, #1C, #FF, &code_08A81F )
    BRA code_08A811
}

code_08A81F {
    COP [branch_if_pad_clear] ( #$0400, &code_08A811 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$812F )
    COP [show_dialog] ( &string_08A876 )
    COP [delay_frames] ( #$000A )

  loc_08A835:
    COP [walk_to_y] ( #04, #11, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A835

  loc_08A842:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [start_screen_effect] ( #01, #01, #10 )
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_08A885 )
    COP [show_dialog] ( &string_08A962 )
    COP [solid_off_at] ( #00, #02 )
    COP [unmask_input] ( #$FF50 )
    COP [solid_on]
    COP [set_interact] ( &code_08A871 )
}

code_08A866 {
    COP [wait_facing] ( &code_08A866 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08A866
}

code_08A871 {
    COP [show_dialog] ( &string_08A962 )
    RTL 
}

string_08A876 `[DEF][N][NAM:0], [N][PAU:14]wait.[END]`

string_08A885 `[DEF][TPL:E]Uhmmm...[N][PAU:A]Have you seen the room[N][PAU:A]where I was arrested...[FIN][PAL:2]Where I was arrested[PAL:0][N][PAU:A]is a computer.[N][PAU:A][PAL:2]A Special Password[PAU:A][PAL:0][N]is needed to get in.[FIN]I remember what Gateau[N]used.[N][PAU:A][NAM:0], to help you[N]I'll tell you what it is.[FIN] [NAM:0] learns the [N][PAL:2] Special Password[PAL:0]![NXT]`

string_08A962 `[DEF][TPL:E]Please [PAU:A]take care.[N][PAU:A]Come back [PAU:A]safely.[END]`