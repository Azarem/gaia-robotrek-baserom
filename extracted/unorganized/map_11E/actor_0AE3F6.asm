---------------------------------------------

actor_0AE3F6 [
  actor < #01, #00, #49, #00, #00, {

  code_0AE3FB:
    COP [gate_flag] ( #$80EF )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0001 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0AE47B )
    COP [set_flag] ( #$8002 )
    COP [delay_frames] ( #$001E )
    COP [repeat_begin] ( #$0006 )
    COP [set_anim_spd_vy] ( #05, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AE48E )
    COP [set_flag] ( #$8003 )
    COP [show_dialog] ( &string_0AE5C9 )
    COP [set_flag] ( #$01CC )
    COP [set_flag] ( #$80EF )
    COP [set_flag] ( #$8382 )
    COP [queue_sfx_2] ( #0F )
    COP [set_flag] ( #$8004 )
    COP [spawn_effect] ( #02, #02, #0C, #0C, #40 )
    COP [delay_frames] ( #$0064 )
    COP [delay_frames] ( #$003C )
    LDA #$0002
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [request_map] ( #$0139, #09, #0B, #17, #24 )
    COP [mark_resume]
    RTL 
} >
]

string_0AE47B `[POS:4,16][BOX:C,1,0]So that's it...![END]`

string_0AE48E `[DEF][TPL:A]Rose! How could you[N]betray me this way?[FIN][TPL:B]I didn't mean to betray[N]you. You did it all[N]on your own.[FIN]Too late! They're coming[N]here to get the[N][TPL:0]![N]Too bad for you.[FIN][TPL:A]... Oh, no![N]If that happens...[FIN][TPL:A]Don't you know what this[N]is?[FIN]The Laser remote![N]It's targeted on this[N]planet of Quintenix![FIN]If I push this, Game Over![N]If they knew about me[N]they'd make me pay, so[N]I've got nothing to lose.[NXT]`

string_0AE5C9 `[DEF][TPL:B]This is crazy![N]Stop, Blackmore![FIN][TPL:A]Complain in the next[N]life! Ah ha ha! See ya![END]`