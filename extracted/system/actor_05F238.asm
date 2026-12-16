---------------------------------------------

actor_05F238 [
  actor < #00, #00, #49, #80, #00, {

  code_05F23D:
    COP [set_sprite_priority] ( #30 )
    COP [set_interact] ( &code_05F280 )
    COP [branch_if_flag] ( #$816F, &code_05F24E )
    COP [solid_on_at] ( #FB, #FE )
} >
]

code_05F24E {
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FF, #03, #01, #04, &code_05F26D )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$816F, &code_05F24E )
    COP [branch_if_at_xy_facing] ( #13, #13, #01, &code_05F274 )
    BRA code_05F24E
}

code_05F26D {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05F24E
}

code_05F274 {
    COP [branch_if_pad_clear] ( #$0800, &code_05F24E )
    COP [show_dialog] ( &string_05F549 )
    BRA code_05F24E
}

code_05F280 {
    COP [branch_if_companions] ( #$0002, &code_05F356 )
    COP [branch_if_map] ( #$0170, &code_05F2DD )
    COP [branch_if_map] ( #$00BB, &code_05F2DD )
    COP [branch_if_flag] ( #$816F, &code_05F2CC )
    COP [branch_if_flag] ( #$801D, &code_05F2A7 )
    COP [show_dialog] ( &string_05F35B )
    COP [set_flag] ( #$8015 )
    RTL 
}

code_05F2A7 {
    COP [set_flag] ( #$816F )
    COP [solid_off_at] ( #FB, #FE )
    COP [show_dialog] ( &string_05F3CD )
    COP [choice_menu] ( #$0202, &code_list_05F2BA )
    RTL 
}

code_list_05F2BA [
  &code_05F2C6   ;00
  &code_05F2C0   ;01
  &code_05F2C6   ;02
]

code_05F2C0 {
    COP [show_dialog] ( &string_05F4B3 )
    BRA code_05F24E
}

code_05F2C6 {
    COP [show_dialog] ( &string_05F4E8 )
    BRA code_05F24E
}

code_05F2CC {
    COP [branch_if_companions] ( #$0002, &code_05F356 )
    COP [show_dialog] ( &string_05F513 )
    COP [choice_menu] ( #$0202, &code_list_05F301 )
    RTL 
}

code_05F2DD {
    COP [branch_if_companions] ( #$0002, &code_05F356 )
    COP [branch_if_map] ( #$0170, &code_05F2F1 )
    COP [branch_if_flags] ( #$11C0, #$0117, &code_05F2FC )
}

code_05F2F1 {
    COP [show_dialog] ( &string_05F567 )
    COP [choice_menu] ( #$0202, &code_list_05F301 )
    RTL 
}

code_05F2FC {
    COP [show_dialog] ( &string_05F56D )
    RTL 
}

code_list_05F301 [
  &code_05F307   ;00
  &code_05F30C   ;01
  &code_05F307   ;02
]

code_05F307 {
    COP [show_dialog] ( &string_05F543 )
    RTL 
}

code_05F30C {
    COP [branch_if_map] ( #$0170, &code_05F34C )
    COP [branch_if_map] ( #$00BB, &code_05F332 )
    COP [branch_if_flag] ( #$81BE, &code_05F328 )
    COP [load_shop_inventory] ( #74, #75, #76, #77, #78, #00, #00 )
    RTL 
}

code_05F328 {
    COP [load_shop_inventory] ( #74, #75, #76, #77, #78, #FF, #00 )
    RTL 
}

code_05F332 {
    COP [branch_if_flag] ( #$81C0, &code_05F342 )
    COP [load_shop_inventory] ( #74, #75, #76, #77, #78, #01, #00 )
    RTL 
}

code_05F342 {
    COP [load_shop_inventory] ( #75, #76, #77, #6C, #6D, #00, #00 )
    RTL 
}

code_05F34C {
    COP [load_shop_inventory] ( #75, #76, #77, #70, #71, #01, #00 )
    RTL 
}

code_05F356 {
    COP [show_dialog] ( &string_05F5A3 )
    RTL 
}

string_05F35B `[DEF]Dr.Akihabara's son?[N]You're alone...[N]Your father was very[N]independent, too.[FIN]If you want anything[N]I'll give you a discount.[N]Your father's[N]always been good to me.[END]`

string_05F3CD `[DEF]Dr.Akihabara's son?[N]What?[FIN][PAU:1E]Want to invent things??[N][PAU:1E]Well, it's not that[N]simple.[FIN]Your father read[N]books, thought a lot,[N]and invented things.[FIN]He'd talk about[N][PAL:2]Combination[PAL:0],[N]then collect a bunch of[N]stuff and make something.[FIN]There's some junk in[N]the back. Do you want it?[N] Sure, I'll take it!![N] No thanks!`

string_05F4B3 `[CLR]Go in the back. There's[N]two capsules there.[N]Take them both.[END]`

string_05F4E8 `[CLR]OK. If you change[N]your mind, come back[N]and talk to me.[END]`

string_05F513 `[DEF]Dr.Akihabara's son?[N]What would you like?[N] I came to buy.[N] Just looking.`

string_05F543 `[CLR][STR:@string_05F5A9][END]`

string_05F549 `[DEF]Hey, don't come in the[N]back without permission.[END]`

string_05F567 `[DEF][STR:@string_05F5F1]`

string_05F56D `[DEF]I'm taking the day off,[N]it's too hot today.[N]Sorry to waste your time.[END]`

string_05F5A3 `[DEF][STR:@string_05F5C5][END]`

string_05F5A9 `OK.[N]Stay as long[N]as you want.`

string_05F5C5 `Oh, a mouse.[N]Sorry, I only do business[N]with humans.`

string_05F5F1 `What kid?[N]Do you need anything?[N] I came to buy.[N] Just looking.`