---------------------------------------------

actor_068DA4 [
  actor < #00, #00, #49, #00, #00, {

  code_068DA9:
    COP [gate_flag] ( #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_068DDF )

  code_068DB3:
    COP [wait_facing] ( &code_068DB3 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_068DD9 )
    COP [branch_if_tile_at] ( #FD, #FB, #FB, &code_068DCB )
    BRA code_068DB3
} >
]

code_068DCB {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_068DE9 )
    BRA code_068DB3
}

code_068DD9 {
    COP [set_interact] ( &code_068DE4 )
    BRA code_068DB3
}

code_068DDF {
    COP [show_dialog] ( &string_068E08 )
    RTL 
}

code_068DE4 {
    COP [show_dialog] ( &string_068E43 )
    RTL 
}

string_068DE9 `[DEF][N]Hey! It's open![N]We can get out!![PAU:1E][DES]`

string_068E08 `[DEF][TPL:7]I should never have[N]brought these people.[N]A failure in planning![END]`

string_068E43 `[DEF][TPL:7]Don't worry about me.[N]I can get home by myself.[END]`