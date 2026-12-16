---------------------------------------------

actor_088485 [
  actor < #00, #00, #68, #00, #00, {

  code_08848A:
    COP [mark_resume]
    COP [branch_if_tile] ( #F9, &code_088492 )
    RTL 
} >
]

code_088492 {
    COP [branch_if_map] ( #$00C7, &code_0884B1 )
    COP [branch_if_map] ( #$00F1, &code_0884B8 )
    COP [branch_if_map] ( #$00D1, &code_0884BF )
    COP [branch_if_map] ( #$017B, &code_0884C6 )
    COP [set_flag] ( #$834E )
    COP [destroy_self]
    RTL 
}

code_0884B1 {
    COP [set_flag] ( #$836F )
    COP [destroy_self]
    RTL 
}

code_0884B8 {
    COP [set_flag] ( #$834F )
    COP [destroy_self]
    RTL 
}

code_0884BF {
    COP [set_flag] ( #$8354 )
    COP [destroy_self]
    RTL 
}

code_0884C6 {
    COP [set_flag] ( #$837F )
    COP [destroy_self]
    RTL 
}