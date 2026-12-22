?BANK 05

?INCLUDE 'actor_05B785'

---------------------------------------------

actor_05F686 [
  actor < #00, #00, #49, #00, #00, {

  code_05F68B:
    COP [gate_flag] ( #$80CC )
    STZ $22
    COP [branch_if_flag] ( #$834C, &code_05F72C )
    COP [teleport_xy_facing] ( #07, #26, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05F73F )
} >
]

code_05F6A2 {
    COP [mark_resume]
    COP [wait_facing] ( &code_05F6A2 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05F6A2
}

code_05F6AF {
    LDA #$0100
    TSB $08
}

code_05F6B4 {
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #07, #26, #01, &code_05F6C4 )
    BRA code_05F6B4
}

code_05F6C4 {
    COP [branch_if_flags] ( #$2001, #$0002, &code_05F6EF )
    COP [branch_if_flag] ( #$8001, &code_05F6D4 )
    BRA code_05F6B4
}

code_05F6D4 {
    COP [branch_if_pad_clear] ( #$0800, &code_05F6B4 )
    COP [show_dialog] ( &string_05F832 )
    INC $22
    LDA $22
    CMP #$0003
    BEQ loc_05F6E9
    BRA code_05F6B4

  loc_05F6E9:
    COP [set_flag] ( #$8002 )
    BRA code_05F6B4
}

code_05F6EF {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F5FF )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #01, #2F, #07, #24 )
    COP [delay_frames] ( #$003C )
    COP [solid_off]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05F80A )
    COP [set_flag] ( #$834C )
    LDA #$0100
    TSB $08
    COP [unmask_input] ( #$FF50 )
}

code_05F72C {
    COP [solid_on]
    COP [set_interact] ( &code_05F75C )
}

code_05F732 {
    COP [mark_resume]
    COP [wait_facing] ( &code_05F732 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05F732
}

code_05F73F {
    COP [branch_if_companions] ( #$0002, &actor_05B785.code_05B872 )
    COP [show_dialog] ( &string_05F767 )
    COP [set_flag] ( #$8001 )
    COP [set_interact] ( &code_05F757 )
    COP [set_resume] ( @code_05F6AF )
    RTL 
}

code_05F757 {
    COP [show_dialog] ( &string_05F7C4 )
    RTL 
}

code_05F75C {
    COP [branch_if_companions] ( #$0002, &actor_05B785.code_05B872 )
    COP [show_dialog] ( &string_05F80A )
    RTL 
}

string_05F767 `[DEF][TPL:7]The door is shut.[N]It was open before.[FIN]It looks pretty old.[N]If we both push, it[N]will probably open.[N][PAU:1E]OK?[PAU:2A] Push![END]`

string_05F7C4 `[DEF][TPL:7]Hey, are you pushing?[FIN]Feels like I'm doing[N]all the work! Put some[N]weight into it![N][END]`

string_05F80A `[DEF][TPL:7]I'll stand guard here.[N]You go in.[N]Go get 'em![END]`

string_05F832 `[DEF][TPL:7][N]U-u-u-h-h-nnnn![END]`