---------------------------------------------

actor_079AB1 [
  actor < #00, #00, #49, #80, #00, {

  code_079AB6:
    COP [solid_on]
    COP [set_interact] ( &code_079AC7 )

  code_079ABC:
    COP [wait_facing] ( &code_079ABC )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_079ABC
} >
]

code_079AC7 {
    COP [branch_if_companions] ( #$0002, &code_079AFC )
    COP [branch_if_rel_xy_facing] ( #00, #FF, #FF, &code_079ADF )
    COP [branch_if_flag] ( #$80D5, &code_079AE4 )
    COP [show_dialog] ( &string_079B01 )
    RTL 
}

code_079ADF {
    COP [show_dialog] ( &string_079B42 )
    RTL 
}

code_079AE4 {
    COP [branch_if_flag] ( #$8327, &code_079AF7 )
    COP [show_dialog] ( &string_079B70 )
    COP [show_dialog] ( &string_079C05 )
    COP [set_flag] ( #$8327 )
    RTL 
}

code_079AF7 {
    COP [show_dialog] ( &string_079C05 )
    RTL 
}

code_079AFC {
    COP [show_dialog] ( &string_079C44 )
    RTL 
}

string_079B01 `[DEF]When I was young[N]I went fishing in a boat.[N]I really got around.[N]That was a long time ago.[END]`

string_079B42 `[DEF]When you talk to a person[N]look them in the eye![N]Do that from now on.[END]`

string_079B70 `[DEF]Oh, it's you. The talking[N]crab told me about you.[N][PAU:14]I don't give rides, but[N]the crab asked me to.[FIN]I made my living by[N]crabbing. It wouldn't[N]be fair to refuse a[N]crab's request.[NXT]`

string_079C05 `[DEF]That boat, on the[N][PAL:2]Right of the Pier[N][PAL:0]will take you over[N]to Snow Mountain.[END]`

string_079C44 `[DEF]Oh, a mouse.[N]I used to make the ladies[N][PAL:3]Squeak! Squeak![N][PAL:0]myself![END]`