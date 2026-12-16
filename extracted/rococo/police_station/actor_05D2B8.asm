---------------------------------------------

actor_05D2B8 [
  actor < #00, #00, #49, #00, #00, {

  code_05D2BD:
    COP [gate_flag_expr] ( #$1026, #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_05D2D6 )

  code_05D2C9:
    COP [mark_resume]
    COP [wait_facing] ( &code_05D2C9 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05D2C9
} >
]

code_05D2D6 {
    COP [show_dialog] ( &string_05D2DB )
    RTL 
}

string_05D2DB `[DEF]Because of the explosion,[N][PAL:2]a large hole over[N]the cave entrance[N][PAL:0]was there.[FIN]We're talking about[N]trying to get into[N]the cave.[END]`