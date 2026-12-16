---------------------------------------------

actor_07D881 [
  actor < #00, #00, #49, #00, #00, {

  code_07D886:
    COP [gate_flag_expr] ( #$10B0, #$80BC )
    COP [solid_on]
    COP [set_interact] ( &code_07D89D )

  code_07D892:
    COP [wait_facing] ( &code_07D892 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07D892
} >
]

code_07D89D {
    COP [show_dialog] ( &string_07D8A2 )
    RTL 
}

string_07D8A2 `[DEF]Oh, you're back. We're[N]returning to the village.[N]We've had about enough[N]of this tour![FIN]What? You saved us.[N]What happened to the[N]girl? She went to look[N]for someone.[END]`