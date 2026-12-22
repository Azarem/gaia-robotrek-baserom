?BANK 06

?INCLUDE 'actor_06F1E6'

---------------------------------------------

actor_06F004 [
  actor < #00, #00, #69, #00, #01, {

  code_06F009:
    COP [set_tile] ( #13, #12, #F0 )
    COP [set_interact] ( &code_06F058 )
    COP [set_flag] ( #$8005 )
    STZ $22
} >
]

code_06F018 {
    COP [yield]
    RTL 
}

code_06F01B {
    COP [set_flag] ( #$8003 )
    COP [queue_sfx_3] ( #0F )
    COP [branch_if_flag] ( #$8005, &code_06F033 )
    COP [set_flag] ( #$8005 )
    COP [set_tile] ( #13, #12, #F0 )
    BRA code_06F018
}

code_06F033 {
    COP [set_flag] ( #$0005 )
    COP [set_tile] ( #13, #12, #F1 )
    COP [spawn_actor_head] ( @actor_06F1E6.code_06F4A1, #$0800 )
    COP [branch_if_flag] ( #$806A, &code_06F018 )
    INC $22
    LDA $22
    CMP #$0003
    BNE code_06F018
    COP [set_flag] ( #$806A )
    BRA code_06F018
}

code_06F058 {
    COP [queue_player_script] ( #01, &code_06F01B )
    RTL 
}