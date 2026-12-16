?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AB44 [
  actor < #00, #00, #69, #80, #00, {

  code_07AB49:
    COP [set_interact] ( &code_07AB50 )

  loc_07AB4D:
    COP [yield]
    RTL 
} >
]

code_07AB50 {
    LDA #$0013
    STA $05F0
    COP [branch_if_flag] ( #$8413, &code_07AB7F )
    COP [branch_if_level_ge] ( #0D, &code_07AB6D )
    COP [queue_player_script] ( #06, &code_07AB67 )
    RTL 
}

code_07AB67 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AB4D
}

code_07AB6D {
    COP [queue_player_script] ( #07, &code_07AB73 )
    RTL 
}

code_07AB73 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C013 )
    BRA loc_07AB4D
}

code_07AB7F {
    COP [queue_player_script] ( #06, &code_07AB85 )
    RTL 
}

code_07AB85 {
    LDA #$0013
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AB4D
}