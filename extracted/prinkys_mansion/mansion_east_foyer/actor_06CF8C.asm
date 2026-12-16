?BANK 06

---------------------------------------------

actor_06CF8C [
  actor < #00, #00, #69, #00, #01, {

  code_06CF91:
    COP [set_interact] ( &code_06CFA4 )
    COP [set_tile_at] ( #00, #$FC00 )

  loc_06CF9A:
    COP [yield]
    COP [gate_flag_expr] ( #$4001, #$005B )
    BRA loc_06CF9A
} >
]

code_06CFA4 {
    COP [show_dialog] ( &string_06CFA9 )
    RTL 
}

string_06CFA9 `[CA][DEF] The door is closed tight.[END]`