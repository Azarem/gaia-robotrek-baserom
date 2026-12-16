?INCLUDE 'chunk_038000'

---------------------------------------------

actor_099867 [
  actor < #00, #00, #49, #80, #00, {

  code_09986C:
    COP [encounter_gate] ( #$0000, #$C0AE, @code_0998D2, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$8094, &code_099896 )
    COP [solid_on]
    COP [set_interact] ( &code_09990C )

  code_099889:
    COP [mark_resume]
    COP [wait_facing] ( &code_099889 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_099889
} >
]

code_099896 {
    COP [set_interact] ( &code_099911 )
    COP [solid_on]
    LDA #$0080
    TRB $08
    COP [set_move_profile] ( #01 )

  code_0998A4:
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_0998A4 )
    COP [wander_rect_anim] ( #08, #00, #0A, #0A, #25, #29 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0998A4

  code_0998BB:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0998BF:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #1D, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0998BF

  loc_0998CC:
    ORA ($99), Y
    COP [solid_on]
    BRA code_0998A4
}

code_0998D2 {
    COP [show_dialog] ( &string_0999C1 )
    COP [mask_input] ( #$FFF0 )

  loc_0998DA:
    COP [walk_to_y] ( #18, #01, #2B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0998DA

  loc_0998E7:
    COP [walk_to_x] ( #1B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0998E7

  loc_0998F4:
    COP [walk_to_y] ( #18, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0998F4

  loc_099901:
    COP [unmask_input] ( #$FFF0 )
    COP [set_flag] ( #$80AE )
    COP [destroy_self]
    RTL 
}

code_09990C {
    COP [show_dialog] ( &string_09992D )
    RTL 
}

code_099911 {
    COP [branch_if_flag] ( #$80AF, &code_099921 )
    COP [show_dialog] ( &string_09996D )
    COP [set_resume] ( @code_0998BB )
    RTL 
}

code_099921 {
    COP [show_dialog] ( &string_09998B )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

string_09992D `[DEF]Every day the same thing.[N]I'm tired of it. Makes me[N]feel like not working.[END]`

string_09996D `[DEF][N]Another mouse![N]These things!![END]`

string_09998B `[DEF]What?! This mouse isn't[N]afraid of humans![N]What nerve! I'll get you![END]`

string_0999C1 `[DEF]This..[PAU:14]This mouse![N]It's possessed!![N]Save me, Mother!![END]`