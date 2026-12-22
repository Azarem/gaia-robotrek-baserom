---------------------------------------------

actor_09C5F9 [
  actor < #00, #00, #49, #00, #00, {

  code_09C5FE:
    COP [branch_if_flag] ( #$814E, &code_09C697 )
    COP [branch_if_flag] ( #$814D, &code_09C683 )
    COP [branch_if_flag] ( #$8123, &code_09C623 )
    COP [gate_flag] ( #$810C )
    COP [companion_sprite_reset]
    COP [teleport_xy_facing] ( #08, #06, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_09C6C3 )
    BRA code_09C62B
} >
]

code_09C623 {
    COP [solid_on]
    COP [set_interact] ( &code_09C6CE )
    COP [companion_sprite_reset]
}

code_09C62B {
    COP [mark_resume]
    COP [wait_facing] ( &code_09C62B )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09C62B
}

code_09C638 {
    COP [set_flag] ( #$812D )
    COP [set_flag] ( #$8007 )
    COP [delay_frames] ( #$00F0 )
    COP [set_anim_spd] ( #02, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_09C961 )
    COP [set_anim_spd] ( #00, #3C )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_09C97A )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$01F5 )
    LDA #$0001
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [request_map] ( #$000B, #08, #00, #03, #28 )
    COP [mark_resume]
    RTL 
}

code_09C683 {
    COP [branch_if_flag] ( #$8001, &code_09C690 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_09C683
}

code_09C690 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09C690
}

code_09C697 {
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_09C848 )
    COP [set_flag] ( #$8001 )
    COP [wait_flag] ( #$014F )
    COP [show_dialog] ( &string_09C92D )
    COP [set_flag] ( #$8005 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0006 )
    COP [request_map] ( #$016E, #01, #01, #08, #2A )
    COP [mark_resume]
    RTL 
}

code_09C6C3 {
    COP [branch_if_companions] ( #$0002, &code_09C6E7 )
    COP [show_dialog] ( &string_09C6EC )
    RTL 
}

code_09C6CE {
    COP [branch_if_companions] ( #$0002, &code_09C6E7 )
    COP [show_dialog] ( &string_09C713 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_09C638 )
    RTL 
}

code_09C6E7 {
    COP [show_dialog] ( &string_09C996 )
    RTL 
}

string_09C6EC `[DEF][TPL:D]............[N][PAU:28]Are you trying to[N]deceive me?[END]`

string_09C713 `[DEF][TPL:D]Rask?[PAU:1E] Whatever![N][PAU:14]What are you thinking[N]of, fool?[FIN]What?[PAU:14] This [TPL:0]'s[N]defective?[N][PAU:1E]Ha ha. [PAU:14]That old[N]trick won't fool me![FIN]You were always like that,[N][PAU:14]Rask.[N][PAU:1E]Always ahead of me[N]with that smiling face...[FIN]This [TPL:0][N]was your invention, too.[N][PAU:14]But you refuse to[N]use it this way...[FIN]So I'll use it.[N][PAU:14]With this Prism I'll see[N]the past, [PAU:A]future, [PAU:A]and[N]control the flow of time![END]`

string_09C848 `[DF2][TPL:C]Gateau, [N]such a frightful thing!![N]Cookie will oppose it![FIN][TPL:D]This ship is leaving soon.[N]I'll continue research[N]where people can't see it.[FIN]Napoleon[N]After we leave here[N]I'll rebuild your memory.[N]You'll be my Assistant.[FIN][TPL:C]I'm a [PAU:1E][TPL:1A].[N]I can't refuse you.[FIN]I'll prepare for[N]departure.[END]`

string_09C92D `[DF2][TPL:D]You see? The boy who[N]looks like Rask is[N]thwarting this plan.[PAU:3C][END]`

string_09C961 `[DEF]...What?![N]What's happening?![END]`

string_09C97A `[DEF][N][DLY:6]... [PAU:1E]No way... [PAU:3C]You?![END]`

string_09C996 `[DEF]Do you think I[N]can't tell?[END]`