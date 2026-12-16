---------------------------------------------

actor_0ABFFF [
  actor < #00, #00, #68, #00, #00, {

  code_0AC004:
    COP [mark_resume]
    COP [branch_if_tile] ( #F9, &code_0AC00C )
    RTL 
} >
]

code_0AC00C {
    COP [branch_if_map] ( #$0104, &code_0AC019 )
    COP [set_flag] ( #$8350 )
    COP [destroy_self]
    RTL 
}

code_0AC019 {
    COP [set_flag] ( #$8351 )
    COP [destroy_self]
    RTL 
}