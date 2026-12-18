?BANK 06

?INCLUDE 'actor_06CF8C'

---------------------------------------------

actor_06CFC4 [
  actor < #00, #00, #69, #00, #01, {

  code_06CFC9:
    COP [set_interact] ( &code_06CFD5 )

  loc_06CFCD:
    COP [yield]
    COP [gate_flag] ( #$805B )
    BRA loc_06CFCD
} >
]

code_06CFD5 {
    COP [show_dialog] ( &actor_06CF8C.string_06CFA9 )
    RTL 
}