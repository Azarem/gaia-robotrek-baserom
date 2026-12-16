---------------------------------------------

actor_088B07 [
  actor < #00, #00, #68, #00, #00, {

  code_088B0C:
    COP [gate_flag] ( #$83CD )

  loc_088B10:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #07, #20, #FF, &code_088B1B )
    BRA loc_088B10
} >
]

code_088B1B {
    COP [set_flag] ( #$83CD )
    COP [destroy_self]
    RTL 
}