---------------------------------------------

actor_0592E1 [
  actor < #00, #00, #49, #00, #00, {

  code_0592E6:
    COP [solid_on]
    COP [set_interact] ( &code_05931F )
    COP [set_focus_bind] ( #$004A, &code_059308 )

  code_0592F2:
    COP [mark_resume]
    LDA $0006, X
    BIT #$4000
    BEQ loc_0592FD
    RTL 

  loc_0592FD:
    COP [wait_facing] ( &code_0592F2 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0592F2
} >
]

code_059308 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05952F )
    COP [unmask_input] ( #$FF50 )
    BRA code_0592F2
}

code_05931F {
    COP [branch_if_companions] ( #$0002, &code_05934A )
    COP [branch_if_flag] ( #$8600, &code_05934F )
    COP [branch_if_flag] ( #$8024, &code_05933F )
    COP [show_dialog] ( &string_059364 )
    COP [set_interact] ( &code_05933A )
    RTL 
}

code_05933A {
    COP [show_dialog] ( &string_0593D6 )
    RTL 
}

code_05933F {
    COP [show_dialog] ( &string_059403 )
    COP [choice_menu] ( #$0202, &code_list_059354 )
    RTL 
}

code_05934A {
    COP [show_dialog] ( &string_05954F )
    RTL 
}

code_05934F {
    COP [show_dialog] ( &string_05943B )
    RTL 
}

code_list_059354 [
  &code_05935F   ;00
  &code_05935A   ;01
  &code_05935F   ;02
]

code_05935A {
    COP [show_dialog] ( &string_059482 )
    RTL 
}

code_05935F {
    COP [show_dialog] ( &string_05951C )
    RTL 
}

string_059364 `[DEF]Hey, [PAU:1E]are you[N]Dr.Akihabara's son?[N]Dr.Akihabara used to[N]live in this town.[FIN]When his invention failed[N]it really caused a stir.[N][PAU:1E]Then he moved to[N]a place outside of town.[END]`

string_0593D6 `[DEF]When you're young [N]try everything,[N]and don't worry[N]about failure.[END]`

string_059403 `[DEF]Nice weather today.[N]Want to talk a while?[N] Sure.[N] No, thanks.`

string_05943B `[DEF]What? Why am I all wet?[N]Legend says water only[N]falls on the handsome.[N]Ha ha ha.[END]`

string_059482 `[CLR]Hey, kid, I'll tell you[N]something good. When you[N]load saved data your[N]body flashes off and on.[FIN]At that time [PAL:2]no enemies[N][PAL:0]are around.[FIN]When surrounded by enemies[N]you should run away[N]if there's a chance.[END]`

string_05951C `[CLR]Hmmm...[N]Lonely...[END]`

string_05952F `[DEF][DLY:9]......[DLY:0]Huh?[N]Somebody call me?[END]`

string_05954F `[DEF]Hey, mice are cute.[END]`