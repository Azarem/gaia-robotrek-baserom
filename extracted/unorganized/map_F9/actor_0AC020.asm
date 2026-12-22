?BANK 0A

?INCLUDE 'actor_0AC0CF'
?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0AC020 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC025:
    COP [gate_flag] ( #$80E5 )
    COP [branch_if_flag] ( #$80E7, &code_0AC03C )
    COP [teleport_xy_facing] ( #17, #0D, #01 )
    COP [set_interact] ( &code_0AC072 )
    COP [solid_on]
    BRA code_0AC042
} >
]

code_0AC03C {
    COP [set_interact] ( &actor_0AC0CF.code_0AC0EB )
    COP [solid_on]
}

code_0AC042 {
    COP [wait_facing] ( &code_0AC042 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0AC042
}

code_0AC04D {
    COP [set_flag] ( #$80E7 )
    COP [solid_off]
    STZ $30

  loc_0AC055:
    COP [walk_seeks] ( #03, #01, #08, #01 )
    COP [wait_anim_done]
    BRA loc_0AC055

  loc_0AC05F:
    COP [walk_to_x] ( #0B, #01, #27 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC05F

  loc_0AC06C:
    COP [unmask_input] ( #$FFF0 )
    BRA code_0AC03C
}

code_0AC072 {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0AC086 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0AC04D )
    RTL 
}

string_0AC086 `[DEF][STR:@actor_0AC0CF.string_0AC0FC][FIN]What? It's stupid not[N]to guard the doors?[N][PAU:28][DLY:8]...[DLY:0]You're right![N]Thanks for telling me![END]`