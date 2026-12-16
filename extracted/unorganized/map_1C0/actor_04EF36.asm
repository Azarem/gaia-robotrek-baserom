?INCLUDE 'actor_04EFC6'
?INCLUDE 'factory_functions'

---------------------------------------------

actor_04EF36 [
  actor < #01, #00, #48, #00, #00, {

  code_04EF3B:
    STZ $09C0
    STZ $09C2
    STZ $09C4
    COP [spawn_actor_head] ( @factory_functions.code_04F43E, #$2800 )
    COP [spawn_render_child_offset_flags] ( @actor_04EFC6.code_04F084, #$FFD0, #$FFE0, #$0800 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$00B8, #$0030 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$00C8, #$0030 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$00D8, #$0030 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0018, #$00C0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0028, #$00D0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0038, #$00E0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F331, #$0038, #$0070 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F3E5, #$0058, #$0060 )
    COP [spawn_render_child_xy_flags] ( @factory_functions.code_04F34F, #$00A8, #$00B0, #$0800 )
    COP [spawn_render_child_xy_flags] ( @factory_functions.code_04F381, #$00B8, #$00B0, #$0800 )
    COP [spawn_render_child_xy_flags] ( @factory_functions.code_04F3B3, #$00C8, #$00B0, #$0800 )

  loc_04EFBF:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_04EFBF
} >
]