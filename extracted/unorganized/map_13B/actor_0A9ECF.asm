---------------------------------------------

actor_0A9ECF [
  actor < #00, #00, #49, #00, #00, {

  code_0A9ED4:
    COP [gate_flag_expr] ( #$1108, #$810C )
    COP [branch_if_flag] ( #$810A, &code_0A9F38 )
    COP [teleport_xy_facing] ( #07, #0C, #01 )
    LDA #$2000
    TSB $06
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0020 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA $0006, X
    AND #$DFFF
    STA $0006, X
    COP [show_dialog] ( &string_0AA044 )

  loc_0A9F16:
    COP [walk_to_y] ( #05, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9F16

  loc_0A9F23:
    COP [walk_to_x] ( #06, #02, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9F23

  loc_0A9F30:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$810A )
} >
]

code_0A9F38 {
    COP [solid_on]
    COP [set_interact] ( &code_0A9F73 )
}

code_0A9F3E {
    COP [wait_facing] ( &code_0A9F3E )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0A9F3E
}

code_0A9F49 {
    COP [branch_if_flag] ( #$810C, &code_0A9F56 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0A9F49
}

code_0A9F56 {
    COP [walk_to_x] ( #07, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0A9F56

  loc_0A9F63:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9F63

  loc_0A9F70:
    COP [destroy_self]
    RTL 
}

code_0A9F73 {
    COP [branch_if_flag] ( #$8109, &code_0A9F93 )
    COP [branch_if_flag] ( #$0001, &code_0A9F80 )
    RTL 
}

code_0A9F80 {
    COP [branch_if_companions] ( #$0002, &code_0A9FB0 )
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0A9FB5 )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_0A9F93 {
    COP [branch_if_companions] ( #$0002, &code_0A9FB0 )
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0A9FF0 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8005 )
    COP [set_resume] ( @code_0A9F49 )
    RTL 
}

code_0A9FB0 {
    COP [show_dialog] ( &string_0AA057 )
    RTL 
}

string_0A9FB5 `[DEF][TPL:C]He's injured and feverish![N][PAU:1E]Your medicine won't help.[N]I'll take care of it.[END]`

string_0A9FF0 `[DEF][TPL:C]Well, [N]on Choco Robots are[N]common...[FIN]...[PAU:1E]But you weren't afraid[N]of me at all.[N][PAU:1E]Why...?[END]`

string_0AA044 `[DEF][TPL:C]...Ra..[PAU:1E]Rask!![END]`

string_0AA057 `[DEF]Even in that form[N]I still know you.[END]`