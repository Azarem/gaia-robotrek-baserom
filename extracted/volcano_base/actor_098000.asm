---------------------------------------------

actor_098000 [
  actor < #00, #00, #49, #00, #00, {

  code_098005:
    COP [gate_flag] ( #$8092 )
    COP [branch_if_map] ( #$0083, &code_09803F )

  code_09800F:
    COP [wait_facing] ( &code_09800F )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_098020 )
    BRA code_09800F
} >
]

code_098020 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd_vy] ( #09, #08, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09805A )
    COP [request_map] ( #$0083, #04, #01, #05, #06 )
    COP [mark_resume]
    RTL 
}

code_09803F {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vy] ( #08, #06, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8092 )
    COP [destroy_self]
    RTL 
}

string_09805A `[DF2]Here it is.[N]The tribute.[N]Take it to the[N]Director's room.[END]`