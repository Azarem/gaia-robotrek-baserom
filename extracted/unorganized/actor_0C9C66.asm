---------------------------------------------

actor_0C9C66 [
  actor < #00, #00, #68, #00, #00, {

  code_0C9C6B:
    COP [mark_resume]
    COP [branch_if_tile_at] ( #00, #00, #FB, &code_0C9C75 )
    RTL 
} >
]

code_0C9C75 {
    COP [branch_if_map] ( #$00D0, &code_0C9C8F )
    COP [branch_if_map] ( #$00CF, &code_0C9C88 )
    COP [set_flag] ( #$836C )
    COP [destroy_self]
    RTL 
}

code_0C9C88 {
    COP [set_flag] ( #$836D )
    COP [destroy_self]
    RTL 
}

code_0C9C8F {
    COP [set_flag] ( #$836E )
    COP [destroy_self]
    RTL 
}