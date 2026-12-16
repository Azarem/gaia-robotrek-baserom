---------------------------------------------

actor_0A8000 [
  actor < #00, #00, #68, #00, #00, {

  code_0A8005:
    COP [gate_flag] ( #$812C )
    COP [set_flag] ( #$812C )
    COP [destroy_self]
    RTL 
} >
]