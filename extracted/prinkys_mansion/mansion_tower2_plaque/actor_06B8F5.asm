---------------------------------------------

actor_06B8F5 [
  actor < #00, #00, #68, #00, #00, {

  code_06B8FA:
    COP [gate_flag] ( #$0185 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [start_screen_effect_vy] ( #01, #01, #20, #01 )
    COP [set_flag] ( #$0185 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]