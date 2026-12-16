?BANK 0B

?INCLUDE 'actor_0BF86C'
?INCLUDE 'actor_0BF948'

---------------------------------------------

actor_0BF7F4 [
  actor < #00, #00, #4A, #00, #00, {

  code_0BF7F9:
    COP [gate_flag] ( #$8039 )
    COP [branch_if_map] ( #$002F, &actor_0BF948.code_0BF9E9 )
    JMP $&actor_0BF86C.code_0BF871
} >
]