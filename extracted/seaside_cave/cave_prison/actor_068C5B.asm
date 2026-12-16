---------------------------------------------

actor_068C5B [
  actor < #00, #00, #49, #00, #00, {

  code_068C60:
    COP [gate_flag] ( #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_068CAB )

  code_068C6A:
    COP [branch_if_flag] ( #$8002, &code_068C82 )
    COP [wait_facing] ( &code_068C6A )
    COP [wander_rect] ( #10, #1C, #08, #0A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_068C6A
} >
]

code_068C82 {
    COP [set_anim_spd] ( #01, #78 )
    COP [wait_anim_frames]
    COP [solid_off]

  loc_068C8A:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_068C8A

  loc_068C97:
    COP [walk_to_y] ( #04, #01, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_068C97

  loc_068CA4:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_068CAB {
    COP [show_dialog] ( &string_068CB0 )
    RTL 
}

string_068CB0 `[DEF]You were swept here[N]by the current?[N]Sorry, but this is[N]a dead end.[FIN].........[DLY:1]...Kuuuu![DLY:0][END]`