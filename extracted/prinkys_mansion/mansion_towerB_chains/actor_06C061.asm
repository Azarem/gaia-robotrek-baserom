---------------------------------------------

actor_06C061 [
  actor < #01, #00, #49, #00, #00, {

  code_06C066:
    COP [gate_flag_expr] ( #$117E, #$816B )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_06C0A1 )
    COP [set_flag] ( #$816B )
    COP [set_flag] ( #$8381 )
    LDA #$0001
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [request_map] ( #$001A, #04, #01, #17, #17 )
    COP [mark_resume]
    RTL 
} >
]

string_06C0A1 `[DF2][TPL:F][NAM:0]! I've been[N]looking for you. Thanks[N]to you my hip is fine.[FIN]You found the Tetron?[N][PAU:1E]...I had no chance to[N]help. But old guys[N]shouldn't intrude.[FIN]Going back to Rococo?[N]I have to talk to[N]you about something.[END]`