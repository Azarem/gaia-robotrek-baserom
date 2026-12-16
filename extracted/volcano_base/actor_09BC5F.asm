---------------------------------------------

actor_09BC5F [
  actor < #00, #00, #68, #00, #00, {

  loc_09BC64:
    COP [yield]
    COP [branch_if_flag] ( #$8001, &code_09BC6E )
    BRA loc_09BC64
} >
]

code_09BC6E {
    COP [delay_frames] ( #$0010 )
    COP [queue_sfx_2] ( #05 )
    COP [delay_frames] ( #$0020 )
    BRA loc_09BC64
}