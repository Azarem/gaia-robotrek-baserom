?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A88F [
  actor < #00, #00, #69, #80, #00, {

  code_07A894:
    COP [set_interact] ( &code_07A89B )

  loc_07A898:
    COP [yield]
    RTL 
} >
]

code_07A89B {
    LDA #$0004
    STA $05F0
    COP [branch_if_flag] ( #$841E, &code_07A8CA )
    COP [branch_if_level_ge] ( #04, &code_07A8B8 )
    COP [queue_player_script] ( #06, &code_07A8B2 )
    RTL 
}

code_07A8B2 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A898
}

code_07A8B8 {
    COP [queue_player_script] ( #07, &code_07A8BE )
    RTL 
}

code_07A8BE {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C01E )
    BRA loc_07A898
}

code_07A8CA {
    COP [queue_player_script] ( #06, &code_07A8D0 )
    RTL 
}

code_07A8D0 {
    LDA #$001E
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A898
}