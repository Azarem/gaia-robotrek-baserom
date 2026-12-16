---------------------------------------------

actor_07C54F [
  actor < #00, #00, #49, #00, #00, {

  code_07C554:
    COP [gate_flag] ( #$8088 )
    COP [solid_on]
    COP [set_interact] ( &code_07C570 )

  code_07C55E:
    COP [wait_facing] ( &code_07C55E )
    COP [wander_rect] ( #17, #1B, #0A, #15 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07C55E
} >
]

code_07C570 {
    COP [branch_if_flag] ( #$8082, &code_07C57F )
    COP [show_dialog] ( &string_07C584 )
    COP [set_flag] ( #$8082 )
    RTL 
}

code_07C57F {
    COP [show_dialog] ( &string_07C64E )
    RTL 
}

string_07C584 `[DEF][TPL:4][NAM:0], isn't it?![N]Did you get an invitation[N]to come here?[FIN]You're so gullible! Don't[N]you know that everyone[N]who got an invitation[N]has disappeared?[FIN]I think there's a[N]connection between this[N]and the Hackers.[FIN]If anything changes,[N]let me know. Got it?[END]`

string_07C64E `[DEF][TPL:4]What? What's changed?[N]What?[PAU:A] You sent for me??[N][PAU:1E]Such a nice thing to say![END]`