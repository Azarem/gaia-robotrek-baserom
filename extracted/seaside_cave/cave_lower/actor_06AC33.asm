?BANK 06

?INCLUDE 'actor_06AC04'

---------------------------------------------

actor_06AC33 [
  actor < #00, #00, #69, #00, #01, {

  code_06AC38:
    COP [gate_flag] ( #$8031 )
    COP [set_interact] ( &actor_06AC04.code_06AC14 )
    COP [mark_resume]
    RTL 
} >
]