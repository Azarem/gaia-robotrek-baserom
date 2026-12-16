---------------------------------------------

actor_068065 [
  actor < #00, #00, #68, #00, #00, {

  code_06806A:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$0000, #$000F, &code_068076 )
    RTL 
} >
]

code_068076 {
    COP [branch_if_map] ( #$0132, &code_068083 )
    COP [set_flag] ( #$83C1 )
    COP [destroy_self]
    RTL 
}

code_068083 {
    COP [set_flag] ( #$83CF )
    COP [destroy_self]
    RTL 
}