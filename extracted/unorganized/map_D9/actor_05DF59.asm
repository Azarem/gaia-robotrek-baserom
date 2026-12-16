?BANK 05

?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05DF59 [
  actor < #00, #00, #49, #80, #00, {

  code_05DF5E:
    COP [gate_flag_expr] ( #$1169, #$0087 )
    COP [gate_flag_expr] ( #$10BE, #$00CE )
    COP [branch_if_flag] ( #$818D, &code_05DF78 )
    COP [branch_if_flags] ( #$1034, #$0087, &code_05DFA6 )
} >
]

code_05DF78 {
    COP [set_interact] ( &code_05DFF8 )
    COP [solid_on]

  code_05DF7E:
    COP [branch_if_flag] ( #$800A, &code_05DF8F )
    COP [wait_facing] ( &code_05DF7E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05DF7E
}

code_05DF8F {
    COP [set_move_profile] ( #01 )

  code_05DF92:
    COP [wait_facing] ( &code_05DF92 )
    COP [wander_rect_anim] ( #0E, #00, #16, #17, #15, #14 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05DF92
}

code_05DFA6 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #14, #14, #00 )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_05E0D2 )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05E0E4 )

  loc_05DFCE:
    COP [walk_to_y] ( #0E, #01, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05DFCE

  loc_05DFDB:
    COP [walk_to_x] ( #11, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05DFDB

  loc_05DFE8:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05E10A )
    COP [unmask_input] ( #$FF50 )
    JMP $&code_05DF78
}

code_05DFF8 {
    COP [branch_if_companions] ( #$0002, &code_05E0C3 )
    COP [branch_if_flag] ( #$80C8, &code_05E0AA )
    COP [branch_if_flag] ( #$80D2, &code_05E0CD )
    COP [branch_if_flag] ( #$80CE, &code_05E0C8 )
    COP [branch_if_flag] ( #$8034, &code_05E0A5 )
    COP [branch_if_flag] ( #$8021, &code_05E073 )
    COP [branch_if_flag] ( #$8026, &code_05E06E )
    COP [branch_if_flag] ( #$8024, &code_05E056 )
    COP [branch_if_flag] ( #$801D, &code_05E042 )
    COP [branch_if_flag] ( #$8014, &code_05E03D )
    COP [show_dialog] ( &string_05E1E1 )
    COP [set_flag] ( #$8014 )
    RTL 
}

code_05E03D {
    COP [show_dialog] ( &string_05E2EF )
    RTL 
}

code_05E042 {
    COP [show_dialog] ( &string_05E325 )
    COP [set_interact] ( &code_05E04B )
    RTL 
}

code_05E04B {
    COP [branch_if_companions] ( #$0002, &code_05E0C3 )
    COP [show_dialog] ( &string_05E393 )
    RTL 
}

code_05E056 {
    COP [show_dialog] ( &string_05E3C1 )
    COP [set_interact] ( &code_05E063 )
    COP [set_flag] ( #$8025 )
    RTL 
}

code_05E063 {
    COP [branch_if_companions] ( #$0002, &code_05E0C3 )
    COP [show_dialog] ( &string_05E41B )
    RTL 
}

code_05E06E {
    COP [show_dialog] ( &string_05E440 )
    RTL 
}

code_05E073 {
    COP [show_dialog] ( &string_05E13A )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05E08F
    RTL 

  loc_05E08F:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$8034 )
    COP [add_gp] ( #$1000 )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_05DF7E )
    RTL 
}

code_05E0A5 {
    COP [show_dialog] ( &string_05E1B2 )
    RTL 
}

code_05E0AA {
    COP [set_flag] ( #$800A )
    COP [branch_if_flag] ( #$0170, &code_05E0BA )
    COP [set_flag] ( #$81AD )
    BRA loc_05E0BE
}

code_05E0BA {
    COP [set_flag] ( #$8173 )

  loc_05E0BE:
    COP [show_dialog] ( &string_05E4B0 )
    RTL 
}

code_05E0C3 {
    COP [show_dialog] ( &string_05E4E6 )
    RTL 
}

code_05E0C8 {
    COP [show_dialog] ( &string_05E518 )
    RTL 
}

code_05E0CD {
    COP [show_dialog] ( &string_05E54D )
    RTL 
}

string_05E0D2 `[DF2][DLY:4][TPL:9]..........[DLY:0][END]`

string_05E0E4 `[DF2][DLY:1][TPL:9]What...[PAU:1E]What is it...[N][PAU:1E]Uhmmm...[DLY:0][END]`

string_05E10A `[DF2][DLY:1][TPL:9]Sure is hot today,[N]isn't it... Ha ha ha...[END]`

string_05E13A `[DF2][TPL:9]You did a really[N]good job this time.[N]Keep it up.[FIN]This is a token of[N]gratitude from the[N]town. Please accept it.[FIN] [NAM:0] received[N][PAL:2] 1000 GP[PAL:0]!`

string_05E1B2 `[DF2][TPL:9]I've been expecting you[N]for a long time now.[N]Wah hah hah.[END]`

string_05E1E1 `[DF2][TPL:9]I'm taking care[N]of communications with[N]the townspeople.[FIN]I'm trying to find the[N]time to talk to young[N]people like you.[N]Cough! Cough![FIN]Now you're a resident[N]of Rococo. Use your youth[N]for the world, humanity,[N]and the town.[FIN]This man here,[PAL:2] Dr.Einst[PAL:0],[N]is a famous inventor.[FIN]Rumors of Hackers[N]continue, so he's come[N]to help out.[FIN][JMP:&string_05E2EF+M]`

string_05E2EF `[DF2][TPL:9][::]I hope you grow up to be[N]as great as Dr.Einst.[N]Ha ha ha.[END]`

string_05E325 `[DF2][TPL:9]Talk to[N][PAL:2]Dr.Einst[PAL:0] over there.[N]He's a famous inventor.[FIN]Hacker rumors continue.[N]He said he'd help[N]against the Hackers.[N]We're very thankful.[END]`

string_05E393 `[DF2][TPL:9]You should grow up[N]to be a great inventor[N]like Dr.Einst.[END]`

string_05E3C1 `[DF2][TPL:9]Einst isn't here any more,[N]kid.[FIN]He heard some kids[N]were trapped in a cave,[N]he went to see if[N]he could help.[FIN][JMP:&string_05E41B+M]`

string_05E41B `[DF2][TPL:9][::]He really is as great an[N]inventor as they say he is.[END]`

string_05E440 `[DEF][TPL:9]What is it, kid?[N][PAU:1E]Einst?[N][PAU:1E]I don't know him![FIN]I paid him a high salary,[N]but he didn't work![N][PAU:1E]I was against relying on[N]him from the beginning![END]`

string_05E4B0 `[DF2][TPL:9][DLY:9]...D..d..[PAU:1E][DLY:1]Dog![N][PAU:1E]Hey, you![N]Put that animal outside![END]`

string_05E4E6 `[DEF][TPL:9]...What? A mouse in a[N]place like this? My image[N]is destroyed![END]`

string_05E518 `[DEF][TPL:9]What? Where is Rose?[N]I don't know! She[N]disappeared somewhere![END]`

string_05E54D `[DEF][TPL:9]When a woman likes a[N]man, it can be a scary[N]thing! Remember that![END]`