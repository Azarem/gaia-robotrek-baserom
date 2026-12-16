?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_088DF4 [
  actor < #00, #00, #49, #00, #00, {

  code_088DF9:
    COP [solid_on]
    COP [set_interact] ( &code_088E0C )

  code_088DFF:
    COP [mark_resume]
    COP [wait_facing] ( &code_088DFF )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_088DFF
} >
]

code_088E0C {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088E26 )
    COP [set_interact] ( &code_088E1B )
    RTL 
}

code_088E1B {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088E75 )
    RTL 
}

string_088E26 `[DEF]Do you know Dr.Akihabara?[N]Maybe it's him, maybe not.[N][PAL:2]The Blimp designer[PAL:0] is[N]around somewhere.[END]`

string_088E75 `[DEF]Where is he?[N]Hmmm... Maybe inside[N]the factory.[END]`