?INCLUDE 'chunk_038000'

---------------------------------------------

actor_07E632 [
  actor < #00, #00, #49, #00, #00, {

  code_07E637:
    COP [encounter_gate] ( #$0000, #$C09A, @code_07E6C3, @code_07E6AF )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$809F, &code_07E6AF )
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$009F )
    COP [unmask_input] ( #$FF50 )
} >
]

code_07E6AF {
    COP [solid_on]
    COP [set_interact] ( &code_07E710 )

  code_07E6B5:
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_07E6B5 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_07E6B5
}

code_07E6C3 {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_07E7EC )
    COP [solid_off]
    STZ $30

  loc_07E6DC:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_07E6DC

  loc_07E6E6:
    COP [walk_to_y] ( #08, #01, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07E6E6

  loc_07E6F3:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07E868 )

  loc_07E6FC:
    COP [walk_to_y] ( #08, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07E6FC

  loc_07E709:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_07E710 {
    COP [branch_if_flag] ( #$8099, &code_07E72A )
    COP [show_dialog] ( &string_07E73A )
    COP [set_flag] ( #$8099 )
    COP [mask_input] ( #$FFF0 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

code_07E72A {
    COP [show_dialog] ( &string_07E7B2 )
    COP [mask_input] ( #$FFF0 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

string_07E73A `[DEF]Oh, [PAU:14]you again?![N]All you do is bother me![N]I just can't stand it.[FIN]My Super Ultra [N]Machine, [PAL:2]Big Eye[PAL:0][N]will take care of you![N][PAU:14]Prepare for the worst![END]`

string_07E7B2 `[DEF]What? You want more?[N]No matter how many times[N]you fight with me,[N]it's all in vain![END]`

string_07E7EC `[DEF][DLY:9]...Wha..[DLY:0][PAU:14]what is this![N]My [TPL:1A] and a [N]baby [TPL:1A] - [N]and he lost...?[FIN]But this is not[N][PAU:14]the end of it![N]I'll pay you back[N]double! Remember that![END]`

string_07E868 `[DFT][N]Ready?![PAU:14] You can't[N]escape from here!![END]`