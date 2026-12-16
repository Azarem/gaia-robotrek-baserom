?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07A929 [
  actor < #00, #00, #69, #80, #00, {

  code_07A92E:
    COP [set_interact] ( &code_07A935 )

  loc_07A932:
    COP [yield]
    RTL 
} >
]

code_07A935 {
    LDA #$0006
    STA $05F0
    COP [branch_if_flag] ( #$840C, &code_07A964 )
    COP [branch_if_level_ge] ( #06, &code_07A952 )
    COP [queue_player_script] ( #06, &code_07A94C )
    RTL 
}

code_07A94C {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07A932
}

code_07A952 {
    COP [queue_player_script] ( #07, &code_07A958 )
    RTL 
}

code_07A958 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C00C )
    BRA loc_07A932
}

code_07A964 {
    COP [queue_player_script] ( #06, &code_07A96A )
    RTL 
}

code_07A96A {
    LDA #$000C
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07A932
}