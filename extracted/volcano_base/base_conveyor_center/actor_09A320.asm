?BANK 09

?INCLUDE 'actor_09A1DE'

---------------------------------------------

actor_09A320 [
  actor < #00, #00, #49, #00, #00, {

  code_09A325:
    COP [repeat_begin] ( #$0003 )
    COP [solid_on_at] ( #00, #01 )
    COP [set_anim_vy] ( #04, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #FF )
    COP [branch_if_companions] ( #$0002, &code_09A346 )
    COP [branch_if_near] ( #7F, #FF, #00, #01, #04, &code_09A3B4 )
} >
]

code_09A346 {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0006 )
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A369 )
    COP [branch_if_near] ( #7F, #FC, #FF, #00, #01, &code_09A3B4 )
}

code_09A369 {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )
    COP [solid_on_at] ( #00, #FF )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #01 )
    COP [branch_if_companions] ( #$0002, &code_09A38C )
    COP [branch_if_near] ( #7F, #FF, #FC, #01, #00, &code_09A3B4 )
}

code_09A38C {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0006 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A3AF )
    COP [branch_if_near] ( #7F, #00, #FF, #04, #01, &code_09A3B4 )
}

code_09A3AF {
    COP [repeat_yield]
    JMP $&code_09A325
}

code_09A3B4 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &actor_09A1DE.string_09A293 )
    COP [request_map] ( #$0090, #04, #01, #16, #39 )
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}