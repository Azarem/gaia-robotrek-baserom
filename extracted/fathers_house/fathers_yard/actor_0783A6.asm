---------------------------------------------

actor_0783A6 [
  actor < #00, #00, #69, #00, #01, {

  code_0783AB:
    COP [set_interact] ( &code_0783B2 )
    COP [mark_resume]
    RTL 
} >
]

code_0783B2 {
    COP [show_dialog] ( &string_0783B7 )
    RTL 
}

string_0783B7 `[DEF] [NAM:0] looks in the[N] mailbox.[N] There's nothing there.[END]`