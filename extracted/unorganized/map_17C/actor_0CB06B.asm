?BANK 0C

?INCLUDE 'actor_0CB866'

---------------------------------------------

actor_0CB06B [
  actor < #02, #00, #49, #00, #00, {

  code_0CB070:
    COP [branch_if_flag] ( #$8141, &code_0CB094 )
    COP [solid_on]
    COP [set_interact] ( &code_0CB0AA )

  code_0CB07C:
    COP [wait_facing] ( &code_0CB07C )
    COP [branch_if_flag] ( #$8001, &code_0CB08D )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0CB07C
} >
]

code_0CB08D {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CB07C
}

code_0CB094 {
    COP [teleport_xy_facing] ( #17, #1D, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0CB0B5 )

  code_0CB09F:
    COP [wait_facing] ( &code_0CB09F )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0CB09F
}

code_0CB0AA {
    COP [branch_if_companions] ( #$0002, &actor_0CB866.code_0CB8B8 )
    COP [show_dialog] ( &string_0CB0C0 )
    RTL 
}

code_0CB0B5 {
    COP [branch_if_companions] ( #$0002, &actor_0CB866.code_0CB8B8 )
    COP [show_dialog] ( &string_0CB0FC )
    RTL 
}

string_0CB0C0 `[DEF]It's hard to work under [N]a guy like that. Why don't[N]you join the Hackers?[END]`

string_0CB0FC `[DEF]What? Kotetsu's protege?[N][PAU:1E]We're under martial law,[N]I can't let you go out.[FIN]What? Kotetsu?[N][PAU:14]She ran into there with[N]a desperate look on her[N]face.[FIN]Where have you been?[END]`