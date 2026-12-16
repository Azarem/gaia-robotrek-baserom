---------------------------------------------

actor_0CAECC [
  actor < #03, #00, #49, #00, #00, {

  code_0CAED1:
    COP [gate_flag] ( #$8141 )
    COP [set_interact] ( &code_0CAF16 )
    COP [solid_on]
    COP [branch_if_flag] ( #$8140, &code_0CAF09 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0028 )
    COP [show_dialog] ( &string_0CAF4A )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0CAFBB )
    COP [set_flag] ( #$0001 )
    COP [show_dialog] ( &string_0CB047 )
    COP [set_flag] ( #$8140 )
    COP [unmask_input] ( #$FF50 )
} >
]

code_0CAF09 {
    COP [mark_resume]
    COP [wait_facing] ( &code_0CAF09 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0CAF09
}

code_0CAF16 {
    COP [show_dialog] ( &string_0CAF1B )
    RTL 
}

string_0CAF1B `[DEF][TPL:3]What?[PAU:1E] What now??[N][PAU:1E]I don't know.[N]Do it yourself![END]`

string_0CAF4A `[DEF][TPL:8]Well, Kotetsu.[FIN]Haven't seen you in a[N]while.[N]Business must be bad.[FIN][TPL:3]You must be joking.[N]I was collecting lots[N]of stuff for you.[NXT]`

string_0CAFBB `[DEF][TPL:8]...Huh?[N][PAU:1E]Who is it?[FIN][TPL:3]Oh...[PAU:14] Oh, no.[N][PAU:14]My protege...[N][PAU:14]Remember him well.[FIN]Anyway, [N]I brought good stuff![N]Your favorites.[N][PAL:3][PAU:14]Mu[PAU:14]fu[PAU:14]fu[PAU:14][PAL:0] too.[NXT]`

string_0CB047 `[DEF][TPL:8]What!? [N][PAU:1E][PAL:3]Mufufu[PAL:0]![N][PAU:1E]Show me.[END]`