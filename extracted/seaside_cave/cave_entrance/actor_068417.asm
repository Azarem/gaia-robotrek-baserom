---------------------------------------------

actor_068417 [
  actor < #00, #00, #49, #00, #00, {

  code_06841C:
    COP [branch_if_flags] ( #$1033, #$0035, &code_068496 )
    COP [gate_flag_expr] ( #$1024, #$8026 )
    COP [solid_on]
    COP [set_interact] ( &code_0684AC )

  code_068430:
    COP [branch_if_flag] ( #$8006, &code_068441 )
    COP [wait_facing] ( &code_068430 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_068430
} >
]

code_068441 {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #11 )
    COP [wait_anim_frames]
    COP [solid_on]
    COP [solid_on_at] ( #00, #05 )

  code_068450:
    COP [branch_if_flag] ( #$8004, &code_068479 )
    COP [wait_facing] ( &code_068450 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #08, #1C, #FF, &code_068468 )
    BRA code_068450
}

code_068468 {
    COP [branch_if_pad_clear] ( #$0400, &code_068450 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06855D )
    BRA code_068450
}

code_068479 {
    COP [branch_if_flag] ( #$8005, &code_068486 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_068479
}

code_068486 {
    COP [solid_off_at] ( #00, #05 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #02, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

code_068496 {
    COP [teleport_xy_facing] ( #09, #18, #03 )
    COP [solid_on]
    COP [set_interact] ( &code_0684C0 )

  code_0684A1:
    COP [wait_facing] ( &code_0684A1 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0684A1
}

code_0684AC {
    COP [branch_if_flag] ( #$8003, &code_0684BB )
    COP [show_dialog] ( &string_068592 )
    COP [set_flag] ( #$8003 )
    RTL 
}

code_0684BB {
    COP [show_dialog] ( &string_0685D2 )
    RTL 
}

code_0684C0 {
    COP [show_dialog] ( &string_0684CE )
    COP [set_interact] ( &code_0684C9 )
    RTL 
}

code_0684C9 {
    COP [show_dialog] ( &string_068528 )
    RTL 
}

string_0684CE `[DEF]Hey, did you[N]see a bomb around here?[FIN]I thought I'd get it[N]back, but it's empty. If[N]a dangerous thing like[N]that is misused...[END]`

string_068528 `[DEF]Or maybe it was you?![N]Tell the truth, and[N]I might forgive you.[END]`

string_06855D `[DEF]Hey [NAM:0]![N][PAU:1E]Don't be rude!![N][PAU:1E]Look at the invention[N]before you go![END]`

string_068592 `[DEF]Oh, you again![N]Right now the inventor[N]is helping to find[N]the lost children.[END]`

string_0685D2 `[DEF]They're both inventors,[N]but there's a lot of [N]difference between them![N]Wah ha ha![END]`