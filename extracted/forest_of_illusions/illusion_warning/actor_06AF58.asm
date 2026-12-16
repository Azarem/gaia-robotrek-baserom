---------------------------------------------

actor_06AF58 [
  actor < #00, #00, #68, #00, #00, {

  code_06AF5D:
    COP [gate_flag] ( #$83C6 )

  code_06AF61:
    COP [yield]
    COP [branch_if_flag] ( #$004F, &code_06AF61 )
    COP [branch_if_y_facing] ( #1A, #01, &code_06AF76 )
    COP [branch_if_y_facing] ( #10, #01, &code_06AFB0 )
    RTL 
} >
]

code_06AF76 {
    COP [branch_if_flags] ( #$1056, #$0050, &code_06AF9E )
    COP [branch_if_flags] ( #$1055, #$0051, &code_06AF88 )
    BRA code_06AF61
}

code_06AF88 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0014 )
    COP [show_dialog] ( &string_06AFD3 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8051 )
    BRA code_06AF61
}

code_06AF9E {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0014 )
    COP [show_dialog] ( &string_06B012 )
    COP [set_flag] ( #$8050 )
    BRA code_06AF61
}

code_06AFB0 {
    COP [branch_if_flag] ( #$8054, &code_06AFBD )
    COP [set_flag] ( #$8054 )
    COP [destroy_self]
    RTL 
}

code_06AFBD {
    COP [branch_if_flags] ( #$2055, #$0051, &code_06AFCC )
    COP [set_flag] ( #$8055 )
    COP [destroy_self]
    RTL 
}

code_06AFCC {
    COP [set_flag] ( #$8056 )
    COP [destroy_self]
    RTL 
}

string_06AFD3 `[DEF][TPL:4]Haven't we seen[N]this place before?[FIN]Maybe your[N][PAU:1E]sense of direction...?[END]`

string_06B012 `[DEF][TPL:4]Hey... Do you[N]see something there?[N]Is it a house?[FIN]..........[N][PAU:3C]You're terrible![N]You can go home[N]alone from here![END]`