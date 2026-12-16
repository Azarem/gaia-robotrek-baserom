?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B195 [
  actor < #00, #00, #69, #80, #00, {

  code_07B19A:
    COP [set_interact] ( &code_07B1A1 )

  loc_07B19E:
    COP [yield]
    RTL 
} >
]

code_07B1A1 {
    LDA #$0070
    STA $05F0
    COP [branch_if_flag] ( #$842B, &code_07B1D0 )
    COP [branch_if_level_ge] ( #46, &code_07B1BE )
    COP [queue_player_script] ( #06, &code_07B1B8 )
    RTL 
}

code_07B1B8 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B19E
}

code_07B1BE {
    COP [queue_player_script] ( #07, &code_07B1C4 )
    RTL 
}

code_07B1C4 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C02B )
    BRA loc_07B19E
}

code_07B1D0 {
    COP [queue_player_script] ( #06, &code_07B1D6 )
    RTL 
}

code_07B1D6 {
    LDA #$002B
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B19E
}