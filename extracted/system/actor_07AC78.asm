?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AC78 [
  actor < #00, #00, #69, #80, #00, {

  code_07AC7D:
    COP [set_interact] ( &code_07AC84 )

  loc_07AC81:
    COP [yield]
    RTL 
} >
]

code_07AC84 {
    LDA #$0017
    STA $05F0
    COP [branch_if_flag] ( #$841F, &code_07ACB3 )
    COP [branch_if_level_ge] ( #11, &code_07ACA1 )
    COP [queue_player_script] ( #06, &code_07AC9B )
    RTL 
}

code_07AC9B {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AC81
}

code_07ACA1 {
    COP [queue_player_script] ( #07, &code_07ACA7 )
    RTL 
}

code_07ACA7 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C01F )
    BRA loc_07AC81
}

code_07ACB3 {
    COP [queue_player_script] ( #06, &code_07ACB9 )
    RTL 
}

code_07ACB9 {
    LDA #$001F
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AC81
}