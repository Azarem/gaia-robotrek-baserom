?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AA5D [
  actor < #00, #00, #69, #80, #00, {

  code_07AA62:
    COP [set_interact] ( &code_07AA69 )

  loc_07AA66:
    COP [yield]
    RTL 
} >
]

code_07AA69 {
    LDA #$0010
    STA $05F0
    COP [branch_if_flag] ( #$8424, &code_07AA98 )
    COP [branch_if_level_ge] ( #0A, &code_07AA86 )
    COP [queue_player_script] ( #06, &code_07AA80 )
    RTL 
}

code_07AA80 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AA66
}

code_07AA86 {
    COP [queue_player_script] ( #07, &code_07AA8C )
    RTL 
}

code_07AA8C {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C024 )
    BRA loc_07AA66
}

code_07AA98 {
    COP [queue_player_script] ( #06, &code_07AA9E )
    RTL 
}

code_07AA9E {
    LDA #$0024
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AA66
}