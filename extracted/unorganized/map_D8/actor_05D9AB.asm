?BANK 05

?INCLUDE 'actor_05EAFF'

---------------------------------------------

actor_05D9AB [
  actor < #00, #00, #49, #00, #00, {

  code_05D9B0:
    COP [branch_if_flags] ( #$10C9, #$00CA, &code_05D9C6 )
    COP [gate_flag_expr] ( #$134C, #$80CA )
    COP [solid_on]
    COP [set_interact] ( &code_05DA41 )
    BRA code_05D9CC
} >
]

code_05D9C6 {
    COP [solid_on]
    COP [set_interact] ( &code_05DA6D )
}

code_05D9CC {
    COP [branch_if_at_xy_facing] ( #07, #15, #FF, &code_05D9D3 )
}

code_05D9D3 {
    COP [wait_facing] ( &code_05D9CC )
    COP [wander_rect] ( #02, #0B, #17, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05D9CC
}

code_05D9E5 {
    COP [walk_to_x] ( #06, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05D9E5

  loc_05D9F2:
    COP [walk_to_y] ( #05, #02, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05D9F2

  loc_05D9FF:
    COP [set_anim_spd] ( #00, #78 )
    COP [wait_anim_frames]

  loc_05DA05:
    COP [walk_to_y] ( #04, #01, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05DA05

  loc_05DA12:
    COP [show_dialog] ( &string_05DC45 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$80C9 )
    BRA code_05D9C6
}

code_05DA20 {
    COP [walk_to_x] ( #06, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05DA20

  loc_05DA2D:
    COP [walk_to_y] ( #05, #02, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05DA2D

  loc_05DA3A:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_05DA41 {
    COP [branch_if_companions] ( #$0002, &actor_05EAFF.code_05EB77 )
    COP [branch_if_flag] ( #$80C7, &code_05DA5B )
    COP [show_dialog] ( &string_05DA90 )
    COP [set_interact] ( &code_05DA56 )
    RTL 
}

code_05DA56 {
    COP [show_dialog] ( &string_05DB90 )
    RTL 
}

code_05DA5B {
    COP [show_dialog] ( &string_05DBCB )
    COP [set_interact] ( #$0000 )
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_05D9E5 )
    RTL 
}

code_05DA6D {
    COP [branch_if_companions] ( #$0002, &actor_05EAFF.code_05EB77 )
    COP [branch_if_flag] ( #$80C8, &code_05DA7E )
    COP [show_dialog] ( &string_05DC74 )
    RTL 
}

code_05DA7E {
    COP [show_dialog] ( &string_05DCA0 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$80CA )
    COP [set_resume] ( @code_05DA20 )
    RTL 
}

string_05DA90 `[DEF][TPL:4]I heard you were arrested[N]on suspicion of stealing[N]the Mayor's Jewelry.[FIN]I know.[N]You're kind of goofy,[N]you would never steal.[N]It's a plot against you.[FIN]The Mayor's acting[N]strange. Have you heard[N]the rumors?[FIN]I'm sure there's[N]something to them.[FIN]No matter how many times[N]I see him, he won't[N]let on what he's doings.[N]Ah, it's so frustrating![END]`

string_05DB90 `[DEF][TPL:4]The Mayor and you...[N]I smell a rat. Call it[N]a journalist's hunch.[END]`

string_05DBCB `[DEF][TPL:4][DLY:1]...What?[PAU:1E] The guy in the[N]Mayor's office[N]is a fake!?[FIN][DLY:0]Hmmm...[PAU:1E] Just as[N]I suspected![N]I'll investigate further,[N]then I'll expose him![END]`

string_05DC45 `[DF2][TPL:4]He won't give himself[N]away! I can't tell him[N]from the real Mayor![END]`

string_05DC74 `[DEF][TPL:4]There must be some way[N]to tell...[N]Well,[PAU:1E] any ideas?[END]`

string_05DCA0 `[DEF][TPL:4][DLY:9]......[PAU:3C][DLY:1]Got it![N][PAU:1E]The Mayor hates dogs.[N]Everybody knows that![FIN][DLY:0]So, [NAM:0] bring the[N]dog to his office.[N]I'll go first, and ask[N]for an interview![END]`