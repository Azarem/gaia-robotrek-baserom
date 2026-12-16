---------------------------------------------

actor_0AB967 [
  actor < #00, #00, #68, #00, #00, {

  code_0AB96C:
    COP [gate_flag_expr] ( #$1108, #$810A )
    COP [solid_on_at] ( #00, #00 )

  code_0AB976:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #0C, #05, #01, &code_0AB980 )
    RTL 
} >
]

code_0AB980 {
    COP [branch_if_pad_clear] ( #$0800, &code_0AB976 )
    COP [show_dialog] ( &string_0AB98C )
    BRA code_0AB976
}

string_0AB98C `[DEF][TPL:C]Hey[PAU:1E], where are you going?[N][PAU:14]Rask would be in a house![N]Take me there![END]`