?BANK 0A

---------------------------------------------

actor_0A9CC8 [
  actor < #01, #00, #49, #00, #00, {

  code_0A9CCD:
    COP [branch_if_flag] ( #$0104, &code_0A9D2D )
    COP [gate_flag_expr] ( #$1108, #$8109 )
    COP [teleport_xy_facing] ( #07, #0F, #01 )

  code_0A9CDE:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0001, &code_0A9CDE )

  loc_0A9CE9:
    COP [walk_to_y] ( #09, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9CE9

  loc_0A9CF6:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0A9E53 )
    COP [set_flag] ( #$8002 )

  loc_0A9D03:
    COP [branch_if_flag] ( #$8109, &code_0A9D10 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_0A9D03
} >
]

code_0A9D10 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0A9EA4 )

  loc_0A9D19:
    COP [walk_to_y] ( #08, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9D19

  loc_0A9D26:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0A9D2D {
    COP [solid_on]
    COP [set_interact] ( &code_0A9D72 )

  code_0A9D33:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A9D33 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0A9D33

  code_0A9D40:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0A9E0B )

  loc_0A9D49:
    COP [walk_to_x] ( #0B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9D49

  loc_0A9D56:
    COP [walk_to_y] ( #08, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9D56

  loc_0A9D63:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8104 )
    COP [set_flag] ( #$8379 )
    COP [destroy_self]
    RTL 
}

code_0A9D72 {
    COP [branch_if_companions] ( #$0002, &code_0A9D8B )
    COP [show_dialog] ( &string_0A9D90 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0A9D40 )
    RTL 
}

code_0A9D8B {
    COP [show_dialog] ( &string_0A9EBD )
    RTL 
}

string_0A9D90 `[DEF][TPL:10]...[PAU:1E]What's this?[N]He looks just like[N]you...[PAU:1E] Two of you?![FIN][PAU:1E][PAL:2]Man in bed:[N][PAL:0][DLY:6]...Uhhn...Uhhn...[N][PAU:1E]Stop... I have to[N]cover it up.......[DLY:0][END]`

string_0A9E0B `[DEF][TPL:10]...[PAU:1E][DLY:1]Terrible! What a fever![N][DLY:0]I'll get medicine from[N]my neighbor's house![END]`

string_0A9E53 `[DEF][TPL:10]Sorry I'm so late. I[N]made some medi...[N]..............[FIN][N][DLY:1]A-a-a-a-a-a-a-a-a-ahhh![DLY:0][END]`

string_0A9EA4 `[DEF][TPL:10]Ah...[N][PAU:1E]Wait!! Wait!![END]`

string_0A9EBD `[DEF]Hello,[N]Mr.Mouse.[END]`