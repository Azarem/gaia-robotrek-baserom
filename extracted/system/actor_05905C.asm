?BANK 05

?INCLUDE 'actor_0589D9'
?INCLUDE 'actor_058DAB'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_05905C [
  actor < #00, #00, #49, #00, #00, {

  code_059061:
    COP [branch_if_flags] ( #$1129, #$012A, &code_059154 )
    COP [branch_if_flags] ( #$10D8, #$0115, &code_0590B3 )
    COP [branch_if_flags] ( #$10D2, #$00D8, &code_05912E )
    COP [gate_flag_expr] ( #$1175, #$0021 )
    COP [branch_if_flags] ( #$1020, #$0175, &code_059102 )
    COP [branch_if_flag] ( #$0014, &code_0590CD )
    COP [branch_if_flag] ( #$8173, &code_0590B3 )
    COP [branch_if_flag] ( #$8171, &code_0590B3 )
    COP [branch_if_flags] ( #$1170, #$0171, &code_059118 )
    COP [branch_if_flags] ( #$2170, #$01A3, &code_059118 )
    COP [branch_if_flags] ( #$1170, #$81A3, &code_059118 )
    COP [npc_spawn_gate]
} >
]

code_0590B3 {
    COP [solid_on]
    COP [set_interact] ( &code_05916A )

  code_0590B9:
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0590B9 )
    COP [wander_rect] ( #18, #21, #0C, #16 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0590B9
}

code_0590CD {
    COP [set_move_profile] ( #03 )
    COP [solid_on]
    COP [set_interact] ( &code_05916A )

  code_0590D6:
    COP [wait_facing_anim] ( #00, &code_0590D6 )
    COP [wander_rect_anim] ( #09, #00, #18, #21, #0C, #16 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0590D6

  code_0590EB:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0590EF:
    COP [mark_resume]
    COP [follower_step] ( #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_0590EF

  loc_0590FA:
    ROR 
    STA ($EA), Y
    NOP 
    COP [solid_on]
    BRA code_0590B9
}

code_059102 {
    COP [teleport_xy_facing] ( #1C, #22, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_0591A1 )

  code_05910D:
    COP [wait_facing] ( &code_05910D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05910D
}

code_059118 {
    COP [teleport_xy_facing] ( #19, #0D, #00 )
    COP [set_interact] ( &code_059183 )

  code_059121:
    COP [solid_on]
    COP [wait_facing] ( &code_059121 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_059121
}

code_05912E {
    COP [gate_flag] ( #$80D4 )
    COP [teleport_xy_facing] ( #16, #27, #03 )

  loc_059137:
    COP [branch_if_flag] ( #$800A, &code_059144 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA loc_059137
}

code_059144 {
    COP [walk_to_y] ( #04, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_059144

  loc_059151:
    COP [destroy_self]
    RTL 
}

code_059154 {
    COP [teleport_xy_facing] ( #11, #24, #00 )
    COP [solid_on]
    COP [set_interact] ( &actor_0589D9.code_058ACB )

  code_05915F:
    COP [wait_facing] ( &code_05915F )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_05915F
}

code_05916A {
    COP [branch_if_companions] ( #$0002, &code_0591AB )
    COP [branch_if_flags] ( #$10D8, #$0115, &actor_058DAB.code_058E8C )
    COP [branch_if_flag] ( #$8021, &code_0591A6 )
    COP [show_dialog] ( &string_0591B5 )
    RTL 
}

code_059183 {
    COP [branch_if_companions] ( #$0002, &code_0591AB )
    COP [branch_if_flag] ( #$81AD, &code_059198 )
    COP [show_dialog] ( &string_0591ED )
    COP [set_flag] ( #$8170 )
    RTL 
}

code_059198 {
    COP [show_dialog] ( &string_05922B )
    COP [set_flag] ( #$8171 )
    RTL 
}

code_0591A1 {
    COP [show_dialog] ( &string_05926D )
    RTL 
}

code_0591A6 {
    COP [show_dialog] ( &string_0592A2 )
    RTL 
}

code_0591AB {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E518 )
    COP [set_resume] ( @code_0590EB )
    RTL 
}

string_0591B5 `[DEF]To walk faster, press[N]one of the buttons on[N]the Control Pad.[END]`

string_0591ED `[DEF]Are you going to see the[N]Mayor? You might want to[N]take a dog with you.[N]He really likes dogs.[END]`

string_05922B `[DEF]You took a dog with[N]you to meet the Mayor?[N]It's so easy to[N]fool you.[PAU:1E] Hmmm...[END]`

string_05926D `[DEF]What do you want? I have[N]an important meeting.[N]Talk to me later.[END]`

string_0592A2 `[DEF]Oh, you're the inventor!![N]Amazing, an inventor![N]I really admire you![N]Wow...[END]`