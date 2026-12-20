---------------------------------------------

actor_06D030 [
  actor < #00, #00, #69, #00, #01, {

  code_06D035:
    COP [set_interact] ( &code_06D03C )

  loc_06D039:
    COP [yield]
    RTL 
} >
]

code_06D03C {
    COP [queue_player_script] ( #06, &code_06D042 )
    RTL 
}

code_06D042 {
    COP [show_dialog] ( &string_06D048 )
    BRA loc_06D039
}

string_06D048 `[DEF] The book said...[N][PAU:28][PAL:2]“She will guide you to[N] what you seek.”[PAL:0][END]`