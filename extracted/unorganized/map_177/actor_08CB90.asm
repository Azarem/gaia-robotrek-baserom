---------------------------------------------

actor_08CB90 [
  actor < #00, #00, #49, #00, #00, {

  code_08CB95:
    COP [branch_if_flag] ( #$813D, &code_08CCD9 )
    COP [branch_if_flag] ( #$813C, &code_08CCC3 )

  loc_08CBA1:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_08CBAE )
    BRA loc_08CBA1
} >
]

code_08CBAE {
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_08CD9A )
    COP [show_dialog] ( &string_08CDB4 )
    COP [set_flag] ( #$8002 )

  loc_08CBBE:
    COP [walk_to_y] ( #04, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CBBE

  loc_08CBCB:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CDC7 )
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CE02 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CE40 )
    COP [branch_if_at_xy_facing] ( #17, #05, #FF, &code_08CC70 )
    COP [set_flag] ( #$8004 )

  loc_08CBF1:
    COP [walk_to_y] ( #04, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CBF1

  loc_08CBFE:
    COP [walk_to_x] ( #07, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CBFE

  loc_08CC0B:
    COP [walk_to_y] ( #04, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC0B

  loc_08CC18:
    COP [walk_to_x] ( #07, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC18

  loc_08CC25:
    COP [start_screen_effect_vx] ( #00, #00, #10, #02 )

  loc_08CC2B:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC2B

  loc_08CC38:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_08CEBE )
    COP [set_flag] ( #$8005 )

  loc_08CC49:
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC49

  loc_08CC56:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CEEB )
    COP [set_flag] ( #$8006 )

  loc_08CC63:
    COP [branch_if_flag] ( #$813C, &code_08CCC3 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_08CC63
}

code_08CC70 {
    COP [mask_input] ( #$FFF0 )

  loc_08CC74:
    COP [walk_to_y] ( #04, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC74

  loc_08CC81:
    COP [start_screen_effect_vx] ( #01, #01, #10, #01 )

  loc_08CC87:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CC87

  loc_08CC94:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8003 )
    COP [unmask_input] ( #$FFF0 )
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_08CEBE )

  loc_08CCA9:
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08CCA9

  loc_08CCB6:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CEEB )
    COP [set_flag] ( #$8006 )
}

code_08CCC3 {
    COP [teleport_xy_facing] ( #17, #05, #01 )
    COP [set_interact] ( &code_08CCEF )

  code_08CCCC:
    COP [solid_on]
    COP [wait_facing] ( &code_08CCCC )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08CCCC
}

code_08CCD9 {
    COP [teleport_xy_facing] ( #17, #08, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_08CCFE )

  code_08CCE4:
    COP [wait_facing] ( &code_08CCE4 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08CCE4
}

code_08CCEF {
    COP [branch_if_companions] ( #$0002, &code_08CD09 )
    COP [show_dialog] ( &string_08CD0E )
    COP [set_flag] ( #$8008 )
    RTL 
}

code_08CCFE {
    COP [branch_if_companions] ( #$0002, &code_08CD09 )
    COP [show_dialog] ( &string_08CD60 )
    RTL 
}

code_08CD09 {
    COP [show_dialog] ( &string_08CFBE )
    RTL 
}

string_08CD0E `[DEF][TPL:4]Space![N][PAU:1E]Princess![N][PAU:1E]Fortress![FIN]Like science fiction![N]I can write a good[N]article.[END]`

string_08CD60 `[DEF][TPL:4]Here I go![FIN]Rescuing a Princess.[N]That's how you get to be[N]a man![END]`

string_08CD9A `[POS:8,16][BOX:7,1,0][PAL:3][DLY:6]Heh heh heh.[DLY:0][END]`

string_08CDB4 `[POS:4,16][BOX:C,1,0][PAL:3]I heard that![END]`

string_08CDC7 `[DEF][TPL:3]You... [PAU:3C]You...[PAU:3C]Tomboy![N][PAU:1E]How did you get[N]aboard my ship!?[NXT]`

string_08CE02 `[DEF][TPL:4]I know how to tail people.[N][PAU:1E]I was following a man,[N]and found this ship.[NXT]`

string_08CE40 `[DEF]...By the way ...[N][PAU:14]I heard what you said![N]A Fortress. A Princess.[N]Sounds interesting![FIN][TPL:3]It's not! Getting involved[N]in such a mess.[N]No thanks!![END]`

string_08CEBE `[DEF][TPL:4]Wait, [PAU:1E]you![N][PAU:1E]I've been listening.[N]What a coward![NXT]`

string_08CEEB `[DEF]This little boy is going[N]to the Fortress, and you[N]can't help? Are you a[N]man or a mouse!?[FIN][TPL:3]Wha... [PAU:1E]What!?[N][PAU:3C]...[PAU:1E]If you say that, I'll[N]have to do something![FIN]I see. [PAU:1E]Fortress or not,[N]I'll go anywhere![N][PAU:1E]But I'll just go! I won't[N]be responsible![END]`

string_08CFBE `[DEF]...Wait![N]A mouse? Here!?[END]`