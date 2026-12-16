---------------------------------------------

actor_0A965B [
  actor < #00, #00, #49, #00, #00, {

  code_0A9660:
    COP [gate_flag_expr] ( #$1104, #$8108 )
    COP [solid_on]
    COP [set_interact] ( &code_0A9680 )

  code_0A966C:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A966C )
    COP [wander_rect] ( #00, #0C, #14, #18 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A966C
} >
]

code_0A9680 {
    COP [branch_if_companions] ( #$0002, &code_0A969A )
    COP [branch_if_flag] ( #$8106, &code_0A9695 )
    COP [show_dialog] ( &string_0A969F )
    COP [set_flag] ( #$8106 )
    RTL 
}

code_0A9695 {
    COP [show_dialog] ( &string_0A9724 )
    RTL 
}

code_0A969A {
    COP [show_dialog] ( &string_0A9755 )
    RTL 
}

string_0A969F `[DEF]...You..[N][PAU:1E]You're the freeloader[N]at Polon's house.[N]Who are you, anyway?![FIN]If you bother Polon[N]you'll be sorry![N]You will! Something[N]will happen to you![END]`

string_0A9724 `[DEF]I... I just thought I'd[N]bring some flowers [N]for Polon![N][PAU:14]You get out![END]`

string_0A9755 `[DEF]Even a mouse is[N]beautiful if it's in[N]Polon's house![END]`