?INCLUDE 'actor_05F238'

---------------------------------------------

actor_0AB4CB [
  actor < #00, #00, #49, #00, #01, {

  code_0AB4D0:
    COP [set_sprite_priority] ( #30 )
    COP [set_interact] ( &code_0AB4E2 )
    COP [solid_on]

  loc_0AB4D9:
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0AB4D9
} >
]

code_0AB4E2 {
    COP [branch_if_companions] ( #$0002, &code_0AB534 )
    COP [branch_if_flags] ( #$23D1, #$0001, &code_0AB507 )
    COP [branch_if_flag] ( #$8005, &code_0AB52F )
    COP [branch_if_flag] ( #$81BE, &code_0AB539 )
    COP [show_dialog] ( &string_0AB559 )
    COP [choice_menu] ( #$0202, &code_list_0AB50C )
    RTL 
}

code_0AB507 {
    COP [show_dialog] ( &string_0AB619 )
    RTL 
}

code_list_0AB50C [
  &code_0AB525   ;00
  &code_0AB512   ;01
  &code_0AB525   ;02
]

code_0AB512 {
    COP [spend_gp] ( #$5000, &code_0AB52A )
    COP [show_dialog] ( &string_0AB657 )
    COP [set_flag] ( #$81BE )
    COP [set_flag] ( #$8005 )
    RTL 
}

code_0AB525 {
    COP [show_dialog] ( &string_0AB6A8 )
    RTL 
}

code_0AB52A {
    COP [show_dialog] ( &string_0AB6C4 )
    RTL 
}

code_0AB52F {
    COP [show_dialog] ( &string_0AB6EE )
    RTL 
}

code_0AB534 {
    COP [show_dialog] ( &string_0AB716 )
    RTL 
}

code_0AB539 {
    COP [show_dialog] ( &string_0AB6E8 )
    COP [choice_menu] ( #$0202, &code_list_0AB544 )
    RTL 
}

code_list_0AB544 [
  &code_0AB54A   ;00
  &code_0AB54F   ;01
  &code_0AB54A   ;02
]

code_0AB54A {
    COP [show_dialog] ( &string_0AB710 )
    RTL 
}

code_0AB54F {
    COP [load_shop_inventory] ( #74, #75, #76, #77, #69, #FF, #00 )
    RTL 
}

string_0AB559 `[DEF]What?[FIN][PAU:1E]I've spent all my money,[N]now I can't open my shop.[N][PAU:1E]I want to be ready when[N]the Mayor's house is done,[FIN]Maybe I can get [N][PAL:2]5000 GP[PAL:0] from[N]some kind person.[N][PAU:1E]Would anyone do that?[FIN]Would you loan[N]me some?[N] Sure I will.[N] No way.`

string_0AB619 `[DEF]You shouldn't make such[N]a cute woman worry.[N][PAU:1E]But looking at him,[N]he seems henpecked.[END]`

string_0AB657 `[CLR]Oh... [PAU:14]Really?![N][PAU:14]I'm moved by people's[N]kindness! Thank you![FIN] [NAM:0] handed over [N][PAL:2] 5000 GP[PAL:0]![END]`

string_0AB6A8 `[CLR]Ha ha. Just kidding.[N]Don't worry.[END]`

string_0AB6C4 `[CLR]Don't pretend. You don't[N]have that kind of money.[END]`

string_0AB6E8 `[DEF][STR:@actor_05F238.string_05F5F1]`

string_0AB6EE `[DEF]Come to the shop! I'll[N]treat you right![END]`

string_0AB710 `[CLR][STR:@actor_05F238.string_05F5A9][END]`

string_0AB716 `[DEF][STR:@actor_05F238.string_05F5C5][END]`