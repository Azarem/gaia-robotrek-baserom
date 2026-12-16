---------------------------------------------

actor_07D829 [
  actor < #00, #00, #49, #00, #00, {

  code_07D82E:
    COP [gate_flag_expr] ( #$10B0, #$80BC )
    COP [solid_on]
    COP [set_interact] ( &code_07D845 )

  code_07D83A:
    COP [wait_facing] ( &code_07D83A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07D83A
} >
]

code_07D845 {
    COP [show_dialog] ( &string_07D84A )
    RTL 
}

string_07D84A `[DEF][DLY:1]What![PAU:1E]![N][PAU:1E]It's been a great tour![N]Especially when the[N]factory blew up![DLY:0][END]`