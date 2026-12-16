---------------------------------------------

actor_06992C [
  actor < #00, #00, #49, #00, #00, {

  code_069931:
    COP [gate_flag] ( #$8030 )
    COP [solid_on]
    COP [set_interact] ( &code_0699E6 )
    COP [branch_if_flag] ( #$802F, &code_06999C )
    COP [branch_if_flag] ( #$802E, &code_069975 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [solid_on_at] ( #00, #04 )
    COP [set_flag] ( #$8007 )
    COP [set_flag] ( #$802E )
    COP [show_dialog] ( &string_069A1A )
    COP [choice_menu] ( #$0202, &code_list_0699D4 )
    RTL 
} >
]

code_069971 {
    COP [unmask_input] ( #$FF50 )
}

code_069975 {
    COP [wait_facing] ( &code_069975 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #7F, #$2803, #$2805, &code_0699B2 )
    COP [branch_if_at_xy_facing] ( #04, #2C, #00, &code_069990 )
    BRA code_069975
}

code_069990 {
    COP [branch_if_pad_clear] ( #$0400, &code_069975 )
    COP [show_dialog] ( &string_0699EB )
    BRA code_069975
}

code_06999C {
    COP [teleport_xy_facing] ( #04, #2D, #01 )
    COP [delay_frames] ( #$001E )
    COP [solid_on]

  code_0699A7:
    COP [wait_facing] ( &code_0699A7 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0699A7
}

code_0699B2 {
    COP [mask_input] ( #$FFF0 )
    COP [solid_off_at] ( #00, #04 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #08, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [solid_on]
    COP [set_flag] ( #$802F )
    COP [unmask_input] ( #$FFF0 )
    BRA code_0699A7
}

code_list_0699D4 [
  &code_0699DA   ;00
  &code_0699E0   ;01
  &code_0699DA   ;02
]

code_0699DA {
    COP [show_dialog] ( &string_069A77 )
    BRA code_069971
}

code_0699E0 {
    COP [show_dialog] ( &string_069A3D )
    BRA code_069971
}

code_0699E6 {
    COP [show_dialog] ( &string_0699EB )
    RTL 
}

string_0699EB `[DEF]We put a ball and chain[N]on guys like you who[N]might escape![END]`

string_069A1A `[DEF]Who are you?[N]A new worker?[N] Yes[N] No`

string_069A3D `[DEF][CLR]Good, good.[N]A previous visitor dug[N]a hole in the back.[FIN][JMP:&string_069A77+M]`

string_069A77 `[DEF][CLR]Is that right? Too bad.[N]I'm working.[N]Later I'll ask Meta Crab[N]what to do with you.[FIN][::]What? Why am I digging?[N]I'm looking for[N]something. Don't[N]worry about it![END]`