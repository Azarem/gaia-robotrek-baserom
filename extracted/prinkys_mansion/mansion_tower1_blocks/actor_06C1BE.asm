---------------------------------------------

actor_06C1BE [
  actor < #00, #00, #68, #00, #00, {

  code_06C1C3:
    COP [branch_if_flag] ( #$8073, &code_06C1D6 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #03, #3E, #12, #26 )
    COP [destroy_self]
    RTL 
} >
]

code_06C1D6 {
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #00, #3E, #12, #26 )
    COP [destroy_self]
    RTL 
}