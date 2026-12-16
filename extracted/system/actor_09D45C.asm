---------------------------------------------

actor_09D45C [
  actor < #00, #00, #68, #00, #00, {

  code_09D461:
    COP [mark_resume]
    COP [branch_if_tile_at] ( #00, #00, #FB, &code_09D46B )
    RTL 
} >
]

code_09D46B {
    COP [branch_if_map] ( #$0075, &code_09D492 )
    COP [branch_if_map] ( #$014D, &code_09D484 )
    COP [branch_if_map] ( #$014E, &code_09D48B )
    COP [set_flag] ( #$8378 )
    COP [destroy_self]
    RTL 
}

code_09D484 {
    COP [set_flag] ( #$8376 )
    COP [destroy_self]
    RTL 
}

code_09D48B {
    COP [set_flag] ( #$8377 )
    COP [destroy_self]
    RTL 
}

code_09D492 {
    COP [set_flag] ( #$838A )
    COP [destroy_self]
    RTL 
}