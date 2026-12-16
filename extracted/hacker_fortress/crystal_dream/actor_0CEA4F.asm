?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CEA4F [
  actor < #00, #00, #69, #00, #00, {

  code_0CEA54:
    COP [delay_frames] ( #$0002 )
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [gosub] ( &actor_0CECF0.code_0CED8B )
    COP [set_anim_spd] ( #13, #03 )
    COP [wait_anim_frames]
    COP [gosub] ( &actor_0CECF0.code_0CED8B )
    LDA #$2000
    TSB $06
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0CEABD )
    COP [wait_flag] ( #$0004 )
    COP [delay_frames] ( #$001E )
    COP [gosub] ( &actor_0CECF0.code_0CED8B )
    COP [set_anim_spd] ( #13, #03 )
    COP [wait_anim_frames]
    COP [gosub] ( &actor_0CECF0.code_0CED8B )
    LDA #$2000
    TSB $06
    COP [set_flag] ( #$8005 )
    COP [show_dialog] ( &string_0CEB28 )
    COP [wait_flag] ( #$0007 )
    COP [gosub] ( &actor_0CECF0.code_0CED8B )
    COP [set_anim_spd] ( #13, #03 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #13, #03, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8008 )
    COP [destroy_self]
    RTL 
} >
]

string_0CEABD `[POS:4,13][BOX:C,4,FF][SFX:0][DLY:5][TPL:2] Nagisa! Hurry![N] [NAM:0] crisis!![PAU:50][CLR][SFX:0][DLY:5][TPL:1]I'm all right, Doctor.[N][NAM:0]'s doing well.[N]Doctor, you're biased.[PAU:50][DES]`

string_0CEB28 `[POS:4,13][BOX:C,4,FF][SFX:0][DLY:5][TPL:3]No kidding.[N]We escaped from there![N]Why are we going back![PAU:64][CLR][SFX:0][DLY:5][TPL:4]You don't have to go.[N]I smell a scoop![N]I've got to go![PAU:64][CLR][SFX:0][DLY:5][TPL:3]Whose spaceship do you[N]think you're using!?[PAU:64][DES]`