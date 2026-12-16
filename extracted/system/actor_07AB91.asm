?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AB91 [
  actor < #00, #00, #69, #80, #00, {

  code_07AB96:
    COP [set_interact] ( &code_07AB9D )

  loc_07AB9A:
    COP [yield]
    RTL 
} >
]

code_07AB9D {
    LDA #$0014
    STA $05F0
    COP [branch_if_flag] ( #$840F, &code_07ABCC )
    COP [branch_if_level_ge] ( #0E, &code_07ABBA )
    COP [queue_player_script] ( #06, &code_07ABB4 )
    RTL 
}

code_07ABB4 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AB9A
}

code_07ABBA {
    COP [queue_player_script] ( #07, &code_07ABC0 )
    RTL 
}

code_07ABC0 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C00F )
    BRA loc_07AB9A
}

code_07ABCC {
    COP [queue_player_script] ( #06, &code_07ABD2 )
    RTL 
}

code_07ABD2 {
    LDA #$000F
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AB9A
}