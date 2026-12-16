?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07ACC5 [
  actor < #00, #00, #69, #80, #00, {

  code_07ACCA:
    COP [set_interact] ( &code_07ACD1 )

  loc_07ACCE:
    COP [yield]
    RTL 
} >
]

code_07ACD1 {
    LDA #$0018
    STA $05F0
    COP [branch_if_flag] ( #$842A, &code_07AD00 )
    COP [branch_if_level_ge] ( #12, &code_07ACEE )
    COP [queue_player_script] ( #06, &code_07ACE8 )
    RTL 
}

code_07ACE8 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07ACCE
}

code_07ACEE {
    COP [queue_player_script] ( #07, &code_07ACF4 )
    RTL 
}

code_07ACF4 {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C02A )
    BRA loc_07ACCE
}

code_07AD00 {
    COP [queue_player_script] ( #06, &code_07AD06 )
    RTL 
}

code_07AD06 {
    LDA #$002A
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07ACCE
}