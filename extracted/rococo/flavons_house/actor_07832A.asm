---------------------------------------------

actor_07832A [
  actor < #00, #00, #49, #00, #00, {

  code_07832F:
    COP [solid_on]
    COP [set_interact] ( &code_078358 )
    COP [branch_if_flag] ( #$0169, &code_07834D )

  code_07833B:
    COP [wait_facing] ( &code_07833B )
    COP [wander_rect] ( #00, #3D, #00, #3D )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07833B
} >
]

code_07834D {
    COP [wait_facing] ( &code_07834D )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA code_07834D
}

code_078358 {
    COP [branch_if_focus_id] ( #56, &code_078362 )
    COP [show_dialog] ( &string_078367 )
    RTL 
}

code_078362 {
    COP [show_dialog] ( &string_07836F )
    RTL 
}

string_078367 `[DEF][N]Woof![END]`

string_07836F `[DEF]I've been traveling with[N]my master. Now[N]I'm settled in. Woof.[END]`