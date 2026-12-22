---------------------------------------------

actor_0ADE01 [
  actor < #00, #00, #49, #00, #00, {

  code_0ADE06:
    COP [branch_if_map] ( #$0109, &code_0ADE37 )
    COP [branch_if_map] ( #$0107, &code_0ADE20 )
    COP [gate_flag_expr] ( #$10F2, #$80F3 )
    COP [solid_on]
    COP [set_interact] ( &code_0ADEA5 )
    BRA code_0ADE2C
} >
]

code_0ADE20 {
    COP [gate_flag_expr] ( #$10F2, #$81C9 )
    COP [solid_on]
    COP [set_interact] ( &code_0ADEB7 )
}

code_0ADE2C {
    COP [wait_facing] ( &code_0ADE2C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0ADE2C
}

code_0ADE37 {
    COP [gate_flag_expr] ( #$20F4, #$037C )
    COP [solid_on]
    COP [set_interact] ( &code_0ADEC9 )
}

code_0ADE43 {
    COP [mark_resume]
    COP [wait_facing] ( &code_0ADE43 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$00F4, &code_0ADE43 )
    COP [branch_if_y_facing] ( #07, #FF, &code_0ADE5C )
    BRA code_0ADE43
}

code_0ADE5C {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0ADF7E )
    COP [set_flag] ( #$837C )
}

code_0ADE68 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F9FF )
    COP [set_flag] ( #$8353 )

  loc_0ADE79:
    COP [walk_to_y] ( #05, #12, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADE79

  loc_0ADE86:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0ADE8D {
    COP [walk_to_y] ( #05, #12, #31 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0ADE8D

  loc_0ADE9A:
    COP [set_flag] ( #$81C9 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0ADEA5 {
    COP [show_dialog] ( &string_0ADED2 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$80F3 )
    COP [set_resume] ( @code_0ADE68 )
    RTL 
}

code_0ADEB7 {
    COP [show_dialog] ( &string_0ADED2 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8000 )
    COP [set_resume] ( @code_0ADE8D )
    RTL 
}

code_0ADEC9 {
    COP [show_dialog] ( &string_0ADEE9 )
    COP [set_flag] ( #$80F4 )
    RTL 
}

string_0ADED2 `[DEF][TPL:2][NAM:0], this way.[N][PAU:1E]Hurry![END]`

string_0ADEE9 `[DEF][TPL:2][NAM:0], are you OK?[N][PAU:1E]I will destroy the[N]Laser in this room.[FIN]You push the[N][PAL:2]Waterway Drain Switch[PAL:0][N]in the ↓ room.[FIN]The path to the[N][PAL:2]Tower[PAL:0] where Blackmore[N]is lies there.[END]`

string_0ADF7E `[DEF][TPL:2][NAM:0].[N][PAU:3C]I'm counting on you.[END]`