?BANK 07

?INCLUDE 'actor_07B1E2'

---------------------------------------------

actor_07AEE0 [
  actor < #00, #00, #69, #80, #00, {

  code_07AEE5:
    COP [set_interact] ( &code_07AEEC )

  loc_07AEE9:
    COP [yield]
    RTL 
} >
]

code_07AEEC {
    LDA #$0025
    STA $05F0
    COP [branch_if_flag] ( #$841B, &code_07AF1B )
    COP [branch_if_level_ge] ( #19, &code_07AF09 )
    COP [queue_player_script] ( #06, &code_07AF03 )
    RTL 
}

code_07AF03 {
    COP [show_dialog] ( &actor_07B1E2.string_07B22F )
    BRA loc_07AEE9
}

code_07AF09 {
    COP [queue_player_script] ( #07, &code_07AF0F )
    RTL 
}

code_07AF0F {
    COP [show_dialog] ( &actor_07B1E2.string_07B27A )
    STZ $30
    COP [give_reward] ( #$C01B )
    BRA loc_07AEE9
}

code_07AF1B {
    COP [queue_player_script] ( #06, &code_07AF21 )
    RTL 
}

code_07AF21 {
    LDA #$001B
    STA $05EE
    COP [show_dialog] ( &actor_07B1E2.string_07B2AA )
    BRA loc_07AEE9
}