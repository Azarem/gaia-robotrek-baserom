---------------------------------------------

actor_06E406 [
  actor < #00, #00, #68, #00, #00, {

  code_06E40B:
    COP [gate_flag] ( #$805C )

  loc_06E40F:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #00, #07, #FF, &code_06E41A )
    BRA loc_06E40F
} >
]

code_06E41A {
    COP [set_flag] ( #$0062 )
    BRA loc_06E40F
}