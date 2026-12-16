---------------------------------------------

actor_0AAC4F [
  actor < #00, #00, #49, #00, #00, {

  code_0AAC54:
    COP [gate_flag_expr] ( #$1104, #$8105 )
    COP [set_interact] ( &code_0AACA1 )
    COP [solid_on]

  code_0AAC60:
    COP [branch_if_flag] ( #$8003, &code_0AAC71 )
    COP [wait_facing] ( &code_0AAC60 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0AAC60
} >
]

code_0AAC71 {
    COP [solid_off]
    COP [set_anim_spd_vx] ( #06, #01, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vx] ( #06, #01, #01 )
    COP [wait_anim_frames]

  loc_0AAC85:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AAC85

  loc_0AAC92:
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$8105 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0AACA1 {
    COP [branch_if_companions] ( #$0002, &code_0AACB0 )
    COP [show_dialog] ( &string_0AACB5 )
    COP [set_flag] ( #$8002 )
    RTL 
}

code_0AACB0 {
    COP [show_dialog] ( &string_0AAD4A )
    RTL 
}

string_0AACB5 `[DEF][PAL:3]Woman:[N][PAL:0]I don't know anything.[N][PAU:1E]I wanted to see them, but[N]Pops wasn't here...[FIN]I just wanted to wait here[N]for a while. [PAU:1E]That's all.[N]As for the jewels...[N][PAU:1E]I couldn't![END]`

string_0AAD4A `[DEF]Oh, mouse![N]What should I do?[END]`