---------------------------------------------

actor_088AEA [
  actor < #00, #00, #68, #00, #00, {

  code_088AEF:
    COP [gate_flag] ( #$83CC )

  loc_088AF3:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$0D00, #$0D08, &code_088B00 )
    BRA loc_088AF3
} >
]

code_088B00 {
    COP [set_flag] ( #$83CC )
    COP [destroy_self]
    RTL 
}