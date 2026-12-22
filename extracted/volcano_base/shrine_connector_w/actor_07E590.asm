---------------------------------------------

actor_07E590 [
  actor < #00, #00, #69, #00, #01, {

  code_07E595:
    COP [set_interact] ( &code_07E59D )
} >
]

code_07E599 {
    COP [yield]
    BRA code_07E599
}

code_07E59D {
    COP [switch_counter] ( #01, #02, &code_07E5DA, &code_07E5ED )
    COP [branch_if_flag] ( #$8380, &code_07E5D4 )
    COP [queue_player_script] ( #09, &code_07E5B1 )
    RTL 
}

code_07E5B1 {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_2] ( #08 )
    COP [delay_frames] ( #$003C )
    COP [unmask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #10 )
    COP [set_flag] ( #$8380 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #21, #35, #2B, #22 )
    COP [destroy_self]
    RTL 
}

code_07E5D4 {
    COP [queue_player_script] ( #09, #$0000 )
    RTL 
}

code_07E5DA {
    COP [queue_player_script] ( #09, &code_07E5E0 )
    RTL 
}

code_07E5E0 {
    COP [queue_sfx_2] ( #09 )
    COP [set_flag] ( #$8001 )
    COP [set_resume] ( @code_07E599 )
    RTL 
}

code_07E5ED {
    COP [queue_player_script] ( #09, &code_07E5F3 )
    RTL 
}

code_07E5F3 {
    COP [mask_input] ( #$FFF0 )
    INC $05DA
    COP [queue_sfx_2] ( #09 )
    COP [delay_frames] ( #$0020 )
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$00B3, #04, #01, #17, #3C )
    STZ $05DA
    COP [mark_resume]
    RTL 
}