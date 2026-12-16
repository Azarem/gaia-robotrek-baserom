?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A7A8 [
  actor < #00, #00, #69, #80, #00, {

  code_07A7AD:
    COP [set_interact] ( &code_07A7B4 )

  loc_07A7B1:
    COP [yield]
    RTL 
} >
]

code_07A7B4 {
    LDA #$0001
    STA $05F0
    COP [branch_if_flag] ( #$842D, &code_07A7E3 )
    COP [branch_if_level_ge] ( #01, &code_07A7D1 )
    COP [queue_player_script] ( #06, &code_07A7CB )
    RTL 
}

code_07A7CB {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A7B1
}

code_07A7D1 {
    COP [queue_player_script] ( #07, &code_07A7D7 )
    RTL 
}

code_07A7D7 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C02D )
    BRA loc_07A7B1
}

code_07A7E3 {
    COP [queue_player_script] ( #06, &code_07A7E9 )
    RTL 
}

code_07A7E9 {
    LDA #$002D
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A7B1
}