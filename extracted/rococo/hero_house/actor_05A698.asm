?INCLUDE 'actor_0CAB41'

---------------------------------------------

actor_05A698 [
  actor < #00, #00, #68, #00, #00, {

  code_05A69D:
    COP [gate_flag_expr] ( #$112D, #$81C1 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [spawn_actor_head] ( @actor_0CAB41.code_0CAC03, #$0800 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05A6E1 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05A6FB )
    COP [delay_frames] ( #$003C )
    COP [play_music] ( #03 )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$81F5 )
    COP [gosub_far] ( @actor_0CAB41.code_0CAC14 )
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$81C1 )
    COP [destroy_self]
    RTL 
} >
]

string_05A6E1 `[POS:4,16][BOX:C,1,0][SFX:0][DLY:6].........[NAM:0]![DLY:0][END]`

string_05A6FB `[DEF][SFX:0]Please...! [NAM:0]![N][PAU:32]Get up and put on a[N]happy face![END]`