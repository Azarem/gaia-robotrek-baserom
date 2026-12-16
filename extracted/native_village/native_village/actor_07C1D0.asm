?BANK 07

?INCLUDE 'actor_07B409'
?INCLUDE 'actor_07CC9E'
?INCLUDE 'actor_07DD6B'
?INCLUDE 'village_relief_07B2DF'

---------------------------------------------

actor_07C1D0 [
  actor < #00, #00, #49, #00, #00, {

  code_07C1D5:
    COP [solid_on]
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07C1FD )
    COP [set_interact] ( &code_07C210 )

  code_07C1E3:
    COP [branch_if_flags] ( #$1116, #$0117, &village_relief_07B2DF )
    COP [wait_facing] ( &code_07C1E3 )
    COP [wander_rect] ( #0E, #13, #16, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07C1E3
} >
]

code_07C1FD {
    COP [set_sprite_palette] ( #08 )
    COP [set_interact] ( &code_07C249 )

  code_07C204:
    COP [wait_facing_anim] ( #0D, &code_07C204 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07C204
}

code_07C210 {
    COP [branch_if_companions] ( #$0002, &actor_07B409.code_07B499 )
    COP [branch_if_flags] ( #$11C0, #$0116, &actor_07CC9E.code_07CD5E )
    COP [branch_if_flag] ( #$80BC, &actor_07CC9E.code_07CD40 )
    COP [branch_if_flag] ( #$8095, &code_07C235 )
    COP [show_dialog] ( &string_07C268 )
    COP [choice_menu] ( #$0202, &code_list_07C258 )
    RTL 
}

code_07C235 {
    COP [branch_if_flag] ( #$80B6, &code_07C240 )
    COP [show_dialog] ( &string_07C491 )
    RTL 
}

code_07C240 {
    COP [show_dialog] ( &string_07C4E7 )
    COP [set_flag] ( #$83CA )
    RTL 
}

code_07C249 {
    COP [branch_if_focus_id] ( #56, &code_07C253 )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07C253 {
    COP [show_dialog] ( &string_07C3ED )
    RTL 
}

code_list_07C258 [
  &code_07C263   ;00
  &code_07C25E   ;01
  &code_07C263   ;02
]

code_07C25E {
    COP [show_dialog] ( &string_07C2AE )
    RTL 
}

code_07C263 {
    COP [show_dialog] ( &string_07C3A2 )
    RTL 
}

string_07C268 `[DEF]I know the legend of the[N]island. Want to hear it?[N] Sure, tell me.[N] No, thanks.`

string_07C2AE `[CLR]Long ago a Deity[N]landed on this island.[N]Fire couldn't burn him.[N]Spears couldn't harm him.[FIN]The Volcano troubled the[N]people with earthquakes[N]and ash. He went into[N]the Volcano, and tamed it![FIN]Only the village Elder[N]knows where he is now.[N]But he'll save us[N]again if we're troubled.[END]`

string_07C3A2 `[CLR]If you listen, shame for[N]an hour. If you don't,[N]shame for a lifetime![N]Come any time![END]`

string_07C3ED `[DEF]The Shaman used a strange[N]light to turn us into[N]mice![FIN]He's gone to ask the[N]Elder where the Deity is![FIN]He is a bad man! If he[N]finds out where the Deity[N]is.... Use the Deity,[N]save the Elder![END]`

string_07C491 `[DEF]The village legend says[N]that a messenger will come[N]to save the village, and[N]will earn the treasure.[END]`

string_07C4E7 `[DEF]I saw it! A strange man[N]fled to a hidden bay[N]behind the Volcano.[FIN]Then he rode a strange[N]boat out of the bay![END]`