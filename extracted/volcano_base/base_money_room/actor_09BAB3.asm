---------------------------------------------

actor_09BAB3 [
  actor < #00, #00, #68, #00, #00, {

  code_09BAB8:
    COP [solid_on]
} >
]

code_09BABA {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #FF, #FF, &code_09BAC5 )
    BRA code_09BABA
}

code_09BAC5 {
    COP [branch_if_pad_clear] ( #$0400, &code_09BABA )
    COP [show_dialog] ( &string_09BAD1 )
    BRA code_09BABA
}

string_09BAD1 `[DEF] Guard is there...[END]`