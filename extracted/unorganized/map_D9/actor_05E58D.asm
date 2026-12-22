?BANK 05

?INCLUDE 'actor_05DF59'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_05E58D [
  actor < #00, #00, #49, #80, #00, {

  code_05E592:
    COP [encounter_gate] ( #$0000, #$C0CC, $000000, @code_05E5AF )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [gate_flag] ( #$00BE )
    COP [solid_on]
    COP [set_interact] ( &code_05E5C5 )
    BRA code_05E5B5
} >
]

code_05E5AF {
    COP [solid_on]
    COP [set_interact] ( &code_05E5F7 )
}

code_05E5B5 {
    COP [mark_resume]
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_05E5B5 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05E5B5
}

code_05E5C5 {
    COP [branch_if_companions] ( #$0002, &actor_05DF59.code_05E0C3 )
    COP [branch_if_flags] ( #$20C8, #$00CA, &code_05E5E3 )
    COP [branch_if_flag] ( #$80CA, &code_05E5DE )
    COP [show_dialog] ( &string_05E60B )
    RTL 
}

code_05E5DE {
    COP [show_dialog] ( &string_05E653 )
    RTL 
}

code_05E5E3 {
    COP [show_dialog] ( &string_05E694 )
    COP [mask_input] ( #$FFF0 )
    LDA $0006, X
    ORA #$0200
    STA $0006, X
    COP [mark_resume]
    RTL 
}

code_05E5F7 {
    COP [show_dialog] ( &string_05E83E )
    COP [mask_input] ( #$FFF0 )
    LDA $0006, X
    ORA #$0200
    STA $0006, X
    COP [mark_resume]
    RTL 
}

string_05E60B `[DEF][TPL:9]Oh, it's you.[N]Stone?[PAU:1E] What stone?[FIN]Listen, I'm busy.[N]If you have business,[N]come again.[END]`

string_05E653 `[DEF][TPL:9]I'm busy too, but if it's[N]an investigation...[N][PAU:1E]What do you want to know?[END]`

string_05E694 `[DEF][TPL:9]Well,[FIN]what a cute dog.[N]But you shouldn't bring[N]a dog in where people[N]are trying to work.[FIN][TPL:4]Wa-a-a-it![N][PAU:3C]Mayor! When did you get[N]over hating dogs?![FIN]Before, if you were even[N]close to a dog, you would[N]let out a shriek! So[N]what's going on now?![FIN][TPL:9]Well... [PAU:1E]I... [PAU:1E]Uhmmm...[N][DLY:9]See...[FIN]......[DLY:1]Hmmm...[N][DLY:0]I guess I might as well[N]come clean. I'm not[N]really the Mayor.[FIN]I'm actually [N][PAL:3]Hacker Vice-Commander[N]and Rose's biggest fan[PAL:0]![FIN]Since you know who I[N]am, I'm afraid I can't[N]let you go.[FIN][N]I'll take your life,[N]in the name of Rose![END]`

string_05E83E `[DEF][TPL:9]If you'd gone quietly[N]I'd have let you go...[FIN]As you wish. This is[N]your last breath![END]`