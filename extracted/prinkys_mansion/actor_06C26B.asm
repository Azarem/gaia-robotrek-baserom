?BANK 06

?INCLUDE 'actor_06C337'

---------------------------------------------

actor_06C26B [
  actor < #00, #00, #69, #00, #01, {

  code_06C270:
    COP [set_interact] ( &code_06C2A9 )
    COP [branch_if_flag] ( #$0074, &code_06C28D )
    BRA loc_06C29D

  loc_06C27C:
    COP [yield]
    RTL 
} >
]

code_06C27F {
    COP [gosub] ( &actor_06C337.code_06C35C )
    COP [branch_if_flag] ( #$0074, &code_06C299 )
    COP [set_flag] ( #$0074 )
}

code_06C28D {
    COP [set_tile] ( #16, #33, #F0 )
    COP [set_tile] ( #1B, #22, #F4 )
    BRA loc_06C27C
}

code_06C299 {
    COP [set_flag] ( #$8074 )

  loc_06C29D:
    COP [set_tile] ( #16, #33, #F1 )
    COP [set_tile] ( #1B, #22, #F5 )
    BRA loc_06C27C
}

code_06C2A9 {
    COP [queue_player_script] ( #01, &code_06C27F )
    RTL 
}