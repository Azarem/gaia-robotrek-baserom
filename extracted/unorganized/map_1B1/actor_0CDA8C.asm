?BANK 0C

?INCLUDE 'actor_0CECF0'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0CDA8C [
  actor < #00, #00, #49, #00, #00, {

  code_0CDA91:
    COP [encounter_gate] ( #$0000, #$C166, @code_0CDAE3, @code_0CDABF )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$8199, &code_0CDABF )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CDAFB )
    COP [set_flag] ( #$8199 )
    COP [gosub] ( &actor_0CECF0.code_0CED81 )
    COP [mark_resume]
    RTL 
} >
]

code_0CDABF {
    COP [solid_on_at] ( #00, #02 )
    COP [solid_on_at] ( #FF, #03 )
    COP [solid_on_at] ( #01, #03 )
    COP [mark_resume]
    COP [branch_if_pad] ( #$0B00, &code_0CDAD4 )
    RTL 
}

code_0CDAD4 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0CDBB7 )
    COP [gosub] ( &actor_0CECF0.code_0CED81 )
    COP [mark_resume]
    RTL 
}

code_0CDAE3 {
    LDA #$2000
    TSB $06
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CDBEF )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CDAFB `[DEF][TPL:D]What a brave boy![N]But what can[N]you do now?[FIN]Understand this machine?[N]Inside, [TPL:0][N]are built in.[FIN][TPL:0] only[N]show the future, but this[N]machine is different.[FIN]When it's finished, I'll[N]rule time. Then[N]I'll be rid of you[N]forever![END]`

string_0CDBB7 `[DEF][TPL:D]Still fighting? You're[N]just a loser![N][PAU:14]You're no match for me![END]`

string_0CDBEF `[DEF]Pretty good. [PAU:14]Interesting.[FIN]If you still have any[N]bravado left,[N]follow me![FIN]Go into the[N]machine![N][PAU:14]I'll show you something.[END]`