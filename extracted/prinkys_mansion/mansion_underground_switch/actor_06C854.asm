?INCLUDE 'chunk_018000'

---------------------------------------------

actor_06C854 [
  actor < #00, #00, #49, #00, #00, {

  code_06C859:
    COP [gate_flag] ( #$8067 )
    COP [spawn_screen_effect] ( #0C )
    COP [solid_on]
    COP [set_interact] ( &code_06C8CB )

  code_06C866:
    COP [branch_if_flag] ( #$805C, &code_06C880 )
    COP [wait_facing_anim] ( #09, &code_06C866 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1062, #$005C, &code_06C894 )
    BRA code_06C866
} >
]

code_06C880 {
    COP [branch_if_flags] ( #$11AE, #$0063, &code_06C8A9 )
    COP [wait_facing_anim] ( #09, &code_06C880 )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    BRA code_06C880
}

code_06C894 {
    COP [branch_if_in_rect] ( #7F, #$2607, #$2A07, &code_06C89F )
    BRA code_06C866
}

code_06C89F {
    COP [show_dialog] ( &string_06C958 )
    COP [set_flag] ( #$805C )
    BRA code_06C866
}

code_06C8A9 {
    COP [show_dialog] ( &string_06CAEA )
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06CBCF )
    LDA #$0100
    TSB $06
    COP [set_flag] ( #$8063 )
    COP [unmask_input] ( #$FF50 )
    BRA code_06C866
}

code_06C8CB {
    COP [branch_if_flag] ( #$8063, &code_06C909 )
    COP [branch_if_flag] ( #$8062, &code_06C8F7 )
    COP [branch_if_flag] ( #$802B, &code_06C8F2 )
    COP [show_dialog] ( &string_06C966 )
    COP [solid_off_at] ( #FC, #03 )
    COP [solid_off_at] ( #FC, #04 )
    COP [solid_off_at] ( #FC, #05 )
    COP [set_flag] ( #$802B )
    RTL 
}

code_06C8F2 {
    COP [show_dialog] ( &string_06CA52 )
    RTL 
}

code_06C8F7 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06CAC7 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8001 )
    RTL 
}

code_06C909 {
    COP [branch_if_flag] ( #$8067, &code_06C94E )
    COP [show_dialog] ( &string_06CBD7 )
    COP [claim_id] ( #51, &code_06C953 )
    COP [set_flag] ( #$8067 )
    COP [show_dialog] ( &string_06CC05 )
    COP [show_dialog] ( &string_06CC34 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_06C93C
    RTL 

  loc_06C93C:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_06CC87 )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_06C880 )
    RTL 
}

code_06C94E {
    COP [show_dialog] ( &string_06CC87 )
    RTL 
}

code_06C953 {
    COP [show_dialog] ( &string_06CC50 )
    RTL 
}

string_06C958 `[DEF]Bow wow wow![END]`

string_06C966 `[DEF]Haven't we met before?[N][PAU:1E]Are you [NAM:0]?[N][PAU:1E]You look like your father.[FIN]I'm [PAL:2]Flavon[PAU:1E][PAL:0].[N]I know your father.[N]I went part-way[N]with him...[FIN]Ouch![N][PAU:1E]I was being chased by[N]the Hackers, and bumped[N]my hip.[FIN][PAL:2]Would you help me look[N]for my bag? [N][PAL:0]My dog probably has it.[FIN]A white dog[N]named Parsley.[FIN][JMP:&string_06CA52+M]`

string_06CA52 `[DEF][TPL:F][::]Parsley is a little[N]white dog with[N]a pack on his back.[FIN]He [PAL:2]likes shiny things[PAL:0].[N]He'll come to you[N]if you show him[N]something bright.[END]`

string_06CAC7 `[DEF][TPL:F]Oh![N]You've brought Parsley![N]I'm saved![END]`

string_06CAEA `[DEF][TPL:F][DLY:9]...[DLY:0][PAU:1E]Is she gone?[N][PAU:1E]Good. At last we can[N]talk calmly.[FIN][NAM:0], do you know of the[N][TPL:0] Stone? Did[N]your father tell you?[FIN]Your father was looking[N]for the stone,[FIN]but somehow the Hackers[N]found out he was looking[N]for it.[FIN]We'll talk more later.[N]Now [TPL:0] has to[N]be found, before the[N]Hackers do. Quickly...[NXT]`

string_06CBCF `[DEF][N]Ouch![END]`

string_06CBD7 `[DEF][TPL:F]My hip is still......[N][PAU:28][NAM:0], [N]you go on without me.[NXT]`

string_06CC05 `[DEF]I'll give you this [PAL:2]Light[PAL:0],[N]so you can find your way.[N]Take it easy.[NXT]`

string_06CC34 `[DEF] [NAM:0] received[N] the [PAL:2]Light[PAL:0]!`

string_06CC50 `[DEF]There's something I'd[N]like to give you, but[N]your inventory's full.[N]Get rid of something.[END]`

string_06CC87 `[DEF][TPL:F]I'm going to the[N][PAL:2]Room near the West Hall[PAL:0][N]to take a little break.[FIN]You can find me there.[N][PAU:1E]I am so ashamed.[END]`