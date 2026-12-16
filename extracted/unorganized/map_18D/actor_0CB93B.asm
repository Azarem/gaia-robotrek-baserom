?BANK 0C

?INCLUDE 'actor_0CCC7B'

---------------------------------------------

actor_0CB93B [
  actor < #00, #00, #49, #00, #00, {

  code_0CB940:
    COP [gate_flag] ( #$8144 )
    COP [solid_on]
    COP [set_interact] ( &code_0CB991 )

  code_0CB94A:
    COP [wait_facing] ( &code_0CB94A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CB94A

  code_0CB955:
    COP [solid_off]
    STZ $30

  loc_0CB959:
    COP [walk_seeks] ( #00, #02, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0CB959

  loc_0CB963:
    COP [walk_to_y] ( #04, #11, #1B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB963

  loc_0CB970:
    COP [walk_to_x] ( #07, #11, #03 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB970

  loc_0CB97D:
    COP [walk_to_y] ( #04, #11, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB97D

  loc_0CB98A:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
} >
]

code_0CB991 {
    COP [branch_if_companions] ( #$0002, &actor_0CCC7B.code_0CCCB7 )
    COP [show_dialog] ( &string_0CB9A9 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8144 )
    COP [set_resume] ( @code_0CB955 )
    RTL 
}

string_0CB9A9 `[DEF][TPL:E][NAM:0]![N][PAU:14][PAU:14]I thought you came[N]here to help me.[FIN]I was [PAU:14]scared, but[N][PAU:14]I waited for you[N][PAU:14]to come...[FIN][NAM:0]. [N][PAU:14]Come here.[N][PAU:14]I [PAU:14]know the way[N]out of here.[END]`