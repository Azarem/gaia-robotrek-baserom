---------------------------------------------

actor_0AAFC1 [
  actor < #00, #00, #49, #00, #00, {

  code_0AAFC6:
    COP [gate_flag_expr] ( #$1104, #$0105 )
    COP [set_interact] ( &code_0AAFE6 )
    COP [solid_on]

  code_0AAFD2:
    COP [mark_resume]
    COP [wait_facing] ( &code_0AAFD2 )
    COP [wander_rect] ( #01, #0C, #1A, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0AAFD2
} >
]

code_0AAFE6 {
    COP [branch_if_companions] ( #$0002, &code_0AB028 )
    COP [branch_if_flag] ( #$8188, &code_0AB015 )
    COP [branch_if_flag] ( #$8105, &code_0AB00C )
    COP [branch_if_flag] ( #$8101, &code_0AB007 )
    COP [show_dialog] ( &string_0AB02D )
    COP [set_flag] ( #$8101 )
    RTL 
}

code_0AB007 {
    COP [show_dialog] ( &string_0AB0A9 )
    RTL 
}

code_0AB00C {
    COP [show_dialog] ( &string_0AB0D2 )
    COP [set_flag] ( #$8103 )
    RTL 
}

code_0AB015 {
    COP [branch_if_flag] ( #$818A, &code_0AB023 )
    COP [show_dialog] ( &string_0AB11B )
    COP [set_flag] ( #$818A )
}

code_0AB023 {
    COP [show_dialog] ( &string_0AB151 )
    RTL 
}

code_0AB028 {
    COP [show_dialog] ( &string_0AB187 )
    RTL 
}

string_0AB02D `[DEF]You're a newcomer.[N][PAU:14]You must have just[N]moved into town.[N]Me, too.[FIN]Moving to a new town[N]is like sleeping on a[N]new mattress.[N][PAU:1E]Kind of exciting.[END]`

string_0AB0A9 `[DEF]It must be fate,[N]us moving to[N]the same town.[END]`

string_0AB0D2 `[DEF]What should I do? It seems[N]no one else was in Pops's[N]house that day...[N][PAU:1E]But it wasn't me...[END]`

string_0AB11B `[DEF]Just now Pops came[N]to apologize.[N]He found the jewels.[N]That was good![NXT]`

string_0AB151 `[DEF]We're going to be[N]neighbors. We can't start[N]off on the wrong foot.[END]`

string_0AB187 `[DEF]Hey, mouse[N]You'd better go before[N]the cat chases you.[END]`