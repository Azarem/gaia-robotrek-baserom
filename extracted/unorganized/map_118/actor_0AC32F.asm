?BANK 0A

?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0AC32F [
  actor < #00, #00, #49, #00, #00, {

  code_0AC334:
    COP [gate_flag] ( #$80E5 )
    COP [solid_on]
    COP [set_interact] ( &code_0AC368 )
    COP [solid_on_at] ( #FE, #00 )
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #01, #00 )
} >
]

code_0AC34A {
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #01, #$3612, #$361C, &code_0AC35C )
    BRA code_0AC34A
}

code_0AC35C {
    COP [branch_if_pad_clear] ( #$0800, &code_0AC34A )
    COP [show_dialog] ( &string_0AC373 )
    BRA code_0AC34A
}

code_0AC368 {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0AC373 )
    RTL 
}

string_0AC373 `[DEF]Blackmore will be[N]speaking soon.[N]Line up quietly![END]`