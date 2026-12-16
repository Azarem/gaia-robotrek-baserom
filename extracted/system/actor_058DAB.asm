?BANK 05

?INCLUDE 'actor_0589D9'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_058DAB [
  actor < #00, #00, #49, #00, #00, {

  code_058DB0:
    COP [branch_if_flags] ( #$1129, #$012A, &code_058E3D )
    COP [branch_if_flags] ( #$10D2, #$00D8, &code_058E17 )
    COP [gate_flag_expr] ( #$1175, #$0021 )
    COP [branch_if_flags] ( #$1020, #$0175, &code_058E01 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_058E53 )

  code_058DD6:
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_058DD6 )
    COP [wander_rect] ( #06, #08, #17, #1F )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_058DD6

  code_058DEA:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_058DEE:
    COP [mark_resume]
    COP [follower_step] ( #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_058DEE

  loc_058DF9:
    EOR ($8E, S), Y
    NOP 
    NOP 
    COP [solid_on]
    BRA code_058DD6
} >
]

code_058E01 {
    COP [teleport_xy_facing] ( #1B, #23, #03 )
    COP [solid_on]
    COP [set_interact] ( &code_058E78 )

  code_058E0C:
    COP [wait_facing] ( &code_058E0C )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_058E0C
}

code_058E17 {
    COP [gate_flag] ( #$80D4 )
    COP [teleport_xy_facing] ( #18, #27, #02 )

  loc_058E20:
    COP [branch_if_flag] ( #$800A, &code_058E2D )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_058E20
}

code_058E2D {
    COP [walk_to_y] ( #04, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_058E2D

  loc_058E3A:
    COP [destroy_self]
    RTL 
}

code_058E3D {
    COP [teleport_xy_facing] ( #13, #24, #00 )
    COP [solid_on]
    COP [set_interact] ( &actor_0589D9.code_058ACB )

  code_058E48:
    COP [wait_facing] ( &code_058E48 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_058E48
}

code_058E53 {
    COP [branch_if_companions] ( #$0002, &code_058E91 )
    COP [branch_if_flags] ( #$10D8, #$0115, &code_058E8C )
    COP [branch_if_flag] ( #$8040, &code_058E87 )
    COP [branch_if_flag] ( #$8033, &code_058E82 )
    COP [branch_if_flag] ( #$8021, &code_058E7D )
    COP [show_dialog] ( &string_058E9B )
    RTL 
}

code_058E78 {
    COP [show_dialog] ( &string_058EE8 )
    RTL 
}

code_058E7D {
    COP [show_dialog] ( &string_058F30 )
    RTL 
}

code_058E82 {
    COP [show_dialog] ( &string_058F68 )
    RTL 
}

code_058E87 {
    COP [show_dialog] ( &string_058FC0 )
    RTL 
}

code_058E8C {
    COP [show_dialog] ( &string_05900E )
    RTL 
}

code_058E91 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E518 )
    COP [set_resume] ( @code_058DEA )
    RTL 
}

string_058E9B `[DEF]That guy snoozing[N]under the tree tells some[N]interesting old stories.[N]Have you talked to him?[END]`

string_058EE8 `[DEF]We're planning to go on[N]an adventure. But[N]I'm not going to give[N]you the details.[PAU:1E] Ha![END]`

string_058F30 `[DEF]It was Carl's idea to[N]look for the Hacker's[N]hideout. It's his fault![END]`

string_058F68 `[DEF]What? Carl? I don't know.[N]Maybe he's still working[N]alone in the cave.[FIN]He said he was sure to find[N]the Hacker's hideout.[END]`

string_058FC0 `[DEF]We are thinking of[N]going to explore the[N][PAL:2]Haunted House[PAL:0] in the Forest[N]of Illusion.[END]`

string_05900E `[DEF]What? The invention I[N]got? I lost it to a kid[N]at the entrance to the[N]village.[FIN]He took it with him.[END]`