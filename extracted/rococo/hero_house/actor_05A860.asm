---------------------------------------------

actor_05A860 [
  actor < #00, #00, #49, #00, #00, {

  code_05A865:
    COP [gate_flag] ( #$8027 )
    COP [branch_if_flag] ( #$8183, &code_05A896 )
    COP [branch_if_flags] ( #$1033, #$0183, &code_05A914 )
    COP [gate_flag] ( #$8020 )
    COP [branch_if_flag] ( #$81AA, &code_05A896 )
    COP [teleport_xy_facing] ( #04, #2A, #02 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$01AA )
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
} >
]

code_05A896 {
    COP [solid_on]
    COP [set_interact] ( &code_05A96A )

  code_05A89C:
    COP [branch_if_flag] ( #$8003, &code_05A8B4 )
    COP [wait_facing] ( &code_05A89C )
    COP [wander_rect] ( #02, #09, #26, #2A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05A89C
}

code_05A8B4 {
    COP [walk_to_x] ( #0B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05A8B4

  loc_05A8C1:
    COP [walk_to_y] ( #08, #01, #40 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05A8C1

  loc_05A8CE:
    COP [set_flag] ( #$8020 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_05A8D9 {
    COP [teleport_xy_facing] ( #06, #38, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05A96A )

  code_05A8E4:
    COP [branch_if_flag] ( #$8001, &code_05A8F5 )
    COP [wait_facing] ( &code_05A8E4 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_05A8E4
}

code_05A8F5 {
    COP [solid_off]
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #08, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #02, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

code_05A914 {
    COP [teleport_xy_facing] ( #06, #38, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05A97A )

  code_05A91F:
    COP [branch_if_flag] ( #$8183, &code_05A930 )
    COP [wait_facing] ( &code_05A91F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05A91F
}

code_05A930 {
    COP [walk_to_y] ( #08, #01, #3A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05A930

  loc_05A93D:
    COP [walk_to_x] ( #0B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05A93D

  loc_05A94A:
    COP [walk_to_y] ( #08, #01, #3C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05A94A

  loc_05A957:
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_05A999 )
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    JMP $&code_05A896
}

code_05A96A {
    COP [branch_if_focus_id] ( #56, &code_05A97F )
    COP [branch_if_flag] ( #$8183, &code_05A97A )
    COP [show_dialog] ( &string_05A984 )
    RTL 
}

code_05A97A {
    COP [show_dialog] ( &string_05A999 )
    RTL 
}

code_05A97F {
    COP [show_dialog] ( &string_05A9AD )
    RTL 
}

string_05A984 `[DEF][TPL:6]Meow ... meow...[N][END]`

string_05A999 `[DEF][TPL:6]Meow ... meow...[END]`

string_05A9AD `[DEF][TPL:6]My master is only[N]Akihabara. Meow.[N]You're not my master![END]`