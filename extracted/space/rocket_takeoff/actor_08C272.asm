---------------------------------------------

actor_08C272 [
  actor < #00, #00, #48, #00, #00, {

  code_08C277:
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_anim] ( #23 )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #23, #20, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #23, #10, #08 )
    COP [wait_anim_frames]
    COP [mark_resume]
    RTL 
} >
]