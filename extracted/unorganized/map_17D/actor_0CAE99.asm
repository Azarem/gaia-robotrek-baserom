---------------------------------------------

actor_0CAE99 [
  actor < #00, #00, #60, #00, #08, {

  code_0CAE9E:
    COP [solid_on]
} >
]

code_0CAEA0 {
    COP [yield]
    COP [branch_if_at_xy_facing] ( #27, #1C, #FF, &code_0CAEAB )
    BRA code_0CAEA0
}

code_0CAEAB {
    COP [branch_if_pad_clear] ( #$0400, &code_0CAEA0 )
    COP [show_dialog] ( &string_0CAEB7 )
    BRA code_0CAEA0
}

string_0CAEB7 `[DEF] The hatch is closed.[END]`