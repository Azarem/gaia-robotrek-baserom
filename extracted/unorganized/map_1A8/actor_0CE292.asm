---------------------------------------------

actor_0CE292 [
  actor < #00, #00, #68, #00, #00, {

  loc_0CE297:
    COP [yield]
    COP [branch_if_flag] ( #$8001, &code_0CE2A1 )
    BRA loc_0CE297
} >
]

code_0CE2A1 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_2] ( #05 )
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0D, #2E, #1A, #14 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0D, #2E, #1A, #0A )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0D, #2E, #04, #07 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0D, #2E, #04, #15 )
    COP [unmask_input] ( #$FFF0 )
    COP [delay_frames] ( #$0230 )
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0A, #2E, #1A, #14 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0A, #2E, #1A, #0A )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0A, #2E, #04, #07 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #0A, #2E, #04, #15 )
    COP [set_flag] ( #$0001 )
    BRA loc_0CE297
}