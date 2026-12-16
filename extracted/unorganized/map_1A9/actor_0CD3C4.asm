?BANK 0C

?INCLUDE 'actor_0CC4DD'

---------------------------------------------

actor_0CD3C4 [
  actor < #03, #00, #49, #00, #00, {

  code_0CD3C9:
    COP [gate_flag] ( #$8160 )
    COP [mark_resume]
    COP [branch_if_x_facing] ( #21, #FF, &code_0CD3D6 )
    RTL 
} >
]

code_0CD3D6 {
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [camera_scroll] ( #00, #FE, #00, #01 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CD465 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0CD498 )
    COP [set_flag] ( #$8001 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0CD4E0 )
    COP [set_flag] ( #$8002 )

  loc_0CD402:
    COP [walk_to_x] ( #07, #11, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD402

  loc_0CD40F:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CD660 )
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd] ( #03, #1E )
    COP [wait_anim_frames]
    COP [spawn_effect] ( #1E, #36, #20, #39, #06 )
    COP [delay_frames] ( #$0040 )
    COP [spawn_render_child] ( @actor_0CC4DD.code_0CC559 )
    STZ $30
    COP [redraw_tile_rows] ( #50, #04, #05, #30, #1D, #35 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0CD620 )
    COP [camera_return] ( #01 )

  loc_0CD447:
    COP [walk_to_x] ( #0B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD447

  loc_0CD454:
    COP [solid_off]
    COP [set_flag] ( #$8160 )
    COP [set_flag] ( #$8387 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CD465 `[DEF][TPL:D]Oh, nobody![N][PAU:1E]How come nobody can[N]finish off this kid!?[END]`

string_0CD498 `[DEF][PAL:2]He's not a normal kid.[N]You know, don't you?[N][PAU:1E]He has [PAU:1E]Rask's[N]blood in his veins.[PAL:0][END]`

string_0CD4E0 `[DEF][TPL:D]...Napoleon?[N][PAU:1E]Why are you here?[FIN]Hey, it's OK.[N][PAU:1E]You can't oppose me,[N]your designer.[FIN]I order you to do it![N][PAU:28]...What happened?[N][PAU:1E]Do it now!![FIN][TPL:C]Gateau...[PAU:1E]No, Gateau![N]I'm not who I was before![FIN]Choco's scientists rebuilt[N]me... Now I can ignore[N]your orders![FIN]This Fortress will be[N]destroyed. Give up![N][PAU:14]What else is there to do?[FIN][TPL:D]This is just one of my[N][PAU:14]plans. You'll will soon[N]see my real plan![END]`

string_0CD620 `[DEF][TPL:D]I'm leaving you here for[N][PAU:1E]now. Soon you'll be[N]finished by my hand![END]`

string_0CD660 `[DEF][TPL:C]Wait![N][PAU:1E]Are you escaping!?[END]`