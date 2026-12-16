?BANK 04

?INCLUDE 'actor_04ECF9'

---------------------------------------------

actor_04ECC8 [
  actor < #00, #00, #48, #00, #00, {

  code_04ECCD:
    COP [adjust_pos_xy] ( #$0008, #$0004 )
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #06, #07, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #04, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0E, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #16, #04 )
    COP [wait_anim_frames]
    JMP $&actor_04ECF9.code_04ED15
} >
]