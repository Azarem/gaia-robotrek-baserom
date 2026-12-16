---------------------------------------------

actor_05B76C [
  actor < #00, #00, #68, #00, #00, {

  code_05B771:
    COP [gate_flag] ( #$801A )

  loc_05B775:
    COP [yield]
    LDA $060E
    BIT #$0700
    BEQ loc_05B775
    COP [set_flag] ( #$801A )
    BRA loc_05B775
} >
]