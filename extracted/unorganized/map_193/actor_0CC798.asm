---------------------------------------------

actor_0CC798 [
  actor < #02, #00, #49, #00, #00, {

  code_0CC79D:
    COP [gate_flag] ( #$81A4 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0003 )

  loc_0CC7AA:
    COP [branch_if_flag] ( #$8002, &code_0CC7B7 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA loc_0CC7AA
} >
]

code_0CC7B7 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}