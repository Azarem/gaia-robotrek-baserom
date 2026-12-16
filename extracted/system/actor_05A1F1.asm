---------------------------------------------

actor_05A1F1 [
  actor < #00, #00, #49, #00, #00, {

  code_05A1F6:
    COP [branch_if_flags] ( #$1024, #$0021, &code_05A213 )
    COP [npc_spawn_gate]
    COP [set_interact] ( &code_05A22E )

  code_05A204:
    COP [solid_on]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_05A204 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA code_05A204
} >
]

code_05A213 {
    COP [teleport_xy_facing] ( #1B, #16, #00 )
    COP [set_interact] ( &code_05A22E )

  code_05A21C:
    COP [wait_facing] ( &code_05A21C )
    COP [wander_rect] ( #18, #1D, #14, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05A21C
}

code_05A22E {
    COP [branch_if_focus_id] ( #56, &code_05A238 )
    COP [show_dialog] ( &string_05A23D )
    RTL 
}

code_05A238 {
    COP [show_dialog] ( &string_05A249 )
    RTL 
}

string_05A23D `[DEF][N]Bow wow.[N][END]`

string_05A249 `[DEF]My master's[N]strong-willed. If I don't[N]obey I get my ear pulled![N]Woof![END]`