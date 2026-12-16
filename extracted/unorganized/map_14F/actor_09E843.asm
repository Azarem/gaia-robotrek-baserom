?BANK 09

?INCLUDE 'actor_09F2DE'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_09E843 [
  actor < #00, #00, #48, #00, #00, {

  code_09E848:
    COP [encounter_gate] ( #$0000, #$C11F, @code_09E8FB, @code_09E93B )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [companion_sprite_reset]
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$811E, &code_09E885 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09E975 )
    COP [gosub] ( &actor_09F2DE.code_09F46A )
    COP [request_map] ( #$015D, #08, #01, #17, #1C )
    COP [set_flag] ( #$811E )
    COP [mark_resume]
    RTL 
} >
]

code_09E885 {
    COP [set_flag] ( #$0321 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09EA0D )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0002, &code_09E8AF )
    COP [show_dialog] ( &string_09EAC1 )
    COP [set_flag] ( #$8001 )
    BRA loc_09E8B7
}

code_09E8AF {
    COP [show_dialog] ( &string_09EAF7 )
    COP [set_flag] ( #$8001 )

  loc_09E8B7:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8004, &code_09E8C6 )
    BRA loc_09E8B7
}

code_09E8C6 {
    COP [set_tile_at] ( #01, #$F8FB )
    COP [queue_sfx_2] ( #10 )
    COP [delay_frames] ( #$0020 )

  loc_09E8D2:
    COP [walk_to_x] ( #06, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E8D2

  loc_09E8DF:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8359 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09EB33 )

  code_09E8F0:
    COP [combat_result_poll] ( #08 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

code_09E8FB {
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect] ( #00, #00, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09EB8A )

  loc_09E90D:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E90D

  loc_09E91A:
    COP [show_dialog] ( &string_09EBE0 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [queue_sfx_2] ( #1F )
    COP [delay_frames] ( #$0014 )
    COP [set_flag] ( #$835A )
    COP [set_flag] ( #$835C )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_09E93B {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #07, #08, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09EBF1 )

  loc_09E951:
    COP [solid_on_at] ( #00, #FD )
    COP [solid_on_at] ( #FF, #FC )
    COP [solid_on_at] ( #01, #FC )
    COP [unmask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0F00, &code_09E96E )
    BRA loc_09E951
}

code_09E96E {
    COP [show_dialog] ( &string_09EC27 )
    JMP $&code_09E8F0
}

string_09E975 `[DEF][TPL:B]Really? If I give you the [N][TPL:0].[N]I can return to my time.[FIN][TPL:D]You don't know anything.[N][TPL:0] is like a [PAL:2]Prism[N]that shows time.[PAL:0][FIN]As an experiment I'll[N]show you your past[N]through this prism.[END]`

string_09EA0D `[DEF][TPL:B]...[PAU:1E]I was surprised.[N][PAU:1E]It had never[N]responded before...[FIN][TPL:D]People who don't know[N]its power can't do it.[FIN][PAU:1E]Well,[N][PAU:1E]what are you going to do?[FIN][TPL:B]Well,[PAU:1E] you finished [N][PAL:2]that machine[PAL:0], so I think[N][PAU:1E]I can trust you.[END]`

string_09EAC1 `[DEF][TPL:B][DLY:1]Who is that?[N][PAU:1E]I said no one can get in...[N][PAU:1E][DLY:0]You! [PAU:14][NAM:0]![END]`

string_09EAF7 `[DEF][TPL:B][DLY:1]Who is that?[N][PAU:1E]I said no one can get in...[N][PAU:1E][DLY:0]You![PAU:14][NAM:0] right!?[END]`

string_09EB33 `[DEF][TPL:B]You're stubborn, but this [N]is the end. This time I[N]have a strong machine.[FIN]You know what[N]happens when[N]she gets mad![END]`

string_09EB8A `[DEF]I didn't expect...[N][PAU:28]Right... [PAU:1E]Everyone said it[N]was Gateau's fault![FIN]I can't forgive that![N]Give back my [TPL:0]!![END]`

string_09EBE0 `[DEF][TPL:B]Kyaaaaaaaah!![END]`

string_09EBF1 `[DEF][TPL:B]Even if you run from this[N]it is the end. What are[N]you going to do?[END]`

string_09EC27 `[DEF][TPL:B]This is the end.[N]Get ready, kid![END]`