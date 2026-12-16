---------------------------------------------

actor_0AA5FB [
  actor < #00, #00, #49, #00, #00, {

  code_0AA600:
    COP [gate_flag_expr] ( #$1108, #$8109 )

  loc_0AA606:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8002, &code_0AA615 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0AA606
} >
]

code_0AA615 {
    COP [walk_to_y] ( #05, #02, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0AA615

  loc_0AA622:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA648 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA67B )

  loc_0AA634:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AA634

  loc_0AA641:
    COP [set_flag] ( #$8109 )
    COP [destroy_self]
    RTL 
}

string_0AA648 `[DEF][DLY:1]What's wrong? Did that[N][PAU:1E]good-for-nothing[N]hurt you!?[NXT]`

string_0AA679 `[DLY:0]`

string_0AA67B `[DEF][N][DLY:7]...........[N][DLY:1][PAU:28]A mo-o-o-nste-e-e-r!![DLY:0][END]`