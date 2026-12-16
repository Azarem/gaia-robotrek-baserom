?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AD12 [
  actor < #00, #00, #69, #80, #00, {

  code_07AD17:
    COP [set_interact] ( &code_07AD1E )

  loc_07AD1B:
    COP [yield]
    RTL 
} >
]

code_07AD1E {
    LDA #$0019
    STA $05F0
    COP [branch_if_flag] ( #$8479, &code_07AD4D )
    COP [branch_if_level_ge] ( #13, &code_07AD3B )
    COP [queue_player_script] ( #06, &code_07AD35 )
    RTL 
}

code_07AD35 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AD1B
}

code_07AD3B {
    COP [queue_player_script] ( #07, &code_07AD41 )
    RTL 
}

code_07AD41 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C079 )
    BRA loc_07AD1B
}

code_07AD4D {
    COP [queue_player_script] ( #06, &code_07AD53 )
    RTL 
}

code_07AD53 {
    LDA #$0079
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AD1B
}