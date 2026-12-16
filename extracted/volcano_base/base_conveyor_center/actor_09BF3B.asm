---------------------------------------------

actor_09BF3B [
  actor < #00, #00, #68, #00, #00, {

  code_09BF40:
    COP [branch_if_flag] ( #$80B7, &code_09BF55 )
    COP [yield]
    COP [branch_if_tile] ( #F9, &code_09BF4E )
    RTL 
} >
]

code_09BF4E {
    COP [set_flag] ( #$80B7 )
    COP [destroy_self]
    RTL 
}

code_09BF55 {
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #36, #19, #02 )
    COP [destroy_self]
    RTL 
}