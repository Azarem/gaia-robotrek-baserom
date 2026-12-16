?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07ABDE [
  actor < #00, #00, #69, #80, #00, {

  code_07ABE3:
    COP [set_interact] ( &code_07ABEA )

  loc_07ABE7:
    COP [yield]
    RTL 
} >
]

code_07ABEA {
    LDA #$0015
    STA $05F0
    COP [branch_if_flag] ( #$8429, &code_07AC19 )
    COP [branch_if_level_ge] ( #0F, &code_07AC07 )
    COP [queue_player_script] ( #06, &code_07AC01 )
    RTL 
}

code_07AC01 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07ABE7
}

code_07AC07 {
    COP [queue_player_script] ( #07, &code_07AC0D )
    RTL 
}

code_07AC0D {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C029 )
    BRA loc_07ABE7
}

code_07AC19 {
    COP [queue_player_script] ( #06, &code_07AC1F )
    RTL 
}

code_07AC1F {
    LDA #$0029
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07ABE7
}