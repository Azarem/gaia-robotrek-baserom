?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07ADAC [
  actor < #00, #00, #69, #80, #00, {

  code_07ADB1:
    COP [set_interact] ( &code_07ADB8 )

  loc_07ADB5:
    COP [yield]
    RTL 
} >
]

code_07ADB8 {
    LDA #$0021
    STA $05F0
    COP [branch_if_flag] ( #$8474, &code_07ADE7 )
    COP [branch_if_level_ge] ( #15, &code_07ADD5 )
    COP [queue_player_script] ( #06, &code_07ADCF )
    RTL 
}

code_07ADCF {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07ADB5
}

code_07ADD5 {
    COP [queue_player_script] ( #07, &code_07ADDB )
    RTL 
}

code_07ADDB {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C074 )
    BRA loc_07ADB5
}

code_07ADE7 {
    COP [queue_player_script] ( #06, &code_07ADED )
    RTL 
}

code_07ADED {
    LDA #$0074
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07ADB5
}