?INCLUDE 'actor_04BB2E'
?INCLUDE 'actor_0CAB41'

---------------------------------------------

actor_06DB91 [
  actor < #00, #00, #68, #00, #00, {

  code_06DB96:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_06DB96 )
    COP [branch_if_flag] ( #$805E, &code_06DBCF )
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_06DBAC )
    RTL 
} >
]

code_06DBAC {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8347 )
    COP [spawn_actor_head] ( @actor_04BB2E.code_04BB57, #$2800 )
    COP [spawn_actor_head] ( @code_06DC0A, #$2800 )
    COP [start_screen_effect] ( #00, #00, #0A )
    COP [start_screen_effect] ( #1B, #00, #05 )
    COP [mark_resume]
    RTL 
}

code_06DBCF {
    COP [set_flag] ( #$8000 )
    COP [spawn_actor_head] ( @code_06DC1A, #$2800 )
    COP [spawn_actor_head] ( @actor_04BB2E.code_04BB57, #$2800 )
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect] ( #1B, #00, #01 )
    COP [start_screen_effect] ( #00, #00, #0A )
    COP [set_flag] ( #$8001 )
    COP [set_flag] ( #$005E )
    COP [set_flag] ( #$8061 )
    COP [apply_flag_reset] ( #$0347 )
    COP [delay_frames] ( #$0078 )
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}

code_06DC0A {
    COP [gosub_far] ( @actor_0CAB41.code_0CAC46 )
    COP [request_map] ( #$0052, #05, #01, #27, #0B )
    COP [mark_resume]
    RTL 
}

code_06DC1A {
    COP [gosub_far] ( @actor_0CAB41.code_0CAC7A )
    COP [destroy_self]
    RTL 
}