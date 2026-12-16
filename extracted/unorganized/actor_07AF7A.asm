?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AF7A [
  actor < #00, #00, #69, #80, #00, {

  code_07AF7F:
    COP [set_interact] ( &code_07AF86 )

  loc_07AF83:
    COP [yield]
    RTL 
} >
]

code_07AF86 {
    LDA #$0027
    STA $05F0
    COP [branch_if_flag] ( #$8409, &code_07AFB5 )
    COP [branch_if_level_ge] ( #1B, &code_07AFA3 )
    COP [queue_player_script] ( #06, &code_07AF9D )
    RTL 
}

code_07AF9D {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AF83
}

code_07AFA3 {
    COP [queue_player_script] ( #07, &code_07AFA9 )
    RTL 
}

code_07AFA9 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C009 )
    BRA loc_07AF83
}

code_07AFB5 {
    COP [queue_player_script] ( #06, &code_07AFBB )
    RTL 
}

code_07AFBB {
    LDA #$0009
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AF83
}