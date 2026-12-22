---------------------------------------------

actor_098ABA [
  actor < #00, #00, #68, #00, #00, {

  code_098ABF:
    COP [gate_flag_expr] ( #$1087, #$808B )
} >
]

code_098AC5 {
    COP [yield]
    COP [solid_on_at] ( #00, #00 )
    COP [branch_if_at_xy_facing] ( #08, #15, #FF, &code_098ADA )
    COP [branch_if_flag] ( #$808B, &code_098AE6 )
    BRA code_098AC5
}

code_098ADA {
    COP [branch_if_pad_clear] ( #$0800, &code_098AC5 )
    COP [show_dialog] ( &string_098AED )
    BRA code_098AC5
}

code_098AE6 {
    COP [solid_off_at] ( #00, #00 )
    COP [destroy_self]
    RTL 
}

string_098AED `[DEF]Hey, hey.[N]I'm still cleaning there.[N]You can't come in.[END]`