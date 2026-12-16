?BANK 05

?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_059B5D [
  actor < #00, #00, #49, #00, #00, {

  code_059B62:
    COP [branch_if_flags] ( #$1027, #$0169, &code_059B89 )
    COP [gate_flag_expr] ( #$1024, #$0021 )
    COP [branch_if_flags] ( #$1175, #$0024, &code_059B9B )
    COP [solid_on]
    COP [set_interact] ( &code_059BBD )

  code_059B7E:
    COP [wait_facing] ( &code_059B7E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_059B7E
} >
]

code_059B89 {
    LDA #$0100
    TSB $08
    COP [solid_on]
    COP [set_interact] ( &code_059BDA )

  loc_059B94:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_059B94
}

code_059B9B {
    COP [teleport_xy_facing] ( #16, #27, #03 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0001 )
    COP [delay_frames] ( #$003C )

  loc_059BAD:
    COP [walk_to_y] ( #04, #11, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_059BAD

  loc_059BBA:
    COP [destroy_self]
    RTL 
}

code_059BBD {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [branch_if_flag] ( #$8600, &code_059BE9 )
    COP [branch_if_flag] ( #$80D2, &code_059BE4 )
    COP [branch_if_flag] ( #$8169, &code_059BDF )
    COP [show_dialog] ( &string_059BEE )
    RTL 
}

code_059BDA {
    COP [show_dialog] ( &string_059C4B )
    RTL 
}

code_059BDF {
    COP [show_dialog] ( &string_059C8F )
    RTL 
}

code_059BE4 {
    COP [show_dialog] ( &string_059CC0 )
    RTL 
}

code_059BE9 {
    COP [show_dialog] ( &string_059D01 )
    RTL 
}

string_059BEE `[DEF]Town newspapers are[N]on the bulletin board.[FIN]I like to read [PAL:3]Mint's[N][PAL:0]articles. She's a great[N]reporter.[END]`

string_059C4B `[DEF]Mint?...[N]Information gathering...[N]She's my joy...[N]She makes me happy![END]`

string_059C8F `[DEF]Isn't Mint great?![N]I hope nothing bad[N]happens to her.[END]`

string_059CC0 `[DEF]The real Mayor was[N]switched with a fake one,[N]but Mint found out[N]about it. She's amazing![END]`

string_059D01 `[DEF]Even if it's raining, if[N]I can read Mint's[N]articles I'm happy.[END]`