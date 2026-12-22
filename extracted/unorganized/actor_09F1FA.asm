---------------------------------------------

actor_09F1FA [
  actor < #00, #00, #68, #00, #00, {

  code_09F1FF:
    COP [gate_flag] ( #$813D )
} >
]

code_09F203 {
    COP [yield]
    COP [branch_if_map] ( #$017A, &code_09F233 )
    COP [branch_if_map] ( #$0178, &code_09F233 )
    COP [branch_if_flags] ( #$1108, #$010F, &code_09F227 )
    COP [branch_if_flag] ( #$8123, &code_09F233 )
    BRA code_09F203
}

code_09F221 {
    COP [solid_off_at] ( #00, #00 )
    BRA code_09F203
}

code_09F227 {
    COP [branch_if_companions] ( #$0000, &code_09F221 )
    COP [branch_if_companions] ( #$0001, &code_09F221 )
}

code_09F233 {
    COP [solid_on_at] ( #00, #00 )
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #FF, #00, &code_09F242 )
    BRA code_09F203
}

code_09F242 {
    COP [branch_if_pad_clear] ( #$0400, &code_09F203 )
    COP [branch_if_flags] ( #$1108, #$010F, &code_09F256 )
    COP [show_dialog] ( &string_09F25C )
    BRA code_09F203
}

code_09F256 {
    COP [show_dialog] ( &string_09F272 )
    BRA code_09F203
}

string_09F25C `[DEF][N] The hatch is closed![END]`

string_09F272 `[DEF][TPL:C]Why do you look like this?[N]Why don't you return[N]to your original form?[END]`