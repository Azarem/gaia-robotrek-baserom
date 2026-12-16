?INCLUDE 'chunk_048000'

---------------------------------------------

actor_09A470 [
  actor < #00, #00, #49, #00, #00, {

  code_09A475:
    COP [gate_flag] ( #$8094 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_09A482 )
    RTL 
} >
]

code_09A482 {
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vy] ( #09, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09A585 )
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #06, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09A5B8 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd] ( #0C, #1E )
    COP [wait_anim_frames]
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #10, #32, #19, #02 )
    COP [set_anim_spd] ( #01, #1E )
    COP [wait_anim_frames]
    COP [queue_sfx_3] ( #0C )
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [delay_frames] ( #$0010 )
    COP [companion_sprite_set] ( #01 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09A51C )
    COP [set_flag] ( #$8094 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$0001 )
    COP [solid_on]
    COP [set_interact] ( &code_09A50E )

  code_09A503:
    COP [wait_facing] ( &code_09A503 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_09A503
}

code_09A50E {
    COP [show_dialog] ( &string_09A51C )
    COP [set_interact] ( &code_09A517 )
    RTL 
}

code_09A517 {
    COP [show_dialog] ( &string_09A54F )
    RTL 
}

string_09A51C `[DEF][TPL:5]Ha ha ha! This is what[N]happens to people who[N]oppose me![END]`

string_09A54F `[DEF][TPL:5]Filthy mouse![N]Get out! Use the mouse[N]hole in the corner![END]`

string_09A585 `[DEF][TPL:5]Hey, you! You can't come[N]into the sacred Lab[N]without permission![END]`

string_09A5B8 `[DEF][TPL:5]This is what happens to[N]impudent guys like you![END]`