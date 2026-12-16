?BANK 08

?INCLUDE 'actor_08A981'

---------------------------------------------

actor_08AD7A [
  actor < #00, #00, #49, #00, #00, {

  code_08AD7F:
    COP [branch_if_at_xy_facing] ( #08, #04, #00, &code_08ADA6 )

  loc_08AD86:
    COP [solid_on]
    COP [set_interact] ( &code_08ADB9 )

  code_08AD8C:
    COP [wait_facing] ( &code_08AD8C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_08AD8C )
    COP [branch_if_near] ( #7F, #FE, #00, #00, #02, &code_08ADA6 )
    BRA code_08AD8C
} >
]

code_08ADA6 {
    COP [walk_to_x] ( #07, #11, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_08ADA6

  loc_08ADB3:
    COP [set_flag] ( #$8001 )
    BRA loc_08AD86
}

code_08ADB9 {
    COP [branch_if_flag] ( #$8134, &actor_08A981.code_08AA2F )
    COP [show_dialog] ( &string_08ADC4 )
    RTL 
}

string_08ADC4 `[DEF][NAM:0].[N]Princess Tira is waiting.[N]Please go in.[END]`