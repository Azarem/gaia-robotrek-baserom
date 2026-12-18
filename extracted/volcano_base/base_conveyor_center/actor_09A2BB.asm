?BANK 09

?INCLUDE 'actor_09A1DE'

---------------------------------------------

actor_09A2BB [
  actor < #00, #00, #49, #00, #00, {

  code_09A2C0:
    COP [repeat_begin] ( #$000A )
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A2E1 )
    COP [branch_if_near] ( #7F, #FC, #FF, #00, #01, &code_09A309 )
} >
]

code_09A2E1 {
    COP [repeat_yield]
    COP [repeat_begin] ( #$000A )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A304 )
    COP [branch_if_near] ( #7F, #00, #FF, #04, #01, &code_09A309 )
}

code_09A304 {
    COP [repeat_yield]
    JMP $&code_09A2C0
}

code_09A309 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &actor_09A1DE.string_09A293 )
    COP [request_map] ( #$0090, #04, #01, #16, #39 )
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}