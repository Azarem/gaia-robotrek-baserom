---------------------------------------------

actor_08AE0E [
  actor < #00, #00, #49, #00, #00, {

  code_08AE13:
    COP [solid_on]
    COP [set_interact] ( &code_08AE2B )

  code_08AE19:
    COP [wait_facing] ( &code_08AE19 )
    COP [wander_rect] ( #00, #1C, #11, #1C )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_08AE19
} >
]

code_08AE2B {
    COP [switch_param] ( #02, #02, &code_08AE4A )
    COP [branch_if_flag] ( #$8134, &code_08AE45 )
    COP [show_dialog] ( &string_08AE5A )
    COP [set_interact] ( &code_08AE40 )
    RTL 
}

code_08AE40 {
    COP [show_dialog] ( &string_08AEBC )
    RTL 
}

code_08AE45 {
    COP [show_dialog] ( &string_08AEEF )
    RTL 
}

code_08AE4A {
    COP [branch_if_flag] ( #$8134, &code_08AE55 )
    COP [show_dialog] ( &string_08AEF3 )
    RTL 
}

code_08AE55 {
    COP [show_dialog] ( &string_08AF6D )
    RTL 
}

string_08AE5A `[DEF]I heard about you. How[N]do you like our planet?[N]This is the Shelter.[FIN][::]If we had a real Lab[N]we could make weapons[N]and get our revenge.[END]`

string_08AEBC `[DEF]Did you see Tira?[N]She's in the [PAL:2]HQ[PAL:0][N]behind the Meeting Room.[END]`

string_08AEEF `[DEF][JMP:&string_08AE5A+M]`

string_08AEF3 `[DEF]Are you?[N]Did you bring[N]the [TPL:0] stone?[FIN]I was against it.[N]After all, it's an old[N]invention.[FIN]We have to see Tira.[N]Then we can talk.[N]I'll check the[N]stone later.[END]`

string_08AF6D `[DEF]Tetron! It's stupid[N]to rely on such an[N]old invention![END]`