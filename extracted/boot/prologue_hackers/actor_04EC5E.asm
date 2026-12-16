?BANK 04

?INCLUDE 'actor_04ECF9'

---------------------------------------------

actor_04EC5E [
  actor < #00, #00, #48, #00, #00, {

  code_04EC63:
    COP [adjust_pos_xy] ( #$FFE8, #$0004 )
    COP [delay_frames] ( #$0060 )
    COP [set_anim_spd_vx] ( #07, #05, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #04, #06 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #13, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0E, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #30 )
    COP [wait_anim_frames]
    JMP $&actor_04ECF9.code_04ED27
} >
]