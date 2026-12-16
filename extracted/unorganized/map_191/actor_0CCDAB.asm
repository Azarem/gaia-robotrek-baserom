---------------------------------------------

actor_0CCDAB [
  actor < #00, #00, #68, #00, #00, {

  code_0CCDB0:
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_0CCDBA )
    RTL 
} >
]

code_0CCDBA {
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #04, #15, #10, #0F, #07 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #04, #15, #10, #17, #07 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}