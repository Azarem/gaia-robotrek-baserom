?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AD5F [
  actor < #00, #00, #69, #80, #00, {

  code_07AD64:
    COP [set_interact] ( &code_07AD6B )

  loc_07AD68:
    COP [yield]
    RTL 
} >
]

code_07AD6B {
    LDA #$0020
    STA $05F0
    COP [branch_if_flag] ( #$844C, &code_07AD9A )
    COP [branch_if_level_ge] ( #14, &code_07AD88 )
    COP [queue_player_script] ( #06, &code_07AD82 )
    RTL 
}

code_07AD82 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AD68
}

code_07AD88 {
    COP [queue_player_script] ( #07, &code_07AD8E )
    RTL 
}

code_07AD8E {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C04C )
    BRA loc_07AD68
}

code_07AD9A {
    COP [queue_player_script] ( #06, &code_07ADA0 )
    RTL 
}

code_07ADA0 {
    LDA #$004C
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AD68
}