---------------------------------------------

actor_05D25F [
  actor < #00, #00, #49, #00, #00, {

  code_05D264:
    COP [gate_flag_expr] ( #$1026, #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_05D27D )

  code_05D270:
    COP [mark_resume]
    COP [wait_facing] ( &code_05D270 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05D270
} >
]

code_05D27D {
    COP [show_dialog] ( &string_05D282 )
    RTL 
}

string_05D282 `[DEF]That inventor lied.[N]He's no great scientist![FIN]I thought there was[N]something phony[N]about him![END]`