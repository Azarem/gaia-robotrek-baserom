---------------------------------------------

actor_06DD4C [
  actor < #00, #00, #49, #00, #00, {

  code_06DD51:
    COP [branch_if_flag] ( #$005B, &code_06DD9B )
    COP [gate_flag_expr] ( #$105F, #$8060 )
    LDA #$2000
    TSB $06

  loc_06DD62:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_x_facing] ( #2A, #FF, &code_06DD6F )
    BRA loc_06DD62
} >
]

code_06DD6F {
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #10 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_06DF94 )
    COP [delay_frames] ( #$000A )
    COP [queue_sfx_3] ( #0B )
    COP [delay_frames] ( #$001E )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$8060 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_06DD9B {
    COP [set_flag] ( #$8000 )
    COP [repeat_begin] ( #$0004 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #F8, #02, #00, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0006 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #00, #FE, #08, #02, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$003C )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #F8, #FE, #00, #02, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0007 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #F8, #01, #00, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0005 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #00, #FF, #08, #01, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$003C )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #F8, #FF, #00, #01, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0008 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #F8, #01, #00, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$003C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #00, #01, #08, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0006 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FC, #FF, #00, #01, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$003C )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #00, #FF, #08, #01, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #F8, #01, #00, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [repeat_begin] ( #$003C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #00, #01, #08, &code_06DECC )
    COP [combat_solid_gate]
    COP [repeat_yield]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$001E )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    BRA loc_06DEDF
}

code_06DECC {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06DF00 )
    COP [request_map] ( #$0049, #04, #00, #15, #07 )
    COP [mark_resume]
    RTL 

  loc_06DEDF:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #27, #03, #01, &code_06DEED )
    BRA loc_06DEDF
}

code_06DEED {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06DF33 )
    COP [set_flag] ( #$805B )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_06DF00 `[DEF]Hey......[N][PAU:1E]Please, Sir, you must[N]return to your room.[END]`

string_06DF33 `[DEF]Sir.[N][PAU:1E][PAL:2]Rask [PAL:0]had mentioned[N]someone. Is that him?[FIN][PAL:2][DLY:9]...[DLY:0]I wonder...[N][PAU:1E]Let's have a look at[N]what he can do.[PAL:0][END]`

string_06DF94 `[DEF][PAL:3]Kyaaaaah![PAL:0][END]`