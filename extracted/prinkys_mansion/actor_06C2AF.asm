?BANK 06

?INCLUDE 'actor_06C337'

---------------------------------------------

actor_06C2AF [
  actor < #00, #00, #69, #00, #01, {

  code_06C2B4:
    COP [set_interact] ( &code_06C2ED )
    COP [branch_if_flag] ( #$0075, &code_06C2D1 )
    BRA loc_06C2E1

  loc_06C2C0:
    COP [yield]
    RTL 
} >
]

code_06C2C3 {
    COP [gosub] ( &actor_06C337.code_06C35C )
    COP [branch_if_flag] ( #$0075, &code_06C2DD )
    COP [set_flag] ( #$0075 )
}

code_06C2D1 {
    COP [set_tile] ( #16, #33, #F0 )
    COP [set_tile] ( #04, #25, #F4 )
    BRA loc_06C2C0
}

code_06C2DD {
    COP [set_flag] ( #$8075 )

  loc_06C2E1:
    COP [set_tile] ( #16, #33, #F1 )
    COP [set_tile] ( #04, #25, #F5 )
    BRA loc_06C2C0
}

code_06C2ED {
    COP [queue_player_script] ( #01, &code_06C2C3 )
    RTL 
}