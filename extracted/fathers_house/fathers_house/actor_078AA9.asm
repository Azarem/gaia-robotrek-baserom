---------------------------------------------

actor_078AA9 [
  actor < #00, #00, #68, #00, #00, {

  loc_078AAE:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #0A, #06, #FF, &code_078ABF )
    COP [branch_if_at_xy_facing] ( #07, #1C, #FF, &code_078AC5 )
    RTL 
} >
]

code_078ABF {
    COP [set_flag] ( #$803D )
    BRA loc_078AAE
}

code_078AC5 {
    COP [set_flag] ( #$003D )
    BRA loc_078AAE
}