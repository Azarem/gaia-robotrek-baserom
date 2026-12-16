---------------------------------------------

actor_098E2C [
  actor < #00, #00, #49, #00, #00, {

  code_098E31:
    COP [branch_if_flags] ( #$1093, #$00A0, &code_098E44 )
    COP [branch_if_flags] ( #$1093, #$00A1, &code_098E49 )
    COP [destroy_self]
    RTL 
} >
]

code_098E44 {
    COP [teleport_xy_facing] ( #08, #16, #00 )
}

code_098E49 {
    COP [set_interact] ( &code_098EC6 )
    COP [solid_on]

  code_098E4F:
    COP [branch_if_at_xy_facing] ( #09, #15, #FF, &code_098E5C )
    COP [branch_if_flag] ( #$8001, &code_098E67 )
}

code_098E5C {
    COP [wait_facing] ( &code_098E4F )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_098E4F
}

code_098E67 {
    COP [mask_input] ( #$FFF0 )
    COP [solid_off]
    COP [set_anim_spd_vx] ( #07, #01, #01 )
    COP [wait_anim_frames]
    COP [solid_on]
    COP [set_flag] ( #$80A0 )
    COP [set_flag] ( #$0001 )
    COP [delay_frames] ( #$0008 )
    COP [unmask_input] ( #$FFF0 )
    BRA code_098E4F

  code_098E88:
    COP [solid_off]
    COP [solid_off]
    STZ $30

  loc_098E8E:
    COP [walk_seeks] ( #00, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_098E8E

  loc_098E98:
    COP [walk_to_y] ( #04, #01, #1D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098E98

  loc_098EA5:
    COP [walk_to_x] ( #07, #01, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098EA5

  loc_098EB2:
    COP [unmask_input] ( #$FFF0 )

  loc_098EB6:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098EB6

  loc_098EC3:
    COP [destroy_self]
    RTL 
}

code_098EC6 {
    COP [branch_if_flag] ( #$80A0, &code_098ED5 )
    COP [show_dialog] ( &string_098EFD )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_098ED5 {
    COP [branch_if_flag] ( #$80A2, &code_098EEB )
    COP [branch_if_flag] ( #$80A3, &code_098EE6 )
    COP [show_dialog] ( &string_098FF0 )
    RTL 
}

code_098EE6 {
    COP [show_dialog] ( &string_098FBA )
    RTL 
}

code_098EEB {
    COP [show_dialog] ( &string_099080 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$80A1 )
    COP [set_resume] ( @code_098E88 )
    RTL 
}

string_098EFD `[DEF][TPL:4][NAM:0]![N]Good timing! I have[N]something to ask you![FIN]Dr.Einst has disappeared[N]in here. Can you look for[N]him? I can't let him run[N]around loose like this![FIN]Why can't I look myself?[N][PAU:14]It's the men's room![N][PAL:3]Women[PAL:0] can't wander around[N]in here![END]`

string_098FBA `[DEF][TPL:4]We don't know what that[N]fake inventor is going[N]to do! Quick, find him![END]`

string_098FF0 `[DEF][TPL:4]How was it?[PAU:1E] What?[FIN][PAU:1E][N]He's not there??[N]Did you look?[N]Please!! Look again!![FIN]He's a fake, he's not a[N]real inventor![N]I've reported on[N]everything he's done.[FIN]He's up to something new![END]`

string_099080 `[DEF][TPL:4]Did you find him?[PAU:14] What?[N]No one there? A dead end?[N][PAU:1E]... Oh, well. [PAU:14][FIN]There's still something[N]here, I'll check around.[N]Well, [NAM:0],[N]be careful![END]`