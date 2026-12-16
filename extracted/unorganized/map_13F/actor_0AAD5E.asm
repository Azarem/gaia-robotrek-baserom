---------------------------------------------

actor_0AAD5E [
  actor < #00, #00, #49, #00, #00, {

  code_0AAD63:
    COP [set_interact] ( &code_0AAD7D )
    COP [solid_on]

  code_0AAD69:
    COP [mark_resume]
    COP [wait_facing] ( &code_0AAD69 )
    COP [wander_rect] ( #00, #06, #00, #07 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0AAD69
} >
]

code_0AAD7D {
    COP [branch_if_companions] ( #$0002, &code_0AADB8 )
    COP [branch_if_flag] ( #$8189, &code_0AADB3 )
    COP [branch_if_flag] ( #$8188, &code_0AADAA )
    COP [branch_if_flag] ( #$8103, &code_0AADA5 )
    COP [branch_if_flag] ( #$8105, &code_0AADA0 )
    COP [show_dialog] ( &string_0AADBD )
    RTL 
}

code_0AADA0 {
    COP [show_dialog] ( &string_0AAE0C )
    RTL 
}

code_0AADA5 {
    COP [show_dialog] ( &string_0AAE3B )
    RTL 
}

code_0AADAA {
    COP [show_dialog] ( &string_0AAED0 )
    COP [set_flag] ( #$8189 )
    RTL 
}

code_0AADB3 {
    COP [show_dialog] ( &string_0AAF59 )
    RTL 
}

code_0AADB8 {
    COP [show_dialog] ( &string_0AAFB0 )
    RTL 
}

string_0AADBD `[DEF]Father thinks jewels are[N]more important than me...[N][PAU:1E]He's always admiring them.[N]I wish they were gone![END]`

string_0AAE0C `[DEF]I was glad they[N]were gone, but I felt[N]sorry for her...[END]`

string_0AAE3B `[DEF]You doubt me? I wouldn't[N]steal my father's things![N][PAU:1E]I didn't like the Jewels,[N]but if he found them...[FIN]... But[N]just before she came[N]I heard a noise from[N]below.[FIN]Like [PAL:2]tiny footsteps[PAL:0].[END]`

string_0AAED0 `[DEF]Thank you.[N][PAU:14]My father said he'd never[N]forgive her. I'm worried[N]about what will happen.[FIN]I want to be friends with[N]the boy at her house.[N]Now we'll become friends.[N]I'm looking forward to it.[END]`

string_0AAF59 `[DEF]My father hasn't mentioned[N]the jewels since.[N]I can become friends with[N]the boy.[FIN]Thanks to you![PAU:1E] Thanks![END]`

string_0AAFB0 `[DEF]Oh, no! A mouse!![END]`