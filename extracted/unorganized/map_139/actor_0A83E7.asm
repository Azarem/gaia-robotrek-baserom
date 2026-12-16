?BANK 0A

?INCLUDE 'actor_0A8010'

---------------------------------------------

actor_0A83E7 [
  actor < #00, #00, #49, #00, #00, {

  code_0A83EC:
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A846C )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A8413 )
    COP [npc_spawn_gate]
    COP [set_interact] ( &code_0A8483 )

  code_0A8402:
    COP [mark_resume]
    COP [solid_on]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A8402 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA code_0A8402
} >
]

code_0A8413 {
    COP [teleport_xy_facing] ( #1A, #17, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A848E )

  code_0A841E:
    COP [branch_if_flag] ( #$8001, &code_0A842F )
    COP [wait_facing] ( &code_0A841E )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A841E
}

code_0A842F {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]

  loc_0A8438:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8438

  loc_0A8445:
    COP [walk_to_y] ( #04, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8445

  loc_0A8452:
    COP [walk_to_x] ( #07, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8452

  loc_0A845F:
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A845F
}

code_0A846C {
    COP [teleport_xy_facing] ( #19, #0F, #00 )
    LDA #$0100
    TSB $08
    COP [set_interact] ( &actor_0A8010.code_0A8121 )
    COP [solid_on]

  loc_0A847C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0A847C
}

code_0A8483 {
    COP [branch_if_companions] ( #$0002, &actor_0A8010.code_0A8126 )
    COP [show_dialog] ( &string_0A8493 )
    RTL 
}

code_0A848E {
    COP [show_dialog] ( &string_0A84DA )
    RTL 
}

string_0A8493 `[DEF]Waaah! Waaah![N][PAL:2]A strange looking guy[PAL:0][N]took my candy and[N]my pocket change![END]`

string_0A84DA `[DEF]I donated some of[N]my money, too.[END]`