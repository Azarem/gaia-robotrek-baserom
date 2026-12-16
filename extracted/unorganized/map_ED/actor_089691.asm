?BANK 08

---------------------------------------------

actor_089691 [
  actor < #00, #00, #49, #00, #00, {

  code_089696:
    COP [gate_flag] ( #$80E2 )
    COP [solid_on]
    COP [branch_if_flag] ( #$80E1, &code_0896CA )
    COP [set_interact] ( &code_0896D1 )

  code_0896A6:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0896B9 )
    COP [wait_facing] ( &code_0896A6 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_0896A6
} >
]

code_0896B9 {
    COP [mark_resume]
    COP [branch_if_flags] ( #$2002, #$0003, &code_0896CA )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0896B9
}

code_0896CA {
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0896CA
}

code_0896D1 {
    COP [branch_if_companions] ( #$0002, &code_0896E9 )
    COP [show_dialog] ( &string_0896EE )
    COP [set_interact] ( &code_0896E0 )
    RTL 
}

code_0896E0 {
    COP [show_dialog] ( &string_089737 )
    COP [set_interact] ( &code_0896D1 )
    RTL 
}

code_0896E9 {
    COP [show_dialog] ( &string_08978C )
    RTL 
}

string_0896EE `[DEF]Someone called you here[N]for the execution?[N]You'd better take a seat,[N]it's about to start.[END]`

string_089737 `[DEF]Today we execute our[N]original leader, the crab.[FIN]Everybody's looking[N]forward to eating crab.[END]`

string_08978C `[DEF]We don't have anything[N]for you! Go away![END]`