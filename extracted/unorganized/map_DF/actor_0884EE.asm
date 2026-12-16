---------------------------------------------

actor_0884EE [
  actor < #00, #00, #49, #00, #00, {

  code_0884F3:
    COP [gate_flag] ( #$80CE )
    COP [solid_on]
    COP [set_interact] ( &code_088536 )

  code_0884FD:
    COP [mark_resume]
    COP [wait_facing] ( &code_0884FD )
    COP [wander_rect] ( #15, #1A, #0A, #0A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0884FD

  code_088511:
    COP [set_flag] ( #$80CE )

  loc_088515:
    COP [walk_to_x] ( #06, #12, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_088515

  loc_088522:
    COP [walk_to_y] ( #04, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_088522

  loc_08852F:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
} >
]

code_088536 {
    COP [branch_if_companions] ( #$0002, &code_088573 )
    COP [branch_if_flag] ( #$834E, &code_088560 )
    COP [branch_if_flag] ( #$80CC, &code_08856E )
    COP [show_dialog] ( &string_088578 )
    COP [set_interact] ( &code_088555 )
    COP [set_flag] ( #$80C7 )
    RTL 
}

code_088555 {
    COP [branch_if_companions] ( #$0002, &code_088573 )
    COP [show_dialog] ( &string_088684 )
    RTL 
}

code_088560 {
    COP [show_dialog] ( &string_088706 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_088511 )
    RTL 
}

code_08856E {
    COP [show_dialog] ( &string_0887C3 )
    RTL 
}

code_088573 {
    COP [show_dialog] ( &string_0887F6 )
    RTL 
}

string_088578 `[DEF][TPL:9][NAM:0]!![N]Get me out of here![N]The new Mayor is a fake![FIN]Rose... She's such a[N]fake! She stole 3 stones[N]from me, then locked[N]me in here![FIN]There's one good thing.[N][PAL:2]She took two of them, but[N]I hid one in a place[N]she'll never find[PAL:0].[FIN]If you get me out of here[N]I will give you the stone![N]Please! I must expose that[N]Mayor for what he is![END]`

string_088684 `[DEF][TPL:9]I did bad things to you,[N]but it was her idea.[FIN]I was suspicious[N]of her, too...[FIN]If you can get me out[N]I will give the stone back![N]Please expose the Mayor[N]for what he really is![END]`

string_088706 `[DEF][TPL:9][NAM:0]! You saved me![N]I owe you my life![FIN]Oh, yeah. The stone.[N]There's a [PAL:2]Fireplace[PAL:0][N]in the next room leading[N]to a hidden room.[FIN]Your stone is there.[N]But do it quickly! It's[N]been nothing but trouble.[N][PAU:1E]Something awful happened![END]`

string_0887C3 `[DEF][TPL:9][NAM:0], isn't it?[N]Where did you come from?[N]Quick, open the door![END]`

string_0887F6 `[DEF][TPL:9]... A mouse? Man or[N]mouse, I don't care![N]Get me out of here!![END]`