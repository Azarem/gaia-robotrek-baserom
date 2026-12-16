---------------------------------------------

actor_04E6E9 [
  actor < #00, #00, #68, #00, #00, {

  code_04E6EE:
    LDA #$2F3F
    STA $056E
    STZ $0560
    COP [wait_pad] ( #$D0C0 )
    COP [mark_resume]
    COP [request_map] ( #$0004, #00, #01, #00, #00 )
    RTL 
} >
]