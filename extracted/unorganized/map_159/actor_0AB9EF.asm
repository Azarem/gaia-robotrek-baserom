---------------------------------------------

actor_0AB9EF [
  actor < #00, #00, #49, #00, #00, {

  code_0AB9F4:
    COP [gate_flag] ( #$810F )
    COP [set_interact] ( &code_0ABA4F )
    COP [solid_on]

  code_0AB9FE:
    COP [wait_facing] ( &code_0AB9FE )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_0ABA30 )
    COP [branch_if_flag] ( #$8107, &code_0AB9FE )
    COP [branch_if_in_rect] ( #7F, #$1206, #$1208, &code_0ABA1E )
    BRA code_0AB9FE
} >
]

code_0ABA1E {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0ABADB )
    COP [set_flag] ( #$8107 )
    COP [unmask_input] ( #$FF50 )
    BRA code_0AB9FE
}

code_0ABA30 {
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0ABA30

  loc_0ABA3D:
    COP [walk_to_y] ( #04, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ABA3D

  loc_0ABA4A:
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_0ABA4F {
    COP [branch_if_companions] ( #$0002, &code_0ABA5F )
    COP [show_dialog] ( &string_0ABA64 )
    RTL 
}

code_0ABA5A {
    COP [show_dialog] ( &string_0ABADB )
    RTL 
}

code_0ABA5F {
    COP [show_dialog] ( &string_0ABB43 )
    RTL 
}

string_0ABA64 `[DEF][TPL:13]This is[N]John Paul Belmont.[N]You call him Count Prinky.[FIN]Count, I was thinking of[N]building a mansion[N]around here...[N][PAU:1E]But there was a problem.[END]`

string_0ABADB `[DEF][TPL:13]Sir, this is an[N]unlucky place.[N][PAU:1E]Pick another place.[FIN][TPL:14]...Hmmm.[FIN][PAU:1E]I thought it would be[N]a good spot, but...[N][PAU:1E]I'm sorry.[END]`

string_0ABB43 `[DEF]Well... A mouse?[END]`