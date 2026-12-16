?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A976 [
  actor < #00, #00, #69, #80, #00, {

  code_07A97B:
    COP [set_interact] ( &code_07A982 )

  loc_07A97F:
    COP [yield]
    RTL 
} >
]

code_07A982 {
    LDA #$0007
    STA $05F0
    COP [branch_if_flag] ( #$8412, &code_07A9B1 )
    COP [branch_if_level_ge] ( #07, &code_07A99F )
    COP [queue_player_script] ( #06, &code_07A999 )
    RTL 
}

code_07A999 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A97F
}

code_07A99F {
    COP [queue_player_script] ( #07, &code_07A9A5 )
    RTL 
}

code_07A9A5 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C012 )
    BRA loc_07A97F
}

code_07A9B1 {
    COP [queue_player_script] ( #06, &code_07A9B7 )
    RTL 
}

code_07A9B7 {
    LDA #$0012
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A97F
}