---------------------------------------------

actor_05C5AB [
  actor < #00, #00, #49, #00, #00, {

  code_05C5B0:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [gate_flag] ( #$01A8 )
    COP [solid_on]
    COP [set_move_profile] ( #01 )
    COP [branch_if_flag] ( #$8188, &code_05C5CE )

  loc_05C5C5:
    COP [solid_on]
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA loc_05C5C5
} >
]

code_05C5CE {
    COP [wander_rect] ( #10, #16, #10, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05C5CE
}