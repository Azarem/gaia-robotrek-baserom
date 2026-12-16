?BANK 06

?INCLUDE 'actor_06C337'

---------------------------------------------

actor_06C227 [
  actor < #00, #00, #69, #00, #01, {

  code_06C22C:
    COP [set_interact] ( &code_06C265 )
    COP [branch_if_flag] ( #$0072, &code_06C249 )
    BRA loc_06C259

  loc_06C238:
    COP [yield]
    RTL 
} >
]

code_06C23B {
    COP [gosub] ( &actor_06C337.code_06C35C )
    COP [branch_if_flag] ( #$0072, &code_06C255 )
    COP [set_flag] ( #$0072 )
}

code_06C249 {
    COP [set_tile] ( #23, #22, #F0 )
    COP [set_tile] ( #07, #12, #F4 )
    BRA loc_06C238
}

code_06C255 {
    COP [set_flag] ( #$8072 )

  loc_06C259:
    COP [set_tile] ( #23, #22, #F1 )
    COP [set_tile] ( #07, #12, #F5 )
    BRA loc_06C238
}

code_06C265 {
    COP [queue_player_script] ( #01, &code_06C23B )
    RTL 
}