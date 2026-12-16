---------------------------------------------

actor_0A9783 [
  actor < #00, #00, #49, #00, #00, {

  code_0A9788:
    COP [solid_on]
    COP [set_interact] ( &code_0A97BA )
    COP [set_focus_bind] ( #$804A, &code_0A97A8 )

  code_0A9794:
    COP [resume_deferred_interact]
    COP [wait_facing] ( &code_0A9794 )
    COP [wander_rect] ( #17, #1B, #03, #05 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A9794
} >
]

code_0A97A8 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0A9904 )
    COP [unmask_input] ( #$FF50 )
    BRA code_0A9794
}

code_0A97BA {
    COP [branch_if_companions] ( #$0002, &code_0A97DE )
    COP [branch_if_flag] ( #$8104, &code_0A97D9 )
    COP [branch_if_flag] ( #$83CE, &code_0A97D4 )
    COP [show_dialog] ( &string_0A97E3 )
    COP [set_flag] ( #$83CE )
}

code_0A97D4 {
    COP [show_dialog] ( &string_0A984D )
    RTL 
}

code_0A97D9 {
    COP [show_dialog] ( &string_0A98BA )
    RTL 
}

code_0A97DE {
    COP [show_dialog] ( &string_0A994D )
    RTL 
}

string_0A97E3 `[DEF][DLY:1]Oh,[PAU:1E] you're the one[N]who saved Polon![N]Are you OK now?[FIN]Polon found you[N]down by the river,[N]took you to her house[N]and took care of you.[NXT]`

string_0A984B `[DLY:0]`

string_0A984D `[DEF][DLY:1]And she went to get you[N]medicine from the [N][PAL:2]Cave[PAL:0].[FIN]That's where the [N][PAL:2]theft ring[PAL:0] is, I hear.[N]When you're better you[N]can go there![DLY:0][END]`

string_0A98BA `[DEF]Polon told me about you.[N]Three people in the world[N]who look just alike.[N][PAU:1E]Medicine! Medicine!![END]`

string_0A9904 `[DEF][DLY:1]You startled me![N][PAU:1E]If you have so much[N]strength all of the sudden[N]you must be fine.[DLY:0][END]`

string_0A994D `[DEF]Oh,[N]a friendly little mouse.[N]Are you hungry?[END]`