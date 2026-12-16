?BANK 05

?INCLUDE 'actor_05955F'
?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_05CE3A [
  actor < #00, #00, #49, #00, #00, {

  code_05CE3F:
    COP [branch_if_flag] ( #$80CE, &code_05CE4D )
    COP [branch_if_flags] ( #$10C0, #$00C1, &code_05CE74 )
} >
]

code_05CE4D {
    COP [solid_on]
    COP [set_interact] ( &code_05D010 )

  code_05CE53:
    COP [wait_facing] ( &code_05CE53 )
    COP [branch_if_flags] ( #$1026, #$0021, &code_05CE6D )
    COP [wander_rect] ( #12, #1B, #13, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05CE53
}

code_05CE6D {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05CE53
}

code_05CE74 {
    COP [set_focus_bind] ( #$004A, #$0005 )
    COP [branch_if_flags] ( #$10C2, #$00C3, &code_05CFB0 )
    COP [branch_if_flags] ( #$1100, #$00C3, &code_05CF1B )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #08, #09, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [branch_if_flag] ( #$80C3, &code_05CEB9 )
    COP [show_dialog] ( &string_05D05F )
    COP [release_id] ( #60 )
    COP [release_id] ( #61 )
    COP [release_id] ( #62 )
    COP [set_flag] ( #$8100 )
    BRA code_05CEBD
}

code_05CEB9 {
    COP [show_dialog] ( &string_05D1DE )

  code_05CEBD:
    COP [mask_input] ( #$FFF0 )

  loc_05CEC1:
    COP [walk_to_x] ( #07, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CEC1

  loc_05CECE:
    COP [walk_to_y] ( #04, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CECE

  loc_05CEDB:
    COP [set_tile_at] ( #00, #$FD01 )
    COP [set_flag] ( #$00C3 )

  loc_05CEE4:
    COP [walk_to_y] ( #04, #11, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CEE4

  loc_05CEF1:
    COP [queue_sfx_3] ( #10 )
    COP [set_tile_at] ( #00, #$FCFF )
    COP [unmask_input] ( #$FFF0 )

  code_05CEFD:
    COP [walk_to_x] ( #06, #12, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05CEFD

  loc_05CF0A:
    COP [walk_to_y] ( #04, #11, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CF0A

  loc_05CF17:
    COP [set_flag] ( #$0005 )
}

code_05CF1B {
    COP [set_tile] ( #0B, #0B, #FC )

  loc_05CF20:
    COP [branch_if_flag] ( #$8005, &code_05CF2D )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA loc_05CF20
}

code_05CF2D {
    COP [solid_off]

  loc_05CF2F:
    COP [walk_to_y] ( #08, #01, #0E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CF2F

  loc_05CF3C:
    COP [walk_to_x] ( #0B, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CF3C

  loc_05CF49:
    COP [walk_to_y] ( #08, #01, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CF49

  loc_05CF56:
    COP [solid_off]
    LDA #$0800
    TRB $06
    COP [repeat_begin] ( #$0008 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [repeat_yield]
    LDA #$0800
    TSB $06
    COP [branch_if_focus_id] ( #4D, &code_05CF86 )
    COP [branch_if_focus_id] ( #4C, &code_05CF86 )
    COP [show_dialog] ( &string_05D11E )
    COP [unmask_input] ( #$FF50 )
    JMP $&code_05CEFD
}

code_05CF86 {
    COP [set_tile_at] ( #00, #$FDFF )
    COP [queue_sfx_3] ( #10 )

  loc_05CF8E:
    COP [walk_to_y] ( #05, #02, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05CF8E

  loc_05CF9B:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_05D164 )
    COP [set_flag] ( #$80C2 )
    COP [solid_off]
    COP [unmask_input] ( #$FF50 )
    BRA loc_05CFB5
}

code_05CFB0 {
    COP [teleport_xy_facing] ( #0B, #09, #02 )

  loc_05CFB5:
    COP [repeat_begin] ( #$0004 )
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [branch_if_focus_id] ( #4D, &code_05CFDA )
    COP [branch_if_focus_id] ( #4C, &code_05CFDA )
    COP [branch_if_near] ( #7F, #FB, #FF, #00, #01, &code_05D005 )
}

code_05CFDA {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0004 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [branch_if_focus_id] ( #4D, &code_05D001 )
    COP [branch_if_focus_id] ( #4C, &code_05D001 )
    COP [branch_if_near] ( #7F, #00, #FF, #05, #01, &code_05D005 )
}

code_05D001 {
    COP [repeat_yield]
    BRA loc_05CFB5
}

code_05D005 {
    COP [show_dialog] ( &string_05D1AA )
    COP [set_flag] ( #$00C2 )
    JMP $&code_05CEBD
}

code_05D010 {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [branch_if_flag] ( #$80CE, &code_05D029 )
    COP [branch_if_flags] ( #$10BC, #$00C0, &actor_05955F.code_0596C0 )
    COP [show_dialog] ( &string_05D02E )
    RTL 
}

code_05D029 {
    COP [show_dialog] ( &string_05D22B )
    RTL 
}

string_05D02E `[DEF]Hey! You! You can't come[N]in the police station[N]without permission![END]`

string_05D05F `[DEF]Taking the Mayor's things[N]was really stupid.[N][PAU:1E]Well,[PAU:1E] I'll return[N]these to him.[FIN] [NAM:0] has lost[N][PAL:2] Stone 1[PAL:0]![FIN] [NAM:0] has lost[N][PAL:2] Stone 2[PAL:0]![FIN] [NAM:0] has lost[N][PAL:2] Stone 3[PAL:0]![FIN]The Mayor will decide[N]what will happen to you.[N]Until then, stay there[N]and calm down![END]`

string_05D11E `[DEF]Hey! What's with all the[N]noise? If you don't[N]keep it down in there[N]I'll have to tie you up![END]`

string_05D164 `[DEF][DLY:9]...Not here...[DLY:1][N][PAU:28][DLY:0]What happened...[N]The Mayor will be mad.[N]He'll cut my pay.[END]`

string_05D1AA `[DEF]...[PAU:30]What![N]You're here?![N]Don't make any trouble!![N]And be quiet!![END]`

string_05D1DE `[DEF]...When did you[N]escape? If you escaped,[FIN]you'll get a stiffer[N]sentence.[N]Behave yourself![END]`

string_05D22B `[DEF]The Mayor told me[N]that you're innocent.[N]So my pay won't be cut.[N]That's good.[END]`