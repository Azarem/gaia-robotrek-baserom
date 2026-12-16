---------------------------------------------

actor_06EA0E [
  actor < #00, #00, #68, #00, #00, {

  loc_06EA13:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #07, #11, #FF, &code_06EA25 )
    COP [branch_if_at_xy_facing] ( #07, #13, #FF, &code_06EA2B )
    BRA loc_06EA13
} >
]

code_06EA25 {
    COP [set_flag] ( #$8168 )
    BRA loc_06EA13
}

code_06EA2B {
    COP [set_flag] ( #$0168 )
    BRA loc_06EA13
}