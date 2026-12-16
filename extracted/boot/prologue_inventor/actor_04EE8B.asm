?BANK 04

?INCLUDE 'factory_functions'

---------------------------------------------

actor_04EE8B [
  actor < #01, #00, #68, #00, #00, {

  code_04EE90:
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04EE9B
    RTL 

  loc_04EE9B:
    LDA #$2000
    TRB $06
    COP [spawn_render_child_offset_flags] ( @code_04EF03, #$FFD0, #$FFE0, #$0800 )
    COP [spawn_render_child_offset_flags] ( @code_04EF2E, #$FFB0, #$0000, #$0800 )
    COP [spawn_render_child_offset_flags] ( @code_04EF2E, #$FFB0, #$0020, #$0800 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$02B8, #$0130 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$02C8, #$0130 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$02D8, #$0130 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0218, #$01C0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0228, #$01D0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F310, #$0238, #$01E0 )
    COP [spawn_render_child_xy] ( @factory_functions.code_04F331, #$0238, #$0170 )
    COP [mark_resume]
    RTL 
} >
]

code_04EF03 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0007
    BEQ loc_04EF13
    RTL 

  loc_04EF13:
    COP [set_anim_spd] ( #03, #04 )
    COP [wait_anim_frames]

  loc_04EF19:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$000B
    BNE loc_04EF19
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_04EF2E {
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}