---------------------------------------------

actor_06A26D [
  actor < #00, #00, #68, #00, #00, {

  loc_06A272:
    COP [branch_if_flag] ( #$802D, &code_06A29C )
    COP [branch_if_flag] ( #$8003, &code_06A294 )
    COP [branch_if_flag] ( #$8002, &code_06A28C )
    COP [spawn_child] ( #14, #00 )
    COP [child_wait]
    BRA loc_06A272
} >
]

code_06A28C {
    COP [spawn_child] ( #15, #00 )
    COP [child_wait]
    BRA loc_06A272
}

code_06A294 {
    COP [spawn_child] ( #16, #00 )
    COP [child_wait]
    BRA loc_06A272
}

code_06A29C {
    COP [spawn_child] ( #17, #00 )
    COP [child_wait]
    BRA loc_06A272
}