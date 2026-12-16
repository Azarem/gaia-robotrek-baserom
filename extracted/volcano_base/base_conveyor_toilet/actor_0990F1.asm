?BANK 09

---------------------------------------------

actor_0990F1 [
  actor < #00, #00, #49, #00, #00, {

  code_0990F6:
    COP [gate_flag] ( #$0093 )
    COP [solid_on]
    COP [set_interact] ( &code_09912C )

  code_099100:
    COP [branch_if_in_rect] ( #7F, #$060C, #$060E, &code_09911B )
    COP [wait_facing] ( &code_099100 )
    COP [wander_rect] ( #01, #0D, #08, #0B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_099100
} >
]

code_09911B {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0800, &code_099100 )
    COP [show_dialog] ( &string_0991DC )
    BRA code_099100
}

code_09912C {
    COP [branch_if_companions] ( #$0002, &code_09913B )
    COP [show_dialog] ( &string_099140 )
    COP [set_flag] ( #$80A3 )
    RTL 
}

code_09913B {
    COP [show_dialog] ( &string_0991BB )
    RTL 
}

string_099140 `[DEF]What? The Director? Look[N]in the [PAL:2]Exec.Toilet[PAL:0], [N]maybe he's there.[FIN]What? Kotetsu?[N]The cleaning person is at[N]lunch, try the[N][PAL:2]Lunchroom[PAL:0].[END]`

string_0991BB `[DEF]Lots of mice around[N]here lately...[END]`

string_0991DC `[DEF]That's the garbage chute.[N]Don't fall in there.[END]`