---------------------------------------------

actor_0CBEFC [
  actor < #00, #00, #68, #00, #00, {

  loc_0CBF01:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #17, #21, #01, &code_0CBF12 )
    COP [branch_if_at_xy_facing] ( #17, #23, #FF, &code_0CBF18 )
    RTL 
} >
]

code_0CBF12 {
    COP [set_flag] ( #$815C )
    BRA loc_0CBF01
}

code_0CBF18 {
    COP [set_flag] ( #$015C )
    BRA loc_0CBF01
}