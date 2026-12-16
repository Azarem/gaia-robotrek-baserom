?BANK 06

?INCLUDE 'actor_06EA31'

---------------------------------------------

actor_06ECAD [
  actor < #03, #00, #49, #00, #01, {

  code_06ECB2:
    COP [gate_flag] ( #$817D )
    COP [set_interact] ( &actor_06EA31.code_06EAED )
    COP [solid_on]

  loc_06ECBC:
    COP [branch_if_flag] ( #$8001, &code_06ECCF )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8003, &code_06ECD6 )
    BRA loc_06ECBC
} >
]

code_06ECCF {
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    BRA loc_06ECBC
}

code_06ECD6 {
    COP [set_anim] ( #0F )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )
    JMP $&actor_06EA31.code_06EA9E
}