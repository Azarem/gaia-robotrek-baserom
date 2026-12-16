---------------------------------------------

actor_05E9C8 [
  actor < #00, #00, #49, #00, #00, {

  code_05E9CD:
    COP [gate_flag] ( #$8024 )
    COP [solid_on]
    COP [set_interact] ( &code_05E9EB )

  code_05E9D7:
    COP [mark_resume]
    COP [wait_facing] ( &code_05E9D7 )
    COP [wander_rect] ( #14, #15, #14, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05E9D7
} >
]

code_05E9EB {
    COP [branch_if_flag] ( #$801E, &code_05E9FA )
    COP [show_dialog] ( &string_05E9FF )
    COP [set_flag] ( #$801E )
    RTL 
}

code_05E9FA {
    COP [show_dialog] ( &string_05EACD )
    RTL 
}

string_05E9FF `[DEF][TPL:5]Yes, [FIN][PAU:1E]I'm the greatest inventor[N]in the world.[N][PAL:2]Dr.Einst[PAL:0], at your service![FIN]You're an inventor, too?[N]Our age and interests[N]are so different, we[N]can't even talk.[FIN]You want me to teach you?[N][PAU:14]That's pointless. There's[N]nothing I can teach[N]a kid like you.[END]`

string_05EACD `[DEF][TPL:5]Your invention is a[N]waste of materials.[N]I have a better way.[END]`