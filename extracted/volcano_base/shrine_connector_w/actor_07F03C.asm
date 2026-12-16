---------------------------------------------

actor_07F03C [
  actor < #00, #00, #69, #80, #00, {

  code_07F041:
    COP [set_interact] ( &code_07F048 )
    COP [yield]
    RTL 
} >
]

code_07F048 {
    COP [show_dialog] ( &string_07F04D )
    RTL 
}

string_07F04D `[DEF][PAL:2] A message to those who[N] must come here.[N] The far road is closer.[N] Find the road you trust.[PAL:0][END]`