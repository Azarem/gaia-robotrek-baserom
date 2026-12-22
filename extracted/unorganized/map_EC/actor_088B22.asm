?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_088B22 [
  actor < #00, #00, #49, #00, #02, {

  code_088B27:
    COP [branch_if_flags] ( #$10DE, #$00E0, &code_088B83 )
    COP [branch_if_flags] ( #$10DD, #$00E0, &code_088B62 )
    COP [branch_if_flags] ( #$10E2, #$00E0, &code_088B4B )
    COP [gate_flag] ( #$80E0 )
    COP [set_interact] ( &code_088BB9 )
    COP [solid_on]
    BRA code_088BAC
} >
]

code_088B4B {
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #0C, #06 )
    COP [teleport_xy_facing] ( #0D, #09, #01 )
    COP [set_interact] ( &code_088BC4 )
    COP [solid_on]
    BRA code_088BAC
}

code_088B62 {
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #0C, #06 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #0F, #06 )
    COP [teleport_xy_facing] ( #10, #09, #01 )
    COP [set_interact] ( &code_088BC4 )
    COP [solid_on]
    BRA code_088BAC
}

code_088B83 {
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #0C, #06 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #0F, #06 )
    STZ $30
    COP [redraw_tile_rows] ( #10, #02, #09, #06, #12, #06 )
    COP [teleport_xy_facing] ( #13, #09, #01 )
    COP [set_interact] ( &code_088BC4 )
    COP [solid_on]
}

code_088BAC {
    COP [mark_resume]
    COP [wait_facing] ( &code_088BAC )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_088BAC
}

code_088BB9 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088BCF )
    RTL 
}

code_088BC4 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088C15 )
    RTL 
}

string_088BCF `[DEF]This is the Hacker Air[N]Base. But the planes are[N]all gone, so everyone's[N]got free time.[END]`

string_088C15 `[DEF]I've got lots of free time[N]so I made some more.[END]`