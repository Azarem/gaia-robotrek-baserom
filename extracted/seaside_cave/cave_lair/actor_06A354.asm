?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_06A354 [
  actor < #00, #00, #49, #00, #00, {

  code_06A359:
    COP [gate_flag] ( #$8362 )
    COP [set_flag] ( #$8000 )
    COP [encounter_gate] ( #$0000, #$0001, @code_06A3BB, @code_06A3B4 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [companion_sprite_reset]
    LDA #$2000
    TSB $08
    COP [delay_frames] ( #$003C )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0178, #$0290 )
    COP [queue_sfx_3] ( #13 )
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [set_anim_spd] ( #04, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06A415 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8001 )
} >
]

code_06A3B4 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_06A3B4
}

code_06A3BB {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$00B4 )
    COP [show_dialog] ( &string_06A4A1 )
    COP [set_flag] ( #$8002 )

  code_06A3D0:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0005, &code_06A3D0 )
    COP [set_anim_spd_vy] ( #08, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06A441 )
    COP [set_flag] ( #$8362 )
    COP [solid_off]
    STZ $30

  loc_06A3F7:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_06A3F7

  loc_06A401:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06A401

  loc_06A40E:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_06A415 `[DF2][TPL:7]Take that![N]You'll never beat me![FIN][PAU:1E]....Ah! ...[DLY:0][END]`

string_06A441 `[DEF][TPL:7]You were great![N]I'm no match for you!![FIN]Good. Come here.[N][PAU:1E]I've found the treasure[N]of the Hackers![N]I'll split it with you.[END]`

string_06A4A1 `[DEF][PAL:2]Meta Crab:[N][PAL:0]I'm sorry, I'm sorry.[N]I had no idea.[FIN]Oh, Master![N]You're so strong![N]I was just a crayfish[N]passing by.[FIN]I was changed into[N]that shape by the Hacker.[FIN]Somewhere in this cave is[N]a Jewel called the [TPL:0].[N]They made me look for it.[FIN]I was worried because[N]I couldn't find it.[FIN]Thanks to you I'm saved.[N]As a token of my[N]gratitude...[END]`