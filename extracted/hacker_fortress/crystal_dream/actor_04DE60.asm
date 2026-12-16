?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04DE60 [
  actor < #01, #00, #4C, #00, #00, {

  code_04DE65:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0008 )
    COP [set_anim_spd_vy] ( #05, #07, #02 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$003C )
    COP [request_map] ( #$0172, #01, #01, #07, #06 )
    COP [mark_resume]
    RTL 
} >
]