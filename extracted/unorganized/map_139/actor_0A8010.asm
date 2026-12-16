?BANK 0A

?INCLUDE 'actor_0CAB41'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0A8010 [
  actor < #00, #00, #49, #00, #00, {

  code_0A8015:
    COP [branch_if_flag] ( #$019C, &code_0A8060 )
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A80E4 )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A809D )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_0A80FB )

  code_0A8033:
    COP [mark_resume]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A8033 )
    COP [wander_rect] ( #10, #21, #24, #24 )
    COP [step_begin]
    COP [wait_anim_frames]

  loc_0A8045:
    COP [step_end]
    BRA code_0A8033

  code_0A8049:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0A804D:
    COP [mark_resume]
    COP [follower_step] ( #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_0A804D

  loc_0A8058:
    XCE 
    BRA loc_0A8045

  loc_0A805B:
    NOP 
    COP [solid_on]
    BRA code_0A8033
} >
]

code_0A8060 {
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #17, #27, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0338 )
    COP [mask_input] ( #$FF50 )
    COP [gosub_far] ( @actor_0CAB41.code_0CAC14 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0A8130 )

  loc_0A8083:
    COP [walk_to_x] ( #0C, #03, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8083

  loc_0A8090:
    COP [set_flag] ( #$819C )
    COP [solid_off]
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0A809D {
    COP [teleport_xy_facing] ( #16, #17, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A811C )

  code_0A80A8:
    COP [branch_if_flag] ( #$8001, &code_0A80B9 )
    COP [wait_facing] ( &code_0A80A8 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A80A8
}

code_0A80B9 {
    COP [delay_frames] ( #$0030 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8002 )

  loc_0A80CA:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A80CA

  loc_0A80D7:
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A80D7
}

code_0A80E4 {
    COP [teleport_xy_facing] ( #17, #0F, #00 )
    LDA #$0100
    TSB $08
    COP [solid_on]
    COP [set_interact] ( &code_0A8121 )

  loc_0A80F4:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0A80F4
}

code_0A80FB {
    COP [branch_if_companions] ( #$0002, &code_0A8126 )
    COP [branch_if_flag] ( #$83D1, &code_0A8117 )
    COP [branch_if_flag] ( #$8104, &code_0A8112 )
    COP [show_dialog] ( &string_0A815A )
    RTL 
}

code_0A8112 {
    COP [show_dialog] ( &string_0A8196 )
    RTL 
}

code_0A8117 {
    COP [show_dialog] ( &string_0A820A )
    RTL 
}

code_0A811C {
    COP [show_dialog] ( &string_0A8242 )
    RTL 
}

code_0A8121 {
    COP [show_dialog] ( &string_0A8280 )
    RTL 
}

code_0A8126 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E518 )
    COP [set_resume] ( @code_0A8049 )
    RTL 
}

string_0A8130 `[DEF][DLY:6]............  [N]Ooo...[PAU:1E][DLY:1] Ooowaaaaaah![END]`

string_0A815A `[DEF]Hey, are you [PAL:2]Polon's [N]freeloader[PAL:0]?[N]Where did you come from?[N]Was it magic?[END]`

string_0A8196 `[DEF]Ah! Magic boy![N][PAU:1E]By the way, there was a [N][PAL:2]Woman[PAL:0] asking for you.[FIN]What? [PAU:1E]The woman?[N][PAU:1E]She went into[N]the [PAL:2]Tool Shop.[FIN][PAL:0][PAU:1E]You get around![END]`

string_0A820A `[DEF]Polon is a very beautiful[N]young lady.[N][PAU:14]Be careful on the road.[END]`

string_0A8242 `[DEF]They should build a[N]cool building, like[N]the Enix building[N]in Kurokawa.[END]`

string_0A8280 `[DEF]I can't take a picture if[N]you look so tense.[N]Don't talk![END]`