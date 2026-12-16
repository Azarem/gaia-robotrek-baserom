---------------------------------------------

actor_07D621 [
  actor < #00, #00, #68, #00, #00, {

  code_07D626:
    COP [branch_if_flag] ( #$8095, &code_07D659 )
    COP [branch_if_rel_xy_facing] ( #00, #00, #00, &code_07D636 )
    COP [mark_resume]
    RTL 
} >
]

code_07D636 {
    COP [set_flag] ( #$8321 )
    COP [mask_input] ( #$FFF0 )
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_3] ( #10 )
    COP [set_tile] ( #1B, #16, #F5 )
    COP [set_flag] ( #$0321 )
    COP [delay_frames] ( #$0014 )
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_07D659 {
    COP [set_tile] ( #1B, #16, #F5 )
    COP [destroy_self]
    RTL 
}