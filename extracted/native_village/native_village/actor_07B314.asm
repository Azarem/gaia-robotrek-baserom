---------------------------------------------

actor_07B314 [
  actor < #00, #00, #49, #00, #00, {

  code_07B319:
    COP [gate_flag] ( #$83C8 )
    COP [solid_on]
    COP [set_interact] ( &code_07B358 )

  code_07B323:
    COP [wait_facing] ( &code_07B323 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07B323

  code_07B32E:
    COP [solid_off]
    STZ $30

  loc_07B332:
    COP [walk_seeks] ( #00, #03, #08, #01 )
    COP [wait_anim_done]
    BRA loc_07B332

  loc_07B33C:
    COP [walk_to_y] ( #08, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07B33C

  loc_07B349:
    COP [set_flag] ( #$83C8 )
    COP [set_flag] ( #$83C9 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
} >
]

code_07B358 {
    COP [branch_if_flag] ( #$80BF, &code_07B363 )
    COP [show_dialog] ( &string_07B371 )
    RTL 
}

code_07B363 {
    COP [show_dialog] ( &string_07B3BE )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_07B32E )
    RTL 
}

string_07B371 `[DEF]This is my village! I'll[N]show you the Volcano,[N]you'll really like it![FIN]Look around the village[N]today.[END]`

string_07B3BE `[DEF]A good day to see the[N]Volcano! Follow me![N]I'll show you the[N]Volcano![FIN]The Deity is happy![END]`