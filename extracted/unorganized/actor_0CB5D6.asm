?BANK 0C

?INCLUDE 'actor_0CB4C4'

---------------------------------------------

actor_0CB5D6 [
  actor < #00, #00, #69, #00, #01, {

  code_0CB5DB:
    COP [branch_if_tile_at] ( #00, #00, #EE, &code_0CB5E5 )
    COP [destroy_self]
    RTL 
} >
]

code_0CB5E5 {
    COP [set_interact] ( &code_0CB5FB )

  code_0CB5E9:
    COP [yield]
    RTL 
}

code_0CB5EC {
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F900 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0CB5FB {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB51D )
    COP [choice_menu] ( #$0202, &code_list_0CB606 )
    RTL 
}

code_list_0CB606 [
  &code_0CB625   ;00
  &code_0CB60C   ;01
  &code_0CB625   ;02
]

code_0CB60C {
    COP [branch_if_flag] ( #$01A5, &code_0CB620 )
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55A )
    COP [set_resume] ( @code_0CB5EC )
    COP [mask_input] ( #$FFF0 )
    RTL 
}

code_0CB620 {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55C )
    RTL 
}

code_0CB625 {
    COP [show_dialog] ( &actor_0CB4C4.string_0CB55A )
    COP [set_resume] ( @code_0CB5E9 )
    RTL 
}