?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B0AE [
  actor < #00, #00, #69, #80, #00, {

  code_07B0B3:
    COP [set_interact] ( &code_07B0BA )

  loc_07B0B7:
    COP [yield]
    RTL 
} >
]

code_07B0BA {
    LDA #$0040
    STA $05F0
    COP [branch_if_flag] ( #$8432, &code_07B0E9 )
    COP [branch_if_level_ge] ( #28, &code_07B0D7 )
    COP [queue_player_script] ( #06, &code_07B0D1 )
    RTL 
}

code_07B0D1 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B0B7
}

code_07B0D7 {
    COP [queue_player_script] ( #07, &code_07B0DD )
    RTL 
}

code_07B0DD {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C032 )
    BRA loc_07B0B7
}

code_07B0E9 {
    COP [queue_player_script] ( #06, &code_07B0EF )
    RTL 
}

code_07B0EF {
    LDA #$0032
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B0B7
}