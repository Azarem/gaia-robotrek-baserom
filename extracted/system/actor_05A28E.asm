---------------------------------------------

actor_05A28E [
  actor < #00, #00, #49, #00, #00, {

  code_05A293:
    COP [branch_if_flags] ( #$1024, #$0021, &code_05A2B2 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_05A2CF )

  code_05A2A3:
    COP [solid_on]
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_05A2A3 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05A2A3
} >
]

code_05A2B2 {
    COP [teleport_xy_facing] ( #1C, #16, #00 )
    COP [set_interact] ( &code_05A2E0 )
    COP [solid_on]

  code_05A2BD:
    COP [wait_facing] ( &code_05A2BD )
    COP [wander_rect] ( #18, #1D, #14, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05A2BD
}

code_05A2CF {
    COP [branch_if_companions] ( #$0002, &code_05A2F0 )
    COP [branch_if_flag] ( #$80C8, &code_05A2EB )
    COP [show_dialog] ( &string_05A2F5 )
    RTL 
}

code_05A2E0 {
    COP [branch_if_companions] ( #$0002, &code_05A2F0 )
    COP [show_dialog] ( &string_05A34A )
    RTL 
}

code_05A2EB {
    COP [show_dialog] ( &string_05A3CF )
    RTL 
}

code_05A2F0 {
    COP [show_dialog] ( &string_05A3FB )
    RTL 
}

string_05A2F5 `[DEF]This dog is cute.[N]His name? Turbo[N][PAU:1E]is what he's called.[FIN]I named him after my[N]grandmother's dog.[END]`

string_05A34A `[DEF]The boys? [FIN][PAL:2]They're looking for[N]the Hackers' hideout[N]in the cave by the river.[N][PAL:0]That's what they say.[FIN]People are always[N]chasing their dreams.[N][PAU:1E]It's not too cool[N]to get lost.[END]`

string_05A3CF `[DEF][DLY:6]......[N][DLY:0]My dog's cuter than yours![N][PAU:1E]Woof![END]`

string_05A3FB `[DEF][STR:@string_05A401][END]`

string_05A401 `Hey, mouse.[N]Do you want to[N]fight with me?!`