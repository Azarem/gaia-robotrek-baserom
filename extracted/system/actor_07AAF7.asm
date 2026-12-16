?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AAF7 [
  actor < #00, #00, #69, #80, #00, {

  code_07AAFC:
    COP [set_interact] ( &code_07AB03 )

  loc_07AB00:
    COP [yield]
    RTL 
} >
]

code_07AB03 {
    LDA #$0012
    STA $05F0
    COP [branch_if_flag] ( #$8402, &code_07AB32 )
    COP [branch_if_level_ge] ( #0C, &code_07AB20 )
    COP [queue_player_script] ( #06, &code_07AB1A )
    RTL 
}

code_07AB1A {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AB00
}

code_07AB20 {
    COP [queue_player_script] ( #07, &code_07AB26 )
    RTL 
}

code_07AB26 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C002 )
    BRA loc_07AB00
}

code_07AB32 {
    COP [queue_player_script] ( #06, &code_07AB38 )
    RTL 
}

code_07AB38 {
    LDA #$0002
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AB00
}