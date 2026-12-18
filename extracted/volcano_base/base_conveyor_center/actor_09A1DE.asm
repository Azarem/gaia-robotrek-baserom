?BANK 09

---------------------------------------------

actor_09A1DE [
  actor < #00, #00, #49, #00, #00, {

  code_09A1E3:
    COP [rng_tick]
    LDA $052A
    AND #$0007
    STA $0E

  code_09A1ED:
    COP [repeat_begin] ( #$0005 )
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A20E )
    COP [branch_if_near] ( #7F, #FC, #FF, #00, #01, &code_09A27C )
} >
]

code_09A20E {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0005 )
    COP [solid_on_at] ( #00, #01 )
    COP [set_anim_vy] ( #04, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #FF )
    COP [branch_if_companions] ( #$0002, &code_09A231 )
    COP [branch_if_near] ( #7F, #FF, #00, #01, #04, &code_09A27C )
}

code_09A231 {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0005 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [branch_if_companions] ( #$0002, &code_09A254 )
    COP [branch_if_near] ( #7F, #00, #FF, #04, #01, &code_09A27C )
}

code_09A254 {
    COP [repeat_yield]
    COP [repeat_begin] ( #$0005 )
    COP [solid_on_at] ( #00, #FF )
    COP [set_anim_vy] ( #05, #12 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #01 )
    COP [branch_if_companions] ( #$0002, &code_09A277 )
    COP [branch_if_near] ( #7F, #FF, #FC, #01, #00, &code_09A27C )
}

code_09A277 {
    COP [repeat_yield]
    JMP $&code_09A1ED
}

code_09A27C {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_09A293 )
    COP [request_map] ( #$0090, #04, #01, #16, #39 )
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}

string_09A293 `[DEF]Hey, hey![N]You can't be in here![N]Go back to your post![END]`