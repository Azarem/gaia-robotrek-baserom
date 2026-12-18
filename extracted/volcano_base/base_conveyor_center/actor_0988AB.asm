?BANK 09

---------------------------------------------

actor_0988AB [
  actor < #00, #00, #49, #00, #00, {

  code_0988B0:
    COP [gate_flag] ( #$8094 )
    COP [solid_on]
    COP [set_interact] ( &code_0988C5 )

  code_0988BA:
    COP [wait_facing] ( &code_0988BA )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0988BA
} >
]

code_0988C5 {
    COP [branch_if_focus_id] ( #56, &code_0988CF )
    COP [show_dialog] ( &string_0988D4 )
    RTL 
}

code_0988CF {
    COP [show_dialog] ( &string_0988E6 )
    RTL 
}

string_0988D4 `[DEF][N]Squeak! Squeak![END]`

string_0988E6 `[DEF]Mice can use this [N][PAL:2]Mouse Hole[PAL:0] to come and[N]go. Handy. Squeak![END]`