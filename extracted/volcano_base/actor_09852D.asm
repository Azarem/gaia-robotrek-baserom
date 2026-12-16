---------------------------------------------

actor_09852D [
  actor < #00, #00, #69, #00, #01, {

  code_098532:
    COP [set_interact] ( &code_09855A )
    COP [branch_if_flag] ( #$0176, &code_098553 )

  loc_09853C:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8176, &code_098545 )
    RTL 
} >
]

code_098545 {
    COP [set_tile_at] ( #00, #$F000 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$0176, &code_098553 )
    RTL 
}

code_098553 {
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_09853C
}

code_09855A {
    COP [queue_player_script] ( #01, &code_098560 )
    RTL 
}

code_098560 {
    COP [queue_sfx_3] ( #0F )
    COP [branch_if_flag] ( #$8176, &code_098574 )
    COP [set_flag] ( #$8176 )
    COP [set_tile_at] ( #00, #$F000 )
    BRA loc_09853C
}

code_098574 {
    COP [set_flag] ( #$0176 )
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_09853C
}