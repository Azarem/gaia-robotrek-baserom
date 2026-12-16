---------------------------------------------

actor_09A12E [
  actor < #02, #00, #69, #00, #01, {

  code_09A133:
    COP [set_interact] ( &code_09A168 )

  loc_09A137:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #17, #21, #FF, &code_09A148 )
    COP [branch_if_at_xy_facing] ( #17, #23, #FF, &code_09A14E )
    RTL 
} >
]

code_09A148 {
    COP [set_flag] ( #$80B8 )
    BRA loc_09A137
}

code_09A14E {
    COP [set_flag] ( #$00B8 )
    BRA loc_09A137

  loc_09A154:
    COP [delay_frames] ( #$0006 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #04, #2F, #17, #25 )
    COP [unmask_input] ( #$FF50 )
    BRA loc_09A137
}

code_09A168 {
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #05, #2F, #17, #25 )
    COP [branch_if_flag] ( #$844E, &code_09A192 )
    COP [queue_player_script] ( #07, &code_09A182 )
    RTL 
}

code_09A182 {
    COP [show_dialog] ( &string_09A19E )
    STZ $30
    COP [give_reward] ( #$C04E )
    COP [set_flag] ( #$81CF )
    BRA loc_09A154
}

code_09A192 {
    COP [queue_player_script] ( #06, &code_09A198 )
    RTL 
}

code_09A198 {
    COP [show_dialog] ( &string_09A19E )
    BRA loc_09A154
}

string_09A19E `[DEF] [NAM:0] finds a book.[N] The [PAL:2]Chameleon Glasses[PAL:0][N] are described there.[END]`