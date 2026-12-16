---------------------------------------------

actor_09D499 [
  actor < #00, #00, #68, #00, #00, {

  code_09D49E:
    COP [mark_resume]
    COP [branch_if_tile_at] ( #00, #00, #FB, &code_09D4A8 )
    RTL 
} >
]

code_09D4A8 {
    COP [branch_if_map] ( #$0075, &code_09D4CF )
    COP [branch_if_map] ( #$0167, &code_09D4C8 )
    COP [branch_if_map] ( #$0151, &code_09D4C1 )
    COP [set_flag] ( #$837D )
    COP [destroy_self]
    RTL 
}

code_09D4C1 {
    COP [set_flag] ( #$8388 )
    COP [destroy_self]
    RTL 
}

code_09D4C8 {
    COP [set_flag] ( #$8389 )
    COP [destroy_self]
    RTL 
}

code_09D4CF {
    COP [set_flag] ( #$838B )
    COP [destroy_self]
    RTL 
}