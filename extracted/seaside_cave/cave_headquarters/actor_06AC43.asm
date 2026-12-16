?BANK 06

?INCLUDE 'actor_06AC04'

---------------------------------------------

actor_06AC43 [
  actor < #00, #00, #69, #00, #01, {

  code_06AC48:
    COP [gate_flag] ( #$802D )
    COP [set_interact] ( &actor_06AC04.code_06AC14 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$802D, &code_06AC59 )
    RTL 
} >
]

code_06AC59 {
    COP [set_tile_at] ( #00, #$FD00 )
    COP [queue_sfx_3] ( #10 )
    COP [set_flag] ( #$8363 )
    COP [destroy_self]
    RTL 
}