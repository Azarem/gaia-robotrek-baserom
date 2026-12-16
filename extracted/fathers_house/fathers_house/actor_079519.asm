---------------------------------------------

actor_079519 [
  actor < #00, #00, #49, #00, #00, {

  code_07951E:
    COP [branch_if_flag] ( #$804A, &code_07954E )
    COP [gate_flag] ( #$8183 )
    COP [solid_on]
    COP [set_interact] ( &code_0795BA )
    COP [set_focus_bind] ( #$804A, &code_079564 )

  code_079534:
    COP [branch_if_flag] ( #$8001, &code_079564 )
    COP [resume_deferred_interact]
    COP [wait_facing] ( &code_079534 )
    COP [wander_rect] ( #08, #0B, #14, #14 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_079534
} >
]

code_07954E {
    COP [teleport_xy_facing] ( #03, #15, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_0795C4 )

  code_079559:
    COP [wait_facing] ( &code_079559 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_079559
}

code_079564 {
    COP [branch_if_flag] ( #$800A, &code_0795AF )
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #0D, #01 )
    COP [wait_anim_frames]

  loc_079574:
    COP [walk_to_x] ( #0B, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_079574

  loc_079581:
    COP [walk_to_y] ( #08, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_079581

  loc_07958E:
    COP [branch_if_flag] ( #$0023, &code_079598 )
    COP [unmask_input] ( #$FF50 )
}

code_079598 {
    COP [walk_to_x] ( #0B, #01, #03 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_079598

  loc_0795A5:
    COP [set_flag] ( #$800A )
    COP [solid_on]
    COP [set_interact] ( &code_0795BF )
}

code_0795AF {
    COP [wait_facing] ( &code_0795AF )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0795AF
}

code_0795BA {
    COP [show_dialog] ( &string_0795D3 )
    RTL 
}

code_0795BF {
    COP [show_dialog] ( &string_0795DC )
    RTL 
}

code_0795C4 {
    COP [branch_if_focus_id] ( #56, &code_0795CE )
    COP [show_dialog] ( &string_0795E8 )
    RTL 
}

code_0795CE {
    COP [show_dialog] ( &string_0795F1 )
    RTL 
}

string_0795D3 `[DEF][TPL:6]Meow![END]`

string_0795DC `[DEF][TPL:6]Huhhh...[END]`

string_0795E8 `[DEF][TPL:6]Meow![END]`

string_0795F1 `[DEF][TPL:6]My only master is[N]Dr.Akihabara. Meow.[N]You're not my master.[END]`