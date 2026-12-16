?BANK 04

?INCLUDE 'actor_04ECF9'

---------------------------------------------

actor_04EC3F [
  actor < #00, #00, #48, #00, #00, {

  code_04EC44:
    COP [adjust_pos_xy] ( #$FFE8, #$0004 )
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #07, #07, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #04, #06 )
    COP [wait_anim_frames]
    JMP $&actor_04ECF9.code_04ED15
} >
]