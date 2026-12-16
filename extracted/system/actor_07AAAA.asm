?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AAAA [
  actor < #00, #00, #69, #80, #00, {

  code_07AAAF:
    COP [set_interact] ( &code_07AAB6 )

  loc_07AAB3:
    COP [yield]
    RTL 
} >
]

code_07AAB6 {
    LDA #$0011
    STA $05F0
    COP [branch_if_flag] ( #$8428, &code_07AAE5 )
    COP [branch_if_level_ge] ( #0B, &code_07AAD3 )
    COP [queue_player_script] ( #06, &code_07AACD )
    RTL 
}

code_07AACD {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AAB3
}

code_07AAD3 {
    COP [queue_player_script] ( #07, &code_07AAD9 )
    RTL 
}

code_07AAD9 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C028 )
    BRA loc_07AAB3
}

code_07AAE5 {
    COP [queue_player_script] ( #06, &code_07AAEB )
    RTL 
}

code_07AAEB {
    LDA #$0028
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AAB3
}