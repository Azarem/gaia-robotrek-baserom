---------------------------------------------

actor_05CB26 [
  actor < #00, #00, #69, #80, #00, {

  code_05CB2B:
    COP [set_interact] ( &code_05CB32 )

  loc_05CB2F:
    COP [yield]
    RTL 
} >
]

code_05CB32 {
    COP [branch_if_map] ( #$0011, &code_05CB44 )
    COP [queue_player_script] ( #06, &code_05CB3E )
    RTL 
}

code_05CB3E {
    COP [show_dialog] ( &string_05CB50 )
    BRA loc_05CB2F
}

code_05CB44 {
    COP [queue_player_script] ( #09, &code_05CB4A )
    RTL 
}

code_05CB4A {
    COP [show_dialog] ( &string_05CBB4 )
    BRA loc_05CB2F
}

string_05CB50 `[DEF] [NAM:0] has found the[N][PAL:2] "Nice Ladyˮ book![PAL:0][FIN][PAL:2]Today's Menu:[N] Mushroom yogurt. From[N] now on, a healthy diet.[PAL:0][END]`

string_05CBB4 `[DEF] Strange mushrooms, but[N] there's a lot of them...[END]`