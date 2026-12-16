?BANK 06

?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_068167 [
  actor < #00, #00, #49, #00, #00, {

  code_06816C:
    COP [gate_flag] ( #$012A )
    COP [solid_on]
    COP [set_interact] ( &code_068191 )

  code_068176:
    COP [wait_facing] ( &code_068176 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0000, &code_06818B )
    COP [solid_off_at] ( #06, #FE )
    BRA code_068176
} >
]

code_06818B {
    COP [solid_on_at] ( #06, #FE )
    BRA code_068176
}

code_068191 {
    COP [branch_if_companions] ( #$0002, &code_06819C )
    COP [show_dialog] ( &string_0681A1 )
    RTL 
}

code_06819C {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}

string_0681A1 `[DEF]This is an emergency![N]You can't go in[N]the Cave![END]`