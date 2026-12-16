---------------------------------------------

actor_0CD67A [
  actor < #02, #00, #49, #00, #00, {

  code_0CD67F:
    COP [branch_if_flag] ( #$8160, &code_0CD6C0 )
    COP [teleport_xy_facing] ( #28, #38, #02 )
    LDA #$2000
    TSB $06
    COP [wait_flag] ( #$0001 )
    LDA #$2000
    TRB $06

  loc_0CD698:
    COP [walk_to_x] ( #07, #01, #23 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD698

  loc_0CD6A5:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0002 )

  loc_0CD6AE:
    COP [walk_to_x] ( #07, #01, #22 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD6AE

  loc_0CD6BB:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
} >
]

code_0CD6C0 {
    COP [solid_on]
    COP [set_interact] ( &code_0CD709 )

  code_0CD6C6:
    COP [branch_if_flag] ( #$0005, &code_0CD6D3 )
    COP [branch_if_rel_xy_facing] ( #FF, #00, #FF, &code_0CD6E4 )
}

code_0CD6D3 {
    COP [wait_facing] ( &code_0CD6C6 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_x_facing] ( #1D, #FF, &code_0CD6FD )
    BRA code_0CD6C6
}

code_0CD6E4 {
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect_vx] ( #02, #02, #40, #02 )
    COP [wait_screen_effect]
    COP [queue_sfx_2] ( #0B )
    COP [set_flag] ( #$0005 )
    COP [unmask_input] ( #$FF50 )
    BRA code_0CD6C6
}

code_0CD6FD {
    COP [branch_if_pad_clear] ( #$0100, &code_0CD6D3 )
    COP [show_dialog] ( &string_0CDA53 )
    BRA code_0CD6D3
}

code_0CD709 {
    COP [branch_if_flag] ( #$8162, &code_0CD787 )
    COP [branch_if_flag] ( #$8165, &code_0CD747 )
    COP [branch_if_flag] ( #$8164, &code_0CD72E )
    COP [show_dialog] ( &string_0CD790 )
    COP [show_dialog] ( &string_0CD80E )
    COP [choice_menu] ( #$0202, &code_list_0CD739 )
    COP [set_flag] ( #$8164 )
    RTL 
}

code_0CD72E {
    COP [show_dialog] ( &string_0CD80E )
    COP [choice_menu] ( #$0202, &code_list_0CD739 )
    RTL 
}

code_list_0CD739 [
  &code_0CD752   ;00
  &code_0CD73F   ;01
  &code_0CD752   ;02
]

code_0CD73F {
    COP [set_flag] ( #$8165 )
    COP [show_dialog] ( &string_0CD890 )
}

code_0CD747 {
    COP [show_dialog] ( &string_0CD8AB )
    COP [choice_menu] ( #$0202, &code_list_0CD757 )
    RTL 
}

code_0CD752 {
    COP [show_dialog] ( &string_0CD8E1 )
    RTL 
}

code_list_0CD757 [
  &code_0CD782   ;00
  &code_0CD75D   ;01
  &code_0CD782   ;02
]

code_0CD75D {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0CD902 )
    COP [branch_if_companions] ( #$0002, &code_0CD76D )
    BRA loc_0CD771
}

code_0CD76D {
    COP [show_dialog] ( &string_0CD9BD )

  loc_0CD771:
    COP [show_dialog] ( &string_0CD9F3 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8162 )
    COP [set_flag] ( #$8005 )
    RTL 
}

code_0CD782 {
    COP [show_dialog] ( &string_0CDA1A )
    RTL 
}

code_0CD787 {
    COP [show_dialog] ( &string_0CD9F3 )
    COP [set_flag] ( #$8005 )
    RTL 
}

string_0CD790 `[DEF][TPL:C]We meet again...[N][PAU:14]The Choco scientists[N]rejuvenated me.[FIN]I heard you were coming,[N]so I followed you.[N][PAU:1E]Hey, [PAU:1E]this is no time[N]to get sentimental.[NXT]`

string_0CD80E `[DEF]If you can cross this,[N]you can follow Gateau...[N][PAU:1E]If there's only you,[N]I can throw you across.[FIN]I must do something about[N]him, can you stop him?[N] Of course.[N] No way.`

string_0CD890 `[CLR]...I knew you'd[N]say that.[NXT]`

string_0CD8AB `[DEF]You don't know what's[N]ahead. Are you ready?[N] Perfectly.[N] Not yet.`

string_0CD8E1 `[CLR]...I guess I was[N]wrong about you...[END]`

string_0CD902 `[CLR]...Good. I'm counting[N]on you to get Gateau.[N]I'll hold this place.[FIN][NAM:0]... You really look[N]like Rask...[N][PAU:1E]Being with you was like[N]being with him...[FIN]You must believe in your[N]creations, use them well.[N][PAU:14]Don't make the mistake of[N]being like Gateau.[NXT]`

string_0CD9BD `[DEF]It will be dangerous like[N]that, you should go back[N]to your original form.[NXT]`

string_0CD9F3 `[DEF]Well,[N]There's no time to spare.[N]Stand at the edge.[END]`

string_0CDA1A `[CLR]It's better to go back[N]and get ready.[N]I'll wait for you.[N]Don't be long.[END]`

string_0CDA53 `[DEF][TPL:C]What's happened?[N][PAU:14]You should go soon.[FIN][PAU:14]I'm counting on you,[N][PAU:14][NAM:0].[END]`