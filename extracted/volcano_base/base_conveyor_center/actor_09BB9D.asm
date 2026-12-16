---------------------------------------------

actor_09BB9D [
  actor < #00, #00, #69, #80, #00, {

  code_09BBA2:
    COP [set_interact] ( &code_09BBA9 )
    COP [yield]
    RTL 
} >
]

code_09BBA9 {
    COP [show_dialog] ( &string_09BBAE )
    RTL 
}

string_09BBAE `[DEF][PAL:2] This is Work Build-up[N] Month in the Hacker Lab.[N] Work hard, everyone![PAL:0][END]`