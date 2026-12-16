---------------------------------------------

actor_0CA30F [
  actor < #00, #00, #49, #00, #00, {

  code_0CA314:
    COP [gate_flag] ( #$8188 )
    COP [branch_if_flag] ( #$01B6, &code_0CA32F )
    COP [solid_on]
    COP [set_interact] ( &code_0CA341 )

  code_0CA324:
    COP [wait_facing] ( &code_0CA324 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CA324
} >
]

code_0CA32F {
    LDA #$0100
    TSB $08
    COP [solid_on]
    COP [set_interact] ( &code_0CA351 )

  loc_0CA33A:
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA loc_0CA33A
}

code_0CA341 {
    COP [branch_if_companions] ( #$0002, &code_0CA34C )
    COP [show_dialog] ( &string_0CA356 )
    RTL 
}

code_0CA34C {
    COP [show_dialog] ( &string_0CA3FA )
    RTL 
}

code_0CA351 {
    COP [show_dialog] ( &string_0CA408 )
    RTL 
}

string_0CA356 `[DEF]Thanks to you I've[N]recovered completely.[N]In my fever I dreamed[N]about my childhood days.[FIN]I dreamed about my father[N]taking care of me when[N]I was sick...[FIN]Father worried about me.[N]But I had such a dream...[N][PAU:14]Strange.[END]`

string_0CA3FA `[DEF]Ah, a mouse.[END]`

string_0CA408 `[DEF][DLY:4]...Uhhnn...[PAU:14]Father...[N]... I'm sorry...[DLY:0][END]`