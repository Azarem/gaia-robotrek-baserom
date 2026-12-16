---------------------------------------------

actor_09BF62 [
  actor < #00, #00, #48, #00, #00, {

  code_09BF67:
    COP [set_flag] ( #$8321 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #02, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09BF8F )
    COP [set_flag] ( #$8001 )
    COP [mark_resume]
    RTL 
} >
]

string_09BF8F `[DEF]... What is[N]this place...[FIN]A spaceship?[N][PAU:1E]Tetron?[N][PAU:1E]...[PAU:1E][NAM:0]?[END]`