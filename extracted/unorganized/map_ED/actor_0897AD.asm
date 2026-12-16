?BANK 08

?INCLUDE 'actor_089691'

---------------------------------------------

actor_0897AD [
  actor < #00, #00, #49, #00, #00, {

  code_0897B2:
    COP [gate_flag] ( #$80E2 )
    COP [solid_on]
    COP [branch_if_flag] ( #$80E1, &code_0897E6 )
    COP [set_interact] ( &code_0897ED )

  code_0897C2:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0897D5 )
    COP [wait_facing] ( &code_0897C2 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_0897C2
} >
]

code_0897D5 {
    COP [mark_resume]
    COP [branch_if_flags] ( #$2002, #$0003, &code_0897E6 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0897D5
}

code_0897E6 {
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0897E6
}

code_0897ED {
    COP [branch_if_companions] ( #$0002, &actor_089691.code_0896E9 )
    COP [show_dialog] ( &string_089805 )
    COP [set_interact] ( &code_0897FC )
    RTL 
}

code_0897FC {
    COP [show_dialog] ( &string_08982C )
    COP [set_interact] ( &code_0897ED )
    RTL 
}

string_089805 `[DEF]Wow, it's been a[N]long time since I've[N]eaten crab.[END]`

string_08982C `[DEF]Crab and hot tea when[N]it snows... sigh...[END]`