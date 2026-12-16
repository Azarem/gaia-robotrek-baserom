---------------------------------------------

actor_09D95A [
  actor < #00, #00, #49, #00, #00, {

  code_09D95F:
    COP [gate_flag] ( #$811C )
    COP [gate_flag] ( #$010E )
    COP [branch_if_at_xy_facing] ( #07, #02, #00, &code_09DAA7 )

  code_09D96E:
    COP [solid_on]
    COP [set_interact] ( &code_09DAB1 )

  code_09D974:
    COP [mark_resume]
    COP [branch_if_companions] ( #$0001, &code_09D994 )
    COP [branch_if_companions] ( #$0002, &code_09D994 )
    COP [wait_facing] ( &code_09D974 )
    COP [wander_rect] ( #00, #0B, #00, #0C )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09D974
} >
]

code_09D994 {
    COP [branch_if_in_rect] ( #7F, #$0000, #$0D0C, &code_09D9A2 )
    COP [yield_to] ( @code_09D974 )
}

code_09D9A2 {
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09D9A2

  loc_09D9AF:
    COP [walk_to_y] ( #04, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09D9AF

  loc_09D9BC:
    COP [solid_off]
    COP [solid_on]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [branch_if_companions] ( #$0002, &code_09D9DB )
    COP [branch_if_companions] ( #$0001, &code_09D9DB )
    COP [branch_if_in_rect] ( #7F, #$0305, #$030A, &code_09DAAA )
}

code_09D9DB {
    COP [solid_on]
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [branch_if_companions] ( #$0002, &code_09D9F8 )
    COP [branch_if_companions] ( #$0001, &code_09D9F8 )
    COP [branch_if_in_rect] ( #7F, #$0500, #$0F0C, &code_09DAAA )
}

code_09D9F8 {
    COP [solid_on]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [branch_if_companions] ( #$0002, &code_09DA15 )
    COP [branch_if_companions] ( #$0001, &code_09DA15 )
    COP [branch_if_in_rect] ( #7F, #$0308, #$070C, &code_09DAAA )
}

code_09DA15 {
    COP [solid_on]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [branch_if_companions] ( #$0002, &code_09DA32 )
    COP [branch_if_companions] ( #$0001, &code_09DA32 )
    COP [branch_if_in_rect] ( #7F, #$0300, #$0706, &code_09DAAA )
}

code_09DA32 {
    COP [solid_on]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [branch_if_companions] ( #$0002, &code_09DA4F )
    COP [branch_if_companions] ( #$0001, &code_09DA4F )
    COP [branch_if_in_rect] ( #7F, #$0305, #$030A, &code_09DAAA )
}

code_09DA4F {
    COP [solid_off]
    COP [mask_input] ( #$FF50 )

  loc_09DA55:
    COP [walk_to_x] ( #06, #12, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09DA55

  loc_09DA62:
    COP [walk_to_y] ( #05, #12, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09DA62

  loc_09DA6F:
    COP [solid_off]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8112 )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]

  loc_09DA85:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09DA85

  loc_09DA92:
    COP [walk_to_y] ( #05, #12, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09DA92

  loc_09DA9F:
    COP [set_flag] ( #$8002 )
    COP [unmask_input] ( #$FF50 )
}

code_09DAA7 {
    COP [destroy_self]
    RTL 
}

code_09DAAA {
    COP [show_dialog] ( &string_09DAC5 )
    JMP $&code_09D96E
}

code_09DAB1 {
    COP [branch_if_companions] ( #$0002, &code_09DAC2 )
    COP [branch_if_companions] ( #$0001, &code_09DAC2 )
    COP [show_dialog] ( &string_09DAC5 )
    RTL 
}

code_09DAC2 {
    COP [yield]
    RTL 
}

string_09DAC5 `[DEF]What do you want?[N]I'm in the middle of[N]something, get out![END]`