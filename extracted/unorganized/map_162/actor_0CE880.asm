?BANK 0C

?INCLUDE 'actor_0CECF0'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0CE880 [
  actor < #00, #00, #68, #00, #00, {

  code_0CE885:
    COP [encounter_gate] ( #$0000, #$0000, $000000, @code_0CE8C7 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [mark_resume]
    COP [branch_if_y_facing] ( #05, #01, &code_0CE89F )
    RTL 
} >
]

code_0CE89F {
    COP [mask_input] ( #$FF50 )
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0CE925 )
    COP [delay_frames] ( #$0050 )
    COP [gosub] ( &actor_0CECF0.code_0CED81 )
    COP [queue_map_alt] ( #$0163, #09, #01, #10, #06 )
    COP [mark_resume]
    RTL 
}

code_0CE8C7 {
    LDA #$2000
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CE8DF )
    COP [gosub] ( &actor_0CECF0.code_0CED81 )
    COP [mark_resume]
    RTL 
}

string_0CE8DF `[DEF]You plan to escape?[N][PAU:14]In vain, [PAU:14]This space is[N]like your will.[N][PAU:14]You can't escape it.[END]`

string_0CE925 `[DEF][DLY:5]In the flow of time[N]humans just exist.[N][PAU:1E]Like the things they make,[FIN][PAU:3C]they too will fade [N][PAU:1E]and be forgotten.[FIN]I thought inventions[N]would exceed human power.[N][PAU:78][TPL:0] gave me[N]the opportunity.[FIN]So I got the power to[N]control time.[N][PAU:1E]Now I'll control the[N]fate of humans.[FIN]It's easy to erase you[N]with my own hand...[N][PAU:1E]This is a sign to Rask,[N]maker of the Tetron![END]`