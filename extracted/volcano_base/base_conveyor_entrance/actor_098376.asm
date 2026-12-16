---------------------------------------------

actor_098376 [
  actor < #00, #00, #49, #00, #00, {

  code_09837B:
    COP [gate_flag] ( #$80B0 )
    COP [solid_on]
    COP [set_interact] ( &code_098392 )

  code_098385:
    COP [mark_resume]
    COP [wait_facing] ( &code_098385 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_098385
} >
]

code_098392 {
    COP [branch_if_companions] ( #$0002, &code_0983A6 )
    COP [show_dialog] ( &string_0983AB )
    COP [set_interact] ( &code_0983A1 )
    RTL 
}

code_0983A1 {
    COP [show_dialog] ( &string_0983AB )
    RTL 
}

code_0983A6 {
    COP [show_dialog] ( &string_098453 )
    RTL 
}

string_0983AB `[DEF]Did you get an invitation,[N]too? The tour's changed[N]a little. This is the[N]Factory Experience Tour![END]`

string_098403 `[DEF]I wonder what we're[N]making? And if we get[N]bored here, do we[N]go on to the next tour?[END]`

string_098453 `[DEF]A mouse? Here?[END]`