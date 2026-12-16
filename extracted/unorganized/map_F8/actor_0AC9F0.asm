---------------------------------------------

actor_0AC9F0 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC9F5:
    COP [gate_flag] ( #$80E6 )

  loc_0AC9F9:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0ACA08 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0AC9F9
} >
]

code_0ACA08 {
    COP [walk_to_y] ( #09, #02, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0ACA08

  loc_0ACA15:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0ACA36 )
    COP [set_flag] ( #$8004 )

  loc_0ACA22:
    COP [walk_to_y] ( #04, #11, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ACA22

  loc_0ACA2F:
    COP [set_flag] ( #$8005 )
    COP [destroy_self]
    RTL 
}

string_0ACA36 `[DEF]Take him away! The Laser[N]is finished, I don't need[N]him anymore. I will throw[N]him out with the trash![END]`