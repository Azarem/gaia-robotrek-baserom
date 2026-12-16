?BANK 0A

?INCLUDE 'actor_0A8010'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0A919B [
  actor < #00, #00, #49, #00, #00, {

  code_0A91A0:
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A923C )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A91C7 )
    COP [npc_spawn_gate]
    COP [set_interact] ( &code_0A9253 )

  code_0A91B6:
    COP [mark_resume]
    COP [solid_on]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A91B6 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0A91B6
} >
]

code_0A91C7 {
    COP [teleport_xy_facing] ( #16, #15, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A925E )

  code_0A91D2:
    COP [branch_if_flag] ( #$8002, &code_0A91F6 )
    COP [branch_if_flag] ( #$8005, &code_0A91E9 )
    COP [wait_facing] ( &code_0A91D2 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A91D2
}

code_0A91E9 {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8005, &code_0A91E9 )
    BRA code_0A91D2
}

code_0A91F6 {
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0A91F6

  loc_0A9203:
    COP [walk_to_y] ( #04, #11, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9203

  loc_0A9210:
    COP [walk_to_x] ( #07, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9210

  loc_0A921D:
    COP [solid_off]
    STZ $30

  loc_0A9221:
    COP [walk_seeks] ( #01, #03, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0A9221

  loc_0A922B:
    COP [walk_to_y] ( #04, #11, #0E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A922B

  loc_0A9238:
    COP [set_flag] ( #$8003 )
}

code_0A923C {
    COP [teleport_xy_facing] ( #19, #0E, #00 )
    LDA #$0100
    TSB $08
    COP [set_interact] ( &actor_0A8010.code_0A8121 )
    COP [solid_on]

  loc_0A924C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0A924C
}

code_0A9253 {
    COP [branch_if_companions] ( #$0002, &code_0A9269 )
    COP [show_dialog] ( &string_0A926E )
    RTL 
}

code_0A925E {
    COP [branch_if_companions] ( #$0002, &code_0A9269 )
    COP [show_dialog] ( &string_0A92B8 )
    RTL 
}

code_0A9269 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}

string_0A926E `[DEF]You're aren't from the [N][PAL:2]theft ring[PAL:0], are you?[N][PAU:1E]No, a thief wouldn't look[N]so goofy.[END]`

string_0A92B8 `[DEF]Now the area will be[N]gradually developed. I'm[N]looking forward to[N]the future.[END]`