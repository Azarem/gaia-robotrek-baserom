---------------------------------------------

actor_07F0A2 [
  actor < #00, #00, #69, #80, #00, {

  code_07F0A7:
    COP [set_interact] ( &code_07F0AE )
    COP [yield]
    RTL 
} >
]

code_07F0AE {
    COP [show_dialog] ( &string_07F0B3 )
    RTL 
}

string_07F0B3 `[DEF][PAL:2] A simple device. I've[N] been waiting for you.[N] I don't have much[N] energy left...[FIN] I wonder if I can wait[N] until you appear. But I[N] still have much to do.[N] I await your call.[PAL:0][END]`