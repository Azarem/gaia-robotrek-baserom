?BANK 06

?INCLUDE 'actor_069EB7'

---------------------------------------------

actor_069D82 [
  actor < #00, #00, #69, #00, #01, {

  code_069D87:
    COP [gate_flag] ( #$8031 )
    COP [set_interact] ( &code_069DB0 )

  code_069D8F:
    COP [yield]
    COP [branch_if_flag] ( #$802D, &code_069D8F )
    COP [branch_if_flag] ( #$8001, &code_069D8F )
    COP [branch_if_in_rect] ( #7F, #$1823, #$1825, &code_069DA7 )
    RTL 
} >
]

code_069DA7 {
    COP [show_dialog] ( &string_069DEC )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_069DB0 {
    COP [branch_if_flag] ( #$802D, &code_069DE7 )
    COP [branch_if_flag] ( #$8007, &code_069DE2 )
    COP [branch_if_flag] ( #$8005, &code_069DDD )
    COP [branch_if_flag] ( #$8003, &code_069DD8 )
    COP [branch_if_flag] ( #$8002, &code_069DD3 )
    COP [show_dialog] ( &string_069E73 )
    RTL 
}

code_069DD3 {
    COP [show_dialog] ( &actor_069EB7.string_069F22 )
    RTL 
}

code_069DD8 {
    COP [show_dialog] ( &actor_069EB7.string_069F3E )
    RTL 
}

code_069DDD {
    COP [show_dialog] ( &actor_069EB7.string_069F60 )
    RTL 
}

code_069DE2 {
    COP [show_dialog] ( &actor_069EB7.string_069F88 )
    RTL 
}

code_069DE7 {
    COP [show_dialog] ( &actor_069EB7.string_069FAD )
    RTL 
}

string_069DEC `[DEF]Hey![N]Is someone there?[N]Raise the temperature of[N]the boiler a little.[FIN]Do you know how?[N][PAL:2]Push the boiler switch[N]there, and the[N]temperature will go up.[PAL:0][END]`

string_069E73 `[DEF]Where is the switch??[N]You must be a new worker?[N]It's in the left rear.[N]Where the boiler is.[END]`