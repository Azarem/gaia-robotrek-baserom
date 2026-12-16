---------------------------------------------

actor_06808A [
  actor < #00, #00, #68, #00, #00, {

  code_06808F:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$0000, #$0007, &code_06809B )
    RTL 
} >
]

code_06809B {
    COP [branch_if_map] ( #$014A, &code_0680A8 )
    COP [set_flag] ( #$83C2 )
    COP [destroy_self]
    RTL 
}

code_0680A8 {
    COP [set_flag] ( #$83D0 )
    COP [destroy_self]
    RTL 
}