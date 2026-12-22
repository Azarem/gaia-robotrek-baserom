?BANK 0C

---------------------------------------------

actor_0CBBA5 [
  actor < #00, #00, #49, #00, #00, {

  code_0CBBAA:
    COP [gate_flag] ( #$8146 )
    COP [branch_if_flag] ( #$815E, &code_0CBBDE )
    COP [solid_on]
    COP [set_interact] ( &code_0CBBF4 )
} >
]

code_0CBBBA {
    COP [wait_facing] ( &code_0CBBBA )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CBBBA
}

code_0CBBC5 {
    COP [walk_to_y] ( #04, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CBBC5

  loc_0CBBD2:
    COP [set_flag] ( #$815E )
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FF50 )
}

code_0CBBDE {
    COP [teleport_xy_facing] ( #2A, #19, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0CBC12 )
}

code_0CBBE9 {
    COP [wait_facing] ( &code_0CBBE9 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0CBBE9
}

code_0CBBF4 {
    COP [branch_if_focus_id] ( #4D, &code_0CBC1D )
    COP [branch_if_flag] ( #$815D, &code_0CBC04 )
    COP [show_dialog] ( &string_0CBC22 )
    RTL 
}

code_0CBC04 {
    COP [show_dialog] ( &string_0CBC49 )
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0CBBC5 )
    RTL 
}

code_0CBC12 {
    COP [branch_if_companions] ( #$0002, &code_0CBC1D )
    COP [show_dialog] ( &string_0CBC61 )
    RTL 
}

code_0CBC1D {
    COP [show_dialog] ( &string_0CBD31 )
    RTL 
}

string_0CBC22 `[DEF][TPL:4][NAM:0]![N]Please! Do something[N]about these mice!![END]`

string_0CBC49 `[DEF][TPL:4]What?[N][PAU:1E]There's a mouse hole!?[END]`

string_0CBC61 `[DEF][TPL:4]By a mouse hole...[FIN]Where am I?[N]It smells bad in here,[N]and there are mice...[PAU:1E][N]This is not the time![FIN]I heard![N][PAU:1E]The next target of the[N]Fortress is Quintenix...[N]my planet![FIN]We have to get out![N][PAU:1E]But [PAU:1E]what to do?![PAU:1E][N]That's an elevator,[N]but it's not moving![END]`

string_0CBD31 `[DEF][TPL:4][DLY:1]Oh, mouse![N]Don't come near me!![DLY:0][END]`