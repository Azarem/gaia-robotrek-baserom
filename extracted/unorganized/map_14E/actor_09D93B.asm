---------------------------------------------

actor_09D93B [
  actor < #00, #00, #69, #00, #01, {

  code_09D940:
    COP [set_interact] ( &code_09D947 )
    COP [mark_resume]
    RTL 
} >
]

code_09D947 {
    COP [branch_if_flag] ( #$8112, &code_09D950 )
    COP [yield]
    RTL 
}

code_09D950 {
    COP [queue_player_script] ( #01, #$0000 )
    COP [set_flag] ( #$8001 )
    RTL 
}