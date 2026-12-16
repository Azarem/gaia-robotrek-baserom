?BANK 08

?INCLUDE 'actor_08A981'

---------------------------------------------

actor_08C457 [
  actor < #00, #00, #49, #00, #00, {

  code_08C45C:
    COP [solid_on]
    COP [set_interact] ( &code_08C499 )

  code_08C462:
    COP [branch_if_flag] ( #$8004, &code_08C473 )
    COP [wait_facing] ( &code_08C462 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08C462
} >
]

code_08C473 {
    LDA #$0100
    TRB $06
    COP [branch_if_flag] ( #$8006, &code_08C485 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08C473
}

code_08C485 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$032E )
    COP [queue_sfx_2] ( #05 )
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    BRA code_08C485
}

code_08C499 {
    COP [branch_if_companions] ( #$0002, &actor_08A981.code_08AA68 )
    COP [show_dialog] ( &string_08C4A8 )
    COP [set_flag] ( #$8001 )
    RTL 
}

string_08C4A8 `[DEF]We'll close in on the[N]Fortress in high-speed[N]Warp. You can't use the[N]bathroom in Warp.[END]`