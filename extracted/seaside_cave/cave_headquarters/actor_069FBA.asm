---------------------------------------------

actor_069FBA [
  actor < #00, #00, #68, #00, #00, {

  loc_069FBF:
    COP [branch_if_flag] ( #$8030, &code_069FCB )
    COP [branch_if_flag] ( #$8004, &code_069FD3 )
} >
]

code_069FCB {
    COP [spawn_child] ( #11, #00 )
    COP [child_wait]
    BRA loc_069FBF
}

code_069FD3 {
    COP [spawn_child] ( #12, #00 )
    COP [child_wait]
    BRA loc_069FBF
}