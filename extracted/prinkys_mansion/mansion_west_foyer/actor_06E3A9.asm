---------------------------------------------

actor_06E3A9 [
  actor < #00, #00, #68, #00, #00, {

  code_06E3AE:
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$1D0D, #$200D, &code_06E3D2 )
    COP [branch_if_in_rect] ( #7F, #$1D17, #$2017, &code_06E3D2 )
    COP [branch_if_at_xy_facing] ( #08, #28, #FF, &code_06E3EC )
    COP [branch_if_at_xy_facing] ( #17, #14, #FF, &code_06E3EC )
    BRA code_06E3AE
} >
]

code_06E3D2 {
    COP [branch_if_flag] ( #$8004, &code_06E3AE )
    STZ $30
    COP [redraw_tile_rows] ( #40, #04, #10, #00, #10, #1D )
    COP [set_flag] ( #$8004 )
    COP [set_flag] ( #$0005 )
    BRA code_06E3AE
}

code_06E3EC {
    COP [branch_if_flag] ( #$8005, &code_06E3AE )
    STZ $30
    COP [redraw_tile_rows] ( #40, #04, #15, #00, #10, #1D )
    COP [set_flag] ( #$8005 )
    COP [set_flag] ( #$0004 )
    BRA code_06E3AE
}