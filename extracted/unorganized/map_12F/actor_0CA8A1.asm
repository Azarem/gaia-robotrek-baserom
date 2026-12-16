---------------------------------------------

actor_0CA8A1 [
  actor < #00, #00, #49, #00, #00, {

  code_0CA8A6:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [set_move_profile] ( #01 )
    COP [set_interact] ( &code_0CA8C7 )
    COP [solid_on]

  code_0CA8B5:
    COP [wait_facing] ( &code_0CA8B5 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0CA8B5
} >
]

code_0CA8C7 {
    COP [show_dialog] ( &string_0CA8CC )
    RTL 
}

string_0CA8CC `[DEF]Sometimes this place...[N][PAU:1E]Ah...[PAU:14]I tell you,[N]the real me is not a[N]Robot! It's tough![END]`