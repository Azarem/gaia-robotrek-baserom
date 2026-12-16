?BANK 0B

?INCLUDE 'actor_0BFA55'

---------------------------------------------

actor_0BF806 [
  actor < #00, #00, #6A, #00, #00, {

  code_0BF80B:
    COP [gate_flag] ( #$0085 )
    COP [gate_flag] ( #$8321 )
    JMP $&actor_0BFA55.code_0BFA5A
} >
]