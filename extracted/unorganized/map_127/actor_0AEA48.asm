---------------------------------------------

actor_0AEA48 [
  actor < #01, #00, #49, #00, #00, {

  code_0AEA4D:
    COP [gate_flag_expr] ( #$10F8, #$80F9 )
    COP [snap_to_player_if_flag] ( #$00F8, &code_0AEA5C )
    COP [destroy_self]
    RTL 
} >
]

code_0AEA5C {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AEA60:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #1D, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AEA60

  loc_0AEA6D:
    BRK #$00
    COP [solid_on]
}