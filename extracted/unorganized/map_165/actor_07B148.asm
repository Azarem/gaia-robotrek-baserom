?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B148 [
  actor < #00, #00, #69, #80, #00, {

  code_07B14D:
    COP [set_interact] ( &code_07B154 )

  loc_07B151:
    COP [yield]
    RTL 
} >
]

code_07B154 {
    LDA #$0060
    STA $05F0
    COP [branch_if_flag] ( #$841D, &code_07B183 )
    COP [branch_if_level_ge] ( #3C, &code_07B171 )
    COP [queue_player_script] ( #06, &code_07B16B )
    RTL 
}

code_07B16B {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B151
}

code_07B171 {
    COP [queue_player_script] ( #07, &code_07B177 )
    RTL 
}

code_07B177 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C01D )
    BRA loc_07B151
}

code_07B183 {
    COP [queue_player_script] ( #06, &code_07B189 )
    RTL 
}

code_07B189 {
    LDA #$001D
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B151
}