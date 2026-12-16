?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AFC7 [
  actor < #00, #00, #69, #80, #00, {

  code_07AFCC:
    COP [set_interact] ( &code_07AFD3 )

  loc_07AFD0:
    COP [yield]
    RTL 
} >
]

code_07AFD3 {
    LDA #$0028
    STA $05F0
    COP [branch_if_flag] ( #$8420, &code_07B002 )
    COP [branch_if_level_ge] ( #1C, &code_07AFF0 )
    COP [queue_player_script] ( #06, &code_07AFEA )
    RTL 
}

code_07AFEA {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AFD0
}

code_07AFF0 {
    COP [queue_player_script] ( #07, &code_07AFF6 )
    RTL 
}

code_07AFF6 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C020 )
    BRA loc_07AFD0
}

code_07B002 {
    COP [queue_player_script] ( #06, &code_07B008 )
    RTL 
}

code_07B008 {
    LDA #$0020
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AFD0
}