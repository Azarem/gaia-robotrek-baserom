---------------------------------------------

actor_06A82D [
  actor < #00, #00, #49, #00, #00, {

  code_06A832:
    COP [gate_flag] ( #$8027 )
    COP [branch_if_flags] ( #$1040, #$0027, &code_06A87E )
    COP [teleport_xy_facing] ( #07, #2A, #01 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06A9BF )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #09, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8040 )
    COP [show_dialog] ( &string_06AA18 )
} >
]

code_06A87E {
    COP [solid_on]
    COP [set_interact] ( &code_06A944 )

  code_06A884:
    COP [wait_facing] ( &code_06A884 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_id_claimed] ( #68, &code_06A894 )
    BRA code_06A884
}

code_06A894 {
    COP [branch_if_in_rect] ( #7F, #$2609, #$280B, &code_06A8E6 )
    COP [branch_if_in_rect] ( #7F, #$2604, #$2806, &code_06A8A8 )
    BRA code_06A884
}

code_06A8A8 {
    COP [solid_off]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #03, #01 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06A924 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06A986 )
    COP [set_anim_spd_vx] ( #0A, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #05, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8027 )
    COP [destroy_self]
    RTL 
}

code_06A8E6 {
    COP [solid_off]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vy] ( #08, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #02, #02 )
    COP [wait_anim_frames]
    COP [gosub] ( &code_06A924 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06A986 )
    COP [set_anim_spd_vx] ( #0B, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #05, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8027 )
    COP [destroy_self]
    RTL 
}

code_06A924 {
    COP [set_tile_at] ( #00, #$FFFF )
    COP [queue_sfx_3] ( #0D )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_06A949 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06A960 )
    COP [return]
}

code_06A944 {
    COP [show_dialog] ( &string_06AA5C )
    RTL 
}

string_06A949 `[DEF] Carl found the [PAL:2] Litho.[NXT]`

string_06A95E `[PAL:0]`

string_06A960 `[DEF][CLR][TPL:7]... What's this?[N][PAU:1E]It's better than [N]Scrap.[NXT]`

string_06A985 `[END]`

string_06A986 `[DEF][CLR]There's no treasure. What[N]a shame! But that's OK.[N]Well, let's go.[N][PAU:1E]See ya![END]`

string_06A9BF `[DEF][TPL:7][DLY:6]............[N][DLY:0]It's almost empty...[FIN]It was so much work![N][DLY:1]Uhhn...[N][PAU:A]Uhhn...[N][PAU:A]Uhhn...[DLY:0][END]`

string_06AA18 `[DEF][TPL:7]I'm obliged to you.[N]We'll split what's[N]left over.[FIN]You take what you want[N]first.[END]`

string_06AA5C `[DEF][TPL:7]Quick, open it![N]What a slowpoke![END]`