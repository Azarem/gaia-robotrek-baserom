?BANK 09

?INCLUDE 'actor_0988AB'

---------------------------------------------

actor_09B69F [
  actor < #00, #00, #49, #00, #00, {

  code_09B6A4:
    COP [gate_flag] ( #$00A8 )
    COP [solid_on]
    COP [set_interact] ( &code_09B6DA )

  code_09B6AE:
    COP [branch_if_flag] ( #$80AE, &code_09B6C8 )
    COP [wait_facing] ( &code_09B6AE )
    COP [wander_rect_anim] ( #14, #10, #04, #1A, #22, #2B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09B6AE
} >
]

code_09B6C8 {
    COP [wait_facing] ( &code_09B6AE )
    COP [wander_rect] ( #04, #1A, #22, #2B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09B6C8
}

code_09B6DA {
    COP [branch_if_companions] ( #$0002, &code_09B6EA )
    COP [branch_if_focus_id] ( #56, &code_09B6EA )
    COP [show_dialog] ( &actor_0988AB.string_0988D4 )
    RTL 
}

code_09B6EA {
    COP [branch_if_flag] ( #$80AE, &code_09B6F5 )
    COP [show_dialog] ( &string_09B6FA )
    RTL 
}

code_09B6F5 {
    COP [show_dialog] ( &string_09B751 )
    RTL 
}

string_09B6FA `[DEF]I just came in to get a[N]bite to eat, then that[N]human came in! Squeak![N]Give me something! Squeak![END]`

string_09B751 `[DEF]Now we can take our[N]time and eat. Squeak![N]The food here is[N]especially good. Squeak![END]`