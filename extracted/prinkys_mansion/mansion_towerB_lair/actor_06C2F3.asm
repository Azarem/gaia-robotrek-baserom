?BANK 06

?INCLUDE 'actor_06C337'

---------------------------------------------

actor_06C2F3 [
  actor < #00, #00, #69, #00, #01, {

  code_06C2F8:
    COP [set_interact] ( &code_06C331 )
    COP [branch_if_flag] ( #$8053, &code_06C325 )
    BRA loc_06C315

  loc_06C304:
    COP [yield]
    RTL 
} >
]

code_06C307 {
    COP [gosub] ( &actor_06C337.code_06C35C )
    COP [branch_if_flag] ( #$0053, &code_06C321 )
    COP [set_flag] ( #$0053 )

  loc_06C315:
    COP [set_tile_at] ( #00, #$F000 )
    COP [set_tile_at] ( #FA, #$F404 )
    BRA loc_06C304
}

code_06C321 {
    COP [set_flag] ( #$8053 )
}

code_06C325 {
    COP [set_tile_at] ( #00, #$F100 )
    COP [set_tile_at] ( #FA, #$F504 )
    BRA loc_06C304
}

code_06C331 {
    COP [queue_player_script] ( #01, &code_06C307 )
    RTL 
}