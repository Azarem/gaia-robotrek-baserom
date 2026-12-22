---------------------------------------------

actor_07D661 [
  actor < #00, #00, #68, #00, #00, {

  code_07D666:
    COP [gate_flag] ( #$80B0 )
    COP [solid_on_at] ( #FE, #00 )
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #00, #00 )
    COP [solid_on_at] ( #01, #00 )
    COP [solid_on_at] ( #02, #00 )
} >
]

code_07D67E {
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$0514, #$0519, &code_07D68B )
    BRA code_07D67E
}

code_07D68B {
    COP [branch_if_pad_clear] ( #$0800, &code_07D67E )
    COP [show_dialog] ( &string_07D697 )
    BRA code_07D67E
}

string_07D697 `[DEF][N]Hey! You can't go near[N]the Place of the Deity![END]`