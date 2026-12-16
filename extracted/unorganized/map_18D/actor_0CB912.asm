---------------------------------------------

actor_0CB912 [
  actor < #00, #00, #68, #00, #00, {

  code_0CB917:
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_0CB921 )
    RTL 
} >
]

code_0CB921 {
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #04, #25, #20, #07, #17 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #04, #25, #20, #0F, #17 )
    COP [destroy_self]
    RTL 
}