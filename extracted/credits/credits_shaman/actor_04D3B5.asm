---------------------------------------------

actor_04D3B5 [
  actor < #02, #00, #48, #00, #00, {

  code_04D3BA:
    COP [repeat_begin] ( #$0002 )

  loc_04D3BE:
    COP [walk_to_x] ( #07, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D3BE

  loc_04D3CB:
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D3CB

  loc_04D3D8:
    COP [walk_to_x] ( #07, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D3D8

  loc_04D3E5:
    COP [walk_to_y] ( #04, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D3E5

  loc_04D3F2:
    COP [repeat_yield]

  loc_04D3F4:
    COP [walk_to_x] ( #07, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D3F4

  loc_04D401:
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D401

  loc_04D40E:
    COP [walk_to_x] ( #07, #01, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D40E

  loc_04D41B:
    COP [switch_param] ( #04, #08, &code_04D425, &code_04D441, &code_04D456 )
} >
]

code_04D425 {
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_04D45B
}

code_04D441 {
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_04D45B
}

code_04D456 {
    COP [set_anim] ( #03 )
    COP [wait_anim_done]

  loc_04D45B:
    COP [mark_resume]
    LDA $09C0
    BNE loc_04D463
    RTL 

  loc_04D463:
    COP [walk_to_y] ( #04, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D463

  loc_04D470:
    COP [destroy_self]
    RTL 
}