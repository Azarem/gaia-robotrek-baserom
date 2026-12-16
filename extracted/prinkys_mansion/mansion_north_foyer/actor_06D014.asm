?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_06D014 [
  actor < #00, #00, #69, #00, #01, {

  code_06D019:
    COP [gate_flag] ( #$807D )
    COP [solid_on]
    COP [set_interact] ( &code_06D02B )

  loc_06D023:
    COP [yield]
    COP [gate_flag] ( #$807D )
    BRA loc_06D023
} >
]

code_06D02B {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E58A )
    RTL 
}