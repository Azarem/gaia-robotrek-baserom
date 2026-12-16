?BANK 0A

?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0AC275 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC27A:
    COP [gate_flag] ( #$80E5 )
    COP [set_interact] ( &code_0AC2CB )
    COP [solid_on]

  code_0AC284:
    COP [mark_resume]
    COP [branch_if_flag] ( #$80E5, &code_0AC2A4 )
    COP [branch_if_flag] ( #$8001, &code_0AC29D )
    COP [wait_facing] ( &code_0AC284 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0AC284
} >
]

code_0AC29D {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0AC284
}

code_0AC2A4 {
    COP [delay_frames] ( #$003C )

  loc_0AC2A8:
    COP [walk_to_x] ( #0A, #02, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC2A8

  loc_0AC2B5:
    COP [walk_to_y] ( #08, #01, #40 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC2B5

  loc_0AC2C2:
    COP [start_screen_effect_vy] ( #01, #01, #40, #01 )
    COP [destroy_self]
    RTL 
}

code_0AC2CB {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0AC2D6 )
    RTL 
}

string_0AC2D6 `[DEF]Now,[FIN][PAL:2]Quintenix Branch Commander[N]Blackmore[PAL:0] will[N]explain the strategy.[N]I can hardly wait![END]`