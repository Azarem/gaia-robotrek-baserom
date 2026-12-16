---------------------------------------------

actor_06CFF1 [
  actor < #00, #00, #68, #00, #00, {

  code_06CFF6:
    COP [branch_if_flag] ( #$8071, &code_06D00C )

  loc_06CFFC:
    COP [yield]
    COP [branch_if_tile] ( #F9, &code_06D005 )
    BRA loc_06CFFC
} >
]

code_06D005 {
    COP [set_flag] ( #$8071 )
    COP [destroy_self]
    RTL 
}

code_06D00C {
    COP [set_tile_at] ( #00, #$F900 )
    COP [destroy_self]
    RTL 
}