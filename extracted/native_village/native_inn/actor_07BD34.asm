?INCLUDE 'actor_04BB2E'
?INCLUDE 'actor_0CAB41'

---------------------------------------------

actor_07BD34 [
  actor < #00, #00, #68, #00, #00, {

  code_07BD39:
    COP [branch_if_flag] ( #$8090, &code_07BD81 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8083, &code_07BD48 )
    RTL 
} >
]

code_07BD48 {
    COP [mark_resume]
    COP [branch_if_rel_xy_facing] ( #00, #00, #FF, &code_07BD52 )
    RTL 
}

code_07BD52 {
    COP [mask_input] ( #$FFF0 )
    COP [spawn_actor_head] ( @actor_04BB2E.code_04BB57, #$2800 )
    COP [spawn_actor_head] ( @code_07BD71, #$2800 )
    COP [start_screen_effect] ( #00, #00, #0A )
    COP [start_screen_effect] ( #1B, #00, #05 )
    COP [mark_resume]
    RTL 
}

code_07BD71 {
    COP [gosub_far] ( @actor_0CAB41.code_0CAC46 )
    COP [request_map] ( #$00B6, #00, #00, #0A, #09 )
    COP [mark_resume]
    RTL 
}

code_07BD81 {
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$8000 )
    COP [set_flag] ( #$0090 )
    COP [mask_input] ( #$FF50 )
    COP [spawn_actor_head] ( @code_07BDB4, #$2800 )
    COP [spawn_actor_head] ( @actor_04BB2E.code_04BB57, #$2800 )
    COP [start_screen_effect] ( #1B, #00, #01 )
    COP [start_screen_effect] ( #00, #00, #0A )
    COP [delay_frames] ( #$0078 )
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}

code_07BDB4 {
    COP [gosub_far] ( @actor_0CAB41.code_0CAC7A )
    COP [destroy_self]
    RTL 
}