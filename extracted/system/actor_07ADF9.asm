?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07ADF9 [
  actor < #00, #00, #69, #80, #00, {

  code_07ADFE:
    COP [set_interact] ( &code_07AE05 )

  loc_07AE02:
    COP [yield]
    RTL 
} >
]

code_07AE05 {
    LDA #$0022
    STA $05F0
    COP [branch_if_flag] ( #$8475, &code_07AE34 )
    COP [branch_if_level_ge] ( #16, &code_07AE22 )
    COP [queue_player_script] ( #06, &code_07AE1C )
    RTL 
}

code_07AE1C {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AE02
}

code_07AE22 {
    COP [queue_player_script] ( #07, &code_07AE28 )
    RTL 
}

code_07AE28 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C075 )
    BRA loc_07AE02
}

code_07AE34 {
    COP [queue_player_script] ( #06, &code_07AE3A )
    RTL 
}

code_07AE3A {
    LDA #$0075
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AE02
}