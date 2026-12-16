?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A7F5 [
  actor < #00, #00, #69, #80, #00, {

  code_07A7FA:
    COP [set_interact] ( &code_07A801 )

  loc_07A7FE:
    COP [yield]
    RTL 
} >
]

code_07A801 {
    LDA #$0002
    STA $05F0
    COP [branch_if_flag] ( #$8401, &code_07A830 )
    COP [branch_if_level_ge] ( #02, &code_07A81E )
    COP [queue_player_script] ( #06, &code_07A818 )
    RTL 
}

code_07A818 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A7FE
}

code_07A81E {
    COP [queue_player_script] ( #07, &code_07A824 )
    RTL 
}

code_07A824 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C001 )
    BRA loc_07A7FE
}

code_07A830 {
    COP [queue_player_script] ( #06, &code_07A836 )
    RTL 
}

code_07A836 {
    LDA #$0001
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A7FE
}