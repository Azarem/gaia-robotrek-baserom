?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B061 [
  actor < #00, #00, #69, #80, #00, {

  code_07B066:
    COP [set_interact] ( &code_07B06D )

  loc_07B06A:
    COP [yield]
    RTL 
} >
]

code_07B06D {
    LDA #$0030
    STA $05F0
    COP [branch_if_flag] ( #$8426, &code_07B09C )
    COP [branch_if_level_ge] ( #1E, &code_07B08A )
    COP [queue_player_script] ( #06, &code_07B084 )
    RTL 
}

code_07B084 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B06A
}

code_07B08A {
    COP [queue_player_script] ( #07, &code_07B090 )
    RTL 
}

code_07B090 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C026 )
    BRA loc_07B06A
}

code_07B09C {
    COP [queue_player_script] ( #06, &code_07B0A2 )
    RTL 
}

code_07B0A2 {
    LDA #$0026
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B06A
}