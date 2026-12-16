---------------------------------------------

actor_06DC22 [
  actor < #01, #00, #49, #00, #00, {

  code_06DC27:
    COP [branch_if_flags] ( #$1061, #$005B, &code_06DCB8 )
    COP [branch_if_flags] ( #$1059, #$0061, &code_06DC81 )
    COP [gate_flag] ( #$805B )
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #1B, #1A, #02 )
    LDA #$2000
    TSB $06

  code_06DC49:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0B00, &code_06DC49 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [repeat_begin] ( #$0032 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [show_dialog] ( &string_06DD28 )
    COP [unmask_input] ( #$FF50 )
    COP [set_anim_spd_vx] ( #07, #02, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8059 )
} >
]

code_06DC81 {
    COP [solid_on]
    COP [set_interact] ( &code_06DCEB )

  code_06DC87:
    COP [wait_facing] ( &code_06DC87 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #1F, #17, #FF, &code_06DCB2 )
    COP [branch_if_flag] ( #$803B, &code_06DC87 )
    COP [branch_if_in_rect] ( #7F, #$161A, #$161D, &code_06DCA8 )
    BRA code_06DC87
}

code_06DCA8 {
    COP [show_dialog] ( &string_06DCF0 )
    COP [set_flag] ( #$803B )
    BRA code_06DC87
}

code_06DCB2 {
    COP [set_flag] ( #$805A )
    BRA code_06DC87
}

code_06DCB8 {
    COP [branch_if_at_xy_facing] ( #12, #14, #00, &code_06DC81 )
    COP [teleport_xy_facing] ( #12, #18, #01 )
    COP [set_anim_spd_vy] ( #05, #03, #12 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [combat_solid_gate]
    COP [repeat_begin] ( #$0032 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [set_flag] ( #$8001 )
    COP [destroy_self]
    RTL 
}

code_06DCEB {
    COP [show_dialog] ( &string_06DCF0 )
    RTL 
}

string_06DCF0 `[DEF]Please, use this room[N]and get some rest.[N][PAU:1E]Rest as long[N]as you like.[END]`

string_06DD28 `[DEF]Heh heh heh.[N][PAU:1E]Sir.[N]This way, please.[END]`