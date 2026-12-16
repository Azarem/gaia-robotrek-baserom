?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_088D2E [
  actor < #00, #00, #49, #00, #00, {

  code_088D33:
    COP [solid_on]
    COP [set_interact] ( &code_088D46 )

  code_088D39:
    COP [mark_resume]
    COP [wait_facing] ( &code_088D39 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_088D39
} >
]

code_088D46 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088D60 )
    COP [set_interact] ( &code_088D55 )
    RTL 
}

code_088D55 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088DAE )
    RTL 
}

string_088D60 `[DEF]Lots of blimps are made[N]in this factory too.[FIN]Everyone went to the [PAL:2]Tower[PAL:0][N]to plan strategy.[END]`

string_088DAE `[DEF]The [PAL:2]Tower [PAL:0]is on an[N]island far from here.[N]Because of the cliffs[N]ships can't dock there.[END]`