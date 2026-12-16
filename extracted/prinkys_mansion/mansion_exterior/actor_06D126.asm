---------------------------------------------

actor_06D126 [
  actor < #00, #00, #69, #00, #00, {

  code_06D12B:
    COP [gate_flag_expr] ( #$106D, #$8180 )
    COP [set_flag] ( #$8321 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [show_dialog] ( &string_06D206 )
    COP [delay_frames] ( #$0078 )
    COP [gosub] ( &code_06D1D4 )
    COP [teleport_xy_facing] ( #0E, #18, #00 )
    COP [gosub] ( &code_06D1ED )
    COP [camera_scroll] ( #00, #F9, #00, #01 )
    COP [camera_scroll] ( #01, #00, #F2, #01 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06D2D6 )
    COP [delay_frames] ( #$0078 )
    COP [gosub] ( &code_06D1D4 )
    COP [teleport_xy_facing] ( #12, #10, #00 )
    COP [gosub] ( &code_06D1ED )
    COP [camera_scroll] ( #01, #02, #00, #01 )
    COP [camera_scroll] ( #01, #00, #F9, #01 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06D343 )
    COP [delay_frames] ( #$0078 )
    COP [gosub] ( &code_06D1D4 )
    COP [teleport_xy_facing] ( #12, #05, #00 )
    COP [gosub] ( &code_06D1ED )
    COP [camera_scroll] ( #01, #00, #F6, #01 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06D3E9 )
    COP [delay_frames] ( #$0078 )
    COP [request_map] ( #$004E, #06, #01, #2A, #24 )
    COP [mark_resume]
    RTL 
} >
]

code_06D1D4 {
    COP [repeat_begin] ( #$0008 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06
    COP [return]
}

code_06D1ED {
    COP [repeat_begin] ( #$0008 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [return]
}

string_06D206 `[DF2]Welcome to my hall.[N][PAU:1E]I am the master here.[N][PAL:2]John Paul Belmont[N]Prinky, Count[PAL:0] is my name.[FIN]I wrote this as a[N]guide to people who[N]visit this hall.[FIN]Long ago,[N][PAL:2]100 years to be exact[PAL:0][FIN]Igor planned and built[N]the Main Hall and the[N]West Hall.[END]`

string_06D2D6 `[DF2]There's no water in this[N]well, but there's an[N]underground passage[N]there.[FIN]It's connected[N]to this hall.[N][PAU:1E]See, [PAU:1E]this [PAU:1E]is my hobby.[END]`

string_06D343 `[DF2]You can go from inside[N]the West Hall to the Main[N]Hall. You can also get[N]there from this entrance.[FIN]In the West Hall[N]a [PAL:2]Library[PAL:0] is kept.[FIN]I'm writing my[N]autobiography. Some of[N]it is stored there.[END]`

string_06D3E9 `[DF2]This is the Clock Tower.[N][PAU:3C][PAL:2]Rask[PAL:0], a young man,[N]designed and built it.[FIN]Sir, [PAU:28]if you want to look[N]around the house, I'll[N]make a path for you.[N][PAU:3C]Well,[PAU:1E] stop reading now.[END]`