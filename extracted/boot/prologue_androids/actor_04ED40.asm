---------------------------------------------

actor_04ED40 [
  actor < #00, #00, #48, #00, #00, {

  code_04ED45:
    COP [adjust_pos_y] ( #$FFF8 )
    COP [set_anim] ( #04 )
    COP [anim_until_interact_destroy]
    RTL 
} >
]