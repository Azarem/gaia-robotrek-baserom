---------------------------------------------

actor_0CE30C [
  actor < #00, #00, #49, #00, #00, {

  code_0CE311:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #30, #01, &code_0CE31A )
    RTL 
} >
]

code_0CE31A {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0CE365 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0CE394 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CE3C3 )
    COP [set_flag] ( #$0001 )
    COP [show_dialog] ( &string_0CE44C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CE48D )
    COP [set_flag] ( #$8002 )
    COP [delay_frames] ( #$003C )
    COP [repeat_begin] ( #$0020 )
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

string_0CE365 `[DEF][TPL:2]Look at me.[N]He's smiling. He[N]understands me...[NXT]`

string_0CE394 `[DEF][PAL:3]Mother:[N][PAL:0]Dear ...[N][PAU:1E]He can't see anything[N]yet...[NXT]`

string_0CE3C3 `[DEF][TPL:2]...[PAU:1E]Right...[N][PAU:3C]But I have to name[N]this child.[FIN][PAL:3]Mother:[N][PAL:0]What are you talking[N]about...[N]I know what you think.[FIN][TPL:2]...[PAU:1E]You're right...[N][PAU:1E][PAL:2][NAM:0][PAL:0][PAU:1E]... [N]How's that?[NXT]`

string_0CE44C `[DEF][PAL:3]Mother:[N][PAL:0][NAM:0]...[PAU:1E]a good name.[FIN]Good... [NAM:0][N]a present[N]from your father...[NXT]`

string_0CE48D `[TPL:2][NAM:0][PAU:14], be healthy.[N]We'll always watch[N]over you.[END]`