---------------------------------------------

actor_06B252 [
  actor < #00, #00, #49, #00, #00, {

  code_06B257:
    COP [gate_flag] ( #$8077 )
    COP [solid_on]
    COP [set_interact] ( &code_06B295 )

  code_06B261:
    COP [branch_if_flag] ( #$8002, &code_06B272 )
    COP [wait_facing] ( &code_06B261 )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    BRA code_06B261
} >
]

code_06B272 {
    COP [walk_to_y] ( #04, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_06B272

  loc_06B27F:
    COP [walk_to_x] ( #07, #01, #2B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B27F

  loc_06B28C:
    COP [set_flag] ( #$8077 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_06B295 {
    COP [branch_if_focus_id] ( #56, &code_06B29F )
    COP [show_dialog] ( &string_06B2A8 )
    RTL 
}

code_06B29F {
    COP [show_dialog] ( &string_06B2B1 )
    COP [set_flag] ( #$8076 )
    RTL 
}

string_06B2A8 `[DEF]Squeak![END]`

string_06B2B1 `[DEF][DLY:1]You... You speak Mouse,[N]don't you? Squeak?[N][PAU:1E]Well, I want to speak to[N]her. Squeak![FIN]My little one is trapped[N]in her bag. I'm so[N]upset! Squeak![END]`