---------------------------------------------

actor_099F33 [
  actor < #11, #00, #49, #00, #00, {

  code_099F38:
    COP [solid_on]
    COP [set_interact] ( &code_099F6A )
    COP [branch_if_flag] ( #$00A6, &code_099F50 )

  code_099F44:
    COP [wait_facing_anim] ( #10, &code_099F44 )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    BRA code_099F44
} >
]

code_099F50 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09A014 )
    COP [set_flag] ( #$80A6 )
    COP [unmask_input] ( #$FF50 )
    BRA code_099F44
}

code_099F6A {
    COP [show_dialog] ( &string_099F6F )
    RTL 
}

string_099F6F `[DEF]The new Chief has us[N]inventing odd things.[N]We're A [PAL:2]Man-to-Mouse[N]Machine[PAL:0] is the latest.[FIN]I'm checking these parts[N]The Chief says they're[N]an [PAL:2]Old Invention[PAL:0]. [N]I wonder if that's true.[END]`

string_09A014 `[DEF]Thanks! We're too busy[N]to take a break.[N]Put it over there![END]`