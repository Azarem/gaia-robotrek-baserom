---------------------------------------------

actor_0689AB [
  actor < #00, #00, #68, #00, #00, {

  code_0689B0:
    COP [branch_if_map] ( #$0021, &code_0689BA )
    COP [set_flag] ( #$801F )
} >
]

code_0689BA {
    COP [branch_if_id_claimed] ( #4B, &code_0689C2 )
    COP [destroy_self]
    RTL 
}

code_0689C2 {
    COP [mark_resume]
    COP [branch_if_tile] ( #FB, &code_0689CA )
    RTL 
}

code_0689CA {
    COP [branch_if_map] ( #$0026, &code_0689E9 )
    COP [branch_if_map] ( #$0025, &code_0689F0 )
    COP [branch_if_map] ( #$0021, &code_0689F7 )
    COP [branch_if_map] ( #$0022, &code_0689FE )
    COP [set_flag] ( #$8345 )
    COP [destroy_self]
    RTL 
}

code_0689E9 {
    COP [set_flag] ( #$8343 )
    COP [destroy_self]
    RTL 
}

code_0689F0 {
    COP [set_flag] ( #$8346 )
    COP [destroy_self]
    RTL 
}

code_0689F7 {
    COP [set_flag] ( #$8344 )
    COP [destroy_self]
    RTL 
}

code_0689FE {
    COP [set_flag] ( #$8342 )
    COP [destroy_self]
    RTL 
}