---------------------------------------------

actor_09D3F8 [
  actor < #00, #00, #68, #00, #00, {

  code_09D3FD:
    COP [gate_flag] ( #$0108 )
    COP [branch_if_flag] ( #$8126, &code_09D432 )
    COP [branch_if_flags] ( #$2119, #$0124, &code_09D41C )
    COP [branch_if_flag] ( #$8120, &code_09D41C )
    COP [set_flag] ( #$8124 )
    COP [destroy_self]
    RTL 
} >
]

code_09D41C {
    COP [branch_if_flags] ( #$2119, #$0120, &code_09D42B )
    COP [set_flag] ( #$8125 )
    COP [destroy_self]
    RTL 
}

code_09D42B {
    COP [set_flag] ( #$8126 )
    COP [destroy_self]
    RTL 
}

code_09D432 {
    COP [set_flag] ( #$8384 )
    COP [destroy_self]
    RTL 
}