---------------------------------------------

actor_0ABFEE [
  actor < #00, #00, #68, #00, #00, {

  code_0ABFF3:
    COP [gate_flag] ( #$8372 )

  loc_0ABFF7:
    COP [spawn_child] ( #3B, #00 )
    COP [child_wait]
    BRA loc_0ABFF7
} >
]