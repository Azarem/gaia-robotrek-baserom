?BANK 07

?INCLUDE 'actor_07B409'
?INCLUDE 'actor_07C6B3'
?INCLUDE 'actor_07DD6B'
?INCLUDE 'village_relief_07B2DF'

---------------------------------------------

actor_07B5C5 [
  actor < #00, #00, #49, #20, #00, {

  code_07B5CA:
    COP [branch_if_flags] ( #$11C0, #$0116, &code_07B608 )
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07B60E )
    COP [set_interact] ( &code_07B621 )

  code_07B5DE:
    COP [wait_facing] ( &code_07B5DE )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1084, #$0095, &code_07B5F1 )
    BRA code_07B5DE
} >
]

code_07B5F1 {
    COP [set_interact] ( &code_07B640 )

  code_07B5F5:
    COP [branch_if_flags] ( #$1116, #$0117, &village_relief_07B2DF )
    COP [wait_facing] ( &code_07B5F5 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_07B5F5
}

code_07B608 {
    COP [set_interact] ( &code_07B655 )
    BRA code_07B5F5
}

code_07B60E {
    COP [set_sprite_palette] ( #08 )
    COP [set_interact] ( &code_07B665 )

  code_07B615:
    COP [wait_facing_anim] ( #0D, &code_07B615 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07B615
}

code_07B621 {
    COP [branch_if_companions] ( #$0002, &actor_07C6B3.code_07C772 )
    COP [branch_if_flag] ( #$8095, &code_07B64B )
    COP [show_dialog] ( &string_07B674 )
    COP [set_interact] ( &code_07B63B )
    COP [set_resume] ( @code_07B5F5 )
    RTL 
}

code_07B63B {
    COP [show_dialog] ( &string_07B6A0 )
    RTL 
}

code_07B640 {
    COP [branch_if_companions] ( #$0002, &actor_07B409.code_07B499 )
    COP [show_dialog] ( &string_07B6CE )
    RTL 
}

code_07B64B {
    COP [show_dialog] ( &string_07B74D )
    COP [set_resume] ( @code_07B5F5 )
    RTL 
}

code_07B655 {
    COP [branch_if_flag] ( #$8116, &code_07B660 )
    COP [show_dialog] ( &string_07B77E )
    RTL 
}

code_07B660 {
    COP [show_dialog] ( &string_07B7AE )
    RTL 
}

code_07B665 {
    COP [branch_if_focus_id] ( #56, &code_07B66F )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07B66F {
    COP [show_dialog] ( &string_07B709 )
    RTL 
}

string_07B674 `[DEF]Welcome! We're glad[N]you've come! This is[N]a welcome dance![END]`

string_07B6A0 `[DEF]Don't talk so much![N]I can't concentrate![N]Now I'm out of step![END]`

string_07B6CE `[DEF]This is a protective[N]dance. People shouldn't[N]come back from[N]the other side![END]`

string_07B709 `[DEF]It's terrible![N]Everyone's been changed[N]to mice![FIN]Mice can't dance![N]What will I do?![END]`

string_07B74D `[DEF]You're a messenger of[N]the Deity! This is[N]a Praise Dance!![END]`

string_07B77E `[DEF]This is a rain Dance![N]It's hard to dance when[N]it's so hot![END]`

string_07B7AE `[DEF]It's raining! This is a[N]celebration dance![END]`