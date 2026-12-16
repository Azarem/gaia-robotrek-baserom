---------------------------------------------

actor_0AB1B9 [
  actor < #00, #00, #49, #00, #00, {

  code_0AB1BE:
    COP [set_interact] ( &code_0AB1E8 )

  code_0AB1C2:
    COP [mark_resume]
    COP [solid_on]
    COP [wait_facing] ( &code_0AB1C2 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_0AB1C2

  code_0AB1D1:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AB1D5:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #0B, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AB1D5

  loc_0AB1E2:
    INX 
    LDA ($02), Y
    MVP #$80, #$DA
} >
]

code_0AB1E8 {
    COP [branch_if_companions] ( #$0002, &code_0AB221 )
    COP [branch_if_focus_id] ( #56, &code_0AB1F8 )
    COP [show_dialog] ( &string_0AB22B )
    RTL 
}

code_0AB1F8 {
    COP [branch_if_flag] ( #$8188, &code_0AB21C )
    COP [branch_if_flag] ( #$8105, &code_0AB209 )
    COP [show_dialog] ( &string_0AB23A )
    RTL 
}

code_0AB209 {
    COP [branch_if_flag] ( #$8114, &code_0AB217 )
    COP [show_dialog] ( &string_0AB289 )
    COP [set_flag] ( #$8114 )
}

code_0AB217 {
    COP [show_dialog] ( &string_0AB2CB )
    RTL 
}

code_0AB21C {
    COP [show_dialog] ( &string_0AB317 )
    RTL 
}

code_0AB221 {
    COP [show_dialog] ( &string_0AB233 )
    COP [set_resume] ( @code_0AB1D1 )
    RTL 
}

string_0AB22B `[DEF][N]Meow![END]`

string_0AB233 `[DEF]Hmmm![END]`

string_0AB23A `[DEF]You speak Cat? Meow!?[N]I'm surprised. If my[N]master spoke cat, I could[N]ask for food. Meow![END]`

string_0AB289 `[DEF]I'm sorry for my master.[N]It seems the [PAL:2]Mouse[PAL:0][N]did it. Meow![N]I'll get him! Meow![NXT]`

string_0AB2CB `[DEF]There's a [PAL:2]mouse hole[N]between drawers [PAL:0]Meow.[N]The mice come out when[N]no one's there. Meow![END]`

string_0AB317 `[DEF]I glad my master is well.[N]I was worried. Meow.[END]`