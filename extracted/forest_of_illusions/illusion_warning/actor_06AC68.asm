---------------------------------------------

actor_06AC68 [
  actor < #00, #00, #49, #00, #00, {

  code_06AC6D:
    COP [gate_flag] ( #$83C6 )
    COP [branch_if_flag] ( #$004F, &code_06AC92 )
    COP [snap_to_player_if_flag] ( #$004F, &code_06AC7D )
} >
]

code_06AC7D {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_06AC81:
    COP [mark_resume]
    COP [follower_step] ( #0C, #$0050 )
    COP [wait_anim_frames]
    BRA loc_06AC81

  loc_06AC8C:
    SBC [$AC]
    NOP 
    NOP 
    COP [solid_on]
}

code_06AC92 {
    COP [solid_on]
    COP [set_interact] ( &code_06ACE7 )

  code_06AC98:
    COP [branch_if_flag] ( #$8050, &code_06ACB0 )
    COP [wait_facing] ( &code_06AC98 )
    COP [wander_rect] ( #15, #17, #12, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_06AC98
}

code_06ACB0 {
    COP [solid_off]
    COP [set_flag] ( #$83C6 )

  loc_06ACB6:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ACB6

  loc_06ACC3:
    COP [solid_off]
    STZ $30

  loc_06ACC7:
    COP [walk_seeks] ( #01, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_06ACC7

  loc_06ACD1:
    COP [walk_to_y] ( #04, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ACD1

  loc_06ACDE:
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_06ACE7 {
    COP [branch_if_flag] ( #$804E, &code_06ACF8 )
    COP [show_dialog] ( &string_06AD1F )
    COP [choice_menu] ( #$0202, &code_list_06AD03 )
    RTL 
}

code_06ACF8 {
    COP [show_dialog] ( &string_06AEE9 )
    COP [choice_menu] ( #$0202, &code_list_06AD03 )
    RTL 
}

code_list_06AD03 [
  &code_06AD14   ;00
  &code_06AD09   ;01
  &code_06AD14   ;02
]

code_06AD09 {
    COP [show_dialog] ( &string_06AE28 )
    COP [set_flag] ( #$804F )
    JMP $&code_06AC7D
}

code_06AD14 {
    COP [show_dialog] ( &string_06AEA3 )
    COP [set_flag] ( #$804E )
    JMP $&code_06AC98
}

string_06AD1F `[DEF]What's happened? You're[N]in danger. There's been[N]some tough-looking guys[N]hanging around lately.[FIN]Me? I'm grown up,[N]I'll be OK.[N][PAU:1E]Don't talk nonsense. Just[N]go home right away.[FIN]What?[PAU:1E] Something else?[N][PAU:1E]... Ha ha.[N][PAU:1E]Well, are you afraid to[N]go home by yourself?[FIN]Do you want me to[N]go with you?[N] Yes, please.[N] No, I'll go alone.`

string_06AE28 `[CLR]Nothing I can do.[N]I am [PAL:3]Mint[PAL:2],[N]Rococo reporter[PAL:0].[N][PAU:1E]I'm counting on you![FIN]I'll follow you.[N]You lead the way.[N][PAU:1E]... Is there[PAU:1E] a problem?[END]`

string_06AEA3 `[CLR]That's not nice! If you[N]don't appreciate kindness[N]you won't grow up[N]to be a good person![END]`

string_06AEE9 `[DEF]What? You again?[N]If you want something,[N]speak up![N]Aren't you a man!?[FIN]If you want me to go[N]with you, say so!![N] Let's go.[N] I can go alone.`