?BANK 0C

?INCLUDE 'actor_0CB4C4'

---------------------------------------------

actor_0CB57D [
  actor < #00, #00, #69, #00, #01, {

  code_0CB582:
    COP [branch_if_tile_at] ( #00, #00, #ED, &code_0CB58C )
    COP [destroy_self]
    RTL 
} >
]

code_0CB58C {
    COP [set_interact] ( &code_0CB5A2 )

  code_0CB590:
    COP [yield]
    RTL 
}

code_0CB593 {
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F900 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0CB5A2 {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB51D )
    COP [choice_menu] ( #$0202, &code_list_0CB5AD )
    RTL 
}

code_list_0CB5AD [
  &code_0CB5CC   ;00
  &code_0CB5B3   ;01
  &code_0CB5CC   ;02
]

code_0CB5B3 {
    COP [branch_if_flag] ( #$01A4, &code_0CB5C7 )
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55A )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CB593 )
    RTL 
}

code_0CB5C7 {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55C )
    RTL 
}

code_0CB5CC {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55A )
    COP [set_resume] ( @code_0CB590 )
    RTL 
}