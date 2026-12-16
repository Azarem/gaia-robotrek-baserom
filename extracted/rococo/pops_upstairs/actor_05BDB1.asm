---------------------------------------------

actor_05BDB1 [
  actor < #00, #00, #49, #80, #00, {

  code_05BDB6:
    COP [branch_if_flag] ( #$8188, &code_05BDE1 )
    COP [gate_flag] ( #$8070 )
    COP [solid_on]
    COP [set_interact] ( &code_05BE02 )

  code_05BDC6:
    COP [branch_if_near] ( #7F, #FF, #03, #01, #04, &code_05BDDA )
    COP [wait_facing] ( &code_05BDC6 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA code_05BDC6
} >
]

code_05BDDA {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05BDC6
}

code_05BDE1 {
    COP [solid_on]
    COP [set_interact] ( &code_05BE1D )

  code_05BDE7:
    COP [branch_if_near] ( #7F, #FF, #03, #01, #04, &code_05BDFB )
    COP [wait_facing] ( &code_05BDE7 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_05BDE7
}

code_05BDFB {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05BDE7
}

code_05BE02 {
    COP [show_dialog] ( &string_05BE2D )
    COP [choice_menu] ( #$0202, &code_list_05BE0D )
    RTL 
}

code_list_05BE0D [
  &code_05BE18   ;00
  &code_05BE13   ;01
  &code_05BE18   ;02
]

code_05BE13 {
    COP [show_dialog] ( &string_05BEAA )
    RTL 
}

code_05BE18 {
    COP [show_dialog] ( &string_05BF23 )
    RTL 
}

code_05BE1D {
    COP [branch_if_companions] ( #$0002, &code_05BE28 )
    COP [show_dialog] ( &string_05BF4F )
    RTL 
}

code_05BE28 {
    COP [show_dialog] ( &string_05BFE2 )
    RTL 
}

string_05BE2D `[DEF]Where did you come from?[N]I'm glad.[N]My father sends away[N]everyone who comes here.[FIN]Will you listen[N]to my story?[N][PAL:0] Sure, I'll listen.[N] I don't want to hear it.`

string_05BEAA `[CLR]There's a guy I like, but[N]my father objects.[N]There's a feud between[N]his family and mine.[FIN].......[N]This kind of story must[N]be boring for you.[N]I'm sorry.[END]`

string_05BF23 `[CLR]... Of course. It[N]means nothing to you.[N]I'm sorry.[END]`

string_05BF4F `[DEF]I'm getting married soon.[N]I came here today for[N]a meeting to plan[N]the ceremony.[FIN]My father is happy, too.[N]Today he gave me[N]an heirloom [PAL:2]Jewel[PAL:0] as[N]a wedding present.[END]`

string_05BFE2 `[DEF]Mouse, I am so happy.[END]`