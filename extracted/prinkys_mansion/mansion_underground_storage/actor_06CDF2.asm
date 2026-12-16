?BANK 06

?INCLUDE 'actor_06CF8C'

---------------------------------------------

actor_06CDF2 [
  actor < #00, #00, #69, #00, #01, {

  code_06CDF7:
    COP [gate_flag_expr] ( #$2177, #$2178 )
    ADC $7A21, Y
    ORA ($02, X)
    WAI 
    COP [branch_if_flag] ( #$8070, &code_06CE0A )
    RTL 
} >
]

code_06CE0A {
    COP [set_tile_at] ( #00, #$F800 )
    COP [set_interact] ( &actor_06CF8C.code_06CFA4 )
    COP [mark_resume]
    COP [branch_if_flags] ( #$2177, #$2178, #$2179, #$017A, &code_06CE22 )
    RTL 
}

code_06CE22 {
    COP [mark_resume]
    COP [branch_if_rel_xy_facing] ( #00, #01, #01, &code_06CE2C )
    RTL 
}

code_06CE2C {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_06CE4C )
    COP [set_tile_at] ( #00, #$F900 )
    COP [queue_sfx_3] ( #10 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_06CE4C `[DEF][PAL:3][DLY:1]Hey...[N][PAU:1E][DLY:0]Did you destroy them all?[N][PAU:3C]Oh, well. I'll overlook[N]it this time.[FIN][N]But, [PAU:32]you can't give up.[PAL:0][END]`