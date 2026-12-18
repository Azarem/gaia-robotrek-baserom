?BANK 06

?INCLUDE 'actor_06CF8C'

---------------------------------------------

actor_06CFDA [
  actor < #00, #00, #69, #00, #01, {

  code_06CFDF:
    COP [gate_flag] ( #$8361 )
    COP [solid_on]
    COP [set_interact] ( &code_06CFEC )
    COP [mark_resume]
    RTL 
} >
]

code_06CFEC {
    COP [show_dialog] ( &actor_06CF8C.string_06CFA9 )
    RTL 
}