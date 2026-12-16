---------------------------------------------

actor_0CE1D1 [
  actor < #00, #00, #69, #80, #00, {

  code_0CE1D6:
    COP [set_interact] ( &code_0CE1FE )
    COP [branch_if_flag] ( #$01AF, &code_0CE1F7 )

  loc_0CE1E0:
    COP [mark_resume]
    COP [branch_if_flag] ( #$81AF, &code_0CE1E9 )
    RTL 
} >
]

code_0CE1E9 {
    COP [set_tile_at] ( #00, #$F000 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$01AF, &code_0CE1F7 )
    RTL 
}

code_0CE1F7 {
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_0CE1E0
}

code_0CE1FE {
    COP [queue_sfx_3] ( #0F )
    COP [queue_player_script] ( #01, &code_0CE207 )
    RTL 
}

code_0CE207 {
    COP [branch_if_flag] ( #$81AF, &code_0CE218 )
    COP [set_flag] ( #$81AF )
    COP [set_tile_at] ( #00, #$F000 )
    BRA loc_0CE1E0
}

code_0CE218 {
    COP [set_flag] ( #$01AF )
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_0CE1E0
}