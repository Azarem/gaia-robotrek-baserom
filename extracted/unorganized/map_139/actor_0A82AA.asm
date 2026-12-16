?BANK 0A

?INCLUDE 'actor_0A8010'

---------------------------------------------

actor_0A82AA [
  actor < #00, #00, #49, #00, #00, {

  code_0A82AF:
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A8349 )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A82DD )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_0A8360 )

  code_0A82C7:
    COP [mark_resume]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A82C7 )
    COP [wander_rect] ( #00, #22, #00, #2C )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A82C7
} >
]

code_0A82DD {
    COP [teleport_xy_facing] ( #1A, #15, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A836B )

  code_0A82E8:
    COP [branch_if_flag] ( #$8001, &code_0A830C )
    COP [branch_if_flag] ( #$8005, &code_0A82FF )
    COP [wait_facing] ( &code_0A82E8 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A82E8
}

code_0A82FF {
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8005, &code_0A82FF )
    BRA code_0A82E8
}

code_0A830C {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]

  loc_0A8315:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8315

  loc_0A8322:
    COP [walk_to_y] ( #04, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8322

  loc_0A832F:
    COP [walk_to_x] ( #07, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A832F

  loc_0A833C:
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A833C
}

code_0A8349 {
    COP [teleport_xy_facing] ( #18, #0F, #00 )
    LDA #$0100
    TSB $08
    COP [solid_on]
    COP [set_interact] ( &actor_0A8010.code_0A8121 )

  loc_0A8359:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0A8359
}

code_0A8360 {
    COP [branch_if_companions] ( #$0002, &actor_0A8010.code_0A8126 )
    COP [show_dialog] ( &string_0A8370 )
    RTL 
}

code_0A836B {
    COP [show_dialog] ( &string_0A83B6 )
    RTL 
}

string_0A8370 `[DEF]The other day I[N]followed a suspicious man,[N]but he disappeared on the[N]way to the Cave...[END]`

string_0A83B6 `[DEF]I don't want a Mayor's[N]house. They should[N]build a game center![END]`