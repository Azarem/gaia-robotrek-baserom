?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AC2B [
  actor < #00, #00, #69, #80, #00, {

  code_07AC30:
    COP [set_interact] ( &code_07AC37 )

  loc_07AC34:
    COP [yield]
    RTL 
} >
]

code_07AC37 {
    LDA #$0016
    STA $05F0
    COP [branch_if_flag] ( #$842C, &code_07AC66 )
    COP [branch_if_level_ge] ( #10, &code_07AC54 )
    COP [queue_player_script] ( #06, &code_07AC4E )
    RTL 
}

code_07AC4E {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AC34
}

code_07AC54 {
    COP [queue_player_script] ( #07, &code_07AC5A )
    RTL 
}

code_07AC5A {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C02C )
    BRA loc_07AC34
}

code_07AC66 {
    COP [queue_player_script] ( #06, &code_07AC6C )
    RTL 
}

code_07AC6C {
    LDA #$002C
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AC34
}