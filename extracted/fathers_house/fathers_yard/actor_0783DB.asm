---------------------------------------------

actor_0783DB [
  actor < #00, #00, #49, #00, #00, {

  code_0783E0:
    COP [gate_flag_expr] ( #$1048, #$804A )
    COP [solid_on]
    COP [set_interact] ( &code_07852A )

  code_0783EC:
    COP [branch_if_flag] ( #$8049, &code_078502 )
    COP [branch_if_flags] ( #$1001, #$0002, &code_078405 )
    COP [wait_facing] ( &code_0783EC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0783EC
} >
]

code_078405 {
    COP [solid_off]
    COP [branch_if_at_xy_facing] ( #0A, #0F, #FF, &code_07841C )
    COP [branch_if_at_xy_facing] ( #09, #10, #FF, &code_07846C )
    COP [branch_if_at_xy_facing] ( #08, #0F, #FF, &code_0784B5 )
}

code_07841C {
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0005 )
    COP [start_screen_effect_vx] ( #06, #02, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0003 )
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    JMP $&code_0784ED
}

code_07846C {
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0004 )
    COP [start_screen_effect_vx] ( #06, #02, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0004 )
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    JMP $&code_0784ED
}

code_0784B5 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0003 )
    COP [start_screen_effect_vx] ( #06, #02, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0003 )
    COP [start_screen_effect_vy] ( #05, #01, #01, #02 )
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [repeat_yield]
}

code_0784ED {
    COP [start_screen_effect] ( #00, #00, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07853C )
    COP [set_flag] ( #$8002 )
    JMP $&code_0783EC
}

code_078502 {
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07853C )
    COP [set_anim_spd_vy] ( #08, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #02, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$804A )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_07852A {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_07853C )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8001 )
    RTL 
}

string_07853C `[DEF][TPL:6]Meow!![END]`