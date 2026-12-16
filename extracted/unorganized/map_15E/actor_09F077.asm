?BANK 09

?INCLUDE 'actor_09F0A0'
?INCLUDE 'actor_09F2DE'

---------------------------------------------

actor_09F077 [
  actor < #00, #00, #49, #00, #00, {

  code_09F07C:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &actor_09F0A0.string_09F0A8 )
    COP [delay_frames] ( #$001E )
    COP [gosub] ( &actor_09F2DE.code_09F46A )
    COP [request_map] ( #$014F, #08, #00, #07, #03 )
    COP [set_flag] ( #$0323 )
    COP [mark_resume]
    RTL 
} >
]