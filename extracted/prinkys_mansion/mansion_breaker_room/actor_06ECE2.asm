---------------------------------------------

actor_06ECE2 [
  actor < #00, #00, #49, #00, #00, {

  code_06ECE7:
    COP [gate_flag] ( #$806B )
    COP [set_interact] ( &code_06ED65 )
    COP [solid_on]

  code_06ECF1:
    COP [branch_if_flag] ( #$806B, &code_06ED02 )
    COP [wait_facing] ( &code_06ECF1 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_06ECF1
} >
]

code_06ED02 {
    COP [solid_off]
    STZ $30

  loc_06ED06:
    COP [walk_seeks] ( #01, #03, #04, #01 )
    COP [wait_anim_done]
    BRA loc_06ED06

  loc_06ED10:
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED10

  loc_06ED1D:
    COP [walk_to_x] ( #07, #01, #1B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED1D

  loc_06ED2A:
    COP [walk_to_y] ( #04, #01, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED2A

  loc_06ED37:
    COP [unmask_input] ( #$FFF0 )

  loc_06ED3B:
    COP [walk_to_y] ( #04, #01, #1D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED3B

  loc_06ED48:
    COP [walk_to_x] ( #07, #01, #13 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED48

  loc_06ED55:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06ED55

  loc_06ED62:
    COP [destroy_self]
    RTL 
}

code_06ED65 {
    COP [show_dialog] ( &string_06ED77 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$806B )
    COP [set_resume] ( @code_06ED02 )
    RTL 
}

string_06ED77 `[DEF][TPL:4]You're still here?[N]What? That was you who[N]flipped the breaker?[FIN]Oh! [PAU:1E]We have to do[N]something. They're[N]looking for Parsley.[N]He took their key![FIN]If we find Parsley, we'll[N]know what they're up to.[FIN][PAU:1E]I have to look[N]for Flavon![N][PAU:1E]Fla - a - vo - o - on![END]`