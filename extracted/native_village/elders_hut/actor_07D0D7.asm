?INCLUDE 'actor_07DD6B'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07D0D7 [
  actor < #01, #00, #49, #00, #00, {

  code_07D0DC:
    COP [branch_if_flag] ( #$008D, &code_07D0F1 )
    COP [branch_if_flag] ( #$8095, &code_07D1B3 )
    COP [branch_if_flag] ( #$80B0, &code_07D140 )
    COP [destroy_self]
    RTL 
} >
]

code_07D0F1 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_07D1E2 )
    COP [set_flag] ( #$800A )
    COP [show_dialog] ( &string_07D238 )
    COP [show_dialog] ( &string_07D298 )
    COP [set_anim_spd_vy] ( #04, #07, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07D2F1 )
    COP [start_screen_effect_vx] ( #01, #01, #10, #01 )
    COP [wait_screen_effect]
    COP [set_anim_spd_vy] ( #04, #02, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$808D )
    COP [set_flag] ( #$8009 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_07D140 {
    COP [teleport_xy_facing] ( #07, #08, #01 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07D31B )
    COP [set_flag] ( #$800A )
    COP [show_dialog] ( &string_07D3B3 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$800B )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07D47C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vy] ( #04, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07D4AC )
    COP [spawn_render_child] ( @chunk_048000.code_04BEF9 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [set_flag] ( #$8095 )
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEF9, #$0068, #$0070 )
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEF9, #$0088, #$0070 )
    COP [set_flag] ( #$800C )
    COP [unmask_input] ( #$FF50 )
}

code_07D1B3 {
    COP [set_interact] ( &code_07D1CE )
    COP [solid_on]

  code_07D1B9:
    COP [wait_facing_anim] ( #0C, &code_07D1B9 )
    COP [wander_rect_anim] ( #10, #0C, #01, #0A, #01, #0A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07D1B9
}

code_07D1CE {
    COP [branch_if_focus_id] ( #56, &code_07D1DD )
    COP [branch_if_focus_id] ( #4D, &code_07D1DD )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07D1DD {
    COP [show_dialog] ( &string_07D520 )
    RTL 
}

string_07D1E2 `[DF2][PAL:2]Shaman:[N][PAL:0]Elder! The Deity wants the[N]treasure back, or the[N]Volcano will blow![FIN]I'm taking it back![NXT]`

string_07D238 `[DF2][PAL:2]Elder:[N][PAL:0]The Deity is good! He[N]wouldn't do that! It's my[N]job to guard the treasure.[FIN]I can't hand it over![NXT]`

string_07D298 `[DF2][PAL:2]Shaman:[N][PAL:0]You're stubborn![FIN]Something bad will happen![N]You'd better change[N]your mind! I'll be back!![END]`

string_07D2F1 `[DFT]You're defying the Shaman![N]You are impudent![N]Get out![END]`

string_07D31B `[DF2][PAL:2]Shaman:[N][PAL:0]He doesn't listen to the[N]Deity, so the Deity[N]talks to me![FIN]That's why I turned the[N]villagers into mice! You'd[N]better listen! Tell me[N]where the treasure is![END]`

string_07D3B3 `[DF2][PAL:2]Elder:[N][PAL:0]The Deity wouldn't do[N]that. It's my job to guard[N]the treasure.[FIN]I can't hand it over.[FIN][PAL:2]Shaman:[N][PAL:0]You're stubborn, as usual![N]It's the Deity's magic![FIN]Anyone who doesn't listen[N]to the Deity is turned[N]into a mouse! Watch![END]`

string_07D47C `[DF2]That's how everyone[N]became mice.[N]And now you![N]......Huh?[END]`

string_07D4AC `[DFT]You're intruding again![N]The Shaman is angry. He'll[N]turn you into a Mouse![N]It's the Deity's curse![FIN][DLY:9].........[N][PAU:1E][N][DLY:1]???????????[DLY:0][END]`

string_07D520 `[DEF]Why have I become a[N]Mouse!? Change me back![N]Change me back! The[N]Deity's curse on you![END]`