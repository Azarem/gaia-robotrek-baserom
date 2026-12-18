?BANK 09

?INCLUDE 'actor_09859A'

---------------------------------------------

actor_098854 [
  actor < #00, #00, #49, #00, #00, {

  code_098859:
    COP [gate_flag] ( #$8087 )

  loc_09885D:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_09886C )
    BRA loc_09885D
} >
]

code_09886C {
    COP [set_anim_spd_vy] ( #01, #10, #01 )
    COP [wait_anim_frames]
    COP [start_screen_effect_vy] ( #01, #01, #90, #01 )
    COP [set_anim_spd_vy] ( #01, #90, #01 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &actor_09859A.string_098813 )
    COP [set_flag] ( #$8002 )

  loc_098888:
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8087, &code_098895 )
    BRA loc_098888
}

code_098895 {
    COP [solid_off]

  loc_098897:
    COP [walk_to_x] ( #1B, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098897

  loc_0988A4:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}