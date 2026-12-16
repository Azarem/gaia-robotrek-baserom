---------------------------------------------

actor_05A19E [
  actor < #00, #00, #69, #00, #01, {

  code_05A1A3:
    COP [set_interact] ( &code_05A1AA )

  loc_05A1A7:
    COP [yield]
    RTL 
} >
]

code_05A1AA {
    COP [queue_player_script] ( #09, &code_05A1B0 )
    RTL 
}

code_05A1B0 {
    COP [switch_counter] ( #01, #01, &code_05A1BC )
    COP [show_dialog] ( &string_05A1C2 )
    BRA loc_05A1A7
}

code_05A1BC {
    COP [show_dialog] ( &string_05A1D9 )
    BRA loc_05A1A7
}

string_05A1C2 `[DEF] ...Dog's footprints![END]`

string_05A1D9 `[DEF] ...Bird's footprints![END]`