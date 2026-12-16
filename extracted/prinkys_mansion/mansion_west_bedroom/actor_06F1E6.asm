?BANK 06

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_038000'

!WOBJSEL                        2125
!WH0                            2126
!WH1                            2127
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132

---------------------------------------------

actor_06F1E6 [
  actor < #02, #00, #49, #00, #01, {

  code_06F1EB:
    COP [encounter_gate] ( #$0000, #$C06C, @code_06F258, @code_06F241 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [gate_flag] ( #$006B )
    COP [companion_sprite_reset]
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06F2AE )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06F335 )

  loc_06F213:
    COP [walk_to_y] ( #08, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06F213

  loc_06F220:
    COP [walk_to_x] ( #0B, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06F220

  loc_06F22D:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]

  loc_06F232:
    COP [show_dialog] ( &string_06F345 )
    COP [combat_result_poll] ( #08 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
} >
]

code_06F241 {
    COP [solid_on]
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on_at] ( #01, #FF )

  code_06F24B:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0E80, &code_06F24B )
    BRA loc_06F232
}

code_06F258 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #17, #05 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]

  loc_06F267:
    COP [show_dialog] ( &string_06F371 )
    COP [choice_menu] ( #$0202, &code_list_06F2A8 )

  loc_06F271:
    COP [unmask_input] ( #$FF50 )
    COP [solid_on]
    COP [set_interact] ( &code_06F297 )

  code_06F27B:
    COP [set_anim] ( #17 )
    COP [wait_anim_done]
    COP [branch_if_rel_xy_facing] ( #01, #00, #FF, &code_06F27B )

  loc_06F287:
    COP [walk_to_x] ( #1B, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06F287

  loc_06F294:
    COP [destroy_self]
    RTL 
}

code_06F297 {
    COP [show_dialog] ( &string_06F47C )
    RTL 
}

code_06F29C {
    COP [show_dialog] ( &string_06F3E6 )
    BRA loc_06F267

  code_06F2A2:
    COP [show_dialog] ( &string_06F44D )
    BRA loc_06F271
}

code_list_06F2A8 [
  &code_06F2A2   ;00
  &code_06F29C   ;01
  &code_06F2A2   ;02
]

string_06F2AE `[DEF][TPL:8]Ok, Gramps. Where did[N]the [PAL:2]Dog[PAL:0] go?[FIN][PAU:1E]Tell me right now[N]or you'll be sorry![FIN][TPL:8]You'll get in trouble...[N][PAU:3C][DLY:7]...............[N][PAU:1E].....[PAU:1E][DLY:0]That's crazy![NXT]`

string_06F335 `[DEF][N]Huh?[PAU:1E] Hey, you![END]`

string_06F345 `[DEF][TPL:8]Yeah, you![N][PAU:1E]I'll show you pain![N]This is going to hurt![END]`

string_06F371 `[DEF][TPL:8]I didn't recognize you![N]That was painful![N]It was a close call![FIN]I'll tell you anything[N]you want to know.[N] What's your objective?[N] I'll overlook this mistake`

string_06F3E6 `[CLR]I am the Hacker[N]Commander [PAL:2]Blackmore[PAL:0].[N]I ordered the[N][TPL:0] Stone to be found.[FIN]I don't know[N]what happens after that![END]`

string_06F44D `[CLR][TPL:8]Is that right!?[N]W...well,[N]please step over there.[END]`

string_06F47C `[DEF][TPL:8]Ah..ah.....[N]Don't go.[N]Please step over there.[END]`

code_06F4A1 {
    SEP #$20
    LDA $0599
    STA $22
    LDA #$A3
    STA $0882
    STA $0599
    LDA #$FF
    STA $COLDATA
    REP #$20
    LDA #$0002
    STA $087E
    LDA $0EEE
    STA $0880
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_06F506 )
    COP [branch_if_map] ( #$0048, &code_06F4F8 )
    COP [branch_if_focus_id] ( #51, &code_06F4EA )
    LDA #$0002
    STA $087E
    BRA code_06F4F8
}

code_06F4EA {
    LDA #$001E
    STA $087E
    BRA code_06F4F8

  loc_06F4F2:
    LDA #$0010
    STA $087E
}

code_06F4F8 {
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

code_06F506 {
    SEP #$20
    STZ $WOBJSEL
    LDA $0598
    STA $CGWSEL
    LDA $22
    STA $0599
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    LDA #$00
    STA $WH0
    LDA #$FF
    STA $WH1
    REP #$20
    COP [destroy_self]
    RTL 
}