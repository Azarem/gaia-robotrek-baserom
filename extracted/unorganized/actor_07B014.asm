?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07B014 [
  actor < #00, #00, #69, #80, #00, {

  code_07B019:
    COP [set_interact] ( &code_07B020 )

  loc_07B01D:
    COP [yield]
    RTL 
} >
]

code_07B020 {
    LDA #$0029
    STA $05F0
    COP [branch_if_flag] ( #$841A, &code_07B04F )
    COP [branch_if_level_ge] ( #1D, &code_07B03D )
    COP [queue_player_script] ( #06, &code_07B037 )
    RTL 
}

code_07B037 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07B01D
}

code_07B03D {
    COP [queue_player_script] ( #07, &code_07B043 )
    RTL 
}

code_07B043 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C01A )
    BRA loc_07B01D
}

code_07B04F {
    COP [queue_player_script] ( #06, &code_07B055 )
    RTL 
}

code_07B055 {
    LDA #$001A
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07B01D
}