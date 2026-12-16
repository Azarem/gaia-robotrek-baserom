---------------------------------------------

actor_0AC828 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC82D:
    COP [gate_flag] ( #$80E6 )

  loc_0AC831:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8005, &code_0AC840 )
    BRA loc_0AC831
} >
]

code_0AC840 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AC87F )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0AC901 )
    COP [set_flag] ( #$8006 )
    COP [delay_frames] ( #$0040 )

  loc_0AC85E:
    COP [walk_to_x] ( #0E, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC85E

  loc_0AC86B:
    COP [walk_to_y] ( #0B, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC86B

  loc_0AC878:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0AC87F `[DEF][TPL:B]...OK?[N][PAU:1E]Is the [TPL:0] still[N]not clear?[FIN][TPL:A]I can't rely on him for[N]the [TPL:0].[N]It's too important![FIN][TPL:B]An impatient man.[N][PAU:1E]The [TPL:0] will be[N]investigated further.[END]`

string_0AC901 `[DEF][TPL:B]An unusual [PAU:1E]mouse.[N][PAU:1E]His goofy face reminds[N]me of that boy.[FIN][TPL:A]What boy? That's[N]an unforgivable line.[FIN][TPL:B]...That's a secret.[FIN][PAU:3C]Let's go. I want to finish[N]this before the home[N]planet gets wind of it.[END]`