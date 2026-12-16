?BANK 05

?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0589D9 [
  actor < #00, #00, #49, #00, #00, {

  code_0589DE:
    COP [branch_if_flags] ( #$1129, #$012A, &code_058A82 )
    COP [branch_if_flags] ( #$10D2, #$00D8, &code_058A49 )
    COP [gate_flag_expr] ( #$1175, #$0021 )
    COP [branch_if_flags] ( #$1020, #$0175, &code_058A33 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_058A98 )
    COP [set_interact_alt] ( &code_058ADE )

  code_058A08:
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_058A08 )
    COP [wander_rect] ( #15, #23, #26, #28 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_058A08

  code_058A1C:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_058A20:
    COP [mark_resume]
    COP [follower_step] ( #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_058A20

  loc_058A2B:
    TYA 
    TXA 
    NOP 
    NOP 
    COP [solid_on]
    BRA code_058A08
} >
]

code_058A33 {
    COP [teleport_xy_facing] ( #1D, #23, #02 )
    COP [set_interact] ( &code_058AB7 )
    COP [solid_on]

  code_058A3E:
    COP [wait_facing] ( &code_058A3E )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_058A3E
}

code_058A49 {
    COP [gate_flag] ( #$80D4 )
    COP [teleport_xy_facing] ( #17, #26, #00 )
    COP [mark_resume]
    COP [branch_if_in_rect] ( #7F, #$2312, #$2D1A, &code_058A5E )
    RTL 
}

code_058A5E {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_058CF4 )
    COP [set_flag] ( #$800A )

  loc_058A6A:
    COP [walk_to_y] ( #04, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_058A6A

  loc_058A77:
    COP [set_flag] ( #$80D4 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_058A82 {
    COP [teleport_xy_facing] ( #12, #24, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_058ACB )

  code_058A8D:
    COP [wait_facing] ( &code_058A8D )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_058A8D
}

code_058A98 {
    COP [branch_if_companions] ( #$0002, &code_058AC1 )
    COP [branch_if_flag] ( #$8115, &code_058B2F )
    COP [branch_if_flags] ( #$10D8, #$0115, &code_058AD6 )
    COP [branch_if_flag] ( #$8021, &code_058ABC )
    COP [show_dialog] ( &string_058B34 )
    RTL 
}

code_058AB7 {
    COP [show_dialog] ( &string_058BBF )
    RTL 
}

code_058ABC {
    COP [show_dialog] ( &string_058BE1 )
    RTL 
}

code_058AC1 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E518 )
    COP [set_resume] ( @code_058A1C )
    RTL 
}

code_058ACB {
    COP [branch_if_companions] ( #$0002, &code_058AC1 )
    COP [show_dialog] ( &string_058D63 )
    RTL 
}

code_058AD6 {
    COP [show_dialog] ( &string_058C28 )
    COP [queue_sfx_2] ( #13 )
    RTL 
}

code_058ADE {
    COP [branch_if_flags] ( #$10D8, #$0115, &code_058AEB )
    COP [show_dialog] ( &string_058C61 )
    RTL 
}

code_058AEB {
    COP [branch_if_counter] ( #80, #$0003, &code_058AFC )

  code_058AF2:
    COP [show_dialog] ( &string_058C61 )
    COP [set_counter] ( #80, #$0001 )
    RTL 
}

code_058AFC {
    COP [claim_id] ( #4A, &code_058AF2 )
    COP [set_flag] ( #$8115 )
    COP [show_dialog] ( &string_058C75 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_058B21
    RTL 

  loc_058B21:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [unmask_input] ( #$FFF0 )
    COP [set_resume] ( @code_058A08 )
    RTL 
}

code_058B2F {
    COP [show_dialog] ( &string_058CC5 )
    RTL 
}

string_058B34 `[DEF]You must have just moved[N]into that house. I[N]better tell you a little[N]about this town.[FIN]Always ring the doorbell[N][PAL:2]before entering a house. [N]You could get in trouble.[N]Let's go exploring later![PAL:0][END]`

string_058BBF `[DEF]We're talking about going[N]out to have fun. Go away![END]`

string_058BE1 `[DEF]Thanks for all you've[N]done. At first I thought[N]you were strange, but[N]you're dependable!![END]`

string_058C28 `[DEF]What? Give back the[N]invention? I don't think[N]so. Very interesting.[END]`

string_058C61 `[DEF]...Who.. who is it??[END]`

string_058C75 `[DEF]Waaah! [PAU:1E]I... I'm sorry![N]I won't do anything bad![N]I'll give it back!![FIN][NAM:0] has taken back[N]the [PAL:2]Horn[PAL:0]!`

string_058CC5 `[DEF]I... I've decided not[N]to misbehave anymore![N]Honest![END]`

string_058CF4 `[DFT][N]That [PAL:2]Crab[PAL:0] can[N]speak like a human.[FIN][PAL:2]Very interesting. Let's[N]go take a look. The [PAL:3]Harbor[PAL:0],[N][PAL:2]you said?[FIN][PAL:0]Good! Let's go![END]`

string_058D63 `[DEF]A huge light fell on[N]the riverbank![N]Maybe it's a UFO.[FIN]I want to take a look.[N][PAU:1E]Snore![END]`