---------------------------------------------

actor_06B52E [
  actor < #00, #00, #69, #00, #00, {

  code_06B533:
    COP [gate_flag_expr] ( #$1349, #$8348 )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$8078, &code_06B5DD )
    COP [delay_frames] ( #$003C )

  code_06B547:
    COP [queue_sfx_3] ( #07 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$000B )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [yield]
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vy] ( #00, #50, #01 )
    COP [wait_anim_frames]
    COP [spawn_render_child_xy_flags] ( @code_06B547, #$0188, #$0150, #$0800 )
    COP [gosub] ( &code_06B67D )
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vx] ( #00, #50, #02 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06B67D )
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vy] ( #00, #50, #02 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06B67D )
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vx] ( #00, #50, #01 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06B67D )
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vx] ( #00, #50, #01 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06B67D )
    COP [branch_if_flag] ( #$8001, &code_06B5DD )
    COP [set_anim_spd_vy] ( #00, #50, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8001 )
    COP [gosub] ( &code_06B67D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
} >
]

code_06B5DD {
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$002E )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    COP [teleport_xy_facing] ( #18, #1A, #00 )
    LDA #$2000
    TRB $06
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8001 )
    COP [wait_flag] ( #$0002 )
    COP [branch_if_flags] ( #$2078, #$0077, &code_06B63F )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [queue_sfx_2] ( #0C )
    COP [start_screen_effect_vy] ( #01, #01, #20, #01 )
    COP [set_flag] ( #$8078 )
    COP [set_flag] ( #$8185 )
    COP [mark_resume]
    RTL 
}

code_06B63F {
    COP [set_flag] ( #$8003 )
    COP [wait_flag] ( #$0004 )
    COP [show_dialog] ( &string_06B6E4 )
    COP [queue_sfx_2] ( #0B )

  loc_06B64E:
    COP [walk_to_y] ( #01, #10, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B64E

  loc_06B65B:
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #01, #1E, #18, #12 )

  loc_06B665:
    COP [walk_to_y] ( #01, #10, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B665

  loc_06B672:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8348 )
    COP [destroy_self]
    RTL 
}

code_06B67D {
    COP [set_anim_spd] ( #00, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #04 )
    COP [wait_anim_frames]
    COP [return]
}

string_06B69D `[DEF][PAL:3]You still haven't had[N]enough? If you want[N]to join us that much,[N]we'll let you.[END]`

string_06B6E4 `[DEF][PAL:3]What?[PAU:1E] What?[PAU:1E] What?[PAU:1E] A mouse!?[N]Ugh! I can't beat mice![N][PAU:1E]Mamurana!!![PAL:0][END]`