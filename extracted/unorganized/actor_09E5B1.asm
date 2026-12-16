---------------------------------------------

actor_09E5B1 [
  actor < #00, #00, #60, #00, #08, {

  code_09E5B6:
    COP [gate_flag_expr] ( #$211D, #$0358 )
    COP [gate_flag] ( #$0113 )
    COP [branch_if_map] ( #$0156, &code_09E5F5 )
    COP [solid_on_at] ( #00, #00 )

  code_09E5CA:
    COP [yield]
    COP [branch_if_flag] ( #$811D, &code_09E623 )
    COP [branch_if_flag] ( #$8547, &code_09E608 )
    COP [branch_if_id_claimed] ( #51, &code_09E5CA )
    COP [branch_if_at_xy_facing] ( #04, #0B, #01, &code_09E62A )
    COP [branch_if_flags] ( #$400B, #$0355, &code_09E5CA )
    COP [branch_if_at_xy_facing] ( #04, #13, #01, &code_09E636 )
    BRA code_09E5CA
} >
]

code_09E5F5 {
    COP [yield]
    COP [branch_if_flags] ( #$400B, #$0357, &code_09E5F5 )
    COP [branch_if_at_xy_facing] ( #24, #1B, #01, &code_09E636 )
    BRA code_09E5F5
}

code_09E608 {
    COP [yield]
    LDA $0ECE
    BNE code_09E608
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09E641 )
    COP [set_flag] ( #$811D )
    COP [unmask_input] ( #$FF50 )
}

code_09E623 {
    COP [solid_off_at] ( #00, #00 )
    COP [destroy_self]
    RTL 
}

code_09E62A {
    COP [branch_if_pad_clear] ( #$0800, &code_09E5CA )
    COP [show_dialog] ( &string_09E66F )
    BRA code_09E62A
}

code_09E636 {
    COP [show_dialog] ( &string_09E698 )
    COP [set_flag] ( #$800B )
    JMP $&code_09E5CA
}

string_09E641 `[DEF][TPL:C]Is that yours?[N]There may be more.[N]Look carefully.[END]`

string_09E66F `[DEF][TPL:C]Hey! A treasure box![N]Shouldn't you get that?[END]`

string_09E698 `[DEF][TPL:C]I can break this wall.[N]Let's get started![N]Stay back![END]`