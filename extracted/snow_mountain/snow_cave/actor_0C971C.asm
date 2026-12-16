---------------------------------------------

actor_0C971C [
  actor < #01, #00, #49, #00, #00, {

  code_0C9721:
    COP [solid_on]
    COP [set_interact] ( &code_0C9756 )
    COP [branch_if_flag] ( #$81C4, &code_0C974B )
    COP [mark_resume]
    COP [branch_if_y_facing] ( #06, #FF, &code_0C9736 )
    RTL 
} >
]

code_0C9736 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0C976A )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$81C4 )
}

code_0C974B {
    COP [wait_facing] ( &code_0C974B )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0C974B
}

code_0C9756 {
    COP [branch_if_flag] ( #$81C5, &code_0C9765 )
    COP [show_dialog] ( &string_0C979F )
    COP [set_flag] ( #$81C5 )
    RTL 
}

code_0C9765 {
    COP [show_dialog] ( &string_0C98A5 )
    RTL 
}

string_0C976A `[DEF]I'm sorry![N]I won't escape again![N][PAU:78]...What?[N]Are you a Hacker?[END]`

string_0C979F `[DEF]I was a Hacker[N]Soldier, but I[N]heard something awful.[N]I got scared and ran.[FIN]The Hackers have built[N]a terrible Laser weapon[N]in order to take over[N]this planet...[FIN]I had no idea they[N]had such a terrible[N]plan in mind...[N][PAU:1E]It makes me shudder.[FIN][::]You should have[N]the Jewel Box that's in[N]this cave. Open it up.[N]I don't want it anymore.[END]`

string_0C98A5 `[DEF][JMP:&string_0C979F+M]`

string_0C98A9 `[END]`