?BANK 09

?INCLUDE 'actor_0988AB'

---------------------------------------------

actor_09B795 [
  actor < #00, #00, #49, #00, #00, {

  code_09B79A:
    COP [gate_flag] ( #$00A8 )
    COP [solid_on]
    COP [set_interact] ( &code_09B7D4 )

  code_09B7A4:
    COP [branch_if_flag] ( #$80AE, &code_09B7C0 )
    COP [mark_resume]
    COP [wait_facing] ( &code_09B7A4 )
    COP [wander_rect_anim] ( #1C, #18, #04, #1A, #22, #2B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09B7A4
} >
]

code_09B7C0 {
    COP [mark_resume]
    COP [wait_facing] ( &code_09B7A4 )
    COP [wander_rect] ( #04, #1A, #22, #2B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09B7C0
}

code_09B7D4 {
    COP [branch_if_companions] ( #$0002, &code_09B7E4 )
    COP [branch_if_focus_id] ( #56, &code_09B7E4 )
    COP [show_dialog] ( &actor_0988AB.string_0988D4 )
    RTL 
}

code_09B7E4 {
    COP [branch_if_flag] ( #$80AE, &code_09B7EF )
    COP [show_dialog] ( &string_09B7F8 )
    RTL 
}

code_09B7EF {
    COP [show_dialog] ( &string_09B843 )
    COP [set_flag] ( #$80BA )
    RTL 
}

string_09B7F8 `[DEF]I was a soldier, too![N]Squeak! I curse the[N]Chief for doing this[N]to me. Squeak![END]`

string_09B843 `[DEF]I accidentally pushed the[N]self-destruct button on[N]the Earthquake Device,[N]and now I'm a mouse![FIN]Turn the switch[N][PAL:2]right 3 times,[N]left twice[PAL:0] and[N]it self-destructs. Squeak![FIN]But I don't worry about[N]that now. I'm comfortable[N]being a mouse! Squeak![END]`