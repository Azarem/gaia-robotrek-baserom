?BANK 07

?INCLUDE 'actor_07E061'

---------------------------------------------

actor_07E005 [
  actor < #00, #00, #49, #00, #00, {

  code_07E00A:
    COP [gate_flag_expr] ( #$10B0, #$80B9 )
    COP [branch_if_map] ( #$00A2, &code_07E032 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &actor_07E061.string_07E0AF )
    COP [request_map] ( #$00A2, #04, #00, #06, #05 )
    COP [mark_resume]
    RTL 
} >
]

code_07E032 {
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_07E041 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_07E032
}

code_07E041 {
    COP [set_anim_spd_vy] ( #04, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #07, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$80B9 )
    COP [destroy_self]
    RTL 
}