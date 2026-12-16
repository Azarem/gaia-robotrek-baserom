?BANK 06

?INCLUDE 'actor_06C337'

---------------------------------------------

actor_06C1E3 [
  actor < #00, #00, #69, #00, #01, {

  code_06C1E8:
    COP [set_interact] ( &code_06C221 )
    COP [branch_if_flag] ( #$0052, &code_06C205 )
    BRA loc_06C215

  loc_06C1F4:
    COP [yield]
    RTL 
} >
]

code_06C1F7 {
    COP [gosub] ( &actor_06C337.code_06C35C )
    COP [branch_if_flag] ( #$0052, &code_06C211 )
    COP [set_flag] ( #$0052 )
}

code_06C205 {
    COP [set_tile_at] ( #00, #$F000 )
    COP [set_tile_at] ( #02, #$F400 )
    BRA loc_06C1F4
}

code_06C211 {
    COP [set_flag] ( #$8052 )

  loc_06C215:
    COP [set_tile_at] ( #00, #$F100 )
    COP [set_tile_at] ( #02, #$F500 )
    BRA loc_06C1F4
}

code_06C221 {
    COP [queue_player_script] ( #01, &code_06C1F7 )
    RTL 
}