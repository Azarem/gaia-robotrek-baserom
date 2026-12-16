---------------------------------------------

actor_099DEE [
  actor < #00, #00, #69, #80, #00, {

  code_099DF3:
    COP [set_interact] ( &code_099E12 )
    COP [yield]
    RTL 
} >
]

code_099DFA {
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #26, #04, #02 )
    COP [delay_frames] ( #$0010 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_099E12 {
    COP [branch_if_flag] ( #$80A4, &code_099E1D )
    COP [show_dialog] ( &string_099E4A )
    RTL 
}

code_099E1D {
    COP [branch_if_flag] ( #$80A5, &code_099E28 )
    COP [show_dialog] ( &string_099E88 )
    RTL 
}

code_099E28 {
    COP [branch_if_flag] ( #$80A6, &code_099E3C )
    COP [show_dialog] ( &string_099ECB )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_099DFA )
    RTL 
}

code_099E3C {
    COP [show_dialog] ( &string_099EFF )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_099DFA )
    RTL 
}

string_099E4A `[DEF]Who is it? Outsiders can't[N]come in! You're holding[N]up the work! Get out![END]`

string_099E88 `[DEF]Who is it? Catering?[N]What? No, it's not.[N]Get out! No outsiders[N]allowed here![END]`

string_099ECB `[DEF]Who is it? Catering?[N]Oh, good. I'm hungry.[N]Come in! Come in![END]`

string_099EFF `[DEF]Who is it? Catering?[N]What? You brought a[N]platter? Come in! [END]`