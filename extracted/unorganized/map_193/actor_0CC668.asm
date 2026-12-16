---------------------------------------------

actor_0CC668 [
  actor < #03, #00, #49, #00, #00, {

  code_0CC66D:
    COP [gate_flag] ( #$81A4 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0028 )
    COP [show_dialog] ( &string_0CC6A9 )
    COP [set_flag] ( #$8003 )
    COP [show_dialog] ( &string_0CC6D2 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0CC707 )
    COP [set_flag] ( #$8002 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CC73D )
    COP [unmask_input] ( #$FF50 )

  loc_0CC6A2:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CC6A2
} >
]

string_0CC6A9 `[DF2]Have you seen the Princess[N]the Ruler brought?[NXT]`

string_0CC6D2 `[DF2]Is the woman in his[N]room now?[N][PAU:14]I saw her![N][PAU:14]She's cute.[NXT]`

string_0CC707 `[DF2]What? I haven't seen her.[N]A cute Princess?[N]Let's have a look...[NXT]`

string_0CC73D `[DF2][PAU:14]But the [PAU:14]Ruler's Room[N][PAU:14][PAL:2]Key[PAL:0] isn't here.[N]I can't get in.[N][PAU:1E]Too bad!![END]`