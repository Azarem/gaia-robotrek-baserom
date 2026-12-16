?BANK 06

?INCLUDE 'actor_06CF8C'

---------------------------------------------

actor_06CF62 [
  actor < #00, #00, #69, #00, #01, {

  code_06CF67:
    COP [set_interact] ( &actor_06CF8C.code_06CFA4 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$806A, &code_06CF74 )
    RTL 
} >
]

code_06CF74 {
    COP [set_tile_at] ( #00, #$FD00 )
    COP [destroy_self]
    RTL 
}