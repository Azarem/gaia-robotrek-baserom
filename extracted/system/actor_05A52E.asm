---------------------------------------------

actor_05A52E [
  actor < #00, #00, #69, #00, #01, {

  code_05A533:
    COP [set_interact] ( &code_05A55E )
    COP [branch_if_flag] ( #$0035, &code_05A55B )
    COP [branch_if_can_afford] ( #$0100, &code_05A55B )
    COP [branch_if_can_afford] ( #$0050, &code_05A557 )
    COP [branch_if_can_afford] ( #$0010, &code_05A553 )
    COP [set_flag] ( #$81C6 )
} >
]

code_05A553 {
    COP [set_flag] ( #$81C7 )
}

code_05A557 {
    COP [set_flag] ( #$81C8 )
}

code_05A55B {
    COP [mark_resume]
    RTL 
}

code_05A55E {
    COP [queue_player_script] ( #0C, #$0000 )
    RTL 
}