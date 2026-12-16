---------------------------------------------

actor_08BB15 [
  actor < #00, #00, #49, #00, #00, {

  code_08BB1A:
    COP [gate_flag] ( #$8150 )
    COP [gate_flag_expr] ( #$1138, #$014C )
    COP [solid_on]
    COP [branch_if_flag] ( #$814C, &code_08BBD3 )
    COP [branch_if_flag] ( #$8134, &code_08BB87 )
    COP [set_interact] ( &code_08BC37 )

  code_08BB36:
    COP [branch_if_flag] ( #$8134, &code_08BB47 )
    COP [wait_facing] ( &code_08BB36 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08BB36
} >
]

code_08BB47 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8002 )
    COP [solid_off]
    STZ $30

  loc_08BB53:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_08BB53

  loc_08BB5D:
    COP [walk_to_y] ( #08, #01, #2D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BB5D

  loc_08BB6A:
    COP [walk_to_x] ( #0B, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BB6A

  loc_08BB77:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BB77

  loc_08BB84:
    COP [destroy_self]
    RTL 
}

code_08BB87 {
    COP [teleport_xy_facing] ( #08, #2F, #01 )

  loc_08BB8C:
    COP [branch_if_flag] ( #$8137, &code_08BB99 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_08BB8C
}

code_08BB99 {
    COP [mask_input] ( #$FF50 )

  loc_08BB9D:
    COP [walk_to_y] ( #08, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BB9D

  loc_08BBAA:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08BE5A )
    COP [set_flag] ( #$8005 )
    COP [show_dialog] ( &string_08BE9C )
    COP [set_flag] ( #$8138 )

  loc_08BBBF:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BBBF

  loc_08BBCC:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_08BBD3 {
    COP [teleport_xy_facing] ( #08, #2A, #00 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$814F, &code_08BC01 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_08BF0A )
    COP [set_flag] ( #$814D )
    COP [set_flag] ( #$81F7 )
    COP [request_map] ( #$015A, #01, #01, #07, #0C )
    COP [mark_resume]
    RTL 
}

code_08BC01 {
    COP [set_flag] ( #$0321 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_08BF65 )
    COP [solid_off]
    STZ $30

  loc_08BC11:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_08BC11

  loc_08BC1B:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08BC1B

  loc_08BC28:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$01F7 )
    COP [set_flag] ( #$8150 )
    COP [destroy_self]
    RTL 
}

code_08BC37 {
    COP [release_id] ( #60 )
    COP [release_id] ( #61 )
    COP [release_id] ( #62 )
    COP [show_dialog] ( &string_08BC68 )
    COP [choice_menu] ( #$0202, &code_list_08BC4B )
    RTL 
}

code_list_08BC4B [
  &code_08BC5D   ;00
  &code_08BC51   ;01
  &code_08BC5D   ;02
]

code_08BC51 {
    COP [show_dialog] ( &string_08BDAA )
    COP [release_id] ( #66 )
    COP [set_flag] ( #$8134 )
    RTL 
}

code_08BC5D {
    COP [show_dialog] ( &string_08BE20 )
    COP [choice_menu] ( #$0202, &code_list_08BC4B )
    RTL 
}

string_08BC68 `[DEF][NAM:0], [PAU:1E]I'll take the [N][TPL:0] if [N]that's OK with you.[FIN]The [TPL:0][N]shows the flow of time,[N]I've heard.[FIN]The [TPL:0] will[N]show the Fortress's weak[N]points, so we can develop[N]weapons to defeat it.[FIN][N] [NAM:0] handed over[N][PAL:2] Stone 1[PAL:0]![FIN][N] [NAM:0]handed over[N][PAL:2] Stone 2[PAL:0]![FIN][N] [NAM:0] handed over[N][PAL:2] Stone 3[PAL:0]![FIN]You have[N][PAU:1E]something unusual.[N][PAL:2]Scrap A [PAL:0]is a [TPL:1A] part.[FIN]I'm studying robots.[N]Let me see it.[N] For a moment.[N] ...No.`

string_08BDAA `[CLR]Really? [PAU:1E]Thank you.[N]I'm looking for ideas[N]for inventions.[FIN] [NAM:0] loaned him [N][PAL:2] Scrap A[PAL:0].[FIN]Let me borrow it.[N]I'm from the Lab.[N]I'd like to observe it.[END]`

string_08BE20 `[CLR]When you say that, I[N]want to see it more![N] For a minute.[N] No way!.`

string_08BE5A `[DFT][TPL:19]This is terrible! The[N]Tetron, [PAU:1E]Tira, [N][PAU:1E]Gateau... [PAU:1E]All missing![NXT]`

string_08BE9C `[DFT][TPL:15]What??[N]Explain it to me.[FIN][TPL:19]I was away from my[N]desk for a moment, and[N]he got out of the Lab![FIN][TPL:15]Don't just stand there![N]Look for them![END]`

string_08BF0A `[DFT][TPL:19]Thanks for your help.[N][PAU:1E]I kept the [PAL:2][TPL:1A] Scrap[PAL:0].[FIN]There was something left[N]in the memory.[N][PAU:1E]I shot some film.[N]Take a look.[END]`

string_08BF65 `[DEF][TPL:19]This film was shot in the[N]Fortress's [PAL:2]Engine Room[PAL:0], [N]its nerve center.[FIN]Based on this, we started[N]a secret weapon to[N]destroy the Engine Room.[FIN]When it's done we can stop[N]the Fortress.[N]This, [NAM:0], is all[N]thanks to you.[FIN]I'm going back to the Lab[N]to work on the secret[N]weapon. See ya...[END]`