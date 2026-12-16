---------------------------------------------

actor_088E9B [
  actor < #00, #00, #48, #00, #00, {

  code_088EA0:
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [adjust_pos_xy] ( #$FFFC, #$0008 )
    COP [gate_flag] ( #$80E0 )
    COP [set_anim] ( #18 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]