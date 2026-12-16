?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0CA0C4 [
  actor < #00, #00, #49, #00, #00, {

  code_0CA0C9:
    COP [gate_flag] ( #$8188 )
    COP [solid_on]
    COP [set_interact] ( &code_0CA0DE )

  code_0CA0D3:
    COP [wait_facing] ( &code_0CA0D3 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CA0D3
} >
]

code_0CA0DE {
    COP [branch_if_companions] ( #$0002, &code_0CA143 )
    COP [branch_if_flags] ( #$21B6, #$0001, &code_0CA139 )
    COP [branch_if_flag] ( #$81B6, &code_0CA13E )
    COP [branch_if_focus_id] ( #63, &code_0CA100 )
    COP [show_dialog] ( &string_0CA148 )
    COP [set_flag] ( #$81B5 )
    RTL 
}

code_0CA100 {
    COP [show_dialog] ( &string_0CA1EC )
    COP [release_id] ( #63 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0CA11F
    RTL 

  loc_0CA11F:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [add_gp] ( #$3000 )
    COP [set_flag] ( #$81B6 )
    COP [set_flag] ( #$8001 )
    COP [unmask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CA0D3 )
    RTL 
}

code_0CA139 {
    COP [show_dialog] ( &string_0CA296 )
    RTL 
}

code_0CA13E {
    COP [show_dialog] ( &string_0CA2BA )
    RTL 
}

code_0CA143 {
    COP [show_dialog] ( &string_0CA2FC )
    RTL 
}

string_0CA148 `[DEF]We eloped. Everything was[N]fine until we came to[N]live on this island. Now[N]she has a terrible fever.[FIN]On some island a[N][PAL:2]Fever Flower[PAL:0][N]grows, I've heard...[FIN]I can't leave her[N]side to go out and[N]look for it...[END]`

string_0CA1EC `[DEF][DLY:6]Oh... [DLY:0]Could that be the[N]Fever Flower?![N]Thank you. I'll have[N]her drink it![FIN] [NAM:0] handed over the[N][PAL:2] Red Flower[PAL:0]![FIN]We don't have very much[N]money, but I'll always[N]be grateful to you...[FIN] [NAM:0] received[PAL:2] 3000 GP[PAL:0]!`

string_0CA296 `[DEF]I will make medicine[N]from this flower![N]Thank you!![END]`

string_0CA2BA `[DEF]Thanks to you she's[N]recovered completely.[N]It's payment for being[N]bad to her parents...[END]`

string_0CA2FC `[DEF]A mouse... Here!?[END]`