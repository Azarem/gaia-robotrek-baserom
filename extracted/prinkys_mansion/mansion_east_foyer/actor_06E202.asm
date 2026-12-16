---------------------------------------------

actor_06E202 [
  actor < #00, #00, #68, #00, #00, {

  code_06E207:
    COP [gate_flag] ( #$8361 )
    COP [solid_on_at] ( #FF, #00 )

  loc_06E20F:
    COP [mark_resume]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06E219 )
    RTL 
} >
]

code_06E219 {
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_3] ( #25 )
    COP [start_screen_effect_vx] ( #02, #02, #40, #01 )
    COP [delay_frames] ( #$0050 )
    COP [show_dialog] ( &string_06E234 )
    COP [unmask_input] ( #$FF50 )
    BRA loc_06E20F
}

string_06E234 `[DEF][N] ..........?[END]`