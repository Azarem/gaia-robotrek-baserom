---------------------------------------------

actor_0CB219 [
  actor < #00, #00, #68, #00, #00, {

  code_0CB21E:
    COP [branch_if_flag] ( #$019E, &code_0CB22C )
    COP [spawn_child] ( #36, #00 )
    COP [child_wait]
    BRA code_0CB21E
} >
]

code_0CB22C {
    COP [branch_if_flag] ( #$819E, &code_0CB21E )
    COP [spawn_child] ( #37, #00 )
    COP [child_wait]
    BRA code_0CB22C
}