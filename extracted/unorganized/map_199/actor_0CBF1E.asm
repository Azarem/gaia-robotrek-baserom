?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0CBF1E [
  actor < #01, #00, #49, #00, #00, {

  code_0CBF23:
    COP [gate_flag] ( #$8159 )
    COP [solid_on]
    COP [set_interact] ( &code_0CBFDF )
    COP [branch_if_flag] ( #$8157, &code_0CBF81 )
    COP [set_flag] ( #$8000 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd] ( #05, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CC082 )

  loc_0CBF53:
    COP [walk_to_y] ( #04, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CBF53

  loc_0CBF60:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CC0B5 )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    COP [set_flag] ( #$8157 )
} >
]

code_0CBF76 {
    COP [wait_facing] ( &code_0CBF76 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CBF76
}

code_0CBF81 {
    COP [wait_facing] ( &code_0CBF81 )
    COP [wander_rect] ( #11, #1B, #07, #09 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0CBF81
}

code_0CBF93 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #02, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #04, #05 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #05, #05 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_0CC3EF )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    BRA code_0CBF81
}

code_0CBFBE {
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CBFBE

  loc_0CBFCB:
    COP [walk_to_y] ( #04, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CBFCB

  loc_0CBFD8:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0CBFDF {
    COP [branch_if_companions] ( #$0002, &code_0CC07D )
    COP [branch_if_flag] ( #$8158, &code_0CC00A )
    COP [show_dialog] ( &string_0CC0EF )
    COP [choice_menu] ( #$0202, &code_list_0CBFF6 )
    RTL 
}

code_list_0CBFF6 [
  &code_0CC005   ;00
  &code_0CBFFC   ;01
  &code_0CC005   ;02
]

code_0CBFFC {
    COP [show_dialog] ( &string_0CC150 )
    COP [set_flag] ( #$8158 )
    RTL 
}

code_0CC005 {
    COP [show_dialog] ( &string_0CC124 )
    RTL 
}

code_0CC00A {
    COP [branch_if_flag] ( #$81A6, &code_0CC03D )
    COP [branch_if_flag] ( #$815A, &code_0CC02A )
    COP [branch_if_flag] ( #$81A4, &code_0CC025 )
    COP [show_dialog] ( &string_0CC22C )
    COP [set_flag] ( #$81A4 )
    RTL 
}

code_0CC025 {
    COP [show_dialog] ( &string_0CC3C3 )
    RTL 
}

code_0CC02A {
    COP [show_dialog] ( &string_0CC3C9 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$81A6 )
    COP [set_resume] ( @code_0CBF93 )
    RTL 
}

code_0CC03D {
    COP [show_dialog] ( &string_0CC41B )
    COP [claim_id] ( #4F, &code_0CC078 )
    COP [show_dialog] ( &string_0CC44E )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0CC062
    RTL 

  loc_0CC062:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_0CC467 )
    COP [set_flag] ( #$8159 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CBFBE )
    RTL 
}

code_0CC078 {
    COP [show_dialog] ( &string_0CC4A0 )
    RTL 
}

code_0CC07D {
    COP [show_dialog] ( &string_0CC4C1 )
    RTL 
}

string_0CC082 `[DFT][TPL:A]Don't come in here![N]I'm still cleaning![N][DLY:6]......[DLY:0]Y...[PAU:1E]You![END]`

string_0CC0B5 `[DFT][TPL:A]Uh...[PAU:14]Uh...[PAU:14]uh... [PAU:14]I..![N][PAU:14]Because of you I have[N]to do this![END]`

string_0CC0EF `[DFT][TPL:A]Want to hear my[N]hard-luck story!?[N] OK.[N] No, thanks.`

string_0CC124 `[CLR]Then get out I don't[N]want to see your[N]face anymore![END]`

string_0CC150 `[CLR]Then listen![N][PAU:1E]When the Fortress exploded[N]I barely got out. I came[N]to the Fortress.[FIN]Because of Quintenix, the[N][PAL:2]Eternal Janitor[PAL:0] was[N]my sentence![N]I was the Hackers' leader![FIN]They invented a [N][PAL:2]No-Run Program[N][PAL:0]to keep me here.[N]If I run my body hurts![END]`

string_0CC22C `[DFT]You still want something!?[N][PAU:1E]What?[N][PAU:14]Looking for the Princess?[N]I don't care![FIN]...Wait.[N][PAU:14]It's all up to me.[N]I clean the whole[N]Fortress.[FIN]...So my [PAL:2]Key[PAL:0][N]opens everything.[N]Wah ha ha.[FIN]You want it?[N]If the [PAL:2]No-Run program[PAL:0][N]stops I'll give[N]it to you.[FIN]The [PAL:2]Yellow Password[PAL:0][N]will be yours.[N]It'll be easier for you to[N]get around.[FIN] [NAM:0] learned the[N][PAL:2] Yellow Password![PAL:0]![FIN][::]The program's [PAL:2]in the[N]Fortress Computer[PAL:0].[FIN]Go if you understand![N]Do you care about[N]the Princess?[END]`

string_0CC3C3 `[DFT][TPL:A][JMP:&string_0CC22C+M]`

string_0CC3C9 `[DFT][TPL:A]...What!?[N]You destroyed the[N]program?[END]`

string_0CC3EF `[DFT][TPL:A]Good job![N]I can move around![N]Free at last![END]`

string_0CC41B `[DFT]I didn't think you[N]could do it![N]I'm a man, too![N]I'll give you the Key.[NXT]`

string_0CC44E `[DEF] [NAM:0] received the [PAL:2]Key[PAL:0]!`

string_0CC467 `[DEF]I'm tired of cleaning![N]No more![N]I'm getting out![N][PAU:14]Thanks!![END]`

string_0CC4A0 `[DEF]But your inventory's full.[N]Geeez,[PAU:14] what a slob!![END]`

string_0CC4C1 `[DEF]You're lucky, Mr.Mouse.[N]You're free.[END]`