?BANK 08

?INCLUDE 'actor_089B53'
?INCLUDE 'chunk_018000'

---------------------------------------------

actor_088EB8 [
  actor < #00, #00, #49, #00, #00, {

  code_088EBD:
    COP [gate_flag_expr] ( #$10E0, #$00EA )

  code_088EC3:
    COP [solid_on]
    COP [set_interact] ( &code_088F5D )
    COP [unmask_input] ( #$FF50 )

  code_088ECD:
    COP [mark_resume]
    COP [branch_if_flags] ( #$10DB, #$00DD, &code_088EE9 )
    COP [wait_facing] ( &code_088ECD )
    COP [wander_rect] ( #15, #17, #1A, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_088ECD
} >
]

code_088EE9 {
    COP [mask_input] ( #$FF50 )

  loc_088EED:
    COP [walk_to_x] ( #07, #11, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_088EED

  loc_088EFA:
    COP [walk_to_y] ( #04, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_088EFA

  loc_088F07:
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_088F07

  loc_088F14:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0892E0 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0893AC )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_088F47
    RTL 

  loc_088F47:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$80DD )
    JMP $&code_088EC3
}

code_088F52 {
    COP [request_map] ( #$00EC, #04, #01, #0F, #09 )
    COP [mark_resume]
    RTL 
}

code_088F5D {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [branch_if_flag] ( #$8128, &code_088FAF )
    COP [branch_if_flag] ( #$80E0, &code_088FAA )
    COP [branch_if_flag] ( #$80D9, &code_088F7E )
    COP [show_dialog] ( &string_088FEB )
    COP [set_flag] ( #$80D9 )
    RTL 
}

code_088F7E {
    COP [branch_if_flag] ( #$80DB, &code_088FA0 )
    COP [branch_if_flag] ( #$80DA, &code_088F95 )
    COP [show_dialog] ( &string_0890B2 )
    COP [choice_menu] ( #$0202, &code_list_088FC9 )
    RTL 
}

code_088F95 {
    COP [show_dialog] ( &string_0891CD )
    COP [choice_menu] ( #$0202, &code_list_088FC9 )
    RTL 
}

code_088FA0 {
    COP [branch_if_focus_id] ( #5D, &code_088FB4 )
    COP [show_dialog] ( &string_08924C )
    RTL 
}

code_088FAA {
    COP [show_dialog] ( &string_089283 )
    RTL 
}

code_088FAF {
    COP [show_dialog] ( &string_0892B6 )
    RTL 
}

code_088FB4 {
    COP [show_dialog] ( &string_08940F )
    COP [mask_input] ( #$FFF0 )
    COP [release_id] ( #5D )
    COP [set_flag] ( #$80E0 )
    COP [set_resume] ( @code_088F52 )
    RTL 
}

code_list_088FC9 [
  &code_088FDD   ;00
  &code_088FCF   ;01
  &code_088FDD   ;02
]

code_088FCF {
    COP [show_dialog] ( &string_089140 )
    COP [claim_id] ( #5C, &code_088FE6 )
    COP [set_flag] ( #$80DB )
    RTL 
}

code_088FDD {
    COP [show_dialog] ( &string_0891A4 )
    COP [set_flag] ( #$80DA )
    RTL 
}

code_088FE6 {
    COP [show_dialog] ( &string_089173 )
    RTL 
}

string_088FEB `[DEF]What? Dr.Akihabara?[N]You're his son?[N]He's been taken to the[N][PAL:2]Tower[PAL:0]. Try looking there.[FIN]Your father told me about[N]you. But the [PAL:2]Tower [PAL:0]is[N]only accessible from[N]the air.[FIN]I have a child, too.[N][PAL:2]Carl [PAL:0]is his name.[N]So I know how you feel.[N]I will do what I can.[END]`

string_0890B2 `[DEF]What? [PAL:2]Carl[PAL:0]? You know him?[N]Oh, you're from Rococo.[N]Is he all right?[N]Has he been a good boy?[FIN]I will write a [PAL:2]letter[PAL:0].[N]Would you deliver it?[N] Sure I will.[N] I don't think so.`

string_089140 `[CLR]Great![N]I will write it right away,[N]please wait here.[END]`

string_089173 `[DEF]...But your[N]inventory is full.[N]Would you make room[N]for this letter?[END]`

string_0891A4 `[CLR]... Oh.[N]And I thought I could[N]contact Carl...[END]`

string_0891CD `[DEF]I gave up before, but[N]now I want to get in [N]touch with Carl...[FIN]I will write a [PAL:2]letter[PAL:0].[N]Would you deliver it?[N] Sure I will.[N] I don't think so.`

string_08924C `[DEF]What? This blimp?[N]It's still in development.[N]There's no [N][PAL:2]Engine[PAL:0] for it.[END]`

string_089283 `[DEF]Oh, it's you![N]How's your Blimp?[N]You must hurry up[N]and find your father[END]`

string_0892B6 `[DEF]I hope peace comes soon[N]so we can go home.[END]`

string_0892E0 `[DEF]Uhmmm...[N][PAU:3C][PAL:2]Dear Carl,[N]How are you? I'm[N]sorry that I disappeared.[FIN]I was kidnapped by evil[N]people and forced to work.[N]I can't help worrying[N]about you and your mother.[FIN]I don't know when I can[N]come home. You're the man[N]of the house now.[N]               Your father[PAL:0][END]`

string_0893AC `[DEF]Please take this letter[N]to him. I know it's[N]a hard time for you, too.[N]Sorry to put you out.[FIN] [NAM:0] received the[N][PAL:2] letter[PAL:0]!`

string_08940F `[DEF]What? To me from Carl?[N][DLY:9]...............[N][DLY:0]Just like him to write on[N]something like this.[FIN][DLY:9]............ Huh?[N][PAU:1E][DLY:0]Where'd this come from?[N][PAU:1E]It's a blueprint. Hey, it's[N]the plans for an engine![FIN]I might be able to[N]use these![N][PAU:1E]Maybe I can return the[N]favor some day. Work hard![END]`