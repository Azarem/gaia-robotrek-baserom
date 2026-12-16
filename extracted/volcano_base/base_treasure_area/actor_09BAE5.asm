?BANK 09

?INCLUDE 'actor_0990F1'

---------------------------------------------

actor_09BAE5 [
  actor < #00, #00, #49, #00, #00, {

  code_09BAEA:
    COP [solid_on]
    COP [set_interact] ( &code_09BAFD )

  code_09BAF0:
    COP [mark_resume]
    COP [wait_facing] ( &code_09BAF0 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_09BAF0
} >
]

code_09BAFD {
    COP [branch_if_companions] ( #$0002, &actor_0990F1.code_09913B )
    COP [switch_param] ( #02, #02, &code_09BB0E )
    COP [show_dialog] ( &string_09BB13 )
    RTL 
}

code_09BB0E {
    COP [show_dialog] ( &string_09BB59 )
    RTL 
}

string_09BB13 `[DEF]In here the Lab's[N][PAL:2]R & D Money [PAL:0]is kept.[N]We keep a close eye on it.[N][PAU:1E]Hey![END]`

string_09BB59 `[DEF]I've been ordered not[N]to let anyone in, and[N]that includes you.[N]Now get out of here![END]`