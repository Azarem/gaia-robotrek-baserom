?INCLUDE 'actor_0CAB41'

---------------------------------------------

actor_08CFD8 [
  actor < #02, #00, #49, #00, #00, {

  code_08CFDD:
    COP [gate_flag] ( #$813A )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [spawn_actor_head] ( @actor_0CAB41.code_0CAC03, #$0800 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_08D03D )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_08D051 )
    COP [gosub_far] ( @actor_0CAB41.code_0CAC14 )
    COP [delay_frames] ( #$0020 )
    COP [play_music] ( #0F )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_08D083 )

  loc_08D014:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08D014

  loc_08D021:
    COP [walk_to_x] ( #07, #01, #2E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08D021

  loc_08D02E:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$813A )
    COP [set_flag] ( #$01F4 )
    COP [destroy_self]
    RTL 
} >
]

string_08D03D `[POS:8,14][BOX:8,1,0][SFX:0]......Hey![END]`

string_08D051 `[DEF]......Hey!![N][PAU:1E]Wake up, I said.[N]Didn't you hear me![END]`

string_08D083 `[DEF][TPL:3]I have to take care of you[N][PAU:3C]all the time![N]Don't you remember me?[FIN]Hey, it's me.[N]Kotetsu.[N][PAU:1E]It's been a long time.[FIN]You surprised me.[N][PAU:1E]I was looking for[N]valuables on the downed[N]ship, and saw you there.[FIN][PAU:1E]When you calm down, come[N][PAU:1E]here. I'll tell you all[N]my stories. Your head[N]will be full![END]`