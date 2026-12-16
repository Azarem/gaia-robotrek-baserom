---------------------------------------------

actor_07DE2B [
  actor < #00, #00, #49, #00, #00, {

  code_07DE30:
    COP [gate_flag] ( #$8085 )

  loc_07DE34:
    COP [set_interact] ( &code_07DE71 )
    COP [branch_if_flag] ( #$808C, &code_07DE47 )
    COP [teleport_xy_facing] ( #0A, #0F, #00 )
    COP [set_interact] ( &code_07DE76 )
} >
]

code_07DE47 {
    COP [solid_on]

  code_07DE49:
    COP [wait_facing] ( &code_07DE49 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07DE49

  code_07DE54:
    COP [solid_off]

  loc_07DE56:
    COP [walk_to_y] ( #04, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07DE56

  loc_07DE63:
    COP [unmask_input] ( #$FFF0 )
    COP [set_flag] ( #$808C )
    COP [set_flag] ( #$0001 )
    BRA loc_07DE34
}

code_07DE71 {
    COP [show_dialog] ( &string_07DE84 )
    RTL 
}

code_07DE76 {
    COP [show_dialog] ( &string_07DE84 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_07DE54 )
    RTL 
}

string_07DE84 `[DEF]The Volcano's down there.[N]The Volcano is fun![N]You'll have to go on[N]alone, I'll wait here![END]`