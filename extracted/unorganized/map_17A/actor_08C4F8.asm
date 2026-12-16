---------------------------------------------

actor_08C4F8 [
  actor < #00, #00, #68, #00, #00, {

  code_08C4FD:
    COP [yield]
    COP [branch_if_flags] ( #$2001, #$2002, #$0003, &code_08C50A )
    RTL 
} >
]

code_08C50A {
    COP [mask_input] ( #$FF50 )
    COP [gosub] ( &code_08C587 )
    COP [play_music_fade] ( #0D )
    COP [delay_frames] ( #$0078 )
    COP [set_flag] ( #$8004 )
    COP [show_dialog] ( &string_08C5A9 )
    COP [set_flag] ( #$8005 )
    COP [show_dialog] ( &string_08C5B5 )
    COP [set_flag] ( #$8006 )
    COP [gosub] ( &code_08C587 )
    COP [show_dialog] ( &string_08C5FF )
    COP [gosub] ( &code_08C587 )
    COP [set_flag] ( #$832E )
    COP [show_dialog] ( &string_08C62D )
    COP [gosub] ( &code_08C587 )
    COP [gosub] ( &code_08C587 )
    COP [show_dialog] ( &string_08C664 )
    COP [delay_frames] ( #$001E )
    LDA #$0028
    STA $30
    COP [camera_y_shake]
    COP [queue_sfx_3] ( #23 )
    LDA #$0050
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$81F4 )
    COP [spawn_effect] ( #24, #11, #2C, #1C, #18 )
    LDA #$00A0
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$032E )
    COP [wait_flag] ( #$033B )
    COP [request_map] ( #$0179, #09, #00, #23, #03 )
    COP [mark_resume]
    RTL 
}

code_08C587 {
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_3] ( #13 )
    LDA #$0020
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0020 )
    COP [queue_sfx_3] ( #13 )
    LDA #$0020
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$001E )
    COP [return]
}

string_08C5A9 `[DEF][N]What was that?[END]`

string_08C5B5 `[DEF]The Hackers[N]are attacking![FIN]What!?[N][PAU:1E]Battle stations![N]Launch a counterattack![END]`

string_08C5FF `[DEF]Captain![N]The Battery's been hit![N]We can't fight back![END]`

string_08C62D `[DEF]Captain! The Engine Room's[N]under attack![N]Condition Red![END]`

string_08C664 `[DEF]Captain![N]An Energy Reflection[N]is headed our way![N]It's huge![FIN][N]Oh, no![PAU:1E] No escape![N][PAU:1E]We're done for!!!![END]`