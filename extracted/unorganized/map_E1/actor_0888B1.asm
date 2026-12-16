?INCLUDE 'actor_0CAB41'
?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0888B1 [
  actor < #00, #00, #69, #00, #01, {

  code_0888B6:
    COP [gate_flag] ( #$80D0 )
    COP [set_interact] ( &code_0888EB )
    COP [mark_resume]
    RTL 
} >
]

code_0888C1 {
    COP [spawn_actor_head] ( @actor_0CAB41.code_0CABF2, #$0800 )
    COP [show_dialog] ( &string_08893D )
    COP [gosub_far] ( @actor_0CAB41.code_0CAC14 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0889B3 )
    COP [release_id] ( #60 )
    COP [set_flag] ( #$80D0 )
    COP [set_flag] ( #$8371 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0888EB {
    COP [set_flag] ( #$800D )
    COP [queue_player_script] ( #0B, &code_0888F5 )
    RTL 
}

code_0888F5 {
    COP [set_tile_at] ( #00, #$FF00 )
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_088928 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #0C )
    COP [mark_resume]
    LDA $0872
    BEQ loc_08891A
    RTL 

  loc_08891A:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0888C1 )
    RTL 
}

string_088928 `[DEF] [NAM:0] got[PAL:2] Stone1[PAL:0]!`

string_08893D `[DEF][PAL:3]Ha ha ha.[N]Well done, kid. I was[N]worried about not[N]finding the last stone.[FIN]This [TPL:0][PAL:3][N]will be used for[N]something important.[N][PAU:1E]Thanks, [PAU:1E]kid.[PAL:0][END]`

string_0889B3 `[DEF][N] [NAM:0] lost[PAL:2] Stone1[PAL:0]![END]`