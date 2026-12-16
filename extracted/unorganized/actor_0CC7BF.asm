?BANK 0C

?INCLUDE 'actor_0CCC7B'

---------------------------------------------

actor_0CC7BF [
  actor < #00, #00, #49, #00, #00, {

  code_0CC7C4:
    COP [gate_flag] ( #$814C )
    COP [branch_if_flag] ( #$814A, &code_0CC7E3 )
    COP [gate_map] ( #$8198 )
    COP [set_interact] ( &code_0CC885 )
    COP [solid_on]

  code_0CC7D8:
    COP [wait_facing] ( &code_0CC7D8 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CC7D8
} >
]

code_0CC7E3 {
    COP [snap_to_player_if_flag] ( #$014A, &code_0CC7E9 )
}

code_0CC7E9 {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0CC7ED:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #08, #$000A )
    COP [wait_anim_frames]
    BRA loc_0CC7ED

  loc_0CC7FA:
    STA $C8
    COP [solid_on]
    COP [solid_off]
    STZ $30

  loc_0CC802:
    COP [walk_seeks] ( #00, #02, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0CC802

  loc_0CC80C:
    COP [walk_to_y] ( #04, #11, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CC80C

  loc_0CC819:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CC819

  loc_0CC826:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CC9ED )

  loc_0CC82F:
    COP [walk_to_y] ( #04, #11, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CC82F

  loc_0CC83C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8001 )
    COP [queue_sfx_2] ( #0B )
    COP [delay_frames] ( #$0078 )
    COP [queue_sfx_2] ( #1F )
    LDA #$003C
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$000A )

  loc_0CC85A:
    COP [walk_to_y] ( #04, #11, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CC85A

  loc_0CC867:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CCAE1 )
    COP [unmask_input] ( #$FF50 )
    COP [set_interact] ( &code_0CC8A8 )
    COP [solid_on]

  code_0CC87A:
    COP [wait_facing] ( &code_0CC87A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CC87A
}

code_0CC885 {
    COP [branch_if_companions] ( #$0002, &actor_0CCC7B.code_0CCCB7 )
    COP [show_dialog] ( &string_0CC8B6 )
    COP [set_interact] ( &code_0CC894 )
    RTL 
}

code_0CC894 {
    COP [branch_if_companions] ( #$0002, &actor_0CCC7B.code_0CCCB7 )
    COP [show_dialog] ( &string_0CC934 )
    COP [set_flag] ( #$814A )
    COP [set_resume] ( @code_0CC7E9 )
    RTL 
}

code_0CC8A8 {
    COP [show_dialog] ( &string_0CC9C5 )
    COP [set_flag] ( #$000A )
    COP [set_resume] ( @code_0CC7E9 )
    RTL 
}

string_0CC8B6 `[DEF][TPL:E][NAM:0]?[N][PAU:14][NAM:0] - [PAU:14]Gateau[N]brought you here too?[FIN]It's big [PAU:14]full of people,[N][PAU:14]and interesting.[N][PAU:14]With a fortress like this[N][PAU:14]you don't fear Hackers.[END]`

string_0CC934 `[DEF][TPL:E]?? [PAU:1E]This is the [PAU:14]Hacker[N][PAU:14]Fortress?[FIN]...That means I was[N][PAU:14]kidnapped.[N][PAU:14]I hadn't noticed.[FIN]I can't just sit still.[N][PAU:14][NAM:0], [N][PAU:14]let's get out of here.[N][PAU:14]I will follow you.[END]`

string_0CC9C5 `[DFT][TPL:E]This way[N]it's easy to get out.[N][PAU:14][NAM:0], [PAU:14]let's go.[END]`

string_0CC9ED `[DFT][TPL:E]Gateau said[PAU:1E] this is the[N]Hacker's [PAU:14]Fortress.[N][PAU:14]You come, too.[FIN][TPL:D]Right, Tira.[N]I really am[N]the Fortress's [PAU:14]Ruler.[FIN][TPL:E]Ruler?[PAU:28] Ahhh...[N][PAU:28]So [PAU:14]you're the Hacker[N][PAU:14]Ruler[PAU:14]?[FIN][TPL:D]That's right.[N]But don't worry, [PAU:14]I won't[N]hurt you.[FIN][TPL:E]So [PAU:14]I am a hostage?[N][PAU:14]That's awful.[N][PAU:14]Step aside.[END]`

string_0CCAE1 `[DFT][TPL:E]Ahhh...[N][PAU:28]You did it again...[N][PAU:14]The Consul's mad again.[FIN]Outside was outer space...[N][PAU:14]Gateau is[PAU:14] OK?[END]`