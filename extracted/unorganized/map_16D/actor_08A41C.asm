---------------------------------------------

actor_08A41C [
  actor < #00, #00, #49, #00, #00, {

  code_08A421:
    COP [gate_flag_expr] ( #$1139, #$8142 )
    COP [solid_on]

  loc_08A429:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8142, &code_08A438 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_08A429
} >
]

code_08A438 {
    COP [solid_off]
    STZ $30

  loc_08A43C:
    COP [walk_seeks] ( #00, #02, #04, #11 )
    COP [wait_anim_done]
    BRA loc_08A43C

  loc_08A446:
    COP [walk_to_y] ( #04, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A446

  loc_08A453:
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A453

  loc_08A460:
    COP [walk_to_y] ( #04, #11, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A460

  loc_08A46D:
    COP [destroy_self]
    RTL 
}