---------------------------------------------

actor_05D465 [
  actor < #00, #00, #49, #80, #00, {

  code_05D46A:
    COP [set_sprite_priority] ( #30 )
    COP [branch_if_flag] ( #$80BE, &code_05D4C8 )
    COP [set_interact] ( &code_05D520 )
} >
]

code_05D477 {
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_05D497 )
    COP [branch_if_near] ( #7F, #FF, #03, #01, #04, &code_05D497 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1034, #$0033, &code_05D4A6 )
    BRA code_05D477
}

code_05D497 {
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1034, #$0033, &code_05D4A6 )
    BRA code_05D477
}

code_05D4A6 {
    COP [solid_on_at] ( #FC, #06 )
    COP [branch_if_at_xy_facing] ( #07, #1C, #FF, &code_05D4B3 )
    BRA code_05D477
}

code_05D4B3 {
    COP [branch_if_pad_clear] ( #$0400, &code_05D477 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05D68D )
    COP [set_flag] ( #$8001 )
    BRA code_05D477
}

code_05D4C8 {
    COP [branch_if_flag] ( #$80C5, &code_05D4D2 )
    COP [solid_on_at] ( #FC, #FD )
}

code_05D4D2 {
    COP [solid_on]
    COP [set_interact] ( &code_05D552 )
}

code_05D4D8 {
    COP [branch_if_near] ( #7F, #FF, #03, #01, #04, &code_05D4F5 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$80C5, &code_05D4D8 )
    COP [branch_if_at_xy_facing] ( #07, #15, #01, &code_05D4FC )
    BRA code_05D4D8
}

code_05D4F5 {
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_05D4D8
}

code_05D4FC {
    COP [branch_if_pad_clear] ( #$0800, &code_05D4D8 )
    COP [branch_if_companions] ( #$0002, &code_05D51A )
    COP [branch_if_flag] ( #$00C0, &code_05D514 )
    COP [show_dialog] ( &string_05D8B5 )
    BRA code_05D4D8
}

code_05D514 {
    COP [show_dialog] ( &string_05D8E0 )
    BRA code_05D4D8
}

code_05D51A {
    COP [show_dialog] ( &string_05D937 )
    BRA code_05D4D8
}

code_05D520 {
    COP [branch_if_companions] ( #$0002, &code_05D573 )
    COP [branch_if_flags] ( #$1169, #$0087, &code_05D59F )
    COP [branch_if_flag] ( #$80C8, &code_05D5A4 )
    COP [branch_if_flag] ( #$8027, &code_05D596 )
    COP [branch_if_flags] ( #$1034, #$0027, &code_05D578 )
    COP [branch_if_flag] ( #$8014, &code_05D54D )
    COP [show_dialog] ( &string_05D5A9 )
    RTL 
}

code_05D54D {
    COP [show_dialog] ( &string_05D5DA )
    RTL 
}

code_05D552 {
    COP [branch_if_companions] ( #$0002, &code_05D573 )
    COP [branch_if_flag] ( #$80CE, &code_05D56E )
    COP [branch_if_flag] ( #$00C0, &code_05D569 )
    COP [show_dialog] ( &string_05D61E )
    RTL 
}

code_05D569 {
    COP [show_dialog] ( &string_05D8E0 )
    RTL 
}

code_05D56E {
    COP [show_dialog] ( &string_05D968 )
    RTL 
}

code_05D573 {
    COP [show_dialog] ( &string_05D94A )
    RTL 
}

code_05D578 {
    COP [branch_if_companions] ( #$0002, &code_05D573 )
    COP [branch_if_flag] ( #$8033, &code_05D591 )
    COP [show_dialog] ( &string_05D6B7 )
    COP [set_flag] ( #$8033 )
    COP [solid_off_at] ( #FC, #06 )
    RTL 
}

code_05D591 {
    COP [show_dialog] ( &string_05D763 )
    RTL 
}

code_05D596 {
    COP [show_dialog] ( &string_05D7A7 )
    COP [set_flag] ( #$8186 )
    RTL 
}

code_05D59F {
    COP [show_dialog] ( &string_05D84C )
    RTL 
}

code_05D5A4 {
    COP [show_dialog] ( &string_05D880 )
    RTL 
}

string_05D5A9 `[DEF]Meeting the Mayor?[N]He's in the room all the[N]way in the back.[END]`

string_05D5DA `[DEF]Did you meet the Mayor?[N]Next to him was his[N]New secretary [PAL:3]Rose[PAL:0].[N]Beautiful and brainy.[END]`

string_05D61E `[DEF]Oh, [NAM:0].[N]You shouldn't come here.[N]People are still[N]suspicious of you.[FIN]But [PAU:1E]since you were[N]arrested he's been odd.[N]He works so hard, he's[N]like a different person.[END]`

string_05D68D `[DEF]Uhmmm [DLY:5]......[DLY:0][NAM:0]?[N]Can we talk for a minute?[END]`

string_05D6B7 `[DEF]Well, [NAM:0].[N]Those children you saved[N]by the river...[N][PAL:2]Carl[PAL:0] was one of them?[FIN]... He's my son.[N]I hope I'm not bothering[N]you but... He hasn't[N]come back yet.[FIN]He's not the kind[N]who would come[N]back easily...[N]... The poor child![END]`

string_05D763 `[DEF][NAM:0],[N]if you find Carl,[N]will you bring him here?[FIN]I'll have to punish him[N]but it's for his own[N]good.[END]`

string_05D7A7 `[DEF][NAM:0],[N]thank you so much.[N]Carl has come back, and[N]he's been punished![FIN]We don't know where his[N]father is. He's just[N]lonely... That's why he[N]seems thoughtless...[FIN][NAM:0],[N]would you visit[N]him once in a while?[N]He's really a good child.[END]`

string_05D84C `[DEF]The Mayor's not here.[N]He's in [PAL:2]South Isle[PAL:0], [N]with Rose, on business.[END]`

string_05D880 `[DEF]...Uhmmm...[N][PAU:3C]If you're going to[N]see the Mayor, don't[N]take the dog...[END]`

string_05D8B5 `[DEF][NAM:0], [N]you shouldn't go in[N]there. People are still[N]suspicious of you.[END]`

string_05D8E0 `[DEF][NAM:0], [N]you shouldn't go in there.[FIN][DLY:9]...[DLY:0]Don't you know?[N][PAU:1E]The Mayor said[N]his [PAL:2]Jewelry[PAL:0] was taken.[N]You're the suspect.[END]`

string_05D937 `[DEF]Please mouse, don't go in.[END]`

string_05D94A `[DEF]No, mouse, you[N]can't be in here...[END]`

string_05D968 `[DEF]They say that Mayor was[N]a fake, but he was a nice[N]man, and did his share[N]of the work...[END]`