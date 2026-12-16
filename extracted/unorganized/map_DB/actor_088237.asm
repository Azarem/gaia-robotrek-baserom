?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_088237 [
  actor < #00, #00, #49, #80, #00, {

  code_08823C:
    COP [branch_if_flag] ( #$80D2, &code_088259 )
    COP [gate_flag_expr] ( #$40CE, #$00D3 )
    COP [solid_on]
    COP [set_interact] ( &code_088266 )

  code_08824E:
    COP [wait_facing] ( &code_08824E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08824E
} >
]

code_088259 {
    COP [teleport_xy_facing] ( #15, #09, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_088271 )
    BRA code_08824E
}

code_088266 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_08828B )
    RTL 
}

code_088271 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [branch_if_flag] ( #$00DC, &code_088282 )
    COP [show_dialog] ( &string_0882B7 )
    RTL 
}

code_088282 {
    COP [show_dialog] ( &string_0882BD )
    COP [set_flag] ( #$80DC )
    RTL 
}

string_08828B `[DEF]We can't get out because[N]of the Hacker guards.[N]What should we do?[END]`

string_0882B7 `[DEF][STR:@string_08834D][END]`

string_0882BD `[DEF][STR:@string_08834D][FIN]So listen - you know the[N]room back there with the[N]fireplace? There's[N]a [PAL:2]Dresser[PAL:0] there.[FIN]The Mayor's [PAL:2]Savings[PAL:0][N]are hidden there.[N]This is bribe money.[N]Use it well.[END]`

string_08834D `You've saved Rococo.[N]Thank you.[N]You've got a bright[N]future ahead of you.`