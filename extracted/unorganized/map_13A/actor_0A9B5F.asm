---------------------------------------------

actor_0A9B5F [
  actor < #00, #00, #49, #00, #00, {

  code_0A9B64:
    COP [branch_if_flag] ( #$8120, &code_0A9BA4 )
    COP [gate_flag] ( #$8356 )
    COP [teleport_xy_facing] ( #07, #1A, #00 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0A9C5D )

  loc_0A9B88:
    COP [walk_to_y] ( #09, #02, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A9B88

  loc_0A9B95:
    COP [show_dialog] ( &string_0A9C8F )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8356 )
    COP [destroy_self]
    RTL 
} >
]

code_0A9BA4 {
    COP [set_interact] ( &code_0A9BBE )
    COP [solid_on]

  code_0A9BAA:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A9BAA )
    COP [wander_rect] ( #00, #0B, #15, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A9BAA
}

code_0A9BBE {
    COP [branch_if_companions] ( #$0002, &code_0A9BD8 )
    COP [branch_if_flag] ( #$8122, &code_0A9BD3 )
    COP [show_dialog] ( &string_0A9BDD )
    COP [show_dialog] ( &string_0A9C1B )
    RTL 
}

code_0A9BD3 {
    COP [show_dialog] ( &string_0A9C1B )
    RTL 
}

code_0A9BD8 {
    COP [show_dialog] ( &string_0A9CA6 )
    RTL 
}

string_0A9BDD `[DEF][TPL:10]Rask's friend is visiting.[N]He asked me to[N]leave them alone...[NXT]`

string_0A9C1B `[DEF]Rask has a place to[N]go home to...[N][PAU:1E]That's normal, but I[N]somehow feel lonely.[END]`

string_0A9C5D `[DEF][TPL:10]Just take it easy.[N][PAU:14]Take a nap, I'll make[N]some chicken soup.[END]`

string_0A9C8F `[DEF][PAU:1E][TPL:10]Wah-a-a-a-a-ah!![DES]`

string_0A9CA6 `[DEF]Oh, little mouse,[N]why am I so lonely...[END]`