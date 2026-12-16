?BANK 0A

?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0ADA0B [
  actor < #00, #00, #49, #00, #00, {

  code_0ADA10:
    COP [gate_flag] ( #$8352 )
    COP [solid_on]
    COP [set_interact] ( &code_0ADA93 )

  code_0ADA1A:
    COP [wait_facing] ( &code_0ADA1A )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0ADA1A

  code_0ADA25:
    COP [set_anim_spd] ( #14, #08 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0ADB3D )
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F9FF )
    COP [set_flag] ( #$8352 )
    COP [solid_off]
    STZ $30

  loc_0ADA4A:
    COP [walk_seeks] ( #03, #00, #08, #01 )
    COP [wait_anim_done]
    BRA loc_0ADA4A

  loc_0ADA54:
    COP [walk_to_x] ( #0B, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADA54

  loc_0ADA61:
    COP [set_anim_spd] ( #16, #03 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0ADBBF )

  loc_0ADA70:
    COP [walk_to_y] ( #08, #01, #3C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADA70

  loc_0ADA7D:
    COP [walk_to_x] ( #0B, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADA7D

  loc_0ADA8A:
    COP [solid_off]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

code_0ADA93 {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0ADAB6 )
    COP [set_interact] ( &code_0ADAA2 )
    RTL 
}

code_0ADAA2 {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0ADAFF )
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0ADA25 )
    RTL 
}

string_0ADAB6 `[DEF]What do you want?[N]This isn't the trash room.[N]The prisoners are in here.[N]I can't let you in.[END]`

string_0ADAFF `[DEF]What? Your real[N]father is in here?[N]You've been separated?[N][PAU:1E]And his memory's gone?[END]`

string_0ADB3D `[DEF]Oh... too bad.[N][PAU:1E]I get emotional when I[N]hear a story like that...[FIN]I'm somebody's child, too![N]I will take you to your[N]father. I won't say[N]anything to Blackmore![END]`

string_0ADBBF `[DEF]Be strong! Go for it![N]"Carpe diemˮ![N]Seize the day![END]`