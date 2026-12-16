---------------------------------------------

actor_09B582 [
  actor < #00, #00, #49, #00, #00, {

  code_09B587:
    COP [solid_on]
    COP [set_interact] ( &code_09B59F )

  code_09B58D:
    COP [wait_facing] ( &code_09B58D )
    COP [wander_rect] ( #25, #29, #05, #0A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09B58D
} >
]

code_09B59F {
    COP [branch_if_map] ( #$00B9, &code_09B5AA )
    COP [show_dialog] ( &string_09B5AF )
    RTL 
}

code_09B5AA {
    COP [show_dialog] ( &string_09B649 )
    RTL 
}

string_09B5AF `[DEF]He turned you into a[N]mouse too? Someday[N]this factory will be[N]full of mice! Squeak![FIN]The manager of the[N][PAL:2]Earthquake Device[PAL:0] must be [N]a mouse, too.[N]Where'd he go? Squeak![END]`

string_09B649 `[DEF]A woman was rummaging[N]around in that room. When[N]I peeked in, she screamed[N]and scared me! Squeak![END]`