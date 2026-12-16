---------------------------------------------

actor_0CDC5A [
  actor < #00, #00, #68, #00, #00, {

  code_0CDC5F:
    COP [yield]
    COP [branch_if_flag] ( #$818F, &code_0CDC71 )
    COP [branch_if_in_rect] ( #7F, #$1915, #$1A19, &code_0CDCB6 )
    RTL 
} >
]

code_0CDC71 {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #00, #01, &code_0CDC7B )
    RTL 
}

code_0CDC7B {
    COP [branch_if_focus_id] ( #50, &code_0CDC82 )
    BRA loc_0CDC8A
}

code_0CDC82 {
    COP [set_flag] ( #$8324 )
    COP [set_flag] ( #$8325 )

  loc_0CDC8A:
    COP [mask_input] ( #$FFF0 )
    COP [release_id] ( #4E )
    COP [release_id] ( #4D )
    COP [companion_sprite_reset]
    LDA #$0003
    STA $0608
    LDA #$0180
    STA $060A
    LDA #$0070
    STA $060C
    COP [queue_sfx_2] ( #27 )
    COP [request_map] ( #$0162, #06, #01, #10, #46 )
    COP [mark_resume]
    RTL 
}

code_0CDCB6 {
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [set_flag] ( #$818F )
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_3] ( #28 )
    COP [delay_frames] ( #$0064 )
    COP [show_dialog] ( &string_0CDCEF )
    COP [choice_menu] ( #$0202, &code_list_0CDCDB )

  loc_0CDCD5:
    COP [unmask_input] ( #$FF50 )
    BRA code_0CDC71
}

code_list_0CDCDB [
  &code_0CDCE9   ;00
  &code_0CDCE1   ;01
  &code_0CDCE9   ;02
]

code_0CDCE1 {
    COP [save_game]
    COP [show_dialog] ( &string_0CDD9F )
    BRA loc_0CDCD5
}

code_0CDCE9 {
    COP [show_dialog] ( &string_0CDE06 )
    BRA loc_0CDCD5
}

string_0CDCEF `[DEF][TPL:1][NAM:0].[N][PAU:1E]I was listening. You plan[N]to follow Gateau?[FIN]It's useless to stop you.[N][PAU:28]Going out on your own[N]unsettled you, but now[N]you've found your way.[FIN]You don't know what's[N]ahead, want to save?[N] Yes, I do.[N] No need.`

string_0CDD9F `[CLR][PAU:30]Saved.[N][::][PAU:3C]Well, [NAM:0],[PAU:1E][N]Your father and I[N]like you a lot.[FIN]I'm sure you're important[N]to your friends.[N][PAU:28]So, [PAU:14]be careful.[N][PAU:28]Go for broke.[END]`

string_0CDE06 `[CLR]...I understand.[N][JMP:&string_0CDD9F+M]`