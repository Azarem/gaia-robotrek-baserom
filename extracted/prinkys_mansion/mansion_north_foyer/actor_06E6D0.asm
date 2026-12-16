---------------------------------------------

actor_06E6D0 [
  actor < #00, #00, #49, #00, #00, {

  code_06E6D5:
    COP [gate_flag] ( #$8361 )
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06E782 )
    LDA #$2000
    TSB $06

  code_06E6E5:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1062, #$0067, &code_06E6E5 )
    COP [branch_if_near] ( #7F, #FD, #FD, #03, #03, &code_06E6FD )
    BRA code_06E6E5
} >
]

code_06E6FD {
    COP [mask_input] ( #$FF50 )
    COP [repeat_begin] ( #$0014 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [branch_if_flag] ( #$8067, &code_06E756 )
    COP [branch_if_flag] ( #$807D, &code_06E72B )
    COP [branch_if_flag] ( #$8068, &code_06E731 )
    COP [show_dialog] ( &string_06E903 )
    BRA loc_06E735
}

code_06E72B {
    COP [show_dialog] ( &string_06E8A7 )
    BRA loc_06E735
}

code_06E731 {
    COP [show_dialog] ( &string_06E8DB )

  loc_06E735:
    COP [choice_menu] ( #$0202, &code_list_06E73C )
    RTL 
}

code_list_06E73C [
  &code_06E74C   ;00
  &code_06E742   ;01
  &code_06E74C   ;02
]

code_06E742 {
    COP [show_dialog] ( &string_06E9BA )
    COP [set_flag] ( #$807D )
    BRA loc_06E76C
}

code_06E74C {
    COP [show_dialog] ( &string_06E9E0 )
    COP [set_flag] ( #$8068 )
    BRA loc_06E76C
}

code_06E756 {
    COP [show_dialog] ( &string_06E785 )
    COP [branch_if_flag] ( #$806B, &code_06E764 )
    COP [show_dialog] ( &string_06E7A1 )
}

code_06E764 {
    COP [show_dialog] ( &string_06E820 )
    COP [set_flag] ( #$8361 )

  loc_06E76C:
    COP [repeat_begin] ( #$0014 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
}

code_06E782 {
    COP [destroy_self]
    RTL 
}

string_06E785 `[DEF][TPL:14]Sir, thank you for[N]taking part.[NXT]`

string_06E7A1 `[DEF]Have you looked at the[N]well? [PAL:2]If you look at the[N]source of the light,[N][PAL:0]a road will open up.[FIN]In front of it, your[N]friend waits to[N]be rescued.[NXT]`

string_06E820 `[DEF]If you need[N]some, you can go in this[N]room and use what[N]Rask left behind.[FIN]Sir, the [PAU:1E][PAL:2]Dolls[PAL:0][N]bear watching. They[N]have a strange power,[N]and bring misfortune.[END]`

string_06E8A7 `[DEF][TPL:14]Sir, there's bad news.[N][PAU:1E]That white pest is[N]still in here.[FIN][JMP:&string_06E903+M]`

string_06E8DB `[DEF][TPL:14]We meet again.[N]Did you think about[N]about it?[FIN][JMP:&string_06E903+M]`

string_06E903 `[DEF]Welcome, sir.[N][PAU:1E]I'm the master[N]of the hall.[N][PAU:1E][PAL:2]Count Prinky [PAL:0]is my name.[FIN]Anyway sir,[N][PAU:1E]there's a [PAL:2]white pest[PAL:0][N]in this room.[N]What a bother.[FIN][::]Would you bring that[N][PAL:2]white pest[PAL:0] into this room?[N] Sure.[N] No way.`

string_06E9BA `[CLR][TPL:14]Oh! I'm indebted[N]to you.[N][PAU:1E]Well, [PAU:1E]come in.[END]`

string_06E9E0 `[CLR][TPL:14]...I regret[N]it, but there was nothing[N]else I could do.[END]`