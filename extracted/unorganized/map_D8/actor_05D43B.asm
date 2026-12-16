---------------------------------------------

actor_05D43B [
  actor < #12, #00, #48, #00, #00, {

  code_05D440:
    COP [switch_param] ( #08, #0A, &code_05D448, &code_05D45D )
} >
]

code_05D448 {
    COP [branch_if_flag] ( #$01A9, &code_05D45D )
    COP [adjust_pos_y] ( #$FFFC )
    COP [set_sprite_palette] ( #00 )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_05D45D {
    COP [set_anim] ( #12 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}