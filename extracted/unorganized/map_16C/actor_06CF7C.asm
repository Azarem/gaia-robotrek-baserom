?BANK 06

?INCLUDE 'actor_06CF8C'

---------------------------------------------

actor_06CF7C [
  actor < #00, #00, #69, #00, #01, {

  code_06CF81:
    COP [gate_flag] ( #$835E )
    COP [set_interact] ( &actor_06CF8C.code_06CFA4 )
    COP [mark_resume]
    RTL 
} >
]