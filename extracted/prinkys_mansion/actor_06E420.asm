---------------------------------------------

actor_06E420 [
  actor < #00, #00, #49, #00, #00, {

  code_06E425:
    COP [gate_flag] ( #$8067 )
    COP [branch_if_map] ( #$005D, &code_06E43D )
    COP [gate_flag] ( #$805C )
    COP [branch_if_map] ( #$0056, &code_06E43D )
    COP [gate_flag] ( #$0062 )
} >
]

code_06E43D {
    COP [branch_if_flags] ( #$1062, #$805C, &code_06E462 )
    COP [snap_to_player_if_flag] ( #$0062, &code_06E44B )
}

code_06E44B {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_06E44F:
    COP [mark_resume]
    COP [follower_step] ( #0D, #$005C )
    COP [wait_anim_frames]
    BRA loc_06E44F

  loc_06E45A:
    LDA [$E4], Y
    NOP 
    NOP 
    COP [solid_on]
    BRA loc_06E480
}

code_06E462 {
    COP [branch_if_map] ( #$005D, &code_06E4A2 )
    COP [solid_on]
    COP [set_interact] ( &code_06E4B7 )

  code_06E46E:
    COP [wait_facing] ( &code_06E46E )
    COP [wander_rect] ( #02, #17, #0A, #1E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_06E46E

  loc_06E480:
    COP [mask_input] ( #$FF50 )

  loc_06E484:
    COP [walk_to_x] ( #07, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06E484

  loc_06E491:
    COP [walk_to_y] ( #04, #01, #25 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06E491

  loc_06E49E:
    COP [unmask_input] ( #$FF50 )
}

code_06E4A2 {
    COP [gate_flag] ( #$0062 )
    COP [solid_on]
    COP [set_interact] ( &code_06E4B7 )

  code_06E4AC:
    COP [wait_facing] ( &code_06E4AC )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_06E4AC
}

code_06E4B7 {
    COP [branch_if_focus_id] ( #60, &code_06E4C1 )
    COP [show_dialog] ( &string_06E4CF )
    RTL 
}

code_06E4C1 {
    COP [show_dialog] ( &string_06E4D7 )
    COP [set_flag] ( #$8062 )
    COP [set_resume] ( @code_06E44B )
    RTL 
}

string_06E4CF `[DEF][N]Woof![END]`

string_06E4D7 `[DEF][N]Bow wow wow![END]`