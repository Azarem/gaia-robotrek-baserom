?BANK 0A

?INCLUDE 'actor_0A919B'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_0A92F1 [
  actor < #00, #00, #49, #00, #00, {

  code_0A92F6:
    COP [branch_if_flag] ( #$818B, &code_0A9388 )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A9322 )
    COP [npc_spawn_gate]
    COP [set_interact] ( &code_0A940F )
    COP [solid_on]

  code_0A930C:
    COP [mark_resume]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A930C )
    COP [wander_rect] ( #11, #1C, #06, #0D )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A930C
} >
]

code_0A9322 {
    COP [teleport_xy_facing] ( #14, #15, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A9437 )

  code_0A932D:
    COP [branch_if_flag] ( #$8003, &code_0A9351 )
    COP [branch_if_flag] ( #$8005, &code_0A9344 )
    COP [wait_facing] ( &code_0A932D )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0A932D
}

code_0A9344 {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8005, &code_0A9344 )
    BRA code_0A932D
}

code_0A9351 {
    LDA #$0100
    TRB $06
    COP [companion_sprite_reset]

  loc_0A9358:
    COP [walk_to_y] ( #04, #11, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9358

  loc_0A9365:
    COP [walk_to_x] ( #07, #11, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9365

  loc_0A9372:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0A9584 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$818B )
}

code_0A9388 {
    COP [teleport_xy_facing] ( #18, #14, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A943C )
    LDA #$0100
    TSB $06
    COP [branch_if_flag] ( #$818C, &code_0A9404 )

  code_0A939E:
    COP [wait_facing] ( &code_0A939E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #18, #0D, #FF, &code_0A93B4 )
    COP [set_flag] ( #$0006 )
    BRA code_0A939E
}

code_0A93B4 {
    COP [branch_if_flags] ( #$2004, #$0006, &code_0A939E )
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [start_screen_effect] ( #00, #00, #01 )
    COP [delay_frames] ( #$0008 )
    COP [set_flag] ( #$8004 )
    COP [set_flag] ( #$8006 )
    COP [branch_if_flag] ( #$818C, &code_0A93E9 )
    COP [show_dialog] ( &string_0A95A7 )
    COP [branch_if_companions] ( #$0000, &code_0A93ED )
    COP [set_flag] ( #$81BF )
    BRA code_0A93ED
}

code_0A93E9 {
    COP [show_dialog] ( &string_0A95EE )
}

code_0A93ED {
    COP [queue_sfx_2] ( #0F )
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [show_dialog] ( &string_0A95CD )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$818C )
    JMP $&code_0A939E
}

code_0A9404 {
    COP [wait_facing] ( &code_0A9404 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0A9404
}

code_0A940F {
    COP [branch_if_companions] ( #$0002, &actor_0A919B.code_0A9269 )
    COP [branch_if_flag] ( #$835B, &code_0A9432 )
    COP [branch_if_counter] ( #82, #$9000, &code_0A9428 )
    COP [branch_if_flag] ( #$8356, &code_0A942D )
}

code_0A9428 {
    COP [show_dialog] ( &string_0A9454 )
    RTL 
}

code_0A942D {
    COP [show_dialog] ( &string_0A9497 )
    RTL 
}

code_0A9432 {
    COP [show_dialog] ( &string_0A94E0 )
    RTL 
}

code_0A9437 {
    COP [show_dialog] ( &string_0A952D )
    RTL 
}

code_0A943C {
    COP [branch_if_flags] ( #$118C, #$0004, &code_0A9449 )
    COP [show_dialog] ( &string_0A9584 )
    RTL 
}

code_0A9449 {
    COP [branch_if_companions] ( #$0002, &actor_0A919B.code_0A9269 )
    COP [show_dialog] ( &string_0A9618 )
    RTL 
}

string_0A9454 `[DEF]Wait, kid. This is the[N][PAL:2]Mayor's Lot[PAL:0].[N]They're building there,[N]you can't go in.[END]`

string_0A9497 `[DEF]What do you think? It's[N]almost finished. We want[N]everyone to love[N]this house forever.[END]`

string_0A94E0 `[DEF]Due to lack of donations,[N]building will not begin[N]as soon as expected...[N]Please help.[END]`

string_0A952D `[DEF]Finally the construction[N]is finished. But it wasn't[N]just me, everybody helped[N]in the building.[END]`

string_0A9584 `[DEF]I'm taking the picture.[N]Find a place to stand.[END]`

string_0A95A7 `[DEF]I'm going to take the[N]picture now, don't move.[N][JMP:&string_0A95EE+M]`

string_0A95CD `[DEF]OK, it's done.[N][PAU:A]Thanks, everyone.[END]`

string_0A95EE `[DEF]OK, one more.[N][::][PAU:A]OK, ready?[N]Che-e-e-e-[PAU:1E]se![END]`

string_0A9618 `[DEF]Building the Mayor's house[N]was hard, but now that[N]it's done you forget how[N]tough it was.[END]`