---------------------------------------------

actor_05C04D [
  actor < #00, #00, #49, #20, #00, {

  code_05C052:
    COP [branch_if_flags] ( #$10BC, #$0188, &code_05C06B )
    COP [set_interact] ( &code_05C081 )
    COP [solid_on]

  code_05C060:
    COP [wait_facing] ( &code_05C060 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_05C060
} >
]

code_05C06B {
    COP [teleport_xy_facing] ( #16, #14, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05C0C9 )

  code_05C076:
    COP [wait_facing] ( &code_05C076 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05C076
}

code_05C081 {
    COP [branch_if_companions] ( #$0002, &code_05C105 )
    COP [branch_if_flag] ( #$8188, &code_05C0BB )
    COP [branch_if_flag] ( #$8070, &code_05C0AB )
    COP [branch_if_flag] ( #$8012, &code_05C0A2 )
    COP [show_dialog] ( &string_05C126 )
    COP [set_flag] ( #$8012 )
    RTL 
}

code_05C0A2 {
    COP [show_dialog] ( &string_05C19C )
    COP [set_flag] ( #$8018 )
    RTL 
}

code_05C0AB {
    COP [branch_if_flag] ( #$819A, &code_05C0B6 )
    COP [show_dialog] ( &string_05C1D4 )
    RTL 
}

code_05C0B6 {
    COP [show_dialog] ( &string_05C218 )
    RTL 
}

code_05C0BB {
    COP [show_dialog] ( &string_05C292 )
    COP [set_interact] ( &code_05C0C4 )
    RTL 
}

code_05C0C4 {
    COP [show_dialog] ( &string_05C2D8 )
    RTL 
}

code_05C0C9 {
    COP [branch_if_companions] ( #$0002, &code_05C105 )
    COP [branch_if_flag] ( #$81A8, &code_05C100 )
    COP [branch_if_flag] ( #$8450, &code_05C0EB )
    COP [show_dialog] ( &string_05C31B )
    STZ $30
    COP [give_reward] ( #$0050 )
    COP [queue_player_script] ( #04, #$0000 )
    RTL 
}

code_05C0EB {
    COP [branch_if_focus_id] ( #50, &code_05C0F5 )
    COP [show_dialog] ( &string_05C31B )
    RTL 
}

code_05C0F5 {
    COP [show_dialog] ( &string_05C347 )
    COP [choice_menu] ( #$0202, &code_list_05C10A )
    RTL 
}

code_05C100 {
    COP [show_dialog] ( &string_05C41B )
    RTL 
}

code_05C105 {
    COP [show_dialog] ( &string_05C455 )
    RTL 
}

code_list_05C10A [
  &code_05C121   ;00
  &code_05C110   ;01
  &code_05C121   ;02
]

code_05C110 {
    COP [show_dialog] ( &string_05C3F3 )
    COP [set_flag] ( #$8324 )
    COP [set_flag] ( #$8325 )
    COP [set_flag] ( #$81A8 )
    RTL 
}

code_05C121 {
    COP [show_dialog] ( &string_05C40B )
    RTL 
}

string_05C126 `[DEF]What?[PAU:1E] What?[N][PAU:14]I'm a little hard of[N]hearing. Can you[N]talk a little louder?[FIN]What?[PAU:1E] Inventor?[N][PAU:14]Even if you're young[N]you can invent lots of[N]things for people.[END]`

string_05C19C `[DEF]My son hasn't been very[N]well lately...[N]Could you have a[N]little talk with him?[END]`

string_05C1D4 `[DEF]What?[PAU:1E] My son?[N][PAU:1E]He's gone somewhere.[N][PAU:1E]I told him to do[N]whatever he wants.[END]`

string_05C218 `[DEF]I feel sorry for Pops.[N]He cared so much[N]about his daughter...[FIN]Because of my age,[N]taking care of myself...[N]It's strange. But I'm[N]when my son is here...[END]`

string_05C292 `[DEF]What?[PAU:1E] My son?[N][PAU:1E]He's at Pops's house.[N][PAU:1E]He's making arrangements[N]for the wedding.[END]`

string_05C2D8 `[DEF]I'm glad that he's[N]marrying such a fine[N]young lady. I'm glad[N]that I lived to see it.[END]`

string_05C31B `[DEF]My health is not so[N]good... I sure could use[N]a helper...[END]`

string_05C347 `[DEF]Huh...[PAU:1E] What..[N][PAU:1E]What's that big thing?![N][PAU:1E]What?[PAU:1E] A Robot helper?[N][PAU:14]Oh, you're a good kid![FIN]My health is not[N]very good lately...[FIN]Oh, if I had a helper[N]that worked like that...[N] I'll loan it to you.[N] I can't get by without it.`

string_05C3F3 `[CLR]Thank you. That[N]would make me happy.[END]`

string_05C40B `[CLR]Oh, no. That's too bad.[END]`

string_05C41B `[DEF]He can't talk, but he's[N]a kind, gentle kid. Thank[N]you, you've saved me.[END]`

string_05C455 `[DEF]...It's a mouse.[N]Go home before a[N]cat catches you.[END]`