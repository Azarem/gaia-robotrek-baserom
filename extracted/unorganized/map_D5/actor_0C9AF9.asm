---------------------------------------------

actor_0C9AF9 [
  actor < #00, #00, #49, #80, #00, {

  code_0C9AFE:
    COP [solid_on]
    COP [set_interact] ( &code_0C9B0F )

  code_0C9B04:
    COP [wait_facing] ( &code_0C9B04 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0C9B04
} >
]

code_0C9B0F {
    COP [branch_if_focus_id] ( #56, &code_0C9B1F )
    COP [branch_if_companions] ( #$0002, &code_0C9B1F )
    COP [show_dialog] ( &string_0C9C55 )
    RTL 
}

code_0C9B1F {
    COP [show_dialog] ( &string_0C9B46 )
    COP [choice_menu] ( #$0103, &code_list_0C9B2A )
    RTL 
}

code_list_0C9B2A [
  &code_0C9B32   ;00
  &code_0C9B37   ;01
  &code_0C9B41   ;02
  &code_0C9B32   ;03
]

code_0C9B32 {
    COP [show_dialog] ( &string_0C9BD1 )
    RTL 
}

code_0C9B37 {
    COP [load_shop_inventory] ( #68, #6B, #6C, #6E, #75, #01, #00 )
    RTL 
}

code_0C9B41 {
    COP [show_dialog] ( &string_0C9BE5 )
    RTL 
}

string_0C9B46 `[DF2]I'm the only mouse doing[N]business around here.[N]I sell junk! Squeak![FIN]What do you want? Squeak?[N] I came to buy, squeak![N] Just information, squeak![N] Just looking, squeak!`

string_0C9BD1 `[CLR]Come anytime! Squeak![END]`

string_0C9BE5 `[CLR]This tunnel leads to the[N]Mayor's house. Squeak![N]But there's a[N][PAL:2]locked door[PAL:0]. Squeak![FIN]The key is probably[N]somewhere in this tunnel.[N]You'll have to find it.[END]`

string_0C9C55 `[DF2]Squeak! Squeak![END]`