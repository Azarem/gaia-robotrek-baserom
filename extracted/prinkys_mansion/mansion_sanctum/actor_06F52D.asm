---------------------------------------------

actor_06F52D [
  actor < #00, #00, #49, #00, #00, {

  code_06F532:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [set_move_profile] ( #01 )
    COP [set_interact] ( &code_06F553 )
    COP [solid_on]

  code_06F541:
    COP [wait_facing] ( &code_06F541 )
    COP [wander_rect] ( #26, #27, #05, #08 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_06F541
} >
]

code_06F553 {
    COP [show_dialog] ( &string_06F56A )
    COP [set_interact] ( &code_06F55C )
    RTL 
}

code_06F55C {
    COP [show_dialog] ( &string_06F5E3 )
    COP [set_interact] ( &code_06F565 )
    RTL 
}

code_06F565 {
    COP [show_dialog] ( &string_06F635 )
    RTL 
}

string_06F56A `[DEF]Time is displaced in[N]this house. My master[N]is so upset about[N]it he can't rest.[FIN]There is a mysterious[N]power in the stone[N]hidden in the doll.[END]`

string_06F5E3 `[DEF]There are monsters who[N]are not defeated by skill[N]or sword. It's dangerous[N]to get close to them.[END]`

string_06F635 `[DEF]You look like the[N]person who made me.[N]My master took me in[N]years ago.[FIN]My master taught me[N]to speak.[N]So I protect him here.[END]`