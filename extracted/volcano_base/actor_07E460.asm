---------------------------------------------

actor_07E460 [
  actor < #00, #00, #68, #00, #00, {

  code_07E465:
    COP [branch_if_flag] ( #$80B3, &code_07E481 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #23, #30, #03, #05 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #20, #30, #09, #05 )
    BRA code_07E495
} >
]

code_07E481 {
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #20, #30, #03, #05 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #23, #30, #09, #05 )
}

code_07E495 {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_07E4A0 )
    BRA code_07E495
}

code_07E4A0 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #23 )
    LDA #$0020
    STA $30
    COP [camera_y_shake]
    COP [branch_if_flag] ( #$80B3, &code_07E4DC )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #20, #30, #03, #05 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #23, #30, #09, #05 )
    COP [set_flag] ( #$80B3 )

  loc_07E4CC:
    COP [unmask_input] ( #$FFF0 )
    COP [mark_resume]
    COP [branch_if_near] ( #FF, #00, #00, #00, #00, &code_07E495 )
    RTL 
}

code_07E4DC {
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #23, #30, #03, #05 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #02, #20, #30, #09, #05 )
    COP [set_flag] ( #$00B3 )
    BRA loc_07E4CC
}