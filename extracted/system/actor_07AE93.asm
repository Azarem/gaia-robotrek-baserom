?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AE93 [
  actor < #00, #00, #69, #80, #00, {

  code_07AE98:
    COP [set_interact] ( &code_07AE9F )

  loc_07AE9C:
    COP [yield]
    RTL 
} >
]

code_07AE9F {
    LDA #$0024
    STA $05F0
    COP [branch_if_flag] ( #$8477, &code_07AECE )
    COP [branch_if_level_ge] ( #18, &code_07AEBC )
    COP [queue_player_script] ( #06, &code_07AEB6 )
    RTL 
}

code_07AEB6 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AE9C
}

code_07AEBC {
    COP [queue_player_script] ( #07, &code_07AEC2 )
    RTL 
}

code_07AEC2 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C077 )
    BRA loc_07AE9C
}

code_07AECE {
    COP [queue_player_script] ( #06, &code_07AED4 )
    RTL 
}

code_07AED4 {
    LDA #$0077
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AE9C
}