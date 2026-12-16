---------------------------------------------

actor_08ADEC [
  actor < #00, #00, #68, #00, #00, {

  loc_08ADF1:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #17, #11, #01, &code_08AE02 )
    COP [branch_if_at_xy_facing] ( #17, #13, #FF, &code_08AE08 )
    RTL 
} >
]

code_08AE02 {
    COP [set_flag] ( #$8148 )
    BRA loc_08ADF1
}

code_08AE08 {
    COP [set_flag] ( #$0148 )
    BRA loc_08ADF1
}