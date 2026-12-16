---------------------------------------------

actor_09B2D5 [
  actor < #00, #00, #49, #00, #00, {

  code_09B2DA:
    COP [gate_flag] ( #$80AD )
    COP [solid_on]
    COP [set_interact] ( &code_09B321 )

  code_09B2E4:
    COP [branch_if_flag] ( #$80AD, &code_09B2F5 )
    COP [wait_facing] ( &code_09B2E4 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_09B2E4
} >
]

code_09B2F5 {
    COP [solid_off]

  loc_09B2F7:
    COP [walk_to_y] ( #04, #01, #1B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09B2F7

  loc_09B304:
    COP [walk_to_x] ( #07, #01, #3D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09B304

  loc_09B311:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09B311

  loc_09B31E:
    COP [destroy_self]
    RTL 
}

code_09B321 {
    COP [branch_if_flag] ( #$80AF, &code_09B341 )
    COP [branch_if_flags] ( #$20A8, #$01B1, &code_09B338 )
    COP [show_dialog] ( &string_09B355 )
    COP [set_flag] ( #$81B1 )
    RTL 
}

code_09B338 {
    COP [show_dialog] ( &string_09B3AF )
    COP [set_flag] ( #$80AF )
    RTL 
}

code_09B341 {
    COP [branch_if_flag] ( #$80AE, &code_09B34C )
    COP [show_dialog] ( &string_09B4F5 )
    RTL 
}

code_09B34C {
    COP [show_dialog] ( &string_09B540 )
    COP [set_flag] ( #$80AD )
    RTL 
}

string_09B355 `[DEF]Another newcomer. Squeak![N]Lots of strangers around[N]here lately. This is our[N]turf, get out! Squeak![END]`

string_09B3AF `[DEF]No, no, 1000 times NO![N][PAU:14]... What? You were[N]human, and want to return[N]to human form? Squeak!?[FIN]Very strange. You're a[N]mouse too, why would you[N]want to be a human? Squeak![FIN]I will test you out![N]Squeak![FIN]In the [PAL:2]Lunchroom[FIN][PAL:0][PAL:2]Mouse Cleaning[N][PAL:0]is under way![N]Mice can't get in to[N]get food! Squeak![FIN]Go there and do something[N]to get some food. Squeak![N]I you fail, I won't[N]let you pass. Squeak![END]`

string_09B4F5 `[DEF]You haven't outwit the[N]Lunchroom guys? Squeak!?[N]You aren't really a[N]human! Squeak![END]`

string_09B540 `[DEF]What? You did it? You[N]tricked the Lunchroom[N]guys? Amazing![N]Let's eat! Squeak!![END]`