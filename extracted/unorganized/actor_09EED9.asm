?INCLUDE 'actor_04DB88'

---------------------------------------------

actor_09EED9 [
  actor < #00, #00, #48, #00, #00, {

  code_09EEDE:
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [branch_if_map] ( #$015A, &code_09EEF7 )

  loc_09EEEA:
    COP [gate_flag] ( #$8187 )
    COP [solid_on]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    BRA loc_09EEEA
} >
]

code_09EEF7 {
    COP [gate_flag] ( #$0123 )
    COP [solid_on]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8007, &code_09EF0A )
    BRA code_09EEF7
}

code_09EF0A {
    COP [play_music_fade] ( #01 )
    COP [spawn_render_head] ( @actor_04DB88.code_04DBCC, #$2800 )
    COP [spawn_render_child_flags] ( @actor_04DB88.code_04DBEB, #$2800 )

  loc_09EF1B:
    COP [queue_sfx_2] ( #0C )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    BRA loc_09EF1B
}