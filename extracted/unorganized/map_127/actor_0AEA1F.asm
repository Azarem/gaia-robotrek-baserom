---------------------------------------------

actor_0AEA1F [
  actor < #01, #00, #49, #00, #00, {

  code_0AEA24:
    COP [gate_flag_expr] ( #$10F8, #$80F9 )
    COP [snap_to_player_if_flag] ( #$00F8, &code_0AEA33 )
    COP [destroy_self]
    RTL 
} >
]

code_0AEA33 {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AEA37:
    COP [mark_resume]
    COP [follower_step_anim] ( #18, #10, #08, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AEA37

  loc_0AEA44:
    BRK #$00
    COP [solid_on]
}