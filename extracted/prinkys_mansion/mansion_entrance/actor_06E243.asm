?BANK 06

?INCLUDE 'actor_06F1E6'

---------------------------------------------

actor_06E243 [
  actor < #00, #00, #68, #00, #00, {

  code_06E248:
    COP [gate_flag] ( #$8058 )
    COP [spawn_actor_head] ( @actor_06F1E6.code_06F4A1, #$0800 )
    COP [destroy_self]
    RTL 
} >
]