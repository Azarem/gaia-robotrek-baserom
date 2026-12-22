?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_089633 [
  actor < #00, #00, #49, #00, #01, {

  code_089638:
    COP [solid_on]
    COP [set_interact] ( &code_089663 )
} >
]

code_08963E {
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #0C, #0A, #01, &code_08964E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08963E
}

code_08964E {
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_08963E )
    COP [show_dialog] ( &string_08967E )
    COP [set_flag] ( #$8001 )
    BRA code_08963E
}

code_089663 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_08966E )
    RTL 
}

string_08966E `[DEF]Hey, wait you turn![END]`

string_08967E `[DEF][N][DLY:9]..............[END]`