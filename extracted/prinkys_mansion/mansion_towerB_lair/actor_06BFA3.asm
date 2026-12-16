---------------------------------------------

actor_06BFA3 [
  actor < #00, #00, #69, #00, #00, {

  code_06BFA8:
    COP [gate_flag_expr] ( #$1079, #$807A )
    COP [mark_resume]
    COP [branch_if_flag] ( #$817E, &code_06BFB7 )
    RTL 
} >
]

code_06BFB7 {
    LDA #$2000
    TRB $06

  loc_06BFBC:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #17, #15, #FF, &code_06BFCA )
    BRA loc_06BFBC
}

code_06BFCA {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06BFE4 )
    COP [set_anim_spd_vy] ( #04, #08, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$807A )
    COP [destroy_self]
    RTL 
}

string_06BFE4 `[DEF][TPL:4]I heard that![N]An exclusive![FIN]A stone called the[N][TPL:0] is the[N]goal of the Hackers!?[N]What a scoop![FIN]I'll go back and write[N]an article immediately!![END]`