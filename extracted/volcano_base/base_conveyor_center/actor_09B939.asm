?BANK 09

?INCLUDE 'actor_0990F1'

---------------------------------------------

actor_09B939 [
  actor < #00, #00, #49, #00, #00, {

  code_09B93E:
    COP [branch_if_flag] ( #$80B1, &code_09B949 )
    COP [teleport_xy_facing] ( #01, #07, #03 )
} >
]

code_09B949 {
    COP [solid_on]
    COP [set_interact] ( &code_09B988 )

  code_09B94F:
    COP [branch_if_at_xy_facing] ( #01, #05, #FF, &code_09B95C )
    COP [branch_if_flag] ( #$8001, &code_09B967 )
}

code_09B95C {
    COP [wait_facing] ( &code_09B94F )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_09B94F
}

code_09B967 {
    COP [mask_input] ( #$FFF0 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$80B1 )
    COP [set_flag] ( #$0001 )
    COP [delay_frames] ( #$0008 )
    COP [unmask_input] ( #$FFF0 )
    COP [solid_on]
    BRA code_09B94F
}

code_09B988 {
    COP [branch_if_companions] ( #$0002, &actor_0990F1.code_09913B )
    COP [branch_if_flags] ( #$1093, #$00A0, &code_09B9B5 )
    COP [branch_if_flag] ( #$80B1, &code_09B9B0 )
    COP [branch_if_flag] ( #$80AC, &code_09B9A7 )
    COP [show_dialog] ( &string_09B9BA )
    RTL 
}

code_09B9A7 {
    COP [show_dialog] ( &string_09B9F6 )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_09B9B0 {
    COP [show_dialog] ( &string_09BA2C )
    RTL 
}

code_09B9B5 {
    COP [show_dialog] ( &string_09BA65 )
    RTL 
}

string_09B9BA `[DEF]This way! [N][PAU:14]The Toilet?[N][PAL:2]The Toilet[PAL:0] is down there![N]Don't get lost!![END]`

string_09B9F6 `[DEF]Where are you going?![N]A [PAU:1E][PAL:2]Stamp[PAL:0] on your hand?[N]OK, you can pass.[END]`

string_09BA2C `[DEF]When you're finished, go[N]back to your post. We're[N]shorthanded around here![END]`

string_09BA65 `[DEF]The Chief was being,[N]chased, and ran into the[N][PAL:2]Toilet[PAL:0] to get away.[N][DLY:9]... [PAU:1E][DLY:0]And?[END]`