---------------------------------------------

actor_08A470 [
  actor < #00, #00, #49, #00, #00, {

  code_08A475:
    COP [gate_flag_expr] ( #$1138, #$814C )
    COP [branch_if_flag] ( #$814B, &code_08A4D6 )
    COP [gate_flag] ( #$8142 )

  loc_08A485:
    COP [branch_if_flag] ( #$8002, &code_08A4B5 )
    COP [branch_if_flags] ( #$1139, #$0001, &code_08A49A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_08A485
} >
]

code_08A49A {
    COP [mask_input] ( #$FF50 )

  loc_08A49E:
    COP [walk_to_y] ( #08, #01, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A49E

  loc_08A4AB:
    COP [show_dialog] ( &string_08A51E )
    COP [set_flag] ( #$8001 )
    BRA loc_08A485
}

code_08A4B5 {
    COP [branch_if_flag] ( #$8003, &code_08A4C2 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08A4B5
}

code_08A4C2 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08A554 )
    COP [request_map] ( #$016D, #04, #00, #17, #08 )
    COP [mark_resume]
    RTL 
}

code_08A4D6 {
    COP [mask_input] ( #$FF50 )

  loc_08A4DA:
    COP [walk_to_y] ( #08, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A4DA

  loc_08A4E7:
    COP [solid_off]
    STZ $30

  loc_08A4EB:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_08A4EB

  loc_08A4F5:
    COP [walk_to_y] ( #08, #01, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A4F5

  loc_08A502:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_08A574 )
    COP [set_flag] ( #$814C )
    COP [request_map] ( #$016E, #04, #01, #08, #2A )
    COP [mark_resume]
    RTL 
}

string_08A51E `[DF2][TPL:15]Did I hear right?[N]What's Gateau going to do?[N]If the Princess...[END]`

string_08A554 `[DF2][TPL:15][NAM:0], [N]join the meeting.[N]Please help us.[END]`

string_08A574 `[DEF][TPL:15]Princess! [NAM:0]![N]You're safe![N]I'm so glad![FIN]Thank you so much,[N][NAM:0]![N]Choco is grateful[N]to you![FIN]It's not just[N]because of Tira.[N]Because of your [PAL:2]Scrap[PAL:0][N]we got some information.[FIN]I know you're tired, but[N]the Chief has news.[N]Please stop by.[END]`