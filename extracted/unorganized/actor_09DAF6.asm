---------------------------------------------

actor_09DAF6 [
  actor < #00, #00, #68, #00, #00, {

  code_09DAFB:
    COP [branch_if_flags] ( #$111F, #$0120, &code_09DBA7 )
    COP [branch_if_flags] ( #$110B, #$0110, &code_09DB82 )
    COP [gate_flag] ( #$810B )
    COP [mark_resume]
    COP [branch_if_in_rect] ( #7F, #$1705, #$1909, &code_09DB1B )
    RTL 
} >
]

code_09DB1B {
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [play_music_fade] ( #0D )
    COP [delay_frames] ( #$003C )
    COP [branch_if_companions] ( #$0000, &code_09DB32 )
    COP [show_dialog] ( &string_09DBD1 )
}

code_09DB32 {
    COP [show_dialog] ( &string_09DC08 )
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #00, #05, #20, #05, #15 )
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #00, #09, #20, #09, #15 )
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #00, #08, #20, #08, #15 )
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #00, #06, #20, #06, #15 )
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #00, #07, #20, #07, #15 )
    COP [set_flag] ( #$810B )
    COP [destroy_self]
    RTL 
}

code_09DB82 {
    COP [wait_flag] ( #$0338 )
    COP [mask_input] ( #$FF50 )
    COP [release_id] ( #4B )
    COP [release_id] ( #51 )
    COP [show_dialog] ( &string_09DDE3 )
    COP [set_flag] ( #$8110 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09DE53 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_09DBA7 {
    STZ $30
    COP [redraw_tile_rows] ( #40, #04, #05, #20, #05, #15 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #40, #04, #00, #20, #05, #15 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8120 )
    COP [destroy_self]
    RTL 
}

string_09DBD1 `[DEF][PAL:3]A cute little Mouse.[N][PAU:14]But I can tell, even when[N]you look like that.[NXT]`

string_09DC08 `[DEF][PAL:3]You've come again?[N][PAU:1E]Even though I hurt[N]you, you recovered fast.[FIN]You haven't forgotten me?[N]Such a sad thing to say.[N][PAU:28]Right, [PAU:1E]It's me. [N][PAU:1E]The Hacker's leader, [PAL:2]Rose[PAL:3].[FIN]After the explosion[N]there was a [N][PAL:2]100 year [PAL:3]Time Slip...[N][PAU:3C]I suffered after that...[FIN]I started a theft ring,[N]and collected money for[N]research on how[N]to return to our planet.[FIN]All because of[N]you...[N][PAU:1E]Eeh, [PAU:1E]you[N]wrecked my plan. [PAU:14]Grrr!![FIN]I was so happy to meet[N]you in this world.[N]And to get [TPL:0][PAL:3][N]back again.[FIN]This [TPL:0][PAL:3][N]is mine now.[N][PAU:1E]Now I'll never[N]bother you again...[PAL:0][END]`

string_09DDE3 `[DEF][TPL:B][PAL:3]Ha ha ha...[N]Sunshine doesn't reach[N]the dark places...[FIN]Goodbye, kid.[N]I won't see you again.[N]Ha ha ha.[N]You deserve it![PAL:0][END]`

string_09DE53 `[DEF] [NAM:0] noticed that[N] he had dropped[N][PAL:2] some of his Inventory![PAL:0][END]`