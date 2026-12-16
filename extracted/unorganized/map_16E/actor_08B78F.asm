---------------------------------------------

actor_08B78F [
  actor < #00, #00, #49, #00, #00, {

  code_08B794:
    COP [gate_flag_expr] ( #$1134, #$014C )
    COP [solid_on]
    COP [set_interact] ( &code_08B7D2 )

  code_08B7A0:
    COP [wait_facing] ( &code_08B7A0 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_08B7B1 )
    BRA code_08B7A0
} >
]

code_08B7B1 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08B868 )

  loc_08B7BA:
    COP [walk_to_y] ( #04, #11, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08B7BA

  loc_08B7C7:
    COP [show_dialog] ( &string_08B89C )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_08B7D2 {
    COP [branch_if_flag] ( #$814C, &code_08B7DD )
    COP [show_dialog] ( &string_08B7E2 )
    RTL 
}

code_08B7DD {
    COP [show_dialog] ( &string_08B83A )
    RTL 
}

string_08B7E2 `[DEF][TPL:E][NAM:0], welcome. Come in.[N]I was sure that[N]you would come.[FIN]My Consul will give you[N]the details. Please[N]ask him.[END]`

string_08B83A `[DEF][TPL:E]Really, [NAM:0],[N]you're strange. Why do[N]you have such a thing?[END]`

string_08B868 `[DEF][TPL:E]Consul, [PAU:1E]I'm going[N]to the Lab, too[N]I'll be right back.[END]`

string_08B89C `[DEF][TPL:15]Princess! Don't[N]bother with that![END]`