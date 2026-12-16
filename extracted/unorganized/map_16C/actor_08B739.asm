---------------------------------------------

actor_08B739 [
  actor < #00, #00, #49, #00, #00, {

  code_08B73E:
    COP [gate_flag_expr] ( #$1134, #$8138 )
    COP [solid_on]
    COP [set_interact] ( &code_08B755 )

  code_08B74A:
    COP [wait_facing] ( &code_08B74A )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_08B74A
} >
]

code_08B755 {
    COP [show_dialog] ( &string_08B75E )
    COP [set_flag] ( #$8136 )
    RTL 
}

string_08B75E `[DEF][TPL:E]They're combining the[N]3 stones into one.[N]Interesting.[END]`