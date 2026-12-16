---------------------------------------------

actor_068AB9 [
  actor < #00, #00, #68, #00, #00, {

  code_068ABE:
    COP [gate_flag] ( #$8021 )
    COP [set_focus_bind] ( #$004A, #$0001 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$002E )
    COP [show_dialog] ( &string_068B62 )
    COP [unmask_input] ( #$FF50 )

  loc_068ADC:
    COP [yield]
    COP [branch_if_flag] ( #$8001, &code_068AE5 )
    RTL 
} >
]

code_068AE5 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_068AFB )
    COP [set_flag] ( #$0001 )
    COP [unmask_input] ( #$FF50 )
    BRA loc_068ADC
}

string_068AFB `[DEF][PAL:3]Is someone there?[N]Over here! We're over[N]here! The entrance is[N]by dirt![FIN]I'm next to the wall![N]Save me! Waaaah![PAL:0][END]`

string_068B62 `[DEF] I can hear children[N] softly crying.[END]`