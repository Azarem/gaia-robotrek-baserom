?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_088C3B [
  actor < #00, #00, #49, #00, #00, {

  code_088C40:
    COP [solid_on]
    COP [set_interact] ( &code_088C53 )

  code_088C46:
    COP [mark_resume]
    COP [wait_facing] ( &code_088C46 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_088C46
} >
]

code_088C53 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088C6D )
    COP [set_interact] ( &code_088C62 )
    RTL 
}

code_088C62 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088CF2 )
    RTL 
}

string_088C6D `[DEF]I was a Blimp repairman,[N]but the Hackers kidnapped[N]me and brought[N]me here.[FIN][PAL:2]If you oppose them,[N]they erase your memory.[PAL:0][N]That's what I've heard,[N]so I just do my job.[END]`

string_088CF2 `[DEF][PAL:2]Memory loss[PAL:0][N]would be awful. There[N]are people I don't[N]want to forget.[END]`