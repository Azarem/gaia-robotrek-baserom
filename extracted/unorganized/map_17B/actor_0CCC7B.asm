?BANK 0C

---------------------------------------------

actor_0CCC7B [
  actor < #00, #00, #68, #00, #00, {

  code_0CCC80:
    COP [gate_flag_expr] ( #$114A, #$814C )
    COP [solid_on_at] ( #00, #00 )
    COP [branch_if_flag] ( #$814B, &code_0CCCA0 )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0CCCBC )
    COP [set_flag] ( #$814B )
} >
]

code_0CCCA0 {
    COP [yield]
    COP [branch_if_at_xy_facing] ( #0E, #15, #01, &code_0CCCAB )
    BRA code_0CCCA0
}

code_0CCCAB {
    COP [branch_if_pad_clear] ( #$0800, &code_0CCCA0 )
    COP [show_dialog] ( &string_0CCCEE )
    BRA code_0CCCA0
}

code_0CCCB7 {
    COP [show_dialog] ( &string_0CCD1C )
    RTL 
}

string_0CCCBC `[DEF][TPL:E][NAM:0],[N][PAU:14]if you send for the ship[N]we can return to Choco.[END]`

string_0CCCEE `[DEF][TPL:E][NAM:0]? Aren't[N]you going back?[N]My Consul will scold me.[END]`

string_0CCD1C `[DEF][TPL:E]Hey, [PAU:1E]little mouse.[N][PAU:1E]How ya doing?[END]`