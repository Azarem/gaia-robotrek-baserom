---------------------------------------------

actor_09D439 [
  actor < #00, #00, #68, #00, #00, {

  loc_09D43E:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #07, #01, #FF, &code_09D450 )
    COP [branch_if_at_xy_facing] ( #07, #03, #FF, &code_09D456 )
    BRA loc_09D43E
} >
]

code_09D450 {
    COP [set_flag] ( #$81CD )
    BRA loc_09D43E
}

code_09D456 {
    COP [set_flag] ( #$01CD )
    BRA loc_09D43E
}