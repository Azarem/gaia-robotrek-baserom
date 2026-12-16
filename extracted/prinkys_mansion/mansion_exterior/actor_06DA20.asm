---------------------------------------------

actor_06DA20 [
  actor < #00, #00, #68, #00, #00, {

  code_06DA25:
    COP [gate_flag] ( #$81B9 )
    COP [set_tile] ( #17, #24, #FC )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0040 )
    COP [queue_sfx_2] ( #10 )
    COP [set_tile] ( #17, #24, #FD )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$81B9 )
    COP [destroy_self]
    RTL 
} >
]