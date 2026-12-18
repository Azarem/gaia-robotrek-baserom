?BANK 09

---------------------------------------------

actor_09AC21 [
  actor < #01, #00, #49, #00, #00, {

  code_09AC26:
    COP [gate_flag_expr] ( #$1094, #$80AA )
    COP [branch_if_flag] ( #$80A8, &code_09AC6C )
    COP [teleport_xy_facing] ( #07, #3F, #01 )
    COP [mark_resume]
    COP [branch_if_flags] ( #$1001, #$0002, &code_09AC42 )
    RTL 
} >
]

code_09AC42 {
    COP [mask_input] ( #$FF50 )

  loc_09AC46:
    COP [walk_to_y] ( #04, #01, #37 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09AC46

  loc_09AC53:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09B0F6 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_09B120 )
    COP [set_flag] ( #$8004 )
    COP [unmask_input] ( #$FF50 )
}

code_09AC6C {
    COP [solid_on]
    COP [set_interact] ( &code_09ACE3 )

  code_09AC72:
    COP [wait_facing] ( &code_09AC72 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$80A8, &code_09AC72 )
    COP [solid_on_at] ( #00, #07 )
    COP [solid_on_at] ( #FC, #00 )
    COP [branch_if_at_xy_facing] ( #07, #3C, #FF, &code_09AC99 )
    COP [branch_if_at_xy_facing] ( #03, #37, #FF, &code_09ACAA )
    BRA code_09AC72
}

code_09AC99 {
    COP [branch_if_pad_clear] ( #$0400, &code_09AC72 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09B1F6 )
    BRA code_09AC72
}

code_09ACAA {
    COP [branch_if_pad_clear] ( #$0800, &code_09AC72 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09B1F6 )
    BRA code_09AC72

  code_09ACBB:
    COP [solid_off]
    COP [solid_off]
    STZ $30

  loc_09ACC1:
    COP [walk_seeks] ( #00, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_09ACC1

  loc_09ACCB:
    COP [walk_to_y] ( #04, #01, #40 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09ACCB

  loc_09ACD8:
    COP [set_flag] ( #$80AA )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_09ACE3 {
    COP [branch_if_flag] ( #$80A8, &code_09AD05 )
    COP [branch_if_flag] ( #$8006, &code_09ACF4 )
    COP [show_dialog] ( &string_09AD47 )
    RTL 
}

code_09ACF4 {
    COP [show_dialog] ( &string_09AD84 )
    COP [set_flag] ( #$80A8 )
    COP [solid_off_at] ( #00, #07 )
    COP [solid_off_at] ( #FC, #00 )
    RTL 
}

code_09AD05 {
    COP [branch_if_flag] ( #$80A9, &code_09AD10 )
    COP [show_dialog] ( &string_09AEDB )
    RTL 
}

code_09AD10 {
    COP [show_dialog] ( &string_09AF6B )
    COP [spend_gp] ( #$5000, &code_09AD28 )
    COP [show_dialog] ( &string_09AF95 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_09ACBB )
    RTL 
}

code_09AD28 {
    COP [branch_if_can_afford] ( #$0001, &code_09AD33 )

  code_09AD2E:
    COP [show_dialog] ( &string_09B050 )
    RTL 
}

code_09AD33 {
    COP [spend_gp] ( #$FFFF, &code_09AD2E )
    COP [show_dialog] ( &string_09B009 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_09ACBB )
    RTL 
}

string_09AD47 `[DEF][TPL:3]Take care of her for me.[N]Then I'll teach you how[N]to turn back into a human.[END]`

string_09AD84 `[DEF][TPL:3]Heh heh. Good job.[N]She's a real[N]tomboy, isn't she.[FIN]Let's do some business.[N][PAU:14]I hear that HQ sends[N][PAL:2]Research Funds[PAL:0] to this lab.[FIN]But outside[N][PAL:2]3 guards[PAL:0] are stationed.[N]You're a mouse, you can[N]go places that I can't.[FIN]There![N][PAL:2]I want you to get that [N]money and give it to me.[PAL:0][FIN]Then I'll help you return[N]to human form.[FIN]I'll wait here. From that[N]mouse hole I bet you[N]can go all over.[N]I beg you, little mouse!![END]`

string_09AEDB `[DEF][TPL:3]Did you find the treasure?[N][PAU:A]What?! Nothing? You want[N]to be human again, right?[FIN]The room has [PAL:2]3 Guards[PAL:0][N]in front of it.[N]That's what to look for.[N]I'm counting on you!![END]`

string_09AF6B `[DEF][TPL:3]You did it, little[N]mouse!! Hand over[N]that loot![NXT]`

string_09AF95 `[DEF] Kotetsu has taken [N][PAL:2] 5000 GP[PAL:0]![FIN][::]Remember your promise.[N]Remember the [PAL:2]Secret Lab[PAL:0]?[N]It's where you became a[N]mouse. Wait for me there.[END]`

string_09B009 `[DEF]Huh?[N][PAU:28]...This is[N]all there was?[N]...Too bad[FIN]Kotetsu has taken [N][PAL:2]all the money![FIN][PAL:0][JMP:&string_09AF95+M]`

string_09B050 `[DEF]Wait! What happened[N]to the money? Without[N]that money I can't make[N]you human again. Too bad.[END]`

string_09B09F `[DEF]A strange machine...[N]Even if I push the switch[N]it doesn't make a sound.[N]Probably broken...[END]`

string_09B0F6 `[DEF][TPL:3]...........[N]What are you doing[N]in a place like this?[END]`

string_09B120 `[DEF][TPL:4]Hmmm...[PAU:1E]What did you say?[N]What about you?[N]You don't belong here?[FIN][TPL:3]What a spiteful woman![N]And that mouse. Are you a[N]victim of the Chief?[FIN][TPL:4]You're getting stranger-[N]talking to mice![N]What are you?[FIN][TPL:3]...What a bother![FIN]Hey, Mouse! If you[N]understand human talk,[N]chase this girl away![END]`

string_09B1F6 `[DEF][TPL:3]Little mouse, should I[N]tell you how to become[N]human again?[END]`