---------------------------------------------

actor_09857F [
  actor < #00, #00, #68, #00, #00, {

  loc_098584:
    COP [branch_if_flag] ( #$0176, &code_098592 )
    COP [spawn_child] ( #21, #00 )
    COP [child_wait]
    BRA loc_098584
} >
]

code_098592 {
    COP [spawn_child] ( #22, #00 )
    COP [child_wait]
    BRA loc_098584
}