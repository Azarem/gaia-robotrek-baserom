?BANK 0C

---------------------------------------------

actor_0CE6D7 [
  actor < #00, #00, #49, #00, #00, {

  code_0CE6DC:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8003, &code_0CE6E5 )
    RTL 
} >
]

code_0CE6E5 {
    COP [show_dialog] ( &string_0CE76E )
    COP [set_flag] ( #$8004 )
    COP [show_dialog] ( &string_0CE7E8 )
    COP [set_flag] ( #$8005 )

  code_0CE6F5:
    COP [delay_frames] ( #$003C )
    COP [repeat_begin] ( #$0040 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CE712 `[DEF][TPL:11]Gateau... [N]I thought I'd[N]pass this Tetron on...[NXT]`

string_0CE73C `[DEF]Why do you want to[N]see the future...[N]This invention is[N]not good for people...[END]`

string_0CE76E `[DEF][TPL:D]You're not greedy, Rask.[N]Why don't you use it??[FIN]If you know the future[N]you can be a hero.[FIN]If you throw the Tetron[N]away I can use it.[N][PAU:3C]What do you think, [PAU:1E]Rask.[NXT]`

string_0CE7E8 `[DEF][TPL:11]Gateau...[PAU:3C]What are you[N]thinking...[END]`