?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A842 [
  actor < #00, #00, #69, #80, #00, {

  code_07A847:
    COP [set_interact] ( &code_07A84E )

  loc_07A84B:
    COP [yield]
    RTL 
} >
]

code_07A84E {
    LDA #$0003
    STA $05F0
    COP [branch_if_flag] ( #$8418, &code_07A87D )
    COP [branch_if_level_ge] ( #03, &code_07A86B )
    COP [queue_player_script] ( #06, &code_07A865 )
    RTL 
}

code_07A865 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A84B
}

code_07A86B {
    COP [queue_player_script] ( #07, &code_07A871 )
    RTL 
}

code_07A871 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C018 )
    BRA loc_07A84B
}

code_07A87D {
    COP [queue_player_script] ( #06, &code_07A883 )
    RTL 
}

code_07A883 {
    LDA #$0018
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A84B
}