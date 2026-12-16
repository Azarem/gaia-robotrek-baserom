---------------------------------------------

actor_09821D [
  actor < #00, #00, #49, #00, #00, {

  code_098222:
    COP [gate_flag] ( #$8088 )
    COP [branch_if_flag] ( #$0086, &code_098241 )
    COP [gate_map] ( #$0090 )
    COP [solid_on]
    COP [set_interact] ( &code_09829E )

  code_098236:
    COP [wait_facing] ( &code_098236 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_098236
} >
]

code_098241 {
    COP [set_flag] ( #$8000 )
    COP [branch_if_map] ( #$0090, &code_098270 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #08, #19, #00 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$8176 )
    COP [show_dialog] ( &string_0982DE )
    COP [request_map] ( #$0090, #04, #01, #16, #39 )
    COP [mark_resume]
    RTL 
}

code_098270 {
    COP [teleport_xy_facing] ( #16, #3B, #01 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_098326 )
    COP [set_flag] ( #$8086 )

  loc_09828A:
    COP [walk_to_y] ( #08, #01, #3F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09828A

  loc_098297:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_09829E {
    COP [show_dialog] ( &string_0982A3 )
    RTL 
}

string_0982A3 `[DEF]Hey, hey.[N]You can't leave your post.[N]Anyway, I can't let you[N]go in there![END]`

string_0982DE `[DEF]Oh, [PAU:1E]you're the new[N]sacrifice guy? Good. I'm [N]short-handed around here.[N]I'll show you the shop.[END]`

string_098326 `[DEF]This is your shop. If you[N]try to run, you'll be [N]thrown into the Volcano.[N]Just so you know.[END]`