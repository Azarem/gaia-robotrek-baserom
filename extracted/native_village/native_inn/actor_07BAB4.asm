?BANK 07

?INCLUDE 'actor_07B409'
?INCLUDE 'actor_07CC9E'
?INCLUDE 'actor_07DD6B'

---------------------------------------------

actor_07BAB4 [
  actor < #00, #00, #49, #00, #00, {

  code_07BAB9:
    COP [solid_on]
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07BAF0 )
    COP [branch_if_flags] ( #$1088, #$0095, &code_07BADA )
    COP [set_interact] ( &code_07BB03 )

  code_07BACF:
    COP [wait_facing] ( &code_07BACF )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_07BACF
} >
]

code_07BADA {
    COP [set_interact] ( &code_07BB38 )

  code_07BADE:
    COP [wait_facing] ( &code_07BADE )
    COP [wander_rect] ( #00, #0C, #10, #1C )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07BADE
}

code_07BAF0 {
    COP [set_sprite_palette] ( #08 )
    COP [set_interact] ( &code_07BB48 )

  code_07BAF7:
    COP [wait_facing_anim] ( #0D, &code_07BAF7 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07BAF7
}

code_07BB03 {
    COP [branch_if_companions] ( #$0002, &actor_07B409.code_07B499 )
    COP [branch_if_flags] ( #$11C0, #$0116, &actor_07CC9E.code_07CD5E )
    COP [branch_if_flag] ( #$8095, &code_07BB43 )
    COP [branch_if_flags] ( #$2082, #$008D, &code_07BB24 )
    COP [show_dialog] ( &string_07BB57 )
    RTL 
}

code_07BB24 {
    COP [branch_if_flag] ( #$80BF, &code_07BB33 )
    COP [show_dialog] ( &string_07BBA0 )
    COP [set_flag] ( #$8083 )
    RTL 
}

code_07BB33 {
    COP [show_dialog] ( &string_07BC11 )
    RTL 
}

code_07BB38 {
    COP [branch_if_companions] ( #$0002, &actor_07B409.code_07B499 )
    COP [show_dialog] ( &string_07BCB7 )
    RTL 
}

code_07BB43 {
    COP [show_dialog] ( &string_07BCFF )
    RTL 
}

code_07BB48 {
    COP [branch_if_focus_id] ( #56, &code_07BB52 )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07BB52 {
    COP [show_dialog] ( &string_07BC69 )
    RTL 
}

string_07BB57 `[DEF]Here's where you sleep.[N]But only the lazy ones are[N]sleeping now. First[N]look around the forest![END]`

string_07BBA0 `[DEF]Did you see the whole[N]forest? Get some rest[N]today, tomorrow you'll[N]go to the Volcano![FIN]Your bed is over there ←.[N]Well, get some sleep.[N]Good night.[END]`

string_07BC11 `[DEF]Great weather again today![N]Today you'll go to the[N]Volcano. Your guide is[N]at the village gate.[END]`

string_07BC69 `[DEF]We're all mice. The[N]village is full of mice![N]The Shaman did it![N]Business has fallen off![END]`

string_07BCB7 `[DEF]It was the Shaman's orders[N]that you be sent to the[N]Volcano! I had nothing to[N]do with it![END]`

string_07BCFF `[DEF]Thank you! We'll treat[N]you well! Sleep[N]as much as you want![END]`