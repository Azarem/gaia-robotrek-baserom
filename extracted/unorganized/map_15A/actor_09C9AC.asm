---------------------------------------------

actor_09C9AC [
  actor < #00, #00, #49, #00, #00, {

  code_09C9B1:
    COP [branch_if_flag] ( #$814D, &code_09CA64 )
    COP [gate_flag] ( #$8108 )
    COP [teleport_xy_facing] ( #06, #06, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_09CABB )

  code_09C9C6:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8108, &code_09CA1E )
    COP [branch_if_flags] ( #$1001, #$0002, &code_09C9E1 )
    COP [wait_facing] ( &code_09C9C6 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09C9C6
} >
]

code_09C9E1 {
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_2] ( #0C )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0020 )
    COP [repeat_yield]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09CB12 )
    COP [set_flag] ( #$8002 )
    COP [branch_if_flag] ( #$8127, &code_09CA14 )
    COP [show_dialog] ( &string_09CB59 )
    COP [unmask_input] ( #$FF50 )
    BRA code_09C9C6
}

code_09CA14 {
    COP [show_dialog] ( &string_09CBB1 )
    COP [unmask_input] ( #$FF50 )
    BRA code_09C9C6
}

code_09CA1E {
    COP [walk_to_x] ( #07, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09CA1E

  loc_09CA2B:
    COP [walk_to_y] ( #04, #01, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09CA2B

  loc_09CA38:
    COP [start_screen_effect] ( #02, #02, #02 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09CBF8 )
    COP [solid_off]
    COP [queue_sfx_2] ( #0C )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_09CA64 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$814E, &code_09CA9A )
    COP [set_flag] ( #$8321 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$00A0 )
    COP [show_dialog] ( &string_09CCA9 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_09CCE1 )
    COP [set_flag] ( #$8151 )
    COP [request_map] ( #$017B, #09, #01, #0A, #1A )
    COP [mark_resume]
    RTL 
}

code_09CA9A {
    COP [branch_if_flag] ( #$8001, &code_09CAA7 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_09CA9A
}

code_09CAA7 {
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09CAA7

  loc_09CAB4:
    COP [set_flag] ( #$814F )
    COP [destroy_self]
    RTL 
}

code_09CABB {
    COP [show_dialog] ( &string_09CAC0 )
    RTL 
}

string_09CAC0 `[DEF][TPL:C]Rask built me,[N][PAU:1E]so I know[N]him well.[FIN]You're not Rask[N]...But[N][PAU:28]your personality is[N]like his...[END]`

string_09CB12 `[DEF][TPL:C]You're wrong, Cookie.[FIN][PAU:1E]This isn't Rask. The genes[N]are similar, but it's a[N]different person.[NXT]`

string_09CB59 `[DEF][TPL:12]......[PAU:3C]What!? But the people[N][PAU:1E]of this planet can't find[N]this ship.[FIN]The culture level is[N]different![END]`

string_09CBB1 `[TPL:12]......[PAU:3C]What did you say!?[N][PAU:1E]I thought you were[N]Rask. I can't believe[N]I made that mistake.[END]`

string_09CBF8 `[DEF][TPL:C]I can't stand following[N]humans like you,[N]but I must follow orders.[FIN]I don't want to be found[N]out, so I[N][PAL:2]hide my form[PAL:0].[N]I'll follow you.[FIN]I'm warning you...[N]Take me to Rask[N]right away...[N][PAU:1E]Remember that.[END]`

string_09CCA9 `[DF2][TPL:C]Gateau, what are[N]you thinking!?[FIN]This Tetron tells[N]you what to do?[NXT]`

string_09CCE1 `[DF2][TPL:D]Do you want to know?[N]I'll tell you.[N]Look at this Tetron.[END]`