?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A9C3 [
  actor < #00, #00, #69, #80, #00, {

  code_07A9C8:
    COP [set_interact] ( &code_07A9CF )

  loc_07A9CC:
    COP [yield]
    RTL 
} >
]

code_07A9CF {
    LDA #$0008
    STA $05F0
    COP [branch_if_flag] ( #$842E, &code_07A9FE )
    COP [branch_if_level_ge] ( #08, &code_07A9EC )
    COP [queue_player_script] ( #06, &code_07A9E6 )
    RTL 
}

code_07A9E6 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A9CC
}

code_07A9EC {
    COP [queue_player_script] ( #07, &code_07A9F2 )
    RTL 
}

code_07A9F2 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C02E )
    BRA loc_07A9CC
}

code_07A9FE {
    COP [queue_player_script] ( #06, &code_07AA04 )
    RTL 
}

code_07AA04 {
    LDA #$002E
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A9CC
}