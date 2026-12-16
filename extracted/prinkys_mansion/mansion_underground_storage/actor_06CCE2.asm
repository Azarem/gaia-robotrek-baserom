---------------------------------------------

actor_06CCE2 [
  actor < #02, #00, #69, #00, #00, {

  code_06CCE7:
    COP [gate_flag] ( #$8070 )
    COP [set_flag] ( #$8000 )
    COP [wait_flag] ( #$0338 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06CD58 )
    COP [spawn_screen_effect] ( #08 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [solid_off]

  loc_06CD1B:
    COP [walk_to_x] ( #07, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06CD1B

  loc_06CD28:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06CD7B )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [set_flag] ( #$8070 )
    COP [set_flag] ( #$0323 )
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
} >
]

string_06CD58 `[DEF][PAL:3][DLY:1][N]Well, well.[N][PAU:3C][DLY:0]Hello [PAU:1E]there.[PAL:0][END]`

string_06CD7B `[DEF][PAL:3]Well... You have[N][PAU:28]something nice with you.[N]A bright, shiny stone.[N][PAU:1E]Like the one I have...[FIN]I want that one, too.[N][PAU:1E]There's a great[N]power in it.[END]`