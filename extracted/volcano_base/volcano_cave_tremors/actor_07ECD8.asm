?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07ECD8 [
  actor < #00, #00, #49, #00, #00, {

  code_07ECDD:
    COP [gate_flag] ( #$836A )
    COP [branch_if_flag] ( #$8368, &code_07EDF7 )
    COP [branch_if_flag] ( #$809E, &code_07EDD5 )
    COP [branch_if_flag] ( #$8367, &code_07ED73 )
    COP [teleport_xy_facing] ( #07, #1E, #01 )
    COP [set_interact] ( &code_07EE28 )
    COP [solid_on]

  code_07ECFE:
    COP [wait_facing] ( &code_07ECFE )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0001, &code_07ECFE )
    COP [branch_if_in_rect] ( #7F, #$1F02, #$2D0C, &code_07ED18 )
    BRA code_07ECFE
} >
]

code_07ED18 {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #1F )
    LDA #$0010
    STA $30
    COP [camera_y_shake]
    COP [set_anim_spd_vy] ( #00, #10, #01 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0078, #$01C0 )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #13 )
    COP [set_tile_at] ( #00, #$E7FE )
    COP [set_flag] ( #$8367 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_07EEF6 )
    COP [unmask_input] ( #$FF50 )

  loc_07ED66:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07ED66
}

code_07ED73 {
    COP [teleport_xy_facing] ( #07, #06, #01 )
    COP [set_interact] ( &code_07EE31 )
    COP [solid_on]

  code_07ED7E:
    COP [wait_facing] ( &code_07ED7E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8003, &code_07ED7E )
    COP [branch_if_flag] ( #$0002, &code_07ED7E )
    COP [branch_if_in_rect] ( #7F, #$0703, #$2D0B, &code_07ED9E )
    BRA code_07ED7E
}

code_07ED9E {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #1F )
    LDA #$0010
    STA $30
    COP [camera_y_shake]
    COP [set_anim_spd_vy] ( #00, #10, #01 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8003 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$809E )
}

code_07EDD5 {
    COP [set_interact] ( &code_07EE3A )
    COP [solid_on]
    BRA code_07ED7E

  code_07EDDD:
    COP [spawn_render_child] ( @chunk_048000.code_04BEDE )
    COP [queue_sfx_2] ( #13 )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [set_tile_at] ( #00, #$E7FF )
    COP [delay_frames] ( #$0064 )
    COP [unmask_input] ( #$FFF0 )
}

code_07EDF7 {
    COP [solid_on]
    LDA $0008, X
    ORA #$0100
    STA $0008, X
    COP [set_interact] ( &code_07EE4C )

  loc_07EE06:
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    BRA loc_07EE06

  code_07EE0D:
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_07EE28 {
    COP [show_dialog] ( &string_07EE89 )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_07EE31 {
    COP [show_dialog] ( &string_07EEC2 )
    COP [set_flag] ( #$8002 )
    RTL 
}

code_07EE3A {
    COP [show_dialog] ( &string_07EF25 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8368 )
    COP [set_resume] ( @code_07EDDD )
    RTL 
}

code_07EE4C {
    COP [claim_id] ( #66, &code_07EE84 )
    LDA #$0100
    TRB $06
    COP [show_dialog] ( &string_07EFDB )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_07EE72
    RTL 

  loc_07EE72:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$0369 )
    COP [set_flag] ( #$836A )
    COP [set_resume] ( @code_07EE0D )
    RTL 
}

code_07EE84 {
    COP [show_dialog] ( &string_07EFF2 )
    RTL 
}

string_07EE89 `[DEF]I... I'll have to break[N]this one down too...[N][PAU:A]S.. s.. stand back...[END]`

string_07EEC2 `[DEF]Th... this... one...[N]too... St...[N]stand... back...[END]`

string_07EEF6 `[DEF]...G... g... got... it...[N]L... let's... go...[END]`

string_07EF25 `[DEF][DLY:4]... It... it's no good...[N]I... I'm worn out...[N]Running out of time...[FIN]... Soon I'll just be...[N]Scrap metal...[N]Save the pieces...[N]I'll protect you.[FIN]One more thing to ask...[N]Please carry out [N][PAL:2]Rask[PAL:0]'s will...[DLY:0][END]`

string_07EFDB `[DEF] [NAM:0] received[PAL:2] Scrap A[PAL:0]!`

string_07EFF2 `[DEF] [NAM:0] found[N][PAL:2] Scrap A[PAL:0]![N][PAU:1E] Your inventory's full.[END]`