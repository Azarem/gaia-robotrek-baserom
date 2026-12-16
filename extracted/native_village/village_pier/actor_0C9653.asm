---------------------------------------------

actor_0C9653 [
  actor < #00, #00, #49, #00, #00, {

  code_0C9658:
    COP [branch_if_flags] ( #$1094, #$00AB, &code_0C96A0 )
    COP [gate_flag] ( #$8080 )
    COP [set_interact] ( &code_0C96B6 )
    COP [solid_on]

  code_0C966A:
    COP [wait_facing] ( &code_0C966A )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0C966A

  code_0C9675:
    COP [solid_off]
    COP [set_flag] ( #$8080 )
    COP [set_flag] ( #$83C7 )

  loc_0C967F:
    COP [walk_to_x] ( #07, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C967F

  loc_0C968C:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C968C

  loc_0C9699:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
} >
]

code_0C96A0 {
    COP [teleport_xy_facing] ( #03, #08, #02 )
    COP [set_interact] ( &code_0C96C4 )
    COP [solid_on]

  code_0C96AB:
    COP [wait_facing] ( &code_0C96AB )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_0C96AB
}

code_0C96B6 {
    COP [show_dialog] ( &string_0C96C9 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0C9675 )
    RTL 
}

code_0C96C4 {
    COP [show_dialog] ( &string_0C96FD )
    RTL 
}

string_0C96C9 `[DEF]Welcome! I'm the[N]island guide! Ahead[N]is my village. Come on![END]`

string_0C96FD `[DEF]I don't give rides[N]to mice. Get away!![END]`