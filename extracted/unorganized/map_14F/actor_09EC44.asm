---------------------------------------------

actor_09EC44 [
  actor < #00, #00, #49, #00, #00, {

  code_09EC49:
    COP [gate_flag] ( #$8187 )

  loc_09EC4D:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_09EC5C )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_09EC4D
} >
]

code_09EC5C {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09ECA5 )
    COP [set_flag] ( #$8002 )

  loc_09EC69:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_09EC95 )
    COP [branch_if_flag] ( #$8003, &code_09EC7E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_09EC69
}

code_09EC7E {
    COP [walk_to_x] ( #06, #12, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09EC7E

  loc_09EC8B:
    COP [set_flag] ( #$0003 )
    COP [set_flag] ( #$8187 )
    BRA loc_09EC69
}

code_09EC95 {
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09EC95

  loc_09ECA2:
    COP [destroy_self]
    RTL 
}

string_09ECA5 `[DEF][TPL:D]This guy [TPL:0] is[N]collecting in the future...[FIN]If I eliminate you, [N]you can't bother me[N]in the future.[FIN][TPL:C]Ga... Gateau![N]Please, wait!![END]`