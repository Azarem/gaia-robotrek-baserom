---------------------------------------------

actor_0CBE44 [
  actor < #00, #00, #49, #00, #00, {

  code_0CBE49:
    COP [gate_flag] ( #$815E )
    COP [set_interact] ( &code_0CBE8A )
    COP [solid_on]

  code_0CBE53:
    COP [branch_if_flag] ( #$815E, &code_0CBE6B )
    COP [wait_facing] ( &code_0CBE53 )
    COP [wander_rect] ( #27, #29, #15, #16 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0CBE53
} >
]

code_0CBE6B {
    COP [walk_to_x] ( #07, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CBE6B

  loc_0CBE78:
    COP [walk_to_y] ( #04, #01, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CBE78

  loc_0CBE85:
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_0CBE8A {
    COP [branch_if_focus_id] ( #4D, &code_0CBE99 )
    COP [branch_if_focus_id] ( #56, &code_0CBE99 )
    COP [show_dialog] ( &string_0CBEA2 )
    RTL 
}

code_0CBE99 {
    COP [show_dialog] ( &string_0CBEB4 )
    COP [set_flag] ( #$815D )
    RTL 
}

string_0CBEA2 `[DEF][N]Squeak! Squeak![END]`

string_0CBEB4 `[DEF]Take care of this woman?[N]I should say that to you![N]I can't get in my nest[N]if she's there. Squeak![END]`