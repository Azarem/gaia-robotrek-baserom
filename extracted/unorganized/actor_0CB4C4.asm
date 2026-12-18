?BANK 0C

---------------------------------------------

actor_0CB4C4 [
  actor < #00, #00, #69, #00, #01, {

  code_0CB4C9:
    COP [branch_if_tile_at] ( #00, #00, #EC, &code_0CB4D3 )
    COP [destroy_self]
    RTL 
} >
]

code_0CB4D3 {
    COP [set_interact] ( &code_0CB4E9 )

  code_0CB4D7:
    COP [yield]
    RTL 
}

code_0CB4DA {
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F900 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0CB4E9 {
    COP [show_dialog] ( &string_0CB51D )
    COP [choice_menu] ( #$0202, &code_list_0CB4F4 )
    RTL 
}

code_list_0CB4F4 [
  &code_0CB513   ;00
  &code_0CB4FA   ;01
  &code_0CB513   ;02
]

code_0CB4FA {
    COP [branch_if_flag] ( #$0147, &code_0CB50E )
    COP [show_dialog] ( &string_0CB55A )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CB4DA )
    RTL 
}

code_0CB50E {
    COP [show_dialog] ( &string_0CB55C )
    RTL 
}

code_0CB513 {
    COP [show_dialog] ( &string_0CB55A )
    COP [set_resume] ( @code_0CB4D7 )
    RTL 
}

string_0CB51D `[DEF]A [PAL:2]Password[PAL:0] is needed.[N]Input Password?[N] Input.[N] Don't input.`

string_0CB55A `[DES]`

string_0CB55C `[CLR][N]Enter correctly, or[N]it won't open![END]`