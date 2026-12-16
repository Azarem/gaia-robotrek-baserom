---------------------------------------------

actor_078A36 [
  actor < #02, #00, #48, #00, #00, {

  code_078A3B:
    COP [gate_flag] ( #$8172 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_078A48 )
    RTL 
} >
]

code_078A48 {
    COP [set_anim_spd] ( #0E, #10 )
    COP [wait_anim_frames]

  loc_078A4E:
    COP [walk_to_x] ( #1B, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_078A4E

  loc_078A5B:
    COP [solid_off]
    COP [set_anim_spd_vx] ( #03, #10, #04 )
    COP [wait_anim_frames]

  loc_078A64:
    COP [walk_to_y] ( #18, #01, #1D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_078A64

  loc_078A71:
    COP [walk_to_x] ( #1B, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_078A71

  loc_078A7E:
    COP [set_flag] ( #$8172 )
    COP [start_screen_effect_vx] ( #01, #01, #10, #02 )

  loc_078A88:
    COP [walk_to_x] ( #1B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_078A88

  loc_078A95:
    COP [walk_to_y] ( #18, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_078A95

  loc_078AA2:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}