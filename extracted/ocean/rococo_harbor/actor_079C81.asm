---------------------------------------------

actor_079C81 [
  actor < #00, #00, #49, #00, #00, {

  code_079C86:
    COP [gate_flag_expr] ( #$116C, #$809F )
    COP [branch_if_flag] ( #$816A, &code_079CA8 )
    COP [teleport_xy_facing] ( #26, #17, #03 )
    COP [solid_on]
    COP [set_interact] ( &code_079CE0 )

  code_079C9D:
    COP [wait_facing] ( &code_079C9D )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_079C9D
} >
]

code_079CA8 {
    COP [solid_on]
    COP [set_interact] ( &code_079CF6 )
    COP [branch_if_flag] ( #$0328, &code_079C9D )

  code_079CB4:
    COP [wait_facing] ( &code_079CB4 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_079CB4

  code_079CBF:
    COP [solid_off]
    STZ $30

  loc_079CC3:
    COP [walk_seeks] ( #01, #03, #04, #11 )
    COP [wait_anim_done]
    BRA loc_079CC3

  loc_079CCD:
    COP [walk_to_y] ( #04, #11, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_079CCD

  loc_079CDA:
    COP [unmask_input] ( #$FFF0 )
    BRA code_079CA8
}

code_079CE0 {
    COP [show_dialog] ( &string_079CFB )
    COP [show_dialog] ( &string_079D34 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$816A )
    COP [set_resume] ( @code_079CBF )
    RTL 
}

code_079CF6 {
    COP [show_dialog] ( &string_079D34 )
    RTL 
}

string_079CFB `[DEF]I'm the South Isle guide![N]You're lucky![N]It's is a great place![N]I'll guide you![NXT]`

string_079D34 `[DEF]Take this boat![N]It goes to South Isle![N]Come on! Come on![END]`