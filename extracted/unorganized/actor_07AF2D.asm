?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AF2D [
  actor < #00, #00, #69, #80, #00, {

  code_07AF32:
    COP [set_interact] ( &code_07AF39 )

  loc_07AF36:
    COP [yield]
    RTL 
} >
]

code_07AF39 {
    LDA #$0026
    STA $05F0
    COP [branch_if_flag] ( #$8408, &code_07AF68 )
    COP [branch_if_level_ge] ( #1A, &code_07AF56 )
    COP [queue_player_script] ( #06, &code_07AF50 )
    RTL 
}

code_07AF50 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AF36
}

code_07AF56 {
    COP [queue_player_script] ( #07, &code_07AF5C )
    RTL 
}

code_07AF5C {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C008 )
    BRA loc_07AF36
}

code_07AF68 {
    COP [queue_player_script] ( #06, &code_07AF6E )
    RTL 
}

code_07AF6E {
    LDA #$0008
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AF36
}