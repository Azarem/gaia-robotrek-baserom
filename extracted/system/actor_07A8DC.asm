?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A8DC [
  actor < #00, #00, #69, #80, #00, {

  code_07A8E1:
    COP [set_interact] ( &code_07A8E8 )

  loc_07A8E5:
    COP [yield]
    RTL 
} >
]

code_07A8E8 {
    LDA #$0005
    STA $05F0
    COP [branch_if_flag] ( #$8422, &code_07A917 )
    COP [branch_if_level_ge] ( #05, &code_07A905 )
    COP [queue_player_script] ( #06, &code_07A8FF )
    RTL 
}

code_07A8FF {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A8E5
}

code_07A905 {
    COP [queue_player_script] ( #07, &code_07A90B )
    RTL 
}

code_07A90B {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C022 )
    BRA loc_07A8E5
}

code_07A917 {
    COP [queue_player_script] ( #06, &code_07A91D )
    RTL 
}

code_07A91D {
    LDA #$0022
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A8E5
}