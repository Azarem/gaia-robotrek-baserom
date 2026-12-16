---------------------------------------------

actor_09A5E2 [
  actor < #02, #00, #69, #00, #01, {

  code_09A5E7:
    COP [set_interact] ( &code_09A613 )

  loc_09A5EB:
    COP [yield]
    RTL 
} >
]

code_09A5EE {
    COP [delay_frames] ( #$0006 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #12, #32, #1A, #07 )
    COP [branch_if_focus_id] ( #4E, &code_09A607 )
    COP [branch_if_flag] ( #$0094, &code_09A60D )
}

code_09A607 {
    COP [unmask_input] ( #$FF50 )
    BRA loc_09A5EB
}

code_09A60D {
    COP [set_flag] ( #$8001 )
    BRA loc_09A5EB
}

code_09A613 {
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #13, #32, #1A, #07 )
    COP [queue_player_script] ( #06, &code_09A627 )
    RTL 
}

code_09A627 {
    COP [branch_if_focus_id] ( #4E, &code_09A632 )
    COP [show_dialog] ( &string_09A63C )
    BRA code_09A5EE
}

code_09A632 {
    COP [show_dialog] ( &string_09A832 )
    COP [set_resume] ( @code_09A5EE )
    RTL 
}

string_09A63C `[DEF][N][PAL:2] Einst Diary[FIN] X Month, X Day[N] Scouted the Hackers.[N] This is no factory![N] More like a cruel joke![FIN] X Month, X Day[N] I'm impressed![N] I found an awful thing[N] in the Volcano![FIN] Some kind of [N][PAL:3] Eruption Machine[PAL:2]![N] We have to use it.[N] I took it to the Lab.[FIN] X Month, X Day[N] The machine was effective[N] in controlling the[N] villagers. Let's use it.[FIN] X Month, X Day[N] The Hacker soldiers[N] won't work... So we'll[N] use the Rococo people.[FIN] I sent out invitations,[N] and the idiots came![N] This is my revenge[N] for making a fool of me![FIN] If the machine worries[N] you, check the Volcano.[N] Maybe I can find[N] an invention...[PAL:0][END]`

string_09A832 `[DEF] ...[PAU:28]It's in red,[N] hard to read.[END]`