---------------------------------------------

actor_069867 [
  actor < #10, #00, #49, #00, #10, {

  code_06986C:
    COP [mask_input] ( #$FFF0 )
    COP [branch_if_at_xy_facing] ( #19, #22, #00, &code_0698E6 )
    COP [branch_if_at_xy_facing] ( #19, #1C, #01, &code_06990B )

  code_06987E:
    COP [unmask_input] ( #$FFF0 )
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #01, #00 )
    COP [mark_resume]
    LDA #$1000
    TSB $08
    COP [branch_if_near] ( #00, #00, #FF, #00, #00, &code_06989F )
    LDA #$1000
    TRB $08
} >
]

code_06989F {
    COP [branch_if_rel_xy_facing] ( #00, #00, #00, &code_0698CA )
    COP [branch_if_rel_xy_facing] ( #00, #00, #01, &code_0698AE )
    RTL 
}

code_0698AE {
    COP [mask_input] ( #$FFF0 )
    LDA #$1000
    TSB $08
    COP [start_screen_effect_vy] ( #01, #01, #30, #02 )
    COP [set_anim_spd_vy] ( #10, #30, #02 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$0020 )
    BRA code_06987E
}

code_0698CA {
    COP [mask_input] ( #$FFF0 )
    LDA #$1000
    TSB $08
    COP [start_screen_effect_vy] ( #00, #00, #40, #01 )
    COP [set_anim_spd_vy] ( #10, #40, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$0020 )
    BRA code_06987E
}

code_0698E6 {
    COP [set_flag] ( #$8000 )
    COP [set_flag] ( #$8006 )
    COP [teleport_xy_facing] ( #19, #23, #00 )
    COP [delay_frames] ( #$001E )
    COP [start_screen_effect_vy] ( #00, #00, #40, #01 )
    COP [set_anim_spd_vy] ( #10, #20, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$0020 )
    JMP $&code_06987E
}

code_06990B {
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #19, #1D, #00 )
    COP [delay_frames] ( #$001E )
    COP [start_screen_effect_vy] ( #01, #01, #50, #02 )
    COP [set_anim_spd_vy] ( #10, #30, #02 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$0020 )
    JMP $&code_06987E
}