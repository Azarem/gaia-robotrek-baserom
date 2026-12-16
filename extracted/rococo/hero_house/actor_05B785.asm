?BANK 05

?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05B785 [
  actor < #00, #00, #49, #00, #00, {

  code_05B78A:
    COP [branch_if_flags] ( #$10C2, #$034B, &code_05B7DD )
    COP [gate_flag_expr] ( #$1027, #$8048 )
    COP [solid_on]
    COP [set_interact] ( &code_05B815 )

  code_05B79E:
    COP [wait_facing] ( &code_05B79E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05B79E

  code_05B7A9:
    COP [solid_off]
    STZ $30

  loc_05B7AD:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_05B7AD

  loc_05B7B7:
    COP [walk_to_y] ( #08, #01, #1E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B7B7

  loc_05B7C4:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [solid_off]
    COP [show_dialog] ( &string_05B9B4 )
    COP [set_anim_spd_vy] ( #08, #07, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

code_05B7DD {
    COP [teleport_xy_facing] ( #07, #39, #00 )
    COP [set_interact] ( &code_05B85A )
    COP [solid_on]

  code_05B7E8:
    COP [wait_facing] ( &code_05B7E8 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05B7E8

  code_05B7F3:
    COP [solid_off]
    STZ $30

  loc_05B7F7:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_05B7F7

  loc_05B801:
    COP [walk_to_y] ( #08, #01, #3F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B801

  loc_05B80E:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_05B815 {
    COP [show_dialog] ( &string_05B877 )
    COP [claim_id] ( #60, &code_05B855 )
    LDA #$0100
    TRB $06
    COP [show_dialog] ( &string_05B91E )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05B83F
    RTL 

  loc_05B83F:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_05B936 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8048 )
    COP [set_resume] ( @code_05B7A9 )
    RTL 
}

code_05B855 {
    COP [show_dialog] ( &string_05B97E )
    RTL 
}

code_05B85A {
    COP [branch_if_companions] ( #$0002, &code_05B872 )
    COP [show_dialog] ( &string_05B9C5 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$834B )
    COP [set_resume] ( @code_05B7F3 )
    RTL 
}

code_05B872 {
    COP [show_dialog] ( &string_05BB05 )
    RTL 
}

string_05B877 `[DEF][TPL:7]You're late.[N][PAU:1E]Did you go there?[N]How about your mother?[FIN]She's young and kind[N]Sigh...[N]My mother....[DLY:6]...[N][DLY:0][PAU:1E]Never mind.[FIN]It's just a Scrap.[N]I felt sorry for you,[N]so I brought this.[N][PAU:1E]I'll give it to you.[NXT]`

string_05B91E `[DEF] [NAM:0] has gotten[N][PAL:2] Stone 1[PAL:0]!`

string_05B936 `[DEF]I found it in the Cave.[N]Doesn't it sparkle?[N]This will change your[N]mood. Well,[PAU:1E]I'm going.[END]`

string_05B97E `[DEF]...I'd like to stay, but[N]your inventory's full.[N]I'll wait. Please[N]rearrange it.[END]`

string_05B9B4 `[DFT][TPL:7]Let's play again![END]`

string_05B9C5 `[DEF][TPL:7]Oh, you've come back. My[N]mother told me something[N]awful happened to you.[FIN]She said the Mayor[N]took something from you.[N][PAU:1E]Aren't you angry?[N]Just go get it![FIN]I know a secret way to[N]the Mayor's house.[N][PAU:1E][PAL:2]A Room ↓ the Police.[N][PAL:0][PAU:1E]It leads there.[FIN]It's not just for you.[N][PAU:1E]The Mayor causes my[N]mother a lot of trouble.[N]I'm going to get him![FIN]I'll wait for you in[N]the room. Come![N][PAL:2]The room is ↓ of the[N]Police station.[FIN][PAL:0][PAU:20]See ya![END]`

string_05BB05 `[DEF][TPL:7]Hey, mouse.[N]What a goofy face.[END]`