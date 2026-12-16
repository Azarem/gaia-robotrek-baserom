---------------------------------------------

actor_09E10B [
  actor < #00, #00, #49, #00, #00, {

  code_09E110:
    COP [gate_flag] ( #$8358 )
    COP [branch_if_flags] ( #$1113, #$0358, &code_09E26A )
    COP [gate_map] ( #$0154 )
    COP [gate_map] ( #$0156 )
    COP [spawn_screen_effect] ( #32 )
    COP [set_interact] ( &code_09E273 )
    COP [solid_on]

  code_09E12D:
    COP [mark_resume]
    COP [branch_if_flags] ( #$1001, #$0113, &code_09E142 )
    COP [wait_facing] ( &code_09E12D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09E12D
} >
]

code_09E142 {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd] ( #03, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #40 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_09E4B0 )
    LDA $0006, X
    ORA #$0100
    STA $0006, X
    COP [set_flag] ( #$8113 )
    COP [unmask_input] ( #$FF50 )

  code_09E197:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_09E19B:
    COP [mark_resume]
    COP [follower_step] ( #0F, #$000B )
    COP [wait_anim_frames]
    BRA loc_09E19B

  loc_09E1A6:
    LDY $E2, X
    NOP 
    NOP 
    COP [solid_on]
    COP [set_interact] ( &code_09E2B4 )
    COP [solid_on]

  code_09E1B2:
    COP [mark_resume]
    COP [branch_if_map] ( #$0156, &code_09E1C3 )
    COP [branch_if_in_rect] ( #7F, #$1600, #$1806, &code_09E1D7 )
}

code_09E1C3 {
    COP [branch_if_in_rect] ( #7F, #$1A26, #$1C28, &code_09E1FD )
    COP [wait_facing] ( &code_09E1B2 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_09E1B2
}

code_09E1D7 {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]

  loc_09E1DD:
    COP [walk_to_y] ( #04, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E1DD

  loc_09E1EA:
    COP [walk_to_x] ( #07, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E1EA

  loc_09E1F7:
    COP [set_flag] ( #$8355 )
    BRA loc_09E221
}

code_09E1FD {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]

  loc_09E203:
    COP [walk_to_y] ( #04, #01, #1D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E203

  loc_09E210:
    COP [walk_to_x] ( #07, #01, #24 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E210

  loc_09E21D:
    COP [set_flag] ( #$8357 )

  loc_09E221:
    COP [solid_off]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    LDA #$0010
    STA $30
    COP [camera_y_shake]
    COP [set_anim_spd_vy] ( #01, #10, #01 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_tile_at] ( #00, #$FBFF )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$000B )
    COP [set_interact] ( &code_09E2B9 )
    COP [solid_on]

  code_09E25D:
    COP [mark_resume]
    COP [wait_facing] ( &code_09E25D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09E25D
}

code_09E26A {
    COP [spawn_screen_effect] ( #32 )
    COP [snap_to_player_if_flag] ( #$0113, &code_09E197 )
}

code_09E273 {
    COP [branch_if_companions] ( #$0002, &code_09E2C3 )
    COP [branch_if_flag] ( #$811C, &code_09E288 )
    COP [show_dialog] ( &string_09E2C8 )
    COP [set_flag] ( #$811C )
    RTL 
}

code_09E288 {
    COP [show_dialog] ( &string_09E339 )
    COP [choice_menu] ( #$0202, &code_list_09E293 )
    RTL 
}

code_list_09E293 [
  &code_09E2A3   ;00
  &code_09E299   ;01
  &code_09E2A3   ;02
]

code_09E299 {
    COP [branch_if_focus_id] ( #77, &code_09E2A8 )
    COP [show_dialog] ( &string_09E3A7 )
    RTL 
}

code_09E2A3 {
    COP [show_dialog] ( &string_09E47D )
    RTL 
}

code_09E2A8 {
    COP [show_dialog] ( &string_09E3DB )
    COP [release_id] ( #77 )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_09E2B4 {
    COP [show_dialog] ( &string_09E55F )
    RTL 
}

code_09E2B9 {
    COP [show_dialog] ( &string_09E556 )
    COP [set_resume] ( @code_09E197 )
    RTL 
}

code_09E2C3 {
    COP [show_dialog] ( &string_09E595 )
    RTL 
}

string_09E2C8 `[DEF][TPL:C]I was surprised![N][PAU:1E]I didn't know people from[N]here could make Robots.[FIN]I came here with Gateau, [N]but we got separated.[N][PAU:1E]I can't believe what[N]what he did...[END]`

string_09E339 `[DEF][TPL:C]Don't worry about me.[N]If you don't recover, and[N]can't move, you're junk.[FIN]My master betrayed me,[N]and I lost my energy.[N] I'll fix you.[N] That's too bad.`

string_09E3A7 `[CLR][TPL:C]You?? You can't![N]Without [PAL:2]Spare parts[N][PAL:0]I can't be fixed![END]`

string_09E3DB `[CLR][TPL:C]Are those spare parts?[N][PAU:1E]Well...[PAU:1E]I forgot. There's[N]something I must do.[FIN]If I don't give[N]back the [TPL:0].[N]I couldn't face Rask.[N][PAU:1E]I owe you a debt.[FIN] [NAM:0][N] used the [PAL:2]Repair[N][PAL:0] on[PAL:2] Napoleon![PAL:0][END]`

string_09E47D `[CLR][TPL:C]I don't want sympathy![N]I don't want to show[N]anyone where I stopped![END]`

string_09E4B0 `[DEF][TPL:C]...It's working well.[FIN][NAM:0],[N]thank you for your[N]help.[FIN]You don't have any[N]lights in this dark place?[N]What?[PAU:1E] You dropped it??[FIN]What did you drop?[N]I will walk with you.[N]If I can light the way[N]it'll be easy.[END]`

string_09E556 `[DEF][TPL:C]Let's go![END]`

string_09E55F `[DEF][TPL:C]Why are you worried?[N]I may look like this, but[N]I'm OK. Follow me[END]`

string_09E595 `[DEF][NAM:0] right?[N]You're so easy-going.[END]`