---------------------------------------------

actor_068B86 [
  actor < #00, #00, #49, #00, #01, {

  code_068B8B:
    COP [gate_flag] ( #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_068BC7 )

  loc_068B95:
    COP [branch_if_flag] ( #$8002, &code_068BA2 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA loc_068B95
} >
]

code_068BA2 {
    COP [set_anim_spd] ( #01, #3C )
    COP [wait_anim_frames]
    COP [solid_off]

  loc_068BAA:
    COP [walk_to_x] ( #07, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_068BAA

  loc_068BB7:
    COP [walk_to_y] ( #04, #01, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_068BB7

  loc_068BC4:
    COP [destroy_self]
    RTL 
}

code_068BC7 {
    COP [show_dialog] ( &string_068BCC )
    RTL 
}

string_068BCC `[DEF]Wah-a-a-a-ah.[N]It's[PAL:2] Carl[PAL:0]'s fault [N]this happened.[FIN]He went looking[N]for the [N][PAL:2]Hacker's Headquarters.[PAL:0][FIN]We shouldn't have[N]listened to his stories.[N][N]Gyaaaaaaaaah![END]`