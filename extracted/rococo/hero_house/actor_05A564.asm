?INCLUDE 'actor_0CAB41'

---------------------------------------------

actor_05A564 [
  actor < #00, #00, #68, #00, #00, {

  code_05A569:
    COP [gate_flag] ( #$81AA )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [spawn_actor_head] ( @actor_0CAB41.code_0CAC03, #$0800 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05A5B2 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05A5CC )
    COP [queue_sfx_3] ( #13 )
    COP [delay_frames] ( #$0020 )
    COP [play_music] ( #03 )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$81F5 )
    COP [gosub_far] ( @actor_0CAB41.code_0CAC14 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05A5F1 )
    COP [set_flag] ( #$81AA )
    COP [destroy_self]
    RTL 
} >
]

string_05A5B2 `[DF2][SFX:0][NAM:0]! [PAU:3C][NAM:0]![PAU:3C][N]Please wake up![NXT]`

string_05A5CC `[DF2][SFX:0]...[PAU:1E]So,[N]you don't want to...[N]In that case...[END]`

string_05A5F1 `[DF4][TPL:2]Ha ha ha. You're[N]finally awake. You slept[N]for a long time.[FIN]While you were sleeping[N]I finished unpacking your[N]room.[FIN]Please get up.[N][PAL:2]Nagisa[PAL:0] wants to meet you.[N]She just finished[N]unpacking.[END]`