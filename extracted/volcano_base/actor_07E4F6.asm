---------------------------------------------

actor_07E4F6 [
  actor < #00, #00, #68, #00, #00, {

  code_07E4FB:
    COP [branch_if_flag] ( #$80B4, &code_07E517 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #26, #30, #1D, #18 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #2B, #30, #1D, #14 )
    BRA code_07E52B
} >
]

code_07E517 {
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #26, #30, #1D, #14 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #2B, #30, #1D, #18 )
}

code_07E52B {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_07E536 )
    BRA code_07E52B
}

code_07E536 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #23 )
    LDA #$0020
    STA $30
    COP [camera_y_shake]
    COP [branch_if_flag] ( #$80B4, &code_07E576 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #26, #30, #1D, #14 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #2B, #30, #1D, #18 )
    COP [set_flag] ( #$80B4 )

  loc_07E562:
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FFF0 )
    COP [mark_resume]
    COP [branch_if_near] ( #FF, #00, #00, #00, #00, &code_07E52B )
    RTL 
}

code_07E576 {
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #26, #30, #1D, #18 )
    STZ $30
    COP [redraw_tile_rows] ( #30, #04, #2B, #30, #1D, #14 )
    COP [set_flag] ( #$00B4 )
    BRA loc_07E562
}