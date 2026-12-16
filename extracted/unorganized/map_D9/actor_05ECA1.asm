---------------------------------------------

actor_05ECA1 [
  actor < #00, #00, #69, #80, #00, {

  code_05ECA6:
    COP [set_flag] ( #$0321 )
    COP [set_interact] ( &code_05ECDB )
    COP [branch_if_flag] ( #$018D, &code_05ECCD )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FFF0 )
    COP [start_screen_effect] ( #17, #01, #01 )
    COP [delay_frames] ( #$0028 )
    COP [unmask_input] ( #$FFF0 )
    COP [set_flag] ( #$018D )
} >
]

code_05ECCD {
    COP [yield]
    RTL 
}

code_05ECD0 {
    COP [request_map] ( #$0161, #01, #00, #28, #3D )
    COP [mark_resume]
    RTL 
}

code_05ECDB {
    COP [queue_player_script] ( #06, &code_05ECE1 )
    RTL 
}

code_05ECE1 {
    COP [show_dialog] ( &string_05ECEB )
    COP [mask_input] ( #$FFF0 )
    BRA code_05ECD0
}

string_05ECEB `[DEF] [NAM:0] has found the[N][PAL:2] Old Album[PAL:0] in the drawer.[END]`