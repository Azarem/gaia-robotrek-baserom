?BANK 06

?INCLUDE 'actor_06EA31'

---------------------------------------------

actor_06EC78 [
  actor < #02, #00, #49, #00, #01, {

  code_06EC7D:
    COP [gate_flag] ( #$817D )
    COP [set_interact] ( &actor_06EA31.code_06EAED )
    COP [solid_on]

  loc_06EC87:
    COP [branch_if_flag] ( #$8001, &code_06EC9A )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8003, &code_06ECA1 )
    BRA loc_06EC87
} >
]

code_06EC9A {
    COP [set_anim] ( #16 )
    COP [wait_anim_done]
    BRA loc_06EC87
}

code_06ECA1 {
    COP [set_anim] ( #0E )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )
    JMP $&actor_06EA31.code_06EA9E
}