?BANK 0A

?INCLUDE 'actor_0A9CC8'

---------------------------------------------

actor_0A9972 [
  actor < #00, #00, #49, #00, #00, {

  code_0A9977:
    COP [gate_flag_expr] ( #$1104, #$8109 )
    COP [solid_on]
    COP [set_interact] ( &code_0A99A3 )
    COP [set_focus_bind] ( #$804A, &code_0A999D )

  code_0A9989:
    COP [resume_deferred_interact]
    COP [wait_facing] ( &code_0A9989 )
    COP [wander_rect] ( #17, #1B, #03, #05 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A9989
} >
]

code_0A999D {
    COP [show_dialog] ( &string_0A9A09 )
    BRA code_0A9989
}

code_0A99A3 {
    COP [branch_if_companions] ( #$0002, &actor_0A9CC8.code_0A9D8B )
    COP [show_dialog] ( &string_0A99AE )
    RTL 
}

string_0A99AE `[DEF][TPL:10]My aunt is good at making[N]medicine.[N]I can't do it...[FIN]You two are[N]different people...[N][PAU:1E]I still can't believe it.[END]`

string_0A9A09 `[DEF][TPL:10][DLY:1]Waaah![N][PAU:1E][DLY:0]Hey! Don't scare me![END]`