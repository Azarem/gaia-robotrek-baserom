---------------------------------------------

actor_06A2C7 [
  actor < #00, #00, #49, #00, #01, {

  code_06A2CC:
    COP [gate_flag] ( #$8031 )
    COP [solid_on]
    COP [set_interact] ( &code_06A2DD )

  loc_06A2D6:
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    BRA loc_06A2D6
} >
]

code_06A2DD {
    COP [show_dialog] ( &string_06A2E2 )
    RTL 
}

string_06A2E2 `[DEF] He doesn't answer...[N] He must have passed out...[END]`