---------------------------------------------

actor_08C062 [
  actor < #00, #00, #49, #00, #00, {

  code_08C067:
    COP [solid_on]
    COP [set_interact] ( &code_08C07F )

  code_08C06D:
    COP [wait_facing] ( &code_08C06D )
    COP [wander_rect] ( #00, #1C, #00, #1C )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_08C06D
} >
]

code_08C07F {
    COP [switch_param] ( #02, #0A, &code_08C092, &code_08C097, &code_08C09C, &code_08C0A1, &code_08C0A6 )
    COP [show_dialog] ( &string_08C0AB )
    RTL 
}

code_08C092 {
    COP [show_dialog] ( &string_08C0FB )
    RTL 
}

code_08C097 {
    COP [show_dialog] ( &string_08C14F )
    RTL 
}

code_08C09C {
    COP [show_dialog] ( &string_08C183 )
    RTL 
}

code_08C0A1 {
    COP [show_dialog] ( &string_08C1DB )
    RTL 
}

code_08C0A6 {
    COP [show_dialog] ( &string_08C222 )
    RTL 
}

string_08C0AB `[DEF]I hear you come from[N]a primitive society where[N]samurai have swords[N]stuffed in their belts.[END]`

string_08C0FB `[DEF]Choco had a beautiful[N]city with both machines[N]and Nature. But now...[N][PAU:1E]How long will it last...[END]`

string_08C14F `[DEF]I don't want to talk to[N]any hicks. [N]I don't want it to rub[N]off on me.[END]`

string_08C183 `[DEF]Everyone's trying to be[N]calm, but I'm scared...[N][PAU:1E]If the Fortress attacks[N]again, what'll we do...[END]`

string_08C1DB `[DEF]The good part about[N]coming here is that I[N]can see Tira close up.[N]She's elegant, and cute![END]`

string_08C222 `[DEF]I don't know what Hackers[N]are, but Choco's[N]scientists will take care[N]of them.[FIN]They're excellent![END]`