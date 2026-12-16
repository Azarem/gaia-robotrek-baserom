?BANK 08

?INCLUDE 'actor_08A981'

---------------------------------------------

actor_08C2D9 [
  actor < #00, #00, #49, #00, #00, {

  code_08C2DE:
    COP [set_flag] ( #$0321 )
    COP [solid_on]
    COP [set_interact] ( &code_08C312 )

  code_08C2E8:
    COP [branch_if_flag] ( #$8004, &code_08C2F9 )
    COP [wait_facing] ( &code_08C2E8 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_08C2E8
} >
]

code_08C2F9 {
    LDA #$0100
    TRB $06
    COP [branch_if_flag] ( #$8006, &code_08C30B )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08C2F9
}

code_08C30B {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08C30B
}

code_08C312 {
    COP [branch_if_companions] ( #$0002, &actor_08A981.code_08AA68 )
    COP [switch_param] ( #08, #08, &code_08C323 )
    COP [show_dialog] ( &string_08C36A )
    RTL 
}

code_08C323 {
    COP [show_dialog] ( &string_08C32C )
    COP [set_flag] ( #$8002 )
    RTL 
}

string_08C32C `[DEF]Our scientists are proud[N]of this spaceship. It[N]will be hard to destroy.[END]`

string_08C36A `[DEF]No one from Choco[N]has ever been inside[N]the Fortress before...[N]I'm excited...[END]`