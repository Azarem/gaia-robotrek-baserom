?BANK 08

?INCLUDE 'actor_089691'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_089855 [
  actor < #00, #00, #49, #00, #00, {

  code_08985A:
    COP [encounter_gate] ( #$0000, #$C0E2, @code_0898D3, @code_0898D6 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [set_interact] ( &code_0898F1 )

  code_089871:
    COP [mark_resume]
    COP [wait_facing] ( &code_089871 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0002, &code_089871 )
    COP [branch_if_at_xy_facing] ( #16, #04, #01, &code_089892 )
    COP [branch_if_at_xy_facing] ( #14, #07, #02, &code_08989E )
    BRA code_089871
} >
]

code_089892 {
    COP [branch_if_pad_clear] ( #$0080, &code_089871 )
    COP [show_dialog] ( &string_089B24 )
    BRA code_089871
}

code_08989E {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8001 )
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_08992B )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_0899C0 )
    COP [set_flag] ( #$8003 )
    COP [show_dialog] ( &string_089A6F )
    COP [unmask_input] ( #$FF50 )

  loc_0898C7:
    LDA #$0201
    TSB $06
    COP [set_flag] ( #$80E1 )
    COP [mark_resume]
    RTL 
}

code_0898D3 {
    COP [destroy_self]
    RTL 
}

code_0898D6 {
    COP [solid_on_at] ( #00, #04 )
    COP [solid_on_at] ( #FF, #05 )

  loc_0898DE:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0F00, &code_0898EB )
    BRA loc_0898DE
}

code_0898EB {
    COP [show_dialog] ( &string_089AED )
    BRA loc_0898C7
}

code_0898F1 {
    COP [branch_if_companions] ( #$0002, &actor_089691.code_0896E9 )
    COP [show_dialog] ( &string_0898FC )
    RTL 
}

string_0898FC `[DEF]I know you want to[N]eat, but you'll have to[N]go back to your seat.[END]`

string_08992B `[DEF][TPL:8]You are the Hackers'[N]greatest soldiers![FIN]I've[N]gathered you all together[N]to tell you something.[FIN]This former leader[N]divulged confidential[N]information and[N]betrayed us.[NXT]`

string_0899C0 `[DEF]So we'll boil him.[N]And, after it's over,[N]we'll all have[N]a little taste.[FIN][PAL:2]Crab:[N][PAL:0]Oh, please forgive me![N]My kind doesn't[N]taste very good![FIN][DLY:9]Ahhh............[N][DLY:0]You are my master[N]Aren't you!?[N]Save me![NXT]`

string_089A6F `[DEF][TPL:8]Hey, you![N]... Aren't you the[N]fugitive inventor!?[FIN]Just like a moth to[N]a flame! Everyone!![N]Before we eat we'll[N]do our exercises! Get him![END]`

string_089AED `[DEF][TPL:8]You can't get away[N]that easily! Soldiers![N]Back into formation![END]`

string_089B24 `[DEF]Hey! Don't talk to the[N]prisoners! Go back[N]to your seat![END]`