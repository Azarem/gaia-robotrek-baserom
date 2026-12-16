---------------------------------------------

actor_0CAE25 [
  actor < #00, #00, #49, #00, #00, {

  code_0CAE2A:
    COP [gate_flag] ( #$813F )

  loc_0CAE2E:
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #7F, #$1220, #$122D, &code_0CAE40 )
    BRA loc_0CAE2E
} >
]

code_0CAE40 {
    COP [mask_input] ( #$FF50 )
    COP [camera_scroll] ( #00, #00, #F4, #05 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0CAE71 )

  loc_0CAE52:
    COP [walk_to_y] ( #04, #01, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CAE52

  loc_0CAE5F:
    COP [camera_return] ( #05 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$813F )
    COP [set_flag] ( #$819E )
    COP [destroy_self]
    RTL 
}

string_0CAE71 `[DF2][TPL:3]This way. Don't dawdle[N]or I'll leave you behind.[END]`