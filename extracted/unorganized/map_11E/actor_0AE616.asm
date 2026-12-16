---------------------------------------------

actor_0AE616 [
  actor < #00, #00, #49, #00, #00, {

  code_0AE61B:
    COP [gate_flag] ( #$80EF )
    COP [solid_on]
    COP [set_interact] ( &code_0AE66F )

  code_0AE625:
    COP [branch_if_flag] ( #$8002, &code_0AE636 )
    COP [wait_facing] ( &code_0AE625 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0AE625
} >
]

code_0AE636 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0003 )
    COP [set_anim_spd] ( #04, #03 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )
    COP [delay_frames] ( #$0010 )
    COP [repeat_begin] ( #$0020 )
    COP [start_screen_effect] ( #00, #01, #04 )
    COP [start_screen_effect] ( #02, #02, #04 )
    COP [start_screen_effect] ( #01, #00, #04 )
    COP [start_screen_effect] ( #03, #03, #04 )
    COP [repeat_yield]
    COP [mark_resume]
    RTL 
}

code_0AE66F {
    COP [branch_if_companions] ( #$0002, &code_0AE687 )
    COP [show_dialog] ( &string_0AE68C )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8001 )
    COP [mask_input] ( #$FF50 )
    RTL 
}

code_0AE687 {
    COP [show_dialog] ( &string_0AE707 )
    RTL 
}

string_0AE68C `[DEF][TPL:B]Hey, kid, looks like you[N]won! I knew you would![N]Blackmore is all mouth![FIN][PAU:14]I will take these to the[N][PAL:2]Sky Fort[PAL:0].[N][PAU:14]He's gone, so you can[N]become Commander.[END]`

string_0AE707 `[DEF]It's a mouse![N]Get away![END]`