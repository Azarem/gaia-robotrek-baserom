?BANK 08

?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0884CD [
  actor < #00, #00, #68, #00, #00, {

  code_0884D2:
    COP [gate_flag] ( #$834E )
    COP [solid_on]

  code_0884D8:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #17, #0C, #FF, &code_0884E2 )
    RTL 
} >
]

code_0884E2 {
    COP [branch_if_pad_clear] ( #$0400, &code_0884D8 )
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E58A )
    BRA code_0884D8
}