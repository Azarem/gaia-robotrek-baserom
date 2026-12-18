?BANK 09

?INCLUDE 'actor_09AC21'

---------------------------------------------

actor_09AAB1 [
  actor < #01, #00, #49, #00, #00, {

  code_09AAB6:
    COP [gate_flag_expr] ( #$1094, #$80A8 )
    COP [branch_if_flag] ( #$80A7, &code_09AADE )
    COP [set_flag] ( #$837B )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &actor_09AC21.string_09B09F )
    COP [set_flag] ( #$80A7 )
    COP [unmask_input] ( #$FF50 )
} >
]

code_09AADE {
    COP [solid_on]
    COP [set_interact] ( &code_09AB9E )

  code_09AAE4:
    COP [wait_facing] ( &code_09AAE4 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_09AAE4

  code_09AAEF:
    COP [set_counter] ( #80, #$0001 )
    COP [branch_if_counter] ( #00, #$0006, &code_09AB2B )
    COP [branch_if_counter] ( #00, #$0004, &code_09AB11 )
    COP [branch_if_counter] ( #00, #$0003, &code_09AB0B )
    BRA code_09AB11
}

code_09AB0B {
    COP [set_flag] ( #$8001 )
    BRA code_09AB11
}

code_09AB11 {
    COP [branch_if_flags] ( #$1002, #$0004, &code_09AB24 )
    COP [wait_facing] ( &code_09AB11 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09AB11
}

code_09AB24 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09AB11
}

code_09AB2B {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_09AC00 )
    COP [solid_off]
    STZ $30

  loc_09AB3C:
    COP [walk_seeks] ( #02, #00, #0C, #03 )
    COP [wait_anim_done]
    BRA loc_09AB3C

  loc_09AB46:
    COP [walk_to_x] ( #0F, #03, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09AB46

  loc_09AB53:
    COP [walk_to_y] ( #0C, #03, #3D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09AB53

  loc_09AB60:
    COP [solid_off]
    COP [set_anim_spd_vy] ( #00, #10, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]

  loc_09AB6F:
    COP [walk_to_x] ( #0F, #03, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09AB6F

  loc_09AB7C:
    COP [walk_to_y] ( #0C, #03, #40 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09AB7C

  loc_09AB89:
    COP [set_flag] ( #$8006 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_09AB94 {
    COP [show_dialog] ( &string_09ABA7 )
    COP [set_resume] ( @code_09AAEF )
    RTL 
}

code_09AB9E {
    COP [show_dialog] ( &string_09ABC7 )
    COP [set_interact] ( &code_09AB94 )
    RTL 
}

string_09ABA7 `[DEF][TPL:4][DLY:1]Wait!! Shea![N]Don't come over here![DLY:0][END]`

string_09ABC7 `[DEF][TPL:4][DLY:9]...........[N][DLY:1]Wah-a-a-a-h![N]A  m - o - u - s - e!![DLY:0][END]`

string_09AC00 `[DEF][TPL:4]No...[PAU:28]oh, no...[N]I can't stand it!![END]`