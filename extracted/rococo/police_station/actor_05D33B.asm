---------------------------------------------

actor_05D33B [
  actor < #00, #00, #49, #00, #00, {

  code_05D340:
    COP [gate_flag_expr] ( #$1026, #$8021 )

  code_05D346:
    COP [solid_on]
    COP [set_interact] ( &code_05D357 )

  loc_05D34C:
    COP [wait_facing] ( &code_05D346 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_05D34C
} >
]

code_05D357 {
    COP [show_dialog] ( &string_05D35C )
    RTL 
}

string_05D35C `[DEF]Hmmm...[N]Oh, it's you![FIN]We're hatching a plan[N]to rescue those kids by[N]the riverside. Don't[N]get in the way![END]`