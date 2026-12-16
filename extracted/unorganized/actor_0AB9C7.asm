---------------------------------------------

actor_0AB9C7 [
  actor < #00, #00, #68, #00, #00, {

  code_0AB9CC:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$1000, #$1E0E, &code_0AB9E1 )
    COP [branch_if_in_rect] ( #7F, #$0020, #$0E2E, &code_0AB9E8 )
    RTL 
} >
]

code_0AB9E1 {
    COP [set_flag] ( #$83D2 )
    COP [destroy_self]
    RTL 
}

code_0AB9E8 {
    COP [set_flag] ( #$83D3 )
    COP [destroy_self]
    RTL 
}