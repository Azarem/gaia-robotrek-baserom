---------------------------------------------

actor_069061 [
  actor < #00, #00, #49, #00, #00, {

  code_069066:
    COP [gate_flag] ( #$8030 )
    COP [set_flag] ( #$81CE )
    COP [set_focus_bind] ( #$004A, #$0001 )
    COP [set_interact] ( &code_0691AF )

  code_069078:
    COP [branch_if_rel_xy_facing] ( #00, #FF, #FF, &code_0690C1 )
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_0690A8 )
    COP [solid_on]
    COP [wait_facing] ( &code_069078 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #7F, #$0507, #$1C0D, &code_0690A0 )
    COP [set_flag] ( #$0001 )
    BRA code_069078
} >
]

code_0690A0 {
    COP [branch_if_flag] ( #$8001, &code_0690DA )
    BRA code_069078
}

code_0690A8 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [start_screen_effect_vx] ( #00, #00, #10, #01 )
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FF50 )
    BRA code_069078
}

code_0690C1 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [start_screen_effect_vy] ( #00, #00, #20, #01 )
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FF50 )
    BRA code_069078
}

code_0690DA {
    COP [solid_off]
    COP [repeat_begin] ( #$0006 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vy] ( #04, #11 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #00, #00, #00, #08, &code_06919B )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0007 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #00, #FE, #08, #02, &code_069188 )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #F8, #02, #00, &code_069175 )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vy] ( #04, #11 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #00, #02, #0A, &code_069175 )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0007 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #F8, #FE, #00, #02, &code_069188 )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0006 )
    COP [set_flag] ( #$0001 )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #F8, #02, #00, &code_06919B )
    COP [repeat_yield]
    JMP $&code_069078
}

code_069175 {
    COP [show_dialog] ( &string_0691EA )

  loc_069179:
    COP [walk_to_y] ( #08, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_069179

  loc_069186:
    BRA loc_06918C
}

code_069188 {
    COP [show_dialog] ( &string_0691EA )

  loc_06918C:
    COP [walk_to_x] ( #0A, #02, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06918C

  loc_069199:
    BRA loc_06919F
}

code_06919B {
    COP [show_dialog] ( &string_0691EA )

  loc_06919F:
    COP [walk_to_y] ( #09, #02, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06919F

  loc_0691AC:
    JMP $&code_069078
}

code_0691AF {
    COP [show_dialog] ( &string_0691B4 )
    RTL 
}

string_0691B4 `[DEF]Where did you come from?[N]You can't come in here.[N]Get out! Get out![N][PAU:1E]Get away![END]`

string_0691EA `[DEF][DLY:9]Ah......![DLY:0][END]`