?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_089DFB [
  actor < #00, #00, #49, #00, #00, {

  code_089E00:
    COP [branch_if_flag] ( #$80E4, &code_089E4E )
    COP [teleport_xy_facing] ( #07, #04, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_089E61 )
} >
]

code_089E11 {
    COP [wait_facing] ( &code_089E11 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_089E11
}

code_089E1C {
    COP [branch_if_in_rect] ( #FF, #$0308, #$0308, &code_089E2C )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_089E1C
}

code_089E2C {
    COP [yield]
    COP [check_tile_down]
    LDA $30
    BNE code_089E2C
    COP [mask_input] ( #$FF50 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [set_flag] ( #$80E4 )
    COP [unmask_input] ( #$FF50 )
}

code_089E4E {
    COP [solid_on]
    COP [set_interact] ( &code_089E7B )
}

code_089E54 {
    COP [mark_resume]
    COP [wait_facing] ( &code_089E54 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_089E54
}

code_089E61 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [branch_if_focus_id] ( #5E, &code_089E71 )
    COP [show_dialog] ( &string_089E86 )
    RTL 
}

code_089E71 {
    COP [show_dialog] ( &string_089ED9 )
    COP [set_resume] ( @code_089E1C )
    RTL 
}

code_089E7B {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_089F0D )
    RTL 
}

string_089E86 `[DEF]Ahead the [PAL:2]latest Blimp[PAL:0][N]is being developed.[N]Only [PAL:2]Leaders [PAL:0]Class Level[N]can get in.[END]`

string_089ED9 `[DEF]What?[N][PAU:14]Oh, you're a leader![N]I'm very sorry.[N]Please, go on in.[END]`

string_089F0D `[DEF]The Leaders are[N]very young, but[N]I admire them.[END]`