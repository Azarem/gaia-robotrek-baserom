---------------------------------------------

actor_07886C [
  actor < #00, #00, #69, #00, #02, {

  code_078871:
    COP [gate_flag] ( #$816D )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #27, #06, #FF, &code_07887F )
    RTL 
} >
]

code_07887F {
    COP [mask_input] ( #$FF50 )
    COP [play_music_fade] ( #0C )
    COP [delay_frames] ( #$003C )
    COP [spawn_screen_effect] ( #08 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [delay_frames] ( #$0050 )
    COP [show_dialog] ( &string_0788D4 )
    COP [delay_frames] ( #$003C )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [set_flag] ( #$816D )
    COP [set_flag] ( #$0323 )
    COP [set_flag] ( #$83C4 )
    COP [set_flag] ( #$83C5 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0788D4 `[DEF]Welcome, descendants.[N][PAU:14]My name is Rask.[N][PAU:14]I wish to give[N]you a message.[FIN]On Quintenix, a[N][TPL:0] stone is divided[N]into 3 pieces.[FIN]It has mysterious powers.[FIN]Some day, evil men will[N]try to get them.[N]Collect the [TPL:0][N]before that happens.[FIN]I've only found one[N]of them...[N]I asked [PAL:2]Count Prinky[N][PAL:0]to keep it.[FIN]I don't know if the[N]Count's house will still[N]be there, but find out.[FIN]The Count's house is[N]→ from here in the [N][PAL:2]Forest of Illusion[PAL:0].[END]`