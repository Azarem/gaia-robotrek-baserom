?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B0FB [
  actor < #00, #00, #69, #80, #00, {

  code_07B100:
    COP [set_interact] ( &code_07B107 )

  loc_07B104:
    COP [yield]
    RTL 
} >
]

code_07B107 {
    LDA #$0050
    STA $05F0
    COP [branch_if_flag] ( #$8421, &code_07B136 )
    COP [branch_if_level_ge] ( #32, &code_07B124 )
    COP [queue_player_script] ( #06, &code_07B11E )
    RTL 
}

code_07B11E {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B104
}

code_07B124 {
    COP [queue_player_script] ( #07, &code_07B12A )
    RTL 
}

code_07B12A {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C021 )
    BRA loc_07B104
}

code_07B136 {
    COP [queue_player_script] ( #06, &code_07B13C )
    RTL 
}

code_07B13C {
    LDA #$0021
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B104
}