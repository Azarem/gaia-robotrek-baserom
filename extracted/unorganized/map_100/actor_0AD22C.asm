?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0AD22C [
  actor < #00, #00, #49, #00, #00, {

  code_0AD231:
    COP [branch_if_flag] ( #$80FA, &code_0AD310 )
    COP [branch_if_flags] ( #$10F9, #$00FA, &code_0AD2D6 )
    COP [branch_if_flags] ( #$10E8, #$00E9, &code_0AD2A4 )
    COP [gate_flag] ( #$80E9 )
    COP [set_interact] ( &code_0AD328 )
    COP [solid_on]

  code_0AD251:
    COP [wait_facing] ( &code_0AD251 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0002, &code_0AD262 )
    BRA code_0AD251
} >
]

code_0AD262 {
    COP [branch_if_flag] ( #$01C3, &code_0AD251 )
    COP [branch_if_at_xy_facing] ( #17, #05, #01, &code_0AD271 )
    BRA code_0AD251
}

code_0AD271 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_0AD4D2 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_0AD513 )
    COP [play_music] ( #04 )
    COP [delay_frames] ( #$0078 )
    COP [set_flag] ( #$8005 )

  loc_0AD295:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8003, &code_0AD2A9 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA loc_0AD295
}

code_0AD2A4 {
    COP [teleport_xy_facing] ( #16, #05, #03 )
}

code_0AD2A9 {
    COP [mark_resume]
    COP [branch_if_flag] ( #$8004, &code_0AD2B8 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0AD2A9
}

code_0AD2B8 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [repeat_begin] ( #$0032 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}

code_0AD2D6 {
    COP [teleport_xy_facing] ( #16, #05, #00 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0050 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]

  loc_0AD2F2:
    COP [mark_resume]
    COP [branch_if_flag] ( #$80FA, &code_0AD310 )
    COP [branch_if_flag] ( #$8007, &code_0AD307 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0AD2F2
}

code_0AD307 {
    COP [mark_resume]
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    BRA loc_0AD2F2
}

code_0AD310 {
    COP [teleport_xy_facing] ( #16, #05, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0AD347 )

  code_0AD31B:
    COP [mark_resume]
    COP [wait_facing] ( &code_0AD31B )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0AD31B
}

code_0AD328 {
    COP [branch_if_companions] ( #$0002, &code_0AD342 )
    COP [branch_if_flag] ( #$8001, &code_0AD33D )
    COP [show_dialog] ( &string_0AD3BE )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_0AD33D {
    COP [show_dialog] ( &string_0AD46E )
    RTL 
}

code_0AD342 {
    COP [show_dialog] ( &string_0AD4B4 )
    RTL 
}

code_0AD347 {
    COP [branch_if_companions] ( #$0002, &code_0AD342 )
    COP [branch_if_flags] ( #$10F5, #$00FB, &code_0AD35A )
    COP [show_dialog] ( &string_0AD57E )
    RTL 
}

code_0AD35A {
    COP [branch_if_companions] ( #$0002, &code_0AD342 )
    COP [show_dialog] ( &string_0AD5BE )
    COP [choice_menu] ( #$0202, &code_list_0AD36B )
    RTL 
}

code_list_0AD36B [
  &code_0AD3B9   ;00
  &code_0AD371   ;01
  &code_0AD3B9   ;02
]

code_0AD371 {
    COP [branch_if_slots_below] ( #01, &code_0AD3B4 )
    COP [spend_gp] ( #$0500, &code_0AD3AF )
    COP [claim_id] ( #4F, &code_0AD3B4 )
    COP [show_dialog] ( &string_0AD6A2 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0AD39D
    RTL 

  loc_0AD39D:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$80FB )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_0AD31B )
    RTL 
}

code_0AD3AF {
    COP [show_dialog] ( &string_0AD794 )
    RTL 
}

code_0AD3B4 {
    COP [show_dialog] ( &string_0AD663 )
    RTL 
}

code_0AD3B9 {
    COP [show_dialog] ( &string_0AD62F )
    RTL 
}

string_0AD3BE `[DEF]I am[N][PAL:2]Dr.G[PAL:0]'s Assistant[N]He says Doctor, but he's[N]a computer specialist.[FIN]He's trying to[N][PAL:2]save a person's memory in[N]the computer[PAL:0].[N]Results are good.[FIN]The subject had[N][PAL:2]memory loss[PAL:0], but...[END]`

string_0AD46E `[DEF]"Assistantˮ sounds good,[N]but it's a hard job.[N]I even have to wash[N]Dr.G's pants.[END]`

string_0AD4B4 `[DEF]A mouse...?[N]...What? [PAU:1E]A mouse!?[END]`

string_0AD4D2 `[DEF][TPL:17]...Dr.G![N]A... a mouse![FIN][TPL:16]Don't talk nonsense.[N]A mouse here?...[N][PAU:1E][DLY:1]What?[NXT]`

string_0AD513 `[DEF][DLY:9].........[DLY:1]Hey![N][PAU:1E]A present from above?![N][PAU:1E][DLY:0]Assistant A! A test!![N]We'll use this mouse![FIN][TPL:17]Roger wilco![N]A test![END]`

string_0AD57E `[DEF]I hear people who work[N]with computers are[N]strange, and it's true.[N]Be careful.[END]`

string_0AD5BE `[DEF]Uhmmm....[N][PAU:1E]Doc... Dr.G[N]asked me to [N]give you [PAL:3]my [PAL:0]money.[FIN]If you give it back[N]I will tell you about him.[N] I will give it back.[N] No, it's mine.`

string_0AD62F `[CLR]If... If you change your[N]mind, come and[N]talk to me.[N][PAU:1E]...Sniff![END]`

string_0AD663 `[CLR]Oh, thank you![N]In exchange I will give[N]you this. Please rearrange[N]your inventory.[END]`

string_0AD6A2 `[CLR][N] [NAM:0] handed over the[N][PAL:2] 500 GP[PAL:0]![FIN]Oh, thank you. Now[N]I can pay my[N]bills this month.[FIN]In the [PAL:2]Mainframe[PAL:0][N]his memory is stored.[FIN]But it's confidential.[N]It should be protected.[FIN]I will give you these.[N]The [PAL:2]Mainframe Room[PAL:0][N]will be accessible.[N]It's Dr.G's secret.[FIN] [NAM:0] received the [PAL:2]key![PAL:0]`

string_0AD794 `[CLR]You... You[N]don't have the money?![N]You spent it all?[N]That's mean! Sniff![END]`