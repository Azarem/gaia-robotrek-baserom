?BANK 08

?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_089B53 [
  actor < #00, #00, #49, #00, #00, {

  code_089B58:
    COP [gate_flag] ( #$80E2 )
    COP [companion_sprite_reset]
    COP [solid_on]
    COP [set_interact] ( &code_089BAA )

  code_089B64:
    COP [mark_resume]
    COP [wait_facing] ( &code_089B64 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_x_facing] ( #0D, #03, &code_089B77 )
    BRA code_089B64
} >
]

code_089B77 {
    COP [solid_on_at] ( #00, #FF )
    COP [solid_on_at] ( #00, #01 )
    COP [solid_on_at] ( #00, #02 )
    COP [solid_on_at] ( #00, #03 )
    COP [branch_if_focus_id] ( #4D, &code_089B98 )
    COP [branch_if_pad_clear] ( #$0100, &code_089B64 )
    COP [show_dialog] ( &string_089BBA )
    BRA code_089B64
}

code_089B98 {
    COP [solid_off_at] ( #00, #FF )
    COP [solid_off_at] ( #00, #01 )
    COP [solid_off_at] ( #00, #02 )
    COP [solid_off_at] ( #00, #03 )
    BRA code_089B64
}

code_089BAA {
    COP [branch_if_companions] ( #$0002, &code_089BB5 )
    COP [show_dialog] ( &string_089BBA )
    RTL 
}

code_089BB5 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}

string_089BBA `[DEF]No one can come in[N]here except soldiers![N]Get out! Get out![END]`