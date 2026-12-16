---------------------------------------------

actor_09CD67 [
  actor < #00, #00, #68, #00, #00, {

  code_09CD6C:
    COP [gate_flag_expr] ( #$114D, #$8150 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$814E, &code_09CDA1 )
    COP [delay_frames] ( #$0050 )
    COP [camera_scroll] ( #00, #00, #EA, #01 )
    COP [delay_frames] ( #$00F0 )
    COP [show_dialog] ( &string_09CDD0 )
    COP [set_flag] ( #$814E )
    COP [request_map] ( #$01A7, #09, #01, #1A, #1C )
    COP [mark_resume]
    RTL 
} >
]

code_09CDA1 {
    COP [delay_frames] ( #$001E )
    COP [camera_scroll] ( #00, #00, #F0, #01 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_09CE0E )
    COP [camera_scroll] ( #01, #F4, #00, #01 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09CE4C )
    COP [delay_frames] ( #$003C )
    COP [request_map] ( #$015A, #09, #01, #07, #0C )
    COP [mark_resume]
    RTL 
}

string_09CDD0 `[DF2][TPL:D]Can you see? This is the[N]Fortress that will attack[N]Choco in the future.[END]`

string_09CE0E `[DF2][TPL:D]This Fortress has a[N]powerful reactor. It can[N]also be a barrier.[END]`

string_09CE4C `[DF2]This Fortress won't stop[N]with Choco, but will go on[N]until it conquers[N]every planet.[END]`