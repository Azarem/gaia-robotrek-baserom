---------------------------------------------

actor_07F014 [
  actor < #00, #00, #68, #00, #00, {

  loc_07F019:
    COP [yield]
    COP [branch_if_flag] ( #$0368, &code_07F023 )
    BRA loc_07F019
} >
]

code_07F023 {
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #18, #08, #16, #2C )
    COP [set_flag] ( #$00B3 )
    COP [set_flag] ( #$00B4 )
    COP [set_flag] ( #$809D )
    COP [destroy_self]
    RTL 
}