?BANK 06

---------------------------------------------

actor_06C337 [
  actor < #00, #00, #69, #00, #01, {

  code_06C33C:
    COP [set_interact] ( &code_06C356 )
    COP [gate_flag] ( #$8349 )
    COP [yield]
    RTL 
} >
]

code_06C347 {
    COP [set_tile_at] ( #00, #$F100 )
    COP [queue_sfx_3] ( #0F )
    COP [set_flag] ( #$8349 )
    COP [destroy_self]
    RTL 
}

code_06C356 {
    COP [queue_player_script] ( #01, &code_06C347 )
    RTL 
}

code_06C35C {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #0F )
    COP [delay_frames] ( #$0010 )
    COP [queue_sfx_2] ( #10 )
    COP [unmask_input] ( #$FFF0 )
    COP [return]
}