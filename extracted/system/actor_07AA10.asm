?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AA10 [
  actor < #00, #00, #69, #80, #00, {

  code_07AA15:
    COP [set_interact] ( &code_07AA1C )

  loc_07AA19:
    COP [yield]
    RTL 
} >
]

code_07AA1C {
    LDA #$0009
    STA $05F0
    COP [branch_if_flag] ( #$8405, &code_07AA4B )
    COP [branch_if_level_ge] ( #09, &code_07AA39 )
    COP [queue_player_script] ( #06, &code_07AA33 )
    RTL 
}

code_07AA33 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AA19
}

code_07AA39 {
    COP [queue_player_script] ( #07, &code_07AA3F )
    RTL 
}

code_07AA3F {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C005 )
    BRA loc_07AA19
}

code_07AA4B {
    COP [queue_player_script] ( #06, &code_07AA51 )
    RTL 
}

code_07AA51 {
    LDA #$0005
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AA19
}