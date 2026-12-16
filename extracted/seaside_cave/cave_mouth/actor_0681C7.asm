?BANK 06

?INCLUDE 'actor_068167'

---------------------------------------------

actor_0681C7 [
  actor < #00, #00, #49, #00, #00, {

  code_0681CC:
    COP [gate_flag] ( #$012A )
    COP [solid_on]
    COP [set_interact] ( &actor_068167.code_068191 )

  code_0681D6:
    COP [wait_facing] ( &code_0681D6 )
    COP [wander_rect] ( #08, #0E, #06, #06 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    COP [branch_if_at_xy_facing] ( #0C, #05, #FF, &code_0681EF )
    BRA code_0681D6
} >
]

code_0681EF {
    COP [branch_if_pad_clear] ( #$0800, &code_0681D6 )
    COP [branch_if_companions] ( #$0002, &actor_068167.code_068176 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$432A, #$032B, &code_0681D6 )
    COP [show_dialog] ( &actor_068167.string_0681A1 )
    BRA code_0681D6
}