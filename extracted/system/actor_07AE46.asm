?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AE46 [
  actor < #00, #00, #69, #80, #00, {

  code_07AE4B:
    COP [set_interact] ( &code_07AE52 )

  loc_07AE4F:
    COP [yield]
    RTL 
} >
]

code_07AE52 {
    LDA #$0023
    STA $05F0
    COP [branch_if_flag] ( #$8476, &code_07AE81 )
    COP [branch_if_level_ge] ( #17, &code_07AE6F )
    COP [queue_player_script] ( #06, &code_07AE69 )
    RTL 
}

code_07AE69 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AE4F
}

code_07AE6F {
    COP [queue_player_script] ( #07, &code_07AE75 )
    RTL 
}

code_07AE75 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C076 )
    BRA loc_07AE4F
}

code_07AE81 {
    COP [queue_player_script] ( #06, &code_07AE87 )
    RTL 
}

code_07AE87 {
    LDA #$0076
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AE4F
}